// achates-fixture
// source: tricky-source
// feature: LabeledBreak
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-break

package tricky;

// `break outer;` leaves two loops at once; `break blk;` leaves a labeled block. Every loop has a constant bound, so no input
// needs a `bound` field.
public final class LabeledBreak {
    static int firstProduct(int target) {
        int found = -1;
        outer:
        for (int i = 1; i < 10; i++) {
            for (int j = 1; j < 10; j++) {
                if (i * j == target) {
                    found = i * 10 + j;
                    break outer;
                }
            }
        }
        return found;
    }
    static int countUntil(int limit) {
        int c = 0;
        outer:
        for (int i = 0; i < 6; i++) {
            for (int j = 0; j < 6; j++) {
                if (i + j > limit) break outer;
                c++;
            }
        }
        return c;
    }
    static int whileOuter(int a) {
        int s = 0;
        int i = 0;
        outer:
        while (i < 8) {
            int j = 0;
            while (j < 8) {
                if ((i ^ j) == a) break outer;
                s += j;
                j++;
            }
            i++;
        }
        return s * 100 + i;
    }
    static int labeledBlock(int x) {
        int r = 0;
        blk:
        {
            if (x > 10) break blk;
            r = 5;
            if (x < 0) break blk;
            r = 7;
        }
        return r;
    }
    static long threeDeep(long t) {
        long found = -1L;
        outer:
        for (int i = 0; i < 4; i++) {
            for (int j = 0; j < 4; j++) {
                for (int k = 0; k < 4; k++) {
                    if (i * 16 + j * 4 + k == t) {
                        found = i * 100L + j * 10 + k;
                        break outer;
                    }
                }
            }
        }
        return found;
    }
}
