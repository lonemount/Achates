package achates.cli;

import achates.conformance.BatchProcess;
import achates.jvmrun.MethodId;
import achates.value.ValueCodec;
import achates.value.ValueFormatException;
import java.io.IOException;
import java.io.PrintWriter;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.concurrent.Callable;
import picocli.CommandLine.Command;
import picocli.CommandLine.Model.CommandSpec;
import picocli.CommandLine.Option;
import picocli.CommandLine.Spec;

/**
 * {@code achates run}: the generated model executable on an NDJSON input file (PLAN §6.5, §9.2, D13; the registry protocol is in
 * {@code docs/naming.md}). The output is the format of {@code achates jvm-run}.
 */
@Command(
        name = "run",
        mixinStandardHelpOptions = true,
        description = "Runs the generated model (the `main` executable of a package written by `achates lean`) on each line of an input file"
                + " (docs/value-format.md) and prints one outcome line per input line. A call that passes the timeout is a timeout line and the"
                + " calls after it still run. Exit 0 when every line has an outcome; 1 when a line is not a valid input (nothing runs); 2 when"
                + " the executable cannot serve the method.")
public final class RunCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--lean-exe", required = true, description = "The executable: <package>/.lake/build/bin/main of `achates lean`'s output, built by `lake build`.")
    Path exe;

    @Option(names = "--method", required = true, description = "Method id: pkg.Class#name(desc)ret, for example ex.Q#q(II)I.")
    String method;

    @Option(names = "--inputs", required = true, description = "NDJSON file: one line of achates-value/0.1 input per call.")
    Path inputs;

    @Option(names = "--ir", description = "Validated IR document for object inputs, instance receivers and constructors (the same document as jvm-run --ir).")
    Path ir;

    @Option(names = "--timeout", defaultValue = "2000", description = "Per-call timeout in ms (D13). Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--startup-timeout", defaultValue = "10000", description = "Extra time in ms for a process to start before its first call. Default: ${DEFAULT-VALUE}.")
    long startupMs;

    @Override
    public Integer call() throws IOException, InterruptedException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (timeoutMs <= 0 || startupMs <= 0) {
            err.println("achates run: --timeout and --startup-timeout must be positive");
            return 2;
        }
        MethodId id;
        achates.jvmrun.RunShape shape;
        try {
            shape = ir == null ? achates.jvmrun.RunShape.STATIC : HarnessShapes.read(ir, method);
            id = MethodId.parse(method, shape);
        } catch (IllegalArgumentException | ValueFormatException | achates.ir.IrException | IOException e) {
            err.println("achates run: " + e.getMessage());
            return 2;
        }
        List<String> lines;
        try {
            lines = readLines(inputs);
        } catch (CharacterCodingException e) {
            err.println("achates run: " + inputs + " is not UTF-8");
            return 1;
        } catch (IOException e) {
            err.println("achates run: cannot read " + inputs + ": " + e.getMessage());
            return 2;
        }
        List<String> canonical = new ArrayList<>(lines.size());
        for (int n = 0; n < lines.size(); n++) {
            try {
                canonical.add(ValueCodec.encodeInput(ValueCodec.decodeInput(lines.get(n), id.params(), shape.classes())));
            } catch (ValueFormatException e) {
                err.println("achates run: " + inputs + ": " + e.atLine(n + 1).getMessage());
                return 1;
            }
        }
        if (!Files.isExecutable(exe)) {
            err.println("achates run: " + exe + " is not an executable file (build the package with `lake build`)");
            return 2;
        }
        String problem = servable(exe, method);
        if (problem != null) {
            err.println("achates run: " + problem);
            return 2;
        }
        // No cap on restarts: a call that timed out must not hide the outcomes after it. Each restart consumes a row, so this ends.
        BatchProcess.Result r = BatchProcess.run(List.of(exe.toString(), method), null, canonical, timeoutMs, startupMs, Integer.MAX_VALUE);
        for (String line : r.lines()) {
            out.print(line + "\n");
        }
        out.flush();
        if (r.timeouts() + r.crashes() > 0) {
            err.println("achates run: " + r.timeouts() + " call(s) timed out, " + r.crashes() + " crashed" + (r.stderr().isBlank() ? "" : "; the process said: " + r.stderr().strip()));
        }
        return 0;
    }

    /** {@code null} when {@code exe --list} names {@code method}; else what is wrong. */
    static String servable(Path exe, String method) throws IOException, InterruptedException {
        Process p = new ProcessBuilder(exe.toString(), "--list").redirectErrorStream(true).start();
        String listed = new String(p.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
        if (p.waitFor() != 0) {
            return exe + " --list failed: " + listed.strip();
        }
        return Arrays.asList(listed.split("\n")).contains(method) ? null : exe + " does not model " + method + " (its registry: `" + exe + " --list`)";
    }

    /** The lines of a file: a missing final {@code \n} is tolerated, a blank line is a line. */
    private static List<String> readLines(Path file) throws IOException {
        String text = StandardCharsets.UTF_8.newDecoder().decode(java.nio.ByteBuffer.wrap(Files.readAllBytes(file))).toString();
        if (text.isEmpty()) {
            return List.of();
        }
        String body = text.endsWith("\n") ? text.substring(0, text.length() - 1) : text;
        return Arrays.asList(body.split("\n", -1));
    }
}
