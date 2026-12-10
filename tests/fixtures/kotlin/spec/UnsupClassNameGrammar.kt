// achates-fixture
// source: jvm-spec
// feature: UnsupClassNameGrammar
// compilers: kotlinc
// milestone: M6
// covers: rule:type-classes
// verdict: ACCEPT
// evidence: diff+monitor
// method: useUnderscore(I)I
// method: useCapital(Lspec/Module-info;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Module-info;
// evidence: none
// method: useHyphen(Lspec/Hy-phen;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Hy-phen;
// evidence: none
// method: useAccent(Lspec/Café;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Café;
// evidence: none
// method: useHolder(Lspec/Holder;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none

package spec

// Twin of the listing (docs/ownership.md section 3: a class whose binary name is not an ASCII identifier in each segment is open and
// reports `UNSUPPORTED_TYPE:<descriptor>`; docs/value-format.md 5 and 7). A Kotlin class name between backticks may hold a hyphen or a
// non-ASCII letter (the JVM allows them; 2.2 of docs/ir-spec.md forbids only U+0000 to U+0020, U+007F and `. ; [ / # ( ) < > " \`).
// `spec/module-info` is not used: build refuses a unit with a `module-info.class` file (docs/fixture-format.md section 12). The
// classes have public fields (`@JvmField`), so the reads are `getfield`. `Holder` is final and has an object field of the open type
// `Hy-phen`, which makes it open as well; `Module_info` (an underscore) is the near miss and is a value class.
class `Module-info`(@JvmField var v: Int)

class `Hy-phen`(@JvmField var v: Int)

class `Café`(@JvmField var v: Int)

class Holder(@JvmField var n: Int, @JvmField var m: `Hy-phen`)

class Module_info(@JvmField val v: Int)

fun useCapital(m: `Module-info`): Int = m.v

fun useHyphen(h: `Hy-phen`): Int = h.v

fun useAccent(c: `Café`): Int = c.v

fun useHolder(h: Holder): Int = h.n

fun useUnderscore(x: Int): Int = Module_info(x).v
