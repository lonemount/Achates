package achates.structure;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertTrue;

import achates.ir.Ir;
import achates.lift.ClassPath;
import achates.lift.Lifter;
import java.lang.reflect.Constructor;
import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.lang.reflect.Modifier;
import java.util.ArrayList;
import java.util.IdentityHashMap;
import java.util.List;
import java.util.Map;
import java.util.TreeSet;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.MethodSource;

/**
 * A lifted method of M4 (objects: fields, constructors, a fresh exception, the comparison with {@code null}) behaves as the method of the class file
 * does, on the JVM, for the same inputs: the strongest check of the lifter that a test can make (docs/ir-spec.md section 4, "Faithful"). For each
 * program (Java source, compiled by {@code javac} and by {@code ecj}) every method and constructor that the lifter lifts is run on
 * {@link #RUNS} inputs: parameters made by {@link ObjectsJvm.Gen} (edge values; arrays and objects with random contents, aliases of one another now
 * and then, {@code null} now and then), on the JVM through reflection and, on a copy of the same graph, by {@link ObjectsInterp} over the structured
 * IR that {@code Lifter.liftDocument} and the structurer write. The outcomes are equal (a returned value, or the class of the exception thrown),
 * and, when the run returns, so is the graph of the heap that the receiver, the arguments and the result reach: every field and every element, and
 * which of them are one object ({@link ObjectsInterp#snapshot}).
 *
 * <p>The set of methods that the lifter refuses is part of what each program says. Ordinary M4 calls are compared too;
 * unsupported uses, such as an instance call with an untyped Object receiver, are listed explicitly.
 */
@Tag("fast")
class ObjectsDifferentialTest {
    static final int RUNS = 120;

    /** How many runs returned, threw, and were not compared (an allocation too large for the test): what the random programs check says about its inputs. */
    static final java.util.concurrent.atomic.AtomicInteger RETURNED = new java.util.concurrent.atomic.AtomicInteger();
    static final java.util.concurrent.atomic.AtomicInteger THREW = new java.util.concurrent.atomic.AtomicInteger();

    /** Values that reach the narrowing of a field and the edges of the arithmetic, and keep a loop bounded by a parameter short. */
    private static final int[] INTS = {0, 1, -1, 2, 3, 5, 7, 127, 128, -129, 255, 256, 40000, 65535, 65536, 70000, Integer.MIN_VALUE, Integer.MAX_VALUE};
    private static final int[] SMALL = {0, 1, -1, 2, 3, 4, 7};

    record Program(String name, String source, boolean small, List<String> refused) {
        Program(String name, String source, String... refused) {
            this(name, source, false, List.of(refused));
        }

        static Program small(String name, String source, String... refused) {
            return new Program(name, source, true, List.of(refused));
        }
    }

    /** The stack instructions with an object under or over a long, an increment of a field and of an element of an array field, and an argument as deep as the IR allows. */
    static final Program STACK = new Program("stack", """
            package p;
            public final class A {
                static final class P { int x; long z; int[] w; boolean f; }
                static final class Q { int a; int b; Q(int a, int b) { this.a = a; this.b = b; } }
                static long incLong(P p) { return p.z++; }
                static long preLong(P p) { return ++p.z; }
                static int incInt(P p) { return p.x++ + p.x; }
                static long chainAssign(P p) { return p.z = p.x = 5; }
                static int bump(P p, int i) { p.w[i]++; return p.w[i]; }
                static void addTo(P p, long d) { p.z += d; p.x += (int) d; }
                static boolean toggle(P p) { return p.f = !p.f; }
                static int shadow(P p) { int t = p.x; p.x = t + 1; return t; }
                static Q deep(int x) { return new Q(x + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1
                        + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1
                        + 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1, x * 2); }
            }
            """);

    /** Field names and classes: a field of a subclass that shadows one of its superclass, read through each, and the inherited ones through the subclass. */
    static final Program SHADOW = new Program("shadow", """
            package p;
            public final class A {
                static class Base { int x; int y; Base(int x) { this.x = x; } }
                static final class Der extends Base { int x; int z; Der(int a, int b) { super(a); this.x = b; this.z = a + b; } }
                static int both(Der d) { return d.x + ((Base) d).x; }
                static int viaBase(Base b) { return b.x + b.y; }
                static void setBoth(Der d, int v) { d.x = v; ((Base) d).x = v + 1; d.y = v + 2; }
                static Der mk(int a, int b) { return new Der(a, b); }
                static Base asBase(int a) { return new Der(a, a + 1); }
            }
            """);

    /** The order in which the checks and the effects of an instruction happen (docs/ir-spec.md section 5, rules 1 and 9), which no value hides when the inputs are chosen to throw. */
    static final Program ORDER = new Program("order", """
            package p;
            public final class A {
                static final class P { int x; int[] w; long z; }
                static void divStore(P p, int j) { p.x = 1 / j; }
                static int readDiv(P p, int j) { return p.x / j; }
                static P makeDiv(int j) { P p = new P(); p.x = 1 / j; return p; }
                static void storeArr(P p, int i, int v) { p.w[i] = v / (i + 1); }
                static int viaField(P p, int i) { return p.w[i] + p.w[i + 1]; }
                static void twoStores(P p, P q, int j) { p.x = 5; q.x = 7 / j; p.z = q.x; }
                static long lng(P p, long d) { return p.z / d; }
            }
            """);

    /** Raw stores into narrow fields: no compiler writes a putfield of an int that was not narrowed first (D10, section 1: the field narrows). */
    static final String RAW = """
            .class p/A 52
            .field public f Z
            .field public b B
            .field public s S
            .field public c C
            .method public static setRaw (Lp/A;I)V
              aload_0
              iload_1
              putfield p/A f Z
              aload_0
              iload_1
              putfield p/A b B
              aload_0
              iload_1
              putfield p/A s S
              aload_0
              iload_1
              putfield p/A c C
              return
            .end
            .method public static getAll (Lp/A;)I
              aload_0
              getfield p/A f Z
              aload_0
              getfield p/A b B
              iadd
              aload_0
              getfield p/A s S
              iadd
              aload_0
              getfield p/A c C
              iadd
              ireturn
            .end
            .method public static getF (Lp/A;)Z
              aload_0
              getfield p/A f Z
              ireturn
            .end
            .method public static getB (Lp/A;)B
              aload_0
              getfield p/A b B
              ireturn
            .end
            .method public static getC (Lp/A;)C
              aload_0
              getfield p/A c C
              ireturn
            .end
            """;

    static final List<Program> PROGRAMS = List.of(
            new Program("points", """
                    package p;
                    public final class A {
                        static final class P { int x; int y; P(int x, int y) { this.x = x; this.y = y; } }
                        static int sum(P p) { return p.x + p.y; }
                        static int swap(P p) { int t = p.x; p.x = p.y; p.y = t; return t; }
                        static int alias(P a, P b) { a.x = 1; b.x = 2; return a.x; }
                        static P make(int x, int y) { return new P(x, y); }
                        static P makeCond(int k) { return new P(k > 0 ? k : -k, 2); }
                        static P orNull(P p) { if (p == null) return null; p.x++; return p; }
                        static int nullFirst(P p) { return null == p ? 7 : p.y; }
                        static int cmpNull(P p, P q) { return (p == null) ? ((q == null) ? 1 : 2) : ((q == null) ? 3 : 4); }
                        static void clear(P p) { p.x = 0; p.y = 0; }
                        static int twice(P p) { p.x += p.x; p.y -= 1; return p.x * p.y; }
                        static long wide(P p) { return (long) p.x * p.y; }
                        static P pick(boolean c, P q, P r) { return c ? q : r; }
                        static int pickX(boolean c, P q, P r) { P p = c ? q : r; return p.x; }
                        static int maybeX(boolean c, P q) { P p = c ? q : null; return p == null ? -1 : p.x; }
                        static int twoNew(int k) { P a = new P(k, 1); P b = new P(k + 1, 2); return (k > 0 ? a : b).y; }
                        static int selfAssign(P p) { p.x = p.y = 3; return p.x + p.y; }
                    }
                    """),
            new Program("narrow", """
                    package p;
                    public final class A {
                        static final class N { boolean f; byte b; short s; char c; long l; int i; }
                        static int setAll(N n, int v) { n.f = v > 0; n.b = (byte) v; n.s = (short) v; n.c = (char) v; n.l = v; n.i = v; return n.b + n.s + n.c + (n.f ? 1 : 0); }
                        static int readAll(N n) { return n.b + n.s + n.c + (int) n.l + n.i + (n.f ? 100 : 0); }
                        static long mix(N n) { return n.l * 31 + n.i; }
                        static void copy(N a, N b) { b.f = a.f; b.b = a.b; b.s = a.s; b.c = a.c; b.l = a.l; b.i = a.i; }
                        static boolean flag(N n) { return n.f; }
                        static byte byteOf(N n) { return n.b; }
                        static short shortOf(N n) { return n.s; }
                        static char charOf(N n) { return n.c; }
                        static void raw(N n, int v) { n.b = (byte) v; n.s = (short) (v + 1); n.c = (char) (v + 2); }
                        static boolean not(N n) { return !n.f; }
                        static void flip(N n) { n.f = !n.f; n.b++; n.s--; n.c += 3; }
                    }
                    """),
            Program.small("arrays", """
                    package p;
                    public final class A {
                        static final class B { int[] w; B next; int n; }
                        static int first(B b) { return b.w[0]; }
                        static void fill(B b, int v) { for (int i = 0; i < b.w.length; i++) b.w[i] = v + i; }
                        static void alloc(B b, int n) { b.w = new int[n]; b.n = n; }
                        static void share(B a, B b) { a.w = b.w; a.w[0] = 9; }
                        static int len(B b) { return b.w.length; }
                        static int chain(B b) { int s = 0; while (b != null) { s += b.n; b = b.next; } return s; }
                        static int depth2(B b) { return b.next.next.n; }
                        static void link(B a, B b) { a.next = b; }
                        static int viaRow(B b, int i) { int[] w = b.w; return w == null ? -1 : w[i]; }
                        static void swapNext(B a, B b) { B t = a.next; a.next = b.next; b.next = t; }
                        static int sum(B b) { int s = 0; for (int i = 0; i < b.w.length; i++) s += b.w[i]; return s; }
                    }
                    """),
            Program.small("constructors", """
                    package p;
                    public final class A {
                        static final class C {
                            int a; int[] w; long z;
                            C(int a, int n) { this.a = a; this.w = new int[n]; }
                            C(int a) { this(a, 3); }
                            C() { this(1); }
                            C(int a, long z) { this.a = a; this.z = z; }
                        }
                        static C make1(int a) { return new C(a); }
                        static C make2() { return new C(); }
                        static C make3(int a, int n) { C c = new C(a, n); c.z = n; return c; }
                        static int usesNew(int k) { C c = new C(k, 2); return c.a + c.w.length; }
                        static C twoNews(int k) { C a = new C(k, 1); C b = new C(k + 1, 2); return k > 0 ? a : b; }
                        static C withLong(int a, long z) { return new C(a, z); }
                        static int dropped(int k) { new C(k, 1); return k; }
                    }
                    """),
            new Program("exceptions", """
                    package p;
                    public final class A {
                        static final class P { int x; }
                        static final class MyExn extends RuntimeException { MyExn() { super(); } MyExn(String m) { super(m); } }
                        static int checkPos(int a) { if (a < 0) throw new IllegalArgumentException("neg"); return a; }
                        static int app(int a) { if (a == 0) throw new MyExn("zero"); if (a == 1) throw new MyExn(); return a; }
                        static void bare(int a) { if (a > 5) throw new IllegalStateException(); }
                        static int guarded(int[] a, int i) { if (a == null) throw new NullPointerException(); return a[i]; }
                        static int after(P p) { if (p == null) throw new UnsupportedOperationException("p"); p.x = 5; return p.x; }
                        static int nested(int a, int b) { if (a > 0) { if (b > 0) throw new ArithmeticException(); } return a + b; }
                        static int alwaysThrows(int a) { throw new IndexOutOfBoundsException("always"); }
                        static int inLoop(int n) { for (int i = 0; i < n; i++) { if (i == 3) throw new IllegalStateException("three"); } return n; }
                    }
                    """, "p.A$MyExn#<init>()V", "p.A$MyExn#<init>(Ljava/lang/String;)V"),
            new Program("inheritance", """
                    package p;
                    public final class A {
                        static class Base { int x; Base(int x) { this.x = x; } }
                        static final class Der extends Base { int y; Der(int x, int y) { super(x); this.y = y; } }
                        static int sumDer(Der d) { return d.x + d.y; }
                        static void setBase(Der d, int v) { d.x = v; d.y = v + 1; }
                        static Der mk(int x, int y) { return new Der(x, y); }
                        static int baseX(Base b) { return b.x; }
                    }
                    """),
            new Program("records", """
                    package p;
                    public final class A {
                        record R(int a, long b) {}
                        static R mk(int a, long b) { return new R(a, b); }
                    }
                    """, "p.A$R#equals(Ljava/lang/Object;)Z", "p.A$R#hashCode()I", "p.A$R#toString()Ljava/lang/String;"),
            new Program("instance", """
                    package p;
                    public final class A {
                        int x; long y; boolean f;
                        A(int x) { this.x = x; }
                        int get() { return x; }
                        void set(int v) { this.x = v; this.f = v > 0; }
                        long wide() { return y + x; }
                        void both(A other) { this.x = other.x; other.y = this.y; }
                        boolean flag() { return f; }
                    }
                    """));

    static List<Program> programs() {
        return PROGRAMS;
    }

    @ParameterizedTest
    @MethodSource("programs")
    void javacMethodsBehaveAsTheClassFilesDo(Program p) throws Exception {
        check(p, "javac", Compile.java("p.A", p.source()));
    }

    @ParameterizedTest
    @MethodSource("programs")
    void ecjMethodsBehaveAsTheClassFilesDo(Program p) throws Exception {
        check(p, "ecj", Compile.with("ecj", "A.java", p.source()));
    }

    /** What kotlinc writes for classes with fields (public fields with {@code @JvmField}, so that no accessor is a call) and top-level functions over them. */
    static final Program KOTLIN = new Program("kotlin", """
            package p
            class P(@JvmField var x: Int, @JvmField var y: Int)
            class N(@JvmField var f: Boolean, @JvmField var b: Byte, @JvmField var s: Short, @JvmField var c: Char, @JvmField var l: Long)
            class Node(@JvmField var v: Int, @JvmField var next: Node?)
            fun sum(p: P): Int = p.x + p.y
            fun swap(p: P): Int { val t = p.x; p.x = p.y; p.y = t; return t }
            fun alias(a: P, b: P): Int { a.x = 1; b.x = 2; return a.x }
            fun make(x: Int, y: Int): P = P(x, y)
            fun orNull(p: P?): P? { if (p == null) return null; p.x++; return p }
            fun cmp(p: P?, q: P?): Int = if (p == null) (if (q == null) 1 else 2) else (if (q == null) 3 else 4)
            fun narrow(n: N, v: Int): Int { n.f = v > 0; n.b = v.toByte(); n.s = v.toShort(); n.c = v.toChar(); n.l = v.toLong(); return n.b + n.s + n.c.code }
            fun readN(n: N): Long = n.l + n.b + n.s + n.c.code + (if (n.f) 100 else 0)
            fun chain(n: Node?): Int { var s = 0; var m = n; while (m != null) { s += m.v; m = m.next }; return s }
            fun second(n: Node): Int = n.next!!.v
            fun failing(a: Int): Int { if (a < 0) throw IllegalArgumentException("neg"); return a }
            """);

    @org.junit.jupiter.api.Test
    void theOrderOfChecksAndEffectsIsTheJvmsOnEveryCompiler() throws Exception {
        check(ORDER, "javac", Compile.java("p.A", ORDER.source()));
        check(ORDER, "ecj", Compile.with("ecj", "A.java", ORDER.source()));
    }

    @org.junit.jupiter.api.Test
    void callsPreserveResultsHeapUpdatesNullChecksAndNarrowValues() throws Exception {
        Program calls = Program.small("calls", """
                package p;
                public final class A {
                    int x; byte b; boolean f; int[] w;
                    public A(byte x, boolean f) { this.x = x; this.b = x; this.f = f; this.w = new int[3]; }
                    public int add(byte v) { x += v; return x; }
                    private int twice(int v) { x += v; return x * 2; }
                    public int self(int v) { return twice(v); }
                    public static A make(int v) { return new A((byte)v, v > 0); }
                    public static A pass(A a) { return a; }
                    public static int[] array(int n) { return new int[n]; }
                    public static void fill(int[] a, byte b) { for(int i = 0; i < a.length; i++) a[i] = b + i; }
                    public static int flag(boolean f) { return f ? 1 : 0; }
                    public static byte narrow(int v) { return (byte)v; }
                    public static int run(A a, int n) { int[] w = array(n); fill(w, (byte)n); a.w = w; return pass(a).add(narrow(n)); }
                    public static int viaField(A a) { return a.add(a.b) + flag(a.f); }
                    public static int viaJoin(int v) { return flag(v > 0); }
                    public static int viaNull(int v) { return pass(null).add((byte)v); }
                    public static int recursive(int n) { return n <= 0 ? 0 : recursive(n - 1) + n; }
                }
                """);
        check(calls, "javac", Compile.java("p.A", calls.source()));
        check(calls, "ecj", Compile.with("ecj", "A.java", calls.source()));
    }

    @org.junit.jupiter.api.Test
    void stackInstructionsAndIncrementsOfFieldsAreTheJvmsOnEveryCompiler() throws Exception {
        check(STACK, "javac", Compile.java("p.A", STACK.source()));
        check(STACK, "ecj", Compile.with("ecj", "A.java", STACK.source()));
    }

    @org.junit.jupiter.api.Test
    void aFieldThatShadowsOneOfItsSuperclassIsAnotherField() throws Exception {
        check(SHADOW, "javac", Compile.java("p.A", SHADOW.source()));
        check(SHADOW, "ecj", Compile.with("ecj", "A.java", SHADOW.source()));
    }

    @org.junit.jupiter.api.Test
    void aFieldNarrowsWhatIsStoredIntoItAsTheJvmDoes() throws Exception {
        Program raw = new Program("raw", RAW);
        check(raw, "assembler", Listing.assemble(RAW));
    }

    @org.junit.jupiter.api.Test
    void kotlincMethodsBehaveAsTheClassFilesDo() throws Exception {
        Map<String, byte[]> classes = Compile.with("kotlinc", "A.kt", KOTLIN.source());
        checkWith(KOTLIN, "kotlinc", classes, Compile.classPath("kotlinc", classes));
    }

    /** Lifts every method and constructor of the program, and compares each lifted one with the JVM on {@link #RUNS} inputs. */
    static void check(Program p, String compiler, Map<String, byte[]> classes) throws Exception {
        checkWith(p, compiler, classes, ClassPath.ofClasses(classes));
    }

    static void checkWith(Program p, String compiler, Map<String, byte[]> classes, ClassPath classPath) throws Exception {
        List<String> ids = new ArrayList<>();
        for (String className : new TreeSet<>(classes.keySet())) {
            for (Lifter.MethodInfo m : Lifter.methods(classPath, className)) {
                if (!m.isSyntheticOrBridge() && !m.hasNoCode() && !m.id().contains("<clinit>")) {
                    ids.add(m.id());
                }
            }
        }
        Ir.Compiler c = Ir.Compiler.valueOf(compiler);
        Ir.Document doc = Lifter.liftDocument(classPath, ids, c, false, Structurer::structure, Lifter.Dialect.M4);
        List<String> refused = new ArrayList<>();
        int ran = 0;
        ObjectsJvm jvm = new ObjectsJvm(classes);
        for (Ir.Method m : doc.methods()) {
            if (m instanceof Ir.Refused r) {
                refused.add(r.id());
                continue;
            }
            for (int n = 0; n < RUNS; n++) {
                compare(p, jvm, doc, (Ir.Lifted) m, 1000L * m.id().hashCode() + n);
                ran++;
            }
        }
        assertEquals(p.refused(), refused, p.name() + " (" + compiler + "): the methods that the lifter refuses");
        assertTrue(ran > 0, p.name() + ": nothing ran");
    }

    private static void compare(Program p, ObjectsJvm jvm, Ir.Document doc, Ir.Lifted m, long seed) throws Exception {
        String id = m.id();
        Object member = jvm.member(id);
        boolean constructor = member instanceof Constructor<?>;
        Class<?>[] types = member instanceof Method me ? me.getParameterTypes() : ((Constructor<?>) member).getParameterTypes();
        boolean instance = member instanceof Method me && !Modifier.isStatic(me.getModifiers());
        ObjectsJvm.Gen gen = new ObjectsJvm.Gen(seed, p.small() ? SMALL : INTS);
        gen.newTuple();
        Object receiver = instance ? gen.value(((Method) member).getDeclaringClass(), true) : null;
        Object[] args = new Object[types.length];
        for (int i = 0; i < types.length; i++) {
            args[i] = gen.value(types[i], false);
        }

        // the same graph for the IR
        IdentityHashMap<Object, Object> seen = new IdentityHashMap<>();
        List<Object> irArgs = new ArrayList<>();
        Object irReceiver = null;
        if (instance) {
            irReceiver = ObjectsJvm.mirror(receiver, seen);
            irArgs.add(irReceiver);
        } else if (constructor) {
            irReceiver = ObjectsInterp.newObject(doc, ((Constructor<?>) member).getDeclaringClass().getName());
            irArgs.add(irReceiver);
        }
        for (Object a : args) {
            irArgs.add(ObjectsJvm.mirror(a, seen));
        }

        // the JVM
        String jvmKind;
        Object jvmResult = null;
        try {
            if (member instanceof Method me) {
                jvmResult = me.invoke(receiver, args);
            } else {
                receiver = ((Constructor<?>) member).newInstance(args);
            }
            jvmKind = "returns";
        } catch (InvocationTargetException e) {
            if (e.getCause() instanceof OutOfMemoryError) {
                return; // an allocation too large: no model throws it (A9)
            }
            jvmKind = "throws";
            jvmResult = e.getCause().getClass().getName();
        }

        // the model
        ObjectsInterp.Result run = ObjectsInterp.run(doc, id, 200_000, irArgs.toArray());
        if (run.kind().equals("oom")) {
            return; // the model allocated more than the test allows, where the JVM did not fail: the input is not compared
        }
        assertTrue(!run.kind().equals("spins"), id + ": the model does not end (seed " + seed + ")");
        String what = id + " seed " + seed;
        assertEquals(jvmKind, run.kind(), what + ": how the run ends");
        if (jvmKind.equals("throws")) {
            assertEquals(jvmResult, run.value(), what + ": the exception");
            THREW.incrementAndGet();
            return; // after a throw the heap is unspecified (D2)
        }
        RETURNED.incrementAndGet();
        List<Object> jvmRoots = new ArrayList<>();
        List<Object> irRoots = new ArrayList<>();
        if (instance || constructor) {
            jvmRoots.add(receiver);
            irRoots.add(irReceiver);
        }
        for (int i = 0; i < args.length; i++) {
            jvmRoots.add(args[i]);
            irRoots.add(irArgs.get(irArgs.size() - args.length + i));
        }
        if (member instanceof Method me && me.getReturnType() != void.class) {
            jvmRoots.add(jvmResult);
            Object v = run.value();
            irRoots.add(me.getReturnType() == boolean.class && v instanceof Boolean b ? (Object) (b ? 1 : 0) : v);
        }
        assertEquals(ObjectsJvm.snapshot(jvmRoots), ObjectsInterp.snapshot(irRoots), what + ": the result and the heap");
    }
}
