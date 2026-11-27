// Recomputes bodies of functions whose body is suspiciously small (<= 2 bytes) although real code follows
// the entry (happens when a function is created by name before its code was disassembled).
//@category Izzy
import ghidra.app.cmd.disassemble.DisassembleCommand;
import ghidra.app.cmd.function.CreateFunctionCmd;
import ghidra.app.script.GhidraScript;
import ghidra.program.model.lang.Register;
import ghidra.program.model.lang.RegisterValue;
import ghidra.program.model.listing.Function;

import java.math.BigInteger;
import java.util.ArrayList;
import java.util.List;

public class FixFunctionBodies extends GhidraScript {
    @Override
    protected void run() throws Exception {
        Register opsize = currentProgram.getProgramContext().getRegister("opsize");
        Register addrsize = currentProgram.getProgramContext().getRegister("addrsize");
        List<Function> small = new ArrayList<>();
        for (Function f : currentProgram.getFunctionManager().getFunctions(true)) {
            if (!f.isExternal() && f.getBody().getNumAddresses() <= 2) small.add(f);
        }
        int fixed = 0;
        for (Function f : small) {
            DisassembleCommand cmd = new DisassembleCommand(f.getEntryPoint(), null, true);
            if (opsize != null && addrsize != null) {
                cmd.setInitialContext(new RegisterValue(currentProgram.getProgramContext().getBaseContextRegister())
                        .assign(opsize, BigInteger.ZERO).assign(addrsize, BigInteger.ZERO));
            }
            cmd.applyTo(currentProgram, monitor);
            long before = f.getBody().getNumAddresses();
            CreateFunctionCmd.fixupFunctionBody(currentProgram, f, monitor);
            long after = f.getBody().getNumAddresses();
            if (after > before) { fixed++; println("FixFunctionBodies: " + f.getName() + " " + before + " -> " + after + " bytes"); }
        }
        if (fixed > 0) analyzeChanges(currentProgram);
        println("FixFunctionBodies: fixed " + fixed + " of " + small.size() + " tiny functions");
    }
}
