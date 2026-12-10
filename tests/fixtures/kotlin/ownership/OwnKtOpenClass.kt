// achates-fixture
// source: ownership-rule
// feature: OwnKtOpenClass
// compilers: kotlinc
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:dispatch, rule:call-sites
// method: bump
// method: peek
// method: Dial#<init>()V
// method: Dial#getLevel()I
// method: Dial#setLevel(I)V
// method: Dial#getStep()I

package ownership

// An `open class` whose state is ordinary Kotlin properties, with no `@JvmField`: nothing extends it, so it is a leaf class
// (docs/ownership.md section 3). Its fields are private and every access from a function goes through an accessor, which is an
// instance call. `level` is a final property, so `getLevel` and `setLevel` are final methods and their calls are `dispatch: exact`;
// `step` is an `open var`, so `getStep` can be overridden, and `peek`'s call is resolved by class-hierarchy analysis (`cha`, the one
// selection being the class's own method). Each function lists `closed_world`. The entry's M6 plan was a reject for an `open class`
// parameter; since M4's leaf rule that reject is `OwnTypeLeafExtended` (an `open class` with a subclass).
fun bump(d: Dial, n: Int) {
    d.level += n
}

fun peek(d: Dial): Int = d.level + d.step

open class Dial {
    var level: Int = 0
    open var step: Int = 1
}
