package achates.cli;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import java.io.IOException;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class JvmRunCommandTest {
    @TempDir Path tmp;

    private record Result(int exit, String out, String err) {}

    private static final String V = "{\"v\":\"achates-value/0.1\",";

    /** Compiles {@code ex.Q} with the JDK's compiler into {@code tmp/classes}. */
    private Path compile() throws IOException {
        Path src = tmp.resolve("src/ex/Q.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, "package ex; public class Q { public static int q(int a, int b) { return a / b; } public int i(int a) { return a; } }\n");
        Path classes = tmp.resolve("classes");
        Files.createDirectories(classes);
        int rc = javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", classes.toString(), src.toString());
        assertEquals(0, rc);
        return classes;
    }

    private Result run(String... args) {
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        CommandLine cl = Main.commandLine();
        cl.setOut(new PrintWriter(out, true));
        cl.setErr(new PrintWriter(err, true));
        String[] all = new String[args.length + 4];
        all[0] = "jvm-run";
        all[1] = "--root";
        all[2] = tmp.toString();
        all[3] = "--no-cache";
        System.arraycopy(args, 0, all, 4, args.length);
        int exit = cl.execute(all);
        return new Result(exit, out.toString(), err.toString());
    }

    private Path inputs(String... lines) throws IOException {
        Path f = tmp.resolve("in.ndjson");
        Files.writeString(f, lines.length == 0 ? "" : String.join("\n", lines) + "\n");
        return f;
    }

    @Test
    void oneOutcomeLinePerInputLine() throws IOException {
        Path cp = compile();
        Path in = inputs(V + "\"args\":[7,2]}", V + "\"args\":[1,0]}", V + "\"args\":[-2147483648,-1]}");
        Result r = run("--classpath", cp.toString(), "--method", "ex.Q#q(II)I", "--inputs", in.toString());
        assertEquals(0, r.exit(), r.err());
        assertEquals(
                V + "\"ok\":3,\"post\":[]}\n" + V + "\"throw\":\"java.lang.ArithmeticException\"}\n" + V + "\"ok\":-2147483648,\"post\":[]}\n",
                r.out());
    }

    @Test
    void anInvalidInputLineIsExitOneAndNothingRuns() throws IOException {
        Path cp = compile();
        Path in = inputs(V + "\"args\":[7,2]}", "", V + "\"args\":[1]}");
        Result r = run("--classpath", cp.toString(), "--method", "ex.Q#q(II)I", "--inputs", in.toString());
        assertEquals(1, r.exit());
        assertEquals("", r.out());
        assertTrue(r.err().contains("line 2"), r.err());
    }

    @Test
    void refusals() throws IOException {
        Path cp = compile();
        Path in = inputs(V + "\"args\":[1]}");
        Result instance = run("--classpath", cp.toString(), "--method", "ex.Q#i(I)I", "--inputs", in.toString());
        assertEquals(2, instance.exit());
        assertTrue(instance.err().contains("M3"), instance.err());
        Result missing = run("--classpath", cp.toString(), "--method", "ex.Q#q(II)I", "--inputs", tmp.resolve("none").toString());
        assertEquals(2, missing.exit());
    }

    @Test
    void writesNamesTheParametersWhoseArraysComeBackInPost() throws IOException {
        Path src = tmp.resolve("src/ex/W.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, "package ex; public class W { public static int w(int[] a, long[] b) { a[0] = 5; b[0] = 6; return a.length; } }\n");
        Path classes = tmp.resolve("classes");
        Files.createDirectories(classes);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", classes.toString(), src.toString()));
        Path in = inputs(V + "\"args\":[[1,2],[\"0\"]]}");
        Result none = run("--classpath", classes.toString(), "--method", "ex.W#w([I[J)I", "--inputs", in.toString());
        assertEquals(V + "\"ok\":2,\"post\":[]}\n", none.out());
        Result second = run("--classpath", classes.toString(), "--method", "ex.W#w([I[J)I", "--inputs", in.toString(), "--writes", "1");
        assertEquals(V + "\"ok\":2,\"post\":[[\"6\"]]}\n", second.out(), second.err());
        Result both = run("--classpath", classes.toString(), "--method", "ex.W#w([I[J)I", "--inputs", in.toString(), "--writes", "0,1");
        assertEquals(V + "\"ok\":2,\"post\":[[5,2],[\"6\"]]}\n", both.out(), both.err());
        Result bad = run("--classpath", classes.toString(), "--method", "ex.W#w([I[J)I", "--inputs", in.toString(), "--writes", "2");
        assertEquals(2, bad.exit());
        assertTrue(bad.err().contains("written parameters"), bad.err());
    }

    @Test
    void heapCheckExitsThreeOnAViolationAndPrintsItOnStandardError() throws IOException {
        Path src = tmp.resolve("src/ex/H.java");
        Files.createDirectories(src.getParent());
        Files.writeString(src, "package ex; public class H {"
                + " public static void alias(int[][] a, int[][] b) { a[0] = b[0]; }"
                + " public static int sum(int[] a) { int s = 0; for (int x : a) s += x; return s; }"
                + " public static int bump(int[] a) { a[0]++; return a[0]; } }\n");
        Path classes = tmp.resolve("classes");
        Files.createDirectories(classes);
        assertEquals(0, javax.tools.ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", classes.toString(), src.toString()));
        Path alias = inputs(V + "\"args\":[[[1],[2]],[[3],[4]]]}");
        Result plain = run("--classpath", classes.toString(), "--method", "ex.H#alias([[I[[I)V", "--inputs", alias.toString(), "--writes", "0");
        assertEquals(0, plain.exit(), plain.err());
        Result checked = run("--classpath", classes.toString(), "--method", "ex.H#alias([[I[[I)V", "--inputs", alias.toString(), "--writes", "0", "--heap-check");
        assertEquals(3, checked.exit(), checked.err());
        assertEquals(plain.out(), checked.out());
        assertTrue(checked.err().contains("row 1: heap-shape violation: rule 1:"), checked.err());
        Path sum = inputs(V + "\"args\":[[1,2]]}");
        Result quiet = run("--classpath", classes.toString(), "--method", "ex.H#sum([I)I", "--inputs", sum.toString(), "--heap-check");
        assertEquals(0, quiet.exit(), quiet.err());
        assertEquals("", quiet.err());
        // the summary: bump writes its parameter, so a run that does not say so breaks rule 4
        Path bump = inputs(V + "\"args\":[[5]]}");
        Result unlisted = run("--classpath", classes.toString(), "--method", "ex.H#bump([I)I", "--inputs", bump.toString(), "--heap-check");
        assertEquals(3, unlisted.exit());
        assertTrue(unlisted.err().contains("rule 4:"), unlisted.err());
        Result listed = run("--classpath", classes.toString(), "--method", "ex.H#bump([I)I", "--inputs", bump.toString(), "--writes", "0", "--heap-check");
        assertEquals(0, listed.exit(), listed.err());
    }
}
