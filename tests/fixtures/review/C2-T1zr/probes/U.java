package t;

// Round 2: joins inside a loop's body, where the join's continuation reaches the loop's back edge (`joinContinuation`
// gives every lexical name there), and joins of a recursive method around its own call. Honest shapes; every theorem
// must close.
public class U {
    // a local bound at the start of every iteration, read past a first join, then rebound in one arm of a second
    // join and dead from there to the back edge
    public static int u1(int n, int x) {
        int s = 0;
        int i = 0;
        int b;
        do {
            b = i * 2;
            if (x > i) { s += 1; }
            s += b;
            if (s > 3) { b = 1; }
            i++;
        } while (i < n);
        return s;
    }
    // J1's shape inside an outer loop's body: the loop block, the join that rebinds a per-iteration local, a later loop
    public static int u2(int n, int x) {
        int s = 0;
        int j = 0;
        do {
            int t = j * 2 + x;
            int k0 = 0;
            int c = 0;
            do { k0 += 1; if (k0 > t) { c = 1; } } while (k0 < 14);
            if (t > 0) { t = 1; }
            int k1 = 0;
            do { k1 += 1; } while (k1 < 2);
            s += k0 + k1 + c;
            j++;
        } while (j < n);
        return s;
    }
    // a join whose every path leaves the outer loop, after an inner loop block; the parameter is rebound in one arm
    public static int u3(int b, int n) {
        int s = 0;
        int j = 0;
        do {
            int k0 = 0;
            int c = 0;
            do { k0 += 1; if (k0 > b) { c = 1; } } while (k0 < 5);
            if (k0 + j > n) {
                if (b > 0) { b = 1; }
                s += k0 + c;
                break;
            }
            j++;
        } while (j < 10);
        return s;
    }
    // a loop variable read at the head, rebound in one arm of a join, and rebound again before the back edge
    public static int u4(int b, int n) {
        int s = 0;
        int i = 0;
        do {
            s += b;
            if (i > 3) { b = 1; }
            i++;
            b = i * 2;
        } while (i < n);
        return s;
    }
    // a while loop whose body joins twice; the first join's local is dead at the second, a continue between them
    public static int u6(int n, int x) {
        int s = 0;
        int i = 0;
        while (i < n) {
            int b = i + x;
            i++;
            if (b > 4) { s += b; b = 0; }
            if (s > 50) { continue; }
            if (x > 2) { b = 9; s += 1; }
            s += i;
        }
        return s;
    }
    // an inner loop's join leaves by `continue outer`; the rebound local is dead on that path and live on the other
    public static int u7(int b, int n) {
        int s = 0;
        outer:
        for (int i = 0; i < n; i++) {
            int t = i + b;
            for (int j = 0; j < 3; j++) {
                if (j > t) { t = 1; s += 1; }
                if (s > 9) { continue outer; }
                s += t;
            }
            s += i;
        }
        return s;
    }
    // a recursive method: a join before its own call, a join after it that rebinds the parameter, then a loop
    public static int u8(int a, int n) {
        if (n <= 0) { return a; }
        int s = 0;
        if (a > 3) { s = 1; }
        int t = u8(a - 1, n - 1);
        if (t > 0) { a = 1; }
        int k = 0;
        do { k += 1; } while (k < 2);
        return s + t + k;
    }
    // a recursive method whose loop body holds two joins and the call between them; the parameter is rebound in the
    // second and never read again
    public static int u9(int a, int n) {
        if (n <= 0) { return a; }
        int s = 0;
        int i = 0;
        do {
            if (a > i) { s += 1; }
            s += u9(a - 1, n - 1);
            if (s > 5) { a = 0; }
            i++;
        } while (i < 2);
        return s;
    }
    // a division's check between a join and the back edge; the divisor is the local the join rebinds
    public static int u10(int n, int x) {
        int s = 0;
        int i = 0;
        do {
            int d = i + 1;
            if (x > i) { d = 2; }
            s += n / d;
            if (s > 7) { d = 5; }
            i++;
        } while (i < 4);
        return s;
    }
}
