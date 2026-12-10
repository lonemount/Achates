// achates-fixture
// source: tricky-source
// feature: NestedLoopsContinueOuter
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:labeled-continue, tricky:nested-loops

package tricky;

// Nested loops where the inner one `continue`s the outer through a label and also `break`s on its own; the code after the
// inner loop runs only for the outer iterations the inner loop did not skip.
public final class NestedLoopsContinueOuter {
    static int triangle(int m) {
        int s = 0;
        outer:
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                if (j > i) continue outer;
                if (i + j == m) break;
                s += i - j;
            }
            s += 1000;
        }
        return s;
    }
    static int doWhileOuter(int skip) {
        int i = 0;
        int s = 0;
        outer:
        do {
            i++;
            for (int j = 0; j < 5; j++) {
                if (j == skip) continue outer;
                s += j;
            }
            s += 100;
        } while (i < 6);
        return s;
    }
    static int threeLevels(int x) {
        int c = 0;
        a:
        for (int i = 0; i < 4; i++) {
            b:
            for (int j = 0; j < 4; j++) {
                for (int k = 0; k < 4; k++) {
                    if (k == x) continue b;
                    if (j + k == x) continue a;
                    c++;
                }
            }
        }
        return c;
    }
}
