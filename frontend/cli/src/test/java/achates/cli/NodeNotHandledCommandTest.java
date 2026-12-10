package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.IrReader;
import achates.ir.IrValidator;
import achates.ir.M4Nodes;
import achates.ir.NodeNotHandled;
import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;
import picocli.CommandLine;

/** M4's guards are gone; exercise their real error at the command boundary without changing trusted consumers. */
@Tag("fast")
class NodeNotHandledCommandTest {
    @TempDir Path tmp;

    private static byte[] document() throws Exception {
        try (var in = NodeNotHandledCommandTest.class.getResourceAsStream("/m5-t9/object.json")) {
            assertNotNull(in);
            byte[] bytes = in.readAllBytes();
            assertEquals(List.of(), IrValidator.validate(bytes));
            return bytes;
        }
    }

    private static void stop() throws Exception {
        M4Nodes.requireNone(IrReader.read(document()), "the checker", "M5-T1b", "M5-T2c");
        fail("the hand-written document must contain an object node");
    }

    private record Result(int exit, String out, String err) {}

    private static Result run(CommandLine command, String... args) {
        var out = new StringWriter();
        var err = new StringWriter();
        command.setOut(new PrintWriter(out, true));
        command.setErr(new PrintWriter(err, true));
        return new Result(command.execute(args), out.toString(), err.toString());
    }

    static Stream<List<String>> consumers() {
        return Stream.of(
                List.of("check", "ir.json", "--out", "manifest.json"),
                List.of("lean", "ir.json", "--manifest", "manifest.json", "--out", "pkg"),
                List.of("extract", "--classpath", "classes", "--entry", "p.A#get()I", "--out", "ir.json"),
                List.of("diff", "--method", "all"),
                List.of("evidence", "--all"),
                List.of("scan", "--classpath", "classes", "--all", "--compiler", "javac"),
                List.of("near-miss", "--seed", "1"),
                List.of("affected"),
                List.of("jvm-run", "--classpath", "classes", "--method", "p.A#get()I", "--inputs", "inputs"),
                List.of("run", "--lean-exe", "model", "--method", "p.A#get()I", "--inputs", "inputs"),
                List.of("fixtures", "golden"),
                List.of("fixtures", "ir", "--out", "documents"),
                List.of("fixtures", "lean", "--out", "packages"),
                List.of("fixtures", "dump", "--out", "dump-out"));
    }

    @ParameterizedTest(name = "{0}")
    @MethodSource("consumers")
    void everyConsumerCommandReportsTheNodeAndTaskOnOneLine(List<String> args) {
        // The execution strategy supplies the guard a future trusted task would add. Parsing and exception dispatch are picocli's.
        CommandLine command = Main.commandLine();
        command.setExecutionStrategy(parsed -> {
            var leaf = parsed;
            while (leaf.hasSubcommand()) leaf = leaf.subcommand();
            try {
                stop();
                return 0;
            } catch (Exception failure) {
                throw new CommandLine.ExecutionException(leaf.commandSpec().commandLine(), "consumer stopped", failure);
            }
        });
        List<String> paths = List.of("ir.json", "manifest.json", "classes", "pkg", "documents", "packages", "dump-out", "inputs", "model");
        Result result = run(command, args.stream().map(a -> paths.contains(a) ? tmp.resolve(a).toString() : a).toArray(String[]::new));
        String name = "achates " + args.getFirst() + (args.getFirst().equals("fixtures") ? " " + args.get(1) : "");
        assertEquals(2, result.exit(), result.err());
        assertEquals("", result.out());
        assertEquals(1, result.err().lines().count(), result.err());
        assertTrue(result.err().startsWith(name + ": "), result.err());
        assertTrue(result.err().contains("the class type Lp/A; as the parameter this") && result.err().contains("M5-T1b"), result.err());
        assertFalse(result.err().contains("\tat ") || result.err().contains("Exception"), result.err());
        assertFalse(Files.exists(tmp.resolve("manifest.json")));
        assertFalse(Files.exists(tmp.resolve("pkg")));
    }

    @Test
    void currentCheckerAndEmitterHandleTheFormerlyGuardedDocument() throws Exception {
        Path ir = tmp.resolve("ir.json");
        Path manifest = tmp.resolve("manifest.json");
        Path pkg = tmp.resolve("pkg");
        Files.write(ir, document());
        Result checked = run(Main.commandLine(), "check", ir.toString(), "--out", manifest.toString());
        assertEquals(0, checked.exit(), checked.err());
        assertEquals("", checked.err());
        Result emitted = run(Main.commandLine(), "lean", ir.toString(), "--manifest", manifest.toString(), "--out", pkg.toString());
        assertEquals(0, emitted.exit(), emitted.err());
        assertEquals("", emitted.err());
        assertTrue(Files.readString(pkg.resolve("Funs.lean")).contains("p.A.get"));
    }

    @Test
    void wrappedStopsAndLineBreaksStayOneLineButUnrelatedFailuresKeepDefaultHandling() {
        CommandLine command = Main.commandLine();
        command.setExecutionStrategy(parsed -> {
            throw new CommandLine.ExecutionException(parsed.subcommand().commandSpec().commandLine(), "consumer stopped",
                    new IllegalStateException(new NodeNotHandled("the emitter", "constant\r\nnode\u0085name\u2028tail", "M5-T1c")));
        });
        Result stopped = run(command, "check", "ir.json", "--out", "manifest.json");
        assertEquals(2, stopped.exit(), stopped.err());
        assertEquals(1, stopped.err().lines().count());
        assertTrue(stopped.err().contains("constant node name tail") && stopped.err().contains("M5-T1c"), stopped.err());

        command.setExecutionStrategy(parsed -> { throw new IllegalStateException("unrelated bug"); });
        Result other = run(command, "check", "ir.json", "--out", "manifest.json");
        assertEquals(1, other.exit());
        assertTrue(other.err().contains("IllegalStateException: unrelated bug"), other.err());
        assertTrue(other.err().contains("\tat "), other.err());
    }

    @Test
    void aCyclicUnrelatedCauseChainTerminates() {
        var first = new IllegalStateException("first");
        var second = new IllegalStateException("second", first);
        first.initCause(second);
        assertNull(NodeFailures.find(first));
    }

}
