// achates-fixture
// source: tricky-source
// feature: RecursionArray
// compilers: javac, ecj
// milestone: M4
// method: fill
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: sumFrom
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: reverse
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: sumRange
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100, lo in -2..100, hi in -2..100
// method: ping
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: pong
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual, tricky:recursion-bounded, rule:summaries
// bound: len(a) in 0..100
// method: copyRec
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-direct, tricky:recursion-bounded, rule:call-sites
// bound: len(dst) in 0..100, len(src) in 0..100
// method: selfCopyRec
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: RecursionArrayDriver#run
// covers: tricky:recursion-direct, rule:call-sites
// method: spreadRec
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: RecursionArrayDriver#run
// covers: tricky:recursion-direct, rule:params-borrowed

package tricky;

// Recursion over an array: the array is the argument of every call and each activation writes one cell and passes the same array
// on. `fill`, `reverse`, `ping` and `pong` write into the array they were given (`writes: a`), `sumFrom` and `sumRange` read it
// and return a scalar; `ping` and `pong` call each other, `reverse` and `sumRange` change two indices at once (`sumRange` halves
// the range, so each activation calls itself twice). The summary of a self-recursive or mutually recursive writer is the union of
// its own writes and its calls' (docs/ownership.md 5.1, "Strongly connected components"), and one array in a call is no overlap
// (rule 3 needs two arguments), so each is accepted. An index that leaves the array throws at the first cell outside, in the same
// class on both sides: no method here runs deeper than the array is long (the base case stops at `a.length`; `reverse` at the
// crossing of its two indices; `sumRange` halves), and the bounds keep the arrays at most 100 long. `copyRec` takes two arrays and
// is accepted too: its two roots are different, so the write to the first and the read of the second do not meet.
//
// The two near misses break one rule each. `selfCopyRec` hands the same array to both parameters of `copyRec`, which writes the
// first and reads the second: the places `a[*]` and `a[*]` overlap (rule 3a of section 5.1, `ALIAS_ARGS`). `spreadRec` stores a row
// of its parameter into the next slot (`m[i + 1] = m[i]`): a reference rooted at a parameter goes into a slot (`ALIAS_STORE`), and
// after the call three slots of `m` hold one row. The witness shows both on the JVM: it writes through one name and reads through
// the other. `copyRec` stores `src[i] + 1` so that the array passed twice changes (a cell copied onto itself changes nothing, and
// check (5) would see nothing).
public final class RecursionArray {
    static void fill(int[] a, int i, int v) {
        if (i >= a.length) return;
        a[i] = v + i;
        fill(a, i + 1, v);
    }

    static int sumFrom(int[] a, int i) {
        if (i >= a.length) return 0;
        return a[i] + sumFrom(a, i + 1);
    }

    static void reverse(int[] a, int lo, int hi) {
        if (lo >= hi) return;
        int t = a[lo];
        a[lo] = a[hi];
        a[hi] = t;
        reverse(a, lo + 1, hi - 1);
    }

    static int sumRange(int[] a, int lo, int hi) {
        if (lo >= hi) return 0;
        if (hi - lo == 1) return a[lo];
        int mid = lo + (hi - lo) / 2;
        return sumRange(a, lo, mid) + sumRange(a, mid, hi);
    }

    static void ping(int[] a, int i) {
        if (i >= a.length) return;
        a[i] += 1;
        pong(a, i + 1);
    }

    static void pong(int[] a, int i) {
        if (i >= a.length) return;
        a[i] *= 2;
        ping(a, i + 1);
    }

    static void copyRec(int[] dst, int[] src, int i) {
        if (i >= dst.length || i >= src.length) return;
        dst[i] = src[i] + 1;
        copyRec(dst, src, i + 1);
    }

    static void selfCopyRec(int[] a) { copyRec(a, a, 0); }

    static void spreadRec(int[][] m, int i) {
        if (i >= m.length - 1) return;
        m[i + 1] = m[i];
        spreadRec(m, i + 1);
    }
}

final class RecursionArrayDriver {
    static void run() {
        int[] a = new int[4];
        a[0] = 3;
        a[1] = 5;
        RecursionArray.selfCopyRec(a);
        if (a[0] != 4 || a[1] != 6) { throw new IllegalStateException("selfCopyRec"); }
        int[][] m = new int[3][2];
        m[0][0] = 1;
        RecursionArray.spreadRec(m, 0);
        m[0][0] = 7;
        if (m[2][0] != 7) { throw new IllegalStateException("not shared"); }
    }
}
