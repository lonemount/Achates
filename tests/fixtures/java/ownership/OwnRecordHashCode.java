// achates-fixture
// source: ownership-rule
// feature: OwnRecordHashCode
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: rule:records
// method: hash

package ownership;

// A call of a record's `hashCode`: generated with an `invokedynamic` like `equals`, so the call is refused with `INVOKEDYNAMIC`
// (docs/ir-spec.md L39). The method that it resolves to is the record's own, not `Object.hashCode()`, so the reason is not
// `IDENTITY` (L37).
public final class OwnRecordHashCode {
    static int hash(Pair a) { return a.hashCode(); }
}

record Pair(int x, int y) {
}
