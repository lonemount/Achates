// achates-fixture
// source: promoted:review-M2-T3b
// feature: Calls
// milestone: M2
// compilers: javac
// verdict: ACCEPT
// evidence: diff+monitor
// method: ping(II)I
// bound: n in -8..8, acc in -8..8
// method: pong(II)I
// bound: n in -8..8, acc in -8..8
// method: zeroDiv()I
// method: seven()I
// method: viaConst()I
// method: throwsViaConst(I)I
// bound: x in -8..8
// method: countTo()I
// method: justSwitch(I)I
// bound: k in -8..8
// method: constSwitch()I
// method: even(I)Z
// bound: n in -8..8
// method: useEven(I)I
// bound: n in -8..8
// method: helper(I)I
// bound: x in -8..8
// method: cyc(I)I
// bound: n in -8..8
// method: selCall(I)I
// bound: n in -8..8
// method: divArg(II)I
// bound: a in -8..8, b in -8..8
// method: lrec(JJ)J
// bound: n in -8..8, acc in -8..8
// method: viaLoop(I)I
// bound: n in -8..8
// method: back(I)I
// bound: i in -8..8
// method: fuel(II)I
// bound: fuel in -8..8, n in -8..8
// method: withFuel(I)I
// bound: fuel in -8..8
// method: dropped(II)I
// bound: a in -8..8, b in -8..8
package rv;

/**
 * Recursion and the order of definitions (docs/naming.md): cycles through a loop and through a method, a method called by
 * a cycle and not in it, constants (zero-parameter methods) that throw or call, boolean callees.
 */
public class Calls {
    /** ping calls pong from inside a loop, pong calls ping: a cycle of three functions (ping, its loop, pong). */
    static int ping(int n, int acc) {
        if (n <= 0) return acc;
        int t = acc;
        for (int i = 0; i < 3; i++) {
            t = pong(n - 1, t + i);
            if (t > 500) break;
        }
        return t;
    }

    static int pong(int n, int acc) {
        if (n <= 0) return acc + 1;
        return ping(n - 1, acc * 2 % 1000);
    }

    /** A constant of the compiled program (no parameter, no loop, no call) whose value is a throw. */
    static int zeroDiv() {
        int a = 0;
        return 1 / a;
    }

    static int seven() {
        return 7;
    }

    /** No parameter, but a call: takes (). */
    static int viaConst() {
        return seven() + 1;
    }

    static int throwsViaConst(int x) {
        if (x == 0) return zeroDiv();
        return x + viaConst();
    }

    /** No parameter and a loop: takes (). */
    static int countTo() {
        int s = 0;
        for (int i = 0; i < 10; i++) s += i;
        return s;
    }

    /** No parameter, an if and a switch only, and a division whose divisor is zero on one arm: a constant. */
    static int justSwitch(int k) {
        int d = k;
        switch (d) { case 1: return 1; case 3: return 1 / (d - 3); default: return 0; }
    }

    static int constSwitch() {
        int k = 3;
        if (k > 2) {
            switch (k) { case 1: return 1; case 3: return 1 / (k - 3); default: return 0; }
        }
        return k;
    }

    static boolean even(int n) {
        return n % 2 == 0;
    }

    /** A boolean callee's result read as 0 or 1, in a loop and in a condition. */
    static int useEven(int n) {
        int c = 0;
        for (int i = 0; i < n; i++) if (even(i)) c++;
        return c + (even(n) ? 10 : 0);
    }

    static int helper(int x) {
        return x * 3 + 1;
    }

    /** helper is called by a function of a cycle and is not in it: it is written before the block. */
    static int cyc(int n) {
        if (n <= 0) return helper(n);
        return cyc(n - 1) + helper(n);
    }

    static int selCall(int n) {
        switch (helper(n) % 4) { case 0: return 10; case 1: return 11; default: return n; }
    }

    /** The division in the argument is checked before the call, and the second call's before the second call. */
    static int divArg(int a, int b) {
        return helper(a / b) + helper(b / (a + 1));
    }

    static long lrec(long n, long acc) {
        if (n <= 0) return acc;
        return lrec(n - 1, acc * 3 + n);
    }

    /** A cycle through a loop only: the method is not recursive, its loop calls a method that calls the method. */
    static int viaLoop(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += back(i);
            if (s > 100) return s;
        }
        return s;
    }

    static int back(int i) {
        if (i < 2) return i;
        return viaLoop(i - 2);
    }

    /** A parameter named fuel in a method that calls into a cycle, and one in the cycle. */
    static int fuel(int fuel, int n) {
        return cyc(n) + fuel;
    }

    static int withFuel(int fuel) {
        if (fuel <= 0) return 0;
        int tag1 = withFuel(fuel - 1);
        return tag1 + fuel;
    }

    /** A call statement (the result is dropped) that can throw; the throw must still happen. */
    static int dropped(int a, int b) {
        divArg(a, b);
        return a;
    }
}
