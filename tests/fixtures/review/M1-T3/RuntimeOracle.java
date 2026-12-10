import java.util.*;

/**
 * Scratch oracle for the Achates D1 spike (M0-T4). Runs on the pinned JDK, outside the repository.
 * Prints one line per (operation, operands): "op a b result", where result is the decimal value or
 * "ArithmeticException". Unary operations print "_" for b. After the rows it prints one
 * "# checksum op 0x<hex>" line per operation: FNV-1a-style fold over the outcomes in row order,
 * from h = 0xcbf29ce484222325, one step h = (h ^ x) * 0x100000001b3 per word x. The exception is
 * out of band: a result r (an int result sign-extended to a long) folds the tag 0 and then r;
 * ArithmeticException folds the tag 1 alone. No long stands for the exception, because every
 * long is a result some operation can produce (lmul(4294967297L, 1099511627776L) == 1L << 40).
 * The operand lists must equal the lists in lean/Spikes/D1.lean.
 */
public class RuntimeOracle {
    static final int[] INTS = {
        0, 1, -1, 2, -2, 3, -3, 7, -7, 10, -10, 31, 32, 33, 127, 128, -128, -129, 255, 256,
        32767, 32768, -32768, -32769, 65535, 65536, 2147483647, 2147483646, -2147483648, -2147483647,
        1431655765, -1431655766, 305419896, -559038737
    };
    static final long[] LONGS = {
        0L, 1L, -1L, 2L, -2L, 3L, -3L, 7L, -7L, 10L, -10L, 127L, -128L, 255L, 65535L,
        2147483647L, 2147483648L, -2147483648L, -2147483649L, 4294967295L, 4294967296L, -4294967296L,
        9223372036854775807L, 9223372036854775806L, -9223372036854775808L, -9223372036854775807L,
        6148914691236517205L, -6148914691236517206L, 1311768467463790320L, -2401053088876216593L
    };
    static final int[] SHIFTS = {
        0, 1, 2, 5, 31, 32, 33, 63, 64, 65, -1, -2, -31, -32, -33, -64,
        -2147483648, 2147483647, 127, 128, 255, 256
    };
    static final long P = 0x100000001b3L;

    interface II { long f(int a, int b); }
    interface LL { long f(long a, long b); }
    interface LI { long f(long a, int b); }
    interface I1 { long f(int a); }
    interface L1 { long f(long a); }

    static String name;
    static long h;
    static StringBuilder out = new StringBuilder();

    static void begin(String n) { name = n; h = 0xcbf29ce484222325L; }
    static void row(String a, String b, boolean exc, long r) {
        out.append(name).append(' ').append(a).append(' ').append(b).append(' ')
           .append(exc ? "ArithmeticException" : Long.toString(r)).append('\n');
        if (exc) {
            h = (h ^ 1) * P;
        } else {
            h = (h ^ 0) * P;
            h = (h ^ r) * P;
        }
    }
    static void row(String a, String b, long r) { row(a, b, false, r); }
    static void end() {
        out.append("# checksum ").append(name).append(" 0x").append(String.format("%016x", h)).append('\n');
    }

    static void ii(String n, II f) {
        begin(n);
        for (int a : INTS) for (int b : INTS) {
            long r = 0;
            boolean exc = false;
            try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; }
            row("" + a, "" + b, exc, r);
        }
        end();
    }
    static void is(String n, II f) {
        begin(n);
        for (int a : INTS) for (int b : SHIFTS) row("" + a, "" + b, f.f(a, b));
        end();
    }
    static void ll(String n, LL f) {
        begin(n);
        for (long a : LONGS) for (long b : LONGS) {
            long r = 0;
            boolean exc = false;
            try { r = f.f(a, b); } catch (ArithmeticException e) { exc = true; }
            row("" + a, "" + b, exc, r);
        }
        end();
    }
    static void ls(String n, LI f) {
        begin(n);
        for (long a : LONGS) for (int b : SHIFTS) row("" + a, "" + b, f.f(a, b));
        end();
    }
    static void i1(String n, I1 f) {
        begin(n);
        for (int a : INTS) row("" + a, "_", f.f(a));
        end();
    }
    static void l1(String n, L1 f) {
        begin(n);
        for (long a : LONGS) row("" + a, "_", f.f(a));
        end();
    }

    public static void main(String[] args) {
        // The arrays are read at run time (not compile-time constants), so javac cannot fold the
        // operations and the JVM executes the bytecode instruction for each.
        ii("iadd", (a, b) -> a + b);
        ii("isub", (a, b) -> a - b);
        ii("imul", (a, b) -> a * b);
        ii("idiv", (a, b) -> a / b);
        ii("irem", (a, b) -> a % b);
        is("ishl", (a, b) -> a << b);
        is("ishr", (a, b) -> a >> b);
        is("iushr", (a, b) -> a >>> b);
        i1("ineg", a -> -a);
        i1("i2l", a -> (long) a);
        i1("i2b", a -> (byte) a);
        i1("i2s", a -> (short) a);
        i1("i2c", a -> (char) a);
        ll("ladd", (a, b) -> a + b);
        ll("lsub", (a, b) -> a - b);
        ll("lmul", (a, b) -> a * b);
        ll("ldiv", (a, b) -> a / b);
        ll("lrem", (a, b) -> a % b);
        ls("lshl", (a, b) -> a << b);
        ls("lshr", (a, b) -> a >> b);
        ls("lushr", (a, b) -> a >>> b);
        l1("lneg", a -> -a);
        l1("l2i", a -> (int) a);
        ll("lcmp", (a, b) -> Long.compare(a, b));
        ii("iand", (a, b) -> a & b);
        ii("ior", (a, b) -> a | b);
        ii("ixor", (a, b) -> a ^ b);
        ll("land", (a, b) -> a & b);
        ll("lor", (a, b) -> a | b);
        ll("lxor", (a, b) -> a ^ b);
        System.out.print(out);
    }
}
