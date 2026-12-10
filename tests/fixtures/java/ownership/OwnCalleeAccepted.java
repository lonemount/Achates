// achates-fixture
// source: ownership-rule
// feature: OwnCalleeAccepted
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:callee-models
// method: twice
// method: callsTwice
// method: lenOfNew
// bound: n in -3..40
// method: callsLenOfNew
// bound: n in -3..40
// method: isEven
// bound: n in 0..60
// method: isOdd
// bound: n in 0..60

package ownership;

// A call of a method that has a model is accepted (docs/ownership.md section 6, `callee-models`). `lenOfNew` has an array of its
// own inside and is in S; `callsLenOfNew` calls it. `isEven` and `isOdd` call each other: a cycle of calls is accepted when each
// of its methods is judged alone without a reason (section 8, "Callees"). The callees pass `int` only: an array is never passed to
// a call in M3.
public final class OwnCalleeAccepted {
    static int twice(int x) { return x * 2; }
    static int callsTwice(int x) { return twice(x) + 1; }
    static int lenOfNew(int n) {
        int[] t = new int[n];
        t[0] = n;
        return t.length + t[0];
    }
    static int callsLenOfNew(int n) { return lenOfNew(n) + lenOfNew(n + 1); }
    static int isEven(int n) { return n == 0 ? 1 : isOdd(n - 1); }
    static int isOdd(int n) { return n == 0 ? 0 : isEven(n - 1); }
}
