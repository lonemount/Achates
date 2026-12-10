// achates-fixture
// source: jvm-spec
// feature: ThrowAppExn
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec

// Twin of the Java file: an application exception class whose constructors only call the superclass's constructor is a modeled
// exception class when its chain, through such classes, reaches a predefined one (docs/ir-spec.md 2.6, L35). `AppExn` extends
// `RuntimeException`; `Leaf` extends `Base`, which extends `IllegalStateException`; `Plain` has the one constructor of its header.
// The message parameter is `String?` on purpose: for a `String` kotlinc starts the constructor with
// `Intrinsics.checkNotNullParameter`, which is more than a call of the superclass's constructor (L35's definition of trivial), and
// the class would not be modeled.
fun one(x: Int): Int {
    throw AppExn()
}

fun withMessage(x: Int): Int {
    throw AppExn("message")
}

fun chain(x: Int): Int {
    throw Leaf()
}

fun base(x: Int): Int {
    throw Base("base")
}

fun plain(x: Int): Int {
    throw Plain()
}

fun conditional(x: Int): Int {
    if (x < 0) throw AppExn("negative")
    if (x == 0) throw Leaf("zero")
    return x
}

fun viaHelper(x: Int): Int = one(x) + 1

class AppExn : RuntimeException {
    constructor() : super()

    constructor(message: String?) : super(message)
}

open class Base : IllegalStateException {
    constructor() : super()

    constructor(message: String?) : super(message)
}

class Leaf : Base {
    constructor() : super()

    constructor(message: String?) : super(message)
}

class Plain : RuntimeException()
