// achates-fixture
// source: promoted:review-M2-T6a
// feature: EmitShapes
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: review(II)I
// bound: n in 0..60
// method: anyOdd(I)Z
// bound: n in -5..60
// method: divOrder(III)I
// bound: n in -5..60
// method: bareRepeat(I)I
// bound: n in -5..60
// method: seven()I
// method: useSeven(I)I
// bound: n in -5..60
// method: zLoop(ZI)I
// bound: n in -5..60
// method: switchExits(I)I
// bound: n in -5..60
// method: recUnit(I)I
// bound: n in -5..60
// method: dummyLong(I)J
// bound: n in -5..60
// method: nestedRet(II)I
// bound: n in -5..30, m in -5..30
package review;

// Reviewer fixture (M2-T6a): shapes of docs/naming.md "Control flow (M2)" that the goldens of M2-T6a do not reach, judged live
// (tests/fixtures/review/M2-T6a/run.sh, check 4): what `achates fixtures ir` and `achates fixtures lean` write for this file must
// be the second reading's document (Relift2, 7.1) and the second emitter's text (Reemit2). The shapes: a recursive method whose
// parameter is spelled like the first component of its own Lean name (`review`: the functions of a cycle's block are named bare,
// so the variable is written `review_`); a `boolean` method with a `return` inside a loop (the loop's tuple has a `Bool` return
// component, and `false` is its dummy); a division before a loop and one inside it (the numbering of the temporaries); a loop
// whose body ends in an `if` with both arms completing (the repeat is written in both arms, no join point); a method without
// parameters that has a loop (it takes `Unit`, and a loop calls it with `()`, once as a dropped call); a `boolean` parameter's
// copy as a loop parameter; a `switch` in a loop with `continue`, `return` and `break` arms (a loop with a normal and a return
// exit); a join point of a recursive method that reads nothing (a `Unit` parameter); a `long` component that is a dummy at one
// exit (`0#64`); and a return from the inner of two loops (the return propagated through two tuples).
public final class EmitShapes {
    static int review(int review, int n) {
        if (n <= 0) return review;
        return review(review + n, n - 1);
    }

    static boolean anyOdd(int n) {
        for (int i = 0; i < n; i++) {
            if ((i & 1) == 1) return true;
        }
        return false;
    }

    static int divOrder(int a, int b, int n) {
        int q = a / b;
        int s = 0;
        for (int i = 0; i < n; i++) s += i / (b + 1);
        return s + q;
    }

    static int bareRepeat(int n) {
        int s = 0;
        int i = 0;
        while (i < n) {
            if ((i & 1) == 0) { s += i; i++; } else { s -= 1; i++; }
        }
        return s;
    }

    static int seven() {
        int s = 0;
        for (int i = 0; i < 3; i++) s += 2;
        return s + 1;
    }

    static int useSeven(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            seven();
            s += seven() + i;
        }
        return s;
    }

    static int zLoop(boolean f, int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            if (f) s += 2; else s += 3;
        }
        return s;
    }

    static int switchExits(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (i % 4) {
                case 0: continue;
                case 1: if (s > 50) return s; break;
                case 2: s += 2; break;
                default: s += 1;
            }
            s *= 3;
        }
        return s;
    }

    static int recUnit(int n) {
        if (n <= 0) return 0;
        int s;
        if (n > 5) s = 1; else s = 2;
        return recUnit(0) + 1;
    }

    static long dummyLong(int n) {
        long acc = 1;
        int i = 0;
        while (i < n) {
            if (i == 7) return 7L;
            acc *= 3;
            i++;
        }
        return acc;
    }

    static int nestedRet(int n, int m) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                s += i * j;
                if (s > 200) return s + 1;
            }
            s += 10;
        }
        return s;
    }
}
