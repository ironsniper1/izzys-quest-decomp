// Finds code Ghidra never reached (functions only called through far pointers / relocated tables):
// scans every undisassembled range in the Code blocks for 16-bit function prologues, disassembles there in
// 16-bit mode, creates functions, then re-runs analysis. Repeats until no new functions appear.
//   prologues: 8C D8 90 45 55 8B EC (Win16 far, exported style) | 45 55 8B EC (inc bp; push bp; mov bp,sp)
//              C8 xx xx 00 (ENTER n,0)                           | 55 8B EC (push bp; mov bp,sp)
//@category Izzy
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressRange;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.lang.Register;
import ghidra.program.model.lang.RegisterValue;
import ghidra.program.model.mem.MemoryBlock;

import java.math.BigInteger;

public class FindHiddenFunctions extends GhidraScript {
    @Override
    protected void run() throws Exception {
        Register opsize = currentProgram.getProgramContext().getRegister("opsize");
        Register addrsize = currentProgram.getProgramContext().getRegister("addrsize");
        int total = 0;
        for (int pass = 0; pass < 6; pass++) {
            int made = 0;
            for (MemoryBlock blk : currentProgram.getMemory().getBlocks()) {
                if (!blk.getName().startsWith("Code")) continue;
                AddressSet undefined = new AddressSet(blk.getStart(), blk.getEnd());
                undefined = undefined.subtract(currentProgram.getListing().getInstructions(true) == null ? new AddressSet()
                        : toSet(blk));
                for (AddressRange r : undefined) {
                    if (r.getLength() < 4) continue;
                    Address a = r.getMinAddress();
                    while (a.compareTo(r.getMaxAddress()) < 0) {
                        if (isPrologue(a) && currentProgram.getListing().getInstructionAt(a) == null
                                && currentProgram.getListing().getDefinedDataAt(a) == null) {
                            DisassembleCommand cmd = new DisassembleCommand(a, null, true);
                            if (opsize != null && addrsize != null) {
                                cmd.setInitialContext(new RegisterValue(currentProgram.getProgramContext().getBaseContextRegister())
                                        .assign(opsize, BigInteger.ZERO).assign(addrsize, BigInteger.ZERO));
                            }
                            cmd.applyTo(currentProgram, monitor);
                            if (getFunctionAt(a) == null && new CreateFunctionCmd(a).applyTo(currentProgram, monitor)) {
                                made++;
                                println("FindHiddenFunctions: new function at " + a);
                            }
                        }
                        a = a.add(1);
                    }
                }
            }
            if (made > 0) analyzeChanges(currentProgram);
            total += made;
            println("FindHiddenFunctions: pass " + pass + " created " + made);
            if (made == 0) break;
        }
        println("FindHiddenFunctions: total " + total + " new functions");
    }

    AddressSet toSet(MemoryBlock blk) {
        AddressSet s = new AddressSet();
        for (ghidra.program.model.listing.Instruction ins : currentProgram.getListing().getInstructions(
                new AddressSet(blk.getStart(), blk.getEnd()), true)) {
            s.add(ins.getMinAddress(), ins.getMaxAddress());
        }
        for (ghidra.program.model.listing.Data d : currentProgram.getListing().getDefinedData(
                new AddressSet(blk.getStart(), blk.getEnd()), true)) {
            s.add(d.getMinAddress(), d.getMaxAddress());
        }
        return s;
    }

    boolean isPrologue(Address a) {
        try {
            byte[] b = new byte[7];
            currentProgram.getMemory().getBytes(a, b);
            int b0 = b[0] & 0xff, b1 = b[1] & 0xff, b2 = b[2] & 0xff, b3 = b[3] & 0xff, b4 = b[4] & 0xff;
            if (b0 == 0x8c && b1 == 0xd8 && b2 == 0x90 && b3 == 0x45 && b4 == 0x55) return true;   // far exported style
            if (b0 == 0x45 && b1 == 0x55 && b2 == 0x8b && b3 == 0xec) return true;               // inc bp; push bp; mov bp,sp
            if (b0 == 0xc8 && b3 == 0x00 && (b1 | (b2 << 8)) < 0x2000) return true;              // ENTER n,0
            if (b0 == 0x55 && b1 == 0x8b && b2 == 0xec) {                                          // push bp; mov bp,sp
                // only if the previous byte ends a function (RETF/RET/RETF n) to avoid mid-function hits
                byte[] p = new byte[3];
                currentProgram.getMemory().getBytes(a.subtract(3), p);
                int q = p[2] & 0xff;
                return q == 0xcb || q == 0xc3 || (p[0] & 0xff) == 0xca || (p[0] & 0xff) == 0xc2 || q == 0x90 || q == 0x00;
            }
        } catch (Exception e) { }
        return false;
    }
}
