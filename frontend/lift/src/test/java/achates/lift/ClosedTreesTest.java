package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.ir.IrValidator;
import achates.ir.IrWriter;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.Opcodes;

/** KS1's class-file conditions and rule 5, independently of any method verdict. */
@Tag("fast")
class ClosedTreesTest {
    private static byte[] cls(String name, String parent, int flags, String... permitted) {
        ClassWriter out = new ClassWriter(0);
        out.visit(Opcodes.V21, flags | Opcodes.ACC_PUBLIC, name, null, parent, null);
        for (String child : permitted) out.visitPermittedSubclass(child);
        out.visitEnd();
        return out.toByteArray();
    }

    private static Map<String, byte[]> tree() {
        Map<String, byte[]> classes = new LinkedHashMap<>();
        classes.put("p.R", cls("p/R", "java/lang/Object", Opcodes.ACC_ABSTRACT, "p/B", "p/N"));
        classes.put("p.B", cls("p/B", "p/R", Opcodes.ACC_FINAL));
        classes.put("p.N", cls("p/N", "p/R", Opcodes.ACC_ABSTRACT, "p/A"));
        classes.put("p.A", cls("p/A", "p/N", Opcodes.ACC_FINAL));
        return classes;
    }

    private static World world(Map<String, byte[]> classes) throws Exception {
        World world = new World(ClassPath.ofClasses(classes), true);
        world.index();
        return world;
    }

    @Test void nodesAreReadFromTheRootAndKeepAttributeOrder() throws Exception {
        World world = world(tree());
        assertTrue(world.trees().node("p/R"));
        assertTrue(world.trees().node("p/N"));
        assertFalse(world.trees().node("p/A"));
        assertEquals(List.of("p/B", "p/N"), world.trees().permitted("p/R"));
        assertTrue(world.trees().sameTree("p/A", "p/B"));
        assertEquals(List.of("p.B", "p.N"), world.record("p/R").permitted());
    }

    @Test void aNodeReachesUnmentionedSiblingsAndNestedVariants() throws Exception {
        World world = world(tree());
        Ir.Lifted method = new Ir.Lifted("p.C#f(Lp/N;)V", Ir.Compiler.assembler,
                List.of(new Ir.Param("x", new Ir.ClassType("p.N"), false, false)), new Ir.Ret(Ir.Type.V, false, false),
                List.of(), List.of(new Ir.ReturnVoid(Optional.empty())));
        List<Ir.ClassRecord> records = ClassSet.records(world, List.of(method), Ir.Compiler.assembler);
        assertEquals(List.of("p.A", "p.B", "p.N", "p.R"), records.stream().map(Ir.ClassRecord::name).toList());
        assertEquals(List.of("p.N", "p.R"), records.stream().filter(Ir.ClassRecord::isSealed).map(Ir.ClassRecord::name).toList());
        assertEquals(List.of(), IrValidator.validate(IrWriter.write(new Ir.Document(List.of(method), records))));
    }

    @Test void everyClosureClauseOpensTheWholeTree() throws Exception {
        for (int defect = 0; defect < 8; defect++) {
            Map<String, byte[]> classes = tree();
            switch (defect) {
                case 0 -> classes.remove("p.A"); // (c): analysed
                case 1 -> classes.put("p.A", cls("p/A", "java/lang/Object", Opcodes.ACC_FINAL)); // (c): super
                case 2 -> classes.put("p.A", cls("p/A", "p/N", 0)); // (d): final or candidate
                case 3 -> classes.put("p.N", cls("p/N", "p/R", Opcodes.ACC_ABSTRACT)); // nonempty list
                case 4 -> classes.put("p.R", cls("p/R", "java/lang/Object", Opcodes.ACC_ABSTRACT, "p/B", "p/B", "p/N")); // (e)
                case 5 -> classes.put("p.R", cls("p/R", "java/lang/Object", 0, "p/B", "p/N")); // abstract
                case 6 -> classes.put("p.N", cls("p/N", "p/R", Opcodes.ACC_ABSTRACT | Opcodes.ACC_INTERFACE, "p/A")); // class
                case 7 -> classes.put("p.A", cls("p/A", "p/N", Opcodes.ACC_FINAL | Opcodes.ACC_ABSTRACT)); // Link
                default -> throw new AssertionError();
            }
            World world = world(classes);
            assertFalse(world.trees().node("p/R"), "defect " + defect);
            assertFalse(world.trees().node("p/N"), "a subtree cannot close itself: defect " + defect);
            assertFalse(world.record("p/R").isSealed());
        }
    }

    @Test void aCandidateWithoutAnObjectRootIsNotANode() throws Exception {
        Map<String, byte[]> classes = tree();
        classes.put("p.R", cls("p/R", "p/Base", Opcodes.ACC_ABSTRACT, "p/B", "p/N"));
        classes.put("p.Base", cls("p/Base", "java/lang/Object", 0));
        assertFalse(world(classes).trees().node("p/N"));
    }
}
