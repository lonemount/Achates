package achates.lift;

import achates.ir.Ir;
import achates.structure.Structurer;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.nio.file.FileSystem;
import java.nio.file.FileSystems;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.tree.analysis.Frame;

/**
 * J7 of M5-T2-f1 on record (docs/notes/m5-t2-f1.md, "J7 on record"): V(m) of every method with code, and the lifter's own counts A
 * and H of every method that steps 1 and 2 let through, from its step 3 to the end of its structuring. Per method it runs the
 * lifter's own code in the lifter's order: step 1's scan and step 2's search ({@code Refusal.reasons}, M4); for a method with no
 * reason, the meter, L1's analysis, its check, the type rows and L38's flow; for one the type rows let through, the translation,
 * L19(d)'s ranges and the structurer, on the analysis thread with the method's meter. It leaves out the rows that ask the JVM's
 * verifier (L12's {@code VERIFIER_CHOICE} and the links of L31 and L32) and the verifier itself, so it measures a superset of the
 * methods that step 3 meets. A measurement, not a check.
 *
 * <pre>
 * Counts census &lt;label&gt; &lt;compiler&gt; dir &lt;dir&gt; [&lt;stdlib jar&gt;]   one class path: the directory's classes (and the standard library)
 * Counts census &lt;label&gt; &lt;compiler&gt; jars &lt;jar&gt;...                 one class path of the jars (the first class of a name)
 * Counts census &lt;label&gt; &lt;compiler&gt; each &lt;jar&gt;...                 one class path per jar
 * Counts census &lt;label&gt; &lt;compiler&gt; jrt                            the running JDK's image
 * Counts forced &lt;label&gt; (dir &lt;dir&gt; | jars &lt;jar&gt;... | each &lt;jar&gt;... | jrt)   the analyses alone, on every method that step 3 can meet
 * Counts heap &lt;n&gt; &lt;locals&gt;                                         the slots shape with L38's flow, lifted and structured
 * Counts heap -&lt;k&gt; &lt;l&gt;                                             the distinct values' shape
 * </pre>
 */
public final class Counts {
    private Counts() {}

    record Row(String id, long n, long l, long v, long aAnalyses, long a, long h, String outcome) {}

    static final class Stats {
        long classes;
        long methods;
        long step3;
        long lifted;
        long units;
        long unitStops;
        final Map<String, Long> outcomes = new TreeMap<>();
        Row maxV;
        Row maxVStep3;
        final List<Row> rows = new ArrayList<>();

        void outcome(String o) {
            outcomes.merge(o, 1L, Long::sum);
        }
    }

    // ---- reading a corpus

    private static String nameOf(byte[] bytes) {
        return new ClassReader(bytes).getClassName().replace('/', '.');
    }

    private static void putFirst(Map<String, byte[]> into, byte[] bytes) {
        try {
            into.putIfAbsent(nameOf(bytes), bytes);
        } catch (RuntimeException e) {
            // not a class file ASM can name: the lifter's index would stop on it; the census of CF5 counts these (none on record)
        }
    }

    private static void readJar(Path jar, Map<String, byte[]> into) throws IOException {
        try (ZipFile z = new ZipFile(jar.toFile())) {
            List<? extends ZipEntry> entries = z.stream().filter(e -> e.getName().endsWith(".class") && !e.isDirectory()
                    && !e.getName().startsWith("META-INF/") && !e.getName().endsWith("module-info.class")).sorted(Comparator.comparing(ZipEntry::getName)).toList();
            for (ZipEntry e : entries) {
                try (InputStream in = z.getInputStream(e)) {
                    putFirst(into, in.readAllBytes());
                }
            }
        }
    }

    private static void readDir(Path dir, Map<String, byte[]> into) throws IOException {
        try (Stream<Path> files = Files.walk(dir)) {
            for (Path p : files.filter(f -> f.toString().endsWith(".class") && !f.getFileName().toString().equals("module-info.class")).sorted().toList()) {
                putFirst(into, Files.readAllBytes(p));
            }
        }
    }

    private static void readJrt(Map<String, byte[]> into) throws IOException {
        FileSystem fs = FileSystems.getFileSystem(URI.create("jrt:/"));
        try (Stream<Path> files = Files.walk(fs.getPath("/modules"))) {
            for (Path p : files.filter(f -> f.toString().endsWith(".class") && !f.getFileName().toString().equals("module-info.class")).sorted().toList()) {
                putFirst(into, Files.readAllBytes(p));
            }
        }
    }

    // ---- one class path

    static void unit(String label, Map<String, byte[]> classes, Set<String> platform, Ir.Compiler compiler, Stats stats) throws Exception {
        ClassPath cp = ClassPath.ofClasses(classes, platform);
        stats.units++;
        try {
            AnalysisThread.<Void, RuntimeException>run(label, () -> {
                measure(cp, classes, platform, compiler, stats);
                return null;
            });
        } catch (LiftFailure e) {
            stats.unitStops++;
            System.out.println("  class path " + label + " stops: " + e.getMessage());
        }
    }

    private static void measure(ClassPath cp, Map<String, byte[]> classes, Set<String> platform, Ir.Compiler compiler, Stats stats) throws LiftFailure {
        World world = new World(cp, true);
        world.index();
        for (String name : classes.keySet().stream().sorted(MethodIds::compareUtf8).toList()) {
            if (platform.contains(name)) {
                continue;
            }
            String internal = World.internal(name);
            World.Known known = world.jdkClass(internal) ? null : world.classFile(internal);
            if (known == null) {
                continue; // a class of the JDK's image is not analysed (2.6)
            }
            stats.classes++;
            ClassNode cn = known.node();
            for (MethodNode mn : cn.methods) {
                if ((mn.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || mn.instructions.size() == 0) {
                    continue;
                }
                String id = name + "#" + mn.name + mn.desc;
                if (MethodIds.parse(id).isEmpty()) {
                    continue;
                }
                stats.methods++;
                long n = mn.instructions.size();
                long l = (long) mn.maxLocals + mn.maxStack;
                long v = Meter.size(mn);
                Row vRow = new Row(id, n, l, v, 0, 0, 0, "");
                if (stats.maxV == null || v > stats.maxV.v()) {
                    stats.maxV = vRow;
                }
                method(id, cn, mn, known.bytes(), n, l, v, world, compiler, stats);
            }
        }
    }

    private static void method(String id, ClassNode cn, MethodNode mn, byte[] bytes, long n, long l, long v, World world, Ir.Compiler compiler,
            Stats stats) {
        Code code;
        List<Ir.Reason> scan;
        try {
            code = Code.read(id, bytes, mn);
            scan = Refusal.reasons(cn, mn, code, Refusal.Subset.BLOCKS, world);
        } catch (LiftFailure | RuntimeException e) {
            stats.outcome("steps 1 and 2 fail: " + e.getClass().getSimpleName());
            return;
        }
        if (!scan.isEmpty()) {
            stats.outcome("refused by step 1 or 2");
            return;
        }
        stats.step3++;
        if (stats.maxVStep3 == null || v > stats.maxVStep3.v()) {
            stats.maxVStep3 = new Row(id, n, l, v, 0, 0, 0, "");
        }
        Meter meter;
        try {
            meter = Meter.start(id, mn);
        } catch (LiftFailure e) {
            stats.outcome("V_L");
            stats.rows.add(new Row(id, n, l, v, 0, 0, 0, "V_L"));
            return;
        }
        long aAnalyses = 0;
        String outcome;
        try {
            Frame<BasicValue>[] frames;
            List<Ir.Reason> reasons;
            try {
                frames = TypeAnalysis.analyze(id, cn, mn, world);
                TypeAnalysis.crossCheck(id, cn, mn, frames, world);
                reasons = new ArrayList<>(TypeRows.reasons(id, cn, mn, code, frames, world));
                reasons.addAll(Refusal.staticArrayWrites(cn, mn, code, Statics::writes));
            } finally {
                meter.stop();
            }
            aAnalyses = meter.values();
            if (!reasons.isEmpty()) {
                outcome = "refused by step 3's rows";
            } else {
                boolean translated = true;
                for (Calls.Site site : Calls.sites(code, cn, mn, world, new Refusal.Leaders(id, code))) {
                    translated &= site.modelable(world);
                }
                BlockForm.Method m = Translator.translateBlocks(id, compiler, cn, mn, code, frames, world, !translated).method();
                BlockForm.Lifted lifted = (BlockForm.Lifted) m;
                new CallRanges(world, lifted, meter);
                meter.resume();
                try {
                    Ir.Method s = Structurer.structure(lifted);
                    outcome = s instanceof Ir.Lifted ? "structured" : "refused by the structurer";
                } finally {
                    meter.stop();
                }
                stats.lifted++;
            }
        } catch (Exception | StackOverflowError e) {
            LiftFailure limit = Meter.failure(e);
            outcome = limit != null ? "limit: " + limit.getMessage().replaceAll(".*(M_A|M_H).*", "$1") : "fails at step 3: " + e.getClass().getSimpleName();
        }
        stats.outcome(outcome);
        stats.rows.add(new Row(id, n, l, v, aAnalyses, meter.values(), meter.walks(), outcome));
    }

    // ---- the analyses alone, over the population of the bound's note

    /** A method that step 3 can meet by the bound's note's filter: no {@code jsr} or {@code ret}, no exception table, no monitor. */
    static boolean stepThreeCanMeet(MethodNode mn) {
        if ((mn.access & Opcodes.ACC_SYNCHRONIZED) != 0 || !mn.tryCatchBlocks.isEmpty()) {
            return false;
        }
        for (var insn : mn.instructions) {
            int op = insn.getOpcode();
            if (op == Opcodes.JSR || op == Opcodes.RET || op == Opcodes.MONITORENTER || op == Opcodes.MONITOREXIT) {
                return false;
            }
        }
        return true;
    }

    /**
     * The lifter's analyses of step 3 with its meter (L1's analysis, its check, the type rows with the exception walk, L38's flow),
     * on every method of {@code names} that step 3 can meet, whatever steps 1 and 2 say of it, on one world of the class path: the
     * lifter's own A and H on the bound's note's population.
     */
    static void forcedUnit(String label, ClassPath cp, List<String> names, Stats stats) throws Exception {
        stats.units++;
        AnalysisThread.<Void, RuntimeException>run(label, () -> {
            World world = new World(cp, true);
            for (String name : names) {
                String internal = World.internal(name);
                World.Known known;
                try {
                    known = world.classFile(internal);
                } catch (LiftFailure e) {
                    stats.outcome("class not read");
                    continue;
                }
                if (known == null) {
                    continue;
                }
                stats.classes++;
                ClassNode cn = known.node();
                for (MethodNode mn : cn.methods) {
                    if ((mn.access & (Opcodes.ACC_ABSTRACT | Opcodes.ACC_NATIVE)) != 0 || mn.instructions.size() == 0) {
                        continue;
                    }
                    stats.methods++;
                    String id = name + "#" + mn.name + mn.desc;
                    long n = mn.instructions.size();
                    long l = (long) mn.maxLocals + mn.maxStack;
                    long v = Meter.size(mn);
                    if (stats.maxV == null || v > stats.maxV.v()) {
                        stats.maxV = new Row(id, n, l, v, 0, 0, 0, "");
                    }
                    if (!stepThreeCanMeet(mn)) {
                        stats.outcome("jsr, ret, handler or monitor");
                        continue;
                    }
                    stats.step3++;
                    Meter meter;
                    try {
                        meter = Meter.start(id, mn);
                    } catch (LiftFailure e) {
                        stats.outcome("V_L");
                        continue;
                    }
                    String outcome = "analysed";
                    try {
                        Code code = Code.read(id, known.bytes(), mn);
                        Frame<BasicValue>[] frames = TypeAnalysis.analyze(id, cn, mn, world);
                        TypeAnalysis.crossCheck(id, cn, mn, frames, world);
                        TypeRows.reasons(id, cn, mn, code, frames, world);
                        Refusal.staticArrayWrites(cn, mn, code, Statics::writes);
                    } catch (Exception | StackOverflowError e) {
                        LiftFailure limit = Meter.failure(e);
                        outcome = limit != null ? "limit" : "fails: " + e.getClass().getSimpleName();
                    } finally {
                        meter.stop();
                    }
                    stats.outcome(outcome);
                    if (outcome.equals("analysed") || outcome.equals("limit")) {
                        stats.rows.add(new Row(id, n, l, v, meter.values(), meter.values(), meter.walks(), outcome));
                    }
                }
            }
            return null;
        });
    }

    // ---- the report

    private static void report(String label, Stats s) {
        System.out.printf("%s: %,d class paths (%d stop), %,d analysed classes, %,d methods with code; %,d pass steps 1 and 2, %,d translated%n",
                label, s.units, s.unitStops, s.classes, s.methods, s.step3, s.lifted);
        System.out.println("  outcomes: " + s.outcomes);
        if (s.maxV != null) {
            System.out.printf("  max V, every method: %,d (%s; N %,d, L %,d): V_L / V = %.1f%n", s.maxV.v(), s.maxV.id(), s.maxV.n(), s.maxV.l(),
                    (double) Meter.V_LIMIT / s.maxV.v());
        }
        if (s.maxVStep3 != null) {
            System.out.printf("  max V, step 3's: %,d (%s): V_L / V = %.1f%n", s.maxVStep3.v(), s.maxVStep3.id(), (double) Meter.V_LIMIT / s.maxVStep3.v());
        }
        if (s.rows.isEmpty()) {
            return;
        }
        Row a = s.rows.stream().max(Comparator.comparingLong(Row::a)).orElseThrow();
        Row h = s.rows.stream().max(Comparator.comparingLong(Row::h)).orElseThrow();
        Row extra = s.rows.stream().max(Comparator.comparingLong(r -> r.a() - r.aAnalyses())).orElseThrow();
        System.out.printf("  max A: %,d (%s; analyses %,d; V %,d; %s): M_A / A = %.0f%n", a.a(), a.id(), a.aAnalyses(), a.v(), a.outcome(),
                (double) Meter.A_LIMIT / Math.max(1, a.a()));
        System.out.printf("  max A after the analyses (ranges and structurer): %,d (%s)%n", extra.a() - extra.aAnalyses(), extra.id());
        System.out.printf("  max H: %,d (%s): M_H / H = %.0f%n", h.h(), h.id(), (double) Meter.H_LIMIT / Math.max(1, h.h()));
        System.out.println("  top A:");
        s.rows.stream().sorted(Comparator.comparingLong(Row::a).reversed()).limit(5)
                .forEach(r -> System.out.printf("    %,d (analyses %,d) H %,d V %,d %s [%s]%n", r.a(), r.aAnalyses(), r.h(), r.v(), r.id(), r.outcome()));
    }

    public static void main(String[] args) throws Exception {
        if (args[0].equals("forced")) {
            String label = args[1];
            String kind = args[2];
            List<String> rest = List.of(args).subList(3, args.length);
            Stats stats = new Stats();
            long t0 = System.nanoTime();
            if (kind.equals("each")) {
                // one class path, and one world, per jar: its index is that jar's classes
                for (String jar : rest) {
                    Map<String, byte[]> classes = new LinkedHashMap<>();
                    readJar(Path.of(jar), classes);
                    forcedUnit(Path.of(jar).getFileName().toString(), ClassPath.ofClasses(classes),
                            classes.keySet().stream().sorted(MethodIds::compareUtf8).toList(), stats);
                }
                report(label + " (the analyses alone, a class path per jar)", stats);
                System.out.printf("  %.1f s%n", (System.nanoTime() - t0) / 1e9);
                return;
            }
            Map<String, byte[]> classes = new LinkedHashMap<>();
            switch (kind) {
                case "dir" -> readDir(Path.of(rest.get(0)), classes);
                case "jars" -> { for (String jar : rest) { readJar(Path.of(jar), classes); } }
                case "jrt" -> readJrt(classes);
                default -> throw new IllegalArgumentException(kind);
            }
            List<String> names = classes.keySet().stream().sorted(MethodIds::compareUtf8).toList();
            if (kind.equals("jrt")) {
                // the image's classes are the JDK's (2.6): read them through a class path that has them, as the bound's note did
                forcedUnit(label, ClassPath.ofClasses(classes), names, stats);
            } else {
                // one world per 2,000 classes, on the whole corpus as its class path: its memo of read classes stays bounded
                ClassPath cp = ClassPath.ofClasses(classes);
                for (int i = 0; i < names.size(); i += 2_000) {
                    forcedUnit(label, cp, names.subList(i, Math.min(names.size(), i + 2_000)), stats);
                }
            }
            report(label + " (the analyses alone)", stats);
            System.out.printf("  %.1f s%n", (System.nanoTime() - t0) / 1e9);
            return;
        }
        if (args[0].equals("heap")) {
            heap(Integer.parseInt(args[1]), Integer.parseInt(args[2]));
            return;
        }
        String label = args[1];
        Ir.Compiler compiler = Ir.Compiler.valueOf(args[2]);
        String kind = args[3];
        List<String> rest = List.of(args).subList(4, args.length);
        Stats stats = new Stats();
        long t0 = System.nanoTime();
        switch (kind) {
            case "dir" -> {
                Map<String, byte[]> classes = new LinkedHashMap<>();
                readDir(Path.of(rest.get(0)), classes);
                Set<String> platform = new HashSet<>();
                if (rest.size() > 1) {
                    Map<String, byte[]> std = new LinkedHashMap<>();
                    readJar(Path.of(rest.get(1)), std);
                    for (Map.Entry<String, byte[]> e : std.entrySet()) {
                        if (classes.putIfAbsent(e.getKey(), e.getValue()) == null) {
                            platform.add(e.getKey());
                        }
                    }
                }
                unit(label, classes, platform, compiler, stats);
            }
            case "jars" -> {
                Map<String, byte[]> classes = new LinkedHashMap<>();
                for (String jar : rest) {
                    readJar(Path.of(jar), classes);
                }
                unit(label, classes, Set.of(), compiler, stats);
            }
            case "each" -> {
                for (String jar : rest) {
                    Map<String, byte[]> classes = new LinkedHashMap<>();
                    readJar(Path.of(jar), classes);
                    unit(Path.of(jar).getFileName().toString(), classes, Set.of(), compiler, stats);
                }
            }
            case "jrt" -> {
                Map<String, byte[]> classes = new LinkedHashMap<>();
                readJrt(classes);
                unit(label, classes, Set.of(), compiler, stats);
            }
            default -> throw new IllegalArgumentException(kind);
        }
        report(label, stats);
        System.out.printf("  %.1f s%n", (System.nanoTime() - t0) / 1e9);
    }

    // ---- the heap at V_L

    /**
     * The slots shape with L38's flow: {@code static final int[] A = {1, 2, 3}} (an extracted constant) and {@code static int m()}:
     * {@code getstatic A; pop}, {@code n} times {@code nop}, {@code return 1}, with {@code locals} locals. Steps 1 and 2 let it through;
     * step 3 runs L1's analysis, its check, the type rows with the exception walk and L38's flow, each with frames of V(m) values.
     */
    static byte[] slots(int n, int locals) {
        ClassWriter cw = new ClassWriter(0);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/H", null, "java/lang/Object", null);
        cw.visitField(Opcodes.ACC_STATIC | Opcodes.ACC_FINAL, "A", "[I", null, null).visitEnd();
        MethodVisitor clinit = cw.visitMethod(Opcodes.ACC_STATIC, "<clinit>", "()V", null, null);
        clinit.visitCode();
        clinit.visitInsn(Opcodes.ICONST_3);
        clinit.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        for (int i = 0; i < 3; i++) {
            clinit.visitInsn(Opcodes.DUP);
            clinit.visitInsn(Opcodes.ICONST_0 + i);
            clinit.visitInsn(Opcodes.ICONST_1 + i);
            clinit.visitInsn(Opcodes.IASTORE);
        }
        clinit.visitFieldInsn(Opcodes.PUTSTATIC, "p/H", "A", "[I");
        clinit.visitInsn(Opcodes.RETURN);
        clinit.visitMaxs(4, 0);
        clinit.visitEnd();
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()I", null, null);
        mv.visitCode();
        mv.visitFieldInsn(Opcodes.GETSTATIC, "p/H", "A", "[I");
        mv.visitInsn(Opcodes.POP);
        for (int i = 0; i < n; i++) {
            mv.visitInsn(Opcodes.NOP);
        }
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(1, locals);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /**
     * Distinct values: {@code static int m(int x, int[] a, long[] b)} with {@code l} more locals. One path stores {@code a} in each of
     * them and goes to a {@code tableswitch} of {@code k} targets T0 ... T(k-1), each a {@code nop} that falls into the next; the other
     * stores {@code b} in each and jumps to T0. Every target is a join of the switch's frame ({@code int[]} in every local) with the one
     * before it (merged to {@code Object}), so L1's analysis makes a new value for every local at every target: about k times l values
     * that no frame shares.
     */
    static byte[] distinct(int k, int l) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, "p/H", null, "java/lang/Object", null);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I[I[J)I", null, null);
        mv.visitCode();
        org.objectweb.asm.Label sw = new org.objectweb.asm.Label();
        org.objectweb.asm.Label end = new org.objectweb.asm.Label();
        org.objectweb.asm.Label[] targets = new org.objectweb.asm.Label[k];
        for (int i = 0; i < k; i++) {
            targets[i] = new org.objectweb.asm.Label();
        }
        for (int j = 0; j < l; j++) {
            mv.visitVarInsn(Opcodes.ALOAD, 1);
            mv.visitVarInsn(Opcodes.ASTORE, 3 + j);
        }
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFEQ, sw);
        for (int j = 0; j < l; j++) {
            mv.visitVarInsn(Opcodes.ALOAD, 2);
            mv.visitVarInsn(Opcodes.ASTORE, 3 + j);
        }
        mv.visitJumpInsn(Opcodes.GOTO, targets[0]);
        mv.visitLabel(sw);
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitTableSwitchInsn(0, k - 1, end, targets);
        for (int i = 0; i < k; i++) {
            mv.visitLabel(targets[i]);
            mv.visitInsn(Opcodes.NOP);
        }
        mv.visitLabel(end);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    static void heap(int n, int locals) throws Exception {
        byte[] b = n < 0 ? distinct(-n, locals) : slots(n, locals);
        MethodNode mn = ClassFiles.parse("p.H", b).methods.stream().filter(m -> m.name.equals("m")).findFirst().orElseThrow();
        ClassPath cp = ClassPath.ofClasses(Map.of("p.H", b));
        long t0 = System.nanoTime();
        try {
            Ir.Document doc = Lifter.liftDocument(cp, List.of("p.H#m" + mn.desc), Ir.Compiler.assembler, false, Structurer::structure);
            Ir.Method m = doc.methods().get(0);
            System.out.printf("ok V %,d: %s (%.1f s)%n", Meter.size(mn), m instanceof Ir.Refused r ? "refused " + r.reasons() : "lifted",
                    (System.nanoTime() - t0) / 1e9);
        } catch (LiftFailure f) {
            System.out.printf("failure V %,d: internal=%s %s%n", Meter.size(mn), f.internal(), f.getMessage());
            System.exit(f.getCause() instanceof OutOfMemoryError ? 3 : 4);
        }
    }
}
