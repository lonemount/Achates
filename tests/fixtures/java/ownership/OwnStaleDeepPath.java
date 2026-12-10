// achates-fixture
// source: ownership-rule
// feature: OwnStaleDeepPath
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// A move that replaces an array above the one `t` names: `t = c[0][1]` has the path (P(0), 0, 1); the move of a fresh
// int[2][2] into `c[0]` has the slot (P(0), 0), which covers every path that goes through it (at least as many expressions, the
// first one may equal). Java only: Kotlin has no multianewarray, and `Array(2) { IntArray(2) }` is an anewarray.
public final class OwnStaleDeepPath {
    static void deep(int[][][] c) { int[] t = c[0][1]; c[0] = new int[2][2]; t[0] = 1; }
}
