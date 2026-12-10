// achates-fixture
// source: ownership-rule
// feature: OwnKtNothing
// compilers: kotlinc
// milestone: M6
// covers: rule:exceptions
// method: direct
// verdict: ACCEPT
// evidence: diff+monitor
// method: viaNothing
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:ownership.OwnKtNothingKt#fail()Ljava/lang/Void;
// evidence: none

package ownership

// A function whose result is `Nothing` returns `java.lang.Void`; kotlinc ends each call with `pop; new KotlinNothingValueException; dup;
// invokespecial <init>()V; athrow`. `direct` throws in place (ir-spec L35: ACCEPT). In `viaNothing` that ending is no reason: KS4 (2.6.1)
// models `kotlin.KotlinNothingValueException`, so its `new` (L31), `()V` constructor (L35) and `athrow` are lifted (before KS4:
// `UNSUPPORTED_INSN:new` and a constructor `UNKNOWN_EXTERNAL`). `fail` returns `Void`, no IR type (`UNSUPPORTED_TYPE:Ljava/lang/Void;`,
// section 7; it has no method part), so it has no model: the one reason is the call, `UNKNOWN_EXTERNAL` (7.1, L19) with the callee's id.
// (`viaNothing` throws `fail`'s exception, as `direct` throws its own: the two behave alike, and only the form differs.)
fun fail(): Nothing = throw IllegalStateException("negative")

fun direct(n: Int): Int {
    if (n < 0) throw IllegalStateException("negative")
    return n + 1
}

fun viaNothing(n: Int): Int {
    if (n < 0) fail()
    return n + 1
}
