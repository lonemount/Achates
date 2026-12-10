// achates-fixture
// source: ownership-rule
// feature: OwnDispatchOverride
// compilers: kotlinc
// milestone: M4
// verdict: REJECT
// reason: UNRESOLVED_DISPATCH
// evidence: none
// covers: rule:dispatch
// method: run

package ownership

// Twin of the Java file: a base class with two subclasses that both override `sound`, called through the base type. Three
// selections give three methods, so the call has no single target: `UNRESOLVED_DISPATCH` (docs/ir-spec.md L34, step 2).
fun run(a: Animal): Int = a.sound()

open class Animal {
    open fun sound(): Int = 0
}

class Dog : Animal() {
    override fun sound(): Int = 1
}

class Cat : Animal() {
    override fun sound(): Int = 2
}
