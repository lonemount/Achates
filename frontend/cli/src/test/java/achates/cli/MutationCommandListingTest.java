package achates.cli;

import static org.junit.jupiter.api.Assertions.*;

import java.lang.reflect.Method;
import java.net.URLClassLoader;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.List;
import javax.tools.ToolProvider;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/** Compare the actual child argument vectors to the listing's shared builders. No fixture or tier runs. */
@Tag("fast")
class MutationCommandListingTest {
    @TempDir Path tmp;

    private static Object invoke(Class<?> runner, String name, Class<?>[] types, Object... args) throws Exception {
        Method method = runner.getDeclaredMethod(name, types);
        method.setAccessible(true);
        return method.invoke(null, args);
    }

    private static void field(Class<?> runner, String name, Object value) throws Exception {
        var field = runner.getDeclaredField(name);
        field.setAccessible(true);
        field.set(null, value);
    }

    private static void started(Class<?> runner, Object result, Object words) throws Exception {
        var stdout = result.getClass().getDeclaredMethod("stdout");
        stdout.setAccessible(true);
        List<?> command = (List<?>) words;
        assertEquals(command.subList(1, command.size()), ((String) stdout.invoke(result)).lines().toList());
    }

    @Test void liveSuiteBuildAndDumpArgumentsEqualTheListingBuilders() throws Exception {
        Path classes = Files.createDirectory(tmp.resolve("classes"));
        Path empty = Files.createDirectory(tmp.resolve("empty"));
        Path source = Path.of(System.getProperty("achates.lean.dir")).getParent().resolve("mutation/RunCatalog.java");
        var compiler = ToolProvider.getSystemJavaCompiler();
        try (var manager = compiler.getStandardFileManager(null, null, null)) {
            assertTrue(compiler.getTask(null, manager, null, List.of("--release", "21", "-proc:none", "-classpath", empty.toString(), "-d", classes.toString()),
                    null, manager.getJavaFileObjects(source)).call());
        }
        try (var loader = new URLClassLoader(new java.net.URL[] {classes.toUri().toURL()}, ClassLoader.getPlatformClassLoader())) {
            Class<?> runner = loader.loadClass("RunCatalog");
            Class<?> suiteType = loader.loadClass("RunCatalog$Suite");
            Path repo = Files.createDirectory(tmp.resolve("checkout with spaces"));
            Path cli = repo.resolve("frontend/cli/build/install/achates/bin/achates");
            Files.createDirectories(cli.getParent());
            Files.writeString(cli, "#!/bin/sh\nprintf '%s\\n' \"$@\"\n");
            assertTrue(cli.toFile().setExecutable(true));
            Path scratch = Files.createDirectory(tmp.resolve("scratch"));
            Path control = Files.createDirectories(scratch.resolve("control/root"));
            Path mutant = Files.createDirectories(scratch.resolve("m/a/root"));
            Path built = Files.createDirectory(tmp.resolve("built"));
            Path cases = Files.createDirectory(tmp.resolve("cases"));
            Path below = Files.createDirectory(tmp.resolve("below"));
            field(runner, "root", repo);
            field(runner, "scratch", scratch);
            field(runner, "sharedFixtures", built);
            field(runner, "cases", cases);
            field(runner, "resultStore", below);
            field(runner, "toolchain", Path.of(System.getProperty("java.home")));
            field(runner,"caseOps",new java.util.ArrayList<>(List.of("ishl")));
            field(runner,"withWaiting",false);
            var mutantType=loader.loadClass("RunCatalog$Mutant");
            var mutantConstructor=mutantType.getDeclaredConstructor(String.class,String.class,String.class,String.class,String.class,String.class,String.class,String.class);
            mutantConstructor.setAccessible(true);
            Object m=mutantConstructor.newInstance("stand-in","runtime","Java.ishl","replace-def","def Java.ishl := 0","M5","conformance:ishl",null);
            assertEquals(1,invoke(runner,"suiteJobs",new Class<?>[0]));
            for(Object row:(List<?>)invoke(runner,"listedRunCommands",new Class<?>[]{List.class},List.of(m))) {
                var role=row.getClass().getDeclaredMethod("role"); role.setAccessible(true);
                var rowWords=row.getClass().getDeclaredMethod("words"); rowWords.setAccessible(true);
                @SuppressWarnings("unchecked") var words=(List<String>)rowWords.invoke(row);
                if(role.invoke(row).equals("mutant") && words.contains("--jobs")) assertEquals("1",words.get(words.indexOf("--jobs")+1),"outer mutant parallelism must not become suite workers");
            }
            for (Path dir : List.of(control, mutant)) for (int jobs : List.of(0, 2)) {
                String lower = below.toString();
                Object result = invoke(runner, "conformance", new Class<?>[] {Path.class, String.class, String.class, int.class}, dir, "ishl", "quick", jobs);
                Object words = invoke(runner, "conformanceCommand", new Class<?>[] {String.class, String.class, String.class, String.class, String.class, int.class, String.class},
                        cli.toString(), dir.toString(), cases.toString(), "ishl", "quick", jobs, lower);
                started(runner, result, words);
                var extra = List.of("--ir-rewrite", "break-outer", "--rewrite-report", "report with spaces", "--stop-at-first-mismatch");
                result = invoke(runner, "diff", new Class<?>[] {Path.class, String.class, int.class, List.class}, dir, "smoke", jobs, extra);
                words = invoke(runner, "diffCommand", new Class<?>[] {String.class, String.class, String.class, String.class, int.class, String.class, List.class},
                        cli.toString(), dir.toString(), built.toString(), "smoke", jobs, lower, extra);
                started(runner, result, words);
                var constructor = suiteType.getDeclaredConstructor(String.class, String.class);
                constructor.setAccessible(true);
                for (String kind : List.of("diff", "evidence")) for (boolean stop : List.of(false, true)) {
                    Object suite = constructor.newInstance(kind, "quick");
                    result = invoke(runner, "patchSuite", new Class<?>[] {Path.class, Path.class, suiteType, int.class, boolean.class, String.class}, cli, dir, suite, jobs, stop, "deep");
                    words = invoke(runner, "patchSuiteCommand", new Class<?>[] {String.class, String.class, String.class, suiteType, int.class, boolean.class, String.class, String.class},
                            cli.toString(), dir.toString(), built.toString(), suite, jobs, stop, "deep", lower);
                    started(runner, result, words);
                }
                Path out = dir.getParent().resolve("dump with spaces");
                for (boolean waiting : List.of(false, true)) {
                    field(runner, "withWaiting", waiting);
                    result = invoke(runner, "dump", new Class<?>[] {Path.class, Path.class}, cli, out);
                    words = invoke(runner, "dumpCommand", new Class<?>[] {String.class, String.class, String.class, String.class, boolean.class, String.class},
                            cli.toString(), dir.toString(), built.toString(), out.toString(), waiting, lower);
                    started(runner, result, words);
                    result = invoke(runner, "buildFixtures", new Class<?>[0]);
                    words = invoke(runner, "fixtureBuildCommand", new Class<?>[] {String.class, String.class, String.class, boolean.class},
                            cli.toString(), control.toString(), built.toString(), waiting);
                    started(runner, result, words);
                }
                result = invoke(runner, "hiddenBuild", new Class<?>[] {Path.class, List.class, int.class}, dir, List.of("AchatesProof.Runtime"), 60);
                words = invoke(runner, "buildCommand", new Class<?>[] {String.class, String.class, List.class}, cli.toString(), dir.toString(), List.of("AchatesProof.Runtime"));
                started(runner, result, words);
            }
        }
    }
}
