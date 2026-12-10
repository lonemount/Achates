package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.io.PrintWriter;
import java.io.StringWriter;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import picocli.CommandLine;

@Tag("fast")
class MutateCommandTest {
    @TempDir Path tmp;

    private record Run(int exit, String out, String err) {}
    private static Run execute(String... args) {
        CommandLine cli = Main.commandLine();
        StringWriter out = new StringWriter();
        StringWriter err = new StringWriter();
        cli.setOut(new PrintWriter(out, true)).setErr(new PrintWriter(err, true));
        int exit = cli.execute(args);
        return new Run(exit, out.toString(), err.toString());
    }

    @Test void helpNamesEveryComponentAndTheTwoTiers() {
        Run r = execute("mutate", "--help");
        assertEquals(0, r.exit(), r.err());
        for (String token : List.of("runtime", "jdk", "lift", "structure", "own", "emit", "ir", "kotlin", "--tier", "--report", "--only", "--check-tv")) {
            assertTrue(r.out().contains(token), r.out());
        }
    }

    @Test void usageErrorsNeverStartTheRunner() {
        for (String[] options : List.of(new String[] {"--tier", "smoke"}, new String[] {"--targets", "runtim"},
                new String[] {"--targets", "runtime,"}, new String[] {"--jobs", "0"},
                new String[] {"--only", "x,"}, new String[] {"--with-waiting"}, new String[] {"--one-per-path"},
                new String[] {"--check-patches", "--check-planting"}, new String[] {"--check-patches", "--check-tv"},
                new String[] {"--check-planting", "--check-tv"})) {
            String[] args = new String[options.length + 3];
            args[0] = "mutate";
            args[1] = "--root";
            args[2] = tmp.toString();
            System.arraycopy(options, 0, args, 3, options.length);
            Run r = execute(args);
            assertEquals(2, r.exit(), r.err());
            assertFalse(r.err().contains("no mutation/RunCatalog.java"), r.err());
        }
    }

    @Test void translationValidationModeHasItsOwnDefaultReportAndRunnerFlag() {
        Path repo = tmp.resolve("checkout");
        CommandLine cli = Main.commandLine();
        cli.parseArgs("mutate", "--root", repo.toString(), "--check-tv", "--tier", "quick", "--only", "emit-one");
        MutateCommand command = (MutateCommand) cli.getSubcommands().get("mutate").getCommand();
        List<String> arguments = command.arguments(repo, tmp.resolve("cp"));
        assertTrue(arguments.contains("--check-tv"), arguments.toString());
        assertEquals(repo.resolve("build/mutation-tv.md").toString(), arguments.get(arguments.indexOf("--report") + 1));
    }

    @Test void missingCheckoutHasOneDiagnostic() {
        Run r = execute("mutate", "--root", tmp.toString());
        assertEquals(2, r.exit());
        assertTrue(r.err().contains("no mutation/RunCatalog.java"));
        assertFalse(r.err().contains("Exception"));
    }

    @Test void sourceRunnerReceivesLiteralArgumentsAndItsExitIsPreserved() throws Exception {
        Path repo = tmp.resolve("checkout with spaces");
        Files.createDirectories(repo.resolve("mutation"));
        Files.writeString(repo.resolve("mutation/RunCatalog.java"), """
                public class RunCatalog {
                    public static void main(String[] args) {
                        System.out.println(String.join("\\n", args));
                        System.err.println("runner diagnostic");
                        System.exit(2);
                    }
                }
                """);
        Path report = tmp.resolve("a report.md");
        CommandLine cli = Main.commandLine();
        cli.parseArgs("mutate", "--root", repo.toString(), "--targets", "jdk,ir", "--tier", "deep",
                "--only", "a,b", "--report", report.toString(), "--jobs", "2", "--no-memo", "--keep");
        MutateCommand command = (MutateCommand) cli.getSubcommands().get("mutate").getCommand();
        String arguments = String.join("\n", command.arguments(repo, tmp.resolve("cp")));
        for (String text : List.of("--root\n" + repo, "--targets\njdk,ir", "--tier\ndeep", "--only\na,b",
                "--report\n" + report, "--jobs\n2", "--no-memo", "--keep")) assertTrue(arguments.contains(text), arguments);
        Run r = execute("mutate", "--root", repo.toString(), "--self-test");
        assertEquals(2, r.exit(), r.err());
        assertTrue(r.err().contains("runner diagnostic"), r.err());
    }

    @Test void selfTestUsesTheSameRunnerAsTheGate() {
        Path repo = Path.of(System.getProperty("achates.lean.dir")).getParent();
        Run r = execute("mutate", "--root", repo.toString(), "--self-test");
        assertEquals(0, r.exit(), r.err());
        assertTrue(r.err().contains("RunCatalog self-test: all checks pass"), r.err());
    }

    @Test void launcherClassPathIsNewEmptyAndRemovedEvenOnRunnerFailure() throws Exception {
        Path repo = tmp.resolve("checkout");
        Files.createDirectories(repo.resolve("mutation"));
        Files.writeString(repo.resolve("mutation/RunCatalog.java"), """
                import java.nio.file.*;
                public class RunCatalog {
                    public static void main(String[] args) throws Exception {
                        Path cp = Path.of(System.getProperty("java.class.path"));
                        if (!cp.isAbsolute() || !Files.isDirectory(cp)) throw new AssertionError(cp);
                        try (var files = Files.list(cp)) {
                            if (files.findAny().isPresent()) throw new AssertionError("nonempty class path");
                        }
                        try {
                            Class.forName("CheckoutShadow");
                            throw new AssertionError("checkout class loaded");
                        } catch (ClassNotFoundException expected) {}
                        System.out.println(cp);
                        System.exit(2);
                    }
                }
                """);
        Path shadow = repo.resolve("CheckoutShadow.java");
        Files.writeString(shadow, "public class CheckoutShadow {}");
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", repo.toString(), shadow.toString()));
        Run failed = execute("mutate", "--root", repo.toString(), "--self-test");
        Run passed = execute("mutate", "--root", repo.toString(), "--self-test");
        assertEquals(2, failed.exit(), failed.err());
        assertEquals(2, passed.exit(), passed.err());
        Path first = Path.of(failed.out().strip());
        Path second = Path.of(passed.out().strip());
        assertNotEquals(first, second);
        assertFalse(Files.exists(first));
        assertFalse(Files.exists(second));
    }

    @Test void productionRefusesAClassDirectoryOrAnotherInstall() throws Exception {
        Path repo = tmp.resolve("foreign checkout");
        Files.createDirectories(repo.resolve("mutation"));
        Files.createDirectories(repo.resolve("frontend/cli/build/install/achates/lib"));
        Files.writeString(repo.resolve("mutation/RunCatalog.java"), "this source must never start");
        Run r = execute("mutate", "--root", repo.toString());
        assertEquals(2, r.exit(), r.err());
        assertTrue(r.err().contains("must run from this checkout's CLI install"), r.err());
        assertTrue(r.out().isEmpty());
    }

    @Test void sourceCopyRunsInAPrivateDirectoryWithOnlyLaunchVariables() throws Exception {
        Path repo = tmp.resolve("copy checkout");
        Files.createDirectories(repo.resolve("mutation"));
        Files.writeString(repo.resolve("mutation/RunCatalog.java"), """
                import java.nio.file.*;
                public class RunCatalog {
                    public static void main(String[] args) throws Exception {
                        Path directory = Path.of(System.getProperty("user.dir"));
                        Path cp = Path.of(System.getProperty("java.class.path"));
                        if (!cp.equals(directory.resolve("cp"))) throw new AssertionError(cp);
                        if (!Files.isRegularFile(directory.resolve("RunCatalog.java"))) throw new AssertionError("no copy");
                        if (!Files.getPosixFilePermissions(directory).equals(java.nio.file.attribute.PosixFilePermissions.fromString("rwx------"))) throw new AssertionError("mode");
                        if (!java.lang.management.ManagementFactory.getRuntimeMXBean().getInputArguments().equals(java.util.List.of("--add-modules=ALL-DEFAULT"))) throw new AssertionError("VM arguments");
                        for (String name : System.getenv().keySet()) if (!name.equals("PATH") && !name.equals("LANG") && !name.startsWith("LC_")) throw new AssertionError(name);
                        if (!System.getenv("PATH").equals("/usr/local/bin:/usr/bin:/bin")) throw new AssertionError("PATH");
                        System.out.println(directory);
                    }
                }
                """);
        Run r = execute("mutate", "--root", repo.toString(), "--self-test");
        assertEquals(0, r.exit(), r.err());
        assertFalse(Files.exists(Path.of(r.out().strip())));
        assertEquals(java.util.Map.of("PATH", "/usr/local/bin:/usr/bin:/bin", "LANG", "C", "LC_ALL", "C"),
                MutateCommand.launchEnvironment(java.util.Map.of("LANG", "C", "LC_ALL", "C", "HOME", "/foreign", "JAVA_OPTS", "-Dbad=1")));
        assertEquals(tmp.resolve("elan/toolchains"), MutateCommand.toolchains(java.util.Map.of("ELAN_HOME", tmp.resolve("elan").toString())));
        assertEquals(tmp.resolve(".elan/toolchains"), MutateCommand.toolchains(java.util.Map.of("ELAN_HOME", "", "HOME", tmp.toString())));
        assertThrows(java.io.IOException.class, () -> MutateCommand.toolchains(java.util.Map.of("HOME", "")));
        assertEquals("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad", MutateCommand.sourceDigest("abc".getBytes(java.nio.charset.StandardCharsets.UTF_8)));
    }

    @Test void explicitClassPathOverridesAnExportedClassPath() throws Exception {
        Path repo = tmp.resolve("classpath arguments");
        Files.createDirectories(repo.resolve("mutation"));
        Files.writeString(repo.resolve("mutation/RunCatalog.java"), """
                public class RunCatalog {
                    public static void main(String[] args) throws Exception {
                        try { Class.forName("EnvironmentShadow"); throw new AssertionError("CLASSPATH read"); }
                        catch (ClassNotFoundException expected) {}
                    }
                }
                """);
        Path shadow = tmp.resolve("EnvironmentShadow.java");
        Files.writeString(shadow, "public class EnvironmentShadow {}");
        assertEquals(0, ToolProvider.getSystemJavaCompiler().run(null, null, null, "-d", tmp.toString(), shadow.toString()));
        Path empty = Files.createDirectory(tmp.resolve("empty classpath"));
        MutateCommand command = new MutateCommand();
        command.targets = "all";
        command.tier = "quick";
        command.jobs = 1;
        List<String> args = command.arguments(repo, empty);
        assertEquals(List.of("--class-path", empty.toString()), args.subList(1, 3));
        ProcessBuilder builder = new ProcessBuilder(args).directory(repo.toFile()).redirectErrorStream(true);
        builder.environment().put("CLASSPATH", tmp.toString());
        Process process = builder.start();
        String output = new String(process.getInputStream().readAllBytes(), java.nio.charset.StandardCharsets.UTF_8);
        assertEquals(0, process.waitFor(), output);
    }

    @Test void plantingFlagsUseAnEmptyClassPathWithoutAReport() throws Exception {
        var command = new MutateCommand();
        new CommandLine(command);
        command.targets = "all";
        command.tier = "quick";
        command.jobs = 1;
        command.checkPlanting = true;
        command.onePerPath = true;
        Path empty = Files.createDirectory(tmp.resolve("planting classpath"));
        List<String> args = command.arguments(tmp, empty);
        assertEquals(List.of("--class-path", empty.toString()), args.subList(1, 3));
        assertTrue(args.contains("--check-planting"));
        assertTrue(args.contains("--one-per-path"));
        assertFalse(args.contains("--report"));
    }
}
