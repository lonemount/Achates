package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.lang.management.ManagementFactory;
import java.lang.reflect.Method;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.TimeUnit;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;

/**
 * M6-T2d-f1, round 3's F3 (repaired in round 4): the render happens only in a JVM whose input arguments, as the JVM received them from
 * every source, are each on {@link RendererArguments}' allow-list (the lifter's form) or are one of the two module options that
 * {@link ProgramBootLayer} makes inert. Any other argument stops the render with a reason that names it.
 *
 * <p>Child JVMs ({@link RenderProbe}) take the arguments from the command line, an argfile, {@code JAVA_TOOL_OPTIONS},
 * {@code JDK_JAVA_OPTIONS} and {@code _JAVA_OPTIONS}. Round 3's three renderer options are named by the task; the other refusals are
 * written as forms in a table only to show that the function knows none of them: each is refused because it is not on the list.
 *
 * <p><b>How the Gradle test JVM's own arguments pass the list</b> (the tests of this module that render in it, {@link ClosureListingTest},
 * {@link KotlinListingTest}, {@link LibraryRootsTest}, {@link JdkErrorRowTest}, run under them): {@code build-logic}'s
 * {@code JavaModulePlugin} adds {@code -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData}; Gradle's test worker adds
 * {@code -Xmx512m -Dfile.encoding=UTF-8 -Duser.country=US -Duser.language=en -Duser.variant -ea} and
 * {@code -Dorg.gradle.internal.worker.tmpdir=…}; this module's {@code build.gradle.kts} adds {@code -Dachates.closure.listing=…}. Each is on
 * the list itself, with no module option: {@link #theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre} asserts exactly that.
 */
@Tag("fast")
class RendererArgumentsTest {
    @TempDir static Path tmp;

    private static final String EXPORT = "--add-exports=java.base/sun.security.util=ALL-UNNAMED";
    private static final String OPEN = "--add-opens=java.base/sun.security.util=ALL-UNNAMED";

    private static String patchModule() throws Exception {
        Path dir = Files.createDirectories(tmp.resolve("patch"));
        return "--patch-module=jdk.unsupported=" + dir;
    }

    // ---- the function, on this Gradle test JVM and on forms ----

    @Test void theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre() {
        List<String> arguments = ManagementFactory.getRuntimeMXBean().getInputArguments();
        assertTrue(arguments.size() >= 8, "a test JVM with its arguments: " + arguments);
        assertTrue(arguments.contains("-XX:+UseSerialGC") && arguments.stream().anyMatch(a -> a.startsWith("-Dachates.closure.listing=")), arguments.toString());
        for (String argument : arguments) assertTrue(RendererArguments.permitted(argument), "on the list: " + argument);
        assertNull(RendererArguments.refused(arguments), arguments.toString());
        assertDoesNotThrow(RendererArguments::require);
    }

    @Test void theListHasTheLiftersForm() {
        for (String argument : List.of("-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData", "-ea", "-da", "-Xint",
                "-Xmx512m", "-Xms64M", "-Xss8m", "-Xmx1073741824", "-XX:ActiveProcessorCount=1", "-XX:ActiveProcessorCount=12",
                "-Dfile.encoding=UTF-8", "-Duser.country=US", "-Duser.language=en", "-Duser.variant", "-Duser.variant=",
                "-Dorg.gradle.internal.worker.tmpdir=/x/y", "-Dachates.closure.listing=/x/listing.txt",
                "-Xlog:class+load=info:file=/tmp/a/classes-%p.log:uptime,level,tags:filecount=0")) {
            assertTrue(RendererArguments.permitted(argument), argument);
            assertNull(RendererArguments.refused(List.of(argument)), argument);
        }
    }

    /** Forms the function does not know, one family each: every one is refused because it is not on the list, never because it is named. */
    @Test void anyOtherArgumentIsRefusedAndNamed() throws Exception {
        List<String> others = new ArrayList<>(List.of(EXPORT, OPEN, patchModule(),
                "--add-exports=java.base/sun.nio.ch=ALL-UNNAMED", "--add-opens=java.base/java.lang=ALL-UNNAMED", "--add-reads=java.base=ALL-UNNAMED",
                "--upgrade-module-path=/x", "--module-path=/x", "--enable-preview", "--illegal-access=permit",
                "-Xbootclasspath/a:/x.jar", "-Xbootclasspath:/x.jar", "-javaagent:/x.jar", "-agentlib:jdwp=transport=dt_socket",
                "-agentpath:/x.so", "-Xverify:none", "-XX:-BytecodeVerificationRemote", "-XX:+UnlockDiagnosticVMOptions",
                "-XX:+UnlockExperimentalVMOptions", "-Xshare:off", "-Xdebug", "-Xcomp", "-XX:+UseParallelGC", "-XX:TieredStopAtLevel=4",
                "-Djdk.module.addmods.0=jdk.jcmd", "-Djdk.module.limitmods=java.se", "-Djava.class.path=/x", "-Dsun.reflect.noInflation=true",
                "-Djdk.internal.lambda.disableEagerInitialization=true", "-Dfoo", "-Dfoo=bar", "-Dachates.closure.listing", "-D=x",
                "-Xmx", "-Xmx0", "-Xmx0m", "-Xss", "-Xms-1", "-XX:ActiveProcessorCount=0", "-XX:ActiveProcessorCount=", "-Dfile.encoding=UTF-16",
                "-Duser.language=fr", "-Xlog:class+load=info", "-Xlog:all=debug:file=/tmp/x.log", "@/x/argfile", "--add-modules", "--limit-modules",
                "--add-modules=", "--limit-modules=", "--add-module=jdk.jcmd", "-add-modules=jdk.jcmd", "--add-modules=-jdk.jcmd", "--add-modules=a b",
                "--limit-modules=java.se --add-exports=java.base/sun.security.util=ALL-UNNAMED", "--list-modules", "-m", "-p", "-XX:Flags=.hotspotrc",
                "-XX:VMOptionsFile=/x", "+UseSerialGC", "", " "));
        for (String other : others) {
            assertFalse(RendererArguments.permitted(other), other);
            assertEquals(other, RendererArguments.refused(List.of("-ea", other, "-XX:+UseSerialGC")), "refused and named: '" + other + "'");
        }
    }

    @Test void theFirstArgumentOffTheListIsTheOneNamed() throws Exception {
        assertEquals(OPEN, RendererArguments.refused(List.of("-ea", "--add-modules=jdk.jcmd", OPEN, EXPORT, "-Xmx64m")));
        assertEquals(EXPORT, RendererArguments.refused(List.of("--add-modules", "jdk.jcmd", EXPORT)));
        assertEquals("--limit-modules", RendererArguments.refused(List.of("-ea", "--limit-modules")));
        assertEquals("--limit-modules", RendererArguments.refused(List.of("--limit-modules", "--add-modules=java.se")));
        assertNull(RendererArguments.refused(List.of()));
    }

    @Test void theTwoModuleOptionsAreAdmittedInEverySpellingTheJvmAccepts() {
        for (String argument : List.of("--add-modules=jdk.jcmd", "--add-modules=ALL-SYSTEM", "--add-modules=ALL-MODULE-PATH",
                "--add-modules=ALL-DEFAULT", "--add-modules=jdk.jcmd,jdk.jdi", "--add-modules=no.such.module",
                "--limit-modules=java.se", "--limit-modules=java.base", "--limit-modules=java.base,java.logging")) {
            assertNull(RendererArguments.refused(List.of(argument)), argument);
        }
        // The launcher's other spelling, `--add-modules X`, reaches the JVM (and getInputArguments) as `--add-modules=X`; a list that still
        // holds the pair is read the same.
        assertNull(RendererArguments.refused(List.of("--add-modules", "jdk.jcmd")));
        assertNull(RendererArguments.refused(List.of("--add-modules", "ALL-SYSTEM", "-ea", "--limit-modules", "java.se")));
        assertNull(RendererArguments.refused(List.of("-ea", "--add-modules=jdk.jcmd", "--limit-modules=java.se")));
    }

    /**
     * The list is the lifter's, written again (the lifter's method is package-private in a trusted module). Nothing may be on it that the
     * lifter refuses, apart from the one property that this module's tests pass; so the two cannot drift apart in the unsafe direction.
     */
    @Test void nothingIsOnTheListThatTheLifterRefusesApartFromTheClosureListingProperty() throws Exception {
        Method lifters = Class.forName("achates.lift.ConstantExtraction").getDeclaredMethod("permitted", String.class);
        lifters.setAccessible(true);
        List<String> mine = new ArrayList<>(RendererArguments.EXACT);
        for (String property : RendererArguments.PROPERTIES) mine.add("-D" + property + "=/x");
        mine.addAll(List.of("-Xmx512m", "-Xms8k", "-Xss8m", "-XX:ActiveProcessorCount=2", "-Xlog:class+load=info:file=/tmp/a/c-%p.log:uptime,level,tags:filecount=0"));
        int apart = 0;
        for (String argument : mine) {
            boolean theirs = (Boolean) lifters.invoke(null, argument);
            if (argument.startsWith("-Dachates.closure.listing=")) {
                assertFalse(theirs, "the one property the lifter does not know");
                apart++;
            } else {
                assertTrue(theirs, "the lifter permits " + argument);
            }
            assertTrue(RendererArguments.permitted(argument), argument);
        }
        assertEquals(1, apart);
        // And the other way on the near misses of each pattern: the two agree on every argument of the table below.
        for (String argument : List.of("-Xmx0", "-Xmx0m", "-Xmx", "-Xss0", "-Xss1x", "-XX:ActiveProcessorCount=0", "-XX:ActiveProcessorCount=1x",
                "-Xlog:class+load=info:file=/tmp/a/c.log:uptime,level,tags", "-Xlog:class+load=info:file=tmp/c.log:uptime,level,tags:filecount=0",
                "-Dfile.encoding=UTF-16", "-Duser.language=fr", "-Duser.variant=x", "-Dachates.spec", "-Dachates.spec=", "-D=x", "-Dinputs=1", "-Dfoo=1",
                "-Djdk.module.addmods.0=jdk.jcmd", EXPORT, OPEN, "--add-modules=jdk.jcmd")) {
            boolean theirs = (Boolean) lifters.invoke(null, argument);
            assertEquals(theirs, RendererArguments.permitted(argument), argument);
        }
    }

    // ---- the render, in child JVMs ----

    private record Run(int exit, String out, String err) {
        String first() { return out.lines().findFirst().orElse(""); }
        String listing() { return out.substring(out.indexOf('\n') + 1); }
    }

    private static int count;

    private static Run child(List<String> jvmArgs, Map<String, String> env, String... probe) throws Exception {
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC"));
        command.addAll(jvmArgs);
        command.addAll(List.of("-cp", System.getProperty("java.class.path"), RenderProbe.class.getName()));
        command.addAll(List.of(probe));
        Path out = Files.createTempFile(tmp, "render" + count++, ".out");
        Path err = Files.createTempFile(tmp, "render" + count++, ".err");
        ProcessBuilder builder = new ProcessBuilder(command).redirectOutput(out.toFile()).redirectError(err.toFile());
        // Nothing from the test's own environment may add an argument: the child has exactly the ones the test gives it.
        builder.environment().keySet().removeAll(Set.of("JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS"));
        builder.environment().putAll(env);
        Process process = builder.start();
        try {
            assertTrue(process.waitFor(120, TimeUnit.SECONDS), "render did not finish under " + command);
        } finally {
            if (process.isAlive()) {
                process.descendants().forEach(ProcessHandle::destroyForcibly);
                process.destroyForcibly();
            }
        }
        return new Run(process.exitValue(), Files.readString(out, StandardCharsets.UTF_8), Files.readString(err, StandardCharsets.UTF_8));
    }

    private static Run child(List<String> jvmArgs, String... probe) throws Exception { return child(jvmArgs, Map.of(), probe); }

    private static String jar() throws Exception { return LibraryRootsTest.pinnedJar().toString(); }

    private static void stopsNaming(Run run, String argument) {
        assertEquals(0, run.exit(), run.err());
        assertTrue(run.first().startsWith("stop jdk-closure renders only in a JVM whose input arguments are all on its allow-list; this JVM was started with "
                + argument + ", which is not"), run.first() + "\n" + run.err());
        assertEquals("", run.listing(), "no listing after a stop");
    }

    /** Round 3's three renderer options: each admitted row 46 in round 3, each stops now, in a real link of the jar's class. */
    @Test void round3sThreeRendererOptionsEachStopTheRenderNamingThem() throws Exception {
        for (String option : List.of(EXPORT, OPEN, patchModule())) stopsNaming(child(List.of(option), "row46", jar()), option);
    }

    @Test void theJarLinkerAloneStopsToo() throws Exception {
        stopsNaming(child(List.of(EXPORT), "link", jar(), "kotlin/UnsignedKt"), EXPORT);
        assertEquals("ok", child(List.of("--add-modules=jdk.jcmd"), "link", jar(), "kotlin/UnsignedKt").first());
    }

    @Test void theRenderItselfStopsBeforeAnyLinkIsAsked() throws Exception {
        // No jar and no link: the synthetic image's render is the gate alone.
        assertEquals("ok", child(List.of(), "synthetic").first());
        stopsNaming(child(List.of(OPEN), "synthetic"), OPEN);
        stopsNaming(child(List.of("-Djdk.module.addmods.0=jdk.jcmd"), "synthetic"), "-Djdk.module.addmods.0=jdk.jcmd");
        stopsNaming(child(List.of("-Xbootclasspath/a:" + tmp), "synthetic"), "-Xbootclasspath/a:" + tmp);
    }

    @Test void aJvmThatCannotSayWhatItWasStartedWithStops() throws Exception {
        // --limit-modules=java.base leaves out java.management, the lifter's own reader of the arguments: a stop, not a guess.
        Run run = child(List.of("--limit-modules=java.base"), "synthetic");
        assertEquals(0, run.exit(), run.err());
        assertTrue(run.first().startsWith("stop jdk-closure renders only in a JVM whose input arguments it can read and find allowed; this JVM's could not be read: "), run.first());
    }

    @Test void theArgumentsOfEverySourceAreRead() throws Exception {
        // The JVM reports an argfile's lines, JAVA_TOOL_OPTIONS, JDK_JAVA_OPTIONS and _JAVA_OPTIONS as its own arguments.
        Path argfile = tmp.resolve("args.txt");
        Files.writeString(argfile, "-ea\n" + OPEN + "\n");
        stopsNaming(child(List.of("@" + argfile), "synthetic"), OPEN);
        stopsNaming(child(List.of(), Map.of("JAVA_TOOL_OPTIONS", "--add-modules=jdk.jcmd -Xmx64m " + EXPORT + " " + OPEN), "synthetic"), EXPORT);
        stopsNaming(child(List.of(), Map.of("JDK_JAVA_OPTIONS", OPEN), "synthetic"), OPEN);
        stopsNaming(child(List.of(), Map.of("_JAVA_OPTIONS", patchModule()), "synthetic"), patchModule());
        // And the same sources, with only arguments of the list and the module options, render.
        Files.writeString(argfile, "-ea\n--add-modules\nALL-SYSTEM\n-Xmx128m\n");
        assertEquals("ok", child(List.of("@" + argfile), "synthetic").first());
        assertEquals("ok", child(List.of(), Map.of("JAVA_TOOL_OPTIONS", "--add-modules=jdk.jcmd -Xmx128m"), "synthetic").first());
        assertEquals("ok", child(List.of(), Map.of("JDK_JAVA_OPTIONS", "--limit-modules java.se"), "synthetic").first());
        assertEquals("ok", child(List.of(), Map.of("_JAVA_OPTIONS", "-Xss8m -XX:-UsePerfData"), "synthetic").first());
    }

    @Test void anArgumentOnTheListAndEachSpellingOfTheTwoModuleOptionsRenderAsBefore() throws Exception {
        // The listing is the default renderer's, which is the committed listing's lines but for the environment facts of the pinned JVM.
        Run defaults = child(List.of(), "full", jar());
        assertEquals("ok", defaults.first(), defaults.err());
        assertEquals(0, defaults.exit(), defaults.err());
        List<String> committed = Files.readAllLines(Path.of(System.getProperty("achates.closure.listing")), StandardCharsets.UTF_8);
        List<String> fresh = defaults.listing().lines().toList();
        assertEquals(environmentFree(committed), environmentFree(fresh));
        assertEquals(49, fresh.stream().filter(l -> l.startsWith("root ")).count());
        assertEquals(43, fresh.stream().filter(l -> l.matches("verdict [0-9]+ admitted")).count());
        // Each of the three options of the task, and an argument of the list among the JVM's own: the same bytes.
        for (List<String> arguments : List.of(List.of("--add-modules=jdk.jcmd"), List.of("--add-modules=ALL-SYSTEM"),
                List.of("--limit-modules=java.se"), List.of("-Xss8m", "-Xmx768m", "-XX:-UsePerfData", "-ea", "-Dfile.encoding=UTF-8"))) {
            Run run = child(arguments, "full", jar());
            assertEquals("ok", run.first(), arguments + ": " + run.err());
            assertEquals(defaults.listing(), run.listing(), "the listing under " + arguments);
        }
    }

    @Test void theLaunchersTwoTokenSpellingOfTheModuleOptionsRendersToo() throws Exception {
        // `--add-modules X` as two command-line tokens; the JVM sees `--add-modules=X`.
        for (List<String> arguments : List.of(List.of("--add-modules", "jdk.jcmd"), List.of("--add-modules", "ALL-SYSTEM"),
                List.of("--limit-modules", "java.se"), List.of("--limit-modules=java.se", "-ea"))) {
            Run run = child(arguments, "synthetic");
            assertEquals("ok", run.first(), arguments + ": " + run.err());
            assertTrue(run.listing().contains("verdict 00 admitted"), run.listing());
        }
        // And once through a real link of the jar's class, under the limited layer.
        Run linked = child(List.of("--limit-modules", "java.se"), "row46", jar());
        assertEquals("ok", linked.first(), linked.err());
        assertTrue(linked.listing().contains("verdict 00 admitted"), linked.listing());
    }

    private static List<String> environmentFree(List<String> lines) {
        return lines.stream().filter(l -> !(l.startsWith("jdk ") || l.startsWith("vendor ") || l.startsWith("image-sha256 "))).toList();
    }
}
