// achates-fixture
// source: promoted:review-M4-T3a
// feature: Calls
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries
// method: writeX(Lreview/Box;[I)V
// method: writeBoth(Lreview/Box;[I)V
// method: interiorWriteX(Lreview/Box;)V
// method: evenPair([I[II)V
// bound: n in 0..6
// method: oddPair([I[II)V
// bound: n in 0..6
// method: fillRec([II)V
// bound: len(a) in 0..6, i in 0..6
// method: interiorWriteBoth(Lreview/Box;)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: CallsDriver#run
// method: callEvenSame([I)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: CallsDriver#run
// method: tri1([I[II)V
// bound: n in 0..6
// method: tri2([I[II)V
// bound: n in 0..6
// method: tri3([I[II)V
// bound: n in 0..6
// method: callTri1Same([I)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: CallsDriver#run
// method: callTri2Same([I)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: CallsDriver#run
// method: callTri3Same([I)V
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: CallsDriver#run
package review;

// Reviewer fixture (M4-T3a, round 1; questions 6 and 7 of the request): the two clauses of section 5.1, rule 3, and the
// rounds of a component, as examples 15 and 16 of docs/ownership.md have them. `interiorWriteX` passes an object and its
// own array to a callee that writes `b.x` and reads `a[*]`: two places of one tree, ACCEPT (clause a holds and one
// argument is written). `interiorWriteBoth` passes the same to a callee that writes both: clause (b), the write-backs of
// the two trees would overlap, ALIAS_ARGS. `evenPair` and `oddPair` are one component; the write of `oddPair` reaches
// the summary of `evenPair` through the rounds, so `callEvenSame` is ALIAS_ARGS though `evenPair` writes nothing itself.
// `fillRec` passes one array to itself. `tri1`, `tri2` and `tri3` are a cycle of three in which only the first writes: a single round over the component, callees first from the member the callers reach first, leaves the write out of
// the summary of the member analysed before it (`tri3`), so `callTri3Same` is ALIAS_ARGS only at the fixpoint. The writes add 1: one array
// passed twice then changes, which check (5) of the monitor needs (a self-copy `a[0] = a[0]` changes nothing; M4-T2a, A7). The prototype's
// faults `nowrittenclause` and `nosccfix` are seen by a fixture that passes (run.sh, check 4, under --deep); the verdicts are the text's.
public class Calls {
    static void writeX(Box b, int[] a) { b.x = 1; int v = a[0]; }            // W = {b.x}, R = {a, a[*]}
    static void writeBoth(Box b, int[] a) { b.x = 1; a[0] = 2; }             // W = {b.x, a[*]}, R = {a}
    static void interiorWriteX(Box b) { writeX(b, b.w); }                    // ACCEPT, reads b, writes b
    static void interiorWriteBoth(Box b) { writeBoth(b, b.w); }              // REJECT ALIAS_ARGS: two written arguments that overlap (3b)
    static void evenPair(int[] a, int[] b, int n) { if (n <= 0) return; oddPair(a, b, n - 1); }
    static void oddPair(int[] a, int[] b, int n) { if (n <= 0) return; a[0] = b[0] + 1; evenPair(a, b, n - 1); }
    static void callEvenSame(int[] a) { evenPair(a, a, 3); }                 // REJECT ALIAS_ARGS: the partner's write is in the summary
    static void fillRec(int[] a, int i) { if (i >= a.length) return; a[i] = i; fillRec(a, i + 1); }   // ACCEPT, writes a
    static void tri1(int[] a, int[] b, int n) { if (n <= 0) return; a[0] = b[0] + 1; tri2(a, b, n - 1); }
    static void tri2(int[] a, int[] b, int n) { if (n <= 0) return; tri3(a, b, n - 1); }
    static void tri3(int[] a, int[] b, int n) { if (n <= 0) return; tri1(a, b, n - 1); }
    static void callTri1Same(int[] a) { tri1(a, a, 3); }                     // REJECT ALIAS_ARGS
    static void callTri2Same(int[] a) { tri2(a, a, 3); }                     // REJECT ALIAS_ARGS
    static void callTri3Same(int[] a) { tri3(a, a, 3); }                     // REJECT ALIAS_ARGS: the write two members away
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[2]; }                                           // the default builder of docs/fixture-format.md 9.1; not judged
}

final class CallsDriver {
    static void run() {
        Box b = new Box();
        Calls.interiorWriteBoth(b);      // writeBoth(b, b.w): the array is reached through both arguments
        int[] a = new int[2];
        Calls.callEvenSame(a);           // evenPair(a, a, 3): one array twice, written through the first by oddPair
        Calls.callTri1Same(a); Calls.callTri2Same(a); Calls.callTri3Same(a);
        if (b.w[0] != 2 || b.x != 1) throw new IllegalStateException();
    }
}
