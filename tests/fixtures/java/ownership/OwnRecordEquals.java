// achates-fixture
// source: ownership-rule
// feature: OwnRecordEquals
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: INVOKEDYNAMIC
// evidence: none
// covers: rule:records
// method: same

package ownership;

// A call of a record's `equals`. javac and ECJ generate the method with an `invokedynamic` of `ObjectMethods.bootstrap`
// (JDK 21), so the method that `invokevirtual Pair.equals` resolves to has an `invokedynamic` in its code, and the lifter
// refuses the call with `INVOKEDYNAMIC` at the call instruction, and no `UNKNOWN_EXTERNAL` beside it (docs/ir-spec.md L39; the
// call is not to a platform class, but to the record's own method).
public final class OwnRecordEquals {
    static boolean same(Pair a, Pair b) { return a.equals(b); }
}

record Pair(int x, int y) {
}
