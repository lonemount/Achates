// achates-fixture
// source: tricky-source
// feature: RecursionMutualParity
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:recursion-mutual
// method: isEven(I)Z
// bound: n in 0..1023
// method: isOdd(I)Z
// bound: n in 0..1023
// method: cycle0(I)I
// bound: n in -3..300
// method: cycle1(I)I
// bound: n in -3..300
// method: cycle2(I)I
// bound: n in -3..300

package tricky;

// `isEven` and `isOdd` call each other, one step down each; a negative `n` never ends, so each part bounds it to 0 and up. The
// three `cycle` methods form a cycle of three, each adding a different amount, so the component of the call graph has three
// members. A start of 0 or below returns at once.
public final class RecursionMutualParity {
    static boolean isEven(int n) {
        if (n == 0) return true;
        return isOdd(n - 1);
    }
    static boolean isOdd(int n) {
        if (n == 0) return false;
        return isEven(n - 1);
    }
    static int cycle0(int n) {
        if (n <= 0) return 0;
        return 1 + cycle1(n - 1);
    }
    static int cycle1(int n) {
        if (n <= 0) return 10;
        return 20 + cycle2(n - 1);
    }
    static int cycle2(int n) {
        if (n <= 0) return 100;
        return 300 + cycle0(n - 1);
    }
}
