// achates-fixture
// source: jvm-spec
// feature: TvKtDefault
// compilers: kotlinc
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-kt-default, tricky:default-args
// method: scale
// method: offset
// method: useScale
// method: useScaleGiven
// method: useOffsetOne
// method: useOffsetAll
// method: scale$default(IIILjava/lang/Object;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: corner:tv-kt-default

package spec

// Kotlin (M12-F1): a function with a default argument, called both ways. `scale(x)` is a call of the synthetic `scale$default`, which takes an
// `Object` marker and a mask (the call is lifted with the marker omitted, docs/ir-spec.md L40); `scale(x, 5)` is a plain call of `scale`.
// `scale$default` itself is the near-miss part: its marker has the open type `Object`, UNSUPPORTED_TYPE.
fun scale(x: Int, k: Int = 3): Int = x * k
fun offset(x: Int, a: Int = 1, b: Int = 2): Int = x + a * 10 + b
fun useScale(x: Int): Int = scale(x)
fun useScaleGiven(x: Int): Int = scale(x, 5)
fun useOffsetOne(x: Int): Int = offset(x, 4)
fun useOffsetAll(x: Int): Int = offset(x, 4, 9)
