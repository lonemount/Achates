// achates-fixture
// source: ownership-rule
// feature: OwnMultiFull
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:null-elements
// method: full
// bound: n in -2..8, m in -2..8
// method: full3
// bound: a in -2..4, b in -2..4, c in -2..4
// method: fullConst

package ownership;

// A fresh array of every dimension has no null element (`new int[n][m]` is a multianewarray with a count for each dimension), so
// it is accepted, and returned as a fresh result (docs/ownership.md section 11 example 6: `full`). Java only: Kotlin has no
// multianewarray; its `Array(n) { IntArray(m) }` is an anewarray and is OwnKtArrayInit's reject.
public final class OwnMultiFull {
    static int[][] full(int n, int m) { return new int[n][m]; }
    static long[][][] full3(int a, int b, int c) { return new long[a][b][c]; }
    static int[][] fullConst() { return new int[2][3]; }
}
