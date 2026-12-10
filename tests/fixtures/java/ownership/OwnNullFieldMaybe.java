// achates-fixture
// source: ownership-rule
// feature: OwnNullFieldMaybe
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: rule:field-nonnull
// method: <init>(Z)V

package ownership;

// `this.w = flag ? new int[2] : null`: the value that is stored is `null` on one path and a fresh array on the other, so its
// binding after the join is maybe-null (`Null` joined with `Ref`, docs/ownership.md section 4). A maybe-null value stored into a
// field of an array type is `NULLABLE_FIELD`, and nothing is assigned (section 5, the row of `store field := load t` with `t` maybe-null).
public final class OwnNullFieldMaybe {
    int[] w;
    OwnNullFieldMaybe(boolean flag) { this.w = flag ? new int[2] : null; }
}
