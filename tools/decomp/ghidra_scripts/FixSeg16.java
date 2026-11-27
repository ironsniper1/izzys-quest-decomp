// Segment 1 of IZZY.EXE has NE flag 0x2000, which makes the loader decode it with 32-bit operand/address size.
// The code is plain 16-bit (Win16 far prologues). This script forces opsize=addrsize=0 over the given blocks,
// clears and re-disassembles them from every known function entry, rebuilds function bodies, and re-runs analysis.
// Usage: -postScript FixSeg16.java [blockName ...]   (default: Code1)
//@category Izzy
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.program.model.address.Address;
import ghidra.program.model.address.AddressSet;
import ghidra.program.model.lang.Register;
import ghidra.program.model.lang.RegisterValue;
import ghidra.program.model.listing.Function;
import ghidra.program.model.listing.ProgramContext;
import ghidra.program.model.mem.MemoryBlock;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.symbol.SourceType;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;

public class FixSeg16 extends GhidraScript {
    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        String[] blocks = args.length > 0 ? args : new String[] {"Code1"};
        ProgramContext ctx = currentProgram.getProgramContext();
        Register opsize = ctx.getRegister("opsize");
        Register addrsize = ctx.getRegister("addrsize");
        if (opsize == null || addrsize == null) { printerr("context registers not found"); return; }

        for (String bn : blocks) {
            MemoryBlock blk = currentProgram.getMemory().getBlock(bn);
            if (blk == null) { printerr("no block " + bn); continue; }
            AddressSet set = new AddressSet(blk.getStart(), blk.getEnd());

            // remember functions (entry + name + whether user-named)
            List<Address> entries = new ArrayList<>();
            List<String> names = new ArrayList<>();
            List<Boolean> user = new ArrayList<>();
            for (Function f : currentProgram.getFunctionManager().getFunctions(set, true)) {
                entries.add(f.getEntryPoint());
                names.add(f.getName());
                user.add(f.getSymbol().getSource() == SourceType.USER_DEFINED || f.getSymbol().getSource() == SourceType.IMPORTED);
            }
            for (Address a : entries) currentProgram.getFunctionManager().removeFunction(a);
            clearListing(set);

            ctx.setValue(opsize, blk.getStart(), blk.getEnd(), BigInteger.ZERO);
            ctx.setValue(addrsize, blk.getStart(), blk.getEnd(), BigInteger.ZERO);

            int dis = 0;
            for (Address a : entries) {
                DisassembleCommand cmd = new DisassembleCommand(a, null, true);
                cmd.setInitialContext(new RegisterValue(ctx.getBaseContextRegister())
                        .assign(opsize, BigInteger.ZERO).assign(addrsize, BigInteger.ZERO));
                if (cmd.applyTo(currentProgram, monitor)) dis++;
            }
            int made = 0;
            for (int i = 0; i < entries.size(); i++) {
                CreateFunctionCmd cf = new CreateFunctionCmd(entries.get(i));
                if (cf.applyTo(currentProgram, monitor)) {
                    made++;
                    Function f = getFunctionAt(entries.get(i));
                    if (f != null && user.get(i)) f.setName(names.get(i), SourceType.USER_DEFINED);
                }
            }
            println("FixSeg16: " + bn + " re-disassembled from " + dis + " entries, recreated " + made + "/" + entries.size() + " functions");
        }
        analyzeChanges(currentProgram);
        println("FixSeg16: analysis updated");
    }
}
