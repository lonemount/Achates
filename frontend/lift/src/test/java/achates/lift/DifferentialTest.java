package achates.lift;

import static org.junit.jupiter.api.Assertions.assertTrue;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import org.junit.jupiter.api.Tag;
import org.junit.jupiter.api.Test;

/**
 * The lifted method and the JVM give the same outcome (the value, or the class of the exception) for every method of
 * some compiled sources, on the edge values of each parameter type. {@code javac}'s own bytecode, read back through the
 * lifter.
 */
@Tag("fast")
class DifferentialTest {
    private static final String SOURCE = """
            package p;
            public class D {
                public static int sum(int a, int b) { return a + b * 3 - (a ^ b) + (a & b) - (a | b); }
                public static int shifts(int a, int b) { return (a << b) + (a >> b) + (a >>> b) + (a << 33) + (a >> -1) + (a >>> 31); }
                public static long lshifts(long a, int n) { return (a << n) ^ (a >> n) ^ (a >>> n) ^ (a << 64) ^ (a >>> -1); }
                public static long lshiftsByLong(long a, long n) { return (a << n) ^ (a >> n) ^ (a >>> n); }
                public static int ishiftByLong(int a, long n) { return (a << n) + (a >> n) + (a >>> n); }
                public static long mixed(int a, long b) { return a + b + (int) b + (long) a * b; }
                public static int divs(int a, int b, int c, int d) { return a / b + c % d; }
                public static long ldivs(long a, long b) { return a / b - a % b; }
                public static int byConst(int a) { return a / 7 + a % -1 + a / -1 + a / 2147483647; }
                public static long lbyConst(long a) { return a / 7 + a % -1 + a / -1 + a / -9223372036854775808L; }
                public static int neg(int a) { return -a + ~a; }
                public static long lneg(long a) { return -a ^ ~a; }
                public static int locals(int a, int b) { int x = a + 1; int y = x * b; x = y - a; y += x; return x ^ y; }
                public static long llocals(long a, int n) { long x = a << n; long y = x + a; x = y >> 3; return x - y; }
                public static int inc(int a) { int i = a; i++; i += 100; i -= 200; i += 40000; i--; return i; }
                public static int postInc(int a) { int i = a; int r = i++ + i++ * i; return r + i; }
                public static int preInc(int a) { int i = a; return ++i + i++ + --i; }
                public static boolean and(boolean p, boolean q) { return p & q; }
                public static boolean or(boolean p, boolean q, int a) { return p | q; }
                public static boolean xor(boolean p, boolean q) { return p ^ q; }
                public static int ignoresBoolean(boolean p, int a) { return a; }
                public static boolean flip(boolean p) { p ^= true; return p; }
                public static boolean constant() { return true; }
                public static boolean never(int a) { return false; }
                public static boolean local(boolean p, boolean q) { boolean r = p ^ q; r |= p; return r & q; }
                public static long chain(long a, long b) { long x, y; x = y = a + b; return x * y; }
                public static int ichain(int a) { int x, y, z; x = y = z = a * 3; return x + y + z; }
                public static int divSelf(int a, int b) { return (a = a / b) / a; }
                public static int divAfter(int a, int b) { int q = a / b; b = 0; return q + b; }
                public static int divTwice(int a, int b) { return a / b + a / b; }
                public static int divDropped(int a, int b) { int unused = a / b; return a; }
                public static long longs(long a, long b, int n) {
                    long r = a + b; r ^= a - b; r ^= a * b; r ^= a / b; r ^= a % b; r ^= -a; r ^= a & b; r ^= a | b; r ^= a ^ b;
                    r ^= a << n; r ^= a >> n; r ^= a >>> n; return r;
                }
                public static int ints(int a, int b) {
                    int r = a + b; r ^= a - b; r ^= a * b; r ^= a / b; r ^= a % b; r ^= -a; r ^= a & b; r ^= a | b; r ^= a ^ b;
                    r ^= a << b; r ^= a >> b; r ^= a >>> b; return r;
                }
                public static int narrow(long a) { return (int) a + (int) (a >> 32) + (int) (a >>> 1); }
                public static long widen(int a) { return a + (long) a * a + ((long) a << 31); }
                public static int hex(int a) { return a ^ 0xFFFFFFFF ^ 0x80000000 ^ 0x7FFFFFFF ^ 0xCAFEBABE; }
                public static long lhex(long a) { return a ^ 0xFFFFFFFFL ^ 0x8000000000000000L ^ 0xCAFEBABEDEADBEEFL; }
                public static int overflow(int a) { return (a + 2147483647) * (a - 2147483647) + (-a - 2147483647 - 1); }
            }
            """;

    @Test
    void everyMethodAgreesWithTheJvm() throws Exception {
        Map<String, byte[]> classes = Compile.java("p.D", SOURCE);
        int methods = 0;
        int runs = 0;
        for (Lifter.MethodInfo m : Lifter.methods(ClassPath.ofClasses(classes), "p.D")) {
            if (m.isStatic() && !m.id().contains("<clinit>")) {
                runs += Jvm.agree(classes, m.id(), 2000);
                methods++;
            }
        }
        assertTrue(methods >= 38, "methods: " + methods);
        assertTrue(runs > 10_000, "runs: " + runs);
    }

    @Test
    void theReviewersFreshnessShapesAgreeWithTheJvm() throws Exception {
        String source = Files.readString(Path.of(System.getProperty("achates.lift.reviewed")).resolve("Fresh.java"), StandardCharsets.UTF_8);
        Map<String, byte[]> classes = Compile.java("review.Fresh", source);
        List<String> ids = new ArrayList<>();
        for (Lifter.MethodInfo m : Lifter.methods(ClassPath.ofClasses(classes), "review.Fresh")) {
            if (m.isStatic() && !m.id().contains("<clinit>")) {
                ids.add(m.id());
            }
        }
        assertTrue(ids.size() >= 19);
        for (String id : ids) {
            Jvm.agree(classes, id, 3000);
        }
    }

    @Test
    void theJvmDivisionShapesThatThrowDoThrowInTheIr() throws Exception {
        // One input per shape that must throw: the comparison above already covers the value cases.
        Map<String, byte[]> classes = Compile.java("p.D", SOURCE);
        Jvm.assertArithmetic(classes, "p.D#divs(IIII)I", 1, 0, 5, 5);
        Jvm.assertArithmetic(classes, "p.D#divs(IIII)I", 1, 1, 5, 0);
        Jvm.assertArithmetic(classes, "p.D#ldivs(JJ)J", 1L, 0L);
        Jvm.assertArithmetic(classes, "p.D#divSelf(II)I", 1, 0);
        Jvm.assertArithmetic(classes, "p.D#divDropped(II)I", 9, 0);
    }
}
