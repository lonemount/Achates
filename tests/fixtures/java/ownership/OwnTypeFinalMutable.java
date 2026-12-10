// achates-fixture
// source: ownership-rule
// feature: OwnTypeFinalMutable
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:params-borrowed
// method: add
// method: peek

package ownership;

// A final class with mutable scalar fields is an owned class (docs/ownership.md section 3, rule 2): it is in a footprint, so
// the parameter is borrowed, written in place and listed in `writes`, and the arguments of one call are disjoint. `Acc` has the
// implicit no-argument constructor, so the default builder of docs/fixture-format.md 9.1 gives its fields the edge values.
public final class OwnTypeFinalMutable {
    static void add(Acc a, int x) {
        a.total += x;
        a.count++;
    }
    static long peek(Acc a) { return a.total + a.count; }
}

final class Acc {
    int total;
    long count;
}
