// Builds struct types from tools\decomp\types\<Name>.fields.csv (offset,type,count,name,comment) and applies
// "<Name> *" (32-bit far pointer) to parameters listed in tools\decomp\types\params.csv (address,paramIndex,typeName).
//@category Izzy
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.data.*;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Parameter;
import ghidra.program.model.symbol.SourceType;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.util.HashMap;
import java.util.Map;

public class ApplyIzzyTypes extends GhidraScript {
    static String[] split(String s) { return s.replace("\"", "").split(",", -1); }

    private ghidra.app.decompiler.DecompInterface ifc;

    // The decompiler infers parameters but does not store them on the Function; commit them so they can be typed.
    void commitDecompilerParams(Function fn) {
        try {
            if (ifc == null) {
                ifc = new ghidra.app.decompiler.DecompInterface();
                ifc.openProgram(currentProgram);
            }
            ghidra.app.decompiler.DecompileResults res = ifc.decompileFunction(fn, 60, monitor);
            if (res != null && res.decompileCompleted() && res.getHighFunction() != null) {
                ghidra.program.model.pcode.HighFunctionDBUtil.commitParamsToDatabase(
                        res.getHighFunction(), true, ghidra.program.model.pcode.HighFunctionDBUtil.ReturnCommitOption.NO_COMMIT,
                        SourceType.ANALYSIS);
            }
        } catch (Exception e) { printerr("commit params " + fn.getEntryPoint() + ": " + e.getMessage()); }
    }

    private Map<String, Structure> shellMap = new HashMap<>();

    DataType prim(String t, DataTypeManager dtm) {
        if (t.startsWith("ptr:")) {
            Structure s = shellMap.get(t.substring(4));
            return new PointerDataType(s != null ? s : VoidDataType.dataType, 4, dtm);
        }
        switch (t) {
            case "uint8": return ByteDataType.dataType;
            case "int8": return SignedByteDataType.dataType;
            case "int16": return ShortDataType.dataType;
            case "uint16": return UnsignedShortDataType.dataType;
            case "int32": return LongDataType.dataType;
            case "uint32": return UnsignedLongDataType.dataType;
            case "ptr32": return new PointerDataType(VoidDataType.dataType, 4, dtm);
            default: return null;
        }
    }

    @Override
    protected void run() throws Exception {
        File typesDir = new File(getSourceFile().getParentFile().getParentFile().getFile(false), "types");
        DataTypeManager dtm = currentProgram.getDataTypeManager();
        CategoryPath cat = new CategoryPath("/Izzy");
        Map<String, DataType> ptrs = new HashMap<>();
        File[] defs = typesDir.listFiles((d, n) -> n.endsWith(".fields.csv"));
        if (defs == null) defs = new File[0];
        // pass 0: create (or fetch) every struct so "ptr:Type" fields can point at any of them
        Map<String, Structure> shells = new HashMap<>();
        for (File def : defs) {
            String name = def.getName().replace(".fields.csv", "");
            DataType existing = dtm.getDataType(cat, name);
            Structure s = existing instanceof Structure ? (Structure) existing
                    : (Structure) dtm.addDataType(new StructureDataType(cat, name, 0, dtm), DataTypeConflictHandler.KEEP_HANDLER);
            shells.put(name, s);
        }
        this.shellMap = shells;
        for (File def : defs) {
            String name = def.getName().replace(".fields.csv", "");
            int maxEnd = 0;
            java.util.List<String[]> rows = new java.util.ArrayList<>();
            try (BufferedReader r = new BufferedReader(new FileReader(def))) {
                String s; boolean first = true;
                while ((s = r.readLine()) != null) {
                    if (first) { first = false; continue; }
                    if (s.trim().isEmpty()) continue;
                    String[] f = split(s);
                    rows.add(f);
                    int off = Integer.decode(f[0].trim());
                    DataType p = prim(f[1].trim(), dtm);
                    int cnt = Integer.parseInt(f[2].trim());
                    maxEnd = Math.max(maxEnd, off + p.getLength() * cnt);
                }
            }
            // 16-bit code reaches fields >= 0x8000 with negative displacements (e.g. -0x6b78 == +0x9488 mod 64K).
            // Ghidra's decompiler does not wrap those, and a shifted-pointer typedef does not survive its local copies,
            // so fields >= 0x8000 are left out of the Ghidra struct (they stay raw offsets, which is correct) and are
            // provided as named constants in the generated C header instead (types\Generate-Header.ps1).
            final boolean shifted = false;
            int SHIFT = 0;
            int limit = Math.min(maxEnd, 0x8000);
            StructureDataType st = new StructureDataType(cat, name, limit, dtm);
            int added = 0;
            for (String[] f : rows) {
                int off = Integer.decode(f[0].trim());
                if (off >= 0x8000) continue;
                DataType p = prim(f[1].trim(), dtm);
                int cnt = Integer.parseInt(f[2].trim());
                if (off + p.getLength() * cnt > limit) cnt = (limit - off) / p.getLength();
                if (cnt < 1) continue;
                DataType t = cnt > 1 ? new ArrayDataType(p, cnt, p.getLength(), dtm) : p;
                String comment = f.length > 4 ? f[4] : null;
                st.replaceAtOffset(off, t, t.getLength(), f[3].trim(), comment);
                added++;
            }
            Structure shell = shellMap.get(name);
            shell.replaceWith(st);          // fill the existing struct in place so pointers to it stay valid
            DataType real = shell;
            DataType ptr;
            if (shifted) {
                ptr = new PointerTypedefBuilder(real, 4, dtm).name(name + "Ptr").componentOffset(SHIFT).build();
                ptr = dtm.addDataType(ptr, DataTypeConflictHandler.REPLACE_HANDLER);
            } else {
                ptr = new PointerDataType(real, 4, dtm);
            }
            ptrs.put(name, ptr);
            println("ApplyIzzyTypes: struct " + name + " size 0x" + Integer.toHexString(maxEnd) + " fields " + added
                    + (shifted ? " (64K window, base at +0x8000)" : ""));
        }
        File params = new File(typesDir, "params.csv");
        int applied = 0, failed = 0;
        if (params.exists()) {
            try (BufferedReader r = new BufferedReader(new FileReader(params))) {
                String s; boolean first = true;
                while ((s = r.readLine()) != null) {
                    if (first) { first = false; continue; }
                    if (s.trim().isEmpty()) continue;
                    String[] f = split(s);
                    Address a = currentProgram.getAddressFactory().getAddress(f[0].trim());
                    Function fn = a == null ? null : getFunctionAt(a);
                    String tn = f[2].trim();
                    DataType dt = "undefined4".equals(tn) ? Undefined4DataType.dataType
                            : ptrs.containsKey(tn) ? ptrs.get(tn)
                            : "keep".equals(tn) ? null
                            : parseType(tn, ptrs, dtm);
                    int idx = Integer.parseInt(f[1].trim());
                    if (fn != null && idx >= fn.getParameterCount()) {
                        // a locked empty signature stops the decompiler from inferring params: unlock it first
                        if (fn.getParameterCount() == 0) fn.setSignatureSource(SourceType.DEFAULT);
                        commitDecompilerParams(fn);
                    }
                    if ("keep".equals(tn) && fn != null && idx < fn.getParameterCount()) {
                        // rename only, keep the existing type and storage
                        try { fn.getParameter(idx).setName(f[3].trim(), SourceType.USER_DEFINED); applied++; }
                        catch (Exception e) { printerr(f[0] + " rename: " + e.getMessage()); failed++; }
                        continue;
                    }
                    if (fn == null || dt == null || idx >= fn.getParameterCount()) { printerr("cannot type " + f[0]); failed++; continue; }
                    Parameter prm = fn.getParameter(idx);
                    try {
                        prm.setDataType(dt, SourceType.USER_DEFINED);
                        if (f.length > 3 && !f[3].trim().isEmpty()) prm.setName(f[3].trim(), SourceType.USER_DEFINED);
                        applied++;
                    } catch (Exception e) {
                        // Stale/overlapping committed params (e.g. a 4-byte param_1 overlapping param_2):
                        // drop all params, recommit from the decompiler, and retry once.
                        try {
                            String nm = f.length > 3 && !f[3].trim().isEmpty() ? f[3].trim() : "this";
                            mergeFarPointerParam(fn, idx, dt, nm);
                            applied++;
                            println("ApplyIzzyTypes: merged split far pointer in " + f[0]);
                        } catch (Exception e2) { printerr(f[0] + ": " + e.getMessage() + " / retry: " + e2.getMessage()); failed++; }
                    }
                }
            }
        }
        println("ApplyIzzyTypes: applied " + applied + " parameter types, failed " + failed);
        applySignatures(new File(typesDir, "signatures.csv"), ptrs, dtm);
    }

    // The decompiler sometimes splits a far pointer argument into two 16-bit params (offset at S, segment at S+2).
    // Re-infer unlocked params, then replace params idx and idx+1 by one 4-byte param of type dt at the same offset,
    // keeping every other parameter's storage, using custom storage.
    void mergeFarPointerParam(Function fn, int idx, DataType dt, String name) throws Exception {
        fn.setSignatureSource(SourceType.DEFAULT);
        if (fn.getParameterCount() <= idx) {
            for (int pi = fn.getParameterCount() - 1; pi >= 0; pi--) fn.removeParameter(pi);
            commitDecompilerParams(fn);
        }
        Parameter[] old = fn.getParameters();
        if (old.length <= idx) throw new Exception("no params after re-inference");
        int base = old[idx].getStackOffset();
        java.util.List<ghidra.program.model.listing.Variable> nl = new java.util.ArrayList<>();
        for (int i = 0; i < old.length; i++) {
            if (i == idx) {
                nl.add(new ghidra.program.model.listing.ParameterImpl(name, dt,
                        new ghidra.program.model.listing.VariableStorage(currentProgram, base, 4), currentProgram));
                continue;
            }
            if (old[i].isStackVariable() && old[i].getStackOffset() >= base && old[i].getStackOffset() < base + 4) continue; // swallowed half
            nl.add(new ghidra.program.model.listing.ParameterImpl(old[i].getName(), old[i].getDataType(),
                    old[i].getVariableStorage(), currentProgram));
        }
        fn.replaceParameters(nl, Function.FunctionUpdateType.CUSTOM_STORAGE, true, SourceType.USER_DEFINED);
    }

    // signatures.csv: address,returnType,params   params = "Type name; Type name; ..."
    // Types: void, int8/uint8, int16/uint16, int32/uint32, char*, void*, or a struct name (meaning far pointer to it).
    DataType parseType(String t, Map<String, DataType> ptrs, DataTypeManager dtm) {
        t = t.trim();
        switch (t) {
            case "void": return VoidDataType.dataType;
            case "char*": return new PointerDataType(CharDataType.dataType, 4, dtm);
            case "void*": return new PointerDataType(VoidDataType.dataType, 4, dtm);
            case "bool": return ShortDataType.dataType;
        }
        DataType p = prim(t, dtm);
        if (p != null) return p;
        DataType s = ptrs.get(t.replace("*", ""));
        return s != null ? s : Undefined2DataType.dataType;
    }

    void applySignatures(File file, Map<String, DataType> ptrs, DataTypeManager dtm) throws Exception {
        if (!file.exists()) return;
        int ok = 0, bad = 0;
        try (BufferedReader r = new BufferedReader(new FileReader(file))) {
            String s; boolean first = true;
            while ((s = r.readLine()) != null) {
                if (first) { first = false; continue; }
                if (s.trim().isEmpty()) continue;
                String[] f = s.replace("\"", "").split(",", 3);
                Address a = currentProgram.getAddressFactory().getAddress(f[0].trim());
                Function fn = a == null ? null : getFunctionAt(a);
                if (fn == null) { bad++; continue; }
                FunctionDefinitionDataType def = new FunctionDefinitionDataType(fn.getName());
                def.setReturnType(parseType(f[1], ptrs, dtm));
                java.util.List<ParameterDefinition> pl = new java.util.ArrayList<>();
                if (f.length > 2 && !f[2].trim().isEmpty()) {
                    for (String ps : f[2].split(";")) {
                        ps = ps.trim(); if (ps.isEmpty()) continue;
                        int sp = ps.lastIndexOf(' ');
                        String ty = sp > 0 ? ps.substring(0, sp) : ps;
                        String nm = sp > 0 ? ps.substring(sp + 1) : "p" + pl.size();
                        pl.add(new ParameterDefinitionImpl(nm, parseType(ty, ptrs, dtm), null));
                    }
                }
                def.setArguments(pl.toArray(new ParameterDefinition[0]));
                String conv = fn.getCallingConventionName();   // e.g. __stdcall16far (program-specific; keep it)
                ghidra.app.cmd.function.ApplyFunctionSignatureCmd cmd =
                        new ghidra.app.cmd.function.ApplyFunctionSignatureCmd(a, def, SourceType.USER_DEFINED);
                if (cmd.applyTo(currentProgram, monitor)) {
                    try { fn.setCallingConvention(conv); } catch (Exception ignore) { }
                    // MSVC 16-bit far calls push right-to-left in 2-byte slots: the first parameter is at stack offset 4
                    // (after the far return address) and each following one starts right after the previous one.
                    // Ghidra's convention pads 2-byte params to 4, so pin the real storage explicitly.
                    try {
                        fn.setCustomVariableStorage(true);
                        int off = 4;
                        for (Parameter prm : fn.getParameters()) {
                            int len = Math.max(2, prm.getDataType().getLength());
                            prm.setDataType(prm.getDataType(),
                                    new ghidra.program.model.listing.VariableStorage(currentProgram, off, len), true, SourceType.USER_DEFINED);
                            off += len;
                        }
                    } catch (Exception e) { printerr("storage " + f[0] + ": " + e.getMessage()); }
                    ok++;
                } else { printerr("signature " + f[0] + ": " + cmd.getStatusMsg()); bad++; }
            }
        }
        println("ApplyIzzyTypes: applied " + ok + " signatures, failed " + bad);
    }
}
