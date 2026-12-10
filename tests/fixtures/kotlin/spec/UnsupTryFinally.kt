// achates-fixture
// source: jvm-spec
// feature: UnsupTryFinally
// compilers: kotlinc
// milestone: M2
// verdict: REJECT
// reason: EXCEPTION_HANDLER
// evidence: none

package spec

// Twin of the Java file: `try`/`finally` is an exception table with a catch-any handler that runs the `finally` body and rethrows (`astore`, `aload`: no reason
// from M3, L22; `athrow`: from M4 a type row of step 3, L35, which is not asked of a method that has the step-1 reason of its exception table: EXCEPTION_HANDLER
// alone). Each function returns in the `try`. `kotlinc` starts a `try` with a `nop`, which section 6 of docs/ir-spec.md translates (L21): it is no reason.
fun returnInTry(a: Int, b: Int): Int {
    var c = a
    try {
        return c / b
    } finally {
        c = c + 1
    }
}
fun doubleInTry(a: Int): Int {
    var c = a
    try {
        return c * 2
    } finally {
        c = c - 1
    }
}
fun longInTry(a: Long, b: Long): Long {
    var c = b
    try {
        return a - c
    } finally {
        c = c + 1L
    }
}
