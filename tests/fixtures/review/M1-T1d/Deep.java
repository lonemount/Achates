// achates-fixture
// source: promoted:review-M1-T1d
// feature: Deep
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

// L13 of docs/ir-spec.md on javac shapes at the depth bound N = 64 (3.4). Each method is on one line, so every
// statement's `line` is the declaration's. expected/Deep.ir.json is the document a lifter that follows L1-L13
// writes (derived by tools/Depth.java from the spec, not from any lifter): a left chain of 64 loads (sum64) or 63
// negations (neg63) is depth 64 and stays one expression; one more level stores the depth-64 operand in a temporary
// at the instruction that pops it (sum65, neg64, storeDeep, convDeep, shiftDeep, longNeg64); a chain of n `ineg`
// gets floor((n - 1) / 63) temporaries (neg126: one, neg127: two); a `dup` copy of a stored tree is stored again
// (dupAdd); L3 stores a deep entry that reads a local before `iinc` assigns it, at any depth (postDeep), and L13
// fires first when the deep operand is popped before the `iinc` (negAddPost); the `toBool` of a `Z` return stores
// a depth-64 entry (boolDeep) and leaves depth 63 alone (boolDeep63).
package p;

public class Deep {
    public static int sum64(int x) { return x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x; }
    public static int sum65(int x) { return x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x; }
    public static int neg63(int x) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x; }
    public static int neg64(int x) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x; }
    public static int neg126(int x) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x; }
    public static int neg127(int x) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x; }
    public static int storeDeep(int x) { int y = x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x; return y; }
    public static long convDeep(int x) { return (long) (x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x + x); }
    public static long shiftDeep(long a, int n) { return a << (n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n + n); }
    public static long longNeg64(long a) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - a; }
    public static int dupAdd(int x) { int y; return (y = - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x) + y; }
    public static int postDeep(int x) { return - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x + x++; }
    public static int negAddPost(int x) { return (- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - x + 1) + x++; }
    public static boolean boolDeep(boolean p) { return p ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true; }
    public static boolean boolDeep63(boolean p) { return p ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true ^ true; }
}
