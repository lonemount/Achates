// achates-fixture
// source: ownership-rule
// feature: OwnExnThrowNonFresh
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;
// evidence: none
// covers: rule:exceptions
// method: rethrow

package ownership

// Twin of the Java file's `rethrow`: `throw e` for an exception that was passed in. The parameter has a platform class as its type,
// so the method is refused for its signature before an `athrow` is looked at (docs/ir-spec.md section 7, the row of a parameter
// of a class that is not an object class; the type rows come only when steps 1 and 2 found nothing). The Java file's `throw null`
// has no twin: Kotlin does not accept `throw null` as a `Throwable`.
fun rethrow(e: RuntimeException) {
    throw e
}
