package t;

// Round 2, finding F4: a local join inside an inner loop, every path of which leaves that loop and reaches the
// enclosing loop's back edge. `joinContinuation` gives every lexical name at that back edge, so the join keeps a local
// that one of its arms rebinds and nothing reads again. Honest shapes; every theorem must close.
public class W {
    // the inner loop reads `b` at its head (its parameter); the join's arm rebinds it before the break; the outer
    // loop binds it again before the inner loop starts
    public static int w1(int n, int x) {
        int s = 0;
        int j = 0;
        int b;
        do {
            b = j + 1;
            int k = 0;
            do {
                k += b;
                if (k > 4) {
                    if (s > x) { b = 1; }
                    s += k;
                    break;
                }
            } while (k < 9);
            j++;
        } while (j < n);
        return s;
    }
    // the same through a helper join of the inner loop's block: `b` is bound in the inner body, read past a first
    // join, rebound in one arm of the join that leaves the loop
    public static int w2(int n, int x) {
        int s = 0;
        int j = 0;
        do {
            int k = 0;
            do {
                k += 1;
                int b = k * 2;
                if (k > x) { s += 1; }
                if (b > 3) {
                    if (s > 5) { b = 1; }
                    s += k;
                    break;
                }
            } while (k < 9);
            j++;
        } while (j < n);
        return s;
    }
    // the join leaves the inner loop by `continue outer`
    public static int w3(int n, int x) {
        int s = 0;
        outer:
        for (int j = 0; j < n; j++) {
            int b = j + 1;
            for (int k = 0; k < 9; k += b) {
                if (k > 4) {
                    if (s > x) { b = 1; }
                    s += k;
                    continue outer;
                }
            }
            s += 1;
        }
        return s;
    }
    // control: w1 with `b` bound again between the inner loop and the outer back edge
    public static int w4(int n, int x) {
        int s = 0;
        int j = 0;
        int b;
        do {
            b = j + 1;
            int k = 0;
            do {
                k += b;
                if (k > 4) {
                    if (s > x) { b = 1; }
                    s += k;
                    break;
                }
            } while (k < 9);
            b = 0;
            j++;
        } while (j < n);
        return s + b;
    }
    // control: w1 with `b` read after the join, so the model's join takes it
    public static int w5(int n, int x) {
        int s = 0;
        int j = 0;
        int b;
        do {
            b = j + 1;
            int k = 0;
            do {
                k += b;
                if (k > 4) {
                    if (s > x) { b = 1; }
                    s += k + b;
                    break;
                }
            } while (k < 9);
            j++;
        } while (j < n);
        return s;
    }
    // control: w1 with one loop only, the join's paths reach the method's return
    public static int w6(int n, int x) {
        int s = 0;
        int b = n + 1;
        int k = 0;
        do {
            k += b;
            if (k > 4) {
                if (s > x) { b = 1; }
                s += k;
                break;
            }
        } while (k < 9);
        return s;
    }
}
