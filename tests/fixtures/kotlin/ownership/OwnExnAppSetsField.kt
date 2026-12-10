// achates-fixture
// source: ownership-rule
// feature: OwnExnAppSetsField
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:exceptions
// method: check

package ownership

// Twin of the Java file: an application exception class whose constructor writes a field has no trivial constructors, so it is no
// modeled exception class (docs/ir-spec.md 2.6, L35), and a `new` of it is refused with `UNSUPPORTED_TYPE` and the class's descriptor (L31),
// and the call of its constructor has no model (L35: `UNKNOWN_EXTERNAL`; the text does not say that the two go together, STATUS.md "Findings").
fun check(x: Int): Int {
    if (x < 0) throw CodeFailure()
    return x
}

class CodeFailure : RuntimeException {
    @JvmField var code: Int = 0

    constructor() : super() {
        code = 7
    }
}
