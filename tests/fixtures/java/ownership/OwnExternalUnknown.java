// achates-fixture
// source: ownership-rule
// feature: OwnExternalUnknown
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: rev
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// method: reverseAbs
// reason: UNKNOWN_EXTERNAL:java.lang.Integer#reverse(I)I
// method: twice
// reason: UNKNOWN_EXTERNAL:ownership.OwnExternalUnknown#rev(I)I

package ownership;

// `Integer.reverse(int)` is not a row of docs/ir-spec.md 7.2's table (E1): `Integer` has five admitted rows, `numberOfLeadingZeros`,
// `numberOfTrailingZeros`, `bitCount`, `rotateLeft` and `rotateRight`, and E2 links an instruction only when its owner, name and
// descriptor are string-equal to a row. So the call has no model: `UNKNOWN_EXTERNAL:<callee id>` at the instruction (7.1), and the
// emitter's external template gets an entry for the key `java.lang.Integer#reverse(I)I` (docs/naming.md, "The external template").
// `reverseAbs` calls a row that is linked (`Math.abs`) around the one that is not: each call is judged on its own, the linked one adds
// no reason and the other adds its own. `twice` calls `rev`, a method of this document that the lifter refuses: its callee id is the
// reason (docs/ownership.md section 8, "Callees"), and, since `rev` is a recorded method, no template entry for it.
public final class OwnExternalUnknown {
    static int rev(int x) { return Integer.reverse(x); }

    static int reverseAbs(int x) { return Math.abs(Integer.reverse(x)); }

    static int twice(int x) { return rev(rev(x)); }
}
