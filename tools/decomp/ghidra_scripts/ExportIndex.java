// Writes index.tsv: one row per function with size, callers, callees, imported APIs and referenced strings.
// Usage (postScript arg): output directory.
//@category Export
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.data.StringDataInstance;
import ghidra.program.model.listing.Data;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Reference;

import java.io.File;
import java.io.PrintWriter;
import java.util.Set;
import java.util.TreeSet;

public class ExportIndex extends GhidraScript {
    static String clean(String s) { return s.replace('\t', ' ').replace('\n', ' ').replace('\r', ' '); }

    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        File out = new File(args.length > 0 ? args[0] : "decomp_out");
        out.mkdirs();
        try (PrintWriter w = new PrintWriter(new File(out, "index.tsv"), "UTF-8")) {
            w.println("address\tname\tblock\tsize\tncallers\tcallers\tcallees\tapis\tstrings");
            for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
                if (f.isExternal() || f.isThunk()) continue;
                MemoryBlock blk = currentProgram.getMemory().getBlock(f.getEntryPoint());
                Set<String> callers = new TreeSet<>(), callees = new TreeSet<>(), apis = new TreeSet<>(), strs = new TreeSet<>();
                for (Function c : f.getCallingFunctions(monitor)) callers.add(c.getName());
                for (Function c : f.getCalledFunctions(monitor)) {
                    Function t = c.isThunk() ? c.getThunkedFunction(true) : c;
                    if (t != null && t.isExternal()) apis.add(t.getName());
                    else callees.add(c.getName());
                }
                for (Instruction ins : currentProgram.getListing().getInstructions(f.getBody(), true)) {
                    for (Reference ref : ins.getReferencesFrom()) {
                        Address to = ref.getToAddress();
                        Data d = currentProgram.getListing().getDataContaining(to);
                        if (d != null && d.hasStringValue()) {
                            String sv = StringDataInstance.getStringDataInstance(d).getStringValue();
                            if (sv != null && sv.length() >= 3) strs.add("\"" + clean(sv.length() > 40 ? sv.substring(0, 40) : sv) + "\"");
                        }
                    }
                }
                w.printf("%s\t%s\t%s\t%d\t%d\t%s\t%s\t%s\t%s%n", f.getEntryPoint(), f.getName(),
                        blk == null ? "?" : blk.getName(), f.getBody().getNumAddresses(), callers.size(),
                        String.join(" ", callers), String.join(" ", callees), String.join(" ", apis), clean(String.join(" ", strs)));
            }
        }
        println("ExportIndex: wrote " + new File(out, "index.tsv"));
    }
}
