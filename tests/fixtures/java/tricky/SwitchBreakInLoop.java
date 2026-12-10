// achates-fixture
// source: tricky-source
// feature: SwitchBreakInLoop
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:switch-in-loop
// method: loopSwitch
// bound: n in -2..2000
// method: whileSwitch
// bound: n in -2..2000
// method: breakLoopFromSwitch
// bound: stop in -1..12
// method: fixedLoop

package tricky;

// An unlabeled `break` inside a `switch` inside a loop leaves the switch, not the loop (JLS 14.15): the statements after the
// switch still run. `breakLoopFromSwitch` leaves the loop with a label from inside the switch. The loops that count to `n` are
// bounded.
public final class SwitchBreakInLoop {
    static int loopSwitch(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i % 4) {
                case 0: s += 1; break;
                case 1: s += 10; break;
                case 2: s += 100;
                default: s += 1000;
            }
            s += 3;
        }
        return s;
    }
    static int whileSwitch(int n) {
        int i = 0;
        int s = 0;
        while (i < n) {
            switch (i & 1) {
                case 0: s += i; break;
                default: s -= 1; break;
            }
            i++;
        }
        return s;
    }
    static int breakLoopFromSwitch(int stop) {
        int c = 0;
        loop:
        for (int i = 0; i < 10; i++) {
            switch (i) {
                case 5: if (stop == i) break loop; c += 100; break;
                case 8: break loop;
                default: c++;
            }
            c += 2;
        }
        return c;
    }
    static int fixedLoop(int a) {
        int r = a;
        for (int i = 0; i < 6; i++) {
            switch (i) {
                case 0: r += 1; break;
                case 3: r *= 2; break;
                default: r ^= i;
            }
        }
        return r;
    }
}
