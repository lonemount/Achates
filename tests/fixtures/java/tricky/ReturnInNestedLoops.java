// achates-fixture
// source: tricky-source
// feature: ReturnInNestedLoops
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:return-in-nested-loops

package tricky;

// `return` from inside two and three nested loops, from inside a `while` nested in a `while`, with a long result. The
// method has several exits and the code after the loops is reached only when no return fired.
public final class ReturnInNestedLoops {
    static int findFirst(int target) {
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                if (i * j + i == target) return i * 10 + j;
            }
        }
        return -1;
    }
    static int threeDeep(int t) {
        for (int i = 0; i < 5; i++) {
            for (int j = 0; j < 5; j++) {
                for (int k = 0; k < 5; k++) {
                    if (i * 25 + j * 5 + k == t) return i + j + k;
                }
            }
        }
        return -1;
    }
    static int whileInWhile(int a) {
        int i = 0;
        while (i < 50) {
            int j = i;
            while (j > 0) {
                if (j * i == a) return j;
                j--;
            }
            i++;
        }
        return 0;
    }
    static long longResult(long t) {
        for (int i = 0; i < 8; i++) {
            for (int j = 0; j < 8; j++) {
                if ((long) i * j == t) return (long) i << 32 | j;
            }
        }
        return t;
    }
}
