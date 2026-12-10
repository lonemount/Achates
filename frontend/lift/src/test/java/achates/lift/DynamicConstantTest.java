package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.function.Consumer;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassReader;
import org.objectweb.asm.ConstantDynamic;
import org.objectweb.asm.tree.ClassNode;
import org.objectweb.asm.tree.LdcInsnNode;

/**
 * CF6 (docs/ir-spec.md 2.6; M5-T2-f1, "Amended at J2's gap"): every CONSTANT_Dynamic entry, named or not, has a size of at most
 * N_D = 1,024 in the one BootstrapMethods structure ASM reads, or the class file cannot be parsed and the run stops. Each shape
 * that ends {@code main}'s lifter in a StackOverflowError (docs/notes/m5-t2-f1-gap.md, section 2; docs/reviews/M5-T2-f1.md,
 * round 3) stops every entry here with the class's name and CF6, before ASM reads the class.
 */
@Tag("fast")
class DynamicConstantTest {
    private static final String F = "p.G#f()I";

    /** A dynamic constant of {@code type} whose one bootstrap argument is the entry itself: its index. */
    private static int selfArgument(DynamicShapes s, int mh, String type) {
        int nat = s.entry(12, s.utf8("value"), s.utf8(type));
        int d = s.next();
        s.entry(17, s.bootstrap(mh, d), nat);
        return d;
    }

    /** The shapes that each name a cycle (or hold one named by nothing), with what names it. */
    private static Map<String, DynamicShapes> cycles() {
        Map<String, DynamicShapes> shapes = new LinkedHashMap<>();
        shapes.put("ldc-arg", shape(s -> s.code = DynamicShapes.ldcW(selfArgument(s, s.handle(), "I"), 0xac)));
        shapes.put("ldc1", shape(s -> {
            int d = selfArgument(s, s.handle(), "I");
            assertTrue(d < 256);
            s.code = new byte[] {0x12, (byte) d, (byte) 0xac}; // ldc, ireturn
        }));
        shapes.put("ldc2w-J", shape(s -> {
            int d = selfArgument(s, s.handle(), "J");
            s.descriptor = "()J";
            s.code = new byte[] {0x14, (byte) (d >> 8), (byte) d, (byte) 0xad}; // ldc2_w, lreturn
        }));
        shapes.put("ldc-ref", shape(s -> {
            int zero = s.integer(0);
            int nat = s.entry(12, s.utf8("value"), s.utf8("I"));
            int d = s.next();
            s.entry(17, s.bootstrap(d, zero), nat); // its bootstrap_method_ref is itself
            s.code = DynamicShapes.ldcW(d, 0xac);
        }));
        shapes.put("ldc-two", shape(s -> {
            int mh = s.handle();
            int nat = s.entry(12, s.utf8("value"), s.utf8("I"));
            int a = s.next();
            s.entry(17, s.bootstrap(mh, a + 1), nat);
            s.entry(17, s.bootstrap(mh, a), nat);
            s.code = DynamicShapes.ldcW(a, 0xac);
        }));
        shapes.put("ref-two", shape(s -> {
            int zero = s.integer(0);
            int nat = s.entry(12, s.utf8("value"), s.utf8("I"));
            int a = s.next();
            s.entry(17, s.bootstrap(a + 1, zero), nat); // A's bootstrap_method_ref is B
            s.entry(17, s.bootstrap(a, zero), nat); // and B's is A
            s.code = DynamicShapes.ldcW(a, 0xac);
        }));
        shapes.put("indy-arg", shape(s -> {
            int mh = s.handle();
            int d = selfArgument(s, mh, "I");
            int indy = s.entry(18, s.bootstrap(mh, d), s.entry(12, s.utf8("call"), s.utf8("()I")));
            s.code = new byte[] {(byte) 0xba, (byte) (indy >> 8), (byte) indy, 0, 0, (byte) 0xac};
        }));
        shapes.put("indy-ref", shape(s -> {
            int d = selfArgument(s, s.handle(), "I");
            int indy = s.entry(18, s.bootstrap(d), s.entry(12, s.utf8("call"), s.utf8("()I"))); // the cycle is its ref
            s.code = new byte[] {(byte) 0xba, (byte) (indy >> 8), (byte) indy, 0, 0, (byte) 0xac};
        }));
        shapes.put("constvalue", shape(s -> s.fieldConstant = selfArgument(s, s.handle(), "I")));
        shapes.put("annotation-I", shape(s -> s.annotationConstant = selfArgument(s, s.handle(), "I")));
        shapes.put("annotation-D", shape(s -> {
            s.annotationConstant = selfArgument(s, s.handle(), "D");
            s.annotationTag = 'D';
        }));
        shapes.put("code-annotation", shape(s -> s.codeAnnotationConstant = selfArgument(s, s.handle(), "I")));
        shapes.put("unused", shape(s -> selfArgument(s, s.handle(), "I")));
        shapes.put("version-54", shape(s -> {
            s.code = DynamicShapes.ldcW(selfArgument(s, s.handle(), "I"), 0xac);
            s.version = 54;
        }));
        return shapes;
    }

    private static DynamicShapes shape(Consumer<DynamicShapes> build) {
        DynamicShapes s = new DynamicShapes("p.G");
        build.accept(s);
        return s;
    }

    /** k levels; each level's bootstrap method has {@code width} arguments, each the level below. The top is ldc'd by f. */
    private static byte[] levels(int k, int width) {
        DynamicShapes s = new DynamicShapes("p.G");
        int mh = s.handle();
        int below = s.integer(0);
        int nat = s.entry(12, s.utf8("value"), s.utf8("I"));
        for (int i = 0; i < k; i++) {
            int[] refs = new int[1 + width];
            refs[0] = mh;
            java.util.Arrays.fill(refs, 1, refs.length, below);
            below = s.entry(17, s.bootstrap(refs), nat);
        }
        s.code = DynamicShapes.ldcW(below, 0xac);
        return s.bytes();
    }

    private static void assertStop(String what, LiftFailure failure) {
        assertTrue(ClassFiles.runStop(failure), what + ": " + failure.getMessage());
        assertFalse(failure.internal(), what);
        assertTrue(failure.getMessage().contains("CF6: "), what + ": " + failure.getMessage());
        assertTrue(failure.getMessage().startsWith("p.G"), what + ": " + failure.getMessage());
    }

    /** Every entry of the lifter stops on the class with its name and CF6: never a VirtualMachineError, never a document. */
    private static void assertStopsEveryEntry(String what, byte[] b) {
        assertStopsEveryEntry(what, b, F);
    }

    /** No ASM reads {@code b} here: a cycle would end this test's JVM in a StackOverflowError (J4, T2-N3). */
    private static void assertStopsEveryEntry(String what, byte[] b, String entry) {
        assertStop(what + " reader", assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.G", b)));
        ClassPath cp = ClassPath.ofClasses(Map.of("p.G", b));
        assertStop(what + " methods", assertThrows(LiftFailure.class, () -> Lifter.methods(cp, "p.G")));
        assertStop(what + " lift", assertThrows(LiftFailure.class, () -> Lifter.lift(cp, List.of(entry), Ir.Compiler.assembler)));
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            assertStop(what + " blocks " + dialect, assertThrows(LiftFailure.class,
                    () -> Lifter.liftBlocks(cp, List.of(entry), Ir.Compiler.assembler, false, dialect)));
        }
    }

    /** The class is read: f is listed, and its ldc of a dynamic constant is refused, as on main. */
    private static void assertRead(String what, byte[] b) throws Exception {
        assertNotNull(ClassFiles.reader("p.G", b), what);
        ClassPath cp = ClassPath.ofClasses(Map.of("p.G", b));
        assertEquals(List.of(F), Lifter.methods(cp, "p.G").stream().map(Lifter.MethodInfo::id).toList(), what);
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            List<BlockForm.Method> lifted = Lifter.liftBlocks(cp, List.of(F), Ir.Compiler.assembler, false, dialect);
            BlockForm.Refused refused = assertInstanceOf(BlockForm.Refused.class, lifted.get(0), what + " " + dialect);
            assertEquals("UNSUPPORTED_INSN", refused.record().reasons().get(0).code(), what + " " + dialect);
        }
    }

    @Test void everyCycleStopsEveryEntryBeforeAsmReadsIt() {
        for (Map.Entry<String, DynamicShapes> e : cycles().entrySet()) {
            byte[] b = e.getValue().bytes();
            assertStopsEveryEntry(e.getKey(), b, "p.G#f" + e.getValue().descriptor);
            assertTrue(assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.G", b)).getMessage().contains("reaches itself"),
                    e.getKey());
        }
    }

    @Test void aCycleInAnIndexedClassThatNoEntryUsesStopsTheRun() throws Exception {
        DynamicShapes unused = new DynamicShapes("p.Unused");
        unused.code = DynamicShapes.ldcW(selfArgument(unused, unused.handle(), "I"), 0xac);
        byte[] good = new DynamicShapes("p.G").bytes();
        ClassPath cp = ClassPath.ofClasses(Map.of("p.G", good, "p.Unused", unused.bytes()));
        assertEquals(List.of(F), Lifter.methods(cp, "p.G").stream().map(Lifter.MethodInfo::id).toList());
        for (Lifter.Dialect dialect : Lifter.Dialect.values()) {
            LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.liftBlocks(cp, List.of(F), Ir.Compiler.assembler, false, dialect));
            assertEquals("p.Unused", failure.methodId());
            assertTrue(ClassFiles.runStop(failure) && failure.getMessage().contains("CF6: "), failure.getMessage());
        }
        LiftFailure failure = assertThrows(LiftFailure.class, () -> Lifter.lift(cp, List.of(F), Ir.Compiler.assembler));
        assertEquals("p.Unused", failure.methodId());
        assertTrue(ClassFiles.runStop(failure));
    }

    @Test void theChainIsReadAtNdAndStoppedPastIt() throws Exception {
        assertRead("chain 1024", levels(ClassFiles.DYNAMIC_SIZE, 1));
        assertStopsEveryEntry("chain 1025", levels(ClassFiles.DYNAMIC_SIZE + 1, 1));
        assertTrue(assertThrows(LiftFailure.class, () -> ClassFiles.reader("p.G", levels(1_025, 1))).getMessage()
                .contains("size over N_D = 1024"));
    }

    @Test void theSharedGraphIsSizedByItsPathsNotItsDepth() throws Exception {
        byte[] ten = levels(10, 2); // size 2^10 - 1 = 1,023 over ten distinct entries
        assertRead("dag 10", ten);
        ClassNode node = new ClassNode();
        new ClassReader(ten).accept(node, ClassReader.EXPAND_FRAMES);
        Object top = ((LdcInsnNode) node.methods.get(0).instructions.get(0)).cst;
        assertInstanceOf(ConstantDynamic.class, top);
        assertEquals(1_023, nodes(top), "the value ASM builds has as many ConstantDynamic nodes as the size");
        assertStopsEveryEntry("dag 11", levels(11, 2)); // 2,047 paths over eleven entries
    }

    /** The ConstantDynamic nodes of a value along every path, as its hashCode walks them. */
    private static int nodes(Object value) {
        int n = 0;
        java.util.ArrayDeque<Object> todo = new java.util.ArrayDeque<>(List.of(value));
        while (!todo.isEmpty()) {
            if (todo.pop() instanceof ConstantDynamic c) {
                n++;
                for (int i = 0; i < c.getBootstrapMethodArgumentCount(); i++) { todo.push(c.getBootstrapMethodArgument(i)); }
            }
        }
        return n;
    }

    /** One dynamic constant of size 1, ldc'd by f, with its bootstrap method {@code (mh, 0)}; {@code change} alters the structure. */
    private static byte[] structure(Consumer<DynamicShapes> change) {
        DynamicShapes s = new DynamicShapes("p.G");
        int mh = s.handle();
        int zero = s.integer(0);
        int d = s.entry(17, s.bootstrap(mh, zero), s.entry(12, s.utf8("value"), s.utf8("I")));
        s.code = DynamicShapes.ldcW(d, 0xac);
        change.accept(s);
        return s.bytes();
    }

    /** The pinned JVM's own reading of the bytes: a format error, as R3-O2 observed for each stopped structure. */
    private static void assertJvmRefuses(String what, byte[] b) {
        ClassLoader loader = new ClassLoader(DynamicConstantTest.class.getClassLoader()) {
            @Override protected Class<?> findClass(String name) throws ClassNotFoundException {
                if (!name.equals("p.G")) { throw new ClassNotFoundException(name); }
                return defineClass(name, b, 0, b.length);
            }
        };
        assertThrows(ClassFormatError.class, () -> Class.forName("p.G", false, loader), what);
    }

    @Test void theStructureAsmReadsIsRequired() throws Exception {
        Map<String, byte[]> stopped = new LinkedHashMap<>();
        stopped.put("no BootstrapMethods", structure(s -> s.classTables = 0));
        stopped.put("two BootstrapMethods", structure(s -> s.classTables = 2));
        stopped.put("one only among f's attributes", structure(s -> { s.classTables = 0; s.methodTable = true; }));
        stopped.put("bytes after it", structure(s -> s.extraBytes = 2));
        stopped.put("a table cut short", structure(s -> s.cutBytes = 2));
        for (Map.Entry<String, byte[]> e : stopped.entrySet()) {
            assertStopsEveryEntry(e.getKey(), e.getValue());
            assertJvmRefuses(e.getKey(), e.getValue());
        }
        // a second table in f's attributes beside the class's one: ASM and the JVM read the class's, and so does CF6
        assertRead("the class's one and f's one", structure(s -> s.methodTable = true));
    }

    @Test void anIndexPastTheTableAndEveryBadReferenceStops() {
        Map<String, byte[]> stopped = new LinkedHashMap<>();
        stopped.put("index past the table", indexPastTable());
        stopped.put("reference 0", reference(s -> 0));
        stopped.put("reference constant_pool_count", reference(s -> -1));
        stopped.put("reference after a CONSTANT_Long", reference(s -> s.longConstant(1L) + 1));
        stopped.put("bootstrap_method_ref 0", badRef());
        for (Map.Entry<String, byte[]> e : stopped.entrySet()) {
            assertStopsEveryEntry(e.getKey(), e.getValue());
            assertJvmRefuses(e.getKey(), e.getValue());
        }
    }

    /** The dynamic entry names bootstrap method 1 of a table of one. */
    private static byte[] indexPastTable() {
        DynamicShapes s = new DynamicShapes("p.G");
        int mh = s.handle();
        int zero = s.integer(0);
        s.bootstrap(mh, zero);
        int d = s.entry(17, 1, s.entry(12, s.utf8("value"), s.utf8("I")));
        s.code = DynamicShapes.ldcW(d, 0xac);
        return s.bytes();
    }

    /** The entry's one argument is {@code index.apply(s)}: -1 is constant_pool_count ({@link DynamicShapes#POOL_COUNT}). */
    private static byte[] reference(java.util.function.ToIntFunction<DynamicShapes> index) {
        DynamicShapes s = new DynamicShapes("p.G");
        int mh = s.handle();
        int d = s.entry(17, s.bootstrap(mh, index.applyAsInt(s)), s.entry(12, s.utf8("value"), s.utf8("I")));
        s.code = DynamicShapes.ldcW(d, 0xac);
        return s.bytes();
    }

    private static byte[] badRef() {
        DynamicShapes s = new DynamicShapes("p.G");
        int zero = s.integer(0);
        int d = s.entry(17, s.bootstrap(0, zero), s.entry(12, s.utf8("value"), s.utf8("I")));
        s.code = DynamicShapes.ldcW(d, 0xac);
        return s.bytes();
    }

    @Test void anUnnamedBootstrapMethodIsNotRead() throws Exception {
        // CF6 reads the references of a method that a CONSTANT_Dynamic entry names, and nothing else of the table.
        assertRead("an unnamed method with a reference 0", structure(s -> s.bootstrap(0, 0)));
    }
}
