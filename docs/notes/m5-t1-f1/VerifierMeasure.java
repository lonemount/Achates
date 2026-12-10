package achates.lift;

import java.lang.management.ManagementFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.stream.Stream;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;

/** Measurements only: the actual G0–G7 implementation, never a second verdict reader. */
public final class VerifierMeasure {
    private VerifierMeasure() {}
    static void jar(Path path, Map<String, byte[]> bytes) throws Exception {
        try (ZipFile zip = new ZipFile(path.toFile())) {
            for (var entry : zip.stream().filter(e -> e.getName().endsWith(".class") && !e.getName().startsWith("META-INF/") && !e.getName().endsWith("module-info.class") && !e.getName().endsWith("package-info.class")).toList()) {
                try (var in = zip.getInputStream(entry)) {
                    byte[] b = in.readAllBytes();
                    bytes.putIfAbsent(World.binary(new ClassReader(b).getClassName()), b);
                }
            }
        }
    }
    static final class Stats {
        final Map<JvmVerifier.Outcome, Integer> outcomes = new TreeMap<>();
        int count, major50, maxW, maxDefinitions, batches;
        String maxTarget = "";
        long cpu;
        void run(Map<String, byte[]> bytes, Iterable<String> subjects, boolean links) throws Exception {
            JvmVerifier verifier = null;
            int inBatch = 256;
            long before = ManagementFactory.getThreadMXBean().getCurrentThreadCpuTime();
            for (String target : subjects) {
                if (inBatch == 256) {
                    // Each target is asked once. G1 makes splitting independent target runs equivalent.
                    // Keep the same first-hit byte index; only parsed World state and memos are dropped.
                    verifier = new JvmVerifier(new World(ClassPath.ofClasses(bytes), false));
                    inBatch = 0; batches++;
                }
                inBatch++; count++;
                if (new ClassReader(bytes.get(target)).readUnsignedShort(6) == 50) { major50++; }
                if (links) {
                    JvmVerifier.Result result = verifier.link(target);
                    outcomes.merge(result.outcome(), 1, Integer::sum);
                    if (result.outcome() == JvmVerifier.Outcome.TOOL) { throw new AssertionError(target + ": " + result.failure()); }
                    if (result.work() > maxW) { maxW = result.work(); maxTarget = target; }
                    maxDefinitions = Math.max(maxDefinitions, result.definitions());
                } else {
                    outcomes.merge(verifier.verifierChoice(target) ? JvmVerifier.Outcome.CHOICE : JvmVerifier.Outcome.LINKED, 1, Integer::sum);
                }
            }
            cpu += ManagementFactory.getThreadMXBean().getCurrentThreadCpuTime() - before;
        }
        void print() {
            System.out.println("subjects=" + count + " batches=" + batches + " major50=" + major50 + " outcomes=" + outcomes + " maxW=" + maxW + " target=" + maxTarget + " maxDefinitions=" + maxDefinitions + " callerCPU=" + cpu / 1e9);
        }
    }
    // The architect's exact ladder: one default and 1,000 abstract signatures at the root.
    static Map<String, byte[]> noteLadder() {
        Map<String, byte[]> bytes = new LinkedHashMap<>();
        var root = VerifierShapes.itf("v/LA0");
        VerifierShapes.scalar(root); // a static method adds no inherited signature
        VerifierShapes.method(root, org.objectweb.asm.Opcodes.ACC_PUBLIC, "d", "()I", mv -> {
            mv.visitInsn(org.objectweb.asm.Opcodes.ICONST_1); mv.visitInsn(org.objectweb.asm.Opcodes.IRETURN);
        });
        for (int i = 0; i < 1000; i++) {
            root.visitMethod(org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_ABSTRACT, "a" + i, "()I", null, null).visitEnd();
        }
        VerifierShapes.put(bytes, "v/LA0", root.toByteArray());
        VerifierShapes.put(bytes, "v/LB0", VerifierShapes.itf("v/LB0").toByteArray());
        for (int i = 1; i <= 11; i++) {
            String[] supers = {"v/LA" + (i - 1), "v/LB" + (i - 1)};
            VerifierShapes.put(bytes, "v/LA" + i, VerifierShapes.itf("v/LA" + i, supers).toByteArray());
            VerifierShapes.put(bytes, "v/LB" + i, VerifierShapes.itf("v/LB" + i, supers).toByteArray());
        }
        VerifierShapes.put(bytes, "v/LC", VerifierShapes.simple("v/LC", org.objectweb.asm.Opcodes.V21, "java/lang/Object", "v/LA11", "v/LB11"));
        return bytes;
    }
    // At exactly W_L: 360 chain classes (65,340), plus 64 verifier loads of P=3 and one of P=4.
    static Map<String, byte[]> exact() {
        Map<String, byte[]> bytes = VerifierShapes.chain("v/E", 360, 0);
        var target = VerifierShapes.type("v/E359", org.objectweb.asm.Opcodes.V21, "v/E358");
        for (int i = 0; i < 65; i++) {
            String name = "v/F" + i;
            VerifierShapes.put(bytes, name, VerifierShapes.simple(name, org.objectweb.asm.Opcodes.V21, i == 64 ? "v/E1" : "v/E0"));
            VerifierShapes.method(target, org.objectweb.asm.Opcodes.ACC_PUBLIC | org.objectweb.asm.Opcodes.ACC_STATIC, "f" + i, "(L" + name + ";)Lv/E0;", mv -> {
                mv.visitVarInsn(org.objectweb.asm.Opcodes.ALOAD, 0); mv.visitInsn(org.objectweb.asm.Opcodes.ARETURN);
            });
        }
        VerifierShapes.put(bytes, "v/E359", target.toByteArray());
        return bytes;
    }
    public static void main(String[] args) throws Exception {
        long start = System.nanoTime();
        boolean links = args[0].equals("links");
        Stats stats = new Stats();
        if (args[1].equals("record")) {
            Path root = Path.of(args[2]);
            Map<String, byte[]> stdlib = new LinkedHashMap<>(); jar(Path.of(args[3]), stdlib);
            Map<Path, List<Path>> units = new TreeMap<>();
            try (Stream<Path> walk = Files.walk(root)) {
                for (Path file : walk.filter(p -> p.toString().endsWith(".class")).sorted().toList()) {
                    Path relative = root.relativize(file);
                    Path unit = relative.subpath(0, 4);
                    if (unit.getFileName().toString().startsWith("VerifierChoice")) { continue; } // step 0b's six waiting fixtures
                    units.computeIfAbsent(unit, x -> new ArrayList<>()).add(file);
                }
            }
            for (var unit : units.entrySet()) {
                Map<String, byte[]> bytes = new LinkedHashMap<>();
                for (Path file : unit.getValue()) {
                    byte[] b = Files.readAllBytes(file); bytes.putIfAbsent(World.binary(new ClassReader(b).getClassName()), b);
                }
                TreeSet<String> subjects = new TreeSet<>(bytes.keySet());
                if (unit.getKey().getName(0).toString().equals("kotlinc")) { stdlib.forEach(bytes::putIfAbsent); }
                stats.run(bytes, subjects, links);
            }
            System.out.println("units=" + units.size());
        } else if (args[1].equals("jars")) {
            Map<String, byte[]> bytes = new LinkedHashMap<>();
            for (int i = 2; i < args.length; i++) { jar(Path.of(args[i]), bytes); }
            stats.run(bytes, new TreeSet<>(bytes.keySet()), links);
        } else if (args[1].equals("cost")) {
            if (JvmVerifier.problem() != null) { throw new AssertionError(JvmVerifier.problem()); }
            for (String shape : args.length > 2 ? List.of(args[2]) : List.of("chain", "interface", "ladder", "exact")) {
                Map<String, byte[]> bytes = switch (shape) {
                    case "chain" -> VerifierShapes.chain("v/C", 360, 50);
                    case "interface" -> VerifierShapes.interfaces("v/I", 254);
                    case "ladder" -> noteLadder();
                    default -> exact();
                };
                String target = shape.equals("chain") ? "v.C359" : shape.equals("interface") ? "v.IC" : shape.equals("ladder") ? "v.LC" : "v.E359";
                JvmVerifier verifier = VerifierShapes.verifier(bytes);
                verifier.paths(World.internal(target)); verifier.verifierChoice(target);
                System.gc(); // isolate retained memory after the reader and preceding diagnostic shapes
                long cpuBefore = ManagementFactory.getOperatingSystemMXBean() instanceof com.sun.management.OperatingSystemMXBean bean ? bean.getProcessCpuTime() : 0;
                long wallBefore = System.nanoTime();
                long heapBefore = ManagementFactory.getMemoryMXBean().getHeapMemoryUsage().getUsed();
                long nonHeapBefore = ManagementFactory.getMemoryMXBean().getNonHeapMemoryUsage().getUsed();
                JvmVerifier.Result result = verifier.link(target);
                if (result.outcome() != JvmVerifier.Outcome.LINKED || shape.equals("exact") && result.work() != JvmVerifier.W_LIMIT) { throw new AssertionError(result); }
                long wallAfter = System.nanoTime();
                long cpuAfter = ManagementFactory.getOperatingSystemMXBean() instanceof com.sun.management.OperatingSystemMXBean bean ? bean.getProcessCpuTime() : 0;
                long heapAtEnd = ManagementFactory.getMemoryMXBean().getHeapMemoryUsage().getUsed();
                long nonHeapAtEnd = ManagementFactory.getMemoryMXBean().getNonHeapMemoryUsage().getUsed();
                String rss = Files.readString(Path.of("/proc/self/status")).lines().filter(l -> l.startsWith("VmRSS:") || l.startsWith("VmHWM:")).collect(java.util.stream.Collectors.joining(", "));
                System.gc(); // the memo retains no loader; compare total retained memory after completion
                System.out.println(shape + " W=" + result.work() + " definitions=" + result.definitions() + " CPU=" + (cpuAfter - cpuBefore) / 1e9 + " wall=" + (wallAfter - wallBefore) / 1e9
                        + " heapBefore=" + heapBefore + " nonHeapBefore=" + nonHeapBefore + " heapAtEnd=" + heapAtEnd + " nonHeapAtEnd=" + nonHeapAtEnd + " " + rss + " retainedHeap=" + ManagementFactory.getMemoryMXBean().getHeapMemoryUsage().getUsed() + " retainedNonHeap=" + ManagementFactory.getMemoryMXBean().getNonHeapMemoryUsage().getUsed());
            }
        } else { throw new AssertionError(args[1]); }
        stats.print(); System.out.println("wall=" + (System.nanoTime() - start) / 1e9);
    }
}
