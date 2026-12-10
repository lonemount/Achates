package review;

// judge: no-model
// Reviewer program (M3-T3b, question 3 of the request; no fixture header, and no JVM run: the model's own step limit is
// below what twelve nested loops run). Twelve loops, each with a row reborrow: the innermost pass of the outer loop costs
// three passes for every inner loop (the head gains the reborrow's binding), the later ones two, so the method takes about
// 450,000 judgements, under the limit, and is accepted; a thirteenth loop would be about 900,000. The pin carries the
// verdict, so a change of the limit or of the iteration shows here.
public class LimitNest {
    static void twelve(int[][] m, int k) {
        for (int i0 = 0; i0 < k; i0++) { int[] t0 = m[i0 & 1];
        for (int i1 = 0; i1 < k; i1++) { int[] t1 = m[i1 & 1];
        for (int i2 = 0; i2 < k; i2++) { int[] t2 = m[i2 & 1];
        for (int i3 = 0; i3 < k; i3++) { int[] t3 = m[i3 & 1];
        for (int i4 = 0; i4 < k; i4++) { int[] t4 = m[i4 & 1];
        for (int i5 = 0; i5 < k; i5++) { int[] t5 = m[i5 & 1];
        for (int i6 = 0; i6 < k; i6++) { int[] t6 = m[i6 & 1];
        for (int i7 = 0; i7 < k; i7++) { int[] t7 = m[i7 & 1];
        for (int i8 = 0; i8 < k; i8++) { int[] t8 = m[i8 & 1];
        for (int i9 = 0; i9 < k; i9++) { int[] t9 = m[i9 & 1];
        for (int i10 = 0; i10 < k; i10++) { int[] t10 = m[i10 & 1];
        for (int i11 = 0; i11 < k; i11++) { int[] t11 = m[i11 & 1];
            t0[0] += t1[0] + t2[0] + t3[0] + t4[0] + t5[0] + t6[0] + t7[0] + t8[0] + t9[0] + t10[0] + t11[0];
        } } } } } } } } } } } }
    }

    static int other(int k) { return k + 1; }
}
