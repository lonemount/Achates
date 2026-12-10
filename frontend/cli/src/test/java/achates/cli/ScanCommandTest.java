package achates.cli;

import static org.junit.jupiter.api.Assertions.assertArrayEquals;
import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertInstanceOf;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.ir.IrWriter;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import achates.own.Manifest;
import achates.own.OwnChecker;
import achates.scan.ScanReport;
import achates.structure.Structurer;
import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

/** {@code achates scan} (M4-T7): the report of a class path, in both formats, its units, its exit codes, and {@code closed_world}. */
@Tag("fast")
class ScanCommandTest {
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

    private static final String A =
            "package p;\n"
                    + "public class A {\n"
                    + "  public static int add(int a, int b) { return a + b; }\n"
                    + "  public static int div(int a, int b) { return a / b; }\n"
                    + "  public static int shl(int a, int b) { return a << b; }\n"
                    + "  public static double d(double a) { return a * 2.0; }\n"
                    + "  public static int viaD(double x) { return (int) d(x); }\n"
                    + "  public static int twice(int a) { return add(a, a); }\n"
                    + "  public static String s() { return \"x\"; }\n"
                    + "}\n";

    private static final String B = "package p;\npublic class B { public static int one() { return 1; } public static int two() { return one() + 1; } }\n";

    private Path compile(Path into, String... sources) throws IOException {
        Path src = tmp.resolve("src-" + into.getFileName() + "-" + Math.abs(String.join("", sources).hashCode()));
        List<String> args = new java.util.ArrayList<>(List.of("-g", "--release", "21", "-d", into.toString()));
        Files.createDirectories(into);
        for (String s : sources) {
            String cls = java.util.regex.Pattern.compile("(?:class|interface) (\\w+)").matcher(s).results().findFirst().orElseThrow().group(1);
            Path f = src.resolve("p/" + cls + ".java");
            Files.createDirectories(f.getParent());
            Files.writeString(f, s);
            args.add(f.toString());
        }
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, args.toArray(String[]::new)));
        return into;
    }

    private static ScanReport.Row row(ScanReport r, String id) {
        return r.rows().stream().filter(x -> x.id().equals(id)).findFirst().orElseThrow(() -> new AssertionError(id + " in " + r.rows()));
    }

    private ScanReport scanned(String... args) throws Exception {
        Path json = tmp.resolve("out/scan.json");
        List<String> all = new java.util.ArrayList<>(List.of("scan"));
        all.addAll(List.of(args));
        all.addAll(List.of("--json", json.toString()));
        Result r = run(all.toArray(String[]::new));
        assertEquals(0, r.exit(), r.err() + r.out());
        return ScanReport.read(Files.readAllBytes(json));
    }

    @Test
    void everyMethodGetsAVerdictReasonsWithLinesAndHazards() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A, B);
        ScanReport r = scanned("--classpath", classes.toString(), "--compiler", "javac", "--all");
        assertEquals(1, r.units().size());
        assertEquals("javac", r.units().get(0).compiler());
        assertEquals(2, r.units().get(0).classes());
        assertEquals(ScanReport.ACCEPTED, row(r, "p.A#add(II)I").verdict());
        assertEquals(List.of("division"), row(r, "p.A#div(II)I").hazards());
        assertEquals(List.of("shift"), row(r, "p.A#shl(II)I").hazards());
        assertEquals(ScanReport.ACCEPTED, row(r, "p.A#twice(I)I").verdict());
        ScanReport.Row d = row(r, "p.A#d(D)D");
        assertEquals(ScanReport.REJECTED, d.verdict());
        assertTrue(d.reasons().stream().anyMatch(x -> x.code().equals("FLOAT") && x.line().isPresent()), "a reason with its source line: " + d.reasons());
        ScanReport.Row via = row(r, "p.A#viaD(D)I");
        assertTrue(via.reasons().stream().anyMatch(x -> x.code().equals("UNKNOWN_EXTERNAL") && x.detail().equals(Optional.of("p.A#d(D)D"))), via.reasons().toString());
        assertTrue(r.rows().stream().allMatch(x -> x.entry()), "with --all no method is only in a closure");
        ScanReport.Summary s = r.summary();
        assertEquals(s.methods(), s.accepted() + s.rejected());
        assertEquals(0, s.failures());
    }

    @Test
    void theHistogramAndTheNearMissesFollowTheRows() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A, B);
        ScanReport r = scanned("--classpath", classes.toString(), "--compiler", "javac", "--all");
        ScanReport.CodeCount type = r.reasons().stream().filter(c -> c.code().equals("UNSUPPORTED_TYPE")).findFirst().orElseThrow();
        assertEquals(r.rows().stream().filter(x -> x.reasons().stream().anyMatch(y -> y.code().equals("UNSUPPORTED_TYPE"))).count(), type.methods());
        // `p.A#s()` has two issues (the String type, the ldc); a method whose only reason is the type of `this` is the near-miss
        assertTrue(r.nearMisses().stream().noneMatch(n -> n.id().equals("p.A#s()Ljava/lang/String;")));
        assertTrue(r.nearMisses().stream().allMatch(n -> row(r, n.id()).verdict().equals(ScanReport.REJECTED)));
        assertEquals(r.summary().nearMisses(), r.nearMisses().size());
        assertEquals(1, r.hazards().stream().filter(h -> h.flag().equals("division")).findFirst().orElseThrow().methods());
    }

    @Test
    void anEntryScansItAndWhatItCallsAndTheClosureIsMarked() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A, B);
        ScanReport r = scanned("--classpath", classes.toString(), "--compiler", "javac", "--entry", "p.B#two()I");
        assertEquals(ScanReport.ENTRIES, r.mode());
        assertEquals(List.of("p.B#two()I"), r.entries());
        assertEquals(List.of("p.B#one()I", "p.B#two()I"), r.rows().stream().map(ScanReport.Row::id).toList());
        assertTrue(row(r, "p.B#two()I").entry());
        assertFalse(row(r, "p.B#one()I").entry());
        assertEquals(1, r.summary().methods());
        assertEquals(1, r.summary().closureMethods());
    }

    @Test
    void anEntryThatIsNotOnTheClassPathExitsOne() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A);
        Result r = run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--entry", "p.Nope#m()V", "--json", tmp.resolve("x.json").toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("p.Nope#m()V"), r.err());
        Result m = run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--entry", "p.A#nope()V", "--json", tmp.resolve("x.json").toString());
        assertEquals(1, m.exit(), m.err());
        assertFalse(Files.exists(tmp.resolve("x.json")), "nothing is written");
    }

    @Test
    void theRequestMustSayWhatToScan() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A);
        assertEquals(1, run("scan", "--classpath", classes.toString(), "--compiler", "javac").exit());
        assertEquals(1, run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--all", "--entry", "p.A#add(II)I").exit());
        Result missing = run("scan", "--classpath", tmp.resolve("absent").toString(), "--compiler", "javac", "--all");
        assertEquals(1, missing.exit());
        assertTrue(missing.err().contains("does not exist"), missing.err());
    }

    @Test
    void aClassPathThatNamesNoCompilerNeedsTheOption() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A);
        Result r = run("scan", "--classpath", classes.toString(), "--all");
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("--compiler is required"), r.err());
    }

    @Test
    void aBuildDirectoryIsOneUnitForEachPlaceItsClassesAreRootedAt() throws Exception {
        // <out>/<compiler>/<set>/<fixture>/<package>/<Class>.class, as `achates fixtures build` writes it: the same class name in two fixtures
        Path out = tmp.resolve("work/fixtures");
        compile(out.resolve("javac/java/arith/One"), A);
        compile(out.resolve("javac/java/arith/Two"), "package p;\npublic class A { public static int add(int a, int b) { return a - b; } }\n");
        compile(out.resolve("ecj/java/arith/Three"), B);
        Path json = tmp.resolve("units.json");
        Result r = run("scan", "--classpath", out.toString(), "--all", "--json", json.toString());
        assertEquals(0, r.exit(), r.err());
        ScanReport s = ScanReport.read(Files.readAllBytes(json));
        assertEquals(3, s.units().size());
        assertEquals(2, s.units().stream().filter(u -> u.compiler().equals("javac")).count());
        assertEquals(1, s.units().stream().filter(u -> u.compiler().equals("ecj")).count(), "the compiler is the one the place names");
        assertEquals(2, s.rows().stream().filter(x -> x.id().equals("p.A#add(II)I")).count(), "one in each unit that has a p.A");
        assertTrue(s.units().stream().anyMatch(u -> u.name().endsWith("javac/java/arith/One")), s.units().toString());
        assertEquals(List.of(), s.failures());
    }

    @Test
    void discoveryFailuresCannotHideFilesFromTheUnitIndex() throws Exception {
        Path classes = compile(tmp.resolve("classes"), B);
        Files.createDirectories(classes.resolve("q"));
        Files.writeString(classes.resolve("q/Junk.class"), "this is not a class file");
        Files.copy(classes.resolve("p/B.class"), classes.resolve("q/Moved.class"));
        Path json = tmp.resolve("fail.json");
        Path md = tmp.resolve("fail.md");
        Result r = run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--all", "--json", json.toString(), "--report", md.toString());
        assertEquals(2, r.exit(), r.out());
        ScanReport s = ScanReport.read(Files.readAllBytes(json));
        assertEquals(3, s.failures().size(), s.failures().toString());
        assertTrue(s.failures().stream().anyMatch(f -> f.message().contains("not a class file")), s.failures().toString());
        assertTrue(s.failures().stream().anyMatch(f -> f.message().contains("declares the class p.B")), s.failures().toString());
        assertTrue(s.failures().stream().anyMatch(f -> f.message().contains("unit stopped")
                && f.message().contains("CP4") && f.message().contains(classes + "!/q/Moved.class")), s.failures().toString());
        assertTrue(s.failures().stream().anyMatch(f -> f.message().contains("unit stopped")));
        assertTrue(s.rows().isEmpty(), "the index must parse every class before any verdict");
        assertTrue(s.outside().isEmpty());
        assertTrue(s.closedWorld().isEmpty());
        assertTrue(Files.readString(md).contains("# Achates scan report"), "the failure report is written");
        assertTrue(r.out().contains("3 failure(s)"), r.out());
    }

    @Test
    void theFilteredClassPathKeepsAnUnselectedSubclassInAnotherRootInM4() throws Exception {
        Path first = compile(tmp.resolve("first"),
                "package p; public class Base { public int n; public static int read(Base b) { return b.n; } }",
                "package p; public final class Child extends Base {}");
        Path second = tmp.resolve("second");
        Files.createDirectories(second.resolve("p"));
        Files.move(first.resolve("p/Child.class"), second.resolve("p/Child.class"));
        ClassPath cp = ClassPath.of(List.of(first, second));
        Ir.Document doc = Lifter.liftDocument(cp, List.of("p.Base#read(Lp/Base;)I"), Ir.Compiler.javac, true,
                Structurer::structure, Lifter.Dialect.M4);
        assertEquals(List.of("p.Base", "p.Child"), doc.classes().stream().map(Ir.ClassRecord::name).toList(),
                "an entry filter and discovery exclusions must not hide a subclass from the complete index");
        assertTrue(doc.methods().stream().noneMatch(m -> m.id().startsWith("p.Child#")), "the subclass is outside the entry's closure");
        assertInstanceOf(Manifest.Rejected.class, OwnChecker.check(IrWriter.write(doc)).manifest().methods().getFirst(),
                "Base must not be accepted as a leaf");
        ScanReport report = Scanner.scan(List.of(first, second), Ir.Compiler.javac, List.of("p.Base#read(Lp/Base;)I"));
        assertEquals(ScanReport.REJECTED, row(report, "p.Base#read(Lp/Base;)I").verdict());
        assertTrue(report.outside().isEmpty());
    }

    @Test
    void theUnitIndexKeepsAnUnselectedSubclassInAnotherRootInM4() throws Exception {
        Path first = compile(tmp.resolve("first"),
                "package p; public class Base { public int n; public static int read(Base b) { return b.n; } }",
                "package p; public final class Child extends Base {}");
        Path second = tmp.resolve("second");
        Files.createDirectories(second.resolve("p"));
        Files.move(first.resolve("p/Child.class"), second.resolve("p/Child.class"));
        ClassPath cp = ClassPath.of(List.of(first, second));
        Ir.Document doc = Lifter.liftDocument(cp, List.of("p.Base#read(Lp/Base;)I"), Ir.Compiler.javac, true,
                Structurer::structure, Lifter.Dialect.M4);
        assertEquals(List.of("p.Base", "p.Child"), doc.classes().stream().map(Ir.ClassRecord::name).toList(),
                "an entry filter and discovery exclusions must not hide a subclass from the complete index");
        assertTrue(doc.methods().stream().noneMatch(m -> m.id().startsWith("p.Child#")), "the subclass is outside the entry's closure");
        assertInstanceOf(Manifest.Rejected.class, OwnChecker.check(IrWriter.write(doc)).manifest().methods().getFirst(),
                "Base must not be accepted as a leaf");
        ScanReport report = Scanner.scan(List.of(first, second), Ir.Compiler.javac, List.of("p.Base#read(Lp/Base;)I"));
        assertEquals(ScanReport.REJECTED, row(report, "p.Base#read(Lp/Base;)I").verdict());
        assertTrue(report.outside().isEmpty());
    }

    @Test
    void theFilteredClassPathStillSearchesThePinnedKotlinLibrary() throws Exception {
        Path classes = compile(tmp.resolve("classes"), B);
        ClassPath cp = ClassPath.of(List.of(classes, achates.fixture.Compilers.kotlinStdlib()));
        assertTrue(cp.find("kotlin.jvm.internal.Intrinsics").isPresent(), "platform callees need not be in the application inventory");
        assertTrue(cp.platform("kotlin.jvm.internal.Intrinsics"));
        Ir.Document doc = Lifter.liftDocument(cp, List.of("p.B#two()I"), Ir.Compiler.kotlinc, true,
                Structurer::structure, Lifter.Dialect.M4);
        assertEquals(List.of("p.B#one()I", "p.B#two()I"), doc.methods().stream().map(Ir.Method::id).toList());
        assertEquals(List.of(), doc.classes(), "the platform library must not contribute analysed class records");
    }

    @Test
    void theUnitIndexStillSearchesThePinnedKotlinLibrary() throws Exception {
        Path classes = compile(tmp.resolve("classes"), B);
        ClassPath cp = ClassPath.of(List.of(classes, achates.fixture.Compilers.kotlinStdlib()));
        assertTrue(cp.find("kotlin.jvm.internal.Intrinsics").isPresent(), "platform callees need not be in the application inventory");
        assertTrue(cp.platform("kotlin.jvm.internal.Intrinsics"));
        Ir.Document doc = Lifter.liftDocument(cp, List.of("p.B#two()I"), Ir.Compiler.kotlinc, true,
                Structurer::structure, Lifter.Dialect.M4);
        assertEquals(List.of("p.B#one()I", "p.B#two()I"), doc.methods().stream().map(Ir.Method::id).toList());
        assertEquals(List.of(), doc.classes(), "the platform library must not contribute analysed class records");
        ScanReport report = Scanner.scan(List.of(classes), Ir.Compiler.kotlinc, List.of("p.B#two()I"));
        assertEquals(1, report.units().getFirst().classes(), "the appended platform library is searched, not scanned");
        assertEquals(List.of(), report.failures());
        assertEquals(ScanReport.ACCEPTED, row(report, "p.B#two()I").verdict());
    }

    @Test
    void twoScansWriteTheSameBytesAndTheMarkdownGoesToStandardOutputWithoutAFile() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A, B);
        String[] args = {"scan", "--classpath", classes.toString(), "--compiler", "javac", "--all", "--json", tmp.resolve("a.json").toString(), "--report", tmp.resolve("a.md").toString()};
        assertEquals(0, run(args).exit());
        args[args.length - 3] = tmp.resolve("b.json").toString();
        args[args.length - 1] = tmp.resolve("b.md").toString();
        assertEquals(0, run(args).exit());
        assertArrayEquals(Files.readAllBytes(tmp.resolve("a.json")), Files.readAllBytes(tmp.resolve("b.json")));
        assertArrayEquals(Files.readAllBytes(tmp.resolve("a.md")), Files.readAllBytes(tmp.resolve("b.md")));
        Result stdout = run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--all");
        assertEquals(0, stdout.exit());
        assertTrue(stdout.out().startsWith("# Achates scan report\n"), stdout.out());
        assertEquals(Files.readString(tmp.resolve("a.md")) + stdout.out().substring(stdout.out().lastIndexOf("scan: ")), stdout.out());
    }

    @Test
    void aJarIsReadLikeADirectory() throws Exception {
        Path classes = compile(tmp.resolve("classes"), B);
        Path jar = tmp.resolve("b.jar");
        try (java.util.zip.ZipOutputStream z = new java.util.zip.ZipOutputStream(Files.newOutputStream(jar))) {
            z.putNextEntry(new java.util.zip.ZipEntry("p/B.class"));
            z.write(Files.readAllBytes(classes.resolve("p/B.class")));
            z.closeEntry();
        }
        ScanReport r = scanned("--classpath", jar.toString(), "--compiler", "javac", "--all");
        assertEquals(ScanReport.ACCEPTED, row(r, "p.B#one()I").verdict());
    }

    // ---- closed_world ----------------------------------------------------------------------------------------------------

    @Test
    void theCrossCheckListsEveryInUnitOverrideOfAChaTarget() throws Exception {
        Path classes = tmp.resolve("hier");
        compile(classes,
                "package p;\npublic class Base { public int m() { return 1; } public static int s() { return 0; } public final int f() { return 2; } private int pr() { return 3; } }\n",
                "package p;\npublic class Sub extends Base { public int m() { return 2; } public static int s() { return 5; } }\n",
                "package p;\npublic class SubSub extends Sub { public int m() { return 3; } }\n",
                "package p;\npublic class Plain extends Base { public int other() { return 4; } }\n",
                "package p;\npublic class Stranger { public int m() { return 9; } }\n",
                "package p;\npublic interface Shape { int area(); default int twice() { return 2 * area(); } }\n",
                "package p;\npublic class Square implements Shape { public int area() { return 4; } }\n",
                "package p;\npublic abstract class Half implements Shape { public abstract int area(); }\n");
        ClassPath cp = ClassPath.of(List.of(classes));
        List<String> left = List.of("p.Sub", "p.SubSub", "p.Plain", "p.Stranger", "p.Square", "p.Half");
        List<ScanReport.ClosedWorld> found =
                Scanner.Overriders.overriders("u", cp, left, List.of("p.Base#m()I", "p.Base#s()I", "p.Base#f()I", "p.Base#pr()I", "p.Base#<init>()V", "p.Shape#area()I", "p.Shape#twice()I", "p.Nope#m()I"));
        assertEquals(
                List.of(
                        new ScanReport.ClosedWorld("u", "p.Base#m()I", "p.Sub#m()I"),
                        new ScanReport.ClosedWorld("u", "p.Base#m()I", "p.SubSub#m()I"),
                        new ScanReport.ClosedWorld("u", "p.Shape#area()I", "p.Square#area()I")),
                found,
                "a static method, a final or private one, a constructor, a subclass that does not declare it, an unrelated class, an abstract redeclaration and a class that is not found are not overridden");
    }

    @Test
    void aTargetCalledOnASubclassIsFoundThroughTheClassThatDeclaresIt() throws Exception {
        Path classes = tmp.resolve("hier2");
        compile(classes,
                "package p;\npublic class Base { public int m() { return 1; } }\n",
                "package p;\npublic class Mid extends Base { }\n",
                "package p;\npublic class Leaf extends Mid { public int m() { return 2; } }\n");
        List<ScanReport.ClosedWorld> found = Scanner.Overriders.overriders("u", ClassPath.of(List.of(classes)), List.of("p.Leaf"), List.of("p.Mid#m()I"));
        assertEquals(List.of(new ScanReport.ClosedWorld("u", "p.Mid#m()I", "p.Leaf#m()I")), found);
    }

    @Test
    void aScanOfEveryClassHasNoClosedWorldEntry() throws Exception {
        Path classes = compile(tmp.resolve("classes"), A, B);
        assertEquals(List.of(), scanned("--classpath", classes.toString(), "--compiler", "javac", "--all").closedWorld());
    }

    @Test
    void anUnreadableClassStopsTheWholeUnitEvenWhenNoEntryNamesIt() throws Exception {
        Path classes = compile(tmp.resolve("bad-unit"), B);
        // A class-file header with an unsupported version, as opposed to the unrelated junk-file case.
        byte[] bad = Files.readAllBytes(classes.resolve("p/B.class"));
        bad[6] = 0x7f;
        bad[7] = (byte) 0xff;
        Files.write(classes.resolve("p/Bad.class"), bad);
        Path json = tmp.resolve("stopped.json");
        Result result = run("scan", "--classpath", classes.toString(), "--compiler", "javac", "--entry", "p.B#one()I", "--json", json.toString());
        assertEquals(2, result.exit());
        ScanReport report = ScanReport.read(Files.readAllBytes(json));
        assertTrue(report.rows().isEmpty(), "no verdict may use an incomplete class universe");
        assertTrue(report.outside().isEmpty());
        assertEquals(1, report.failures().size());
        assertTrue(report.failures().getFirst().message().contains("unit stopped"));
    }
}
