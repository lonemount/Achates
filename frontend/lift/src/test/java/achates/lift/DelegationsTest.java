package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.List;
import java.util.HashMap;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

@Tag("fast")
class DelegationsTest {
    @Test void everyDroppedCallNeedsItsOwnDeclaredConstructorAndNestAndOnlyRawNumericPushes() throws Exception {
        var original = Compile.java("p.Outer", """
                package p;
                public class Outer {
                  static sealed abstract class R permits A { private R() { this(3); } private R(int x) {} }
                  static final class A extends R { A() { super(); } }
                }
                """);
        World world = new World(ClassPath.ofClasses(original), true);
        var caller = world.known("p/Outer$A").node();
        var call = new org.objectweb.asm.tree.MethodInsnNode(org.objectweb.asm.Opcodes.INVOKESPECIAL,
                "p/Outer$R", "<init>", "()V", false);
        assertTrue(world.delegations().call("probe", caller, call));
        call.itf = true;
        assertFalse(world.delegations().call("probe", caller, call));
        call.itf = false; call.desc = "(J)V";
        assertFalse(world.delegations().call("probe", caller, call));
        call.desc = "()V";
        var noNest = new HashMap<>(original);
        var child = ClassFiles.parse("p.Outer$A", original.get("p.Outer$A"));
        child.nestHostClass = null;
        var writer = new org.objectweb.asm.ClassWriter(0); child.accept(writer);
        noNest.put("p.Outer$A", writer.toByteArray());
        World isolated = new World(ClassPath.ofClasses(noNest), true);
        assertTrue(isolated.trees().node("p/Outer$R"));
        assertFalse(isolated.delegations().call("probe", isolated.known("p/Outer$A").node(), call));

        for (boolean cycle : new boolean[] {false, true}) {
            var changed = new HashMap<>(original);
            var root = ClassFiles.parse("p.Outer$R", original.get("p.Outer$R"));
            var ctor = root.methods.stream().filter(m -> m.name.equals("<init>") && m.desc.equals("()V")).findFirst().orElseThrow();
            if (cycle) {
                for (var insn : ctor.instructions.toArray()) if (insn instanceof org.objectweb.asm.tree.MethodInsnNode next) next.desc = "()V";
                for (var insn : ctor.instructions.toArray()) if (insn.getOpcode() == org.objectweb.asm.Opcodes.ICONST_3) ctor.instructions.remove(insn);
            } else {
                for (var insn : ctor.instructions.toArray()) if (insn.getOpcode() == org.objectweb.asm.Opcodes.ICONST_3) {
                    ctor.instructions.set(insn, new org.objectweb.asm.tree.LdcInsnNode(new org.objectweb.asm.ConstantDynamic("value", "I",
                            new org.objectweb.asm.Handle(org.objectweb.asm.Opcodes.H_INVOKESTATIC, "p/Boot", "value",
                                    "(Ljava/lang/invoke/MethodHandles$Lookup;Ljava/lang/String;Ljava/lang/Class;)I", false))));
                }
            }
            var out = new org.objectweb.asm.ClassWriter(0); root.accept(out);
            changed.put("p.Outer$R", out.toByteArray());
            World refused = new World(ClassPath.ofClasses(changed), true);
            assertTrue(refused.trees().node("p/Outer$R"), "constructor behavior does not open the tree");
            assertFalse(refused.delegations().call("probe", refused.known("p/Outer$A").node(), call), cycle ? "cycle" : "dynamic ldc");
        }
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void privateNestedDelegationsDropOnlyTheCallAndPreserveArgumentEffects(String compiler) throws Exception {
        Built b = Built.compile(compiler, "Outer.java", """
                package p;
                public class Outer {
                  static sealed abstract class R permits A {
                    private R(int x) { this(x, 0L); }
                    private R(int x, long y) { this(y, x); }
                    private R(long y, int x) { }
                  }
                  static final class A extends R {
                    int x;
                    A(int[] a) { super(bump(a)); x = 7; }
                    static int bump(int[] a) { a[0] = a[0] + 1; return a[0]; }
                  }
                }
                """);
        String id = "p.Outer$A#<init>([I)V";
        BlockForm.Method method = BlockLift.of(BlockLift.m4(b, true, id), id);
        assertInstanceOf(BlockForm.Lifted.class, method);
        String text = BlockLift.show((BlockForm.Lifted) method);
        assertTrue(text.contains("bump"), text);
        assertTrue(text.contains("this.x := 7"), text);
        assertFalse(text.contains("$R#<init>"), text);
        World world = new World(b.classPath(), true);
        assertTrue(world.trees().node("p/Outer$R"));
        JvmVerifier verifier = new JvmVerifier(world);
        assertTrue(verifier.nest(id, "p/Outer$A", "p/Outer$R"));
        assertFalse(verifier.nest(id, "p/Outer$A", "java/lang/Object"));
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void aStoreAnywhereInTheChainRetainsTheUnmodeledCall(String compiler) throws Exception {
        Built b = Built.compile(compiler, "Outer.java", """
                package p;
                public class Outer {
                  static sealed abstract class R permits A {
                    int state;
                    R() { this(3); }
                    R(int n) { state = n; }
                  }
                  static final class A extends R { A() { super(); } }
                }
                """);
        World world = new World(b.classPath(), true);
        var caller = world.known("p/Outer$A").node();
        var call = new org.objectweb.asm.tree.MethodInsnNode(org.objectweb.asm.Opcodes.INVOKESPECIAL,
                "p/Outer$R", "<init>", "()V", false);
        assertFalse(world.delegations().call("probe", caller, call));
        assertTrue(world.trees().node("p/Outer$R"), "a constructor's behavior does not open its tree");
    }
}
