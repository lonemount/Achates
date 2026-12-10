package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.jar.JarEntry;
import java.util.jar.JarOutputStream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class ExtractCommandTest {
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

    private static final String SOURCE =
            "package p;\npublic class A {\n"
                    + "  public static int add(int a, int b) { return a + b; }\n"
                    + "  public static long q(long a, long b) { return a / b; }\n"
                    + "  public static double d(double a) { return a * 2.0; }\n"
                    + "}\n";

    /** Compiles {@code p.A} with the JDK's compiler into {@code dir}, with debug information. */
    private Path compile(Path dir) throws IOException {
        Path src = tmp.resolve("src/p/A.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, SOURCE);
        Files.createDirectories(dir);
        int rc = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "--release", "21", "-d", dir.toString(), src.toString());
        assertEquals(0, rc);
        return dir;
    }

    @Test
    void extractsTwiceToTheSameBytesAndTheValidatorAcceptsThem() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        String[] args = {"extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#add(II)I", "--entry", "p.A#q(JJ)J", "--out", ""};
        args[args.length - 1] = tmp.resolve("a.json").toString();
        Result a = run(args);
        assertEquals(0, a.exit(), a.err());
        assertTrue(a.out().contains("2 method(s), 0 refused, compiler javac"), a.out());
        args[args.length - 1] = tmp.resolve("b.json").toString();
        assertEquals(0, run(args).exit());
        assertEquals(Files.readString(tmp.resolve("a.json")), Files.readString(tmp.resolve("b.json")));
        Result v = run("validate-ir", tmp.resolve("a.json").toString());
        assertEquals(0, v.exit(), v.err());
    }

    @Test
    void theOrderOfTheEntriesDoesNotChangeTheBytes() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        assertEquals(0, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#add(II)I", "--entry", "p.A#q(JJ)J", "--out", tmp.resolve("a.json").toString()).exit());
        assertEquals(0, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#q(JJ)J", "--entry", "p.A#add(II)I", "--out", tmp.resolve("b.json").toString()).exit());
        assertEquals(Files.readString(tmp.resolve("a.json")), Files.readString(tmp.resolve("b.json")));
    }

    @Test
    void aMethodOutsideTheSubsetIsARefusedRecordAndNotAnError() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        Result r = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#d(D)D", "--out", tmp.resolve("d.json").toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("1 method(s), 1 refused"), r.out());
        assertTrue(Files.readString(tmp.resolve("d.json")).contains("\"code\":\"FLOAT\""), "a reason code");
        assertEquals(0, run("validate-ir", tmp.resolve("d.json").toString()).exit());
    }

    @Test
    void aJarIsAClassPathElement() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        Path jar = tmp.resolve("a.jar");
        try (JarOutputStream j = new JarOutputStream(Files.newOutputStream(jar))) {
            j.putNextEntry(new JarEntry("p/A.class"));
            j.write(Files.readAllBytes(cp.resolve("p/A.class")));
            j.closeEntry();
        }
        assertEquals(0, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#add(II)I", "--out", tmp.resolve("dir.json").toString()).exit());
        Result r = run("extract", "--compiler", "javac", "--classpath", jar.toString(), "--entry", "p.A#add(II)I", "--out", tmp.resolve("jar.json").toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals(Files.readString(tmp.resolve("dir.json")), Files.readString(tmp.resolve("jar.json")));
    }

    @Test
    void theClassPathSeparatorIsAColon() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        Path empty = Files.createDirectories(tmp.resolve("empty"));
        Result r = run("extract", "--compiler", "javac", "--classpath", empty + ":" + cp, "--entry", "p.A#add(II)I", "--out", tmp.resolve("a.json").toString());
        assertEquals(0, r.exit(), r.err());
    }

    @Test
    void wrongEntriesAndClassPathsExitOneAndWriteNothing() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        Path out = tmp.resolve("none.json");
        Result r = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#nope(II)I", "--out", out.toString());
        assertEquals(1, r.exit());
        assertTrue(r.err().contains("achates extract: "), r.err());
        assertEquals(1, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#add(II)I", "--out", out.toString()).exit());
        assertEquals(1, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "not an id", "--out", out.toString()).exit());
        assertEquals(1, run("extract", "--compiler", "javac", "--classpath", tmp.resolve("missing").toString(), "--entry", "p.A#add(II)I", "--out", out.toString()).exit());
        assertFalse(Files.exists(out));
    }

    @Test
    void unstructuredIsNotBuiltAndNamesTheDecision() throws IOException {
        Path cp = compile(tmp.resolve("classes"));
        Result r = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.A#add(II)I", "--unstructured", "--out", tmp.resolve("x.json").toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("--unstructured is not built") && r.err().contains("\"M2-plan\", item 13"), r.err());
        assertFalse(Files.exists(tmp.resolve("x.json")));
    }

    private static final String CALLS =
            "package p;\npublic class B {\n"
                    + "  static int g(int a, int b) { while (b != 0) { int t = a % b; a = b; b = t; } return a; }\n"
                    + "  public static int f(int x) { return x > 0 ? g(x, 12) : -1; }\n"
                    + "  static int refl(int x) { return x; }\n"
                    + "  public static int h(int x) { return f(x) + refl(x); }\n"
                    + "  static float fl(float x) { return x; }\n"
                    + "  public static int bad(int x) { return (int) fl(x); }\n"
                    + "}\n";

    private Path compileCalls(Path dir) throws IOException {
        Path src = tmp.resolve("src/p/B.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, CALLS);
        Files.createDirectories(dir);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-g", "--release", "21", "-d", dir.toString(), src.toString()));
        return dir;
    }

    @Test
    void aMethodWithABranchAndACallIsLiftedAndTheClosureAddsTheCallees() throws IOException {
        Path cp = compileCalls(tmp.resolve("classes"));
        Path a = tmp.resolve("a.json");
        Result without = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#f(I)I", "--out", a.toString());
        assertEquals(0, without.exit(), without.err());
        assertTrue(without.out().contains("1 method(s), 1 refused"), "the callee is not in the run: " + without.out());
        assertTrue(Files.readString(a).contains("UNKNOWN_EXTERNAL"), Files.readString(a));
        Result with = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#f(I)I", "--closure", "--out", a.toString());
        assertEquals(0, with.exit(), with.err());
        assertTrue(with.out().contains("2 method(s), 0 refused"), with.out());
        assertTrue(Files.readString(a).contains("p.B#g(II)I"));
        assertTrue(Files.readString(a).contains("\"loop\""), "the loop of g is structured");
        Path b = tmp.resolve("b.json");
        assertEquals(0, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#f(I)I", "--closure", "--out", b.toString()).exit());
        assertEquals(Files.readString(a), Files.readString(b));
        assertEquals(0, run("validate-ir", a.toString()).exit());
    }

    @Test
    void theClosureIsTransitiveAndACallerOfARefusedCalleeIsRefused() throws IOException {
        Path cp = compileCalls(tmp.resolve("classes"));
        Path out = tmp.resolve("h.json");
        Result r = run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#h(I)I", "--entry", "p.B#bad(I)I", "--closure", "--out", out.toString());
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.out().contains("5 method(s), 1 refused") || r.out().contains("6 method(s), 2 refused"), r.out());
        String json = Files.readString(out);
        for (String id : new String[] {"p.B#h(I)I", "p.B#f(I)I", "p.B#g(II)I", "p.B#refl(I)I", "p.B#bad(I)I"}) {
            assertTrue(json.contains("\"" + id + "\""), id);
        }
    }

    @Test
    void callsOfADocumentAreCollectedFromEveryNestedStatement() throws Exception {
        Path cp = compileCalls(tmp.resolve("classes"));
        Path out = tmp.resolve("h.json");
        assertEquals(0, run("extract", "--compiler", "javac", "--classpath", cp.toString(), "--entry", "p.B#h(I)I", "--closure", "--out", out.toString()).exit());
        achates.ir.Ir.Document doc = achates.ir.IrReader.read(Files.readAllBytes(out));
        assertEquals(java.util.Map.of("p.B#h(I)I", java.util.Set.of("p.B#f(I)I", "p.B#refl(I)I"), "p.B#f(I)I", java.util.Set.of("p.B#g(II)I")), Lifting.calls(doc));
    }

    @Test
    void theCompilerIsTheOptionOrTheBuildDirectoryAndThereIsNoDefault() throws IOException {
        Path plain = compile(tmp.resolve("classes"));
        Path built = compile(tmp.resolve("build/fixtures/ecj/java/spec/Arith"));
        String id = "p.A#add(II)I";
        Result none = run("extract", "--classpath", plain.toString(), "--entry", id, "--out", tmp.resolve("1.json").toString());
        assertEquals(2, none.exit());
        assertTrue(none.err().contains("--compiler is required"), none.err());
        assertFalse(Files.exists(tmp.resolve("1.json")));
        assertTrue(run("extract", "--compiler", "javac", "--classpath", plain.toString(), "--entry", id, "--out", tmp.resolve("1.json").toString()).out().contains("compiler javac"));
        assertTrue(run("extract", "--classpath", built.toString(), "--entry", id, "--out", tmp.resolve("2.json").toString()).out().contains("compiler ecj"));
        assertTrue(Files.readString(tmp.resolve("2.json")).contains("\"compiler\": \"ecj\""));
        assertTrue(run("extract", "--classpath", built.toString(), "--compiler", "kotlinc", "--entry", id, "--out", tmp.resolve("3.json").toString()).out().contains("compiler kotlinc"));
        Path other = compile(tmp.resolve("build/fixtures/javac/java/spec/Arith"));
        Result clash = run("extract", "--classpath", built + ":" + other, "--entry", id, "--out", tmp.resolve("4.json").toString());
        assertEquals(2, clash.exit());
        assertTrue(clash.err().contains("different compilers"), clash.err());
        assertEquals(0, run("extract", "--classpath", built + ":" + other, "--compiler", "javac", "--entry", id, "--out", tmp.resolve("4.json").toString()).exit());
    }

    @Test
    void aDirectoryNamedAfterACompilerOutsideTheBuildDirectoryNamesNothing() {
        assertEquals(java.util.Optional.empty(), BuildDirectory.compilerOf(Path.of("/work/ecj/classes")));
        assertEquals(java.util.Optional.empty(), BuildDirectory.compilerOf(Path.of("/work/fixtures/other/ecj")));
        assertEquals(java.util.Optional.of(achates.ir.Ir.Compiler.kotlinc), BuildDirectory.compilerOf(Path.of("/w/fixtures/kotlinc")));
    }
}
