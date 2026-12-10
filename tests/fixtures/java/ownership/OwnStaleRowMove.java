// achates-fixture
// source: ownership-rule
// feature: OwnStaleRowMove
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: rule:access-paths

package ownership;

// A path ended by a store into a slot on it: `t` holds the row that was at `m[0]`, then `m[0]` gets a new row, and the write
// `t[0] = 1` goes to the old row on the JVM while the model's path leads to the new one (docs/ownership.md section 4, event 2;
// section 11 example 4: `stale`).
public final class OwnStaleRowMove {
    static void stale(int[][] m) { int[] t = m[0]; m[0] = new int[2]; t[0] = 1; }
}
