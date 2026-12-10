// achates-fixture
// source: ownership-rule
// feature: OwnKtInteropField
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:nonnull-params, rule:field-nonnull
// method: size()I
// method: head()I

package ownership

// A field whose Kotlin type is non-null (`IntArray`) and which is assigned in its declaration, so the constructor gives it a fresh
// array on its only path (`field-nonnull`). A method reads it. The metadata says non-null, and the bytecode takes it as that:
// the manifest lists `nonnull(this)`, which covers the fields of `this` (docs/ownership.md section 6, `nonnull-params`;
// docs/promise/assumptions.md section 2, part 2). A Java class in the same run could set `w` to `null` through the public field,
// and then the execution is outside the assumption: that case cannot be a fixture, since one file has one compiler
// (docs/fixture-format.md section 1; STATUS.md, Findings, M6-F2). The verdict here is the one the rule text gives to the Kotlin
// class by itself. The hook `gen` makes an object whose array has a usable length.
class OwnKtInteropField {
    @JvmField var w: IntArray = IntArray(4)

    fun size(): Int = w.size

    fun head(): Int = w[0]

    companion object {
        @JvmStatic
        fun gen(seed: Int): OwnKtInteropField {
            val o = OwnKtInteropField()
            o.w = IntArray((seed and 3) + 1)
            return o
        }
    }
}
