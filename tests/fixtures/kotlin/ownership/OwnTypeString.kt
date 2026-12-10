// achates-fixture
// source: ownership-rule
// feature: OwnTypeString
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership

// Twin of the Java file: a `String` parameter. A `String` is a platform class, so the lifter refuses the method for its signature, with
// the descriptor as the detail (docs/ir-spec.md section 7). The `Intrinsics.checkNotNullParameter` that kotlinc writes is the lifter's
// `check.nonnull` (L29) and adds no reason.
fun f(s: String): Int = 1
