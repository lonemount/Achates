// achates-fixture
// source: jvm-spec
// feature: StaticTableBound
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: at(I)I
// method: BoundExact2#atA(I)I
// method: BoundExact2#atB(I)I
// method: BoundExactMulti#at(II)I
// method: BoundOver1#at(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: BoundOver2#atA(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: BoundOver2#atB(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: BoundOverMulti#at(II)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// The bound of docs/ir-spec.md L38.3 and 2.7: N = 1024. The sum over the allocation instructions of one initializer of the
// elements they allocate is at most N; a `multianewarray` with counts c1, c2 allocates c1 + c1*c2 (the outer array counts).
// Each class below has one initializer, and a reader of its table:
//   StaticTableBound  new int[1024]                  1024      accepted (exactly N)
//   BoundOver1        new int[1025]                  1025      refused (N + 1)
//   BoundExact2       new int[512], new int[512]     512+512   accepted (two one-dimensional allocations)
//   BoundOver2        new int[512], new int[513]     512+513   refused
//   BoundExactMulti   new int[16][63]                16+16*63  accepted (one multi-dimensional allocation, = 1024)
//   BoundOverMulti    new int[25][40]                25+25*40  refused (= 1025)
// The tables hold zeros. Kotlin has one twin of this file for the accepted one-dimensional case only: a Kotlin file has one
// facade class, which cannot hold two initializers, and kotlinc has no source form for `multianewarray`.
public final class StaticTableBound {
    static final int[] T = new int[1024];

    static int at(int i) {
        return T[i];
    }
}

final class BoundOver1 {
    static final int[] T = new int[1025];

    static int at(int i) {
        return T[i];
    }
}

final class BoundExact2 {
    static final int[] A = new int[512];
    static final int[] B = new int[512];

    static int atA(int i) {
        return A[i];
    }

    static int atB(int i) {
        return B[i];
    }
}

final class BoundOver2 {
    static final int[] A = new int[512];
    static final int[] B = new int[513];

    static int atA(int i) {
        return A[i];
    }

    static int atB(int i) {
        return B[i];
    }
}

final class BoundExactMulti {
    static final int[][] M = new int[16][63];

    static int at(int r, int c) {
        return M[r][c];
    }
}

final class BoundOverMulti {
    static final int[][] M = new int[25][40];

    static int at(int r, int c) {
        return M[r][c];
    }
}
