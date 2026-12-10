// achates-fixture
// source: ownership-rule
// feature: MutualBoundTvLoopParamsPast
// compilers: javac, ecj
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

package ownership;

// One method: a loop over 46 locals that it reads (with `n`, `i` and `s`, its functions take 49 parameters, one past the validation's limit on a function: ACCEPT by the checker, no theorem). `entry` is outside the block.
public final class MutualBoundTvLoopParamsPast {
    static int run(int n, int a) {
        int r0 = a + 0;
        int r1 = a + 1;
        int r2 = a + 2;
        int r3 = a + 3;
        int r4 = a + 4;
        int r5 = a + 5;
        int r6 = a + 6;
        int r7 = a + 7;
        int r8 = a + 8;
        int r9 = a + 9;
        int r10 = a + 10;
        int r11 = a + 11;
        int r12 = a + 12;
        int r13 = a + 13;
        int r14 = a + 14;
        int r15 = a + 15;
        int r16 = a + 16;
        int r17 = a + 17;
        int r18 = a + 18;
        int r19 = a + 19;
        int r20 = a + 20;
        int r21 = a + 21;
        int r22 = a + 22;
        int r23 = a + 23;
        int r24 = a + 24;
        int r25 = a + 25;
        int r26 = a + 26;
        int r27 = a + 27;
        int r28 = a + 28;
        int r29 = a + 29;
        int r30 = a + 30;
        int r31 = a + 31;
        int r32 = a + 32;
        int r33 = a + 33;
        int r34 = a + 34;
        int r35 = a + 35;
        int r36 = a + 36;
        int r37 = a + 37;
        int r38 = a + 38;
        int r39 = a + 39;
        int r40 = a + 40;
        int r41 = a + 41;
        int r42 = a + 42;
        int r43 = a + 43;
        int r44 = a + 44;
        int r45 = a + 45;
        int s = 0;
        int i = 0;
        while (i < n) {
            if (((i ^ s) & 1) == 0) {
                s = s + r0 + r1 + r2 + r3 + r4 + r5 + r6 + r7 + r8 + r9 + r10 + r11 + r12 + r13 + r14 + r15 + r16 + r17 + r18 + r19 + r20 + r21 + r22 + r23 + r24 + r25 + r26 + r27 + r28 + r29 + r30 + r31 + r32 + r33 + r34 + r35 + r36 + r37 + r38 + r39 + r40 + r41 + r42 + r43 + r44 + r45;
            } else {
                s = s ^ r0;
            }
            i = i + 1;
        }
        return s;
    }
    static int entry(int n, int a) {
        return run(n, a);
    }
}
