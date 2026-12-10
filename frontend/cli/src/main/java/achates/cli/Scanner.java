package achates.cli;

import achates.fixture.Compilers;
import achates.ir.Ir;
import achates.ir.IrError;
import achates.ir.IrException;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.EntryException;
import achates.lift.LiftFailure;
import achates.lift.Lifter;
import achates.own.Checked;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.own.OwnException;
import achates.scan.ScanReport;
import achates.structure.StructureFailure;
import java.io.IOException;
import java.nio.file.FileSystemLoopException;
import java.nio.file.FileVisitOption;
import java.nio.file.FileVisitResult;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.SimpleFileVisitor;
import java.nio.file.attribute.BasicFileAttributes;
import java.util.ArrayList;
import java.util.Collection;
import java.util.EnumSet;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassVisitor;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/**
 * The analysis of {@code achates scan} ({@code docs/scan.md}): what {@code achates extract --closure} and {@code achates check} do, over every method
 * of a class path, with no Lean. It lifts through {@link Lifting}, as every command does, and takes the verdicts from {@link OwnChecker}'s manifest, so a
 * scan says what {@code achates lean} would do and nothing of its own.
 *
 * <p>The class path is cut into <em>units</em>, each lifted against its own search path with its own compiler:
 * <ul>
 *   <li>the directories whose class files lie directly under them (the class's name is its path below the directory) and the jars, together, are one
 *       unit that searches all of them;
 *   <li>a directory that holds class files deeper than its own name allows, such as the output of {@code achates fixtures build}
 *       ({@code <out>/<compiler>/<set>/<fixture>/<package>/<Class>.class}), is a build directory: each place that class files are rooted at is a unit that
 *       searches only itself, because one fixture's {@code p.A} is not another's.
 * </ul>
 * A unit with an unreadable class stops whole. Other pipeline failures are retried class by class.
 */
final class Scanner {
    private Scanner() {}

    /** A request that cannot be answered as given (an entry that is not in the class path, no compiler); the command says so and exits 1. */
    static final class UsageException extends Exception {
        private static final long serialVersionUID = 1L;

        UsageException(String message) {
            super(message);
        }
    }

    /** A set of classes lifted together. */
    private record Unit(String name, Ir.Compiler compiler, ClassPath path, List<String> classes, boolean stopped) {}

    /**
     * @param entries the methods to scan; empty: every method that has code, of every class of every unit
     * @param compiler the compiler of every unit; null: the one that the place of each unit names ({@link BuildDirectory})
     */
    static ScanReport scan(List<Path> classpath, Ir.Compiler compiler, List<String> entries) throws UsageException, IOException {
        List<ScanReport.Failure> failures = new ArrayList<>();
        List<Unit> units = units(classpath, compiler, failures);
        boolean all = entries.isEmpty();
        Map<Unit, List<String>> routed = new LinkedHashMap<>();
        Set<String> placed = new HashSet<>();
        for (Unit u : units) {
            Set<String> classes = new HashSet<>(u.classes());
            List<String> mine = new ArrayList<>();
            for (String e : entries) {
                int hash = e.indexOf('#');
                if (hash > 0 && classes.contains(e.substring(0, hash))) {
                    mine.add(e);
                    placed.add(e);
                }
            }
            routed.put(u, mine);
        }
        // A stopped index cannot prove an entry absent. Its unit failure takes precedence over a usage error.
        boolean complete = units.stream().noneMatch(Unit::stopped);
        for (String e : entries) {
            if (!placed.contains(e) && complete) {
                throw new UsageException("the entry " + e + " is not a method of a class of the class path (<Class>#<name><descriptor>)");
            }
        }
        List<ScanReport.Unit> reportUnits = new ArrayList<>();
        List<ScanReport.Row> rows = new ArrayList<>();
        List<ScanReport.ClosedWorld> closed = new ArrayList<>();
        List<ScanReport.Outside> outside = new ArrayList<>();
        for (Unit u : units) {
            reportUnits.add(new ScanReport.Unit(u.name(), u.compiler().name(), u.classes().size()));
            if (u.stopped()) {
                continue;
            }
            if (!all && routed.get(u).isEmpty()) {
                continue;
            }
            scanUnit(u, all, routed.get(u), rows, outside, closed, failures);
        }
        return new ScanReport(all ? ScanReport.ALL : ScanReport.ENTRIES, classpath.stream().map(Path::toString).toList(), entries, reportUnits, rows, outside, closed, failures);
    }

    // ---- units -----------------------------------------------------------------------------------------------------------

    private static List<Unit> units(List<Path> elements, Ir.Compiler explicit, List<ScanReport.Failure> failures) throws UsageException, IOException {
        for (Path e : elements) {
            if (!Files.exists(e)) {
                throw new UsageException("class path element does not exist: " + e);
            }
        }
        List<Path> plain = new ArrayList<>();
        Set<Path> buildRoots = new TreeSet<>();
        for (Path e : elements) {
            if (!Files.isDirectory(e)) {
                plain.add(e);
                continue;
            }
            Set<Path> roots = rootsOfDirectory(e, failures);
            if (roots.isEmpty() || (roots.size() == 1 && roots.contains(lexical(e.toAbsolutePath())))) {
                plain.add(e);
            } else {
                buildRoots.addAll(roots);
            }
        }
        List<Unit> out = new ArrayList<>();
        if (!plain.isEmpty()) {
            Ir.Compiler c = explicit != null ? explicit : compilerOf(BuildDirectory.compilerOf(plain), String.join(":", plain.stream().map(Path::toString).toList()));
            out.add(indexedUnit(String.join(":", plain.stream().map(Path::toString).toList()), c, plain, failures));
        }
        for (Path root : buildRoots) {
            Ir.Compiler c = explicit != null ? explicit : compilerOf(BuildDirectory.compilerOf(root), root.toString());
            out.add(indexedUnit(shown(elements, root), c, List.of(root), failures));
        }
        return out;
    }

    /** Discovery chooses roots only; the shared index decides which classes those roots contain. */
    private static Unit indexedUnit(String name, Ir.Compiler compiler, List<Path> roots, List<ScanReport.Failure> failures) {
        try {
            ClassPath path = ClassPath.of(search(compiler, roots));
            return new Unit(name, compiler, path, List.copyOf(path.classes()), false);
        } catch (IOException | RuntimeException e) {
            NodeFailures.rethrow(e);
            failures.add(new ScanReport.Failure(name, "", "unit stopped: cannot read the class-path index: " + describe(e)));
            return new Unit(name, compiler, null, List.of(), true);
        }
    }

    private static Ir.Compiler compilerOf(Optional<Ir.Compiler> named, String where) throws UsageException {
        return named.orElseThrow(() -> new UsageException(
                "--compiler is required (javac, ecj, kotlinc or assembler): " + where + " is not in a build directory (.../fixtures/<compiler>/...) that names it"));
    }

    /** The search path of a unit: its own places, and for Kotlin the pinned library its classes call ({@code docs/fixture-format.md} section 5). */
    private static List<Path> search(Ir.Compiler c, List<Path> places) {
        List<Path> path = new ArrayList<>(places);
        if (c == Ir.Compiler.kotlinc && !path.contains(Compilers.kotlinStdlib())) {
            path.add(Compilers.kotlinStdlib());
        }
        return path;
    }

    /** The name of a build unit: its root, below the class path element that holds it, as that element was written. */
    private static String shown(List<Path> elements, Path root) {
        for (Path e : elements) {
            Path abs = lexical(e.toAbsolutePath());
            if (Files.isDirectory(e) && root.startsWith(abs)) {
                return lexical(e.resolve(abs.relativize(root))).toString();
            }
        }
        return root.toString();
    }

    /** Drop redundant current-directory names without folding parent names across symbolic links. */
    private static Path lexical(Path path) {
        Path out = path.getRoot();
        for (Path name : path) {
            if (!name.toString().equals(".")) {
                out = out == null ? name : out.resolve(name);
            }
        }
        return out == null ? path : out;
    }

    /** Unit roots only: the file's path minus the path of the name it declares, never a class inventory. */
    private static Set<Path> rootsOfDirectory(Path dir, List<ScanReport.Failure> failures) throws IOException {
        Set<Path> out = new TreeSet<>();
        List<Path> unreadableClasses = new ArrayList<>();
        List<Path> files = new ArrayList<>();
        Files.walkFileTree(dir, EnumSet.of(FileVisitOption.FOLLOW_LINKS), Integer.MAX_VALUE, new SimpleFileVisitor<Path>() {
            @Override
            public FileVisitResult visitFile(Path file, BasicFileAttributes attrs) {
                if (file.getFileName().toString().endsWith(".class") && attrs.isRegularFile()) {
                    files.add(file);
                }
                return FileVisitResult.CONTINUE;
            }

            @Override
            public FileVisitResult visitFileFailed(Path file, IOException failure) throws IOException {
                // Discover the other roots; the unchanged index will stop the unit containing this unreadable path.
                if (!(failure instanceof FileSystemLoopException)) {
                    unreadableClasses.add(lexical(file.toAbsolutePath()));
                }
                return FileVisitResult.CONTINUE;
            }
        });
        files.sort(Path::compareTo);
        for (Path f : files) {
            String name;
            byte[] bytes;
            try {
                bytes = Files.readAllBytes(f);
            } catch (IOException e) {
                unreadableClasses.add(lexical(f.toAbsolutePath()));
                continue;
            }
            try {
                ClassReader reader = new ClassReader(bytes);
                name = reader.getClassName().replace('/', '.');
                // Match the index's descriptor test (JVMS 4.1); a descriptor supplies no class root.
                if ((name.equals("module-info") || name.endsWith(".module-info"))
                        && reader.readUnsignedShort(6) >= Opcodes.V9 && (reader.getAccess() & Opcodes.ACC_MODULE) != 0) {
                    continue;
                }
            } catch (RuntimeException e) {
                if (bytes.length >= 4 && bytes[0] == (byte) 0xca && bytes[1] == (byte) 0xfe && bytes[2] == (byte) 0xba && bytes[3] == (byte) 0xbe) {
                    unreadableClasses.add(lexical(f.toAbsolutePath()));
                    continue;
                }
                failures.add(new ScanReport.Failure(dir.toString(), f.toString(), "not a class file: " + e));
                continue;
            }
            Path abs = lexical(f.toAbsolutePath());
            Path expected = Path.of(name.replace('.', '/') + ".class");
            if (!abs.endsWith(expected)) {
                failures.add(new ScanReport.Failure(dir.toString(), f.toString(), "the file declares the class " + name + " and is not at " + expected));
                continue;
            }
            Path root = abs;
            for (int i = 0; i < expected.getNameCount(); i++) {
                root = root.getParent();
            }
            out.add(root);
        }
        // A class-file header that cannot be read must remain in its unit, so entry filtering cannot hide it.
        for (Path f : unreadableClasses) {
            Path root = out.stream().filter(f::startsWith).max(java.util.Comparator.comparingInt(Path::getNameCount))
                    .orElse(lexical(dir.toAbsolutePath()));
            out.add(root);
        }
        return out;
    }

    // ---- one unit --------------------------------------------------------------------------------------------------------

    private static void scanUnit(Unit u, boolean all, List<String> entries, List<ScanReport.Row> rows, List<ScanReport.Outside> outside, List<ScanReport.ClosedWorld> closed,
            List<ScanReport.Failure> failures) throws UsageException {
        ClassPath cp = u.path();
        // Parsing is a unit-wide precondition: a class with no selected method can still disprove a leaf or CHA fact.
        for (String c : u.classes()) {
            try {
                Lifter.methods(cp, c);
            } catch (EntryException | LiftFailure | IOException | RuntimeException e) {
                PipelineFailures.root(e);
                failures.add(new ScanReport.Failure(u.name(), c, "unit stopped: cannot parse an analysed class: " + describe(e)));
                return;
            }
        }
        // the methods to scan, by class
        Map<String, List<String>> byClass = new LinkedHashMap<>();
        if (all) {
            for (String c : u.classes()) {
                try {
                    List<String> ids = new ArrayList<>();
                    for (Lifter.MethodInfo m : Lifter.methods(cp, c)) {
                        if (!m.hasNoCode()) {
                            ids.add(m.id());
                        }
                    }
                    if (!ids.isEmpty()) {
                        byClass.put(c, ids);
                    }
                } catch (EntryException | LiftFailure | IOException | RuntimeException e) {
                    PipelineFailures.root(e);
                    failures.add(new ScanReport.Failure(u.name(), c, describe(e)));
                }
            }
        } else {
            for (String e : entries) {
                byClass.computeIfAbsent(e.substring(0, e.indexOf('#')), c -> new ArrayList<>()).add(e);
            }
        }
        Set<String> entrySet = new HashSet<>();
        byClass.values().forEach(entrySet::addAll);
        if (entrySet.isEmpty()) {
            return;
        }
        List<Analysed> docs = new ArrayList<>();
        try {
            docs.add(analyse(u, cp, entrySet, entrySet));
        } catch (EntryException e) {
            if (!all) {
                throw new UsageException(e.getMessage());
            }
            failures.add(new ScanReport.Failure(u.name(), "", describe(e)));
            return;
        } catch (LiftFailure | StructureFailure | OwnException | IrException | IOException | RuntimeException e) {
            PipelineFailures.root(e);
            NodeFailures.rethrow(e);
            docs.clear();
            for (Map.Entry<String, List<String>> c : byClass.entrySet()) {
                try {
                    docs.add(analyse(u, cp, new LinkedHashSet<>(c.getValue()), entrySet));
                } catch (EntryException e2) {
                    if (!all) {
                        throw new UsageException(e2.getMessage());
                    }
                    failures.add(new ScanReport.Failure(u.name(), c.getKey(), describe(e2)));
                } catch (LiftFailure | StructureFailure | OwnException | IrException | IOException | RuntimeException e2) {
                    PipelineFailures.root(e2);
                    NodeFailures.rethrow(e2);
                    failures.add(new ScanReport.Failure(u.name(), c.getKey(), describe(e2)));
                }
            }
        }
        Map<String, ScanReport.Row> byId = new TreeMap<>();
        for (Analysed d : docs) {
            for (ScanReport.Row r : d.rows()) {
                byId.merge(r.id(), r, (a, b) -> a.entry() ? a : b);
            }
            outside.addAll(d.outside());
            try {
                closed.addAll(Overriders.crossCheck(u.name(), cp, u.classes(), d.outside()));
            } catch (IOException | RuntimeException e) {
                failures.add(new ScanReport.Failure(u.name(), "", "unit stopped: class-file cross-check failed: " + describe(e)));
                outside.removeIf(o -> o.unit().equals(u.name()));
                closed.removeIf(c -> c.unit().equals(u.name()));
                return;
            }
        }
        rows.addAll(byId.values());
    }

    /** The rows of one document, and the targets of the calls of its accepted entries. */
    private record Analysed(List<ScanReport.Row> rows, List<ScanReport.Outside> outside) {}

    private static Analysed analyse(Unit u, ClassPath cp, Set<String> run, Set<String> entrySet)
            throws EntryException, LiftFailure, StructureFailure, OwnException, IrException, IOException {
        Ir.Document doc = Lifting.document(cp, run, u.compiler(), true);
        byte[] bytes = IrWriter.write(doc);
        List<IrError> errors = IrValidator.validate(bytes);
        if (!errors.isEmpty()) {
            throw new LiftFailure(run.iterator().next(), "the lifter produced an invalid document: " + errors.get(0));
        }
        Checked checked = OwnChecker.check(bytes);
        List<ScanReport.Row> rows = new ArrayList<>();
        for (Manifest.Entry e : checked.manifest().methods()) {
            boolean entry = entrySet.contains(e.id());
            switch (e) {
                case Manifest.Accepted a -> {
                    rows.add(new ScanReport.Row(u.name(), a.id(), entry, ScanReport.ACCEPTED, List.of(), a.hazards()));
                }
                case Manifest.Rejected r -> rows.add(new ScanReport.Row(u.name(), r.id(), entry, ScanReport.REJECTED,
                        r.reasons().stream().map(x -> new ScanReport.Reason(x.code(), x.detail(), x.at(), x.line())).toList(), List.of()));
            }
        }
        return new Analysed(rows, ClosedWorldAnalysis.outside(u.name(), doc, checked, entrySet));
    }

    private static String describe(Exception e) {
        if (PipelineFailures.isInternal(e)) e = new IllegalStateException(e.getMessage());
        String m = e.getMessage();
        return e instanceof RuntimeException ? e.getClass().getSimpleName() + (m == null ? "" : ": " + m) : (m == null ? e.getClass().getSimpleName() : m);
    }

    // ---- closed_world ----------------------------------------------------------------------------------------------------

    /**
     * Cross-check IR leaf/CHA facts against every class of the unit. Findings never change the checker's verdicts.
     */
    static final class Overriders {
        private Overriders() {}

        private record Info(String superName, List<String> interfaces, Map<String, Integer> methods) {}

        /**
         * @param candidates every class of the unit, including classes with selected methods
         * @param targets CHA targets in the activation of accepted entries
         */
        static List<ScanReport.ClosedWorld> overriders(String unit, ClassPath cp, Collection<String> candidates, Collection<String> targets) throws IOException {
            Map<String, Optional<Info>> infos = new HashMap<>();
            List<ScanReport.ClosedWorld> out = new ArrayList<>();
            for (String target : targets) {
                int hash = target.indexOf('#');
                if (hash < 0 || target.startsWith("<", hash + 1)) {
                    continue;
                }
                String owner = target.substring(0, hash);
                String key = target.substring(hash + 1);
                Integer access = declared(cp, infos, owner, key, new HashSet<>());
                if (access == null || (access & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE | Opcodes.ACC_FINAL)) != 0) {
                    continue;   // not resolved, or a method that no class overrides
                }
                for (String d : candidates) {
                    if (d.equals(owner) || !subtype(cp, infos, d, owner, new HashSet<>())) {
                        continue;
                    }
                    Integer own = info(cp, infos, d).map(i -> i.methods().get(key)).orElse(null);
                    if (own != null && (own & (Opcodes.ACC_STATIC | Opcodes.ACC_PRIVATE | Opcodes.ACC_ABSTRACT)) == 0) {
                        out.add(new ScanReport.ClosedWorld(unit, target, d + "#" + key));
                    }
                }
            }
            return out;
        }

        static List<ScanReport.ClosedWorld> crossCheck(String unit, ClassPath cp, Collection<String> candidates, List<ScanReport.Outside> outside) throws IOException {
            Map<String, Optional<Info>> infos = new HashMap<>();
            Set<String> targets = new TreeSet<>();
            Set<String> leaves = new TreeSet<>();
            outside.forEach(o -> { targets.addAll(o.chaTargets()); leaves.addAll(o.leafClasses()); });
            List<ScanReport.ClosedWorld> out = new ArrayList<>(overriders(unit, cp, candidates, targets));
            for (String leaf : leaves) {
                for (String c : candidates) {
                    if (!c.equals(leaf) && subtype(cp, infos, c, leaf, new HashSet<>())) {
                        out.add(new ScanReport.ClosedWorld(unit, leaf, c));
                    }
                }
            }
            return out;
        }

        /** The access flags of the method {@code key} ({@code name+descriptor}) that {@code cls} declares or inherits (superclasses, then interfaces); null when none is found. */
        private static Integer declared(ClassPath cp, Map<String, Optional<Info>> infos, String cls, String key, Set<String> seen) throws IOException {
            if (!seen.add(cls)) {
                return null;
            }
            Optional<Info> i = info(cp, infos, cls);
            if (i.isEmpty()) {
                return null;
            }
            Integer a = i.get().methods().get(key);
            if (a != null) {
                return a;
            }
            if (i.get().superName() != null) {
                Integer s = declared(cp, infos, i.get().superName(), key, seen);
                if (s != null) {
                    return s;
                }
            }
            for (String itf : i.get().interfaces()) {
                Integer s = declared(cp, infos, itf, key, seen);
                if (s != null) {
                    return s;
                }
            }
            return null;
        }

        private static boolean subtype(ClassPath cp, Map<String, Optional<Info>> infos, String cls, String of, Set<String> seen) throws IOException {
            if (cls.equals(of)) {
                return true;
            }
            if (!seen.add(cls)) {
                return false;
            }
            Optional<Info> i = info(cp, infos, cls);
            if (i.isEmpty()) {
                return false;
            }
            if (i.get().superName() != null && subtype(cp, infos, i.get().superName(), of, seen)) {
                return true;
            }
            for (String itf : i.get().interfaces()) {
                if (subtype(cp, infos, itf, of, seen)) {
                    return true;
                }
            }
            return false;
        }

        private static Optional<Info> info(ClassPath cp, Map<String, Optional<Info>> infos, String cls) throws IOException {
            Optional<Info> cached = infos.get(cls);
            if (cached != null) {
                return cached;
            }
            Optional<byte[]> bytes = cp.find(cls);
            Optional<Info> read = bytes.isPresent() ? Optional.of(read(bytes.get())) : Optional.empty();
            infos.put(cls, read);
            return read;
        }

        private static Info read(byte[] bytes) {
            Map<String, Integer> methods = new HashMap<>();
            ClassReader r = new ClassReader(bytes);
            r.accept(new ClassVisitor(Opcodes.ASM9) {
                @Override
                public MethodVisitor visitMethod(int access, String name, String descriptor, String signature, String[] exceptions) {
                    methods.put(name + descriptor, access);
                    return null;
                }
            }, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
            return new Info(r.getSuperName() == null ? null : r.getSuperName().replace('/', '.'), java.util.Arrays.stream(r.getInterfaces()).map(i -> i.replace('/', '.')).toList(), methods);
        }
    }
}
