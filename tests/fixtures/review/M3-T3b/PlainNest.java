package review;

// judge: no-model
// Reviewer program (M3-T3b, question 3 of the request: the limit of 1,000,000 judgements; no fixture header: the document
// gets no manifest). Twenty plain loops, one inside the other: a loop with no reference binding that changes is judged in
// two passes (the pass that finds the head stable and the judged pass), so the innermost statements are judged 2^20 times
// each, about 12,600,000 judgements in all, and the document is refused, `other` included. Sixteen such loops are about
// 790,000 and pass. The pin carries the refusal's message.
public class PlainNest {
    static int twenty(int[] a, int k) {
        int s = 0;
        for (int i0 = 0; i0 < k; i0++)
        for (int i1 = 0; i1 < k; i1++)
        for (int i2 = 0; i2 < k; i2++)
        for (int i3 = 0; i3 < k; i3++)
        for (int i4 = 0; i4 < k; i4++)
        for (int i5 = 0; i5 < k; i5++)
        for (int i6 = 0; i6 < k; i6++)
        for (int i7 = 0; i7 < k; i7++)
        for (int i8 = 0; i8 < k; i8++)
        for (int i9 = 0; i9 < k; i9++)
        for (int i10 = 0; i10 < k; i10++)
        for (int i11 = 0; i11 < k; i11++)
        for (int i12 = 0; i12 < k; i12++)
        for (int i13 = 0; i13 < k; i13++)
        for (int i14 = 0; i14 < k; i14++)
        for (int i15 = 0; i15 < k; i15++)
        for (int i16 = 0; i16 < k; i16++)
        for (int i17 = 0; i17 < k; i17++)
        for (int i18 = 0; i18 < k; i18++)
        for (int i19 = 0; i19 < k; i19++) {
            s += a[i0 & 1] + i19;
        }
        return s;
    }

    static int other(int k) { return k + 1; }
}
