import achates.evidence.MonitorRun;
import achates.ir.Ir;
import achates.own.OwnChecker;
import achates.own.TypeClasses;
import java.io.PrintWriter;
import java.nio.file.*;
import java.util.*;
import org.objectweb.asm.*;

/**
 * Judges the object shapes of the M4-T6 review through MonitorRun, as EvidenceJudge would call it once the documents carry class records:
 * compiles a directory of sources (javac in-process, ECJ by its batch compiler), reads the class records with ASM (declared instance fields in
 * class-file order, ir-spec 2.6), classifies them with OwnChecker.classify, and runs one witness per pinned target in MONITOR mode with every
 * reference parameter written (a rejected method has no summary; the receiver of an instance method is argument 0).
 *
 *   java Judge6 <sources dir> <scratch dir> <pins file> [--print]
 *
 * A pin line: <compilers>  <target Class#name(desc)>  <witness Class#method>  <expected>, separated by two or more spaces, where <expected> is
 * "activations N, checks [..]" or "failure: <prefix>", or several of these separated by " | " (any one holds). Exit 0 when every pin holds
 * under every compiler it names.
 *
 * Round 3: the .asm listings under the sources dir (fixture-format 7) are assembled with the fixture assembler (achates.fixture.Assembler)
 * into a third output, the compiler "assembler" of the pins ("all" stays javac and ECJ). The primary class is -Dprimary when the output
 * has it, else the target's class.
 *
 * Round 4: each listing is assembled into an output of its own and classified alone, as a listing is a fixture with its own classes; an
 * "assembler" pin runs in the output that holds its target's class, so one listing's refusal cannot pass another's pins. The "classes
 * assembler" lines name the union over the listings.
 *
 * Round 5: a pin whose compilers column starts with "open:" is a finding outside the round's scope (the person's): it runs, a miss prints
 * "OPEN FINDING" and is not counted as failed, a hold prints "OPEN PIN HOLDS". Neither counts in "N pins".
 */
public final class Judge6 {
    public static void main(String[] a) throws Exception {
        Path src = Path.of(a[0]), tmp = Path.of(a[1]), pins = Path.of(a[2]);
        boolean print = a.length > 3 && a[3].equals("--print");
        int bad = 0, n = 0, opens = 0;
        Map<String, Path> outs = new LinkedHashMap<>();
        for (String c : List.of("javac", "ecj")) outs.put(c, compile(c, src, tmp.resolve(c)));
        List<Path> asm = new ArrayList<>();
        for (Path listing : listings(src)) asm.add(assemble(listing, tmp.resolve("assembler").resolve(listing.getFileName().toString().replaceFirst("\\.asm$", ""))));
        Map<String, List<String>> kinds = new HashMap<>();
        Map<Path, List<String>> byOut = new HashMap<>();
        for (var e : outs.entrySet()) byOut.put(e.getValue(), kinds(e.getValue(), e.getKey()));
        for (var e : outs.entrySet()) kinds.put(e.getKey(), byOut.get(e.getValue()));
        if (!asm.isEmpty()) {
            var owned = new TreeSet<String>();
            var values = new TreeSet<String>();
            for (Path o : asm) {
                List<String> k = kinds(o, "assembler " + o.getFileName());
                byOut.put(o, k);
                if (!k.get(0).isEmpty()) owned.addAll(List.of(k.get(0).split(",")));
                if (!k.get(1).isEmpty()) values.addAll(List.of(k.get(1).split(",")));
            }
            kinds.put("assembler", List.of(String.join(",", owned), String.join(",", values)));
        }
        for (String line : Files.readAllLines(pins)) {
            if (line.isBlank() || line.startsWith("#")) continue;
            String[] f = line.replaceFirst("\\s+#.*$", "").split("\\s{2,}");
            if (f.length != 4) { System.out.println("BAD PIN LINE " + line); bad++; continue; }
            if (f[0].equals("classes")) {   // classes  <compiler>  owned|values  <names>
                List<String> k = kinds.get(f[1]);
                String got = f[2].equals("owned") ? k.get(0) : k.get(1);
                n++;
                if (!got.equals(f[3])) { bad++; System.out.println("FAIL classes " + f[1] + " " + f[2] + ": want " + f[3] + ", got " + got); }
                continue;
            }
            boolean open = f[0].startsWith("open:");
            String compilers = open ? f[0].substring("open:".length()) : f[0];
            for (String c : compilers.equals("all") ? List.of("javac", "ecj") : List.of(compilers.split(","))) {
                Path out = c.equals("assembler") ? holding(asm, f[1]) : outs.get(c);
                if (out == null) { n++; bad++; System.out.println("FAIL [" + c + "] no output of that compiler holds the target: " + line); continue; }
                String got = run(out, f[1], f[2], byOut.get(out));
                boolean ok = false;
                for (String want : f[3].split(" \\| ")) { want = want.trim(); ok |= want.startsWith("failure:") ? got.startsWith(want) : got.equals(want); }
                if (open) {
                    if (ok) System.out.println("OPEN PIN HOLDS (make it a plain pin) [" + c + "] " + f[1] + " by " + f[2] + ": " + got);
                    else { opens++; System.out.println("OPEN FINDING [" + c + "] " + f[1] + " by " + f[2] + ": want '" + f[3] + "', got '" + got + "'"); }
                    continue;
                }
                n++;
                if (!ok) { bad++; System.out.println("FAIL [" + c + "] " + f[1] + " by " + f[2] + ": want '" + f[3] + "', got '" + got + "'"); }
                else if (print) System.out.println("ok   [" + c + "] " + f[1] + ": " + got);
            }
        }
        if (opens > 0) System.out.println("judge6: " + opens + " open finding(s), outside a round's scope, not counted as failed");
        System.out.println("judge6: " + n + " pins, " + bad + " failed");
        System.exit(bad == 0 ? 0 : 1);
    }

    static String run(Path classes, String target, String witness, List<String> kinds) throws Exception {
        String cls = target.substring(0, target.indexOf('#')), rest = target.substring(target.indexOf('#') + 1);
        String name = rest.substring(0, rest.indexOf('(')), desc = rest.substring(rest.indexOf('('));
        boolean receiver = !name.equals("<init>") && !isStatic(classes, cls, name, desc);
        List<Integer> writes = new ArrayList<>();
        if (receiver) writes.add(0);
        Type[] params = Type.getArgumentTypes(desc);
        for (int i = 0; i < params.length; i++) {
            if (params[i].getSort() == Type.OBJECT || params[i].getSort() == Type.ARRAY) writes.add(i + (receiver ? 1 : 0));
        }
        List<String> names = classNames(classes);
        Set<String> owned = kinds.get(0).isEmpty() ? Set.of() : Set.of(kinds.get(0).split(","));
        Set<String> values = kinds.get(1).isEmpty() ? Set.of() : Set.of(kinds.get(1).split(","));
        String wc = witness.substring(0, witness.indexOf('#')), wm = witness.substring(witness.indexOf('#') + 1);
        String primary = System.getProperty("primary", names.get(0));
        if (!names.contains(primary)) primary = cls;
        var options = new MonitorRun.Options(MonitorRun.Mode.MONITOR, primary, names, owned, values);
        MonitorRun.Result r = MonitorRun.run(List.of(classes), wc, wm, List.of(new MonitorRun.Target(cls, name, desc, writes)), options);
        if (r.failure() != null) return "failure: " + r.failure();
        MonitorRun.Seen s = r.seen().get(0);
        return "activations " + s.activations() + ", checks " + s.rules();
    }

    static boolean isStatic(Path classes, String cls, String name, String desc) throws Exception {
        boolean[] st = {false};
        new ClassReader(Files.readAllBytes(classes.resolve(cls.replace('.', '/') + ".class"))).accept(new ClassVisitor(Opcodes.ASM9) {
            @Override public MethodVisitor visitMethod(int acc, String n, String d, String s, String[] e) {
                if (n.equals(name) && d.equals(desc)) st[0] = (acc & Opcodes.ACC_STATIC) != 0;
                return null;
            }
        }, ClassReader.SKIP_CODE);
        return st[0];
    }

    static List<String> classNames(Path classes) throws Exception {
        try (var s = Files.walk(classes)) {
            return s.filter(p -> p.toString().endsWith(".class")).map(p -> classes.relativize(p).toString().replace('/', '.').replaceFirst("\\.class$", "")).sorted().toList();
        }
    }

    /** The class records as the lifter writes them (ir-spec 2.6): kind from the access flags, the superclass, declared instance fields in class-file order. */
    static List<Ir.ClassRecord> records(Path classes) throws Exception {
        List<Ir.ClassRecord> out = new ArrayList<>();
        for (String n : classNames(classes)) {
            byte[] b = Files.readAllBytes(classes.resolve(n.replace('.', '/') + ".class"));
            String[] sup = new String[1];
            int[] acc = new int[1];
            List<Ir.FieldRecord> fields = new ArrayList<>();
            new ClassReader(b).accept(new ClassVisitor(Opcodes.ASM9) {
                @Override public void visit(int v, int access, String name, String sig, String superName, String[] itf) { acc[0] = access; sup[0] = superName == null ? null : superName.replace('/', '.'); }
                @Override public FieldVisitor visitField(int access, String name, String d, String sig, Object value) {
                    if ((access & Opcodes.ACC_STATIC) == 0) fields.add(new Ir.FieldRecord(name, d, (access & Opcodes.ACC_FINAL) != 0, false, false));
                    return null;
                }
            }, ClassReader.SKIP_CODE);
            Ir.ClassKind kind = (acc[0] & Opcodes.ACC_INTERFACE) != 0 ? Ir.ClassKind.INTERFACE : (acc[0] & Opcodes.ACC_ABSTRACT) != 0 ? Ir.ClassKind.ABSTRACT
                    : (acc[0] & Opcodes.ACC_FINAL) != 0 ? Ir.ClassKind.FINAL : Ir.ClassKind.CLASS;
            out.add(new Ir.ClassRecord(n, kind, sup[0], fields));
        }
        return out;
    }

    static List<Path> listings(Path src) throws Exception {
        try (var s = Files.walk(src)) { return s.filter(p -> p.toString().endsWith(".asm")).sorted().toList(); }
    }

    /** Every .asm listing of the sources dir through the fixture assembler (fixture-format 7), into one output directory. */
    static Path assemble(Path listing, Path out) throws Exception {
        Files.createDirectories(out);
        var problems = achates.fixture.Assembler.assemble(listing, out);
        if (!problems.isEmpty()) throw new IllegalStateException("the assembler failed on " + listing + ": " + problems);
        return out;
    }

    /** The owned and value classes of one output, as OwnChecker.classify gives them for its class records. */
    static List<String> kinds(Path out, String label) throws Exception {
        List<Ir.ClassRecord> records = records(out);
        TypeClasses tc = OwnChecker.classify(records);
        var owned = new TreeSet<String>();
        var values = new TreeSet<String>();
        for (var r : records) {
            if (tc.kind(r.name()) == TypeClasses.Kind.OWNED) owned.add(r.name());
            if (tc.kind(r.name()) == TypeClasses.Kind.VALUE) values.add(r.name());
        }
        System.out.println("classes [" + label + "]: owned " + owned + ", values " + values);
        return List.of(String.join(",", owned), String.join(",", values));
    }

    /** The assembler output that holds the class of the target Class#name(desc), or null. */
    static Path holding(List<Path> outs, String target) {
        String cls = target.substring(0, target.indexOf('#'));
        for (Path o : outs) if (Files.exists(o.resolve(cls.replace('.', '/') + ".class"))) return o;
        return null;
    }

    static Path compile(String compiler, Path src, Path out) throws Exception {
        Files.createDirectories(out);
        List<String> files;
        try (var s = Files.walk(src)) { files = s.filter(p -> p.toString().endsWith(".java")).map(Path::toString).sorted().toList(); }
        List<String> args = new ArrayList<>(List.of("-g", "-d", out.toString()));
        int rc;
        if (compiler.equals("javac")) {
            args.addAll(0, List.of("--release", "21"));
            args.addAll(files);
            rc = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new));
        } else {
            args.addAll(0, List.of("-21", "-proc:none", "-nowarn"));
            args.addAll(files);
            rc = org.eclipse.jdt.core.compiler.batch.BatchCompiler.compile(args.toArray(String[]::new), new PrintWriter(System.out), new PrintWriter(System.err), null) ? 0 : 1;
        }
        if (rc != 0) throw new IllegalStateException(compiler + " failed on " + src);
        return out;
    }
}
