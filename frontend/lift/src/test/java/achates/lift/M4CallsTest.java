package achates.lift;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;
import org.objectweb.asm.ClassWriter;
import org.objectweb.asm.MethodVisitor;
import org.objectweb.asm.Opcodes;

/** Calls of any IR signature, range invariants, JVM resolution/selection, and the complete hierarchy's refusal paths. */
@Tag("fast")
class M4CallsTest {
    private static List<Ir.Call> calls(BlockForm.Lifted method) {
        List<Ir.Call> calls = new ArrayList<>();
        for (var b : method.blocks()) {
            for (var s : b.statements()) {
                if (s instanceof Ir.CallStmt c) calls.add(c.call());
                if (s instanceof Ir.AssignCall c) calls.add(c.call());
            }
        }
        return calls;
    }

    private static BlockForm.Lifted lifted(Built b, String id) throws Exception {
        return assertInstanceOf(BlockForm.Lifted.class, BlockLift.of(BlockLift.m4(b, true, id), id));
    }

    private static List<String> reasons(Built b, String id) throws Exception {
        return BlockLift.reasonsOf(BlockLift.m4(b, true, id), id).stream().map(r -> r.replaceAll("@.*", "")).toList();
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void arrayClassVoidAndNarrowCallsKeepTheirEffectsAndTypes(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    int x;
                    A(byte x) { this.x = x; }
                    static int[] mk(int n) { return new int[n]; }
                    static void fill(int[] a, byte b) { a[0] = b; }
                    static A pass(A a) { return a; }
                    public int add(byte b) { x += b; return x; }
                    static int run(A a, int n) { int[] ar = mk(n); fill(ar, (byte)n); return pass(a).add((byte)ar[0]); }
                    static A nullable() { return pass(null); }
                }
                """);
        var run = lifted(b, "p.A#run(Lp/A;I)I");
        assertEquals(List.of("p.A#mk(I)[I", "p.A#fill([IB)V", "p.A#pass(Lp/A;)Lp/A;", "p.A#add(B)I"), calls(run).stream().map(Ir.Call::target).toList());
        assertEquals(Ir.Dispatch.exact, calls(run).get(3).dispatch().orElseThrow());
        assertEquals(new Ir.Const(new Ir.ClassType("p.A"), "null"), calls(lifted(b, "p.A#nullable()Lp/A;")).get(0).args().get(0));
    }

    @Test void rawOutOfRangeArgumentsAreNotNarrowedOnTheWayIntoTheCallee() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 52
                .method public static b (B)I
                  iload_0
                  ireturn
                .end
                .method public static bad (I)I
                  iload_0
                  invokestatic p/A b (B)I
                  ireturn
                .end
                .method public static cast (I)I
                  iload_0
                  i2b
                  invokestatic p/A b (B)I
                  ireturn
                .end
                """));
        assertEquals(IrInterp.Outcome.returns(200), Jvm.invoke(Jvm.method(b.classes(), "p.A#bad(I)I"), 200));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#b(B)I"), reasons(b, "p.A#bad(I)I"));
        assertEquals("p.A#b(B)I", calls(lifted(b, "p.A#cast(I)I")).get(0).target());
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void rangeProofsIncludeJoinsCopiesMasksReturnsFieldsAndArrayReads(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    boolean flag; byte b; short s; char c;
                    static int z(boolean v) { return v ? 1 : 0; }
                    static int b(byte v) { return v; }
                    static int s(short v) { return v; }
                    static int c(char v) { return v; }
                    static byte rb(int v) { return (byte)v; }
                    static int join(int v) { return z(v > 0); }
                    static int mask(int v) { return z((v & 1) != 0); }
                    static int copy(boolean z, byte b, short s, char c) { return z(z) + b(b) + s(s) + c(c); }
                    static int returns(int v) { return b(rb(v)); }
                    static int fields(A a) { return z(a.flag) + b(a.b) + s(a.s) + c(a.c); }
                    static int arrays(boolean[] z, byte[] b, short[] s, char[] c) { return z(z[0]) + b(b[0]) + s(s[0]) + c(c[0]); }
                    static int loop(int v) { byte b = 1; while (v-- > 0) { b = (byte)(b + 1); } return b(b); }
                }
                """);
        for (String id : List.of("join(I)I", "mask(I)I", "copy(ZBSC)I", "returns(I)I", "fields(Lp/A;)I", "arrays([Z[B[S[C)I", "loop(I)I")) {
            assertFalse(calls(lifted(b, "p.A#" + id)).isEmpty());
        }
    }

    @Test void oneUnboundedAssignmentRemovesTheLocalFromTheRangeInvariant() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 49
                .method public static b (B)I
                  iload_0
                  ireturn
                .end
                .method public static bad (I)I
                  iconst_0
                  istore_1
                  iload_0
                  ifeq done
                  iload_0
                  istore_1
                done:
                  iload_1
                  invokestatic p/A b (B)I
                  ireturn
                .end
                """));
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A#b(B)I"), reasons(b, "p.A#bad(I)I"));
    }

    @Test void aDroppedUnmodeledExceptionConstructorDoesNotShiftTheRangeCheckOfAnotherCall() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 52
                .method public static b (B)I
                  iload_0
                  ireturn
                .end
                .method public static f ()I
                  new java/lang/IllegalStateException
                  dup
                  iconst_0
                  invokespecial java/lang/IllegalStateException <init> (I)V
                  pop
                  iconst_1
                  invokestatic p/A b (B)I
                  ireturn
                .end
                """));
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(I)V"), reasons(b, "p.A#f()I"));
    }

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj"})
    void exactChaSpecialAndInterfaceTargetsComeFromTheJvmLookupRules(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public class A {
                    interface Shape { int area(); }
                    public static final class Sq implements Shape { public int area() { return 4; } }
                    public static class Base { public int f() { return 5; } public final int fixed() { return 6; } }
                    public static final class Sub extends Base { public int special() { return super.f(); } }
                    public static int exact(Sq s) { return s.area(); }
                    public static int cha(Base b) { return b.f(); }
                    public static int iface() { Shape s = new Sq(); return s.area(); }
                    public static int unknown(Shape s) { return s.area(); }
                    public static int fixed(Base b) { return b.fixed(); }
                }
                """);
        assertEquals(Ir.Dispatch.exact, calls(lifted(b, "p.A#exact(Lp/A$Sq;)I")).get(0).dispatch().orElseThrow());
        assertEquals(Ir.Dispatch.cha, calls(lifted(b, "p.A#cha(Lp/A$Base;)I")).get(0).dispatch().orElseThrow());
        assertEquals(Ir.Dispatch.cha, calls(lifted(b, "p.A#iface()I")).get(1).dispatch().orElseThrow());
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A$Sq#area()I"), reasons(b, "p.A#unknown(Lp/A$Shape;)I"));
        assertEquals(Ir.Dispatch.exact, calls(lifted(b, "p.A#fixed(Lp/A$Base;)I")).get(0).dispatch().orElseThrow());
        assertEquals("p.A$Base#f()I", calls(lifted(b, "p.A$Sub#special()I")).get(0).target());
    }

    @Test void anOverrideOutsideTheEntryClosureMakesDispatchAmbiguous() throws Exception {
        Built b = Built.javac(Compile.java("p.A", """
                package p;
                public class A {
                    public static class Base { public int f() { return 5; } }
                    public static final class Unused extends Base { public int f() { return 6; } }
                    public static int use(Base b) { return b.f(); }
                }
                """));
        assertEquals(List.of("UNRESOLVED_DISPATCH"), reasons(b, "p.A#use(Lp/A$Base;)I"));
    }

    @Test void anUnwritableImplementorCannotBeDroppedFromDispatch() throws Exception {
        Map<String, byte[]> classes = new HashMap<>(Compile.java("p.A", """
                package p;
                public class A {
                    public interface Shape { int area(); }
                    public static final class Sq implements Shape { public int area() { return 4; } }
                    public static int use() { Shape s = new Sq(); return s.area(); }
                }
                """));
        ClassWriter cw = new ClassWriter(0);
        cw.visit(Opcodes.V21, Opcodes.ACC_PUBLIC, "p/Bad#Name", null, "java/lang/Object", new String[]{"p/A$Shape"});
        MethodVisitor m = cw.visitMethod(Opcodes.ACC_PUBLIC, "area", "()I", null, null);
        m.visitCode(); m.visitInsn(Opcodes.ICONST_5); m.visitInsn(Opcodes.IRETURN); m.visitMaxs(1, 1); m.visitEnd();
        cw.visitEnd();
        classes.put("p.Bad#Name", cw.toByteArray());
        assertEquals(List.of("UNRESOLVED_DISPATCH"), reasons(Built.javac(classes), "p.A#use()I"));
    }

    @Test void identityAndRecordDynamicCallsHaveTheirOwnReasonsWithoutExternalReasons() throws Exception {
        Built b = Built.javac(Compile.java("p.A", """
                package p;
                public class A {
                    public static final class Box { }
                    public record Pair(int x) { }
                    public static int hash(Box b) { return b.hashCode(); }
                    public static int identity(Box b) { return System.identityHashCode(b); }
                    public static boolean equal(Pair p, Pair q) { return p.equals(q); }
                    public static int get(Pair p) { return p.x(); }
                }
                """));
        assertEquals(List.of("IDENTITY"), reasons(b, "p.A#hash(Lp/A$Box;)I"));
        assertEquals(List.of("IDENTITY"), reasons(b, "p.A#identity(Lp/A$Box;)I"));
        assertEquals(List.of("INVOKEDYNAMIC"), reasons(b, "p.A#equal(Lp/A$Pair;Lp/A$Pair;)Z"));
        assertEquals("p.A$Pair#x()I", calls(lifted(b, "p.A#get(Lp/A$Pair;)I")).get(0).target());
    }
}
