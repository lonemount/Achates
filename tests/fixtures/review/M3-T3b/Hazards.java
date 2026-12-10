// achates-fixture
// source: promoted:review-M3-T3b
// feature: Hazards
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed

// judge: no-model
package review;

// Reviewer fixture (M3-T3b, docs/ownership.md section 8: `hazards`, `in_range`, `reads` and `writes` for the narrow
// types). The pins carry the words: `hazards` has all four flags in order (a shift, a long division, (byte) and (int)
// narrowings, a byte array read and written) and `in_range` for the boolean, byte, short and char parameters, in
// parameter order and before `clinit_ok`; `div` has `division` from a check.divisor alone; `chars` has `narrow-array` from
// a char array written and a short array read, and no `narrowing`; `rows` reads a row of a [[B, which is no narrow
// element, and writes through the row, which is one, with the (byte) narrowing. The kit's value model takes int and int
// arrays only, so the JVM comparison is skipped here (judge: no-model); the header and the members are judged.
public class Hazards {
    // ACCEPT: hazards shift, division, narrowing, narrow-array; in_range(z), in_range(b), in_range(s), in_range(c); reads bs, a; writes bs
    static int hazards(boolean z, byte b, short s, char c, byte[] bs, long l, int[] a) {
        bs[0] = (byte) (bs[1] >> 2);
        int v = (int) (l / 3) + (z ? 1 : 0) + b + s + c;
        return v + a[0];
    }

    // ACCEPT: hazards division
    static long div(long l, int k) {
        return l % 7 + k / 2;
    }

    // ACCEPT: hazards narrow-array; reads cs, ss; writes cs
    static int chars(char[] cs, short[] ss) {
        cs[0] = 'x';
        return ss[0];
    }

    // ACCEPT: hazards narrowing, narrow-array; the row read of a [[B is no narrow element
    static void rows(byte[][] bm, int k) {
        byte[] r = bm[0];
        r[0] = (byte) k;
    }
}
