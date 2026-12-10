// Reviewer probe for M6-T1c, round 1 (see Shapes1c.kt): a multi-file class. The facade `MF1c` (kind 4) gets no facts and its
// delegates keep false flags; each part (kind 5) gets its own members' facts (KN1).
@file:JvmMultifileClass
@file:JvmName("MF1c")
package review1c

fun partOne(a: IntArray?): IntArray? = a
fun partTwo(a: IntArray?, n: Int): Int = (a?.size ?: 0) + n
