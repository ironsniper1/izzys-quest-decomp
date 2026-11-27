// Writes <block>.asm listings (address, bytes, instruction, label/function headers) for every memory block with code.
// Usage (postScript arg): output directory.
//@category Export
import ghidra.app.script.GhidraScript;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.Instruction;
import ghidra.program.model.listing.InstructionIterator;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.program.model.symbol.Symbol;

import java.io.File;
import java.io.PrintWriter;

public class ExportAsm extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        File out = new File(args.length > 0 ? args[0] : "decomp_out");
        out.mkdirs();
        int n = 0;
        for (MemoryBlock blk : currentProgram.getMemory().getBlocks()) {
            if (!blk.isExecute() && !blk.getName().startsWith("Code")) continue;
            try (PrintWriter w = new PrintWriter(new File(out, blk.getName() + ".asm"), "UTF-8")) {
                InstructionIterator it = currentProgram.getListing().getInstructions(blk.getStart(), true);
                while (it.hasNext()) {
                    Instruction ins = it.next();
                    if (!blk.contains(ins.getAddress())) break;
                    Function f = getFunctionAt(ins.getAddress());
                    if (f != null) { w.println(); w.println("; ==== " + f.getName() + " ===="); }
                    else {
                        Symbol s = getSymbolAt(ins.getAddress());
                        if (s != null) w.println(s.getName() + ":");
                    }
                    StringBuilder hex = new StringBuilder();
                    for (byte b : ins.getBytes()) hex.append(String.format("%02x", b & 0xff));
                    w.printf("%s  %-16s %s%n", ins.getAddress(), hex, ins);
                    n++;
                }
            }
        }
        println("ExportAsm: " + n + " instructions -> " + out);
    }
}
