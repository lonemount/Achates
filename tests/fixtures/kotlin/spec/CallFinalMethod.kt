// achates-fixture
// source: jvm-spec
// feature: CallFinalMethod
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: run
// method: viaNew
// method: Acct#<init>(J)V
// method: Acct#deposit(J)V
// method: Acct#sign()I

package spec

// Twin of the Java file: `invokevirtual` of a final method (a member `fun` without `open`) in an `open class` that nothing
// extends. The call is `dispatch: exact` (docs/ir-spec.md L34); the descriptors carry a `long` argument, an `int` result and a
// `void` result.
fun run(a: Acct, d: Long): Int {
    a.deposit(d)
    a.deposit(d + 1L)
    return a.sign()
}

fun viaNew(d: Long): Int {
    val a = Acct(d)
    a.deposit(-d)
    return a.sign()
}

open class Acct(@JvmField var balance: Long) {
    fun deposit(d: Long) {
        balance += d
    }

    fun sign(): Int {
        if (balance > 0L) return 1
        if (balance < 0L) return -1
        return 0
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): Acct = Acct(seed * 3L - 4L)
    }
}
