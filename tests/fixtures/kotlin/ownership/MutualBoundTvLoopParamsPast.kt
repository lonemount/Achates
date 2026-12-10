// achates-fixture
// source: ownership-rule
// feature: MutualBoundTvLoopParamsPast
// compilers: kotlinc
// milestone: M12
// covers: rule:fixpoint-block
// method: run(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50
// method: entry(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: n in -2..30, a in -50..50

package ownership

// One method: a loop over 46 locals that it reads (with `n`, `i` and `s`, its functions take 49 parameters, one past the validation's limit on a function: ACCEPT by the checker, no theorem). `entry` is outside the block.
fun run(n: Int, a: Int): Int {
    val r0 = a + 0
    val r1 = a + 1
    val r2 = a + 2
    val r3 = a + 3
    val r4 = a + 4
    val r5 = a + 5
    val r6 = a + 6
    val r7 = a + 7
    val r8 = a + 8
    val r9 = a + 9
    val r10 = a + 10
    val r11 = a + 11
    val r12 = a + 12
    val r13 = a + 13
    val r14 = a + 14
    val r15 = a + 15
    val r16 = a + 16
    val r17 = a + 17
    val r18 = a + 18
    val r19 = a + 19
    val r20 = a + 20
    val r21 = a + 21
    val r22 = a + 22
    val r23 = a + 23
    val r24 = a + 24
    val r25 = a + 25
    val r26 = a + 26
    val r27 = a + 27
    val r28 = a + 28
    val r29 = a + 29
    val r30 = a + 30
    val r31 = a + 31
    val r32 = a + 32
    val r33 = a + 33
    val r34 = a + 34
    val r35 = a + 35
    val r36 = a + 36
    val r37 = a + 37
    val r38 = a + 38
    val r39 = a + 39
    val r40 = a + 40
    val r41 = a + 41
    val r42 = a + 42
    val r43 = a + 43
    val r44 = a + 44
    val r45 = a + 45
    var s = 0
    var i = 0
    while (i < n) {
        if (((i xor s) and 1) == 0) {
            s = s + r0 + r1 + r2 + r3 + r4 + r5 + r6 + r7 + r8 + r9 + r10 + r11 + r12 + r13 + r14 + r15 + r16 + r17 + r18 + r19 + r20 + r21 + r22 + r23 + r24 + r25 + r26 + r27 + r28 + r29 + r30 + r31 + r32 + r33 + r34 + r35 + r36 + r37 + r38 + r39 + r40 + r41 + r42 + r43 + r44 + r45
        } else {
            s = s xor r0
        }
        i = i + 1
    }
    return s
}

fun entry(n: Int, a: Int): Int {
    return run(n, a)
}
