package achates.structure;

import static org.junit.jupiter.api.Assertions.*;

import achates.ir.Ir;
import achates.lift.Lifter;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.ValueSource;

/** L1/L3/L30/L36: a merged slot holds its latest store, including at a loop's first entry and back edge. */
@Tag("fast")
class ClosedTreeSlotsTest {
    private static final String JAVA = """
            package p;
            public class Slots {
              static abstract sealed class R permits N, B {}
              static abstract sealed class N extends R permits A, C {}
              static final class A extends N {}
              static final class C extends N {}
              static final class B extends R {}
              static int ifElse(int k) {
                R x;
                if (k > 0) x = new A(); else x = new B();
                return x instanceof A ? 1 : 0;
              }
              static int varThenIf(int k) {
                R x = new A();
                if (k > 5) x = new B();
                return x instanceof A ? 1 : 0;
              }
              static int loopBack(int k) {
                R x = new A(); int s = 0;
                for (int i = 0; i < k; i++) {
                  if (x instanceof A) s++;
                  x = new B();
                }
                return s;
              }
              static int loopFirst(int k) {
                R x = new A(); int s = 0;
                for (int i = 0; i < k; i++) {
                  if (x instanceof A) s++;
                  x = i >= 0 ? new B() : x;
                }
                return s;
              }
              static int stale(int k) {
                R x = k > 0 ? new A() : new B();
                if (k > 5) x = new B();
                return x instanceof A ? 1 : 0;
              }
              static int staleCast(int k) {
                R x = k > 0 ? new A() : new B();
                if (!(x instanceof A)) return 0;
                if (k > 5) x = new B();
                A a = (A) x;
                return 1;
              }
              static int staleCastMixed(int k) {
                R x = k > 0 ? new A() : new B();
                if (!(x instanceof A)) return 0;
                if (k > 5) x = new B();
                Object other = k > 1 ? new int[1] : new long[1];
                if (other == null) return 2;
                A a = (A) x;
                return 1;
              }
              static int nested(int k) {
                R x = new A();
                if (k > 0) x = new C();
                int s = x instanceof A ? 1 : 0; // x has type N here
                if (k > 5) x = new B();
                return s + (x instanceof N ? 10 : 0); // x has type R here
              }
              static int nodeStore(int k) {
                N n = k > 0 ? new A() : new C();
                R x = n;
                if (k > 5) x = new B();
                return x instanceof N ? 1 : 0;
              }
              static int first(R before, R after) { return before instanceof A ? 1 : 0; }
              static int pending(int k) {
                R x = k > 0 ? new A() : new B();
                return first(x, x = new B());
              }
            }
            """;

    private static final String KOTLIN = """
            package p
            sealed class R
            sealed class N: R()
            class A: N()
            class C: N()
            class B: R()
            fun varThenIf(k: Int): Int {
              var x: R = A()
              if (k > 5) x = B()
              return if (x is A) 1 else 0
            }
            fun loopBack(k: Int): Int {
              var x: R = A()
              var s = 0
              for (i in 0 until k) {
                if (x is A) s++
                x = B()
              }
              return s
            }
            fun loopFirst(k: Int): Int {
              var x: R = A()
              var s = 0
              for (i in 0 until k) {
                if (x is A) s++
                x = if (i >= 0) B() else x
              }
              return s
            }
            fun stale(k: Int): Int {
              var x: R = if (k > 0) A() else B()
              if (k > 5) x = B()
              return if (x is A) 1 else 0
            }
            fun staleCast(k: Int): Int {
              var x: R = if (k > 0) A() else B()
              if (x !is A) return 0
              if (k > 5) x = B()
              val a = x as A
              return 1
            }
            fun staleCastMixed(k: Int): Int {
              var x: R = if (k > 0) A() else B()
              if (x !is A) return 0
              if (k > 5) x = B()
              var other: Any? = if (k > 1) IntArray(1) else LongArray(1)
              if (k == 100) other = null
              if (other == null) return 2
              val a = x as A
              return 1
            }
            fun nested(k: Int): Int {
              var x: R = A()
              if (k > 0) x = C()
              val s = if (x is A) 1 else 0
              if (k > 5) x = B()
              return s + if (x is N) 10 else 0
            }
            fun nodeStore(k: Int): Int {
              val n: N = if (k > 0) A() else C()
              var x: R = n
              if (k > 5) x = B()
              return if (x is N) 1 else 0
            }
            """;

    @ParameterizedTest @ValueSource(strings = {"javac", "ecj", "kotlinc"})
    void mergedSlotsAgreeWithTheJvmAndOverwrittenProofsAreRefused(String compiler) throws Exception {
        boolean kotlin = compiler.equals("kotlinc");
        var classes = Compile.with(compiler, kotlin ? "Slots.kt" : "Slots.java", kotlin ? KOTLIN : JAVA);
        String prefix = kotlin ? "p.SlotsKt#" : "p.Slots#";
        List<String> lifted = new ArrayList<>(List.of("varThenIf", "loopBack", "loopFirst", "stale", "nested", "nodeStore"));
        if (!kotlin) lifted.addAll(List.of("ifElse", "pending"));
        List<String> entries = new ArrayList<>();
        for (String name : lifted) entries.add(prefix + name + "(I)I");
        entries.add(prefix + "staleCast(I)I");
        entries.add(prefix + "staleCastMixed(I)I");
        Ir.Document doc = Lifter.liftDocument(Compile.classPath(compiler, classes), entries, Ir.Compiler.valueOf(compiler),
                true, Structurer::structure, Lifter.Dialect.M4);
        ObjectsJvm jvm = new ObjectsJvm(classes);
        for (String name : lifted) {
            String id = prefix + name + "(I)I";
            assertInstanceOf(Ir.Lifted.class, method(doc, id), id);
            Method actual = (Method) jvm.member(id);
            // Both sides of 0 and of the overwrite at 5; zero, one and several loop iterations. Fixed, not sampled.
            for (int k : new int[] {-3, 0, 1, 5, 6}) {
                assertEquals(ObjectsInterp.Result.returns(actual.invoke(null, k)), ObjectsInterp.run(doc, id, 10_000, k),
                        compiler + " " + name + "(" + k + ")");
            }
        }
        assertReasons(doc, prefix + "staleCast(I)I", List.of("UNSUPPORTED_INSN:checkcast"));
        assertReasons(doc, prefix + "staleCastMixed(I)I", List.of(
                "UNSUPPORTED_INSN:astore", "UNSUPPORTED_INSN:aload", "UNSUPPORTED_INSN:checkcast"));
    }

    private static Ir.Method method(Ir.Document doc, String id) {
        return doc.methods().stream().filter(m -> m.id().equals(id)).findFirst().orElseThrow();
    }

    private static void assertReasons(Ir.Document doc, String id, List<String> expected) {
        Ir.Refused refused = assertInstanceOf(Ir.Refused.class, method(doc, id), id);
        assertEquals(expected, refused.reasons().stream().map(r -> r.code() + r.detail().map(d -> ":" + d).orElse("")).toList(), id);
    }
}
