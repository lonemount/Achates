// achates-fixture
// source: ownership-rule
// feature: OwnKtDataClassEquals
// compilers: kotlinc
// milestone: M6
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: sameEq
// method: sameOp
// method: hashOf
// method: shown

package ownership

// A call of a `data class`'s generated `equals`, `hashCode` or `toString`. kotlinc writes the three as ordinary methods of the
// class (docs/ir-spec.md L39 is about records, whose methods are `invokedynamic`; a data class is not a record): `equals(Object)`
// has a parameter of the platform type `Object`, so the lifter refuses the method (`UNSUPPORTED_TYPE:Ljava/lang/Object;`, with
// `instanceof` and `if_acmpne` beside it); `hashCode` calls `Integer.hashCode`, which no JDK row of 7.2 admits; `toString` has
// an `invokedynamic`. A callee that is refused has no model, so each caller is refused with `UNKNOWN_EXTERNAL:<callee id>` at the
// call (docs/ir-spec.md 7.1, step 4). `sameOp` is `a == b`: kotlinc writes it as a call of `Intrinsics.areEqual`, a function of
// the standard library that L29 does not turn into a check, so it is a platform call with no model (`UNKNOWN_EXTERNAL`).
// Written without a field of the class or a `String` in a signature, so that no second code stands beside it.
data class Tag(val id: Int, val kind: Int)

fun sameEq(a: Tag, b: Tag): Boolean = a.equals(b)

fun sameOp(a: Tag, b: Tag): Boolean = a == b

fun hashOf(a: Tag): Int = a.hashCode()

fun shown(a: Tag): Int {
    a.toString()
    return 0
}
