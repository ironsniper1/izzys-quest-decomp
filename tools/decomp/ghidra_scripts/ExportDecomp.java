// Headless post-analysis script: writes decompiled C for every function, one file per memory block (segment),
// plus functions.csv (address, name, size, block).
// Usage (postScript arg): output directory.
//@category Export
import ghidra.app.script.GhidraScript;
import ghidra.app.decompiler.DecompInterface;
import ghidra.app.decompiler.DecompileOptions;
import ghidra.app.decompiler.DecompileResults;
import ghidra.program.model.listing.Function;
import ghidra.program.model.mem.MemoryBlock;

import java.io.File;
import java.io.PrintWriter;
import java.util.HashMap;
import java.util.Map;

public class ExportDecomp extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        File out = new File(args.length > 0 ? args[0] : "decomp_out");
        out.mkdirs();

        DecompInterface ifc = new DecompInterface();
        ifc.setOptions(new DecompileOptions());
        ifc.toggleCCode(true);
        ifc.toggleSyntaxTree(false);
        if (!ifc.openProgram(currentProgram)) {
            printerr("decompiler failed to open program: " + ifc.getLastMessage());
            return;
        }

        Map<String, PrintWriter> writers = new HashMap<>();
        int ok = 0, failed = 0;
        try (PrintWriter csv = new PrintWriter(new File(out, "functions.csv"), "UTF-8")) {
            csv.println("address,name,size,block,decompiled");
            for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
                if (monitor.isCancelled()) break;
                if (f.isExternal() || f.isThunk()) continue;
                MemoryBlock blk = currentProgram.getMemory().getBlock(f.getEntryPoint());
                String bname = (blk == null ? "unknown" : blk.getName()).replaceAll("[^A-Za-z0-9_.-]", "_");
                PrintWriter w = writers.get(bname);
                if (w == null) {
                    w = new PrintWriter(new File(out, bname + ".c"), "UTF-8");
                    w.println("// Decompiled by Ghidra from " + currentProgram.getName() + ", block " + bname);
                    writers.put(bname, w);
                }
                DecompileResults res = ifc.decompileFunction(f, 60, monitor);
                boolean good = res != null && res.decompileCompleted() && res.getDecompiledFunction() != null;
                w.println();
                w.println("// ==== " + f.getEntryPoint() + "  " + f.getName(true) + " ====");
                if (good) { w.println(res.getDecompiledFunction().getC()); ok++; }
                else { w.println("// decompilation failed: " + (res == null ? "null" : res.getErrorMessage())); failed++; }
                csv.printf("%s,\"%s\",%d,%s,%s%n", f.getEntryPoint(), f.getName(true).replace("\"", "\"\""),
                        f.getBody().getNumAddresses(), bname, good);
            }
        } finally {
            for (PrintWriter w : writers.values()) w.close();
            ifc.dispose();
        }
        println("ExportDecomp: " + ok + " functions decompiled, " + failed + " failed -> " + out.getAbsolutePath());
    }
}
