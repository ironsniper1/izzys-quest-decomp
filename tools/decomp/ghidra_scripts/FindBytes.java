// Searches loaded (relocated) memory for byte patterns. Args: hex strings like 22481810.
//@category Izzy
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.Function;

public class FindBytes extends GhidraScript {
    @Override
    protected void run() throws Exception {
        for (String hex : getScriptArgs()) {
            byte[] pat = new byte[hex.length() / 2];
            for (int i = 0; i < pat.length; i++) pat[i] = (byte) Integer.parseInt(hex.substring(2 * i, 2 * i + 2), 16);
            Address[] hits = findBytes(currentProgram.getMinAddress(), toPattern(pat), 50);
            for (Address a : hits) {
                Function f = getFunctionContaining(a);
                println("FindBytes " + hex + " at " + a + " in " + (f == null ? "(no function)" : f.getName())
                        + " block " + currentProgram.getMemory().getBlock(a).getName());
            }
            if (hits.length == 0) println("FindBytes " + hex + ": none");
        }
    }
    static String toPattern(byte[] b) {
        StringBuilder sb = new StringBuilder();
        for (byte x : b) sb.append(String.format("\\x%02x", x & 0xff));
        return sb.toString();
    }
}
