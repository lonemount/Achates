import java.nio.file.*;
import java.util.*;
import java.util.regex.*;
import org.objectweb.asm.*;

/**
 * Probe (M6-T2a redesign r1, docs/notes/m6-t2a-r1.md, section 1): the platform calls of each method, by exact owner, name and
 * descriptor, grouped by the set of calls.
 *   Calls classes <dir>     every class file under <dir>, read with the pinned ASM
 *   Calls shapes <file>     the "shape" lines of tests/fixtures/review/M6-T2a/expected/probes.txt (the reviewer's pin)
 * A platform call is an invoke instruction whose owner starts with "java/" or "kotlin/", other than java/lang/Object.<init>()V and
 * kotlin/jvm/internal/Intrinsics.checkNotNullParameter (L29's, on every reference parameter). The method is named by its class and
 * name (the class only when it is not the file's facade, *Kt).
 */
public class Calls {
    public static void main(String[] a) throws Exception {
        Map<String, Set<String>> calls = new LinkedHashMap<>();
        if (a[0].equals("classes")) {
            List<Path> files;
            try (var s = Files.walk(Path.of(a[1]))) { files = s.filter(p -> p.toString().endsWith(".class")).sorted().toList(); }
            for (Path f : files) {
                ClassReader r = new ClassReader(Files.readAllBytes(f));
                String owner = r.getClassName();
                r.accept(new ClassVisitor(Opcodes.ASM9) {
                    @Override public MethodVisitor visitMethod(int acc, String name, String desc, String sig, String[] ex) {
                        String m = (owner.endsWith("Kt") ? "" : owner + ".") + name;
                        Set<String> set = calls.computeIfAbsent(m, k -> new TreeSet<>());
                        return new MethodVisitor(Opcodes.ASM9) {
                            @Override public void visitMethodInsn(int op, String o, String n, String d, boolean itf) { add(set, o + "." + n + d); }
                        };
                    }
                }, 0);
            }
        } else {
            Pattern call = Pattern.compile("invoke(?:static|virtual|special|interface) ((?:kotlin|java)/\\S+)");
            for (String line : Files.readAllLines(Path.of(a[1]))) {
                if (!line.startsWith("shape review/")) continue;
                int colon = line.indexOf(": ");
                String head = line.substring(6, colon);
                String m = head.startsWith("review/Unsigned2aKt.") ? head.substring(20, head.indexOf('(')) : head;
                Set<String> set = calls.computeIfAbsent(m, k -> new TreeSet<>());
                Matcher x = call.matcher(line.substring(colon + 2));
                while (x.find()) add(set, x.group(1));
            }
        }
        Map<String, List<String>> groups = new TreeMap<>(Comparator.comparing((String k) -> k.isEmpty() ? 0 : k.split(", ").length).thenComparing(k -> k));
        calls.forEach((m, set) -> groups.computeIfAbsent(String.join(", ", set), k -> new ArrayList<>()).add(m));
        groups.forEach((k, ms) -> System.out.println("{" + (k.isEmpty() ? "" : k) + "}" + (k.isEmpty() ? " (no platform call)" : "") + "\n    " + String.join(" ", ms)));
    }

    static void add(Set<String> set, String c) {
        if ((c.startsWith("java/") || c.startsWith("kotlin/")) && !c.equals("java/lang/Object.<init>()V")
                && !c.startsWith("kotlin/jvm/internal/Intrinsics.checkNotNullParameter(")) set.add(c);
    }
}
