// achates-fixture
// source: ownership-rule
// feature: OwnExnAppClass
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions
// method: check
// method: pick

package ownership

// Twin of the Java file: an application exception class whose constructors only call the superclass's constructor is a modeled exception
// class (docs/ir-spec.md 2.6, L35). The message parameter is `String?` on purpose: for a `String` kotlinc starts the constructor with
// `Intrinsics.checkNotNullParameter`, which is more than a call of the superclass's constructor (L35's definition of trivial).
fun check(x: Int): Int {
    if (x == 0) throw AppFailure("zero")
    return x
}

fun pick(x: Int): Int {
    if (x > 10) throw AppFailure()
    if (x < 0) throw IllegalStateException("neg")
    return x
}

class AppFailure : RuntimeException {
    constructor() : super()

    constructor(message: String?) : super(message)
}
