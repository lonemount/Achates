package achates.lift;

import achates.ir.Ir;
import achates.structure.StructureFailure;
import achates.structure.Structurer;
import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Deque;
import java.util.IdentityHashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import org.objectweb.asm.AnnotationVisitor;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Label;
import org.objectweb.asm.MethodTooLargeException;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * J3 of M5-T2-f1 (docs/notes/m5-t2-f1.md, "J3: the stack"): for each input at its bound, the smallest stack of the analysis thread
 * on which the lifter's whole path completes, found by bisection in J3's three modes. The path is {@code Lifter.liftDocument} with
 * {@code Structurer::structure} in the dialect of M4, the command's: the reader (CF1 to CF6, then ASM), the index, steps 1 to 4, the
 * analyses, the translation, the structurer, 7.1, the class set and the validation. The work runs on an analysis thread of the size
 * asked ({@link AnalysisThread#run(String, long, AnalysisThread.Work)}), where the lifter's entry runs as a nested entry. A
 * measurement, not a check: one child JVM per probe, so that no JVM runs a lift after a {@link StackOverflowError} (T2-N3).
 *
 * <pre>
 * Stack run &lt;input&gt; &lt;stack bytes&gt; &lt;warm-ups&gt;     one probe: "ok &lt;outcome&gt;" (exit 0), "overflow" (3), else exit 4
 * Stack bisect &lt;java&gt; &lt;class path&gt; &lt;input&gt;...    a child JVM per probe, under -Xint, the default compiler and C1 alone
 * Stack inputs                                     each input's size and its outcome on S
 * </pre>
 */
public final class Stack {
    private Stack() {}

    /** N_J and N_D (ir-spec 2.6, CF5 and CF6). */
    static final int N_J = 1_024;
    static final int N_D = 1_024;

    record Input(String what, Map<String, byte[]> classes, String entry) {}

    static Input input(String name) throws IOException {
        return switch (name) {
            case "defaults" -> { int n = most(k -> defaults(k, false)); yield new Input(n + " chained lookupswitch defaults (65,535 bytes)", Map.of("p.D", defaults(n, false)), "p.D#m(I)I"); }
            case "defaults-static" -> { int n = most(k -> defaults(k, true)); yield new Input("getstatic of an extracted constant, then " + n + " chained defaults", Map.of("p.S", defaults(n, true)), "p.S#m(I)I"); }
            case "gotos" -> { int n = most(Stack::gotos); yield new Input(n + " blocks of one goto each (the structurer's longest chain)", Map.of("p.G", gotos(n)), "p.G#m()I"); }
            case "ifs" -> { int n = most(Stack::ifs); yield new Input(n + " nested ifs (the deepest nesting of statements)", Map.of("p.F", ifs(n)), "p.F#m(I)I"); }
            case "arrays" -> new Input("checkcast [^65534 I then [^65534 J on one path, [^65534 I on the other, merged at the join",
                    Map.of("p.R", arrays()), "p.R#m(I)I");
            case "annotation-arrays" -> new Input("element values nested N_J deep: arrays of one value", Map.of("p.N", annotations(N_J, '[')), "p.N#m()I");
            case "annotation-annotations" -> new Input("element values nested N_J deep: annotations of one pair", Map.of("p.N", annotations(N_J, '@')), "p.N#m()I");
            case "chain" -> new Input("a chain of N_D dynamic constants loaded by ldc_w", Map.of("p.Y", dynamic(N_D, 0, true)), "p.Y#f()I");
            case "nest" -> new Input("element values nested N_J deep whose innermost (tag I) names the top of a chain of N_D", Map.of("p.Y", dynamic(N_D, N_J - 1, false)), "p.Y#f()I");
            default -> throw new IllegalArgumentException("no input " + name);
        };
    }

    static final List<String> INPUTS = List.of("defaults", "defaults-static", "gotos", "ifs", "arrays", "annotation-arrays",
            "annotation-annotations", "chain", "nest");

    @FunctionalInterface
    interface Shape {
        byte[] of(int n) throws IOException;
    }

    /** The largest n whose method's code fits 65,535 bytes: n + 1 does not ({@link MethodTooLargeException}). */
    static int most(Shape shape) throws IOException {
        int lo = 1;
        int hi = 70_000;
        while (hi - lo > 1) {
            int mid = (lo + hi) >>> 1;
            try {
                shape.of(mid);
                lo = mid;
            } catch (MethodTooLargeException e) {
                hi = mid;
            }
        }
        return lo;
    }

    private static ClassWriter begin(String name) {
        ClassWriter cw = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        cw.visit(49, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER, name, null, "java/lang/Object", null);
        return cw;
    }

    private static byte[] end(ClassWriter cw, MethodVisitor mv) {
        mv.visitMaxs(0, 0);
        mv.visitEnd();
        cw.visitEnd();
        return cw.toByteArray();
    }

    /**
     * {@code static int m(int)}: n times {@code iload_0; lookupswitch default: next}, then {@code return 1} (N11's shape, ASM's
     * {@code findSubroutine}). With {@code statics}, first {@code getstatic A; pop} of {@code static final int[] A = {1, 2, 3}}, an
     * extracted constant (L38), so that L38's flow runs on it at step 3 (J6).
     */
    static byte[] defaults(int n, boolean statics) {
        String name = statics ? "p/S" : "p/D";
        ClassWriter cw = begin(name);
        if (statics) {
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
            clinit.visitFieldInsn(Opcodes.PUTSTATIC, name, "A", "[I");
            clinit.visitInsn(Opcodes.RETURN);
            clinit.visitMaxs(0, 0);
            clinit.visitEnd();
        }
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        if (statics) {
            mv.visitFieldInsn(Opcodes.GETSTATIC, name, "A", "[I");
            mv.visitInsn(Opcodes.POP);
        }
        for (int i = 0; i < n; i++) {
            Label next = new Label();
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitLookupSwitchInsn(next, new int[0], new Label[0]);
            mv.visitLabel(next);
        }
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        return end(cw, mv);
    }

    /** {@code static int m()}: n times {@code goto next}, then {@code return 1}: n + 1 blocks, each the only successor of the one before. */
    static byte[] gotos(int n) {
        ClassWriter cw = begin("p/G");
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()I", null, null);
        mv.visitCode();
        for (int i = 0; i < n; i++) {
            Label next = new Label();
            mv.visitJumpInsn(Opcodes.GOTO, next);
            mv.visitLabel(next);
        }
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        return end(cw, mv);
    }

    /**
     * {@code static int m(int)}: n times {@code iload_0; ifeq END}, then {@code END: return 1}. Each test's arm that continues is the
     * rest of the code and the other is what follows (13.5, rule 2), so the ifs nest n deep before outlining. ASM writes a jump past
     * 32 KiB as {@code ifne +8; goto_w END}, one more block and the same nesting.
     */
    static byte[] ifs(int n) {
        ClassWriter cw = begin("p/F");
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        Label end = new Label();
        for (int i = 0; i < n; i++) {
            mv.visitVarInsn(Opcodes.ILOAD, 0);
            mv.visitJumpInsn(Opcodes.IFEQ, end);
        }
        mv.visitLabel(end);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        return end(cw, mv);
    }

    /**
     * Round 1 F1 at the reader's bound: a CONSTANT_Class name has at most 65,535 Utf8 bytes, so a primitive array can have 65,534
     * dimensions before L12 asks the JVM. The reviewer's Dims2f1 shape, at the bound rather than its 6,000-dimension regression.
     */
    static byte[] arrays() {
        ClassWriter cw = begin("p/R");
        String a = "[".repeat(65_534);
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(I)I", null, null);
        mv.visitCode();
        Label other = new Label();
        Label merge = new Label();
        mv.visitVarInsn(Opcodes.ILOAD, 0);
        mv.visitJumpInsn(Opcodes.IFEQ, other);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        mv.visitTypeInsn(Opcodes.CHECKCAST, a + "I");
        mv.visitTypeInsn(Opcodes.CHECKCAST, a + "J");
        mv.visitVarInsn(Opcodes.ASTORE, 1);
        mv.visitJumpInsn(Opcodes.GOTO, merge);
        mv.visitLabel(other);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitIntInsn(Opcodes.NEWARRAY, Opcodes.T_INT);
        mv.visitTypeInsn(Opcodes.CHECKCAST, a + "I");
        mv.visitVarInsn(Opcodes.ASTORE, 1);
        mv.visitLabel(merge);
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        return end(cw, mv);
    }

    /**
     * {@code p.N} with {@code static int m()} ({@code return 1}) and a class annotation whose value nests {@code depth} deep (CF5's
     * depth: the pair's value is 1): {@code depth - 1} arrays of one value ({@code '['}) or annotations of one pair ({@code '@'}),
     * then an int.
     */
    static byte[] annotations(int depth, char kind) {
        ClassWriter cw = begin("p/N");
        Deque<AnnotationVisitor> open = new ArrayDeque<>();
        AnnotationVisitor av = cw.visitAnnotation("Lp/A;", true);
        open.push(av);
        for (int i = 1; i < depth; i++) {
            av = kind == '[' ? av.visitArray(open.size() == 1 ? "v" : null) : av.visitAnnotation("v", "Lp/A;");
            open.push(av);
        }
        av.visit(kind == '[' && open.size() > 1 ? null : "v", 1);
        while (!open.isEmpty()) {
            open.pop().visitEnd();
        }
        MethodVisitor mv = cw.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()I", null, null);
        mv.visitCode();
        mv.visitInsn(Opcodes.ICONST_1);
        mv.visitInsn(Opcodes.IRETURN);
        return end(cw, mv);
    }

    /**
     * {@code p.Y}, version 55, written by hand: a chain of {@code chain} CONSTANT_Dynamic entries (bootstrap
     * {@code ConstantBootstraps.explicitCast}; the first's argument a CONSTANT_Integer, each other's the entry below, so the top has
     * size {@code chain}); {@code static int f()} is {@code ldc_w top; ireturn} or {@code iconst_0; ireturn}; and with
     * {@code arrays > 0} a class annotation whose value is {@code arrays} arrays of one value around a value of tag {@code I} that
     * names the top (depth {@code arrays + 1}).
     */
    static byte[] dynamic(int chain, int arrays, boolean ldc) throws IOException {
        ByteArrayOutputStream poolBytes = new ByteArrayOutputStream();
        DataOutputStream pool = new DataOutputStream(poolBytes);
        int[] count = {1};
        Map<String, Integer> utf = new LinkedHashMap<>();
        java.util.function.Function<String, Integer> utf8 = s -> utf.computeIfAbsent(s, k -> {
            try { pool.writeByte(1); pool.writeUTF(k); } catch (IOException e) { throw new java.io.UncheckedIOException(e); }
            return count[0]++;
        });
        int thisClass = utf8.apply("p/Y");
        pool.writeByte(7); pool.writeShort(thisClass); thisClass = count[0]++;
        int superName = utf8.apply("java/lang/Object");
        pool.writeByte(7); pool.writeShort(superName); int superClass = count[0]++;
        int boot = utf8.apply("java/lang/invoke/ConstantBootstraps");
        pool.writeByte(7); pool.writeShort(boot); int bootClass = count[0]++;
        int castName = utf8.apply("explicitCast");
        int castDesc = utf8.apply("(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;Ljava/lang/Object;)Ljava/lang/Object;");
        pool.writeByte(12); pool.writeShort(castName); pool.writeShort(castDesc); int castNat = count[0]++;
        pool.writeByte(10); pool.writeShort(bootClass); pool.writeShort(castNat); int castRef = count[0]++;
        pool.writeByte(15); pool.writeByte(6); pool.writeShort(castRef); int handle = count[0]++;
        int cName = utf8.apply("c");
        int cDesc = utf8.apply("I");
        pool.writeByte(12); pool.writeShort(cName); pool.writeShort(cDesc); int cNat = count[0]++;
        pool.writeByte(3); pool.writeInt(1); int one = count[0]++;
        List<int[]> bootstraps = new ArrayList<>();
        int top = one;
        for (int k = 0; k < chain; k++) {
            bootstraps.add(new int[] {handle, top});
            pool.writeByte(17); pool.writeShort(bootstraps.size() - 1); pool.writeShort(cNat);
            top = count[0]++;
        }
        int codeName = utf8.apply("Code");
        int bsmName = utf8.apply("BootstrapMethods");
        int annotationsName = utf8.apply("RuntimeVisibleAnnotations");
        int annotationType = utf8.apply("Lp/A;");
        int element = utf8.apply("v");
        int fName = utf8.apply("f");
        int fDesc = utf8.apply("()I");
        if (count[0] > 0xffff) {
            throw new IllegalArgumentException("constant pool too large: " + count[0]);
        }
        byte[] code = ldc ? new byte[] {0x13, (byte) (top >> 8), (byte) top, (byte) 0xac} : new byte[] {0x03, (byte) 0xac};

        ByteArrayOutputStream bodyBytes = new ByteArrayOutputStream();
        DataOutputStream body = new DataOutputStream(bodyBytes);
        body.writeShort(0x21); body.writeShort(thisClass); body.writeShort(superClass); body.writeShort(0); // no interfaces
        body.writeShort(0); // no fields
        body.writeShort(1); // public static int f()
        body.writeShort(0x09); body.writeShort(fName); body.writeShort(fDesc);
        body.writeShort(1);
        body.writeShort(codeName); body.writeInt(12 + code.length);
        body.writeShort(1); body.writeShort(0); body.writeInt(code.length); body.write(code);
        body.writeShort(0); body.writeShort(0); // no exception table, no attributes
        body.writeShort((chain > 0 ? 1 : 0) + (arrays > 0 ? 1 : 0));
        if (chain > 0) {
            ByteArrayOutputStream tableBytes = new ByteArrayOutputStream();
            DataOutputStream table = new DataOutputStream(tableBytes);
            table.writeShort(bootstraps.size());
            for (int[] b : bootstraps) {
                table.writeShort(b[0]); table.writeShort(b.length - 1);
                for (int i = 1; i < b.length; i++) { table.writeShort(b[i]); }
            }
            body.writeShort(bsmName); body.writeInt(tableBytes.size()); body.write(tableBytes.toByteArray());
        }
        if (arrays > 0) {
            body.writeShort(annotationsName); body.writeInt(2 + 2 + 2 + 2 + 3 * arrays + 3);
            body.writeShort(1); body.writeShort(annotationType); body.writeShort(1); body.writeShort(element);
            for (int i = 0; i < arrays; i++) { body.writeByte('['); body.writeShort(1); }
            body.writeByte('I'); body.writeShort(top);
        }
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        DataOutputStream file = new DataOutputStream(out);
        file.writeInt(0xcafebabe); file.writeShort(0); file.writeShort(55); file.writeShort(count[0]);
        file.write(poolBytes.toByteArray());
        file.write(bodyBytes.toByteArray());
        return out.toByteArray();
    }

    // ---- one probe

    private static boolean overflow(Throwable thrown) {
        Set<Throwable> seen = Collections.newSetFromMap(new IdentityHashMap<>());
        for (Throwable t = thrown; t != null && seen.add(t); t = t.getCause()) {
            if (t instanceof StackOverflowError) {
                return true;
            }
        }
        return false;
    }

    private static String outcome(Ir.Document doc) {
        Ir.Method m = doc.methods().get(0);
        return m instanceof Ir.Refused r ? "refused " + r.reasons().stream().map(Ir.Reason::code).distinct().toList() : "lifted";
    }

    /** The outcome on an analysis thread of {@code bytes}, or null for a {@link StackOverflowError}. */
    static String once(Input in, long bytes) throws Exception {
        ClassPath cp = ClassPath.ofClasses(in.classes());
        try {
            Ir.Document doc = AnalysisThread.<Ir.Document, StructureFailure>run(in.entry(), bytes,
                    () -> Lifter.liftDocument(cp, List.of(in.entry()), Ir.Compiler.assembler, false, Structurer::structure));
            return outcome(doc);
        } catch (Exception | Error e) {
            if (overflow(e)) {
                return null;
            }
            throw e;
        }
    }

    public static void main(String[] args) throws Exception {
        switch (args[0]) {
            case "run" -> {
                Input in = input(args[1]);
                long bytes = Long.parseLong(args[2]);
                int warmups = Integer.parseInt(args[3]);
                for (int i = 0; i < warmups; i++) {
                    if (once(in, AnalysisThread.STACK_BYTES) == null) {
                        System.out.println("failure: overflow on S in a warm-up");
                        System.exit(4);
                    }
                }
                String r;
                try {
                    r = once(in, bytes);
                } catch (Exception | Error e) {
                    System.out.println("failure: " + e);
                    System.exit(4);
                    return;
                }
                System.out.println(r == null ? "overflow" : "ok " + r);
                System.exit(r == null ? 3 : 0);
            }
            case "inputs" -> {
                for (String name : args.length > 1 ? List.of(args).subList(1, args.length) : INPUTS) {
                    Input in = input(name);
                    long t0 = System.nanoTime();
                    String r = once(in, AnalysisThread.STACK_BYTES);
                    int size = in.classes().values().stream().mapToInt(b -> b.length).sum();
                    System.out.printf("%s: %s; %,d bytes of class file; on S: %s (%.1f s)%n", name, in.what(), size, r, (System.nanoTime() - t0) / 1e9);
                }
            }
            case "bisect" -> bisect(args[1], args[2], List.of(args).subList(3, args.length));
            default -> throw new IllegalArgumentException(args[0]);
        }
    }

    // ---- the bisection

    private static final long KIB = 1024;
    private static final long S8 = AnalysisThread.STACK_BYTES / 8;

    private static int probe(String java, String classPath, List<String> mode, String input, long bytes, int warmups, StringBuilder line)
            throws IOException, InterruptedException {
        List<String> cmd = new ArrayList<>(List.of(java, "-XX:+UseSerialGC", "-XX:ActiveProcessorCount=1", "-Xmx2g"));
        cmd.addAll(mode);
        cmd.addAll(List.of("-cp", classPath, "achates.lift.Stack", "run", input, Long.toString(bytes), Integer.toString(warmups)));
        Process p = new ProcessBuilder(cmd).redirectErrorStream(true).start();
        String out = new String(p.getInputStream().readAllBytes()).strip();
        int exit = p.waitFor();
        line.setLength(0);
        line.append(out);
        return exit;
    }

    static void bisect(String java, String classPath, List<String> inputs) throws Exception {
        Map<String, List<String>> modes = new LinkedHashMap<>();
        modes.put("-Xint", List.of("-Xint"));
        modes.put("default", List.of());
        modes.put("C1", List.of("-XX:TieredStopAtLevel=1"));
        for (String input : inputs) {
            for (Map.Entry<String, List<String>> mode : modes.entrySet()) {
                int warmups = mode.getValue().contains("-Xint") ? 0 : 3;
                StringBuilder line = new StringBuilder();
                long t0 = System.nanoTime();
                int at8 = probe(java, classPath, mode.getValue(), input, S8, warmups, line);
                String outcome = line.toString();
                if (at8 == 4) {
                    System.out.printf("%s | %s | failure: %s%n", input, mode.getKey(), outcome);
                    continue;
                }
                if (at8 != 0) {
                    int atS = probe(java, classPath, mode.getValue(), input, AnalysisThread.STACK_BYTES, warmups, line);
                    System.out.printf("%s | %s | over S/8 = 32 MiB; on S: %s%n", input, mode.getKey(), atS == 0 ? line : "overflow");
                    continue;
                }
                long lo = 0; // the largest size that overflowed (0: none tried)
                long hi = S8; // the smallest size that completed
                long floor = 128 * KIB;
                if (probe(java, classPath, mode.getValue(), input, floor, warmups, line) == 0) {
                    hi = floor;
                } else {
                    lo = floor;
                    while (hi - lo > Math.max(16 * KIB, hi / 32)) {
                        long mid = ((lo + hi) / 2) / (4 * KIB) * (4 * KIB);
                        int r = probe(java, classPath, mode.getValue(), input, mid, warmups, line);
                        if (r == 0) {
                            hi = mid;
                        } else if (r == 3) {
                            lo = mid;
                        } else {
                            throw new IllegalStateException(input + " " + mode.getKey() + " at " + mid + ": " + line);
                        }
                    }
                }
                System.out.printf("%s | %s | completes at %,d KiB%s | %s | %.0f s%n", input, mode.getKey(), hi / KIB,
                        lo == 0 ? " (the floor tried)" : ", overflows at " + String.format("%,d", lo / KIB) + " KiB", outcome,
                        (System.nanoTime() - t0) / 1e9);
            }
        }
    }
}
