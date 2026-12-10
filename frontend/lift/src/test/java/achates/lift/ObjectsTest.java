package achates.lift;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/**
 * The lifter of M4 (M4-T1c) one rule at a time, from {@code docs/ir-spec.md} sections 6 and 7: L30 (class types and {@code this}), L31
 * ({@code new}), L32 ({@code getfield} and {@code putfield}), L33 (constructors), L12 at M4 (the frames of a constructor and of a join), L35 to L37
 * ({@code athrow}, {@code checkcast}, {@code if_acmp<cond>}) and L38 (statics), each on the output of {@code javac} and {@code ecj} (and of
 * {@code kotlinc} where it writes the same shape differently) and on class files that no compiler writes (the listings of {@link Listing}). The
 * block form is read as text ({@link BlockLift#show(BlockForm.Lifted)}), and every lifted block form passes {@link BlockCheck}. The calls of instance
 * methods that are not constructors and the widened static calls are M4-T2a's: a method that has one is refused with the reason of the instruction.
 */
@Tag("fast")
class ObjectsTest {
    private static Built javac(String source) {
        return Built.javac(Compile.java("p.A", source));
    }

    /** The block form of a lifted method (the dialect of M4, with the closure), one line for each block. */
    private static String lift(Built b, String id) throws Exception {
        BlockForm.Method m = BlockLift.of(BlockLift.m4(b, true, id), id);
        assertTrue(m instanceof BlockForm.Lifted, b + ": " + id + " should be lifted, got " + m);
        return BlockLift.show((BlockForm.Lifted) m);
    }

    private static BlockForm.Lifted liftedMethod(Built b, String id) throws Exception {
        return (BlockForm.Lifted) BlockLift.of(BlockLift.m4(b, true, id), id);
    }

    /** The reasons of a refused method, as {@code CODE[:detail][@offset]}; the closure is on, as in a document. */
    private static List<String> reasons(Built b, String id) throws Exception {
        List<String> out = new java.util.ArrayList<>();
        BlockForm.Method m = BlockLift.of(BlockLift.m4(b, true, id), id);
        assertTrue(m instanceof BlockForm.Refused, b + ": " + id + " should be refused, got " + m);
        for (Ir.Reason r : ((BlockForm.Refused) m).record().reasons()) {
            out.add(r.code() + r.detail().map(d -> ":" + d).orElse("") + r.at().map(a -> "@" + a).orElse(""));
        }
        return out;
    }

    private static final String POINT = """
            package p;
            public final class A {
                int x; int y; int[] w; A next; long z; boolean f; byte b; short s; char c;
                public A() { }
                public A(int x) { this.x = x; }
                public A(int x, int y) { this(x); this.y = y; }
                public int get() { return x; }
                public void set(int v) { this.x = v; }
                static int sum(A p, A q) { return p.x + q.x; }
                static A make(int k) { return new A(k); }
                static A make2(int a, int b) { return new A(a, b); }
                static A viaNull() { A a = null; return a; }
                static int len(A p) { return p.w.length; }
                static A nextOf(A p) { return p.next; }
                static void link(A p, A q) { p.next = q; }
                static void clear(A p) { p.next = null; }
                static long wide(A p) { return p.z; }
                static boolean flag(A p) { return p.f; }
                static int bits(A p) { return p.b + p.s + p.c; }
                static void setBits(A p, int v) { p.f = v > 0; p.b = (byte) v; p.s = (short) v; p.c = (char) v; }
            }
            """;

    // ---- L30: class types and this

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void theReceiverIsTheFirstParameterAndAFieldIsReadAfterItsCheck(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        BlockForm.Lifted get = liftedMethod(b, "p.A#get()I");
        assertEquals(List.of("this:Lp/A;"), get.params().stream().map(p -> p.name() + ":" + p.type()).toList());
        assertEquals("0: check.nonnull(this); t1 := this.x; return t1 -> exit\n", lift(b, "p.A#get()I"));
        assertEquals("0: check.nonnull(this); this.x := v; return -> exit\n", lift(b, "p.A#set(I)V"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aFieldOfAnArgumentIsReadAndWrittenThroughItsOwnCheck(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        assertEquals("0: check.nonnull(p); t1 := p.x; check.nonnull(q); t2 := q.x; return (t1 + t2) -> exit\n", lift(b, "p.A#sum(Lp/A;Lp/A;)I"));
        assertEquals("0: check.nonnull(p); t1 := p.next; return t1 -> exit\n", lift(b, "p.A#nextOf(Lp/A;)Lp/A;"));
        assertEquals("0: check.nonnull(p); p.next := q; return -> exit\n", lift(b, "p.A#link(Lp/A;Lp/A;)V"));
        assertEquals("0: check.nonnull(p); t1 := p.w; check.nonnull(t1); return alen(t1) -> exit\n", lift(b, "p.A#len(Lp/A;)I"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNullThatIsStoredToAFieldIsTheConstantOfTheFieldsType(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        // L22: a null entry is typed by its consumer; for a putfield value, the type of the field (a class here)
        assertEquals("0: check.nonnull(p); p.next := null:Lp/A;; return -> exit\n", lift(b, "p.A#clear(Lp/A;)V"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNullInALocalOfAClassTypeIsTheConstantOfThatType(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        // `A a = null; return a;`: the slot holds only null, so no statement stores it (L22) and the return is the constant of the return type
        String blocks = lift(b, "p.A#viaNull()Lp/A;");
        assertEquals("0: return null:Lp/A; -> exit\n", blocks);
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void theNarrowAndWideFieldsAreReadAsTheirAccessType(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        assertEquals("0: check.nonnull(p); t1 := p.z; return t1 -> exit\n", lift(b, "p.A#wide(Lp/A;)J"));
        // a boolean field is read as an int and narrowed by the return (L7, section 1)
        BlockForm.Lifted flag = liftedMethod(b, "p.A#flag(Lp/A;)Z");
        assertEquals(List.of("t1:I"), flag.locals().stream().map(l -> l.name() + ":" + l.type()).toList());
        assertEquals("0: check.nonnull(p); t1 := p.f; return toBool(t1) -> exit\n", lift(b, "p.A#flag(Lp/A;)Z"));
        // the store writes the int; the field type narrows it (section 1): the lifter writes no conversion of its own beyond the source's casts
        String set = lift(b, "p.A#setBits(Lp/A;I)V");
        assertTrue(set.contains("p.b := i2b(v)") && set.contains("p.s := i2s(v)") && set.contains("p.c := i2c(v)"), set);
    }

    // ---- L31 and L33: new and constructors

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNewIsAnAssignmentAtTheNewAndTheConstructorIsACallAtTheInvokespecial(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        assertEquals("0: t1 := new p.A; call p.A#<init>(I)V(t1, k); return t1 -> exit\n", lift(b, "p.A#make(I)Lp/A;"));
        assertEquals("0: t1 := new p.A; call p.A#<init>(II)V(t1, a, b); return t1 -> exit\n", lift(b, "p.A#make2(II)Lp/A;"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void objectInitIsNoStepAndAThisCallIsACallOnThis(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", POINT);
        assertEquals("0: return -> exit\n", lift(b, "p.A#<init>()V"));
        assertEquals("0: check.nonnull(this); this.x := x; return -> exit\n", lift(b, "p.A#<init>(I)V"));
        assertEquals("0: call p.A#<init>(I)V(this, x); check.nonnull(this); this.y := y; return -> exit\n", lift(b, "p.A#<init>(II)V"));
        BlockForm.Method m = BlockLift.of(BlockLift.m4(b, false, "p.A#<init>(II)V"), "p.A#<init>(II)V");
        assertTrue(m instanceof BlockForm.Refused, "without the closure the constructor it calls is no callee of the run: " + m);
    }

    @Test
    void theCallOfAConstructorHasTheDispatchExact() throws Exception {
        Built b = javac(POINT);
        BlockForm.Lifted make = liftedMethod(b, "p.A#make(I)Lp/A;");
        Ir.CallStmt call = (Ir.CallStmt) make.blocks().get(0).statements().get(1);
        assertEquals(java.util.Optional.of(Ir.Dispatch.exact), call.call().dispatch());
    }

    // ---- the lines, the names and the order of the locals

    @Test
    void theStatementsOfAnInstructionCarryItsLineAndTheTemporariesAreNamedInOrder() throws Exception {
        Built b = javac("package p;\n"
                + "public final class A {\n"
                + "    int x;\n"
                + "    A next;\n"
                + "    static int f(A p) {\n"
                + "        int a = p.x;\n"
                + "        A n = p.next;\n"
                + "        return a + n.x;\n"
                + "    }\n"
                + "}\n");
        BlockForm.Lifted f = liftedMethod(b, "p.A#f(Lp/A;)I");
        List<Integer> lines = new java.util.ArrayList<>();
        for (Ir.Code c : f.blocks().get(0).statements()) {
            lines.add(switch (c) {
                case Ir.Assign a -> a.line().orElse(-1);
                case Ir.CheckNonNull k -> k.line().orElse(-1);
                case Ir.Return r -> r.line().orElse(-1);
                default -> -2;
            });
        }
        // each source line gives its check, the read into a temporary and the store into the variable (lines 6 and 7), and the return line its check, read and return
        assertEquals(List.of(6, 6, 6, 7, 7, 7, 8, 8, 8), lines);
        // the debug names are the source's where the LocalVariableTable has them (a, n), and the temporaries are t1, t2, t3 in the order of their creation
        assertEquals("0: check.nonnull(p); t1 := p.x; a := t1; check.nonnull(p); t2 := p.next; n := t2; check.nonnull(n); t3 := n.x; return (a + t3) -> exit\n", BlockLift.show(f));
    }

    // ---- L15 and L12 at M4: joins, stack variables of a class type, the frames of a constructor

    private static final String JOINS = """
            package p;
            public final class A {
                int x;
                A(int x) { this.x = x; }
                static A pick(boolean c, A a, A b) { return c ? a : b; }
                static int pickX(boolean c, A a, A b) { A p = c ? a : b; return p.x; }
                static int maybe(boolean c, A a) { A p = c ? a : null; return p == null ? -1 : p.x; }
                static A cond(int k) { return new A(k > 0 ? k : -k); }
                static int nullOrNot(A a) { if (a != null) { return a.x; } return 0; }
                static int nullFirst(A a) { return null == a ? 7 : a.x; }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aClassOnTheStackAtAJoinCrossesItAsAStackVariableOfItsType(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", JOINS);
        BlockForm.Lifted pick = liftedMethod(b, "p.A#pick(ZLp/A;Lp/A;)Lp/A;");
        // the join has one entry, a class, so the method has the stack variable s0 of the class type (L15); the arms assign it
        assertTrue(pick.locals().stream().anyMatch(l -> l.name().equals("s0") && l.type().equals(Ir.Type.valueOf("Lp/A;"))), BlockLift.show(pick) + pick.locals());
        BlockForm.Lifted make = liftedMethod(b, "p.A#cond(I)Lp/A;");
        // `new A(k > 0 ? k : -k)`: the new object, twice, and the argument cross the join (L31): the allocation is written at the new, before the branch
        assertTrue(make.blocks().get(0).statements().get(0) instanceof Ir.Assign a && a.value() instanceof Ir.New, BlockLift.show(make));
        assertTrue(make.locals().stream().filter(l -> l.type().equals(Ir.Type.valueOf("Lp/A;"))).count() >= 3, make.locals().toString());
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void twoClassesThatMergeAreNoLongerAnObjectClassType(String compiler) throws Exception {
        // two classes at a join merge to another reference (L30), so reading the merged value through an aload is refused (L22)
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static class Base { int x; }
                    static final class D1 extends Base { }
                    static final class D2 extends Base { }
                    static int f(boolean c) { Base b = c ? new D1() : new D2(); return b.x; }
                }
                """);
        List<String> reasons = reasons(b, "p.A#f(Z)I");
        assertTrue(reasons.stream().anyMatch(r -> r.startsWith("UNSUPPORTED_INSN:")), reasons.toString());
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aTestOfAClassAgainstNullIsANullcmpWhichSideTheNullIsOn(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", JOINS);
        String a = lift(b, "p.A#nullOrNot(Lp/A;)I");
        assertTrue(a.contains("(a == null)") || a.contains("(a != null)"), a);
        // `null == a`: javac writes aconst_null, aload, if_acmpne (decision "M3-T1c-nullcmp"); the lifter sorts it as ifnonnull of a (L37)
        String first = lift(b, "p.A#nullFirst(Lp/A;)I");
        assertTrue(first.contains("(a == null)") || first.contains("(a != null)"), first);
        assertTrue(!first.contains("IDENTITY"), first);
    }

    @Test
    void aConstructorThatBranchesBeforeTheSuperConstructorHasTheFramesOfUninitializedThis() throws Exception {
        for (String compiler : List.of("javac", "ecj")) {
            Built b = Built.compile(compiler, "A.java", """
                    package p;
                    public final class A {
                        static class Base { int x; Base(int x) { this.x = x; } }
                        static final class D extends Base {
                            D(boolean c) { super(c ? 1 : 2); }
                        }
                        static D make(boolean c) { return new D(c); }
                    }
                    """);
            // the stack at the join holds uninitializedThis and an int; this crosses the join as a stack variable of D (L30, L15), and D.<init> calls Base.<init>(I)V on it
            BlockForm.Lifted d = liftedMethod(b, "p.A$D#<init>(Z)V");
            assertTrue(d.locals().stream().anyMatch(l -> l.type().equals(Ir.Type.valueOf("Lp/A$D;"))), compiler + ": " + BlockLift.show(d) + d.locals());
            assertTrue(BlockLift.show(d).contains("call p.A$Base#<init>(I)V(s0,"), compiler + ": " + BlockLift.show(d));
        }
    }

    @Test
    void aFieldWrittenBeforeTheSuperConstructorOfAnInnerClassIsLifted() throws Exception {
        // javac writes this$0 before super(): a putfield of this while it is uninitialized (L32 "The receiver is this in a constructor")
        Built b = javac("""
                package p;
                public final class A {
                    int v;
                    final class In { int g() { return v; } }
                    A() { }
                    static In make(A a) { return a.new In(); }
                }
                """);
        BlockForm.Lifted init = liftedMethod(b, "p.A$In#<init>(Lp/A;)V");
        String outer = init.params().get(1).name(); // this$0, sanitized (2.5)
        assertEquals("this_0", outer);
        assertEquals("0: check.nonnull(this); this.this$0 := this_0; return -> exit\n", BlockLift.show(init));
    }

    // ---- section 7: the reasons of objects (step 1, the type rows of step 3, the callees of step 4)

    /** The codes of the reasons, with their details and without the offsets: for a row whose offset is not the point. */
    private static List<String> codes(Built b, String id) throws Exception {
        return reasons(b, id).stream().map(r -> r.contains("@") ? r.substring(0, r.lastIndexOf('@')) : r).toList();
    }

    private static final String TYPES = """
            package p;
            public final class A {
                interface Shape { }
                static abstract class Abs { int x; }
                static final class Sq implements Shape { int s; }
                static final class E extends RuntimeException { int code; E(int c) { code = c; } }
                static int str(String s) { return 1; }
                static int obj(Object o) { return 1; }
                static int arrs(Sq[] a) { return 1; }
                static int shape(Shape s) { return 1; }
                static int abs(Abs a) { return 1; }
                static Object ret(int k) { return null; }
                int self() { return 1; }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aTypeThatIsNoObjectClassIsRefusedAndAnInterfaceOrAnAbstractClassIsAnObjectClass(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", TYPES);
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/String;"), reasons(b, "p.A#str(Ljava/lang/String;)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/Object;"), reasons(b, "p.A#obj(Ljava/lang/Object;)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:[Lp/A$Sq;"), reasons(b, "p.A#arrs([Lp/A$Sq;)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/Object;"), reasons(b, "p.A#ret(I)Ljava/lang/Object;"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#shape(Lp/A$Shape;)I"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#abs(Lp/A$Abs;)I"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#self()I"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void anInstanceMethodOfAThrowableClassIsRefusedForItsThis(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", TYPES);
        // and its field write is no linked putfield: the owner is no object class (L32)
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$E;", "UNSUPPORTED_INSN:putfield@6"), reasons(b, "p.A$E#<init>(I)V"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNewOfAClassThatIsNoFinalOrPlainObjectClassIsRefused(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static final class E extends RuntimeException { int code; E(int c) { code = c; } }
                    static Object boxed() { return new Object(); }
                    static int obj() { new Object(); return 1; }
                    static int list() { new java.util.ArrayList<Integer>(); return 1; }
                    static int app(int k) { new E(k); return 1; }
                    static int err() { throw new Error("x"); }
                }
                """);
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/Object;", "UNSUPPORTED_INSN:new", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V"), codes(b, "p.A#boxed()Ljava/lang/Object;"));
        // a platform class that is no predefined exception: the new, and its constructor, which has no record (7.1)
        assertEquals(List.of("UNSUPPORTED_INSN:new", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V"), codes(b, "p.A#obj()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new", "UNKNOWN_EXTERNAL:java.util.ArrayList#<init>()V"), codes(b, "p.A#list()I"));
        // an analysed throwable class that is not modeled (its constructor has a field write): UNSUPPORTED_TYPE at the new, and its constructor is no model either
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$E;", "UNKNOWN_EXTERNAL:p.A$E#<init>(I)V"), codes(b, "p.A#app(I)I"));
        // Error is no model: the new, and the constructor with the text of its message, which is a text entry all the same (L29)
        assertEquals(List.of("UNSUPPORTED_INSN:new", "UNKNOWN_EXTERNAL:java.lang.Error#<init>(Ljava/lang/String;)V"), codes(b, "p.A#err()I"));
    }

    @Test
    void aNewOfAnAbstractClassOrAnInterfaceIsRefusedAndOfAPlainOrFinalClassIsLifted() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class abstract p/Abs 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class p/Plain 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class interface p/I 52
                .class p/A 52
                .method public static abs ()I
                  new p/Abs
                  dup
                  invokespecial p/Abs <init> ()V
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static plain ()I
                  new p/Plain
                  dup
                  invokespecial p/Plain <init> ()V
                  pop
                  iconst_1
                  ireturn
                .end
                .method public static iface ()I
                  new p/I
                  pop
                  iconst_1
                  ireturn
                .end
                """));
        // the abstract class and the interface are object classes (types), but the JVM throws InstantiationError at their new: UNSUPPORTED_INSN:new
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#abs()I"));
        assertEquals(List.of("UNSUPPORTED_INSN:new@0"), reasons(b, "p.A#iface()I"));
        // the plain class: the new is the assignment, the constructor its call, and the pop drops the copy that the dup left
        assertEquals("0: t1 := new p.Plain; call p.Plain#<init>()V(t1); return 1 -> exit\n", lift(b, "p.A#plain()I"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aFieldOfATypeTheIrHasNotOrOneThatIsNotLinkedIsRefusedAtTheInstruction(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static final class P { float f; String s; A[] arr; private int hidden; int[][] rows; }
                    static float flt(P p) { return p.f; }
                    static int str(P p) { return p.s == null ? 1 : 2; }
                    static int arr(P p) { return p.arr == null ? 1 : 2; }
                    static int hidden(P p) { return p.hidden; }
                    static int rows(P p) { return p.rows.length; }
                }
                """);
        assertTrue(codes(b, "p.A#flt(Lp/A$P;)F").contains("FLOAT:F"), codes(b, "p.A#flt(Lp/A$P;)F").toString());
        assertTrue(codes(b, "p.A#str(Lp/A$P;)I").contains("UNSUPPORTED_TYPE:Ljava/lang/String;"), codes(b, "p.A#str(Lp/A$P;)I").toString());
        assertTrue(codes(b, "p.A#arr(Lp/A$P;)I").contains("UNSUPPORTED_TYPE:[Lp/A;"), codes(b, "p.A#arr(Lp/A$P;)I").toString());
        // a private field of another class (a nestmate): not linked (L32 leaves the nest out)
        assertEquals(List.of("UNSUPPORTED_INSN:getfield"), codes(b, "p.A#hidden(Lp/A$P;)I"));
        assertTrue(lift(b, "p.A#rows(Lp/A$P;)I").contains("alen"), "an array of arrays is a type");
    }

    @Test
    void aFieldThatIsStaticMissingFinalOutsideAConstructorOrOfAnotherClassIsRefused() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 52
                .field public static s I
                .field public final k I
                .field public v I
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  aload_0
                  iconst_1
                  putfield p/A k I
                  return
                .end
                .method public static viaStatic (Lp/A;)I
                  aload_0
                  getfield p/A s I
                  ireturn
                .end
                .method public static missing (Lp/A;)I
                  aload_0
                  getfield p/A nope I
                  ireturn
                .end
                .method public static wrongType (Lp/A;)I
                  aload_0
                  getfield p/A v J
                  l2i
                  ireturn
                .end
                .method public static finalOutside (Lp/A;)V
                  aload_0
                  iconst_1
                  putfield p/A k I
                  return
                .end
                .method public static finalInside (Lp/A;)V
                  aload_0
                  iconst_1
                  putfield p/A v I
                  return
                .end
                .method public static ofObject (Ljava/lang/Object;)I
                  aload_0
                  getfield java/lang/Object zz I
                  ireturn
                .end
                """));
        assertEquals(List.of("UNSUPPORTED_INSN:getfield@1"), reasons(b, "p.A#viaStatic(Lp/A;)I"));
        assertEquals(List.of("UNSUPPORTED_INSN:getfield@1"), reasons(b, "p.A#missing(Lp/A;)I"));
        assertEquals(List.of("UNSUPPORTED_INSN:getfield@1"), reasons(b, "p.A#wrongType(Lp/A;)I"));
        assertEquals(List.of("UNSUPPORTED_INSN:putfield@2"), reasons(b, "p.A#finalOutside(Lp/A;)V"));
        assertEquals("0: check.nonnull(p0); p0.v := 1; return -> exit\n", lift(b, "p.A#finalInside(Lp/A;)V"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Ljava/lang/Object;", "UNSUPPORTED_INSN:getfield@1"), reasons(b, "p.A#ofObject(Ljava/lang/Object;)I"));
        // the final field is written by the constructor of its own class
        assertEquals("0: check.nonnull(this); this.k := 1; return -> exit\n", lift(b, "p.A#<init>()V"));
    }

    // ---- L35: a fresh exception

    private static final String EXCEPTIONS = """
            package p;
            public final class A {
                static final class MyExn extends RuntimeException { MyExn() { super(); } MyExn(String m) { super(m); } }
                static final class Deep extends IllegalStateException { Deep() { super("deep"); } }
                static final class Odd extends RuntimeException { Odd(int c) { super("odd"); } }
                static final class Io extends java.io.IOException { Io() { super(); } }
                static int pre(int a) { if (a < 0) throw new IllegalArgumentException("neg"); return a; }
                static void bare(int a) { if (a > 5) throw new IllegalStateException(); }
                static void app(int a) { if (a > 5) throw new MyExn("m"); if (a < 0) throw new MyExn(); }
                static void deep(int a) { if (a > 5) throw new Deep(); }
                static void odd(int a) { if (a > 5) throw new Odd(a); }
                static void io(int a) throws java.io.IOException { if (a > 5) throw new Io(); }
                static void err(int a) { if (a > 5) throw new StackOverflowError(); }
                static int stored(int a) { RuntimeException e = new RuntimeException("x"); throw e; }
                static int pick(boolean c) { throw new IllegalStateException(c ? "a" : "b"); }
                static void dropped(int a) { new IllegalStateException("x"); }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void aNewOfAModeledExceptionClassThatIsThrownIsOneStatementWithTheClass(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", EXCEPTIONS);
        // new E; dup; ldc "neg"; invokespecial E.<init>(String)V; athrow is the one statement throw: no value, no message, no constructor call (L35)
        String pre = lift(b, "p.A#pre(I)I");
        assertTrue(pre.contains("throw java.lang.IllegalArgumentException"), pre);
        assertTrue(!pre.contains("call") && !pre.contains("new"), pre);
        assertTrue(lift(b, "p.A#bare(I)V").contains("throw java.lang.IllegalStateException"));
        String app = lift(b, "p.A#app(I)V");
        assertTrue(app.contains("throw p.A$MyExn"), app);
        // a class whose constructors are trivial and whose superclass chain reaches a predefined class through analysed classes: modeled (2.6)
        assertTrue(lift(b, "p.A#deep(I)V").contains("throw p.A$Deep"));
        // a block that throws ends with the terminator exit, as a return does (13.1)
        BlockForm.Lifted bare = liftedMethod(b, "p.A#bare(I)V");
        assertEquals(2, bare.blocks().stream().filter(x -> x.terminator() instanceof BlockForm.Exit).count(), BlockLift.show(bare));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void anExceptionClassThatIsNotModeledIsRefusedAtItsNew(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", EXCEPTIONS);
        // Odd's constructor takes an int: not trivial (L35), so Odd is no modeled class; its new is UNSUPPORTED_TYPE and its constructor has no model (7.1)
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$Odd;", "UNKNOWN_EXTERNAL:p.A$Odd#<init>(I)V"), codes(b, "p.A#odd(I)V"));
        // Io extends java.io.IOException: the chain passes a class that is neither analysed nor predefined (2.6)
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A$Io;", "UNKNOWN_EXTERNAL:p.A$Io#<init>()V"), codes(b, "p.A#io(I)V"));
        // a platform exception that is not predefined, Error included: no model throws an Error (assumptions.md section 5)
        assertEquals(List.of("UNSUPPORTED_INSN:new", "UNKNOWN_EXTERNAL:java.lang.StackOverflowError#<init>()V"), codes(b, "p.A#err(I)V"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void anExceptionEntryThatSomethingElseUsesIsRefusedByTheTypeRows(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", EXCEPTIONS);
        // E e = new E(..); throw e: the astore uses the entry, the aload reads a slot of another reference (L22), and the athrow has no exception entry
        List<String> stored = codes(b, "p.A#stored(I)I");
        assertEquals(List.of("UNSUPPORTED_INSN:astore", "UNSUPPORTED_INSN:aload", "UNSUPPORTED_INSN:athrow"), stored);
        // the message of the exception chosen by a branch: the ldc is not followed by the constructor in its block (L29), so it is refused (step 1)
        assertEquals(List.of("UNSUPPORTED_INSN:ldc", "UNSUPPORTED_INSN:ldc"), codes(b, "p.A#pick(Z)I"));
    }

    @Test
    void anExceptionEntryOnTheStackAtTheEndOrTheStartOfABlockIsRefused() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/B 52
                .method public static takes (I)V
                  return
                .end
                .method public static droppedUnmodeled (I)V
                  new java/lang/IllegalStateException
                  dup
                  iload_0
                  invokespecial java/lang/IllegalStateException <init> (I)V
                  pop
                  return
                .end
                .method public static twice ()V
                  new java/lang/IllegalStateException
                  dup
                  dup
                  invokespecial java/lang/IllegalStateException <init> ()V
                  pop
                  athrow
                .end
                .class p/A 52
                .method public static f (I)V
                  new java/lang/IllegalStateException
                  dup
                  iload_0
                  ifeq L1
                  invokespecial java/lang/IllegalStateException <init> ()V
                  athrow
                L1:
                  invokespecial java/lang/IllegalStateException <init> ()V
                  athrow
                .end
                .method public static nullThrown ()V
                  aconst_null
                  athrow
                .end
                .method public static paramThrown (Lp/A;)V
                  aload_0
                  athrow
                .end
                .method public static unfinished ()V
                  new java/lang/IllegalStateException
                  athrow
                .end
                .method public static asArgument ()V
                  new java/lang/IllegalStateException
                  dup
                  invokespecial java/lang/IllegalStateException <init> ()V
                  invokestatic p/B takes (I)V
                  return
                .end
                .method public static unmodeledConstructor (I)V
                  new java/lang/IllegalStateException
                  dup
                  iload_0
                  invokespecial java/lang/IllegalStateException <init> (I)V
                  athrow
                .end
                """));
        // the stack holds the entry twice at the ifeq (the last instruction of block 0) and at the start of each block that follows
        // (and in each of those blocks the athrow has no exception entry: the entry the block starts with is no entry of the lifter's)
        assertEquals(List.of("UNSUPPORTED_INSN:ifeq@5", "UNSUPPORTED_INSN:invokespecial@8", "UNSUPPORTED_INSN:athrow@11", "UNSUPPORTED_INSN:invokespecial@12",
                "UNSUPPORTED_INSN:athrow@15"), reasons(b, "p.A#f(I)V"));
        assertEquals(List.of("UNSUPPORTED_INSN:athrow@1"), reasons(b, "p.A#nullThrown()V"));
        assertEquals(List.of("UNSUPPORTED_INSN:athrow@1"), reasons(b, "p.A#paramThrown(Lp/A;)V"));
        // an exception that no modeled constructor has run on is no initialized entry (L35)
        assertEquals(List.of("UNSUPPORTED_INSN:athrow@3"), reasons(b, "p.A#unfinished()V"));
        // the entry as an argument of a call is a use that L35 does not list
        // The void callee now has a model; the unsupported use of the exception entry still refuses this caller.
        assertEquals(List.of("UNSUPPORTED_INSN:invokestatic@7"), reasons(b, "p.A#asArgument()V"));
        // two copies, one initialized: every copy is initialized together (the one athrow leaves the other), and the stack then holds the second at the athrow only
        // (the pop drops the entry that the constructor did not initialize first: every copy is initialized together, so the athrow has one)
        assertEquals("0: throw java.lang.IllegalStateException -> exit\n", lift(b, "p.B#twice()V"));
        // a constructor that L35 does not model (the descriptor): the entry stays uninitialized, so the athrow is refused, beside the callee that has no model (step 4)
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(I)V@5", "UNSUPPORTED_INSN:athrow@8"), reasons(b, "p.A#unmodeledConstructor(I)V"));
        // dropped, the unmodeled constructor on an exception entry is only the callee that has no model: no crash, no statement for it
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(I)V@5"), reasons(b, "p.B#droppedUnmodeled(I)V"));
    }

    // ---- L36: checkcast, and L37: if_acmp<cond>

    private static final String CASTS = """
            .class interface p/Shape 52
            .class p/Sq 52
            .implements p/Shape
            .field public s I
            .method public <init> ()V
              aload_0
              invokespecial java/lang/Object <init> ()V
              return
            .end
            .class p/A 52
            .method public static up (Lp/Sq;)I
              aload_0
              checkcast p/Shape
              checkcast p/Sq
              getfield p/Sq s I
              ireturn
            .end
            .method public static down (Lp/Shape;)I
              aload_0
              checkcast p/Sq
              getfield p/Sq s I
              ireturn
            .end
            .method public static toObject (Lp/Sq;)I
              aload_0
              checkcast java/lang/Object
              pop
              iconst_1
              ireturn
            .end
            .method public static ofNull ()I
              aconst_null
              checkcast p/Sq
              pop
              iconst_2
              ireturn
            .end
            .method public static sameClass (Lp/Sq;)I
              aload_0
              checkcast p/Sq
              getfield p/Sq s I
              ireturn
            .end
            .method public static toArray ([[I)I
              aload_0
              checkcast [Ljava/lang/Object;
              arraylength
              ireturn
            .end
            .method public static badArray ([I)I
              aload_0
              checkcast [Ljava/lang/Object;
              arraylength
              ireturn
            .end
            .method public static unknown (Lp/Sq;)I
              aload_0
              checkcast p/Missing
              pop
              iconst_1
              ireturn
            .end
            """;

    @Test
    void aCastThatCannotThrowIsNoStatementAndAnyOtherIsRefused() throws Exception {
        Built b = Built.javac(Listing.assemble(CASTS));
        // an upcast through the interface and back is a cast that the analysis shows cannot throw: the second cast is of a Sq to Sq (L36)
        assertEquals("0: check.nonnull(p0); t1 := p0.s; return t1 -> exit\n", lift(b, "p.A#up(Lp/Sq;)I"));
        assertEquals(List.of("UNSUPPORTED_INSN:checkcast@1"), reasons(b, "p.A#down(Lp/Shape;)I"));
        assertEquals("0: return 1 -> exit\n", lift(b, "p.A#toObject(Lp/Sq;)I"));
        assertEquals("0: return 2 -> exit\n", lift(b, "p.A#ofNull()I"));
        assertEquals("0: check.nonnull(p0); t1 := p0.s; return t1 -> exit\n", lift(b, "p.A#sameClass(Lp/Sq;)I"));
        // an int[][] is an Object[]: kotlinc writes this cast before an arraylength (decision "M3-S2", item 9)
        assertEquals("0: check.nonnull(p0); return alen(p0) -> exit\n", lift(b, "p.A#toArray([[I)I"));
        // an int[] is no Object[]: the cast can throw
        assertEquals(List.of("UNSUPPORTED_INSN:checkcast@1"), reasons(b, "p.A#badArray([I)I"));
        // a class that the run did not read gives no answer: refused (the class does not need to be there for the row to say so)
        assertEquals(List.of("UNSUPPORTED_INSN:checkcast@1"), reasons(b, "p.A#unknown(Lp/Sq;)I"));
    }

    @Test
    void theComparisonOfTwoReferencesIsIdentityUnlessOneIsNull() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 52
                .method public static same (Lp/A;Lp/A;)I
                  aload_0
                  aload_1
                  if_acmpne L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                .method public static nullFirst (Lp/A;)I
                  aconst_null
                  aload_0
                  if_acmpne L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                .method public static nullSecond (Lp/A;)I
                  aload_0
                  aconst_null
                  if_acmpeq L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                .method public static bothNull ()I
                  aconst_null
                  aconst_null
                  if_acmpeq L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                .method public static arrays ([I[I)I
                  aload_0
                  aload_1
                  if_acmpeq L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                .method public static arrayNull ([I)I
                  aload_0
                  aconst_null
                  if_acmpne L1
                  iconst_1
                  ireturn
                L1:
                  iconst_0
                  ireturn
                .end
                """));
        assertEquals(List.of("IDENTITY@2"), reasons(b, "p.A#same(Lp/A;Lp/A;)I"));
        assertEquals(List.of("IDENTITY@2"), reasons(b, "p.A#arrays([I[I)I"));
        // a comparison with null is a test of a value: null == a is ifnonnull of a (if_acmpne jumps when the operands differ), a == null is ifnull (if_acmpeq)
        assertEquals("0:  -> branch (p0 != null) 2 1\n1: return 1 -> exit\n2: return 0 -> exit\n", lift(b, "p.A#nullFirst(Lp/A;)I"));
        assertEquals("0:  -> branch (p0 == null) 2 1\n1: return 1 -> exit\n2: return 0 -> exit\n", lift(b, "p.A#nullSecond(Lp/A;)I"));
        // two nulls: the argument is the null entry, typed [I as ifnull types it (L27)
        assertEquals("0:  -> branch (null:[I == null) 2 1\n1: return 1 -> exit\n2: return 0 -> exit\n", lift(b, "p.A#bothNull()I"));
        assertEquals("0:  -> branch (p0 != null) 2 1\n1: return 1 -> exit\n2: return 0 -> exit\n", lift(b, "p.A#arrayNull([I)I"));
    }

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj", "kotlinc"})
    void aMethodWithAnIdentityComparisonAndAnotherReasonShowsBothAfterStep1(String compiler) throws Exception {
        // step 1 says the reasons of the scan; the identity is a type row of step 3, asked only when steps 1 and 2 found nothing (L37)
        Built b = compiler.equals("kotlinc") ? Built.compile(compiler, "A.kt", """
                package p
                class A
                fun f(a: A, b: A): Boolean = a === b
                """) : Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static boolean f(A a, A b) { return a == b; }
                    static int g(A a, A b, float x) { return a == b ? 1 : 2; }
                }
                """);
        String id = compiler.equals("kotlinc") ? "p.AKt#f(Lp/A;Lp/A;)Z" : "p.A#f(Lp/A;Lp/A;)Z";
        List<String> reasons = reasons(b, id);
        assertEquals(1, reasons.size(), reasons.toString());
        assertTrue(reasons.get(0).startsWith("IDENTITY@"), reasons.toString());
        if (!compiler.equals("kotlinc")) {
            assertEquals(List.of("FLOAT:F"), reasons(b, "p.A#g(Lp/A;Lp/A;F)I"));
        }
    }

    // ---- L38: statics

    private static final String STATICS = """
            package p;
            public final class A {
                static int cnt;
                static int[] t = new int[3];
                static A h;
                int x;
                static int bump() { return cnt++; }
                static void put(int i) { t[i] = 1; }
                static void viaLocal(int i) { int[] a = t; a[i] = 2; }
                static void viaDup(int i) { int[] a = t; int[] b = a; b[i] = 3; }
                static void fresh(int i) { int[] a = new int[3]; a[i] = 2; }
                static void field(int v) { h.x = v; }
                static int read() { return t[0]; }
                static void store(int v) { cnt = v; }
                static int[] reRead() { int[] a = t; return a; }
                static void viaCall(int i) { id(t)[i] = 1; }
                static int[] id(int[] a) { return a; }
                static { cnt = 5; }
            }
            """;

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void nonFinalStaticsAreRefusedAtEachReadAndWrite(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", STATICS);
        assertEquals(List.of("MUTABLE_STATIC", "MUTABLE_STATIC"), codes(b, "p.A#bump()I"));
        // J6 of M5-T2-f1: L38's flow is asked at step 3 only, so a method that step 1 refuses lists no STATIC_ARRAY_WRITE
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#put(I)V"));
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#viaLocal(I)V"));
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#viaDup(I)V"));
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#field(I)V"));
        // L38.2: a non-final static read and an ordinary static write are both MUTABLE_STATIC.
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#read()I"));
        assertEquals(List.of("MUTABLE_STATIC"), codes(b, "p.A#store(I)V"));
        // the value of a call is no derivation (a write through a call is the checker's, with the callee's summary)
        assertTrue(!codes(b, "p.A#viaCall(I)V").contains("STATIC_ARRAY_WRITE"), codes(b, "p.A#viaCall(I)V").toString());
        // a new array is no static: nothing derives from a new
        assertTrue(lift(b, "p.A#fresh(I)V").contains("newarray"), "a method with no static is lifted");
        // in <clinit> a putstatic is the generic row (M5's CLINIT_SIDE_EFFECT will be its own)
        assertTrue(codes(b, "p.A#<clinit>()V").contains("UNSUPPORTED_INSN:putstatic"), codes(b, "p.A#<clinit>()V").toString());
    }

    // ---- L33, 2.6, 7.1: constructors, platform and analysed classes, classes the IR cannot write

    @ParameterizedTest
    @ValueSource(strings = {"javac", "ecj"})
    void constructorsCheckAccessAndLinkNarrowConstantsInRange(String compiler) throws Exception {
        Built b = Built.compile(compiler, "A.java", """
                package p;
                public final class A {
                    static final class P { private P() { } }
                    static final class Flag { Flag(boolean f) { } }
                    static final class Narrow { Narrow(byte b, char c, short s) { } }
                    static final class Ok { Ok(int a, long b, int[] c, P p) { } }
                    static P mk() { return new P(); }
                    static Flag flag() { return new Flag(true); }
                    static Narrow narrow() { return new Narrow((byte) 1, 'c', (short) 3); }
                    static Ok ok(int[] c, P p) { return new Ok(1, 2L, c, p); }
                }
                """);
        // a private constructor of a nestmate: L19 (c) leaves the nest out, so the call is not linked
        assertEquals(List.of("UNKNOWN_EXTERNAL:p.A$P#<init>()V"), codes(b, "p.A#mk()Lp/A$P;"));
        // All three constant arguments are in their descriptor ranges (3.2.3 form 1, L19(d)).
        assertEquals("0: t1 := new p.A$Flag; call p.A$Flag#<init>(Z)V(t1, 1); return t1 -> exit\n", lift(b, "p.A#flag()Lp/A$Flag;"));
        assertEquals("0: t1 := new p.A$Narrow; call p.A$Narrow#<init>(BCS)V(t1, 1, 99, 3); return t1 -> exit\n", lift(b, "p.A#narrow()Lp/A$Narrow;"));
        // every other type of the IR is an argument of a constructor: an int, a long, an array, a class
        String ok = lift(b, "p.A#ok([ILp/A$P;)Lp/A$Ok;");
        assertEquals("0: t1 := new p.A$Ok; call p.A$Ok#<init>(IJ[ILp/A$P;)V(t1, 1, 2L, c, p); return t1 -> exit\n", ok);
    }

    @Test
    void anObjectInitThatIsNotCalledOnThisHasNoModel() throws Exception {
        Built b = Built.javac(Listing.assemble("""
                .class p/A 52
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class p/B 52
                .method public <init> ()V
                  aload_0
                  astore_1
                  aload_1
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class p/C 52
                .method public <init> (I)V
                  aload_0
                  iload_1
                  ifeq L1
                  invokespecial java/lang/Object <init> ()V
                  return
                L1:
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                """));
        assertEquals("0: return -> exit\n", lift(b, "p.A#<init>()V"));
        // the receiver is a copy of this, which the lifter does not follow (L33): the callee is a platform constructor with no record (7.1)
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@3"), reasons(b, "p.B#<init>()V"));
        // the receiver crosses a join as a stack variable: not the instruction after aload_0 in its block either
        assertEquals(List.of("UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@5", "UNKNOWN_EXTERNAL:java.lang.Object#<init>()V@9"), reasons(b, "p.C#<init>(I)V"));
    }

    @Test
    void aRecordsConstructorCallsRecordInitWhichIsNoStep() throws Exception {
        Built b = javac("package p; public final class A { record R(int a, long b) {} }");
        String init = lift(b, "p.A$R#<init>(IJ)V");
        assertEquals("0: check.nonnull(this); this.a := a; check.nonnull(this); this.b := b; return -> exit\n", init);
        assertEquals("0: check.nonnull(this); t1 := this.a; return t1 -> exit\n", lift(b, "p.A$R#a()I"));
    }

    @Test
    void aClassThatTheClassPathHasOnlyAsAPlatformClassIsNotAnObjectClass() throws Exception {
        Map<String, byte[]> classes = Listing.assemble("""
                .class p/Lib 52
                .field public x I
                .method public <init> ()V
                  aload_0
                  invokespecial java/lang/Object <init> ()V
                  return
                .end
                .class p/A 52
                .method public static read (Lp/Lib;)I
                  aload_0
                  getfield p/Lib x I
                  ireturn
                .end
                .method public static make ()Lp/Lib;
                  new p/Lib
                  dup
                  invokespecial p/Lib <init> ()V
                  areturn
                .end
                """);
        Built analysed = Built.javac(classes);
        assertEquals("0: check.nonnull(p0); t1 := p0.x; return t1 -> exit\n", lift(analysed, "p.A#read(Lp/Lib;)I"));
        // the same class read from the pinned Kotlin standard library: a platform class has no record and is no type (2.6, 7.1)
        Built platform = new Built("javac", Ir.Compiler.javac, classes, ClassPath.ofClasses(classes, java.util.Set.of("p.Lib")));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Lib;", "UNSUPPORTED_INSN:getfield@1"), reasons(platform, "p.A#read(Lp/Lib;)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Lib;", "UNSUPPORTED_INSN:new@0", "UNKNOWN_EXTERNAL:p.Lib#<init>()V@4"), reasons(platform, "p.A#make()Lp/Lib;"));
    }

    @Test
    void aClassOfTheKotlinStandardLibraryIsAPlatformClassWhereverItsNameLooksLike() throws Exception {
        Built b = Built.compile("kotlinc", "A.kt", """
                package p
                fun pair(p: Pair<Int, Int>): Int = 1
                class Box(@JvmField var x: Int)
                fun sum(b: Box): Int = b.x
                """);
        assertEquals(List.of("UNSUPPORTED_TYPE:Lkotlin/Pair;"), codes(b, "p.AKt#pair(Lkotlin/Pair;)I"));
        // kotlinc tests the non-null parameter first (L29): that is a check.nonnull, then the field is read behind the check of its own
        assertEquals("0: check.nonnull(b); check.nonnull(b); t1 := b.x; return t1 -> exit\n", lift(b, "p.AKt#sum(Lp/Box;)I"));
        // a class of the user's in a package called kotlin is no platform class: where a class was read from decides it, not its name
        Map<String, byte[]> classes = Listing.assemble("""
                .class kotlin/Fake 52
                .field public x I
                .method public static read (Lkotlin/Fake;)I
                  aload_0
                  getfield kotlin/Fake x I
                  ireturn
                .end
                """);
        assertEquals("0: check.nonnull(p0); t1 := p0.x; return t1 -> exit\n", lift(Built.javac(classes), "kotlin.Fake#read(Lkotlin/Fake;)I"));
    }

    @Test
    void aClassThatTheIrCannotWriteIsTreatedAsOneThatWasNotRead() throws Exception {
        // a field named a#b (2.2 forbids the number sign, the JVM does not): the class has no record, so it is no type, and its instance methods are refused for their this
        Built b = Built.javac(Listing.assemble("""
                .class p/Odd 52
                .field public a#b I
                .method public get ()I
                  iconst_1
                  ireturn
                .end
                .method public static twice (I)I
                  iload_0
                  iload_0
                  iadd
                  ireturn
                .end
                .class p/A 52
                .method public static f (Lp/Odd;)I
                  iconst_1
                  ireturn
                .end
                """));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Odd;"), reasons(b, "p.A#f(Lp/Odd;)I"));
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Odd;"), reasons(b, "p.Odd#get()I"));
        assertEquals("0: return (p0 + p0) -> exit\n", lift(b, "p.Odd#twice(I)I"));
    }

    @Test
    void aClassThatIsOnNoClassPathIsNotAnObjectClassAndAGarbageClassFileIsAFailure() throws Exception {
        Map<String, byte[]> classes = new java.util.LinkedHashMap<>(Listing.assemble("""
                .class p/A 52
                .method public static f (Lp/Missing;)I
                  aload_0
                  getfield p/Missing x I
                  ireturn
                .end
                .method public static g (Lp/Garbage;)I
                  iconst_1
                  ireturn
                .end
                """));
        Built b = Built.javac(classes);
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/Missing;", "UNSUPPORTED_INSN:getfield@1"), reasons(b, "p.A#f(Lp/Missing;)I"));
        classes.put("p.Garbage", new byte[] {1, 2, 3, 4});
        Built broken = Built.javac(classes);
        // a class file on the class path that cannot be read is a failure of the tool, never a class left out (promise v2, "Analysed classes")
        LiftFailure e = org.junit.jupiter.api.Assertions.assertThrows(LiftFailure.class, () -> BlockLift.m4(broken, true, "p.A#f(Lp/Missing;)I"));
        assertTrue(e.getMessage().contains("p.Garbage") && e.getMessage().contains("cannot be read"), e.getMessage());
    }

    @Test
    void aStringThatAClassFileCopiesIntoADetailLosesWhatADocumentCannotHold() throws Exception {
        // the id of an entry must fit 2.2, so the strings come from places that no id holds: the descriptor of a field, the descriptor of an array
        String lone = "p/A" + (char) 0xD800 + "B";
        String control = "p/C" + (char) 0x85 + "D";
        Built b = Built.javac(Listing.assemble(".class p/A 52\n"
                + ".method public static f (Lp/A;)I\n  aload_0\n  getfield p/A x L" + lone + ";\n  pop\n  iconst_1\n  ireturn\n.end\n"
                + ".method public static g (I)I\n  iload_0\n  iload_0\n  multianewarray [[L" + control + "; 2\n  pop\n  iconst_1\n  ireturn\n.end\n"));
        // an unpaired surrogate is replaced by U+FFFD (decision "M3-S2", item 10), and so is a control character, which a detail may not hold either
        assertEquals(List.of("UNSUPPORTED_TYPE:Lp/A" + (char) 0xFFFD + "B;", "UNSUPPORTED_INSN:getfield@1".replace("UNSUPPORTED_INSN:getfield@1", "UNSUPPORTED_TYPE:Lp/A" + (char) 0xFFFD + "B;")).subList(0, 1),
                reasons(b, "p.A#f(Lp/A;)I").subList(0, 1).stream().map(r -> r.substring(0, r.indexOf('@'))).toList());
        assertEquals(List.of("UNSUPPORTED_TYPE:[[Lp/C" + (char) 0xFFFD + "D;"), codes(b, "p.A#g(I)I"));
    }
}
