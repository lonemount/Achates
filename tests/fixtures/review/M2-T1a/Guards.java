// achates-fixture
// source: promoted:review-M2-T1a
// feature: Guards
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: guards(I)I
// method: elseReturn(I)I
// method: thenBigger(II)I
// method: nestedElseIf(I)I
// method: emptyThen(I)I
// method: bothEmpty(I)I
// method: breakInThen(I)I
// bound: n in -5..60
// method: continueInElse(I)I
// bound: n in -5..60
// method: equalSizes(I)I
package review;

// Reviewer fixture (M2-T1a): the rules of the `if` (docs/ir-spec.md 13.5), one method per rule. guards: a row of guard
// clauses whose arms return (rule 4: the shorter arm stays inside, the rest follows, so the method is flat). elseReturn:
// both arms return and the else is shorter, so the else stays inside under the negated condition. thenBigger: both arms
// return, the then arm is the larger. nestedElseIf: arms that go on (rule 7, a nest). emptyThen: an empty then (rule 2,
// the condition negated). bothEmpty: javac keeps the test of an `if` with an empty body, so the branch has both arms to
// the same block (rule 1). breakInThen: the then arm ends with a break (rule 5). continueInElse: the else arm ends with a
// continue (rule 6). equalSizes: both arms return and have the same size: the taken arm stays inside (rule 4, "not larger").
public class Guards {
    public static int guards(int a) {
        if (a == 1) return 10;
        if (a == 2) return 20;
        if (a == 3) return 30;
        return 0;
    }
    public static int elseReturn(int a) {
        if (a > 0) { a = a * 2; return a; } else { return -a; }
    }
    public static int thenBigger(int a, int b) {
        if (a > b) { int t = a; a = b; b = t; return a - b; }
        return b - a;
    }
    public static int nestedElseIf(int a) {
        int r;
        if (a < 0) r = -1;
        else if (a == 0) r = 0;
        else if (a < 10) r = 1;
        else r = 2;
        return r;
    }
    public static int emptyThen(int a) {
        if (a > 0) { } else { a = 1; }
        return a;
    }
    public static int bothEmpty(int a) {
        if (a > 0) { }
        return a;
    }
    public static int breakInThen(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i == 5) { s += 100; break; }
            s += i;
        }
        return s;
    }
    public static int continueInElse(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (i % 2 == 0) s += i; else continue;
            s++;
        }
        return s;
    }
    public static int equalSizes(int a) {
        if (a > 0) return a + 1; else return a - 1;
    }
}
