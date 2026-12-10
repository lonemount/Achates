import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * M4-T4a review: the driver of the second emitter (Reemit4) on documents with objects.
 *
 * <pre>
 *   Objects4 emit <lean-reserved.txt> <out dir> <doc.ir.json>...
 *       emits each document (its facts from the stand-in checker Facts4, the rejections of `<stem>.facts.json` beside it when there
 *       is one) to <out>/<stem>/{Types,Consts,Funs,Bridge,Main}.lean. Prints "emitted N" and, with -Dtrace, the clause counters.
 *   Objects4 examples <docs/ir-spec.md> <lean-reserved.txt> <out dir> <name>...
 *       extracts the example documents `<!-- example-m4: valid/<name> -->` of the IR text and emits each to <out>/<name>/.
 *   Objects4 defs <author .lean>... -- <second Funs.lean>...
 *       compares the `def` blocks (by name, the text from the def line to the next blank line, `partial_fixpoint` included) of the
 *       author's hand-written Lean with the second emitter's: prints "defs same N, differ M: <names>, author only: ..., second only: ...".
 *       A `#eval`, a comment line or a `set_option` is not a def.
 * </pre>
 * Exit 0 when the mode did its work (`defs` exits 0 whatever it finds: run.sh pins the names).
 */
public final class Objects4 {
    public static void main(String[] a) throws Exception {
        switch (a[0]) {
            case "emit" -> {
                Reemit4 r4 = new Reemit4(Path.of(a[1]));
                Path out = Path.of(a[2]);
                int n = 0;
                for (int i = 3; i < a.length; i++) {
                    Path doc = Path.of(a[i]);
                    String stem = doc.getFileName().toString().replace(".ir.json", "");
                    Path side = doc.resolveSibling(stem + ".facts.json");
                    emit(r4, Files.readString(doc), Files.isRegularFile(side) ? Files.readString(side) : null, out.resolve(stem));
                    n++;
                }
                System.out.println("emitted " + n);
                if (Reemit4.TRACE) System.out.print(Reemit4.trace());
            }
            case "examples" -> {
                Reemit4 r4 = new Reemit4(Path.of(a[2]));
                Path out = Path.of(a[3]);
                String spec = Files.readString(Path.of(a[1]));
                int n = 0;
                for (int i = 4; i < a.length; i++) {
                    Matcher m = Pattern.compile("<!-- example-m4: valid/" + Pattern.quote(a[i]) + " -->\n```json\n(.*?)\n```", Pattern.DOTALL).matcher(spec);
                    if (!m.find()) throw new IllegalStateException("no example " + a[i] + " in " + a[1]);
                    emit(r4, m.group(1), null, out.resolve(a[i]));
                    n++;
                }
                System.out.println("emitted " + n);
                if (Reemit4.TRACE) System.out.print(Reemit4.trace());
            }
            case "defs" -> {
                Map<String, String> author = new TreeMap<>(), second = new TreeMap<>();
                boolean sep = false;
                for (int i = 1; i < a.length; i++) {
                    if (a[i].equals("--")) { sep = true; continue; }
                    defs(Files.readString(Path.of(a[i])), sep ? second : author);
                }
                List<String> same = new ArrayList<>(), differ = new ArrayList<>(), onlyA = new ArrayList<>(), onlyS = new ArrayList<>();
                for (String k : author.keySet()) {
                    if (!second.containsKey(k)) onlyA.add(k);
                    else if (author.get(k).equals(second.get(k))) same.add(k);
                    else { differ.add(k); System.out.println("--- " + k + " (author)\n" + author.get(k) + "--- " + k + " (second)\n" + second.get(k)); }
                }
                for (String k : second.keySet()) if (!author.containsKey(k)) onlyS.add(k);
                System.out.println("defs same " + same.size() + ", differ " + differ.size() + ": " + String.join(" ", differ) + ", author only: " + String.join(" ", onlyA) + ", second only: " + String.join(" ", onlyS));
            }
            default -> { System.err.println("usage: Objects4 emit <reserved> <out> <doc>... | examples <ir-spec.md> <reserved> <out> <name>... | defs <author>... -- <second>..."); System.exit(2); }
        }
    }

    @SuppressWarnings("unchecked")
    static void emit(Reemit4 r4, String json, String sideJson, Path dir) throws Exception {
        Map<String, Object> document = Spec2.m(Spec2.Json.parse(json));
        Map<String, List<Map<String, Object>>> rejected = null;
        if (sideJson != null) {
            Map<String, Object> side = Spec2.m(Spec2.Json.parse(sideJson));
            rejected = new LinkedHashMap<>();
            Object r = side.get("rejected");
            if (r != null) for (var e : Spec2.m(r).entrySet()) { List<Map<String, Object>> rs = new ArrayList<>(); for (Object x : Spec2.l(e.getValue())) rs.add(Spec2.m(x)); rejected.put(e.getKey(), rs); }
        }
        Facts4 facts = new Facts4(document, r4, rejected);
        Map<String, String> modules;
        try { modules = r4.emit(document, facts); }
        catch (RuntimeException e) { throw new IllegalStateException(dir.getFileName() + ": " + e.getMessage(), e); }
        Files.createDirectories(dir);
        for (var e : modules.entrySet()) Files.writeString(dir.resolve(e.getKey() + ".lean"), e.getValue());
    }

    /** The def blocks of a Lean text by name: from a `def <name>` line to the next blank line; with -Dnolines the `-- line N` trailers are dropped (the author's Lean leaves some out). */
    static void defs(String text, Map<String, String> out) {
        if (System.getProperty("nolines") != null) text = text.replaceAll("  -- line [0-9]+(?=\n)", "");
        String[] lines = text.split("\n", -1);
        int i = 0;
        while (i < lines.length) {
            String line = lines[i];
            if (line.startsWith("def ")) {
                String name = line.substring(4, line.indexOf(' ', 4) > 0 ? line.indexOf(' ', 4) : line.length());
                StringBuilder sb = new StringBuilder();
                int j = i;
                while (j < lines.length && !lines[j].isEmpty()) { sb.append(lines[j]).append('\n'); j++; }
                if (out.containsKey(name)) throw new IllegalStateException("the def " + name + " twice");
                out.put(name, sb.toString());
                i = j;
            } else i++;
        }
    }
}
