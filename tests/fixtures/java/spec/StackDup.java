// achates-fixture
// source: jvm-spec
// feature: StackDup
// compilers: javac, ecj
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// dup: a chained assignment x = y = k on int, and an assignment used as a value. dup2: the same on long. `dupWiden` dups an
// int and then widens it (dup, istore, i2l). `dupCompound` uses the value of a compound assignment.
public final class StackDup {
    static int chain(int k) {
        int x;
        int y;
        x = y = k;
        return x + y * 2;
    }

    static int chain3(int k) {
        int x;
        int y;
        int z;
        x = y = z = k + 1;
        return x * 100 + y * 10 + z;
    }

    static int assignValue(int k) {
        int x;
        return x = k * 3;
    }

    static int dupCompound(int k) {
        int y = k;
        int z;
        z = (y += k);
        return z * 2 + y;
    }

    static long chainL(long k) {
        long x;
        long y;
        x = y = k * 3;
        return x + y * 2;
    }

    static long chain3L(long k) {
        long x;
        long y;
        long z;
        x = y = z = k + 1;
        return x * 100 + y * 10 + z;
    }

    static long assignValueL(long k) {
        long x;
        return x = k * 3;
    }

    static long dupCompoundL(long k) {
        long y = k;
        long z;
        z = (y += k);
        return z * 2 + y;
    }

    static long dupWiden(int k) {
        int y;
        long x = y = k;
        return x + y;
    }
}
