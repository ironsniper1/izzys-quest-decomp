// Applies function names + plate comments from tools\decomp\names.csv (address,name,area,comment).
// The CSV is the single source of truth for naming progress; see tools\decomp\TECHNICAL_NOTES.md.
//@category Izzy
import ghidra.app.script.GhidraScript;
import ghidra.program.model.address.Address;
import ghidra.program.model.listing.CodeUnit;
import ghidra.program.model.listing.Function;
import ghidra.program.model.symbol.SourceType;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.util.ArrayList;
import java.util.List;

public class ApplyIzzyNames extends GhidraScript {

    static List<String> splitCsv(String line) {
        List<String> out = new ArrayList<>();
        StringBuilder sb = new StringBuilder();
        boolean q = false;
        for (int i = 0; i < line.length(); i++) {
            char c = line.charAt(i);
            if (q) {
                if (c == '"' && i + 1 < line.length() && line.charAt(i + 1) == '"') { sb.append('"'); i++; }
                else if (c == '"') q = false;
                else sb.append(c);
            } else if (c == '"') q = true;
            else if (c == ',') { out.add(sb.toString()); sb.setLength(0); }
            else sb.append(c);
        }
        out.add(sb.toString());
        return out;
    }

    @Override
    protected void run() throws Exception {
        String[] args = getScriptArgs();
        File csv = args.length > 0 ? new File(args[0])
                : new File(getSourceFile().getParentFile().getParentFile().getFile(false), "names.csv");
        int ok = 0, missing = 0, line = 0;
        try (BufferedReader r = new BufferedReader(new FileReader(csv))) {
            String s;
            while ((s = r.readLine()) != null) {
                line++;
                if (line == 1 || s.trim().isEmpty() || s.startsWith("#")) continue;
                List<String> f = splitCsv(s);
                if (f.size() < 2) continue;
                Address a = currentProgram.getAddressFactory().getAddress(f.get(0).trim());
                Function fn = a == null ? null : getFunctionAt(a);
                if (fn == null && a != null) {
                    fn = createFunction(a, null);           // name may point at code Ghidra did not mark as a function
                }
                if (fn == null) { printerr("no function at " + f.get(0)); missing++; continue; }
                fn.setName(f.get(1).trim(), SourceType.USER_DEFINED);
                String comment = f.size() > 3 ? f.get(3).trim() : "";
                String area = f.size() > 2 ? f.get(2).trim() : "";
                if (!comment.isEmpty() || !area.isEmpty()) {
                    currentProgram.getListing().setComment(a, CodeUnit.PLATE_COMMENT,
                            (area.isEmpty() ? "" : "[" + area + "] ") + comment);
                }
                ok++;
            }
        }
        println("ApplyIzzyNames: renamed " + ok + ", missing " + missing + " from " + csv);
    }
}
