package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/** Step-3 findings: whole run sets and JVM-selected targets, including a user shadow of Kotlin's library. */
@Tag("fast")
class ReviewFindingsTest {
    @Test void declarationsAboveTheResolvedClassCannotCreateTransitiveOverriding() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/S 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .method public m ()I
                  iconst_0
                  ireturn
                .end
                .class abstract p/A 52
                .super p/S
                .method public <init> ()V
                  aload_0
                  invokespecial p/S <init> ()V
                  return
                .end
                .method m ()I
                  iconst_1
                  ireturn
                .end
                .class q/C 52
                .super p/A
                .method public <init> ()V
                  aload_0
                  invokespecial p/A <init> ()V
                  return
                .end
                .method public m ()I
                  iconst_3
                  ireturn
                .end
                .class p/Use 52
                .method public static f (Lp/A;)I
                  aload_0
                  invokevirtual p/A m ()I
                  ireturn
                .end
                .method public static run ()I
                  new q/C
                  dup
                  invokespecial q/C <init> ()V
                  invokevirtual p/A m ()I
                  ireturn
                .end
                """));
        World world = new World(b.classPath(), true);
        world.index();
        var caller = world.known("p/Use").node();
        var call = new org.objectweb.asm.tree.MethodInsnNode(org.objectweb.asm.Opcodes.INVOKEVIRTUAL, "p/A", "m", "()I", false);
        var target = Dispatch.resolve(world, caller, call);
        assertFalse(target.unresolved());
        assertEquals("p.A#m()I", target.target().id());
        assertEquals(IrInterp.Outcome.returns(1), Jvm.invoke(Jvm.method(b.classes(), "p.Use#run()I")));
    }

    @Test void inheritedPublicMethodCanImplementAnInterfaceWithoutItsDeclaringClassImplementingIt() throws Exception {
        Built b = Built.compile("javac", "Use.java", """
                package p;
                public class Use {
                    interface I { int m(); }
                    public static class S { public int m() { return 4; } }
                    public static final class C extends S implements I { }
                    public static int f() { I i = new C(); return i.m(); }
                }
                """);
        var methods = BlockLift.m4(b, true, "p.Use#f()I");
        var f = assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(methods, "p.Use#f()I"));
        assertTrue(BlockLift.show(f).contains("p.Use$S#m()I"));
        assertEquals(IrInterp.Outcome.returns(4), Jvm.invoke(Jvm.method(b.classes(), "p.Use#f()I")));
    }

    @Test void theOnlyConcreteInterfaceReceiverMustBeWritable() throws Exception {
        for (String cls : List.of("p/Bad#Name", "p/Dup")) {
            Built b = Built.javac(Listing.assemble("""
                    .class interface p/I 52
                    .method public abstract m ()I
                    .end
                    .class p/Use 52
                    .method public static f (Lp/I;)I
                      aload_0
                      invokeinterface p/I m ()I
                      ireturn
                    .end
                    .class %s 52
                    .implements p/I
                    .field public x I
                    .field public x J
                    .method public m ()I
                      iconst_1
                      ireturn
                    .end
                    """.formatted(cls)));
            assertEquals(List.of("UNRESOLVED_DISPATCH@1"), BlockLift.reasonsOf(BlockLift.m4(b, true, "p.Use#f(Lp/I;)I"), "p.Use#f(Lp/I;)I"));
        }
    }

    @Test void throwableConstructorsAreNotCalleesButAnExplicitConstructorEntryIsKept() throws Exception {
        Built b = Built.compile("javac", "Use.java", """
                package p;
                public class Use {
                    static class Bad extends RuntimeException { int x; Bad() { x = 1; } }
                    static class Good extends RuntimeException { Good() {} }
                    static int bad() { throw new Bad(); }
                    static int good() { throw new Good(); }
                }
                """);
        for (String name : List.of("bad", "good")) {
            var run = BlockLift.m4(b, true, "p.Use#" + name + "()I");
            assertEquals(List.of("p.Use#" + name + "()I"), run.stream().map(BlockForm.Method::id).toList());
        }
        var explicit = BlockLift.m4(b, true, "p.Use$Bad#<init>()V");
        assertEquals(List.of("p.Use$Bad#<init>()V"), explicit.stream().map(BlockForm.Method::id).toList());
    }

    @Test void aUserIntrinsicsCallIsOrdinaryWithoutThePinAndStopsWithIt() throws Exception {
        Built raw = Built.javac(Listing.assemble("""
                .class kotlin/jvm/internal/Intrinsics 52
                .method public static checkNotNull (Ljava/lang/Object;)V
                  aload_0
                  checkcast [I
                  iconst_0
                  bipush 42
                  iastore
                  return
                .end
                .class p/Use 52
                .method public static f ([I)I
                  aload_0
                  invokestatic kotlin/jvm/internal/Intrinsics checkNotNull (Ljava/lang/Object;)V
                  aload_0
                  iconst_0
                  iaload
                  ireturn
                .end
                """));
        var stop = assertThrows(LiftFailure.class, () -> BlockLift.m4(new Built("javac", raw.compiler(), raw.classes(),
                Compile.classPath("kotlinc", raw.classes())), true, "p.Use#f([I)I"));
        assertTrue(stop.getMessage().startsWith("class path: P2k: <in-memory>!/kotlin/jvm/internal/Intrinsics.class: "), stop.getMessage());
        var run = BlockLift.m4(raw, true, "p.Use#f([I)I");
        assertEquals(List.of("UNKNOWN_EXTERNAL:kotlin.jvm.internal.Intrinsics#checkNotNull(Ljava/lang/Object;)V@1"), BlockLift.reasonsOf(run, "p.Use#f([I)I"));
        assertEquals(2, run.size());
    }
}
