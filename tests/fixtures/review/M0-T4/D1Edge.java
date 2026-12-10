package review;

/**
 * Reviewer program for M0-T4 (D1 spike: Java integers on BitVec). See README.md next to this file.
 *
 * Not an `achates fixtures` fixture: it does not start with the `// achates-fixture` marker, so under
 * tests/fixtures/review/ it is the reviewer's own file (docs/fixture-format.md section 1) and only
 * check.sh reads it, with javac and java. It has no judged methods: it is a differential driver
 * whose `main` prints a grid, and its helpers take functional interfaces, which no `gen` hook
 * describes. What a v2 header would say: source jvm-spec; the 24 instructions listed below, which
 * `javap -c` shows; verdict ACCEPT; the evidence is the byte-identical grid that check.sh compares
 * (Lean against the JDK); javac only.
 *
 * One static method per instruction, in the shape M1 lifts, plus compositions (a narrowing after an
 * arithmetic operation, a long shift with a long count, which javac compiles as l2i then lshl).
 * `main` prints one row per (operation, operands) over operand lists chosen to lie outside the
 * spike's grid: "op a b result" ("_" for a missing b; "ArithmeticException" for a throw). The Lean
 * side (D1Edge.lean) prints the same rows from the D1 definitions; check.sh compares them.
 * The operand lists must equal INTS, LONGS and SHIFTS in D1Edge.lean.
 */
public class D1Edge {
    // ---- the instructions (JVMS SE 21 §6.5) ----
    static int add(int a, int b) { return a + b; }
    static int sub(int a, int b) { return a - b; }
    static int mul(int a, int b) { return a * b; }
    static int div(int a, int b) { return a / b; }
    static int rem(int a, int b) { return a % b; }
    static int neg(int a) { return -a; }
    static int shl(int a, int s) { return a << s; }
    static int shr(int a, int s) { return a >> s; }
    static int ushr(int a, int s) { return a >>> s; }
    static long i2l(int a) { return a; }
    static int i2b(int a) { return (byte) a; }
    static int i2s(int a) { return (short) a; }
    static int i2c(int a) { return (char) a; }
    static long ladd(long a, long b) { return a + b; }
    static long lsub(long a, long b) { return a - b; }
    static long lmul(long a, long b) { return a * b; }
    static long ldiv(long a, long b) { return a / b; }
    static long lrem(long a, long b) { return a % b; }
    static long lneg(long a) { return -a; }
    static long lshl(long a, int s) { return a << s; }
    static long lshr(long a, int s) { return a >> s; }
    static long lushr(long a, int s) { return a >>> s; }
    static int l2i(long a) { return (int) a; }
    /** The lcmp instruction itself (javac: lcmp; ifge / lcmp; ifne), not Long.compare. */
    static int lcmp(long a, long b) { return a < b ? -1 : (a == b ? 0 : 1); }

    // ---- compositions: the operand of one instruction is the result of another ----
    static int addB(int a, int b) { return (byte) (a + b); }          // iadd; i2b
    static int mulC(int a, int b) { return (char) (a * b); }          // imul; i2c
    static int shrS(int a, int s) { return (short) (a >> s); }        // ishr; i2s
    static int mulL2I(long a, long b) { return (int) (a * b); }       // lmul; l2i
    static int divBS(int a, int b) { return (byte) a / (short) b; }   // i2b, i2s; idiv (throws when (short) b == 0)
    static long i2lShl(int a, int s) { return ((long) a) << s; }      // i2l; lshl
    static int l2iUshr(long a, int s) { return ((int) a) >>> s; }     // l2i; iushr
    static long shlLL(long a, long s) { return a << s; }              // l2i on the count; lshl
    static int shlIL(int a, long s) { return a << s; }                // l2i on the count; ishl
    static int shlCmp(long a, int s) { return lcmp(a << s, a); }      // lshl; lcmp

    // ---- operands: none of the pairs below is in the spike's 15,634-row grid ----
    static final int[] INTS = {
        4, -4, 5, -5, 6, -6, 9, -9, 11, -11, 13, 100, -100, 1000, -1000,
        129, -127, -255, -256, -257, 257, 383, -383, 32769, -32767, 65537, -65535, -65536, -65537,
        16711935, -16711936, 2147418112, -2147418113, 65408, -889275714,
        1073741824, -1073741824, 1073741823, -1073741825, 2147483629, -2147483629,
        1000000007, -1000000007, 46341, -46341, 46340
    };
    static final long[] LONGS = {
        4L, -4L, 5L, -5L, 6L, -6L, 9L, -9L, 100L, -100L,
        4294967297L, -4294967297L, 281474976710655L, -281474976710656L,
        4611686018427387904L, -4611686018427387904L, 4611686018427387905L,
        1099511627776L, -1099511627776L, 1000000000000000003L, -1000000000000000003L,
        1085102592571150095L, -1085102592571150096L, 3037000499L, 3037000500L, -3037000500L,
        9223372034707292160L, -9223372034707292161L, 9223372036854775805L, -9223372036854775806L
    };
    static final int[] SHIFTS = {
        3, 4, 6, 7, 8, 15, 16, 17, 24, 30, 34, 40, 48, 62, 66, 95, 96, 97, 126, 129, 191, 192, 1023, 1024,
        -3, -30, -63, -65, -66, -96, -128, -129, 65535, 65536,
        2147483584, 2147483616, 2147483615, -2147483647, -2147483583, 1000000007, -1000000007,
        1073741824, 1073741823
    };

    interface II { long f(int a, int b); }
    interface LL { long f(long a, long b); }
    interface LI { long f(long a, int b); }
    interface IL { long f(int a, long b); }
    interface I1 { long f(int a); }
    interface L1 { long f(long a); }

    static final StringBuilder out = new StringBuilder();
    static void row(String name, String a, String b, long r, boolean exc) {
        out.append(name).append(' ').append(a).append(' ').append(b).append(' ')
           .append(exc ? "ArithmeticException" : Long.toString(r)).append('\n');
    }
    static void ii(String n, II f) {
        for (int a : INTS) for (int b : INTS) {
            long r = 0; boolean e = false;
            try { r = f.f(a, b); } catch (ArithmeticException x) { e = true; }
            row(n, "" + a, "" + b, r, e);
        }
    }
    static void is(String n, II f) { for (int a : INTS) for (int s : SHIFTS) row(n, "" + a, "" + s, f.f(a, s), false); }
    static void ll(String n, LL f) {
        for (long a : LONGS) for (long b : LONGS) {
            long r = 0; boolean e = false;
            try { r = f.f(a, b); } catch (ArithmeticException x) { e = true; }
            row(n, "" + a, "" + b, r, e);
        }
    }
    static void ls(String n, LI f) { for (long a : LONGS) for (int s : SHIFTS) row(n, "" + a, "" + s, f.f(a, s), false); }
    static void il(String n, IL f) { for (int a : INTS) for (long b : LONGS) row(n, "" + a, "" + b, f.f(a, b), false); }
    static void i1(String n, I1 f) { for (int a : INTS) row(n, "" + a, "_", f.f(a), false); }
    static void l1(String n, L1 f) { for (long a : LONGS) row(n, "" + a, "_", f.f(a), false); }

    public static void main(String[] args) {
        ii("iadd", D1Edge::add); ii("isub", D1Edge::sub); ii("imul", D1Edge::mul);
        ii("idiv", D1Edge::div); ii("irem", D1Edge::rem);
        is("ishl", D1Edge::shl); is("ishr", D1Edge::shr); is("iushr", D1Edge::ushr);
        i1("ineg", D1Edge::neg); i1("i2l", D1Edge::i2l); i1("i2b", D1Edge::i2b); i1("i2s", D1Edge::i2s); i1("i2c", D1Edge::i2c);
        ll("ladd", D1Edge::ladd); ll("lsub", D1Edge::lsub); ll("lmul", D1Edge::lmul);
        ll("ldiv", D1Edge::ldiv); ll("lrem", D1Edge::lrem);
        ls("lshl", D1Edge::lshl); ls("lshr", D1Edge::lshr); ls("lushr", D1Edge::lushr);
        l1("lneg", D1Edge::lneg); l1("l2i", D1Edge::l2i); ll("lcmp", D1Edge::lcmp);
        ii("addB", D1Edge::addB); ii("mulC", D1Edge::mulC); is("shrS", D1Edge::shrS);
        ll("mulL2I", D1Edge::mulL2I); ii("divBS", D1Edge::divBS);
        is("i2lShl", D1Edge::i2lShl); ls("l2iUshr", D1Edge::l2iUshr);
        ll("shlLL", D1Edge::shlLL); il("shlIL", D1Edge::shlIL); ls("shlCmp", D1Edge::shlCmp);
        System.out.print(out);
    }
}
