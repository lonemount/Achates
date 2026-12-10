// achates-fixture
// source: promoted:review-M4-T3a
// feature: StoreReads
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:params-borrowed
// method: setLen([I[I)V
// method: setLenIdx([I[II)V
// method: callTwo([I[I)V
// method: callSame([I)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: StoreReadsDriver#run
package review;

// Reviewer fixture (M4-T3a, round 1; question 8 of the request, `reads`). The table of docs/ownership.md section 5 lists,
// for a scalar `store`, the use `a` and the write of the slot and nothing else; the `alen`s that the value or the index of
// the store may hold are uses and reads by section 4 ("Uses": an `alen`) and by section 5.1 ("every heap read, store,
// check.index and alen of a path rooted at a parameter is in them"), as the rows of `assign`, `check.newsize` and `if` say
// in so many words. These pin that reading, which the prototype follows: `setLen` and `setLenIdx` read `b` (`reads: [a, b]`),
// and `callSame`, which passes one array for both, is ALIAS_ARGS, because the shape `b` (no step) of `R` at `a` overlaps
// the shape `a[*]` of `W` at `a` (section 5.1, rule 3a). `callTwo` passes two arrays: ACCEPT.
public class StoreReads {
    static void setLen(int[] a, int[] b) { a[0] = b.length; }              // ACCEPT: reads [a, b], writes [a]
    static void setLenIdx(int[] a, int[] b, int v) { a[b.length & 1] = v; } // ACCEPT: reads [a, b], writes [a]
    static void callSame(int[] a) { setLen(a, a); }                        // REJECT ALIAS_ARGS: one array, written through the first and read through the second
    static void callTwo(int[] a, int[] b) { setLenIdx(a, b, 3); }          // ACCEPT: reads [a, b], writes [a]
}

final class StoreReadsDriver {
    static void run() {
        int[] a = new int[3];
        StoreReads.callSame(a);         // the callee's two arguments are one object
        if (a[0] != 3) throw new IllegalStateException();
    }
}
