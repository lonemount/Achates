package achates.own;

import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * The reviewer step of M6-T4b: every document of tools/docs4b.py through the product's validator (IrValidator) and, when valid, the
 * product's checker (OwnChecker), in one JVM. One line per fact, pinned in expected/judge.txt and read against expect.txt by
 * tools/judge4b.py. In the package achates.own so that the class kinds of Checked are read as the checker keeps them.
 *
 * Usage: Judge4b <docs dir>
 */
public final class Judge4b {
    public static void main(String[] args) throws Exception {
        Path dir = Path.of(args[0]);
        List<Path> docs;
        try (Stream<Path> s = Files.list(dir)) {
            docs = s.filter(p -> p.getFileName().toString().endsWith(".ir.json")).sorted().toList();
        }
        StringBuilder out = new StringBuilder();
        for (Path p : docs) {
            String name = p.getFileName().toString().replace(".ir.json", "");
            byte[] bytes = Files.readAllBytes(p);
            out.append("doc ").append(name).append('\n');
            List<IrError> errors = IrValidator.validate(bytes);
            if (!errors.isEmpty()) {
                TreeSet<String> rules = new TreeSet<>();
                for (IrError e : errors) rules.add(e.rule());
                out.append("invalid ").append(rules.toString()).append('\n');
                for (IrError e : errors) {
                    out.append("  ").append(e.rule()).append(' ').append(e.pointer()).append(' ').append(e.message()).append('\n');
                }
                continue;
            }
            out.append("valid\n");
            Ir.Document doc = IrReader.read(bytes);
            // The writer's canonical form (2.6.1: sealed then permitted after fields; 3.3: narrow after value, before line) re-validates
            // and reads back equal.
            byte[] written = IrWriter.write(doc);
            String text = new String(written, StandardCharsets.UTF_8);
            List<String> writer = new ArrayList<>();
            if (!IrValidator.validate(written).isEmpty()) writer.add("the written document does not validate");
            if (!IrReader.read(written).equals(doc)) writer.add("the written document reads back differently");
            if (text.contains("\"permitted\"") && !java.util.regex.Pattern.compile("\\]\\s*,\\s*\"sealed\":\\s*true,\\s*\"permitted\":\\s*\\[").matcher(text).find()) writer.add("sealed/permitted not after fields in that order");
            if (text.contains("\"sealed\"") && java.util.regex.Pattern.compile("\"permitted\"[^\\n]*\\n\\s*\"sealed\"").matcher(text).find()) writer.add("permitted before sealed");
            if (text.contains("\"narrow\"") && !java.util.regex.Pattern.compile("\"narrow\":true(,\"line\":[0-9]+)?\\}").matcher(text).find()) writer.add("narrow not after value and before line");
            if (text.contains("\"sealed\":false") || text.contains("\"narrow\":false")) writer.add("false is not a spelling");
            out.append(writer.isEmpty() ? "writer ok\n" : "writer FAIL " + writer + "\n");
            Checked checked;
            try {
                checked = OwnChecker.check(doc);
            } catch (OwnException e) {
                out.append("no-manifest ").append(e.getMessage()).append('\n');
                continue;
            }
            checked.classes().forEach((cls, kind) -> out.append("kind ").append(cls).append(' ').append(kind).append('\n'));
            for (Ir.Method m : doc.methods()) {
                String id = m.id();
                var acc = checked.accepted(id);
                var rej = checked.rejected(id);
                if (acc.isPresent()) {
                    var a = acc.get();
                    out.append("method ").append(id).append(" ACCEPT reads=").append(a.reads()).append(" writes=").append(a.writes())
                            .append(" assumes=").append(a.assumes()).append(" externals=").append(a.externals()).append(" returns=").append(a.returns().kind()).append('\n');
                } else if (rej.isPresent()) {
                    List<String> reasons = new ArrayList<>();
                    for (Ir.Reason r : rej.get().reasons()) {
                        reasons.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.line().map(l -> "@" + l).orElse(""));
                    }
                    out.append("method ").append(id).append(" REJECT ").append(reasons).append('\n');
                } else {
                    out.append("method ").append(id).append(" MISSING\n");
                }
            }
        }
        System.out.print(out);
    }
}
