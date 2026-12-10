package achates.jdkclosure;

import static org.junit.jupiter.api.Assertions.*;

import achates.lift.ClassPath;
import achates.lift.LibraryExceptions;
import java.io.IOException;
import java.io.UncheckedIOException;
import java.lang.module.ModuleFinder;
import java.lang.module.ModuleReader;
import java.lang.module.ModuleReference;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeMap;
import java.util.TreeSet;
import java.util.function.Consumer;
import java.util.function.Function;
import java.util.function.Supplier;
import java.util.jar.Attributes;
import java.util.jar.JarEntry;
import java.util.jar.JarFile;
import java.util.jar.JarOutputStream;
import java.util.jar.Manifest;
import java.util.stream.Collectors;
import java.util.stream.Stream;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.io.TempDir;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;
import org.objectweb.asm.tree.*;

/**
 * M6-T2d-f1: the reach's roots by the texts' own forms (KS4's constructors read from 2.6.1's sentence through the lifter's function,
 * on the jar alone) and N9, the caller's objects. The pinned jar, planted copies of it, and small jars for N9's every shape.
 *
 * <p>Renders in the Gradle test JVM: its own arguments are all on the renderer's allow-list as they are, with no module option (round 4, F3;
 * {@link RendererArgumentsTest#theGradleTestJvmsOwnArgumentsPassTheListAsTheyAre} says which and why).
 */
@Tag("fast")
class LibraryRootsTest {
    @TempDir Path tmp;

    /** 2.6.1's five classes at the pin declare these nine constructors of L35's two descriptors; the sentence's output, written for the test. */
    private static final List<String> NINE = List.of(
            "kotlin/KotlinNothingValueException#<init>()V",
            "kotlin/KotlinNothingValueException#<init>(Ljava/lang/String;)V",
            "kotlin/KotlinNullPointerException#<init>()V",
            "kotlin/KotlinNullPointerException#<init>(Ljava/lang/String;)V",
            "kotlin/NoWhenBranchMatchedException#<init>()V",
            "kotlin/NoWhenBranchMatchedException#<init>(Ljava/lang/String;)V",
            "kotlin/UninitializedPropertyAccessException#<init>()V",
            "kotlin/UninitializedPropertyAccessException#<init>(Ljava/lang/String;)V",
            "kotlin/io/ReadAfterEOFException#<init>(Ljava/lang/String;)V");

    private static final String INTRINSICS = "kotlin/jvm/internal/Intrinsics";
    private static final String OBJECT_STRING_V = "(Ljava/lang/Object;Ljava/lang/String;)V";

    static Path pinnedJar() throws Exception {
        return Path.of(kotlin.Unit.class.getProtectionDomain().getCodeSource().getLocation().toURI());
    }

    private static JdkImage base, pinned;
    private static Map<String, byte[]> pinnedEntries;
    private static Manifest pinnedManifest;

    /** The jar over one hash of the image, the same for every test of the class (hashing lib/modules is most of a small render). */
    private static synchronized JdkImage image(Path jar) throws IOException {
        if (base == null) base = new JdkImage();
        return JdkImage.withKotlin(jar, base);
    }

    /** The pinned jar read once for the whole class. */
    static synchronized JdkImage pinnedImage() throws Exception {
        if (pinned == null) pinned = image(pinnedJar());
        return pinned;
    }

    private static List<String> strings(List<MethodId> ids) { return ids.stream().map(MethodId::toString).toList(); }

    // ---- the pinned jar ----

    @Test void theTwentyRootsAreTheExactListsAndTheSentencesOutputOnThePinnedJar() throws Exception {
        JdkImage image = pinnedImage();
        assertEquals(NINE, strings(LibraryRoots.constructors(image)));
        List<MethodId> reach = ModelRoots.reach(image);
        assertEquals(20, reach.size());
        List<String> want = new ArrayList<>(strings(ModelRoots.kotlin()));
        want.addAll(strings(ModelRoots.l29()));
        want.addAll(NINE);
        assertEquals(want.stream().sorted().toList(), strings(reach));
        assertEquals(reach.stream().sorted().toList(), reach);
    }

    @Test void theListingReadsTheJarAloneAsTheLiftersIndexReadsThePinnedJar() throws Exception {
        // The lifter's own class path of the pinned jar alone (a platform element by its bytes) and the listing's class path of the
        // jar's bytes, every class a platform class, give the function the same answer on every class of the jar.
        Path jar = pinnedJar();
        JdkImage image = pinnedImage();
        ClassPath lifters = ClassPath.of(List.of(jar));
        TreeSet<String> modeled = new TreeSet<>();
        for (String internal : image.kotlin().classes.keySet()) {
            if (LibraryExceptions.modeled(lifters, internal.replace('/', '.'))) modeled.add(internal);
        }
        assertEquals(new TreeSet<>(List.of("kotlin/KotlinNothingValueException", "kotlin/KotlinNullPointerException",
                "kotlin/NoWhenBranchMatchedException", "kotlin/UninitializedPropertyAccessException", "kotlin/io/ReadAfterEOFException")), modeled);
        assertEquals(modeled, new TreeSet<>(LibraryRoots.constructors(image).stream().map(MethodId::owner).toList()));
    }

    @Test void thePinnedReachLinesAreTheCommittedListingsBytes() throws Exception {
        List<String> committed = Files.readAllLines(Path.of(System.getProperty("achates.closure.listing")), StandardCharsets.UTF_8)
                .stream().filter(l -> l.startsWith("reach ")).toList();
        JdkImage image = pinnedImage();
        List<String> fresh = new ArrayList<>(new KotlinReach(image).render(ModelRoots.reach(image)));
        assertEquals(committed, fresh);
        assertTrue(fresh.contains("reach counts roots=20 methods=104 classes=24 initialized=23 image-targets=32 image-overrides=26 constants=17 invokedynamic=0 reflective-loaders=0"));
    }

    @Test void aCopyOfThePinnedJarWithNoEditRendersTheSameRoots() throws Exception {
        Path copy = write("copy.jar", pinnedEntries());
        assertEquals(strings(ModelRoots.reach(pinnedImage())), strings(ModelRoots.reach(image(copy))));
    }

    // ---- planted copies: KS4's constructors ----

    @Test void aSixthClassThatTheSentenceModelsGivesItsConstructorsAsRoots() throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        ClassNode sixth = exception("kotlin/SixthModeledException", "java/lang/RuntimeException");
        constructor(sixth, "()V", "()V");
        constructor(sixth, "(Ljava/lang/String;)V", "(Ljava/lang/String;)V");
        // A descriptor outside L35's two is declared and trivial, and is no root: the sentence reads those two descriptors only.
        constructor(sixth, "(Ljava/lang/String;Ljava/lang/Throwable;)V", "(Ljava/lang/String;Ljava/lang/Throwable;)V");
        entries.put("kotlin/SixthModeledException.class", bytes(sixth));
        JdkImage image = image(write("sixth.jar", entries));
        List<String> want = new ArrayList<>(NINE);
        want.add("kotlin/SixthModeledException#<init>()V");
        want.add("kotlin/SixthModeledException#<init>(Ljava/lang/String;)V");
        assertEquals(want.stream().sorted().toList(), strings(LibraryRoots.constructors(image)));
        List<MethodId> reach = ModelRoots.reach(image);
        assertEquals(22, reach.size());
        var lines = new KotlinReach(image).render(reach);
        assertTrue(lines.contains("reach root kotlin/SixthModeledException#<init>()V"));
        assertTrue(lines.contains("reach root kotlin/SixthModeledException#<init>(Ljava/lang/String;)V"));
        assertFalse(lines.contains("reach root kotlin/SixthModeledException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V"));
        assertTrue(lines.stream().anyMatch(l -> l.startsWith("reach counts roots=22 ")));
    }

    @Test void aSixthClassThroughAJarSuperclassIsModeledAndItsSuperclassToo() throws Exception {
        // The chain runs through classes of the library: the middle class is itself a modeled class, so its constructors are roots.
        Map<String, byte[]> entries = pinnedEntries();
        ClassNode middle = exception("kotlin/MiddleModeled", "java/lang/RuntimeException");
        constructor(middle, "()V", "()V");
        ClassNode leaf = exception("kotlin/LeafModeled", "kotlin/MiddleModeled");
        constructor(leaf, "()V", "()V");
        entries.put("kotlin/MiddleModeled.class", bytes(middle));
        entries.put("kotlin/LeafModeled.class", bytes(leaf));
        List<String> roots = strings(LibraryRoots.constructors(image(write("chain.jar", entries))));
        assertTrue(roots.contains("kotlin/MiddleModeled#<init>()V"), roots.toString());
        assertTrue(roots.contains("kotlin/LeafModeled#<init>()V"), roots.toString());
        assertEquals(11, roots.size());
    }

    @Test void aNoArgumentConstructorAddedToReadAfterEofExceptionIsARoot() throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        entries.computeIfPresent("kotlin/io/ReadAfterEOFException.class", (name, raw) -> edit(raw, node -> {
            assertEquals("java/lang/RuntimeException", node.superName);
            constructor(node, "()V", "()V");
        }));
        JdkImage image = image(write("eof.jar", entries));
        List<String> want = new ArrayList<>(NINE);
        want.add("kotlin/io/ReadAfterEOFException#<init>()V");
        assertEquals(want.stream().sorted().toList(), strings(LibraryRoots.constructors(image)));
        assertEquals(21, ModelRoots.reach(image).size());
    }

    @Test void aModeledClassWhoseConstructorIsMadeUntrivialLeavesTheRoots() throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        entries.computeIfPresent("kotlin/NoWhenBranchMatchedException.class", (name, raw) -> edit(raw, node -> {
            MethodNode ctor = method(node, "<init>", "()V");
            ctor.instructions.insert(new InsnList() {{ add(new InsnNode(Opcodes.ICONST_0)); add(new InsnNode(Opcodes.POP)); }});
        }));
        JdkImage image = image(write("untrivial.jar", entries));
        List<String> want = NINE.stream().filter(s -> !s.startsWith("kotlin/NoWhenBranchMatchedException#")).toList();
        assertEquals(7, want.size());
        assertEquals(want, strings(LibraryRoots.constructors(image)));
        assertEquals(18, ModelRoots.reach(image).size());
        // The same class with a constructor of another descriptor made untrivial stays modeled: the sentence reads two descriptors only.
        Map<String, byte[]> other = pinnedEntries();
        other.computeIfPresent("kotlin/NoWhenBranchMatchedException.class", (name, raw) -> edit(raw, node -> {
            MethodNode ctor = method(node, "<init>", "(Ljava/lang/Throwable;)V");
            ctor.instructions.insert(new InsnList() {{ add(new InsnNode(Opcodes.ICONST_0)); add(new InsnNode(Opcodes.POP)); }});
        }));
        assertEquals(NINE, strings(LibraryRoots.constructors(image(write("other-descriptor.jar", other)))));
    }

    // ---- planted copies: N9 on L29's four signatures ----

    static MethodInsnNode call(int opcode, String owner, String name, String desc) {
        return new MethodInsnNode(opcode, owner, name, desc, opcode == Opcodes.INVOKEINTERFACE);
    }

    /** A new body for one L29 signature, as a fresh list of instructions each time it is asked for. */
    private record Plant(String method, String desc, Supplier<AbstractInsnNode[]> body) {}

    /** The caller's object calls {@code toString()}, is stored in a field, passed to a jar method, and passed to an image method. */
    private static List<Plant> usedPlants() {
        return List.of(
                new Plant("checkNotNull", "(Ljava/lang/Object;)V", () -> new AbstractInsnNode[]{aload(0),
                        call(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "toString", TO_STRING), op(Opcodes.POP), op(Opcodes.RETURN)}),
                new Plant("checkNotNull", OBJECT_STRING_V, () -> new AbstractInsnNode[]{aload(0),
                        new FieldInsnNode(Opcodes.PUTSTATIC, INTRINSICS, "sink", "Ljava/lang/Object;"), op(Opcodes.RETURN)}),
                new Plant("checkNotNullParameter", OBJECT_STRING_V, () -> new AbstractInsnNode[]{aload(0), aload(0),
                        call(Opcodes.INVOKESTATIC, INTRINSICS, "areEqual", "(Ljava/lang/Object;Ljava/lang/Object;)Z"), op(Opcodes.POP),
                        op(Opcodes.RETURN)}),
                new Plant("checkNotNullExpressionValue", OBJECT_STRING_V, () -> new AbstractInsnNode[]{aload(0),
                        call(Opcodes.INVOKESTATIC, "java/util/Objects", "requireNonNull", "(Ljava/lang/Object;)Ljava/lang/Object;"),
                        op(Opcodes.POP), op(Opcodes.RETURN)}));
    }

    /** The caller's object is copied to another slot before the test, the slot is written, it is used after its test, and incremented. */
    private static List<Plant> movedPlants() {
        return List.of(
                new Plant("checkNotNull", "(Ljava/lang/Object;)V", () -> {
                    LabelNode end = new LabelNode();
                    return new AbstractInsnNode[]{aload(0), new VarInsnNode(Opcodes.ASTORE, 1), aload(1),
                            new JumpInsnNode(Opcodes.IFNONNULL, end), end, op(Opcodes.RETURN)};
                }),
                new Plant("checkNotNull", OBJECT_STRING_V, () -> new AbstractInsnNode[]{op(Opcodes.ACONST_NULL),
                        new VarInsnNode(Opcodes.ASTORE, 0), op(Opcodes.RETURN)}),
                new Plant("checkNotNullParameter", OBJECT_STRING_V, () -> {
                    LabelNode end = new LabelNode();
                    return new AbstractInsnNode[]{aload(0), new JumpInsnNode(Opcodes.IFNONNULL, end), aload(0),
                            call(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "hashCode", "()I"), op(Opcodes.POP), end, op(Opcodes.RETURN)};
                }),
                new Plant("checkNotNullExpressionValue", OBJECT_STRING_V, () -> new AbstractInsnNode[]{new IincInsnNode(0, 1),
                        op(Opcodes.RETURN)}));
    }

    /** The pinned jar with these L29 signatures' bodies replaced. */
    private Path plantedIntrinsics(String name, List<Plant> plants) throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        entries.computeIfPresent(INTRINSICS + ".class", (n, raw) -> edit(raw, node -> {
            for (Plant plant : plants) {
                MethodNode m = method(node, plant.method(), plant.desc());
                m.instructions = new InsnList();
                m.tryCatchBlocks.clear();
                m.localVariables = null;
                m.maxLocals = 3;
                m.maxStack = 4;
                for (AbstractInsnNode instruction : plant.body().get()) m.instructions.add(instruction);
            }
            node.fields.add(new FieldNode(Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC, "sink", "Ljava/lang/Object;", null, null));
        }));
        return write(name, entries);
    }

    @Test void anL29MethodThatUsesTheCallersObjectOtherThanByANullTestStops() throws Exception {
        for (var plants : List.of(usedPlants(), movedPlants())) {
            JdkImage image = image(plantedIntrinsics("misuse" + plants.size() + plants.getFirst().desc().length() + ".jar", plants));
            // The roots are the same twenty as at the pin: the exact lists and the sentence do not see the bodies.
            assertEquals(20, ModelRoots.reach(image).size());
            for (Plant plant : plants) {
                stopped(image, INTRINSICS, plant.method(), plant.desc(), "its argument 0 (Ljava/lang/Object;)");
            }
        }
    }

    @Test void theStopSurfacesInTheListingsRenderOfAllItsRoots() throws Exception {
        JdkImage image = image(plantedIntrinsics("render.jar", usedPlants()));
        List<MethodId> roots = new ArrayList<>(ModelRoots.all());
        roots.addAll(ModelRoots.kotlin());
        IOException stop = assertThrows(IOException.class, () -> new ClosureListing(image).render(roots));
        assertTrue(stop.getMessage().startsWith("caller's object (N9): kotlin/jvm/internal/Intrinsics#checkNotNull(Ljava/lang/Object;)V "), stop.getMessage());
    }

    @Test void aStringArgumentPassedOnIsNoStop() throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        entries.computeIfPresent(INTRINSICS + ".class", (n, raw) -> edit(raw, node -> method(node, "checkNotNull", OBJECT_STRING_V).instructions.insert(new InsnList() {{
            add(aload(1));
            add(call(Opcodes.INVOKESTATIC, "java/util/Objects", "requireNonNull", "(Ljava/lang/Object;)Ljava/lang/Object;"));
            add(op(Opcodes.POP));
        }})));
        JdkImage image = image(write("string.jar", entries));
        List<MethodId> roots = new ArrayList<>(ModelRoots.all());
        roots.addAll(ModelRoots.kotlin());
        String listing = new String(new ClosureListing(image).render(roots), StandardCharsets.UTF_8);
        assertTrue(listing.contains("reach counts roots=20 "));
        assertTrue(listing.contains("reach image java/util/Objects#requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;\n"));
    }

    // ---- N9: every shape of a root's argument ----

    private static final String ROOTS = "p/Roots";
    private static final String TO_STRING = "()Ljava/lang/String;";

    private static final int PUBLIC_STATIC = Opcodes.ACC_PUBLIC | Opcodes.ACC_STATIC;

    private static AbstractInsnNode aload(int slot) { return new VarInsnNode(Opcodes.ALOAD, slot); }
    private static AbstractInsnNode op(int opcode) { return new InsnNode(opcode); }
    private static AbstractInsnNode toString0() { return call(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "toString", TO_STRING); }

    /** {@code aload}s of the slot, a test of it and the label it jumps to, so the label follows the test directly. */
    private static AbstractInsnNode[] tested(int slot, int test, LabelNode end) {
        return new AbstractInsnNode[]{aload(slot), new JumpInsnNode(test, end), end, op(Opcodes.RETURN)};
    }

    private static void code(ClassNode owner, int access, String name, String desc, AbstractInsnNode... instructions) {
        MethodNode m = new MethodNode(access, name, desc, null, null);
        for (AbstractInsnNode instruction : instructions) m.instructions.add(instruction);
        m.maxLocals = 4;
        m.maxStack = 4;
        owner.methods.add(m);
    }

    /** Small classes whose static and instance methods are roots. */
    private JdkImage shapes() throws Exception {
        ClassNode open = type("p/Open", "java/lang/Object", Opcodes.ACC_PUBLIC);
        ClassNode closed = type("p/Closed", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_FINAL);
        ClassNode iface = type("p/Iface", "java/lang/Object", Opcodes.ACC_PUBLIC | Opcodes.ACC_INTERFACE | Opcodes.ACC_ABSTRACT);
        ClassNode roots = type(ROOTS, "java/lang/Object", Opcodes.ACC_PUBLIC);
        int pub = Opcodes.ACC_PUBLIC;
        // A constructor's receiver is exempt, its arguments are not; an instance method's receiver is an argument typed by its owner.
        code(open, pub, "<init>", "()V", aload(0), call(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V"), op(Opcodes.RETURN));
        code(open, pub, "<init>", "(Ljava/lang/Object;)V", aload(0), call(Opcodes.INVOKESPECIAL, "java/lang/Object", "<init>", "()V"),
                aload(1), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        code(open, pub, "viaThis", "()V", aload(0), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        code(open, pub, "testThis", "()V", tested(0, Opcodes.IFNULL, new LabelNode()));
        code(closed, pub, "viaThis", "()V", aload(0), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        iface.methods.add(new MethodNode(pub | Opcodes.ACC_ABSTRACT, "abstractOpen", "(Ljava/lang/Object;)V", null, null));
        iface.methods.add(new MethodNode(pub | Opcodes.ACC_ABSTRACT, "abstractClosed", "(Ljava/lang/String;)V", null, null));
        // static roots tested for null
        code(roots, PUBLIC_STATIC, "objectIfnull", "(Ljava/lang/Object;)V", tested(0, Opcodes.IFNULL, new LabelNode()));
        code(roots, PUBLIC_STATIC, "objectIfnonnull", "(Ljava/lang/Object;)V", tested(0, Opcodes.IFNONNULL, new LabelNode()));
        code(roots, PUBLIC_STATIC, "interfaceTested", "(Lp/Iface;)V", tested(0, Opcodes.IFNONNULL, new LabelNode()));
        code(roots, PUBLIC_STATIC, "openTested", "(Lp/Open;)V", tested(0, Opcodes.IFNULL, new LabelNode()));
        code(roots, PUBLIC_STATIC, "arrayTested", "([I)V", tested(0, Opcodes.IFNULL, new LabelNode()));
        LabelNode wideEnd = new LabelNode();
        code(roots, PUBLIC_STATIC, "wideTested", "(JLjava/lang/Object;)V", new VarInsnNode(Opcodes.LLOAD, 0), op(Opcodes.POP2), aload(2),
                new JumpInsnNode(Opcodes.IFNONNULL, wideEnd), wideEnd, op(Opcodes.RETURN));
        // static roots that use or write the slot
        code(roots, PUBLIC_STATIC, "objectToString", "(Ljava/lang/Object;)V", aload(0), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "interfaceCalled", "(Lp/Iface;)V", aload(0),
                call(Opcodes.INVOKEINTERFACE, "p/Iface", "abstractClosed", "(Ljava/lang/String;)V"), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "openPopped", "(Lp/Open;)V", aload(0), op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "arrayLength", "([I)V", aload(0), op(Opcodes.ARRAYLENGTH), op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "objectArrayLength", "([Ljava/lang/String;)V", aload(0), op(Opcodes.ARRAYLENGTH), op(Opcodes.POP),
                op(Opcodes.RETURN));
        LabelNode copiedEnd = new LabelNode();
        code(roots, PUBLIC_STATIC, "copied", "(Ljava/lang/Object;)V", aload(0), new VarInsnNode(Opcodes.ASTORE, 1), aload(1),
                new JumpInsnNode(Opcodes.IFNULL, copiedEnd), copiedEnd, op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "written", "(Ljava/lang/Object;)V", op(Opcodes.ACONST_NULL), new VarInsnNode(Opcodes.ASTORE, 0),
                op(Opcodes.RETURN));
        LabelNode usedEnd = new LabelNode();
        code(roots, PUBLIC_STATIC, "testedThenUsed", "(Ljava/lang/Object;)V", aload(0), new JumpInsnNode(Opcodes.IFNULL, usedEnd), aload(0),
                toString0(), op(Opcodes.POP), usedEnd, op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "incremented", "(Ljava/lang/Object;)V", new IincInsnNode(0, 1), op(Opcodes.RETURN));
        LabelNode secondEnd = new LabelNode();
        code(roots, PUBLIC_STATIC, "secondUsed", "(Ljava/lang/Object;Ljava/lang/Object;)V", aload(0), new JumpInsnNode(Opcodes.IFNULL, secondEnd),
                secondEnd, aload(1), call(Opcodes.INVOKEVIRTUAL, "java/lang/Object", "hashCode", "()I"), op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "wideStoreCovers", "(JLjava/lang/Object;)V", op(Opcodes.LCONST_0), new VarInsnNode(Opcodes.LSTORE, 1),
                op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "wideLoadCovers", "(JLjava/lang/Object;)V", new VarInsnNode(Opcodes.LLOAD, 1), op(Opcodes.POP2),
                op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "wideUsed", "(JLjava/lang/Object;)V", aload(2), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        // a final class is no caller's object, whatever the root does with it; nor is a primitive
        code(roots, PUBLIC_STATIC, "stringUsed", "(Ljava/lang/String;)V", aload(0), call(Opcodes.INVOKEVIRTUAL, "java/lang/String", "length", "()I"),
                op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "closedUsed", "(Lp/Closed;)V", aload(0), toString0(), op(Opcodes.POP), op(Opcodes.RETURN));
        code(roots, PUBLIC_STATIC, "primitivesUsed", "(IJ)V", new VarInsnNode(Opcodes.ILOAD, 0), new VarInsnNode(Opcodes.ISTORE, 0),
                new VarInsnNode(Opcodes.LLOAD, 1), new VarInsnNode(Opcodes.LSTORE, 1), op(Opcodes.RETURN));
        Map<String, byte[]> entries = new TreeMap<>();
        for (ClassNode node : List.of(open, closed, iface, roots)) entries.put(node.name + ".class", bytes(node));
        return image(write("shapes.jar", entries));
    }

    private void accepted(JdkImage image, String owner, String name, String desc) throws IOException {
        var lines = new KotlinReach(image).render(List.of(new MethodId(owner, name, desc)));
        assertTrue(lines.contains("reach root " + owner + "#" + name + desc), name);
    }

    private void stopped(JdkImage image, String owner, String name, String desc, String what) {
        IOException stop = assertThrows(IOException.class, () -> new KotlinReach(image).render(List.of(new MethodId(owner, name, desc))), name);
        assertTrue(stop.getMessage().startsWith("caller's object (N9): " + owner + "#" + name + desc + " "), stop.getMessage());
        assertTrue(stop.getMessage().contains(what), stop.getMessage());
    }

    @Test void aNullTestAloneIsTheOnlyUseOfAnArgumentThatIsNotAFinalClass() throws Exception {
        JdkImage image = shapes();
        accepted(image, ROOTS, "objectIfnull", "(Ljava/lang/Object;)V");
        accepted(image, ROOTS, "objectIfnonnull", "(Ljava/lang/Object;)V");
        accepted(image, ROOTS, "interfaceTested", "(Lp/Iface;)V");
        accepted(image, ROOTS, "openTested", "(Lp/Open;)V");
        accepted(image, ROOTS, "arrayTested", "([I)V");
        accepted(image, ROOTS, "wideTested", "(JLjava/lang/Object;)V");
        accepted(image, "p/Open", "testThis", "()V");
    }

    @Test void anyOtherUseOrAWriteOfThatSlotStopsWhateverTheClassOfTheArgument() throws Exception {
        JdkImage image = shapes();
        stopped(image, ROOTS, "objectToString", "(Ljava/lang/Object;)V", "other than by a null test, at instruction 1");
        stopped(image, ROOTS, "interfaceCalled", "(Lp/Iface;)V", "other than by a null test");
        stopped(image, ROOTS, "openPopped", "(Lp/Open;)V", "other than by a null test");
        stopped(image, ROOTS, "arrayLength", "([I)V", "its argument 0 ([I)");
        stopped(image, ROOTS, "objectArrayLength", "([Ljava/lang/String;)V", "its argument 0 ([Ljava/lang/String;)");
        stopped(image, ROOTS, "copied", "(Ljava/lang/Object;)V", "other than by a null test, at instruction 1");
        stopped(image, ROOTS, "written", "(Ljava/lang/Object;)V", "writes the slot");
        stopped(image, ROOTS, "incremented", "(Ljava/lang/Object;)V", "writes the slot");
        stopped(image, ROOTS, "testedThenUsed", "(Ljava/lang/Object;)V", "other than by a null test, at instruction 3");
        stopped(image, ROOTS, "secondUsed", "(Ljava/lang/Object;Ljava/lang/Object;)V", "its argument 1 (Ljava/lang/Object;)");
        stopped(image, ROOTS, "wideStoreCovers", "(JLjava/lang/Object;)V", "writes the slot");
        stopped(image, ROOTS, "wideLoadCovers", "(JLjava/lang/Object;)V", "other than by a null test");
        stopped(image, ROOTS, "wideUsed", "(JLjava/lang/Object;)V", "other than by a null test");
    }

    @Test void aFinalClassAndAPrimitiveAreNoCallersObject() throws Exception {
        JdkImage image = shapes();
        accepted(image, ROOTS, "stringUsed", "(Ljava/lang/String;)V");
        accepted(image, ROOTS, "closedUsed", "(Lp/Closed;)V");
        accepted(image, ROOTS, "primitivesUsed", "(IJ)V");
        accepted(image, "p/Closed", "viaThis", "()V");
    }

    @Test void aConstructorRootsReceiverIsExemptAndItsArgumentsAreNot() throws Exception {
        JdkImage image = shapes();
        accepted(image, "p/Open", "<init>", "()V");
        stopped(image, "p/Open", "<init>", "(Ljava/lang/Object;)V", "its argument 0 (Ljava/lang/Object;)");
    }

    @Test void anInstanceRootThatIsNoConstructorHasItsReceiverReadAsAnArgumentOfItsOwnersType() throws Exception {
        stopped(shapes(), "p/Open", "viaThis", "()V", "its receiver (p/Open)");
    }

    @Test void aRootWithNoCodeCannotShowHowItUsesAnArgumentThatIsNotAFinalClass() throws Exception {
        JdkImage image = shapes();
        stopped(image, "p/Iface", "abstractOpen", "(Ljava/lang/Object;)V", "has no code");
        stopped(image, "p/Iface", "abstractClosed", "(Ljava/lang/String;)V", "has no code"); // its receiver, typed by an interface
    }

    // ---- F1: a jar class whose name an image module holds ----
    //
    // The image has more modules than a class-path run resolves. The pinned JVM's application loader reads a name from the jar unless it
    // is under java/ or in a package of the program's boot layer (JarLinker.allowsJarClass; ProgramBootLayer, F2); the lifter's function
    // does the same. So a jar class that an image module outside the boot layer also holds is the jar's class, and the render stops
    // (round 1's F1). The names below are derived from the running image by the rule's own form, never listed.

    /** The first class (sorted, outside java/) of each system module that is in the boot layer or is not, as {@code inBootLayer} says. */
    private static List<String> systemClasses(boolean inBootLayer) throws IOException {
        ProgramBootLayer layer = ProgramBootLayer.get();
        List<String> found = new ArrayList<>();
        for (ModuleReference ref : ModuleFinder.ofSystem().findAll().stream().sorted(Comparator.comparing(r -> r.descriptor().name())).toList()) {
            if (layer.hasModule(ref.descriptor().name()) != inBootLayer) continue;
            Set<String> packages = ref.descriptor().packages();
            try (ModuleReader reader = ref.open(); Stream<String> names = reader.list()) {
                names.filter(n -> n.endsWith(".class") && !n.startsWith("java/") && n.indexOf('/') > 0)
                        .map(n -> n.substring(0, n.length() - ".class".length()))
                        .filter(n -> packages.contains(n.substring(0, n.lastIndexOf('/')).replace('/', '.')))
                        .filter(n -> allows(n) != inBootLayer)
                        .min(Comparator.naturalOrder()).ifPresent(found::add);
            }
        }
        return found;
    }

    static boolean allows(String internalName) {
        try { return JarLinker.allowsJarClass(internalName); }
        catch (IOException e) { throw new UncheckedIOException(e); }
    }

    private static List<String> outsideBootLayer() throws IOException {
        List<String> names = systemClasses(false);
        assertFalse(names.isEmpty(), "the pinned image holds a module that a class-path run's boot layer leaves out, with a package");
        return names;
    }

    /** A modeled-exception shape under this name: {@code RuntimeException}'s subclass with L35's trivial constructors. */
    static byte[] modeledClass(String name) {
        ClassNode node = exception(name, "java/lang/RuntimeException");
        constructor(node, "()V", "()V");
        constructor(node, "(Ljava/lang/String;)V", "(Ljava/lang/String;)V");
        return bytes(node);
    }

    /** A class that no sentence models, under this name. */
    static byte[] plainClass(String name) { return bytes(exception(name, "java/lang/Object")); }

    private Path withClasses(String jar, List<String> names, Function<String, byte[]> shape) throws Exception {
        Map<String, byte[]> entries = pinnedEntries();
        for (String name : names) entries.put(name + ".class", shape.apply(name));
        return write(jar, entries);
    }

    @Test void aJarClassThatAnImageModuleOutsideTheBootLayerAlsoHoldsStopsTheRoots() throws Exception {
        String name = outsideBootLayer().getFirst();
        // The pinned JVM defines this name from the jar (the application loader), so its constructors are called in a model
        // (the lifter's function models it) and are roots; the image's class of that name is not what runs.
        JdkImage image = image(withClasses("shadow.jar", List.of(name), LibraryRootsTest::modeledClass));
        IOException stop = assertThrows(IOException.class, () -> LibraryRoots.constructors(image));
        assertTrue(stop.getMessage().contains(name) && stop.getMessage().contains("outside the boot layer"), stop.getMessage());
        assertThrows(IOException.class, () -> ModelRoots.reach(image));
    }

    @Test void theStopIsAboutTheNameNotAboutWhetherTheSentenceModelsTheClass() throws Exception {
        // A class that is no modeled exception is still the class a root's call resolves to; reading the image's would put the jar's
        // constructor, its initializer and what they call out of the reach.
        String name = outsideBootLayer().getFirst();
        JdkImage image = image(withClasses("shadow-plain.jar", List.of(name), LibraryRootsTest::plainClass));
        IOException stop = assertThrows(IOException.class, () -> new KotlinReach(image));
        assertTrue(stop.getMessage().contains(name), stop.getMessage());
        assertThrows(IOException.class, () -> LibraryRoots.constructors(image));
    }

    @Test void aShadowedNameStopsTheListingsWholeRender() throws Exception {
        // The CLI's whole render: it passed with reflective-loaders=0 on a jar whose shadowing class runs Class.forName on the JVM.
        String name = outsideBootLayer().getFirst();
        JdkImage image = image(withClasses("shadow-render.jar", List.of(name), LibraryRootsTest::modeledClass));
        List<MethodId> roots = new ArrayList<>(ModelRoots.all());
        roots.addAll(ModelRoots.kotlin());
        IOException stop = assertThrows(IOException.class, () -> new ClosureListing(image).render(roots));
        assertTrue(stop.getMessage().contains(name), stop.getMessage());
    }

    @Test void everyModuleOutsideTheBootLayerStopsByTheFormNotByAName() throws Exception {
        List<String> names = outsideBootLayer();
        JdkImage image = image(withClasses("shadow-all.jar", names, LibraryRootsTest::plainClass));
        for (String name : names) {
            IOException stop = assertThrows(IOException.class, () -> image.header(name), name);
            assertTrue(stop.getMessage().contains(name) && stop.getMessage().contains("outside the boot layer"), stop.getMessage());
            assertThrows(IOException.class, () -> image.isJarClass(name), name);
        }
    }

    @Test void aNameInAPackageOfTheBootLayerOrUnderJavaIsStillTheImagesAndNoStop() throws Exception {
        // The application loader delegates these packages to the boot layer's modules, whatever the jar holds: the image's class is
        // read, no jar class is rooted, and the pin's reach is the same.
        List<String> names = new ArrayList<>(systemClasses(true));
        names.add("java/util/ArrayList");
        assertFalse(names.isEmpty());
        JdkImage image = image(withClasses("shadow-boot.jar", names, LibraryRootsTest::modeledClass));
        for (String name : names) {
            assertNotEquals("kotlin-stdlib", image.header(name).module(), name);
            assertFalse(image.isJarClass(name), name);
        }
        assertEquals(NINE, strings(LibraryRoots.constructors(image)));
        List<String> committed = Files.readAllLines(Path.of(System.getProperty("achates.closure.listing")), StandardCharsets.UTF_8)
                .stream().filter(l -> l.startsWith("reach ")).toList();
        assertEquals(committed, new ArrayList<>(new KotlinReach(image).render(ModelRoots.reach(image))));
    }

    @Test void aNameThatOnlyTheImageHoldsInAModuleOutsideTheBootLayerIsRead() throws Exception {
        // The pinned jar does not hold the name, so the image's class is the only one: no stop, and a call into it is an image call.
        JdkImage image = pinnedImage();
        for (String name : outsideBootLayer()) {
            assertFalse(image.kotlin().classes.containsKey(name), name);
            assertNotEquals("kotlin-stdlib", image.header(name).module(), name);
            assertFalse(image.isJarClass(name), name);
        }
    }

    @Test void aNameThatOnlyTheJarHoldsInAPackageOutsideTheBootLayerIsTheJarsAndItsConstructorsAreRoots() throws Exception {
        String shadowed = outsideBootLayer().getFirst();
        String fresh = shadowed.substring(0, shadowed.lastIndexOf('/')) + "/AchatesFreshModeledException";
        JdkImage image = image(withClasses("fresh.jar", List.of(fresh), LibraryRootsTest::modeledClass));
        assertEquals("kotlin-stdlib", image.header(fresh).module());
        assertTrue(image.isJarClass(fresh));
        List<String> want = new ArrayList<>(NINE);
        want.add(fresh + "#<init>()V");
        want.add(fresh + "#<init>(Ljava/lang/String;)V");
        assertEquals(want.stream().sorted().toList(), strings(LibraryRoots.constructors(image)));
        assertTrue(new KotlinReach(image).render(ModelRoots.reach(image)).contains("reach root " + fresh + "#<init>()V"));
    }

    @Test void aNameUnderJavaThatOnlyTheJarHoldsStopsAsBefore() throws Exception {
        // The JVM never defines a java/ class from the jar (SecurityException): the jar fallback is forbidden, as for G.
        JdkImage image = image(withClasses("java-fresh.jar", List.of("java/util/AchatesFreshThing"), LibraryRootsTest::modeledClass));
        IOException stop = assertThrows(IOException.class, () -> LibraryRoots.constructors(image));
        assertTrue(stop.getMessage().contains("jar fallback forbidden") && stop.getMessage().contains("java/util/AchatesFreshThing"), stop.getMessage());
    }

    // ---- helpers ----

    static ClassNode type(String name, String parent, int access) {
        ClassNode node = new ClassNode();
        node.version = Opcodes.V21;
        node.access = access;
        node.name = name;
        node.superName = parent;
        return node;
    }

    /** A modeled-exception candidate: public, with no constructor yet. */
    static ClassNode exception(String name, String parent) { return type(name, parent, Opcodes.ACC_PUBLIC | Opcodes.ACC_SUPER); }

    /** L35's trivial constructor: {@code aload_0}, the arguments pushed again, {@code invokespecial} of the superclass's, {@code return}. */
    static void constructor(ClassNode node, String desc, String superDesc) {
        MethodNode m = new MethodNode(Opcodes.ACC_PUBLIC, "<init>", desc, null, null);
        m.instructions.add(new VarInsnNode(Opcodes.ALOAD, 0));
        int slot = 1;
        for (org.objectweb.asm.Type argument : org.objectweb.asm.Type.getArgumentTypes(desc)) {
            m.instructions.add(new VarInsnNode(Opcodes.ALOAD, slot));
            slot += argument.getSize();
        }
        m.instructions.add(new MethodInsnNode(Opcodes.INVOKESPECIAL, node.superName, "<init>", superDesc, false));
        m.instructions.add(new InsnNode(Opcodes.RETURN));
        m.maxLocals = slot;
        m.maxStack = slot;
        node.methods.add(m);
    }

    private static MethodNode method(ClassNode node, String name, String desc) {
        return node.methods.stream().filter(m -> m.name.equals(name) && m.desc.equals(desc)).findFirst().orElseThrow();
    }

    static byte[] bytes(ClassNode node) {
        ClassWriter writer = new ClassWriter(ClassWriter.COMPUTE_MAXS);
        node.accept(writer);
        return writer.toByteArray();
    }

    static byte[] edit(byte[] raw, Consumer<ClassNode> change) {
        ClassNode node = new ClassNode();
        new ClassReader(raw).accept(node, 0); // frames and debug kept, so the methods that are not changed keep their bytes
        change.accept(node);
        return bytes(node);
    }

    /** A copy of the pinned jar's entries but its manifest, to edit. */
    static synchronized Map<String, byte[]> pinnedEntries() throws Exception {
        if (pinnedEntries == null) pinnedEntries = Collections.unmodifiableMap(entries(pinnedJar()));
        return new LinkedHashMap<>(pinnedEntries);
    }

    /** Every entry of a jar but its manifest, in the jar's order. */
    private static Map<String, byte[]> entries(Path jar) throws IOException {
        Map<String, byte[]> entries = new LinkedHashMap<>();
        try (JarFile file = new JarFile(jar.toFile(), false)) {
            for (var it = file.entries(); it.hasMoreElements(); ) {
                JarEntry entry = it.nextElement();
                if (entry.isDirectory() || entry.getName().equals(JarFile.MANIFEST_NAME)) continue;
                try (var input = file.getInputStream(entry)) { entries.put(entry.getName(), input.readAllBytes()); }
            }
        }
        return entries;
    }

    static synchronized Manifest pinnedManifest() throws Exception {
        if (pinnedManifest == null) {
            try (JarFile jar = new JarFile(pinnedJar().toFile(), false)) { pinnedManifest = new Manifest(jar.getManifest()); }
            pinnedManifest.getMainAttributes().put(Attributes.Name.MANIFEST_VERSION, "1.0");
        }
        return new Manifest(pinnedManifest);
    }

    /** A jar with the pinned jar's manifest (so its facts are the pinned jar's) and these entries. */
    private Path write(String name, Map<String, byte[]> entries) throws Exception { return writeJar(tmp, name, entries); }

    static Path writeJar(Path dir, String name, Map<String, byte[]> entries) throws Exception {
        Manifest manifest = pinnedManifest();
        Path path = dir.resolve(name);
        try (JarOutputStream out = new JarOutputStream(Files.newOutputStream(path), manifest)) {
            for (var entry : entries.entrySet()) {
                out.putNextEntry(new JarEntry(entry.getKey()));
                out.write(entry.getValue());
                out.closeEntry();
            }
        }
        return path;
    }
}
