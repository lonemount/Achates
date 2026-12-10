// achates-fixture
// source: ownership-rule
// feature: OwnRecordToString
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: rule:records
// method: text

package ownership;

// A call of a record's `toString`: generated with an `invokedynamic`, so the call is refused with `INVOKEDYNAMIC` (docs/ir-spec.md
// L39). The method drops the result (a `String`), so no type of the platform is in its signature or its locals.
public final class OwnRecordToString {
    static int text(Pair a) {
        a.toString();
        return 1;
    }
}

record Pair(int x, int y) {
}
