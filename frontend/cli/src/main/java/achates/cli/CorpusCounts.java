package achates.cli;

import achates.fixture.Compilers;
import achates.lift.ClassPath;
import achates.scan.ScanReport;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.Handle;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.FieldInsnNode;
import org.objectweb.asm.tree.LineNumberNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.analysis.Analyzer;
import org.objectweb.asm.tree.analysis.AnalyzerException;
import org.objectweb.asm.tree.analysis.BasicInterpreter;
import org.objectweb.asm.tree.analysis.BasicValue;
import org.objectweb.asm.util.Printer;

/**
 * The counts that {@code achates eval-corpus} adds to a library's scan ({@code plan/M7-tasks.md}, M7-T2; {@code docs/scan.md} section 8). All are read from the
 * class files, none from a verdict, and none changes one:
 * <ul>
 *   <li>(a) the {@code invokedynamic} sites whose bootstrap is {@code java/lang/runtime/SwitchBootstraps.typeSwitch} (KS5's (C)), with the sites of every other
 *       bootstrap beside them;
 *   <li>(b) the direct call sites of each method that {@code kotlin/jvm/internal/Intrinsics} declares in the pinned standard library (KI2,
 *       {@code docs/notes/kotlin-intrinsics.md} section 3): the invocation instructions whose symbolic owner it is, in every method of every class file of the jar,
 *       dead code included; bytecode sites, not executed calls;
 *   <li>(c) the refusals that {@code plan/M7.md} "Carried from M2-S3" asks to have counted: a rejected method whose only reason is an
 *       {@code UNSUPPORTED_INSN} at an instruction that no path reaches (dead code), and the {@code UNSUPPORTED_INSN:getstatic} refusals at a
 *       {@code getstatic kotlin/Unit.INSTANCE}.
 * </ul>
 */
final class CorpusCounts {
    private CorpusCounts() {}

    static final String INTRINSICS = "kotlin/jvm/internal/Intrinsics";
    private static final String SWITCH_BOOTSTRAPS = "java/lang/runtime/SwitchBootstraps";
    private static final String UNIT = "kotlin/Unit";

    /** The census of the class files of one jar. {@code unreadable} lists the entries a reader could not parse. */
    record Census(int classes, int typeSwitchSites, Map<String, Integer> bootstraps, Map<String, Integer> intrinsics, List<String> unreadable) {
        int intrinsicSites() {
            return intrinsics.values().stream().mapToInt(Integer::intValue).sum();
        }
    }

    // ---- (a) and (b) ---------------------------------------------------------------------------------------------------------------

    /** The methods of {@code kotlin/jvm/internal/Intrinsics} in the pinned standard library, {@code <name><descriptor>}, in the class file's order. */
    static List<String> declaredIntrinsics() throws IOException {
        Path stdlib = Compilers.kotlinStdlib();
        try (ZipFile zip = new ZipFile(stdlib.toFile())) {
            ZipEntry e = zip.getEntry(INTRINSICS + ".class");
            if (e == null) {
                throw new IOException(stdlib + " has no " + INTRINSICS + ".class");
            }
            try (InputStream in = zip.getInputStream(e)) {
                ClassNode cn = new ClassNode();
                new ClassReader(in.readAllBytes()).accept(cn, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
                List<String> out = new ArrayList<>();
                for (MethodNode m : cn.methods) {
                    out.add(m.name + m.desc);
                }
                return List.copyOf(out);
            }
        }
    }

    /**
     * Counts the sites in every class file of {@code jar} outside {@code META-INF/} (a module descriptor is no class of the library). {@code declared} orders the
     * intrinsics: the declared methods first, in its order, each with its count (zero too); a descriptor met that the pinned class does not declare follows, sorted.
     */
    static Census census(Path jar, List<String> declared) throws IOException {
        int[] typeSwitch = {0};
        Map<String, Integer> bootstraps = new TreeMap<>();
        Map<String, Integer> seen = new HashMap<>();
        List<String> unreadable = new ArrayList<>();
        int classes = 0;
        try (ZipFile zip = new ZipFile(jar.toFile())) {
            List<? extends ZipEntry> entries = zip.stream().filter(e -> !e.isDirectory() && e.getName().endsWith(".class") && !e.getName().startsWith("META-INF/")
                    && !e.getName().equals("module-info.class")).sorted(java.util.Comparator.comparing(ZipEntry::getName)).toList();
            for (ZipEntry e : entries) {
                classes++;
                byte[] bytes;
                try (InputStream in = zip.getInputStream(e)) {
                    bytes = in.readAllBytes();
                }
                try {
                    new ClassReader(bytes).accept(new ClassVisitor(Opcodes.ASM9) {
                        @Override
                        public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
                            return new MethodVisitor(Opcodes.ASM9) {
                                @Override
                                public void visitMethodInsn(int opcode, String owner, String n, String d, boolean itf) {
                                    if (owner.equals(INTRINSICS)) {
                                        seen.merge(n + d, 1, Integer::sum);
                                    }
                                }

                                @Override
                                public void visitInvokeDynamicInsn(String n, String d, Handle bsm, Object... args) {
                                    bootstraps.merge(bsm.getOwner() + "." + bsm.getName(), 1, Integer::sum);
                                    if (bsm.getOwner().equals(SWITCH_BOOTSTRAPS) && bsm.getName().equals("typeSwitch")) {
                                        typeSwitch[0]++;
                                    }
                                }
                            };
                        }
                    }, ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
                } catch (RuntimeException ex) {
                    unreadable.add(e.getName() + ": " + ex);
                }
            }
        }
        Map<String, Integer> ordered = new LinkedHashMap<>();
        for (String m : declared) {
            ordered.put(m, seen.getOrDefault(m, 0));
        }
        new TreeMap<>(seen).forEach((m, k) -> ordered.putIfAbsent(m, k));
        return new Census(classes, typeSwitch[0], bootstraps, ordered, unreadable);
    }

    /** The census file {@code docs/runs/M7-scan/intrinsics-<library>.txt}: a header, one tab-separated line for each method, the total. */
    static String intrinsicsText(String library, String jar, String sha256, Census c, List<String> declared) {
        StringBuilder sb = new StringBuilder();
        sb.append("# achates eval-corpus: direct call sites of ").append(INTRINSICS).append(" in ").append(library).append(" (").append(jar).append(", SHA-256 ").append(sha256).append(")\n");
        sb.append("# method = <name><descriptor> as in docs/notes/kotlin-intrinsics.md section 3 (the ").append(declared.size()).append(" methods of the pinned kotlin-stdlib, in its class file's order);"
                + " a line marked (not declared) is a descriptor the pinned class does not have\n");
        sb.append("# sites = invocation instructions whose symbolic owner is Intrinsics, in every method of every class file of the jar outside META-INF/ (constructors, generated and dead"
                + " code included): bytecode sites, not executed calls\n");
        sb.append("# classes: ").append(c.classes()).append("\n");
        sb.append("method\tsites\n");
        Set<String> known = Set.copyOf(declared);
        c.intrinsics().forEach((m, k) -> sb.append(m).append(known.contains(m) ? "" : " (not declared)").append('\t').append(k).append('\n'));
        sb.append("total\t").append(c.intrinsicSites()).append('\n');
        return sb.toString();
    }

    // ---- (c) -----------------------------------------------------------------------------------------------------------------------

    /**
     * @param deadCode rejected methods whose one reason is an {@code UNSUPPORTED_INSN} at the first instruction no path reaches (the mnemonic and the line agree
     *     with the reason)
     * @param deadMnemonics those refusals by mnemonic
     * @param unitReasons {@code UNSUPPORTED_INSN:getstatic} reasons at a {@code getstatic kotlin/Unit.INSTANCE}
     * @param unitMethods the rejected methods that have one
     * @param unreadable the methods whose class could not be read or analysed, with the reason
     */
    record Refusals(int deadCode, Map<String, Integer> deadMnemonics, int unitReasons, int unitMethods, List<String> unreadable) {}

    /** The counts of (c) over the rejected rows of {@code rows}, from the class files of {@code path}. */
    static Refusals refusals(ClassPath path, List<ScanReport.Row> rows) {
        int dead = 0;
        int unitReasons = 0;
        int unitMethods = 0;
        Map<String, Integer> mnemonics = new TreeMap<>();
        List<String> unreadable = new ArrayList<>();
        Map<String, ClassNode> classes = new HashMap<>();
        for (ScanReport.Row row : rows) {
            if (!row.verdict().equals(ScanReport.REJECTED) || row.reasons().isEmpty()) {
                continue;
            }
            boolean onlyInsn = row.reasons().stream().allMatch(r -> r.code().equals("UNSUPPORTED_INSN") && r.detail().isPresent());
            boolean anyGetstatic = row.reasons().stream().anyMatch(r -> r.code().equals("UNSUPPORTED_INSN") && r.detail().filter("getstatic"::equals).isPresent());
            boolean candidateDead = row.reasons().size() == 1 && onlyInsn;
            if (!candidateDead && !anyGetstatic) {
                continue;
            }
            int hash = row.id().indexOf('#');
            int paren = row.id().indexOf('(', hash);
            if (hash < 0 || paren < 0) {
                continue;
            }
            String owner = row.id().substring(0, hash);
            String name = row.id().substring(hash + 1, paren);
            String desc = row.id().substring(paren);
            MethodNode method;
            try {
                ClassNode cn = classes.get(owner);
                if (cn == null) {
                    Optional<byte[]> bytes = path.find(owner);
                    if (bytes.isEmpty()) {
                        continue;
                    }
                    cn = new ClassNode();
                    new ClassReader(bytes.get()).accept(cn, ClassReader.SKIP_FRAMES);
                    classes.put(owner, cn);
                }
                method = cn.methods.stream().filter(m -> m.name.equals(name) && m.desc.equals(desc)).findFirst().orElse(null);
            } catch (IOException | RuntimeException e) {
                unreadable.add(row.id() + ": " + e);
                continue;
            }
            if (method == null || method.instructions.size() == 0) {
                continue;
            }
            if (candidateDead) {
                ScanReport.Reason r = row.reasons().get(0);
                try {
                    Unreached first = firstUnreached(owner, method);
                    if (first != null && first.mnemonic().equals(r.detail().orElseThrow()) && (r.line().isEmpty() || first.line() == r.line().get())) {
                        dead++;
                        mnemonics.merge(first.mnemonic(), 1, Integer::sum);
                    }
                } catch (AnalyzerException | RuntimeException e) {
                    unreadable.add(row.id() + ": " + e);
                }
            }
            if (anyGetstatic) {
                List<Integer> unitLines = new ArrayList<>();
                int getstatics = 0;
                int line = 0;
                for (AbstractInsnNode in : method.instructions) {
                    if (in instanceof LineNumberNode l) {
                        line = l.line;
                    } else if (in.getOpcode() == Opcodes.GETSTATIC) {
                        getstatics++;
                        FieldInsnNode f = (FieldInsnNode) in;
                        if (f.owner.equals(UNIT) && f.name.equals("INSTANCE")) {
                            unitLines.add(line);
                        }
                    }
                }
                int mine = 0;
                for (ScanReport.Reason r : row.reasons()) {
                    if (r.code().equals("UNSUPPORTED_INSN") && r.detail().filter("getstatic"::equals).isPresent()
                            && (r.line().isPresent() ? unitLines.contains(r.line().get()) : !unitLines.isEmpty() && unitLines.size() == getstatics)) {
                        mine++;
                    }
                }
                if (mine > 0) {
                    unitReasons += mine;
                    unitMethods++;
                }
            }
        }
        return new Refusals(dead, mnemonics, unitReasons, unitMethods, List.copyOf(unreadable));
    }

    private record Unreached(String mnemonic, int line) {}

    /** The first instruction (in code order) that no path from the first instruction reaches, with its mnemonic and source line; {@code null} when all are reached. */
    private static Unreached firstUnreached(String owner, MethodNode method) throws AnalyzerException {
        Analyzer<BasicValue> analyzer = new Analyzer<>(new BasicInterpreter());
        var frames = analyzer.analyze(owner, method);
        int line = -1;
        for (int i = 0; i < method.instructions.size(); i++) {
            AbstractInsnNode in = method.instructions.get(i);
            if (in instanceof LineNumberNode l) {
                line = l.line;
            }
            if (in.getOpcode() >= 0 && frames[i] == null) {
                return new Unreached(Printer.OPCODES[in.getOpcode()].toLowerCase(Locale.ROOT), line);
            }
        }
        return null;
    }
}
