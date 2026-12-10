// achates-fixture
// source: promoted:review-M2-T1a
// feature: Divs
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: id(I)I
// method: inCond(II)I
// method: loopDivisorChanges(III)I
// bound: n in -5..40
// method: inSelector(II)I
// method: inArgs(II)I
// method: bothArms(II)I
// method: guardedAnd(II)I
// method: longDiv(JJI)J
// method: divInLoopCond(II)I
// bound: a in -100..100, b in -100..100
// method: remAfterBreak(II)I
package review;

// Reviewer fixture (M2-T1a): V-DIV-1 across blocks (docs/ir-spec.md section 5 item 6, 13.8, place 6 of the author's list).
// Every division's check.divisor is an earlier statement of the array that holds the division, also when the division is in
// a condition (inCond), a selector (inSelector), a call's arguments (inArgs), an arm (bothArms, guardedAnd), a loop body
// whose divisor the body reassigns (loopDivisorChanges: the check of each iteration tests that iteration's divisor), a
// loop's test (divInLoopCond), or a long division under a ternary (longDiv). remAfterBreak: a division after a loop whose
// body assigned the divisor: the check is after the loop, in the same array as the division.
public class Divs {
    static int id(int x) { return x; }
    public static int inCond(int a, int b) {
        if (a / b > 2) return 1;
        return 0;
    }
    public static int loopDivisorChanges(int a, int b, int n) {
        int s = 0;
        for (int i = 0; i < n; i++) { s += a / b; b = b - 1; }
        return s;
    }
    public static int inSelector(int a, int b) {
        switch (a % b) {
            case 0: return 0;
            default: return 1;
        }
    }
    public static int inArgs(int a, int b) { return id(a / b) + id(b / a); }
    public static int bothArms(int a, int b) { return b > 0 ? a / b : (a != 0 ? b / a : 0); }
    public static int guardedAnd(int a, int b) { return b != 0 && a / b > 1 ? a / b : -1; }
    public static long longDiv(long a, long b, int c) { return c > 0 ? a / b : a % b; }
    public static int divInLoopCond(int a, int b) {
        int i = 0;
        while (a / b > i) i++;
        return i;
    }
    public static int remAfterBreak(int a, int b) {
        int d = b;
        for (int i = 0; i < 3; i++) { if (d > 2) break; d++; }
        return a % d;
    }
}
