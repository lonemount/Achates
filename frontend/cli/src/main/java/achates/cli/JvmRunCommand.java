package achates.cli;

import achates.fixture.Compilers;
import achates.jvmrun.JvmRunException;
import achates.jvmrun.JvmRunner;
import achates.value.ValueFormatException;
import achates.verify.MemoCache;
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

/** {@code achates jvm-run}: JVM ground truth of a method or constructor on NDJSON inputs (PLAN §6.5, §9.2, D13). */
@Command(
        name = "jvm-run",
        mixinStandardHelpOptions = true,
        description = "Runs a method or constructor on the JVM for each line of an input file (docs/value-format.md) and prints one outcome line per input line."
                + " Exit 0 when every line has an outcome; 1 when a line is not a valid input (nothing runs); 2 when the method cannot be run;"
                + " 3 under --heap-check when the heap-shape monitor found a violation (printed on standard error).")
public final class JvmRunCommand implements Callable<Integer> {
    @Spec CommandSpec spec;

    @Option(names = "--classpath", required = true, description = "Class directories and jars, joined by the path separator ('${sys:path.separator}') or given by repeating the option. Empty elements are refused.")
    List<String> classpathValues = new ArrayList<>();

    @Option(names = "--method", required = true, description = "Method id: pkg.Class#name(desc)ret, for example ex.Q#q(II)I.")
    String method;

    @Option(names = "--inputs", required = true, description = "NDJSON file: one line of achates-value/0.1 input per call.")
    Path inputs;

    @Option(names = "--ir", description = "Validated IR document of this analysed world, required for object types, instance receivers and constructors. The checker supplies the supported class types.")
    Path ir;

    @Option(names = "--timeout", defaultValue = "2000", description = "Per-call timeout in ms (D13). Default: ${DEFAULT-VALUE}.")
    long timeoutMs;

    @Option(names = "--writes", split = ",", description = "Written input indices in ascending order (docs/value-format.md section 6): post holds their whole arrays or objects. Instance receiver: index 0; constructors: declared parameters only. Default: none.")
    List<Integer> writes = new ArrayList<>();

    @Option(names = "--heap-check", description = "Run every call under the heap-shape monitor (PLAN section 9.2, four rules): the arguments and the result are disjoint trees, nothing of them became reachable from a static, the result is fresh,"
            + " and a parameter that --writes does not list is unchanged. A violation is printed on standard error as 'row n: ...' and the exit code is 3.")
    boolean heapCheck;

    @Option(names = "--no-cache", description = "Do not read or write the memo cache.")
    boolean noCache;

    @Option(names = "--root", description = "Repository root for the default memo cache (default: the nearest parent directory with versions.toml).")
    Path root;

    @Override
    public Integer call() throws IOException {
        PrintWriter out = spec.commandLine().getOut();
        PrintWriter err = spec.commandLine().getErr();
        if (timeoutMs <= 0) {
            err.println("achates jvm-run: --timeout must be positive");
            return 2;
        }
        List<Path> classpath;
        try {
            classpath = ClassPathOption.parse(classpathValues, "--classpath");
        } catch (IllegalArgumentException e) {
            err.println("achates jvm-run: " + e.getMessage());
            return 2;
        }
        List<String> lines;
        try {
            lines = readLines(inputs);
        } catch (CharacterCodingException e) {
            err.println("achates jvm-run: " + inputs + " is not UTF-8");
            return 1;
        } catch (IOException e) {
            err.println("achates jvm-run: cannot read " + inputs + ": " + e.getMessage());
            return 2;
        }
        MemoCache cache = noCache ? null : MemoCache.fromEnvironment(System.getenv(), root != null ? root : findRoot(Path.of("").toAbsolutePath()));
        List<Path> path = new ArrayList<>(classpath);
        try {
            if (BuildDirectory.compilerOf(classpath).orElse(null) == achates.ir.Ir.Compiler.kotlinc && !path.contains(Compilers.kotlinStdlib())) {
                path.add(Compilers.kotlinStdlib());   // Kotlin classes run against the pinned library (docs/fixture-format.md section 5)
            }
        } catch (IllegalArgumentException e) {
            err.println("achates jvm-run: " + e.getMessage());
            return 2;
        }
        try (JvmRunner runner = new JvmRunner(cache)) {
            var shape = achates.jvmrun.RunShape.STATIC;
            if (ir != null) {
                shape = HarnessShapes.read(ir, method);
            }
            JvmRunner.Result r = runner.run(path, null, method, writes, lines, timeoutMs, heapCheck, shape);
            for (String line : r.lines()) {
                out.print(line + "\n");
            }
            out.flush();
            for (int k = 0; k < r.violations().size(); k++) {
                if (!r.violations().get(k).isEmpty()) {
                    err.println("achates jvm-run: row " + (k + 1) + ": heap-shape violation: " + r.violations().get(k));
                }
            }
            return r.violationCount() > 0 ? 3 : 0;
        } catch (ValueFormatException e) {
            err.println("achates jvm-run: " + inputs + ": " + e.getMessage());
            return 1;
        } catch (JvmRunException e) {
            err.println("achates jvm-run: " + e.getMessage());
            return 2;
        } catch (achates.ir.IrException | IllegalArgumentException e) {
            err.println("achates jvm-run: invalid harness document: " + e.getMessage());
            return 2;
        } catch (IOException e) {
            err.println("achates jvm-run: " + e.getMessage());
            return 2;
        }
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

    private static Path findRoot(Path from) {
        for (Path p = from; p != null; p = p.getParent()) {
            if (Files.isRegularFile(p.resolve("versions.toml"))) {
                return p;
            }
        }
        return from;
    }
}
