// achates-fixture
// source: ownership-rule
// feature: OwnKtRequire
// compilers: kotlinc
// milestone: M6
// covers: rule:exceptions
// method: guard
// verdict: ACCEPT
// evidence: diff+monitor
// method: checkIt
// verdict: ACCEPT
// evidence: diff+monitor
// method: need
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: needMsg
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: fail
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none

package ownership

// Kotlin's argument checks against the one rule of `exceptions` (docs/ownership.md section 6): a `throw` of a fresh exception of a
// modeled class whose constructor takes a string constant (docs/ir-spec.md L35). `guard` is Java's form and `checkIt` is kotlinc's
// `check(cond)`, which expands to `new IllegalStateException; dup; ldc "Check failed."; invokespecial <init>(String)`: both are
// the shape of L35, ACCEPT. `require(cond)`, `require(cond) { msg }` and `error(msg)` expand differently: the message is built by
// `String.toString()` (`ldc` then `invokevirtual Object.toString` then the constructor). An `ldc` whose next instruction is not
// the constructor or `checkNotNull*` is refused (L29: `UNSUPPORTED_INSN:ldc`), and `toString` is a platform callee with no model
// (L34, step 3: `UNKNOWN_EXTERNAL`). So the same check written with `require` is refused, though it throws the same class.
// The constructor's own `UNKNOWN_EXTERNAL` may or may not join the call's, so `reason` lists the codes bare.
fun guard(n: Int): Int {
    if (n < 0) throw IllegalArgumentException("negative")
    return n + 1
}

fun checkIt(n: Int): Int {
    check(n > 0)
    return n
}

fun need(n: Int): Int {
    require(n >= 0)
    return n + 1
}

fun needMsg(n: Int): Int {
    require(n >= 0) { "negative" }
    return n + 1
}

fun fail(n: Int): Int {
    if (n < 0) error("negative")
    return n + 1
}
