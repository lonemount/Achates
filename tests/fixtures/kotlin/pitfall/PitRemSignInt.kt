// achates-fixture
// source: pitfall
// feature: PitRemSignInt
// compilers: kotlinc
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:remainder-sign@int

package pitfall

// Twin of the Java file. Pitfall: `%` takes the sign of the dividend (-7 % 3 == -1, 7 % -3 == 1), so it is not a modulo.
// `floorMod` spells the modulo without a call; it wraps only where `+` wraps.
fun rem(a: Int, b: Int): Int = a % b
fun remByThree(a: Int): Int = a % 3
fun remByNegThree(a: Int): Int = a % -3
fun remSevenBy(b: Int): Int = 7 % b
fun remNegSevenBy(b: Int): Int = -7 % b
fun floorMod(a: Int, b: Int): Int = ((a % b) + b) % b
fun divRemIdentity(a: Int, b: Int): Int = (a / b) * b + (a % b)
