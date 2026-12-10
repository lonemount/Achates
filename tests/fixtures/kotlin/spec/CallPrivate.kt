// achates-fixture
// source: jvm-spec
// feature: CallPrivate
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: <init>(I)V
// method: twice()I
// method: bump(I)V
// method: viaTwice()I
// method: addBumped(I)V
// method: CallPrivateKt#staticCaller
// method: CallPrivateKt#callSq
// method: CallPrivateKt#sq(I)I
// method: CallPrivate$Inner#<init>(I)V
// method: CallPrivate$Inner#secret()I
// method: CallPrivate$Inner#open()I

package spec

// Twin of the Java file, without `peekInner` (Kotlin does not let the outer class call a private member of a nested one): calls
// of private members of the same class (`dispatch: exact`), and of a private top-level function (`sq`, a private static method of
// `CallPrivateKt`).
private fun sq(x: Int): Int = x * x

fun staticCaller(p: CallPrivate): Int = p.viaTwice()

fun callSq(x: Int): Int = sq(x) + sq(x + 1)

class CallPrivate(@JvmField var n: Int) {
    private fun twice(): Int = n + n

    private fun bump(d: Int) {
        n += d
    }

    fun viaTwice(): Int = twice() + 1

    fun addBumped(d: Int) {
        bump(d)
        bump(d + 1)
    }

    class Inner(@JvmField var v: Int) {
        private fun secret(): Int = v * 2

        fun open(): Int = secret() + 1

        companion object {
            @JvmStatic
            fun gen(seed: Int): Inner = Inner(seed - 1)
        }
    }

    companion object {
        @JvmStatic
        fun gen(seed: Int): CallPrivate = CallPrivate(seed * 3 - 2)
    }
}
