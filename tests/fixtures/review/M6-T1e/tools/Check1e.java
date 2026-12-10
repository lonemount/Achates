import achates.ir.Ir;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import java.nio.file.Files;
import java.util.ArrayList;
import java.util.List;

/**
 * Reviewer driver of review/M6-T1e (no fixture): each IR document named on the command line through the product's checker
 * (OwnChecker.check, the install's own jar), in one JVM. One line per document, then one line per method entry:
 *   doc <file name>                          (a manifest was written)
 *   doc <file name> NO MANIFEST: <message>   (the checker refused the document: invalid, a name, or a limit of docs/ownership.md section 1)
 *   method <id> ACCEPTED reads=<names> writes=<names>
 *   method <id> REJECTED <code>[:<detail>]@<line> ...
 */
public final class Check1e {
    public static void main(String[] args) throws Exception {
        for (String a : args) {
            java.nio.file.Path f = java.nio.file.Path.of(a);
            String name = f.getFileName().toString();
            Checked c;
            try {
                c = OwnChecker.check(Files.readAllBytes(f));
            } catch (Exception e) {
                String m = String.valueOf(e.getMessage()).replace('\n', ' ');
                System.out.println("doc " + name + " NO MANIFEST: " + (m.length() > 240 ? m.substring(0, 240) : m));
                continue;
            }
            System.out.println("doc " + name);
            for (Manifest.Entry e : c.manifest().methods()) {
                if (e instanceof Manifest.Accepted ok) {
                    System.out.println("method " + ok.id() + " ACCEPTED reads=" + String.join(",", ok.reads()) + " writes=" + String.join(",", ok.writes()));
                } else if (e instanceof Manifest.Rejected no) {
                    List<String> rs = new ArrayList<>();
                    for (Ir.Reason r : no.reasons()) {
                        rs.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + "@" + r.line().map(String::valueOf).orElse(""));
                    }
                    System.out.println("method " + no.id() + " REJECTED " + String.join(" ", rs));
                }
            }
        }
    }
}
