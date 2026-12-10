// Reviewer program for M1-T3 (the 26 M1 operations on operands outside the edge grid: the JDK side
// of the differential). See README.md next to this file.
//
// Not an `achates fixtures` fixture: it does not start with the `// achates-fixture` marker, so under
// tests/fixtures/review/ it is the reviewer's own file (docs/fixture-format.md section 1) and only
// run.sh reads it, with javac and java. It has no judged methods: it is a driver whose `main` prints
// rows, and its helpers take functional interfaces, which no `gen` hook describes. What a v2 header
// would say: source review (M1-T3); verdict ACCEPT; the evidence is the byte-for-byte comparison of
// its rows with RandDiff.lean's that run.sh makes (the JIT and -Xint must agree); javac 21 only.
//
// Prints "op a b result" for N seeded SplitMix64 operand pairs per operation (the stream restarts
// at seed 42 for each operation; the same stream is in RandDiff.lean). The divisor of the four
// divisions is masked to 0..7 so that zero divisors occur; ArithmeticException prints as "AE".
// Every arithmetic in a lambda is one JVM instruction (javac; see javap -c), except the two
// composite rows: i2l_lo = l2i(lushr(i2l a, 32)) (the high word of the sign extension) and
// l2i = i2l(l2i a) (the narrowing, printed as a long).
public class RandDiff {
    static long s;
    static long next() {
        s += 0x9E3779B97F4A7C15L;
        long z = s;
        z = (z ^ (z >>> 30)) * 0xBF58476D1CE4E5B9L;
        z = (z ^ (z >>> 27)) * 0x94D049BB133111EBL;
        return z ^ (z >>> 31);
    }
    static int ni() { return (int) next(); }
    static long nl() { return next(); }
    interface II { int f(int a, int b); }
    interface LL { long f(long a, long b); }
    interface LI { long f(long a, int b); }
    static void ii(String op, int n, II f) {
        s = 42;
        for (int k = 0; k < n; k++) {
            int a = ni(), b = ni();
            String r;
            try { r = Integer.toString(f.f(a, b)); } catch (ArithmeticException e) { r = "AE"; }
            System.out.println(op + " " + a + " " + b + " " + r);
        }
    }
    static void ll(String op, int n, LL f) {
        s = 42;
        for (int k = 0; k < n; k++) {
            long a = nl(), b = nl();
            String r;
            try { r = Long.toString(f.f(a, b)); } catch (ArithmeticException e) { r = "AE"; }
            System.out.println(op + " " + a + " " + b + " " + r);
        }
    }
    static void li(String op, int n, LI f) {
        s = 42;
        for (int k = 0; k < n; k++) {
            long a = nl();
            int b = ni();
            System.out.println(op + " " + a + " " + b + " " + f.f(a, b));
        }
    }
    public static void main(String[] args) {
        int n = Integer.parseInt(args[0]);
        ii("iadd", n, (a, b) -> a + b);
        ii("isub", n, (a, b) -> a - b);
        ii("imul", n, (a, b) -> a * b);
        ii("idiv", n, (a, b) -> a / (b & 7));
        ii("irem", n, (a, b) -> a % (b & 7));
        ii("iand", n, (a, b) -> a & b);
        ii("ior", n, (a, b) -> a | b);
        ii("ixor", n, (a, b) -> a ^ b);
        ii("ishl", n, (a, b) -> a << b);
        ii("ishr", n, (a, b) -> a >> b);
        ii("iushr", n, (a, b) -> a >>> b);
        ii("ineg", n, (a, b) -> -a);
        ii("i2l_lo", n, (a, b) -> (int) ((long) a >>> 32));
        ll("ladd", n, (a, b) -> a + b);
        ll("lsub", n, (a, b) -> a - b);
        ll("lmul", n, (a, b) -> a * b);
        ll("ldiv", n, (a, b) -> a / (b & 7));
        ll("lrem", n, (a, b) -> a % (b & 7));
        ll("land", n, (a, b) -> a & b);
        ll("lor", n, (a, b) -> a | b);
        ll("lxor", n, (a, b) -> a ^ b);
        li("lshl", n, (a, b) -> a << b);
        li("lshr", n, (a, b) -> a >> b);
        li("lushr", n, (a, b) -> a >>> b);
        ll("lneg", n, (a, b) -> -a);
        ll("l2i", n, (a, b) -> (long) (int) a);
    }
}
