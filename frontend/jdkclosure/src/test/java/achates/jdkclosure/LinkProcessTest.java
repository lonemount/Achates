package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.io.File;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.concurrent.TimeUnit;
import java.util.jar.Attributes;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.stream.Collectors;
import java.util.zip.ZipEntry;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;

/**
 * M6-T2d-f1, round 4's F4 (repaired in round 5): the link of G's jar classes runs in a child JVM of the program's run's form, never in the
 * renderer's own, whose configuration has sources that its input arguments do not show.
 *
 * <p><b>The launches.</b> A main jar's manifest ({@code Add-Exports}, {@code Add-Opens}, {@code Launcher-Agent-Class}) is no input
 * argument, and neither is a {@code -jar} hidden in an argfile or behind {@code _JAVA_OPTIONS=-Dsun.java.command=…}. Each is started here
 * with only arguments of the allow-list, so the renderer passes {@link RendererArguments}; the jar it renders is the pinned jar with row 46
 * ({@code kotlin/UnsignedKt.uintCompare(II)I}) calling a jar class whose superclass is {@code sun/security/util/Cache}, a class that
 * {@code java.base} does not export to an unnamed module. The pinned JVM's class-path run throws {@code IllegalAccessError} at that class.
 * {@link RenderProbe}'s {@code both} mode shows both halves in one JVM: the render stops at the link (the child's), and a
 * {@link JarLinker} in the renderer's own JVM, the old place of the link, <i>does</i> link the class under every one of those launches
 * (a test that only saw the stop could not tell a launch that gave the renderer nothing from one the child does not share).
 *
 * <p><b>The child.</b> Its command line, environment and working directory are read from {@code /proc} (Linux, the project's one platform).
 * <b>The failures</b> of a child (does not start, ends before it reports, reports something else, ends abnormally, does not end) are shown
 * with {@link FakeLinkChild}.
 */
@Tag("fast")
class LinkProcessTest {
    @TempDir static Path tmp;

    private static final String SUPER = "sun/security/util/Cache";
    private static final String EXPORT_SUB = "kotlin/review/ExportSub";
    private static int count;

    // ---- the child's form ----

    @Test void theChildsCommandLineIsTheProgramsRunsForm() throws Exception {
        List<String> command = LinkProcess.command("X");
        assertEquals(Path.of(System.getProperty("java.home"), "bin", "java").toString(), command.get(0));
        assertEquals(LinkProcess.JVM_ARGUMENTS, command.subList(1, 1 + LinkProcess.JVM_ARGUMENTS.size()));
        assertEquals(List.of("-cp", "X", LinkChild.class.getName()), command.subList(1 + LinkProcess.JVM_ARGUMENTS.size(), command.size()));
        // A main class on a class path: never -jar, never an argfile, no module option; every argument on the allow-list.
        assertFalse(command.contains("-jar"));
        assertTrue(command.stream().noneMatch(a -> a.startsWith("@") || a.startsWith("--")));
        assertNull(RendererArguments.refused(LinkProcess.JVM_ARGUMENTS), LinkProcess.JVM_ARGUMENTS.toString());
        for (String argument : LinkProcess.JVM_ARGUMENTS) assertTrue(RendererArguments.permitted(argument), argument);
        assertEquals(Set.of("JAVA_TOOL_OPTIONS", "JDK_JAVA_OPTIONS", "_JAVA_OPTIONS"), LinkProcess.OPTION_VARIABLES);
        // The class path is where this JVM read the child's main class and ASM from, and nothing of this JVM's launch.
        List<String> elements = Arrays.asList(LinkProcess.classPath().split(File.pathSeparator));
        assertEquals(2, elements.size(), elements.toString());
        for (String element : elements) assertTrue(Files.exists(Path.of(element)), element);
        assertEquals(Path.of(LinkChild.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString(), elements.get(0));
        assertEquals(Path.of(org.objectweb.asm.ClassReader.class.getProtectionDomain().getCodeSource().getLocation().toURI()).toString(), elements.get(1));
    }

    @Test void theChildThatIsStartedHasThatCommandLineAndAFreshEmptyWorkingDirectory() throws Exception {
        JdkImage image = JdkImage.withKotlin(LibraryRootsTest.pinnedJar());
        try {
            image.linkJarClass("kotlin/UnsignedKt");
            Process child = image.kotlin().linkProcess().process();
            Path proc = Path.of("/proc", Long.toString(child.pid()));
            List<String> command = Arrays.asList(new String(Files.readAllBytes(proc.resolve("cmdline")), StandardCharsets.UTF_8).split("\0"));
            assertEquals(LinkProcess.command(LinkProcess.classPath()), command);
            Path cwd = Files.readSymbolicLink(proc.resolve("cwd"));
            assertNotEquals(Path.of("").toAbsolutePath(), cwd);
            try (var entries = Files.list(cwd)) { assertEquals(List.of(), entries.toList(), "an empty working directory: " + cwd); }
            Path directory = cwd;
            image.endLinks();
            assertFalse(child.isAlive());
            assertFalse(Files.exists(directory), "the working directory is removed with the child");
        } finally {
            image.endLinks();
        }
    }

    /** The environment is the renderer's but for the variables a JVM or its launcher reads for options; the command line is the same from any launch. */
    @Test void theChildsEnvironmentLacksTheOptionVariablesWhateverTheLaunchWas() throws Exception {
        Path main = mainJar("inspect-main", Map.of("Add-Exports", "java.base/sun.security.util"), false);
        Path argfile = tmp.resolve("inspect-args");
        Files.writeString(argfile, "-jar\n" + main + "\n");
        Run run = java(List.of("-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "@" + argfile),
                Map.of("JAVA_TOOL_OPTIONS", "-Xss8m", "JDK_JAVA_OPTIONS", "-Xss8m", "_JAVA_OPTIONS", "-Xss8m"),
                "inspect", LibraryRootsTest.pinnedJar().toString(), "kotlin/UnsignedKt");
        assertEquals(0, run.exit(), run.err());
        assertEquals("ok", run.lines().get(0), run.out() + run.err());
        Map<String, String> facts = new TreeMap<>();
        for (String line : run.lines().subList(1, run.lines().size())) facts.put(line.substring(0, line.indexOf(' ')), line.substring(line.indexOf(' ') + 1));
        // The renderer had the three (so the launcher and the JVM were reading them), the child has none, and still has the rest.
        assertEquals("JAVA_TOOL_OPTIONS,JDK_JAVA_OPTIONS,_JAVA_OPTIONS", facts.get("own-option-variables"));
        assertEquals("", facts.get("child-option-variables"));
        assertEquals("true", facts.get("child-has-path"));
        assertEquals("0", facts.get("cwd-entries"));
        assertEquals("false", facts.get("cwd-is-ours"));
        // The renderer was launched with -jar behind an argfile; the child's command line is a main class on a class path.
        String command = facts.get("command");
        assertEquals(String.join(" ", LinkProcess.command(LinkProcess.classPath())), command);
        assertFalse(command.contains("-jar") || command.contains("@"), command);
    }

    // ---- the launches of section 8 ----

    private record Run(int exit, String out, String err) {
        List<String> lines() { return out.lines().toList(); }
    }

    private static Run java(List<String> jvmArguments, Map<String, String> environment, String... program) throws Exception {
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString()));
        command.addAll(jvmArguments);
        command.addAll(List.of(program));
        Path out = Files.createTempFile(tmp, "launch" + count++, ".out");
        Path err = Files.createTempFile(tmp, "launch" + count++, ".err");
        ProcessBuilder builder = new ProcessBuilder(command).redirectOutput(out.toFile()).redirectError(err.toFile());
        builder.environment().keySet().removeAll(Set.of("JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS"));
        builder.environment().putAll(environment);
        Process process = builder.start();
        try {
            assertTrue(process.waitFor(180, TimeUnit.SECONDS), "did not finish: " + command);
        } finally {
            if (process.isAlive()) {
                process.descendants().forEach(ProcessHandle::destroyForcibly);
                process.destroyForcibly();
            }
        }
        return new Run(process.exitValue(), Files.readString(out, StandardCharsets.UTF_8), Files.readString(err, StandardCharsets.UTF_8));
    }

    private static final List<String> ALLOWED = List.of("-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC", "-XX:-UsePerfData");

    private static Path plant;

    /** The pinned jar with row 46 calling {@code kotlin/review/ExportSub.m()V}, a jar class that extends a class its module does not export. */
    private static synchronized Path plant() throws Exception {
        if (plant == null) {
            Map<String, byte[]> entries = LibraryRootsTest.pinnedEntries();
            entries.put("kotlin/UnsignedKt.class", LibraryRootsTest.edit(entries.get("kotlin/UnsignedKt.class"), node -> {
                MethodNode m = node.methods.stream().filter(x -> x.name.equals("uintCompare") && x.desc.equals("(II)I")).findFirst().orElseThrow();
                m.instructions.insert(new MethodInsnNode(Opcodes.INVOKESTATIC, EXPORT_SUB, "m", "()V", false)); // stack-neutral: the frames hold
            }));
            ClassWriter w = new ClassWriter(0);
            w.visit(Opcodes.V1_8, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER | Opcodes.ACC_ABSTRACT, EXPORT_SUB, null, SUPER, null);
            MethodVisitor mv = w.visitMethod(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
            mv.visitCode();
            mv.visitInsn(Opcodes.RETURN);
            mv.visitMaxs(0, 0);
            mv.visitEnd();
            w.visitEnd();
            entries.put(EXPORT_SUB + ".class", w.toByteArray());
            plant = LibraryRootsTest.writeJar(tmp, "plant-export.jar", entries);
        }
        return plant;
    }

    /** A main jar for {@link RenderProbe}: Main-Class, Class-Path (file URIs of this JVM's class path), the attributes and, if asked, the agent. */
    private static Path mainJar(String name, Map<String, String> attributes, boolean agent) throws Exception {
        Manifest manifest = new Manifest();
        Attributes a = manifest.getMainAttributes();
        a.put(Attributes.Name.MANIFEST_VERSION, "1.0");
        a.put(Attributes.Name.MAIN_CLASS, RenderProbe.class.getName());
        a.put(Attributes.Name.CLASS_PATH, Arrays.stream(System.getProperty("java.class.path").split(File.pathSeparator))
                .map(e -> Path.of(e).toAbsolutePath().toUri().toString()).collect(Collectors.joining(" ")));
        new TreeMap<>(attributes).forEach(a::putValue);
        Path out = tmp.resolve(name + ".jar");
        try (JarOutputStream jar = new JarOutputStream(Files.newOutputStream(out), manifest)) {
            if (agent) {
                jar.putNextEntry(new ZipEntry("achates/jdkclosure/ExportAgent.class"));
                try (var input = ExportAgent.class.getResourceAsStream("ExportAgent.class")) { jar.write(input.readAllBytes()); }
                jar.closeEntry();
            }
        }
        return out;
    }

    private static final String RENDER_STOP = "stop pinned JVM cannot derive or link jar class: " + EXPORT_SUB + " <- java.lang.IllegalAccessError: ";

    /** The render stops at the link of the plant's class, whatever the launch; {@code inProcess} is what a link in the renderer's own JVM decides. */
    private static void assertStopsAtTheLink(Run run, boolean rendererCouldLinkIt, String launch) {
        assertEquals(0, run.exit(), launch + ": " + run.err());
        List<String> lines = run.lines();
        assertEquals(2, lines.size(), launch + ": " + run.out() + run.err());
        assertTrue(lines.get(0).startsWith(RENDER_STOP) && lines.get(0).contains("sun.security.util"), launch + ": " + lines.get(0));
        if (rendererCouldLinkIt) {
            assertEquals("in-process: ok", lines.get(1), launch + ": this launch gave the renderer's own JVM the export, so a link there would have admitted row 46");
        } else {
            assertTrue(lines.get(1).startsWith("in-process: " + RENDER_STOP), launch + ": " + lines.get(1));
        }
    }

    /** The class-path run (the pinned JVM's own form) and a main jar that adds nothing: both the render and an in-process link stop. */
    @Test void theClassPathRunAndAPlainMainJarStopAtTheLinkInBothPlaces() throws Exception {
        List<String> jvm = new ArrayList<>(ALLOWED);
        jvm.addAll(List.of("-cp", System.getProperty("java.class.path"), RenderProbe.class.getName()));
        assertStopsAtTheLink(java(jvm, Map.of(), "both", plant().toString()), false, "a main class on a class path");
        List<String> plain = new ArrayList<>(ALLOWED);
        plain.addAll(List.of("-jar", mainJar("plain-main", Map.of(), false).toString()));
        assertStopsAtTheLink(java(plain, Map.of(), "both", plant().toString()), false, "a main jar whose manifest has Main-Class and Class-Path only");
    }

    @Test void aMainJarsAddExportsAddOpensAndLauncherAgentClassStopAtTheLinkAsTheClassPathRunDoes() throws Exception {
        record Launch(String what, Map<String, String> manifest, boolean agent) {}
        for (Launch launch : List.of(
                new Launch("a main jar whose manifest has Add-Exports: java.base/sun.security.util", Map.of("Add-Exports", "java.base/sun.security.util"), false),
                new Launch("a main jar whose manifest has Add-Opens: java.base/sun.security.util", Map.of("Add-Opens", "java.base/sun.security.util"), false),
                new Launch("a main jar whose manifest has Launcher-Agent-Class (ExportAgent: exports to the loader's unnamed module when it defines a class)",
                        Map.of("Launcher-Agent-Class", ExportAgent.class.getName()), true))) {
            List<String> jvm = new ArrayList<>(ALLOWED);
            jvm.addAll(List.of("-jar", mainJar("main-" + count++, launch.manifest(), launch.agent()).toString()));
            assertStopsAtTheLink(java(jvm, Map.of(), "both", plant().toString()), true, launch.what());
        }
    }

    @Test void theAddExportsMainJarGivenInAnArgfileOrBehindJavaOptionsStopsAtTheLinkToo() throws Exception {
        Path main = mainJar("hidden-main", Map.of("Add-Exports", "java.base/sun.security.util"), false);
        // -jar inside an argfile: the process's command line then shows @<file>, not -jar.
        Path argfile = tmp.resolve("hidden-args");
        Files.writeString(argfile, "-jar\n" + main + "\n");
        List<String> viaArgfile = new ArrayList<>(ALLOWED);
        viaArgfile.add("@" + argfile);
        assertStopsAtTheLink(java(viaArgfile, Map.of(), "both", plant().toString()), true, "the Add-Exports main jar, -jar given in an argfile");
        // _JAVA_OPTIONS=-Dsun.java.command=<a main class>: the JVM leaves that property out of its input arguments and then names a main class
        // while java.class.path is the main jar.
        List<String> viaProperty = new ArrayList<>(ALLOWED);
        viaProperty.addAll(List.of("-jar", main.toString()));
        assertStopsAtTheLink(java(viaProperty, Map.of("_JAVA_OPTIONS", "-Dsun.java.command=" + RenderProbe.class.getName()), "both", plant().toString()),
                true, "the Add-Exports main jar, _JAVA_OPTIONS=-Dsun.java.command=" + RenderProbe.class.getName());
    }

    // ---- one child for the links of a render, and the render ends it ----

    private static Set<Long> linkChildren() {
        return ProcessHandle.current().descendants()
                .filter(h -> h.info().arguments().map(a -> Arrays.asList(a).contains(LinkChild.class.getName())).orElse(false))
                .map(ProcessHandle::pid).collect(Collectors.toSet());
    }

    @Test void oneChildServesTheLinksOfAnImageAndAFailedLinkIsTheChildsOwn() throws Exception {
        Set<Long> before = linkChildren();
        JdkImage image = JdkImage.withKotlin(LibraryRootsTest.pinnedJar());
        try {
            image.linkJarClass("kotlin/UnsignedKt");
            LinkProcess links = image.kotlin().linkProcess();
            Process child = links.process();
            assertTrue(child.isAlive());
            assertEquals(1, linkChildren().size() - before.size());
            image.linkJarClass("kotlin/UInt");
            image.linkJarClass("kotlin/UInt");
            assertSame(child, links.process(), "the same child serves the next link");
            // A class that is not in the jar: the child's ClassNotFoundException, rebuilt here, and the child serves on.
            IOException missing = assertThrows(IOException.class, () -> links.link("kotlin/NoSuchClass"));
            assertEquals("pinned JVM cannot derive or link jar class: kotlin/NoSuchClass", missing.getMessage());
            assertInstanceOf(ClassNotFoundException.class, missing.getCause());
            assertTrue(child.isAlive());
            image.linkJarClass("kotlin/ULong");
            image.endLinks();
            assertFalse(child.isAlive());
            assertNull(links.process());
            assertEquals(before, linkChildren());
            // A closed image starts another child at its next link.
            image.linkJarClass("kotlin/UnsignedKt");
            image.linkJarClass("kotlin/UByte");
            assertNotSame(child, links.process());
            assertTrue(links.process().isAlive());
        } finally {
            image.endLinks();
        }
        assertEquals(before, linkChildren());
        image.endLinks(); // a child never started, or already ended, needs nothing
    }

    @Test void aRenderEndsItsChildWhetherItFinishesOrStops() throws Exception {
        Set<Long> before = linkChildren();
        MethodId row46 = new MethodId("kotlin/UnsignedKt", "uintCompare", "(II)I");
        byte[] listing = new ClosureListing(JdkImage.withKotlin(LibraryRootsTest.pinnedJar())).render(List.of(row46));
        assertTrue(new String(listing, StandardCharsets.UTF_8).contains("verdict 00 admitted"));
        assertEquals(before, linkChildren(), "the render ended its child");
        // The plant: row 46's first call is a jar class that cannot be linked. The render stops with the child's error as the cause, and ends the child.
        IOException stop = assertThrows(IOException.class, () -> new ClosureListing(JdkImage.withKotlin(plant())).render(List.of(row46)));
        assertEquals("pinned JVM cannot derive or link jar class: " + EXPORT_SUB, stop.getMessage());
        IllegalAccessError cause = assertInstanceOf(IllegalAccessError.class, stop.getCause());
        assertTrue(cause.getMessage().contains("sun.security.util"), cause.getMessage());
        assertEquals(before, linkChildren(), "the stopped render ended its child too");
    }

    // ---- a child that does not do what it should ----

    private static final String JAVA = Path.of(System.getProperty("java.home"), "bin", "java").toString();

    private static LinkProcess fake(String mode, int waitSeconds, int entryBytes) {
        return new LinkProcess(Map.of("a/B", new byte[entryBytes], "a/C", new byte[3]), () -> List.of(JAVA, "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC",
                "-XX:-UsePerfData", "-cp", System.getProperty("java.class.path"), FakeLinkChild.class.getName(), mode), waitSeconds);
    }

    private static LinkProcess fake(String mode) { return fake(mode, 10, 3); }

    @Test void aChildThatDoesNotStartStopsTheRender() {
        LinkProcess links = new LinkProcess(Map.of("a/B", new byte[3]), () -> List.of("/nonexistent/achates/java"), 10);
        IOException stop = assertThrows(IOException.class, () -> links.link("a/B"));
        assertTrue(stop.getMessage().startsWith("the JVM that links the jar's classes did not start: "), stop.getMessage());
        assertNull(links.process());
    }

    @Test void aChildThatEndsBeforeItReportsStopsTheRenderNamingItsStatusAndItsStandardError() throws Exception {
        // Small entries fit the pipe, so the request is written and the output ends; large ones do not, so the write itself fails.
        for (int bytes : new int[] {3, 1 << 20}) {
            LinkProcess links = fake("exit-at-once", 10, bytes);
            IOException stop = assertThrows(IOException.class, () -> links.link("a/B"));
            assertTrue(stop.getMessage().startsWith("the JVM that links the jar's classes "), stop.getMessage());
            assertTrue(stop.getMessage().contains("(exit 7)") && stop.getMessage().contains(": boom"), stop.getMessage());
            assertNull(links.process(), "the lost child is forgotten");
        }
        LinkProcess links = fake("no-reply");
        IOException stop = assertThrows(IOException.class, () -> links.link("a/B"));
        assertEquals("the JVM that links the jar's classes reported no outcome for a/B (exit 0)", stop.getMessage());
    }

    @Test void aReplyThatIsNeitherOkNorFailStopsTheRender() {
        LinkProcess links = fake("garbage");
        IOException stop = assertThrows(IOException.class, () -> links.link("a/B"));
        assertTrue(stop.getMessage().contains("sent a reply that is neither ok nor fail for a/B: maybe"), stop.getMessage());
        assertNull(links.process());
    }

    @Test void linesThatAreNoRepliesAreSkippedAndEachReplyIsTheSequenceNumbersOwn() throws Exception {
        LinkProcess links = fake("noise");
        links.link("a/B");
        links.link("a/C");
        links.link("a/B"); // already linked: not asked again
        links.close();
    }

    @Test void aFailedLinkIsTheChildsIoExceptionWithItsCauseRebuilt() throws Exception {
        LinkProcess strange = fake("fail-strange");
        IOException stop = assertThrows(IOException.class, () -> strange.link("a/B"));
        assertEquals("could not link", stop.getMessage());
        assertEquals(LinkageError.class, stop.getCause().getClass());
        assertEquals("com.example.Strange: its message", stop.getCause().getMessage());
        Process child = strange.process();
        assertTrue(child.isAlive(), "a failed link leaves the child serving");
        strange.close();
        IOException verify = assertThrows(IOException.class, () -> fake("fail-verify").link("a/B"));
        assertEquals(VerifyError.class, verify.getCause().getClass());
        assertEquals("bad body", verify.getCause().getMessage());
        IOException escapes = assertThrows(IOException.class, () -> fake("fail-escapes").link("a/B"));
        assertEquals("a\tb\nc\\d\re", escapes.getMessage());
        assertEquals(IllegalAccessError.class, escapes.getCause().getClass());
        assertEquals("x\ty", escapes.getCause().getMessage());
    }

    @Test void aChildThatEndsAbnormallyWhenClosedStopsTheRender() throws Exception {
        LinkProcess links = fake("bad-exit");
        links.link("a/B");
        IOException stop = assertThrows(IOException.class, links::close);
        assertTrue(stop.getMessage().startsWith("the JVM that links the jar's classes ended abnormally (exit 3)"), stop.getMessage());
        assertNull(links.process());
    }

    @Test void aChildThatDoesNotEndWhenClosedIsDestroyedAndStopsTheRender() throws Exception {
        LinkProcess links = fake("hang", 1, 3);
        links.link("a/B");
        Process child = links.process();
        IOException stop = assertThrows(IOException.class, links::close);
        assertTrue(stop.getMessage().contains("it did not end within 1 s of its input closing"), stop.getMessage());
        assertFalse(child.isAlive());
    }

    @Test void theLinkChildEscapesAreInverses() {
        for (String field : List.of("", "plain", "a\tb", "line\nline", "cr\r", "back\\slash", "\\t literally", "\\\\n", "mix \t\n\r\\ end", "ünï ☃")) {
            String escaped = LinkChild.escape(field);
            assertTrue(escaped.indexOf('\t') < 0 && escaped.indexOf('\n') < 0 && escaped.indexOf('\r') < 0, escaped);
            assertEquals(field, LinkChild.unescape(escaped), field);
        }
    }

}
