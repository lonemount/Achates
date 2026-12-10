// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueInitLeak
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Wrap;)V
package review

// Reviewer fixture (M4-T3a, round 1): the Kotlin form of ValueCtorLeak.java. kotlinc runs the `init` block and the property
// initializers in the order of the text, so `w.pt = this` (a putfield of the receiver into a field of a value-class type,
// the copy of docs/ownership.md section 5) comes before `this.x = 5`: `Intrinsics.checkNotNullParameter(w)`, `Object.<init>`,
// `putfield Wrap.pt`, `putfield Pt.x`. `Pt` is a value class (final, one final field). The text accepts the constructor
// (`writes: [w]`) and the model's `w.pt.x` is 0 where the JVM's is 5. The pin is the reviewer's reading, as for the Java file.
class ValueInitLeak

class Wrap {
    @JvmField var pt: Pt? = null
    @JvmField var n: Int = 0
}

class Pt(w: Wrap) {
    init { w.pt = this }
    @JvmField val x: Int = 5
}
