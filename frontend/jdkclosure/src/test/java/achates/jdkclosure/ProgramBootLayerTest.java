package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import java.io.IOException;
import java.lang.module.Configuration;
import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReader;
import java.lang.module.ModuleReference;
import java.lang.module.ResolvedModule;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashMap;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.concurrent.TimeUnit;
import java.util.function.Function;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.Type;
import org.objectweb.asm.tree.AbstractInsnNode;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.InsnList;
import org.objectweb.asm.tree.InsnNode;
import org.objectweb.asm.tree.MethodInsnNode;
import org.objectweb.asm.tree.MethodNode;
import org.objectweb.asm.tree.VarInsnNode;

/**
 * M6-T2d-f1, round 2's F2 (O4 and O5 with it): every reader of "the boot layer" in the listing reads the program's default layer,
 * computed from the image alone ({@link ProgramBootLayer}), never the renderer's own {@code ModuleLayer.boot()}, which a module option
 * in {@code JAVA_OPTS} or {@code ACHATES_OPTS} changes.
 *
 * <p>Child JVMs ({@link BootLayerProbe}) run under no option and under {@code --add-modules=jdk.jcmd}, {@code --add-modules=ALL-SYSTEM}
 * and {@code --limit-modules=java.se}. The names are derived from the running image by the rules' own forms (a module outside the
 * default layer, a module of it that {@code java.se} leaves out), never listed; the three options are the ones named by the task.
 */
@Tag("fast")
class ProgramBootLayerTest {
    @TempDir static Path jars;

    private static final List<String> OPTIONS = List.of("", "--add-modules=jdk.jcmd", "--add-modules=ALL-SYSTEM", "--limit-modules=java.se");
    private static final String ROW46_OWNER = "kotlin/UnsignedKt";
    private static final String FRESH_PACKAGE = "p";

    // ---- names derived from the image ----

    private static ModuleReference module(String name) { return ModuleFinder.ofSystem().find(name).orElseThrow(); }

    /** The modules that {@code --limit-modules=java.se} observes: java.se and what it requires. */
    private static Set<String> javaSe() {
        return Configuration.empty().resolve(ModuleFinder.ofSystem(), ModuleFinder.of(), Set.of("java.se")).modules().stream()
                .map(ResolvedModule::name).collect(Collectors.toSet());
    }

    /** Sorted names of the classes of a module in its own packages, outside java/. */
    private static List<String> classNames(ModuleReference ref) throws IOException {
        Set<String> packages = ref.descriptor().packages();
        try (ModuleReader reader = ref.open(); Stream<String> names = reader.list()) {
            return names.filter(n -> n.endsWith(".class") && !n.startsWith("java/") && n.indexOf('/') > 0)
                    .map(n -> n.substring(0, n.length() - ".class".length()))
                    .filter(n -> packages.contains(n.substring(0, n.lastIndexOf('/')).replace('/', '.')))
                    .sorted().toList();
        }
    }

    /** Modules (sorted by name) of the system image that are in the program's default layer or not, as asked. */
    private static List<ModuleReference> systemModules(boolean inLayer) throws IOException {
        ProgramBootLayer layer = ProgramBootLayer.get();
        return ModuleFinder.ofSystem().findAll().stream().filter(r -> layer.hasModule(r.descriptor().name()) == inLayer)
                .sorted(Comparator.comparing(r -> r.descriptor().name())).toList();
    }

    /** The first public static method of no arguments, in a public class of a package that the module exports without qualification. */
    private static Callee firstExportedStatic(List<ModuleReference> candidates) throws IOException {
        for (ModuleReference ref : candidates) {
            Set<String> exported = ref.descriptor().exports().stream().filter(e -> !e.isQualified())
                    .map(e -> e.source()).collect(Collectors.toSet());
            for (String name : classNames(ref)) {
                if (!exported.contains(name.substring(0, name.lastIndexOf('/')).replace('/', '.'))) continue;
                ClassNode node = new ClassNode();
                try (ModuleReader reader = ref.open()) {
                    byte[] raw = reader.read(name + ".class").map(buffer -> {
                        byte[] copy = new byte[buffer.remaining()];
                        buffer.get(copy);
                        return copy;
                    }).orElseThrow();
                    new ClassReader(raw).accept(node, ClassReader.SKIP_CODE | ClassReader.SKIP_DEBUG | ClassReader.SKIP_FRAMES);
                }
                if ((node.access & Opcodes.ACC_PUBLIC) == 0 || (node.access & Opcodes.ACC_INTERFACE) != 0) continue;
                for (MethodNode method : node.methods) {
                    if ((method.access & (Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC)) == (Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC)
                            && method.desc.startsWith("()")) {
                        return new Callee(new MethodId(name, method.name, method.desc), ref.descriptor().name());
                    }
                }
            }
        }
        throw new AssertionError("no such class in " + candidates.stream().map(r -> r.descriptor().name()).toList());
    }

    /** A callee and the module that holds its class. */
    private record Callee(MethodId id, String module) {}

    /** The scenarios' names, derived once. */
    private record Names(String shadow, String bootShadow, String bootShadowModule, String fresh, Callee outsideCallee, Callee insideCallee) {}

    private static Names names;

    private static synchronized Names names() throws IOException {
        if (names != null) return names;
        ProgramBootLayer layer = ProgramBootLayer.get();
        // F1: a class of jdk.jcmd, a module the default layer leaves out (the CLI's --add-modules=jdk.jcmd puts it in the renderer's).
        assertFalse(layer.hasModule("jdk.jcmd"));
        String shadow = classNames(module("jdk.jcmd")).stream().filter(LibraryRootsTest::allows).findFirst().orElseThrow();
        // The default layer's modules that java.se leaves out (a renderer with --limit-modules=java.se does not hold them).
        Set<String> limited = javaSe();
        List<ModuleReference> leftOutByJavaSe = systemModules(true).stream().filter(r -> !limited.contains(r.descriptor().name())).toList();
        assertFalse(leftOutByJavaSe.isEmpty());
        ModuleReference bootModule = null;
        String bootShadow = null;
        for (ModuleReference ref : leftOutByJavaSe) {
            List<String> classes = classNames(ref);
            if (!classes.isEmpty()) { bootModule = ref; bootShadow = classes.getFirst(); break; }
        }
        assertNotNull(bootShadow);
        String fresh = bootShadow.substring(0, bootShadow.lastIndexOf('/')) + "/AchatesFreshO5";
        // O4: a callee in a module the default layer leaves out and the renderer's can hold (--add-modules=ALL-SYSTEM) ...
        Callee outside = firstExportedStatic(systemModules(false));
        // ... and one in a module of the default layer that a renderer with --limit-modules=java.se does not hold.
        Callee inside = firstExportedStatic(leftOutByJavaSe);
        names = new Names(shadow, bootShadow, bootModule.descriptor().name(), fresh, outside, inside);
        return names;
    }

    // ---- the scenarios' jars ----

    /** The pinned jar's row 46 with one call prefixed (its result popped), and these other classes added. */
    private static Path row46Jar(String file, MethodId callee, Map<String, byte[]> added) throws Exception {
        Map<String, byte[]> entries = LibraryRootsTest.pinnedEntries();
        entries.computeIfPresent(ROW46_OWNER + ".class", (n, raw) -> LibraryRootsTest.edit(raw, node -> {
            MethodNode m = node.methods.stream().filter(x -> x.name.equals("uintCompare") && x.desc.equals("(II)I")).findFirst().orElseThrow();
            InsnList prefix = new InsnList();
            prefix.add(LibraryRootsTest.call(Opcodes.INVOKESTATIC, callee.owner(), callee.name(), callee.descriptor()));
            int size = Type.getReturnType(callee.descriptor()).getSize();
            if (size == 1) prefix.add(new InsnNode(Opcodes.POP));
            if (size == 2) prefix.add(new InsnNode(Opcodes.POP2));
            m.instructions.insert(prefix);
        }));
        entries.putAll(added);
        return LibraryRootsTest.writeJar(jars, file, entries);
    }

    private static byte[] withStaticNoop(String name) {
        ClassNode node = LibraryRootsTest.exception(name, "java/lang/Object");
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "()V", null, null);
        m.instructions.add(new InsnNode(Opcodes.RETURN));
        node.methods.add(m);
        return LibraryRootsTest.bytes(node);
    }

    /** {@code Y extends Z}, and {@code X} with {@code static Z m(Y y) { return y; }}: X verifies only if the Y that X's loader reads extends Z. */
    private static Path linkJar(String shadow) throws Exception {
        Map<String, byte[]> entries = LibraryRootsTest.pinnedEntries();
        String z = FRESH_PACKAGE + "/AchatesZ";
        String x = FRESH_PACKAGE + "/AchatesX";
        entries.put(z + ".class", LibraryRootsTest.plainClass(z));
        entries.put(shadow + ".class", LibraryRootsTest.bytes(LibraryRootsTest.exception(shadow, z)));
        ClassNode node = LibraryRootsTest.exception(x, "java/lang/Object");
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "m", "(L" + shadow + ";)L" + z + ";", null, null);
        m.instructions.add(new VarInsnNode(Opcodes.ALOAD, 0));
        m.instructions.add(new InsnNode(Opcodes.ARETURN));
        node.methods.add(m);
        entries.put(x + ".class", LibraryRootsTest.bytes(node));
        return LibraryRootsTest.writeJar(jars, "link.jar", entries);
    }

    // ---- the child JVMs ----

    private record Run(String real, String computed, Map<String, String> outcomes, String error) {
        Set<String> realModules() {
            return real.lines().filter(l -> l.startsWith("module ")).map(l -> l.substring("module ".length())).collect(Collectors.toSet());
        }
    }

    private static final Map<String, Run> RUNS = new HashMap<>();

    private static synchronized Run run(String option) throws Exception {
        Run known = RUNS.get(option);
        if (known != null) return known;
        Names n = names();
        List<String> scenarios = new ArrayList<>();
        scenarios.add("shadow=reach:" + LibraryRootsTest.writeJar(jars, "shadow.jar", withClass(n.shadow(), LibraryRootsTest.modeledClass(n.shadow()))));
        scenarios.add("boot-shadow=reach:" + LibraryRootsTest.writeJar(jars, "boot-shadow.jar",
                withClass(n.bootShadow(), LibraryRootsTest.modeledClass(n.bootShadow()))));
        scenarios.add("fresh=row46:" + row46Jar("fresh.jar", new MethodId(n.fresh(), "m", "()V"), Map.of(n.fresh() + ".class", withStaticNoop(n.fresh()))));
        scenarios.add("outside-callee=row46:" + row46Jar("outside.jar", n.outsideCallee().id(), Map.of()));
        scenarios.add("inside-callee=row46:" + row46Jar("inside.jar", n.insideCallee().id(), Map.of()));
        scenarios.add("link=link:" + linkJar(n.shadow()) + ":" + FRESH_PACKAGE + "/AchatesX");
        List<String> command = new ArrayList<>(List.of(Path.of(System.getProperty("java.home"), "bin/java").toString(),
                "-XX:ActiveProcessorCount=1", "-XX:TieredStopAtLevel=1", "-XX:+UseSerialGC"));
        if (!option.isEmpty()) command.add(option);
        command.addAll(List.of("-cp", System.getProperty("java.class.path"), BootLayerProbe.class.getName()));
        command.addAll(scenarios);
        Path out = Files.createTempFile(jars, "probe", ".out");
        Path err = Files.createTempFile(jars, "probe", ".err");
        ProcessBuilder builder = new ProcessBuilder(command).redirectOutput(out.toFile()).redirectError(err.toFile());
        // A default JVM is one with no module option: nothing from the environment may add one.
        builder.environment().keySet().removeAll(Set.of("JAVA_TOOL_OPTIONS", "_JAVA_OPTIONS", "JDK_JAVA_OPTIONS", "JAVA_OPTS", "ACHATES_OPTS"));
        Process child = builder.start();
        try {
            assertTrue(child.waitFor(120, TimeUnit.SECONDS), "probe did not finish under " + option);
        } finally {
            if (child.isAlive()) {
                child.descendants().forEach(ProcessHandle::destroyForcibly);
                child.destroyForcibly();
            }
        }
        String stderr = Files.readString(err, StandardCharsets.UTF_8);
        assertEquals(0, child.exitValue(), "probe under '" + option + "': " + stderr);
        String text = Files.readString(out, StandardCharsets.UTF_8);
        int computed = text.indexOf("== computed\n"), outcomes = text.indexOf("== outcomes\n");
        assertTrue(text.startsWith("== real\n") && computed > 0 && outcomes > computed, "probe output under '" + option + "': " + stderr);
        Map<String, String> byName = new LinkedHashMap<>();
        for (String line : text.substring(outcomes + "== outcomes\n".length()).split("\n")) {
            int space = line.indexOf(' ');
            byName.put(line.substring(0, space), line.substring(space + 1));
        }
        Run run = new Run(text.substring("== real\n".length(), computed), text.substring(computed + "== computed\n".length(), outcomes), byName, stderr);
        RUNS.put(option, run);
        return run;
    }

    /** The pinned jar's entries and one more class. */
    private static Map<String, byte[]> withClass(String name, byte[] bytes) throws Exception {
        Map<String, byte[]> entries = LibraryRootsTest.pinnedEntries();
        entries.put(name + ".class", bytes);
        return entries;
    }

    private static String label(String option) { return option.isEmpty() ? "no option" : option; }

    private static void assertSameText(String expected, String actual, String what) {
        List<String> a = expected.lines().toList(), b = actual.lines().toList();
        for (int i = 0; i < Math.min(a.size(), b.size()); i++) {
            if (!a.get(i).equals(b.get(i))) fail(what + ": line " + (i + 1) + " differs:\n  want " + a.get(i) + "\n  have " + b.get(i));
        }
        assertEquals(a.size(), b.size(), what + ": line counts");
    }

    // ---- the layer ----

    @Test void theComputedLayerIsWhatADefaultJvmsModuleLayerBootIsOnThisImage() throws Exception {
        Run none = run("");
        assertSameText(none.real(), none.computed(), "the computed layer against a default JVM's ModuleLayer.boot()");
        Set<String> modules = none.realModules();
        assertTrue(modules.contains("java.base") && modules.size() > 20, modules.toString());
        // The default layer is a class-path run's: an incubating module (do not resolve by default) and a module that exports nothing
        // are not in it, whatever this JVM's options.
        assertFalse(modules.contains(names().outsideCallee().module()), names().outsideCallee().module());
        assertFalse(modules.contains("jdk.jcmd"));
    }

    @Test void theComputedLayerIsTheSameWhateverModuleOptionsTheRenderersJvmWasStartedWith() throws Exception {
        String computed = run("").computed();
        for (String option : OPTIONS) assertSameText(computed, run(option).computed(), "the computed layer under " + label(option));
    }

    @Test void theOptionsDoChangeTheRenderersOwnLayerSoTheScenariosAreNotVacuous() throws Exception {
        Names n = names();
        Set<String> none = run("").realModules();
        assertFalse(none.contains("jdk.jcmd") || none.contains(n.outsideCallee().module()));
        assertTrue(run("--add-modules=jdk.jcmd").realModules().contains("jdk.jcmd"));
        Set<String> all = run("--add-modules=ALL-SYSTEM").realModules();
        assertTrue(all.contains("jdk.jcmd") && all.contains(n.outsideCallee().module()), "ALL-SYSTEM");
        Set<String> limited = run("--limit-modules=java.se").realModules();
        assertTrue(limited.contains("java.base") && limited.size() < none.size() && !limited.contains(n.bootShadowModule()) && !limited.contains(n.insideCallee().module()),
                "the module " + n.bootShadowModule() + " is left out by --limit-modules=java.se");
        assertTrue(none.contains(n.bootShadowModule()), n.bootShadowModule() + " is in the default layer");
        assertNotEquals(run("").real(), run("--add-modules=jdk.jcmd").real());
        assertNotEquals(run("").real(), run("--limit-modules=java.se").real());
    }

    // ---- the readers, under each layer ----

    private void sameUnderEveryOption(String scenario, Function<String, Boolean> shape, String what) throws Exception {
        String want = run("").outcomes().get(scenario);
        assertNotNull(want, scenario);
        assertTrue(shape.apply(want), what + ": " + want);
        for (String option : OPTIONS) assertEquals(want, run(option).outcomes().get(scenario), scenario + " under " + label(option));
    }

    @Test void f1sShadowStopsUnderEveryRenderersLayer() throws Exception {
        // F2: the stop reads the program's layer. A renderer that holds jdk.jcmd (or every module) used to read the image's class and go on.
        String shadow = names().shadow();
        sameUnderEveryOption("shadow", s -> s.startsWith("stop jar class that the image's module jdk.jcmd (outside the boot layer) also holds: " + shadow),
                "the stop names the class and its module");
    }

    @Test void aJarCopyOfADefaultLayerClassIsTheImagesUnderEveryRenderersLayer() throws Exception {
        // The reverse: a module of the default layer that a limited renderer lacks. The stop must not fire (the application loader
        // delegates its package to the module), and the roots are the pin's twenty.
        String roots = ModelRoots.reach(LibraryRootsTest.pinnedImage()).stream().map(MethodId::toString).collect(Collectors.joining(","));
        assertEquals("ok " + roots, run("").outcomes().get("boot-shadow"), "the pin's roots, with a jar copy of " + names().bootShadow());
        sameUnderEveryOption("boot-shadow", s -> true, "the same under every layer");
    }

    @Test void o5sFreshNameInADefaultLayerPackageIsNoJarClassUnderEveryRenderersLayer() throws Exception {
        // O5: under --limit-modules=java.se the fallback used to admit a class that the program's default run cannot load.
        String fresh = names().fresh();
        sameUnderEveryOption("fresh", s -> s.equals("stop class absent from its image package; jar fallback forbidden: " + fresh), fresh);
    }

    @Test void o4sCalleeInAModuleOutsideTheDefaultLayerIsInaccessibleUnderEveryRenderersLayer() throws Exception {
        // O4: --add-modules=ALL-SYSTEM used to make the callee's module a module the caller could reach.
        MethodId callee = names().outsideCallee().id();
        sameUnderEveryOption("outside-callee", s -> s.startsWith("stop class inaccessible: " + ROW46_OWNER + " -> " + callee.owner()), callee.toString());
    }

    @Test void aCalleeInAModuleOfTheDefaultLayerIsAccessibleUnderEveryRenderersLayer() throws Exception {
        // Under --limit-modules=java.se the module is not the renderer's: the renderer's layer used to call it inaccessible.
        MethodId callee = names().insideCallee().id();
        sameUnderEveryOption("inside-callee", s -> !s.contains("class inaccessible"), callee.toString());
    }

    @Test void theLinkerReadsTheJarsClassForANameOutsideTheDefaultLayerWhateverTheRenderersLayer() throws Exception {
        // X verifies only if the Y it names extends the jar's Z. A renderer that holds jdk.jcmd also holds a class of Y's name; the program's
        // application loader reads the jar's (the name is outside the default layer), so the linker must too.
        sameUnderEveryOption("link", "ok"::equals, "the jar's Y is read");
    }
}
