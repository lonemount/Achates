package p;

/**
 * Control flow as javac lays it out, for the structurer's tests (M2-T2a): every loop shape, break and continue (labeled too),
 * returns inside nested loops, ternaries, short circuits, dense and sparse switches with fall-through, switch expressions, a
 * switch in a loop with break and continue, divisions around branches and in loops. Every method ends on every argument that the
 * tests give it (the loops are bounded by a mask or a counter), and every parameter is int, long or boolean.
 */
public class Shapes {
    // ---- the four loop shapes
    static int forLoop(int n) {
        int s = 0;
        for (int i = 0; i < (n & 63); i++) {
            s += i * 3;
        }
        return s;
    }

    static int whileLoop(int n) {
        int s = 0;
        int i = n & 63;
        while (i > 0) {
            s += i;
            i--;
        }
        return s;
    }

    static int doWhile(int n) {
        int s = 0;
        int i = n & 31;
        do {
            s += i;
            i--;
        } while (i > 0);
        return s;
    }

    static int whileTrue(int n) {
        int s = 0;
        int i = 0;
        while (true) {
            s += i;
            i++;
            if (i > (n & 15)) {
                break;
            }
        }
        return s;
    }

    static int forEver(int n) {
        int i = 0;
        for (;;) {
            if ((i += 3) > (n & 63)) {
                return i;
            }
        }
    }

    // ---- break and continue
    static int breakContinue(int n) {
        int s = 0;
        for (int i = 0; i < 40; i++) {
            if ((i & 1) == 0) {
                continue;
            }
            if (i > (n & 31)) {
                break;
            }
            s += i;
        }
        return s;
    }

    static int doContinue(int n) {
        int i = 0;
        int s = 0;
        do {
            i++;
            if ((i & 1) == 1) {
                continue;
            }
            s += i;
        } while (i < (n & 31));
        return s;
    }

    static int labeledBreak(int n) {
        int s = 0;
        outer:
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                if (i * j > (n & 63)) {
                    break outer;
                }
                s += i + j;
            }
        }
        return s;
    }

    static int labeledContinue(int n) {
        int s = 0;
        outer:
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                if (j > (n & 7)) {
                    continue outer;
                }
                s += i * j;
            }
        }
        return s;
    }

    static int labeledBlock(int n) {
        int s = 1;
        found:
        {
            for (int i = 0; i < 8; i++) {
                if (i * i == (n & 63)) {
                    s = i;
                    break found;
                }
            }
            s = -1;
        }
        return s * 2;
    }

    static int returnInNested(int n) {
        for (int i = 0; i < 10; i++) {
            for (int j = 0; j < 10; j++) {
                if (i * j == (n & 31)) {
                    return i * 100 + j;
                }
            }
        }
        return -1;
    }

    static int twoExits(int n) {
        int i = 0;
        int s = 0;
        while (i < 50) {
            if (i == (n & 15)) {
                break;
            }
            if (s > 200) {
                return -s;
            }
            s += i * 7;
            i++;
        }
        return s + i;
    }

    static int threeExitsAndContinue(int a, int b) {
        int s = 0;
        for (int i = 0; i < 30; i++) {
            if (i == (a & 31)) {
                return s;
            }
            if ((i ^ b) % 5 == 0) {
                continue;
            }
            if (s > 1000) {
                break;
            }
            s += i * (b & 7);
        }
        return -s;
    }

    static int collatz(int n) {
        int steps = 0;
        int x = (n & 255) + 1;
        while (x != 1 && steps < 300) {
            if ((x & 1) == 0) {
                x = x / 2;
            } else {
                x = 3 * x + 1;
            }
            steps++;
        }
        return steps;
    }

    static int gcd(int a, int b) {
        a = a & 1023;
        b = b & 1023;
        while (b != 0) {
            int t = a % b;
            a = b;
            b = t;
        }
        return a;
    }

    // ---- values that meet at a join
    static int ternary(int a, int b) {
        return a > b ? (a > 0 ? a : -a) : (b > 0 ? b : -b);
    }

    static int nestedTernary(int a) {
        return a < 0 ? -1 : a == 0 ? 0 : a < 10 ? 1 : a < 100 ? 2 : 3;
    }

    static boolean shortCircuit(int a, int b) {
        return (a > 0 && b > 0) || (a < 0 && b < 0);
    }

    static int shortCircuitIf(int a, int b, int c) {
        if (a > 0 && (b > 0 || c > 0) && !(b == c)) {
            return 1;
        }
        return a > b || b > c ? 2 : 3;
    }

    static boolean boolMix(boolean p, boolean q, int a) {
        return (p ^ q) | (a > 3 & p);
    }

    static int ternaryInLoop(int n) {
        int s = 0;
        for (int i = 0; i < 20; i++) {
            s += (i & 1) == 0 ? i : (s > n ? -1 : 1);
        }
        return s;
    }

    // ---- switches
    static int denseSwitch(int a) {
        switch (a) {
            case 0:
                return 10;
            case 1:
                return 11;
            case 2:
                return 12;
            case 3:
                return 13;
            case 4:
                return 14;
            default:
                return -1;
        }
    }

    static int sparseSwitch(int a) {
        switch (a) {
            case -100:
                return 1;
            case 7:
                return 2;
            case 1000:
                return 3;
            case 100000:
                return 4;
            default:
                return 0;
        }
    }

    static int fallThrough(int a) {
        int r = 0;
        switch (a & 7) {
            case 0:
                r += 1;
            case 1:
                r += 2;
                break;
            case 2:
                r += 4;
            case 3:
                r += 8;
            case 4:
                r += 16;
                break;
            case 5:
                break;
            default:
                r += 32;
        }
        return r;
    }

    static int defaultFirst(int a) {
        int r = 0;
        switch (a & 3) {
            default:
                r = 9;
                break;
            case 1:
                r = 1;
            case 2:
                r += 2;
        }
        return r;
    }

    static int switchInLoop(int n) {
        int s = 0;
        for (int i = 0; i < 20; i++) {
            switch ((i + n) & 7) {
                case 0:
                    continue;
                case 1:
                    s += 1;
                    break;
                case 2:
                    s += 2;
                case 3:
                    s += 3;
                    break;
                case 7:
                    return s;
                default:
                    s += 100;
            }
            s++;
        }
        return s;
    }

    static int loopInSwitch(int a, int n) {
        int s = 0;
        switch (a & 3) {
            case 0:
                for (int i = 0; i < (n & 7); i++) {
                    s += i;
                }
                break;
            case 1:
                while (s < (n & 31)) {
                    s += 3;
                }
            case 2:
                s += 1000;
                break;
            default:
                s = -1;
        }
        return s;
    }

    static int switchExpr(int a) {
        return switch (a & 15) {
            case 0, 1, 2 -> 5;
            case 3 -> {
                int t = a * 2;
                yield t + 1;
            }
            case 4, 5 -> a;
            default -> -a;
        };
    }

    static int switchYield(int a) {
        int r = switch (a & 3) {
            case 0:
                yield 1;
            case 1: {
                int z = a + 1;
                yield z;
            }
            default:
                yield 3;
        };
        return r + a;
    }

    static int emptySwitch(int a) {
        switch (a) {
            default:
        }
        return a + 1;
    }

    static int switchOnlyDefaultTargets(int a) {
        switch (a & 7) {
            case 1:
            case 2:
                break;
            case 3:
                a += 1;
                break;
        }
        return a;
    }

    // ---- early returns and plain sequences
    static int guards(int a, int b) {
        if (a < 0) {
            return -1;
        }
        if (b < 0) {
            return -2;
        }
        if (a == b) {
            return 0;
        }
        if (a > 100) {
            return 100;
        }
        return a + b;
    }

    static int nestedIfs(int a, int b) {
        int r = 0;
        if (a > 0) {
            if (b > 0) {
                r = 1;
            } else {
                r = 2;
            }
        } else {
            if (b > 0) {
                r = 3;
            } else {
                r = 4;
            }
        }
        return r * 10 + (a > b ? 1 : 0);
    }

    static int longIfElse(int a) {
        int r;
        if (a == 0) {
            r = 5;
        } else if (a == 1) {
            r = 6;
        } else if (a == 2) {
            r = 7;
        } else if (a < 0) {
            r = 8;
        } else if (a > 1000) {
            r = 9;
        } else {
            r = 10;
        }
        return r;
    }

    // ---- divisions around branches and in loops (V-DIV-1 across the structure)
    static int divInLoop(int a, int b) {
        int s = 0;
        for (int i = 1; i < 6; i++) {
            s += a / (b + i - 3);
        }
        return s;
    }

    static int divInBranch(int a, int b) {
        if (b != 0 && a / b > 1) {
            return a / b;
        }
        return b == 0 ? 0 : a % b;
    }

    static int divInSwitchSelector(int a, int b) {
        switch (a / (b | 1)) {
            case 0:
                return 7;
            case 1:
                return a % (b | 1);
            default:
                return -1;
        }
    }

    // ---- long
    static long longLoop(long n) {
        long s = 0;
        for (long i = 0; i < (n & 31); i++) {
            s += i * i;
        }
        return s;
    }

    static int longCmp(long a, long b) {
        if (a < b) {
            return -1;
        } else if (a == b) {
            return 0;
        }
        return 1;
    }

    static long longBranches(long a, int b) {
        long r = 0;
        while (a != 0 && r < 100) {
            a >>>= (b & 7) + 1;
            r += a > 100 ? 3 : 1;
        }
        return r;
    }
}
