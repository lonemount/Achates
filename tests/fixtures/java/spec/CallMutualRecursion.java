// achates-fixture
// source: jvm-spec
// feature: CallMutualRecursion
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual
// method: ping(I)I
// bound: n in -3..500
// method: pong(I)I
// bound: n in -3..500
// method: pingLong(J)J
// bound: n in -3..500
// method: pongLong(J)J
// bound: n in -3..500
// method: both(I)I
// bound: n in -3..500

package spec;

// Two static methods that call each other, once on int and once on long. `ping` steps by 1 and `pong` by 2, with a different
// amount added at each, so a call that lands in the wrong method changes the result. `both` calls each from outside the cycle.
// A start at 0 or below returns at once; the bound limits the depth above.
public final class CallMutualRecursion {
    static int ping(int n) {
        if (n <= 0) return 0;
        return 1 + pong(n - 1);
    }
    static int pong(int n) {
        if (n <= 0) return 0;
        return 2 + ping(n - 2);
    }
    static long pingLong(long n) {
        if (n <= 0L) return 0L;
        return n + pongLong(n - 1L);
    }
    static long pongLong(long n) {
        if (n <= 0L) return 1L;
        return n * 3L + pingLong(n - 2L);
    }
    static int both(int n) { return ping(n) * 1000 + pong(n); }
}
