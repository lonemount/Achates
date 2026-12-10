package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.emit.LeanEmitter;
import achates.fixture.FixtureSet;
import achates.ir.IrReader;
import achates.lift.Lifter;
import achates.own.OwnChecker;
import achates.structure.Structurer;
import achates.verify.CacheKey;
import achates.verify.MemoCache;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.attribute.FileTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicInteger;
import java.util.stream.Stream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/**
 * The kept extraction of a unit ({@link ExtractionMemo}): what a kept result is equal to, and every input of the extraction whose change is a miss: the class
 * files, the entries, the compiler, the class path, the code of the modules the extraction runs and the JDK (M4-t0cost).
 */
@Tag("fast")
class ExtractionMemoTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        int exit = cl.execute(args);
        return new Result(exit, out.toString(), err.toString());
    }

    private static final String SOURCE = "// achates-fixture\n// source: jvm-spec\n// feature: %1$s\n// compilers: javac\n// milestone: M1\n"
            + "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class %1$s {\n    static int add(int a, int b) { return a + b + %2$d; }\n"
            + "    static int pick(int a) { return a > 0 ? a : -a; }\n}\n";

    private Path built() {
        return tmp.resolve("build/fixtures");
    }

    /** A repository at milestone M2 with the fixtures {@code names}, built; the constant of each fixture's method is {@code constant}. */
    private void repo(int constant, String... names) throws IOException {
        Files.writeString(tmp.resolve("STATUS.md"), "**Milestone:** M2 (plan)\n");
        Path dir = Files.createDirectories(tmp.resolve("tests/fixtures/java/spec"));
        for (String n : names) {
            Files.writeString(dir.resolve(n + ".java"), SOURCE.formatted(n, constant));
        }
        Result b = run("fixtures", "build", "--root", tmp.toString(), "--out", built().toString());
        assertEquals(0, b.exit(), b.err());
    }

    private GoldenIr.Extraction extract(ExtractionMemo memo) {
        FixtureSet set = FixtureSet.load(tmp, List.of());
        assertTrue(set.errors().isEmpty(), set.errors().toString());
        GoldenIr.Extraction found = GoldenIr.extract(set, 2, built(), Rewrites.NONE, memo);
        assertTrue(found.errors().isEmpty(), found.errors().toString());
        return found;
    }

    private ExtractionMemo memo(String code) {
        return new ExtractionMemo(new MemoCache(tmp.resolve("store")), code);
    }

    private static void assertSame(GoldenIr.Extraction want, GoldenIr.Extraction got) {
        assertEquals(want.documents().keySet(), got.documents().keySet());
        want.documents().forEach((k, v) -> assertArrayEquals(v, got.documents().get(k), k));
        want.manifests().forEach((k, v) -> assertArrayEquals(v, got.manifests().get(k), k));
        assertEquals(want.manifests().keySet(), got.manifests().keySet());
        assertEquals(want.lean().keySet(), got.lean().keySet());
        assertEquals(List.copyOf(want.lean().keySet()), List.copyOf(got.lean().keySet()), "the modules come in the order the emitter wrote them");
        want.lean().forEach((k, v) -> assertArrayEquals(v, got.lean().get(k), k));
        assertEquals(want.parsed(), got.parsed());
        assertEquals(want.errors(), got.errors());
        assertEquals(want.owners().keySet(), got.owners().keySet());
    }

    // ---- what a kept extraction is ----------------------------------------------------------------------------------------------

    @Test
    void aKeptExtractionIsTheOneAFreshRunMakes() throws Exception {
        repo(0, "Arith", "Other");
        GoldenIr.Extraction fresh = extract(null);
        ExtractionMemo memo = memo("code-A");
        GoldenIr.Extraction first = extract(memo);
        assertEquals(2, memo.misses());
        assertEquals(0, memo.hits());
        assertSame(fresh, first);
        GoldenIr.Extraction second = extract(memo);
        assertEquals(2, memo.hits(), "the second run reads both units");
        assertEquals(2, memo.misses());
        assertSame(fresh, second);
        assertEquals(2, second.documents().size());
        int modules = EmittedPackage.small().files().size();   // what the emitter writes for a unit
        assertTrue(second.lean().size() >= 2 * modules, "the " + modules + " modules of each unit");
    }

    @Test
    void thePacksOfAKeptExtractionAreTheOnesAFreshRunMakes() throws IOException {
        repo(0, "Arith", "Other");
        List<PackagePlan.Pack> fresh = PackagePlan.plan(extract(null));
        assertEquals(1, fresh.size(), "two fixtures of one directory are one pack: " + fresh.stream().map(PackagePlan.Pack::dir).toList());
        ExtractionMemo memo = memo("code-A");
        extract(memo);   // the units are kept
        GoldenIr.Extraction found = extract(memo);
        int before = memo.hits();
        List<PackagePlan.Pack> made = PackagePlan.plan(found);
        assertEquals(before, memo.hits(), "the first plan makes the pack");
        List<PackagePlan.Pack> kept = PackagePlan.plan(found);
        assertEquals(before + 1, memo.hits(), "the second plan reads it");
        for (List<PackagePlan.Pack> packs : List.of(made, kept)) {
            assertEquals(fresh.size(), packs.size());
            assertEquals(fresh.get(0).dir(), packs.get(0).dir());
            assertEquals(List.copyOf(fresh.get(0).modules().keySet()), List.copyOf(packs.get(0).modules().keySet()));
            assertEquals(fresh.get(0).modules(), packs.get(0).modules());
        }
    }

    @Test
    void aDamagedEntryIsMadeAgainNotRead() throws IOException {
        repo(0, "Arith");
        ExtractionMemo memo = memo("code-A");
        GoldenIr.Extraction first = extract(memo);
        List<Path> entries = entryFiles();
        assertEquals(1, entries.size());
        Files.write(entries.get(0), new byte[] {1, 2, 3});
        GoldenIr.Extraction second = extract(memo);
        assertEquals(0, memo.hits(), "the damaged entry is no hit");
        assertSame(first, second);
        assertEquals(1, extract(memo).documents().size());
        assertEquals(1, memo.hits(), "the entry was made again");
    }

    private List<Path> entryFiles() throws IOException {
        try (Stream<Path> s = Files.walk(tmp.resolve("store/extract"))) {
            return s.filter(Files::isRegularFile).filter(p -> !p.getFileName().toString().startsWith(".tmp-")).toList();
        }
    }

    @Test
    void aPlantedBugKeepsAndReadsNothing() {
        MemoCache store = new MemoCache(tmp.resolve("store"));
        assertNull(ExtractionMemo.of(store, new Rewrites(IrRewrites.NAMES.get(0), null)));
        assertNull(ExtractionMemo.of(store, new Rewrites(null, LeanRewrites.NAMES.get(0))));
        assertNull(ExtractionMemo.of(null, Rewrites.NONE), "no store, no memo");
        assertTrue(ExtractionMemo.of(store, Rewrites.NONE) != null);
    }

    @Test
    void theCommandsThatMustMakeEveryUnitKeepNothing() throws IOException {
        repo(0, "Arith");
        Files.writeString(Files.createDirectories(tmp.resolve("leandir")).resolve("lean-toolchain"), "leanprover/lean4:v4.0.0\n");
        Path store = tmp.resolve("cache");
        for (String[] args : List.of(
                new String[] {"fixtures", "ir", "--out", tmp.resolve("ir").toString()},
                new String[] {"fixtures", "lean", "--lean-dir", tmp.resolve("leandir").toString(), "--out", tmp.resolve("lean").toString()})) {
            String[] all = new String[args.length + 4];
            System.arraycopy(args, 0, all, 0, args.length);
            all[args.length] = "--root";
            all[args.length + 1] = tmp.toString();
            all[args.length + 2] = "--built";
            all[args.length + 3] = built().toString();
            assertEquals(0, run(all).exit());
        }
        assertFalse(Files.exists(store), "the determinism check runs these twice and compares: they read no memo");
        Result g = run("fixtures", "golden", "--update", "--root", tmp.toString(), "--built", built().toString(), "--cache", store.toString());
        assertEquals(0, g.exit(), g.out() + g.err());
        assertTrue(Files.isDirectory(store.resolve("extract")), "golden keeps the units");
        Path none = tmp.resolve("none");
        assertEquals(0, run("fixtures", "golden", "--update", "--root", tmp.toString(), "--built", built().toString(), "--cache", none.toString(), "--no-cache").exit());
        assertFalse(Files.exists(none), "--no-cache reads and writes nothing");
    }

    @Test
    void goldenFromAKeptExtractionFindsTheDifferenceAFreshRunFinds() throws IOException {
        repo(0, "Arith");
        Path store = tmp.resolve("cache");
        String[] common = {"--root", tmp.toString(), "--built", built().toString(), "--cache", store.toString()};
        List<String> update = new ArrayList<>(List.of("fixtures", "golden", "--update"));
        update.addAll(List.of(common));
        assertEquals(0, run(update.toArray(String[]::new)).exit());
        List<String> check = new ArrayList<>(List.of("fixtures", "golden"));
        check.addAll(List.of(common));
        assertEquals(0, run(check.toArray(String[]::new)).exit());   // from the kept units
        Path g = tmp.resolve("tests/fixtures/expected/ir/javac/java/spec/Arith.ir.json");
        Files.writeString(g, Files.readString(g).replace("\"op\":\"iadd\"", "\"op\":\"isub\""));
        Result r = run(check.toArray(String[]::new));
        assertEquals(1, r.exit(), "a golden that differs is a failure whether the unit was kept or made");
        assertTrue(r.out().contains("DIFFERS from the golden: javac/java/spec/Arith.ir.json"), r.out());
    }

    // ---- what a change of an input is -------------------------------------------------------------------------------------------

    @Test
    void aChangeOfTheClassFilesMisses() throws IOException {
        repo(0, "Arith");
        ExtractionMemo memo = memo("code-A");
        GoldenIr.Extraction before = extract(memo);
        repo(7, "Arith");   // the same fixture and method ids, a different constant: other class files
        GoldenIr.Extraction after = extract(memo);
        assertEquals(0, memo.hits(), "the classes differ, so the kept unit is not read");
        assertFalse(java.util.Arrays.equals(before.documents().get("javac/java/spec/Arith.ir.json"), after.documents().get("javac/java/spec/Arith.ir.json")));
        assertEquals(1, extract(memo).documents().size());
        assertEquals(1, memo.hits(), "and the new unit is kept");
    }

    @Test
    void aChangeOfTheCodeMisses() throws IOException {
        repo(0, "Arith");
        ExtractionMemo a = memo("code-A");
        ExtractionMemo b = memo("code-B");
        extract(a);
        extract(b);
        assertEquals(0, b.hits(), "another code identity reads nothing of A's");
        extract(a);
        extract(b);
        assertEquals(1, a.hits());
        assertEquals(1, b.hits());
    }

    @Test
    void everyInputOfTheKeyMovesIt() throws IOException {
        ExtractionMemo memo = memo("code-A");
        String cp = "cp-1";
        CacheKey base = memo.unitKey("fixture", "javac", cp, List.of("a|spec.A#f()I"));
        assertEquals(base.hex(), memo.unitKey("fixture", "javac", cp, List.of("a|spec.A#f()I")).hex());
        for (CacheKey other : List.of(
                memo("code-B").unitKey("fixture", "javac", cp, List.of("a|spec.A#f()I")),
                memo.unitKey("generated", "javac", cp, List.of("a|spec.A#f()I")),
                memo.unitKey("fixture", "ecj", cp, List.of("a|spec.A#f()I")),
                memo.unitKey("fixture", "javac", "cp-2", List.of("a|spec.A#f()I")),
                memo.unitKey("fixture", "javac", cp, List.of("a|spec.A#g()I")),
                memo.unitKey("fixture", "javac", cp, List.of("b|spec.A#f()I")),
                memo.unitKey("fixture", "javac", cp, List.of("a|spec.A#f()I", "a|spec.A#g()I")),
                memo.unitKey("fixture", "javac", cp, List.of()))) {
            assertNotEquals(base.hex(), other.hex());
        }
        assertNotEquals(
                memo.unitKey("fixture", "javac", cp, List.of("ab", "c")).hex(), memo.unitKey("fixture", "javac", cp, List.of("a", "bc")).hex(), "entries are length-prefixed");
        assertNotEquals(base.hex(), memo.packKey(List.of("a|spec.A#f()I")).hex());
        assertNotEquals(memo.packKey(List.of("d1", "d2")).hex(), memo.packKey(List.of("d2", "d1")).hex(), "the order of a pack's members is part of it");
        assertNotEquals(memo.packKey(List.of("d1")).hex(), memo("code-B").packKey(List.of("d1")).hex());
    }

    @Test
    void aChangeOfTheClassPathMovesItsHash() throws IOException {
        Path dir = Files.createDirectories(tmp.resolve("classes"));
        Files.write(dir.resolve("A.class"), new byte[] {1, 2, 3});
        Path jar = tmp.resolve("lib.jar");
        Files.write(jar, new byte[] {9, 9, 9});
        String base = ExtractionMemo.classPathHash(List.of(dir, jar));
        assertEquals(base, ExtractionMemo.classPathHash(List.of(dir, jar)));
        assertNotEquals(base, ExtractionMemo.classPathHash(List.of(jar, dir)), "the order of the elements is the search order");
        assertNotEquals(base, ExtractionMemo.classPathHash(List.of(dir)));
        Files.write(dir.resolve("A.class"), new byte[] {1, 2, 4});
        String changed = ExtractionMemo.classPathHash(List.of(dir, jar));
        assertNotEquals(base, changed, "a byte of a class file");
        Files.write(dir.resolve("B.class"), new byte[0]);
        String added = ExtractionMemo.classPathHash(List.of(dir, jar));
        assertNotEquals(changed, added, "a new class file, even an empty one");
        Files.move(dir.resolve("B.class"), dir.resolve("C.class"));
        assertNotEquals(added, ExtractionMemo.classPathHash(List.of(dir, jar)), "a file's name");
        Path other = tmp.resolve("lib2.jar");
        Files.write(other, new byte[] {9, 9, 8});
        assertNotEquals(ExtractionMemo.classPathHash(List.of(dir, jar)), ExtractionMemo.classPathHash(List.of(dir, other)), "the bytes of a jar (the Kotlin standard library)");
    }

    @Test
    void theJdkIsPartOfTheIdentity() throws IOException {
        List<Path> locations = List.of(tmp);
        assertNotEquals(ExtractionMemo.identity(locations, "jdk 21.0.1"), ExtractionMemo.identity(locations, "jdk 21.0.2"));
        assertEquals(ExtractionMemo.identity(locations, "jdk 21.0.1"), ExtractionMemo.identity(locations, "jdk 21.0.1"));
    }

    // ---- the code ---------------------------------------------------------------------------------------------------------------

    @Test
    void theCodeThatMakesAnExtractionIsInTheIdentity() throws Exception {
        Set<Path> locations = Set.copyOf(ExtractionMemo.codeLocations());
        List<String> anchors = List.of(
                "achates.ir.IrReader",
                "achates.lift.Lifter",
                "achates.kotlin.MetadataFacts",
                "kotlin.metadata.jvm.KotlinClassMetadata",
                "kotlin.Metadata",
                "achates.structure.Structurer",
                "achates.own.OwnChecker",
                "achates.emit.LeanEmitter",
                "achates.fixture.DocumentFixture",
                "org.objectweb.asm.ClassReader",
                "org.objectweb.asm.tree.ClassNode",
                "org.objectweb.asm.tree.analysis.Analyzer",
                "org.objectweb.asm.util.Printer",
                "com.fasterxml.jackson.core.JsonParser");
        assertEquals(anchors, ExtractionMemo.CODE_ANCHORS, "the complete ordered list of code sources the extraction executes");
        List<Class<?>> run = List.of(achates.ir.Ir.class, IrReader.class, Lifter.class, Structurer.class, OwnChecker.class, LeanEmitter.class, achates.ir.IrWriter.class,
                achates.fixture.DocumentFixture.class, achates.fixture.Resolver.class, achates.fixture.FixtureBuild.class);
        for (Class<?> c : run) {
            assertTrue(locations.contains(location(c)), "the code of " + c.getName() + " is in the key");
        }
        for (String name : anchors) {
            assertTrue(locations.contains(location(Class.forName(name))), "the code of " + name + " is in the key");
        }
        assertFalse(locations.contains(location(achates.diff.Diff.class)), "the differential's own code is not read by an extraction");
        assertFalse(locations.contains(location(GoldenIr.class)), "the CLI's jar is read class by class (OWN_CLASSES), not whole");
        assertEquals(List.of(GoldenIr.class, Lifting.class, PackagePlan.class, DocumentDerivation.class, ExtractionMemo.class, NodeFailures.class,
                DocumentInput.class), ExtractionMemo.OWN_CLASSES);
    }

    private static Path location(Class<?> c) throws Exception {
        return Path.of(c.getProtectionDomain().getCodeSource().getLocation().toURI()).toAbsolutePath().normalize();
    }

    @Test
    void aChangeOfAnyOfThoseModulesMovesTheIdentity() throws Exception {
        List<Path> locations = ExtractionMemo.codeLocations();
        String base = ExtractionMemo.identity(locations, "jdk");
        assertEquals(base, ExtractionMemo.identity(locations, "jdk"));
        assertEquals(ExtractionMemo.identity(locations, achates.diff.Fingerprints.jdkIdentity()), ExtractionMemo.identity(), "the identity of the process is the one of these locations and this JDK");
        int n = 0;
        for (int i = 0; i < locations.size(); i++) {
            Path copy = copyOf(locations.get(i), tmp.resolve("copy" + i));
            List<Path> same = new ArrayList<>(locations);
            same.set(i, copy);
            assertEquals(base, ExtractionMemo.identity(same, "jdk"), "an unchanged copy of " + locations.get(i).getFileName() + " (other path, other file times) is the same code");
            touchBytes(copy);
            assertNotEquals(base, ExtractionMemo.identity(same, "jdk"), "one byte of " + locations.get(i).getFileName());
            n++;
        }
        assertTrue(n >= 11, "the IR, lifter, Kotlin reader and libraries, structurer, checker, emitter, ASM (four jars) and JSON library: " + locations);
    }

    @Test
    void aNewEntryOrALostEntryOfACodeLocationMovesItsHash() throws Exception {
        for (Path location : ExtractionMemo.codeLocations()) {
            Path copy = copyOf(location, tmp.resolve("c-" + location.getFileName()));
            String base = ExtractionMemo.codeHash(List.of(copy));
            if (Files.isDirectory(copy)) {
                Files.write(copy.resolve("New.class"), new byte[] {1});
                assertNotEquals(base, ExtractionMemo.codeHash(List.of(copy)), "a class file added to " + location.getFileName());
            } else {
                Path grown = tmp.resolve("grown-" + location.getFileName());
                rewriteJar(copy, grown, null, true);
                assertNotEquals(base, ExtractionMemo.codeHash(List.of(grown)), "an entry added to " + location.getFileName());
                Path shrunk = tmp.resolve("shrunk-" + location.getFileName());
                rewriteJar(copy, shrunk, firstEntry(copy), false);
                assertNotEquals(base, ExtractionMemo.codeHash(List.of(shrunk)), "an entry removed from " + location.getFileName());
            }
        }
    }

    @Test
    void theClassesOfThisModuleAreReadByTheirBytes() throws Exception {
        String own = ExtractionMemo.nestHash(ExtractionMemo.class);
        assertEquals(own, ExtractionMemo.nestHash(ExtractionMemo.class));
        assertNotEquals(own, ExtractionMemo.nestHash(GoldenIr.class));
        assertNotEquals(ExtractionMemo.nestHash(GoldenIr.class), ExtractionMemo.nestHash(PackagePlan.class));
        // the nested classes are part of it: a record nested in GoldenIr is a class file of its own
        assertTrue(GoldenIr.class.getNestMembers().length > 3);
        byte[] bytes;
        try (var in = GoldenIr.class.getResourceAsStream("/achates/cli/GoldenIr.class")) {
            bytes = in.readAllBytes();
        }
        assertTrue(bytes.length > 1000, "the class file is found as a resource, in a test and in the installed jar");
    }

    // ---- the pool ---------------------------------------------------------------------------------------------------------------

    @Test
    void parallelGivesTheResultsInTheOrderOfTheItems() {
        List<Integer> items = new ArrayList<>();
        for (int i = 0; i < 200; i++) {
            items.add(i);
        }
        AtomicInteger running = new AtomicInteger();
        AtomicInteger most = new AtomicInteger();
        AtomicInteger started = new AtomicInteger();
        var secondStarted = new java.util.concurrent.CountDownLatch(1);
        List<Integer> out = Parallel.map(items, i -> {
            most.accumulateAndGet(running.incrementAndGet(), Math::max);
            try {
                if (started.incrementAndGet() == 1) {
                    assertTrue(secondStarted.await(60, java.util.concurrent.TimeUnit.SECONDS), "the items ran side by side");
                } else {
                    secondStarted.countDown();
                }
            } catch (InterruptedException e) {
                throw new IllegalStateException(e);
            }
            running.decrementAndGet();
            return i * 2;
        }, 4);
        for (int i = 0; i < 200; i++) {
            assertEquals(i * 2, out.get(i));
        }
        assertTrue(most.get() > 1, "the items ran side by side");
        assertEquals(List.of(2, 4), Parallel.map(List.of(1, 2), i -> i * 2, 1));
        assertEquals(List.of(), Parallel.map(List.<Integer>of(), i -> i, 4));
    }

    @Test
    void parallelRethrowsWhatAnItemThrows() {
        IllegalArgumentException e = assertThrows(IllegalArgumentException.class, () -> Parallel.map(List.of(1, 2, 3), i -> {
            if (i == 2) {
                throw new IllegalArgumentException("two");
            }
            return i;
        }, 3));
        assertEquals("two", e.getMessage());
        assertThrows(StackOverflowError.class, () -> Parallel.map(List.of(1, 2), i -> {
            throw new StackOverflowError();
        }, 2));
    }

    // ---- copies of code locations -----------------------------------------------------------------------------------------------

    /** A copy of a class directory or a jar at {@code to}, every file with another time. */
    private static Path copyOf(Path from, Path to) throws IOException {
        if (Files.isDirectory(from)) {
            try (Stream<Path> s = Files.walk(from)) {
                for (Path p : s.toList()) {
                    Path target = to.resolve(from.relativize(p).toString());
                    if (Files.isDirectory(p)) {
                        Files.createDirectories(target);
                    } else {
                        Files.createDirectories(target.getParent());
                        Files.copy(p, target);
                        Files.setLastModifiedTime(target, FileTime.fromMillis(1_000_000_000_000L));
                    }
                }
            }
            return to;
        }
        Path jar = to.resolveSibling(to.getFileName() + ".jar");
        Files.createDirectories(jar.getParent());
        rewriteJar(from, jar, null, false);   // the same entries, written now: other times, other bytes of the file
        return jar;
    }

    private static String firstEntry(Path jar) throws IOException {
        try (ZipFile z = new ZipFile(jar.toFile())) {
            return Collections.list(z.entries()).stream().filter(e -> !e.isDirectory()).map(ZipEntry::getName).min(Comparator.naturalOrder()).orElseThrow();
        }
    }

    /** The jar {@code from} at {@code to}, without the entry {@code without} when given, and with a new entry when {@code add}. */
    private static void rewriteJar(Path from, Path to, String without, boolean add) throws IOException {
        try (ZipFile in = new ZipFile(from.toFile()); ZipOutputStream out = new ZipOutputStream(Files.newOutputStream(to))) {
            for (ZipEntry e : Collections.list(in.entries())) {
                if (e.getName().equals(without)) {
                    continue;
                }
                ZipEntry copy = new ZipEntry(e.getName());
                copy.setTime(System.currentTimeMillis());
                out.putNextEntry(copy);
                if (!e.isDirectory()) {
                    out.write(in.getInputStream(e).readAllBytes());
                }
                out.closeEntry();
            }
            if (add) {
                out.putNextEntry(new ZipEntry("Added.class"));
                out.write(1);
                out.closeEntry();
            }
        }
    }

    /** Changes one byte of the first file of a class directory, or of the first entry of a jar. */
    private static void touchBytes(Path location) throws IOException {
        if (Files.isDirectory(location)) {
            Path first;
            try (Stream<Path> s = Files.walk(location)) {
                first = s.filter(Files::isRegularFile).sorted().findFirst().orElseThrow();
            }
            byte[] b = Files.readAllBytes(first);
            b[b.length - 1] ^= 1;
            Files.write(first, b);
            return;
        }
        Path changed = location.resolveSibling("changed-" + location.getFileName());
        String name = firstEntry(location);
        try (ZipFile in = new ZipFile(location.toFile()); ZipOutputStream out = new ZipOutputStream(Files.newOutputStream(changed))) {
            for (ZipEntry e : Collections.list(in.entries())) {
                out.putNextEntry(new ZipEntry(e.getName()));
                if (!e.isDirectory()) {
                    byte[] b = in.getInputStream(e).readAllBytes();
                    if (e.getName().equals(name) && b.length > 0) {
                        b[b.length - 1] ^= 1;
                    } else if (e.getName().equals(name)) {
                        b = new byte[] {1};
                    }
                    out.write(b);
                }
                out.closeEntry();
            }
        }
        Files.move(changed, location, java.nio.file.StandardCopyOption.REPLACE_EXISTING);
    }
}
