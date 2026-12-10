package achates.lift;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import java.util.stream.Stream;

/**
 * Reviewer's driver for M3-T1a (the text of docs/ir-spec.md for arrays, narrow types, null tests and void). It lives in the
 * package of the author's scratch kit (docs/notes/ir-spec-check-m3/src, compiled beside it) so that it can drive the two
 * lifters of that kit that were written from the text (the author's BlockLifter + Structurer, and Lift2, written by a session
 * that read only the text), the kit's validator and the kit's interpreter of section 4 against the JVM. The product's own
 * validator (achates validate-ir, frontend/ir of M3-T1b) judges every document a second time from run.sh.
 *
 * <pre>
 * Probe &lt;outDir&gt; &lt;file&gt;...        each file: Name.java (class p.A, javac; COMPILER=ecj for ECJ), Name.asm (a listing of
 *                                    docs/fixture-format.md section 7, the product's assembler), Name.kt (kotlinc; KOTLIN_LIB)
 * </pre>
 *
 * For each file it writes {@code <outDir>/<Name>.ir.json} (the author's lifter) and {@code <outDir>/<Name>.lift2.json} (the
 * second lifter), and prints one line: {@code ok NAME ...} or {@code FAIL NAME ...}. A file fails when the two lifters give
 * different bytes (the text has two readings), when the kit's validator refuses the document, or when the interpreter of
 * section 4 and the JVM differ on a lifted method (the text's meaning is not the bytecode's). -Dinputs=N bounds the inputs per
 * method (default 200), -Dseed the seed. Since C2-T1zs the bound lines of a fixture's header ({@code // bound: ...}) are read
 * ({@link Bounds}): the JVM comparison draws each argument inside the range its method states, both ends among them, and a
 * lifted method whose parameter sizes an array allocation without a bound fails its file. A method without a bound gets the
 * inputs it got before.
 */
final class Probe {
    public static void main(String[] a) throws Exception {
        if (a.length > 0 && a[0].equals("validate")) {
            validate(a);
            return;
        }
        Path out = Path.of(a[0]);
        Files.createDirectories(out);
        int limit = Integer.getInteger("inputs", 200);
        long seed = Long.getLong("seed", 7L);
        String compilerEnv = System.getenv("COMPILER") != null ? System.getenv("COMPILER") : "javac";
        int fails = 0;
        for (int i = 1; i < a.length; i++) {
            Path src = Path.of(a[i]);
            String name = src.getFileName().toString().replaceFirst("\\.[a-z]+$", "");
            String text = Files.readString(src);
            Path dir;
            List<String> classes = new ArrayList<>();
            String compiler;
            try {
                if (a[i].endsWith(".java")) {
                    compiler = compilerEnv;
                    String cls = className(text, name);
                    dir = compiler.equals("ecj") ? Ecj.compile(cls, text) : Proto.compile(cls, text);
                    classes.add(cls);
                } else if (a[i].endsWith(".asm")) {
                    compiler = "assembler";
                    Map<String, byte[]> cs = achates.fixture.Assembler.assemble(text);
                    dir = Files.createTempDirectory("m3-review-asm");
                    for (Map.Entry<String, byte[]> e : cs.entrySet()) {
                        Path f = dir.resolve(e.getKey() + ".class");
                        Files.createDirectories(f.getParent());
                        Files.write(f, e.getValue());
                        classes.add(e.getKey().replace('/', '.'));
                    }
                    java.util.Collections.sort(classes);
                } else if (a[i].endsWith(".kt")) {
                    compiler = "kotlinc";
                    String lib = System.getenv("KOTLIN_LIB");
                    if (lib == null) {
                        System.out.println("skip " + name + " (no KOTLIN_LIB)");
                        continue;
                    }
                    dir = SpecCheck3.compileKotlin(src, lib, classes);
                } else {
                    System.out.println("FAIL " + name + ": not a .java, .asm or .kt file");
                    fails++;
                    continue;
                }
            } catch (Exception e) {
                System.out.println("FAIL " + name + ": does not compile: " + e.getMessage().lines().findFirst().orElse(""));
                fails++;
                continue;
            }
            List<String> problems = new ArrayList<>();
            try {
                problems.addAll(Bounds.read(a[i], text, dir, classes));
            } catch (Throwable t) {
                problems.add("bounds: " + t);
            }
            Proto.Run r1 = null;
            String d1;
            try {
                r1 = Proto.pipeline(dir, classes, compiler, null);
                d1 = Json.write(r1.doc);
            } catch (Throwable t) {
                d1 = "FAILURE " + t + "\n";
                problems.add("the author's lifter fails: " + t);
            }
            Files.writeString(out.resolve(name + ".ir.json"), d1);
            String d2;
            try {
                Proto.Run r2 = Lift2Run.mine(dir, classes, compiler);
                d2 = Json.write(r2.doc);
            } catch (Throwable t) {
                d2 = "FAILURE " + t + "\n";
                problems.add("the second lifter fails: " + t);
            }
            Files.writeString(out.resolve(name + ".lift2.json"), d2);
            if (!d1.equals(d2)) {
                problems.add("the two lifters differ (" + name + ".ir.json against " + name + ".lift2.json)");
            }
            if (r1 == null) {
                fails++;
                System.out.println("FAIL " + name);
                for (String p : problems) {
                    System.out.println("     " + p);
                }
                continue;
            }
            List<String> errs = Proto.check(r1.doc, false);
            for (String e : errs) {
                problems.add("kit validator: " + e);
            }
            List<String> unbounded = Bounds.unbounded(r1.doc, r1.lifted);
            problems.addAll(unbounded);
            Harness.Result c = null;
            int asked = Bounds.calls;
            int replaced = Bounds.replaced;
            try {
                if (unbounded.isEmpty()) {   // else no method of the file runs on the JVM: the file fails as it is
                    c = Harness.compare(dir, classes, r1.doc, r1.lifted, seed, limit);
                    problems.addAll(c.problems);
                    if (Bounds.calls - asked != r1.lifted.size()) {
                        problems.add("bounds: the harness asked for the bounds of " + (Bounds.calls - asked) + " of " + r1.lifted.size()
                            + " lifted methods: the kit's Harness.java was compiled without run.sh's changed line");
                    }
                }
            } catch (Throwable t) {
                problems.add("harness: " + t);
            }
            int refused = 0;
            for (Object m : Json.l(r1.doc.get("methods"))) {
                if (Json.m(m).containsKey("refused")) {
                    refused++;
                }
            }
            String line = name + " lifted=" + r1.lifted.size() + " refused=" + refused + (c == null ? "" : " " + c.summary())
                + " bounded=" + (Bounds.replaced - replaced);
            if (problems.isEmpty()) {
                System.out.println("ok   " + line);
            } else {
                fails++;
                System.out.println("FAIL " + line);
                for (String p : problems) {
                    System.out.println("     " + p);
                }
            }
        }
        System.exit(fails == 0 ? 0 : 1);
    }

    /**
     * {@code Probe validate <file>...}: the product's validator (achates.ir.IrValidator, what `achates validate-ir` runs) on
     * each document in one JVM. Prints {@code valid <file>} or {@code invalid <file>: <rule ids>}; exit 1 when any is invalid.
     */
    static void validate(String[] a) throws Exception {
        int bad = 0;
        for (int i = 1; i < a.length; i++) {
            List<achates.ir.IrError> errors = achates.ir.IrValidator.validate(Files.readAllBytes(Path.of(a[i])));
            if (errors.isEmpty()) {
                System.out.println("valid " + a[i]);
            } else {
                bad++;
                TreeSet<String> rules = new TreeSet<>();
                for (achates.ir.IrError e : errors) {
                    String t = e.toString();
                    rules.add(t.contains(" ") ? t.substring(0, t.indexOf(' ')) : t);
                }
                System.out.println("invalid " + a[i] + ": " + String.join(" ", rules));
            }
        }
        System.exit(bad == 0 ? 0 : 1);
    }

    /** The class a Java file declares: its package (if any) and the file's stem. */
    static String className(String source, String stem) {
        java.util.regex.Matcher m = java.util.regex.Pattern.compile("(?m)^package\\s+([A-Za-z0-9_.]+)\\s*;").matcher(source);
        return m.find() ? m.group(1) + "." + stem : stem;
    }

    static String show(Path f) throws Exception {
        return Files.readString(f);
    }

    @SuppressWarnings("unused")
    private static List<String> files(Path dir, String suffix) throws Exception {
        try (Stream<Path> s = Files.list(dir)) {
            return new ArrayList<>(new TreeSet<>(s.filter(p -> p.toString().endsWith(suffix)).map(Path::toString).toList()));
        }
    }
}
