// achates-fixture
// source: jvm-spec
// feature: StaticTableLinksOther
// compilers: kotlinc
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: at(I)I

package spec

// Twin of the Java file's `LinksThrow`: the facade holds a table and also a function that throws a class of the fixture. Extraction
// defines only the facade, in a loader that has no other class of the fixture (docs/ir-spec.md L38.4), and links it; the verifier
// must load `LinkExn` to check that it is a `Throwable` at the `athrow`, linking fails, and the read of T in `at` is
// `CLINIT_SIDE_EFFECT`. The Java file's other two cases (a subclass where its superclass or its interface is expected) and its
// control have no twin: a Kotlin facade cannot isolate them.
open class LinkExn : RuntimeException()

private val T = intArrayOf(1, 2, 3)

fun at(i: Int): Int = T[i]

fun fail() {
    throw LinkExn()
}
