// achates-fixture
// source: tricky-source
// feature: ArrVarargs
// compilers: javac, ecj
// milestone: M4
// method: sum
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: callThree
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: callNone
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: callPassArray
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:params-borrowed
// method: bump
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:params-borrowed
// method: callBump
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: add
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites
// method: addFresh
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:fresh-allocations
// method: addSame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: ArrVarargsDriver#run
// covers: rule:call-sites
// method: keep
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ArrVarargsDriver#run
// covers: rule:params-borrowed
// method: callKeep
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky;

// A varargs method has one array parameter, and a call that lists the arguments builds the array at the call site: `sum(a, b, c)`
// is `newarray int` of 3, three `iastore`s and `invokestatic sum([I)I`, and `sum()` passes an array of length 0. The array is a
// fresh root of the caller (docs/ownership.md 5.1, rule 6: a root `A(s)` of its own), moved nowhere, so the callee's reads and
// writes through it are no overlap with anything. `callThree`, `callNone` and `callBump` build it; `callPassArray` passes the
// caller's own array with no allocation, since the argument already has the type `int[]` (the call reads it: accepted). `bump`
// writes every cell of the array it was given and returns the sum of the first and the last, so `callBump` calls a callee that
// writes a fresh array and reads the result back; with no extra argument the array has length 0 and `xs[0]` throws, in the same
// class on both sides (docs/promise/same-behavior.md).
//
// The near misses. `add(dst, src...)` writes `dst` and reads `src`. `addFresh(a, x)` lists three values as the varargs, so `src`
// is a fresh array and the call is accepted. `addSame(a)` writes `add(a, a)`: with an `int[]` argument the compiler passes the
// array itself and builds none, so the two parameters of `add` name one array, where the callee writes one and reads the other
// (`ALIAS_ARGS`). `keep` returns its varargs array (`ALIAS_RETURN`: the result is the parameter). The array that a call site
// builds is fresh, but a callee is judged alone, so `keep` is rejected; `callKeep`, which only calls it, has no reason of its own
// and no model for its callee (`UNKNOWN_EXTERNAL`).
public final class ArrVarargs {
    static int sum(int... xs) {
        int s = 0;
        for (int x : xs) { s += x; }
        return s;
    }

    static int callThree(int a, int b, int c) { return sum(a, b, c); }

    static int callNone() { return sum(); }

    static int callPassArray(int[] a) { return sum(a); }

    static int bump(int k, int... xs) {
        for (int i = 0; i < xs.length; i++) { xs[i] += k; }
        return xs[0] + xs[xs.length - 1];
    }

    static int callBump(int k, int a, int b) { return bump(k, a, b); }

    static void add(int[] dst, int... src) {
        for (int i = 0; i < dst.length && i < src.length; i++) { dst[i] += src[i]; }
    }

    static void addFresh(int[] a, int x) { add(a, x, x, x); }

    static void addSame(int[] a) { add(a, a); }

    static int[] keep(int... xs) { return xs; }

    static int[] callKeep(int a, int b) { return keep(a, b); }
}

final class ArrVarargsDriver {
    static void run() {
        int[] a = new int[3];
        a[0] = 1;
        a[1] = 2;
        ArrVarargs.addSame(a);
        if (a[0] != 2 || a[1] != 4) { throw new IllegalStateException("addSame"); }
        int[] src = new int[2];
        int[] r = ArrVarargs.keep(src);
        r[0] = 5;
        if (src[0] != 5) { throw new IllegalStateException("not shared"); }
    }
}
