// achates-fixture
// source: tricky-source
// feature: SwitchContinueInLoop
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-in-loop
// method: skipCases
// bound: n in -2..2000
// method: whileContinue
// bound: n in -2..2000
// method: doWhileContinue
// method: continueOuter

package tricky;

// `continue` inside a `switch` inside a loop goes to the loop's next turn and skips the code after the switch. In a `for` it
// runs the update first, in a `while` it goes to the test, in a do-while to the condition at the bottom.
public final class SwitchContinueInLoop {
    static int skipCases(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i % 3) {
                case 0: continue;
                case 1: s += i; break;
                default: s += 2;
            }
            s++;
        }
        return s;
    }
    static int whileContinue(int n) {
        int i = 0;
        int s = 0;
        while (i < n) {
            i++;
            switch (i & 3) {
                case 1: continue;
                case 2: s += 10; break;
                default: s += i;
            }
            s ^= 1;
        }
        return s;
    }
    static int doWhileContinue(int a) {
        int i = 0;
        int s = a;
        do {
            i++;
            switch (i % 4) {
                case 3: continue;
                case 0: s += 5;
                default: s -= 1;
            }
            s *= 3;
        } while (i < 12);
        return s;
    }
    static int continueOuter(int skip) {
        int s = 0;
        outer:
        for (int i = 0; i < 5; i++) {
            for (int j = 0; j < 5; j++) {
                switch (j) {
                    case 1: if (skip == i) continue outer; break;
                    case 3: continue;
                    default: s += i + j;
                }
                s += 100;
            }
        }
        return s;
    }
}
