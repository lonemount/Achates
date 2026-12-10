// achates-fixture
// source: jvm-spec
// feature: SwitchDefaultOnly
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A `switch` with no case but `default`. javac still writes a `lookupswitch`, with no pairs (JVMS 6.5 allows `npairs` of 0), and
// the selector is evaluated: `divSelector` throws for a zero divisor although no arm looks at the value. `onlyDefault` returns
// from the arm, `defaultBreak` falls out of it and goes on, `selectorSideEffect` uses the selector's side effect (an increment)
// and the statement after.
public final class SwitchDefaultOnly {
    static int onlyDefault(int x) {
        switch (x) {
            default: return 7;
        }
    }
    static int defaultBreak(int x) {
        int r = x;
        switch (x) {
            default: r = r + 1; break;
        }
        return r * 2;
    }
    static int divSelector(int a, int b) {
        switch (a / b) {
            default: return 1;
        }
    }
    static int selectorSideEffect(int x) {
        int i = x;
        switch (i++) {
            default: i += 10;
        }
        return i;
    }
}
