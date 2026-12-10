// achates-fixture
// source: jvm-spec
// feature: StaticBatchMix
// compilers: kotlinc
// milestone: M6
// covers: rule:statics
// method: readClean(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: readPub(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: readPriv(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

package spec

// Twin of the Java file, without its null row and its second reader class. The batch is every static final field of the facade class
// (docs/ir-spec.md 2.7), each of them private here: PRIV is PUB's array, so a read of either is `CLINIT_SIDE_EFFECT` for the sharing,
// and CLEAN, which no other field reaches, is accepted. Kotlin cannot write the null row (`CATALOG.md`, notes of the M5-F2a files:
// a `null` row is `aconst_null` or an inlined `also`, outside L38.3), and a file has one facade class, so there is no `readMix` and no
// `peek`.
private val PUB: IntArray = intArrayOf(4, 5, 6)
private val PRIV: IntArray = PUB
private val CLEAN: IntArray = intArrayOf(1, 2)

fun readPub(i: Int): Int = PUB[i]

fun readPriv(i: Int): Int = PRIV[i]

fun readClean(i: Int): Int = CLEAN[i]
