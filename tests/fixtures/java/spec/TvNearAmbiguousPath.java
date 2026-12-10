// achates-fixture
// source: jvm-spec
// feature: TvNearAmbiguousPath
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: AMBIGUOUS_PATH
// evidence: none
// covers: corner:tv-near-miss, rule:merge-paths

package spec;

// Near-miss (M12-F1): a local that holds a parameter on one path and a fresh array on the other, returned after the merge. The checker cannot
// say which object the result is (docs/ownership.md section 4, paths): AMBIGUOUS_PATH. The semantics gives each run a meaning all the same.
public final class TvNearAmbiguousPath {
    static int[] pick(int[] a, boolean z) { return z ? a : new int[a.length]; }
}
