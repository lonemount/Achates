// achates-fixture
// source: ownership-rule
// feature: OwnNonNullParam
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params

package ownership;

// A reference parameter is dereferenced with no null check: it is `Ref((P(k)))` and `nonnull(p)` is in the manifest's
// assumptions, so the read needs nothing (docs/ownership.md section 6, `nonnull-params`; section 11 example 7: `first`). The
// generated inputs are never null, since they satisfy the assumptions. A row of a parameter is non-null too: `nonnull(m)` says
// that nothing reachable from `m` is null.
public final class OwnNonNullParam {
    static int first(int[] a) { return a[0]; }
    static int firstRow(int[][] m) { return m[0][0]; }
    static int len(int[] a) { return a.length; }
}
