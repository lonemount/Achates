// achates-fixture
// source: ownership-rule
// feature: OwnTypeObject
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: f

package ownership

// Twin of the Java file: `Any` is `java.lang.Object`, a platform class and no object class (docs/ir-spec.md 2.6), so the lifter
// refuses the method for its signature (section 7). kotlinc starts the function with `Intrinsics.checkNotNullParameter`, which is
// the lifter's `check.nonnull` and no callee (L29): it adds no reason.
fun f(o: Any): Int = 1
