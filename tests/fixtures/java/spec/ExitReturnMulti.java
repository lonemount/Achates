// achates-fixture
// source: jvm-spec
// feature: ExitReturnMulti
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: firstNeg
// method: threeWay
// method: longMulti
// method: boolMulti
// method: inLoop
// bound: n in -5..2000
// method: inNestedLoop
// bound: n in -3..60
// method: inSwitch
// bound: x in -3..8
// method: afterWrite
// method: mixedExits
// bound: n in -3..2000

package spec;

// `ireturn` and `lreturn` from more than one place in one method (JVMS 6.5): the method has several exits and each one gives a
// value of its own. `firstNeg` and `threeWay` return from `if` arms; `longMulti` and `boolMulti` from `long` and `boolean`
// methods; `inLoop` and `inNestedLoop` return from inside loops (the loop's own exit is a fall-out, a `return` is a second
// exit); `inSwitch` returns from switch arms; `afterWrite` returns after local writes, so that the value returned at the first
// `return` is not the final value of the local; `mixedExits` has an early return in a loop and another after it.
public final class ExitReturnMulti {
    static int firstNeg(int a, int b) {
        if (a < 0) return a;
        if (b < 0) return b;
        return a + b;
    }
    static int threeWay(int x) {
        if (x > 100) return 3;
        if (x > 10) return 2;
        if (x > 0) return 1;
        return 0;
    }
    static long longMulti(long x, long y) {
        if (x == y) return 0L;
        if (x < y) return y - x;
        return x - y + 1000000000000L;
    }
    static boolean boolMulti(int x, int y) {
        if (x == y) return true;
        if (x > y) return false;
        return y - x < 10;
    }
    static int inLoop(int n) {
        for (int i = 0; i < n; i++) {
            if (i * i > 500) return i;
        }
        return -1;
    }
    static int inNestedLoop(int n) {
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < i; j++) {
                if (i * j == 42) return i * 100 + j;
            }
        }
        return -1;
    }
    static int inSwitch(int x) {
        switch (x) {
            case 0: return 10;
            case 1: return 11;
            case 2: break;
            case 3: return 13;
        }
        return 99;
    }
    static int afterWrite(int x) {
        int r = x;
        if (r > 5) {
            r = r * 2;
            return r;
        }
        r = r + 100;
        return r;
    }
    static int mixedExits(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += i;
            if (s > 1000) return s;
        }
        if (s < 0) return -s;
        return s;
    }
}
