// Dumps far-pointer vtables (offset16, segment16) at the given addresses until the first entry that is not a function.
// Usage: -postScript ExportVtables.java <outFile> <addr> [<addr> ...]
//@category Izzy
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;
import ghidra.program.model.mem.Memory;

import java.io.File;
import java.io.PrintWriter;

public class ExportVtables extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        Memory mem = currentProgram.getMemory();
        try (PrintWriter w = new PrintWriter(new File(args[0]), "UTF-8")) {
            w.println("vtable\tslot\ttarget\tname");
            for (int i = 1; i < args.length; i++) {
                Address vt = currentProgram.getAddressFactory().getAddress(args[i]);
                for (int slot = 0; slot < 64; slot++) {
                    Address e = vt.add(slot * 4);
                    int off = mem.getShort(e) & 0xffff;
                    int seg = mem.getShort(e.add(2)) & 0xffff;
                    Address t = currentProgram.getAddressFactory().getAddress(String.format("%04x:%04x", seg, off));
                    Function f = t == null ? null : getFunctionAt(t);
                    if (f == null) {
                        if (t != null && currentProgram.getListing().getInstructionAt(t) != null) {
                            f = createFunction(t, null);
                        }
                    }
                    if (f == null) break;
                    w.printf("%s\t%d\t%s\t%s%n", vt, slot, t, f.getName());
                }
            }
        }
        println("ExportVtables: done");
    }
}
