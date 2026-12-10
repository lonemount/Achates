package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class CommandLoadingTest {
    @TempDir Path tmp;
    private record Result(int exit, String out, String err) {}

    private static Result run(CommandLine command, String... args) {
        StringWriter out = new StringWriter(), err = new StringWriter();
        command.setOut(new PrintWriter(out, true)); command.setErr(new PrintWriter(err, true));
        return new Result(command.execute(args), out.toString(), err.toString());
    }

    /** The previous registration, eager, with the same command annotations. */
    private static CommandLine eager() {
        CommandLine command = new CommandLine(new AchatesCommand());
        for (Object type : List.of(AdaptCommand.class, AffectedCommand.class, CheckCommand.class, ConformanceCommand.class,
                CounterexampleCommand.class, CoverageCommand.class, DiffCommand.class, EvalCorpusCommand.class, EvidenceCommand.class, ExtractCommand.class, FixturesCommand.class,
                GenCommand.class, GeneratedTvCoverCommand.class, JdkClosureCommand.class, JvmRunCommand.class, LeanCommand.class, LicensesCommand.class,
                MutateCommand.class, NearMissCommand.class, ReduceCommand.class, RunCommand.class, ScanCommand.class, ValidateIrCommand.class)) command.addSubcommand(type);
        CommandLine fixtures = command.getSubcommands().get("fixtures");
        for (Object type : List.of(FixturesCommand.Lint.class, FixturesCommand.Build.class, FixturesCommand.ListCmd.class,
                FixturesCommand.Golden.class, FixturesCommand.WriteIr.class, FixturesCommand.WriteLean.class, FixturesCommand.Dump.class)) fixtures.addSubcommand(type);
        CommandLine licenses = command.getSubcommands().get("licenses");
        licenses.addSubcommand(LicensesCommand.Match.class); licenses.addSubcommand(LicensesCommand.Check.class); licenses.addSubcommand(LicensesCommand.Jar.class);
        return command;
    }

    @Test
    void helpVersionAndErrorsKeepTheEagerCommandsContract() throws Exception {
        Path root = Files.createDirectory(tmp.resolve("root"));
        Files.writeString(root.resolve("STATUS.md"), "**Milestone:** M5\n");
        Files.createDirectories(root.resolve("tests/fixtures/java"));
        CommandLine reference = eager();
        for (String[] args : List.of(new String[0], new String[]{"--help"}, new String[]{"--version"},
                new String[]{"-hV"}, new String[]{"--help=bad"}, new String[]{"unknown"},
                new String[]{"--unknown", "fixtures", "lint"}, new String[]{"--", "fixtures", "lint"},
                new String[]{"fixtures"}, new String[]{"fixtures", "unknown"}, new String[]{"licenses"},
                new String[]{"licenses", "unknown"}, new String[]{"check"}, new String[]{"diff"},
                new String[]{"--unknown", "check", "ir.json", "--out", "m.json"},
                new String[]{"fixtures", "--unknown", "lint", "--help"},
                new String[]{"fixtures", "--help", "lint", "--unknown"},
                new String[]{"fixtures", "lint", "--root", root.toString(), "--", "--help"},
                new String[]{"fixtures", "--", "lint", "--help"})) {
            assertEquals(run(reference, args), run(Main.commandLine(), args), java.util.Arrays.toString(args));
        }
        for (var command : reference.getSubcommands().entrySet()) {
            for (String option : List.of("--help", "--version", "--unknown", "--help=bad")) {
                String[] args = {command.getKey(), option};
                assertEquals(run(reference, args), run(Main.commandLine(), args), java.util.Arrays.toString(args));
            }
            for (String child : command.getValue().getSubcommands().keySet()) {
                for (String option : List.of("--help", "--help=bad")) {
                    String[] args = {command.getKey(), child, option};
                    assertEquals(run(reference, args), run(Main.commandLine(), args), java.util.Arrays.toString(args));
                }
            }
        }
    }

    @Test
    void commandLineCanBeReusedForDifferentCommands() {
        CommandLine command = Main.commandLine();
        assertEquals(run(eager(), "fixtures", "lint", "--help"), run(command, "fixtures", "lint", "--help"));
        assertEquals(run(eager(), "licenses", "check", "--help"), run(command, "licenses", "check", "--help"));
        assertEquals(run(eager(), "--help"), run(command, "--help"));
    }

    @Test
    void freshJvmsLoadOnlyTheSelectedCommand() throws Exception {
        // Gradle's worker can load the test runtime through a URL class loader
        // instead of putting it in java.class.path.
        var paths = new java.util.LinkedHashSet<String>(List.of(System.getProperty("java.class.path").split(java.io.File.pathSeparator)));
        for (ClassLoader loader = Main.class.getClassLoader(); loader != null; loader = loader.getParent()) {
            if (loader instanceof java.net.URLClassLoader urls) {
                for (var url : urls.getURLs()) if (url.getProtocol().equals("file")) paths.add(Path.of(url.toURI()).toString());
            }
        }
        for (String[] args : List.of(new String[]{"--version"}, new String[]{"fixtures", "lint", "--help"}, new String[]{"validate-ir", "--help"}, new String[]{"mutate", "--help"})) {
            Path log = tmp.resolve("classes-" + args[0].replace("--", "") + ".log");
            var invocation = new java.util.ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin", "java").toString(),
                    "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-Xlog:class+load=info:file=" + log,
                    "-cp", String.join(java.io.File.pathSeparator, paths), Main.class.getName()));
            invocation.addAll(List.of(args));
            Process process = new ProcessBuilder(invocation).redirectErrorStream(true).start();
            String output = new String(process.getInputStream().readAllBytes(), StandardCharsets.UTF_8);
            assertEquals(0, process.waitFor(), output);
            String classes = Files.readString(log);
            assertFalse(classes.contains("achates.cli.ConformanceCommand source:"), classes);
            assertFalse(classes.contains("achates.conformance."), classes);
            assertFalse(classes.contains("achates.cli.DiffCommand source:"), classes);
            if (args[0].equals("--version")) assertFalse(classes.contains("achates.cli.FixturesCommand source:"), classes);
            if (args[0].equals("mutate")) assertTrue(classes.contains("achates.cli.MutateCommand source:"), classes);
            else assertFalse(classes.contains("achates.cli.MutateCommand source:"), classes);
            if (args[0].equals("fixtures")) {
                assertTrue(classes.contains("achates.cli.FixturesCommand$Lint source:"), classes);
                assertFalse(classes.contains("achates.cli.FixturesCommand$Golden source:"), classes);
            }
        }
    }
}
