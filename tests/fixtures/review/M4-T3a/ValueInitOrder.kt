// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueInitOrder
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull, rule:type-classes
// method: Pt#<init>(I)V
// method: Pt#<init>(Lreview/Wrap;)V
// method: Late#<init>(Lreview/Wrap;)V
package review

// Reviewer fixture (M4-T3a, round 2): the two Kotlin forms that leak the receiver of a value class *after* its fields are
// written, the accepts beside ValueInitLeak.kt. A secondary constructor delegates with this(...) first and stores the
// receiver afterwards (a leave after the chain: docs/ownership.md section 4, "The receiver of a value class"; nothing is
// written after it). A property initializer before the init block writes the field first and leaks second. Pt and Late
// have a constructor with no parameters, so that the differential can build the Wrap input with its two fields
// (docs/fixture-format.md 9.1, the default builder; M4-T2a, A8): those two constructors are not judged.
class ValueInitOrder

class Wrap {
    @JvmField var pt: Pt? = null
    @JvmField var late: Late? = null
}

class Pt(@JvmField val x: Int) {
    constructor(w: Wrap) : this(1) { w.pt = this }      // ACCEPT, writes w
    constructor() : this(0)                             // the default builder of Wrap.pt; not judged
}

class Late(w: Wrap) {
    @JvmField val x: Int = 5
    init { w.late = this }                              // ACCEPT, writes w: the field is written before the leave
    constructor() : this(Wrap())                        // the default builder of Wrap.late; not judged
}
