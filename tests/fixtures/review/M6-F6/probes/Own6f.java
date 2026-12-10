// Reviewer probes of M6-F6 (a helper program, no fixture marker): the shapes that the three `own` patches move, and their neighbours
// that each must leave as they are. Compiled by javac, lifted by `achates extract`, judged by the product's checker under each planted
// variant (tools/Plant6f.java own); expected/own.txt pins what changes, each line read from docs/ownership.md first (README.md).
package review6f;

public final class Own6f {
    static int first(int[] x) { return x[0]; }

    static final class Box { int v; }
    static final class Holder { int[] f; Holder(int[] a) { f = new int[a.length]; } }

    // ---- own-kn4-refine-equal-binding: KN4 (b) refines the tested local's group, not every local of equal binding.
    // Two ternaries of independent conditions: u can be null when t is not.
    static int twoIndep(int[] a, boolean c, boolean d) {
        int[] t = c ? a : null;
        int[] u = d ? a : null;
        if (t != null) { return first(u); }
        return 0;
    }
    // The check.nonnull form: the heap read of t refines t, not u.
    static int twoCheck(int[] a, boolean c, boolean d) {
        int[] t = c ? a : null;
        int[] u = d ? a : null;
        int s = t[0];
        return s + first(u);
    }
    // The null arm: t == null binds t's group Null, and u stays maybe-null (its test then has two reachable arms).
    static int nullArm(int[] a, boolean c, boolean d) {
        int[] t = c ? a : null;
        int[] u = d ? a : null;
        int[] m = c ? a : null;
        if (t == null) {
            if (u != null) { return first(m); }
        }
        return 0;
    }
    // Neighbours: one copy group (u = t) is refined by either test; two different paths are never equal bindings.
    static int oneGroup(int[] a, boolean c) {
        int[] t = c ? a : null;
        int[] u = t;
        if (t != null) { return first(u); }
        return 0;
    }
    static int twoPaths(int[] a, int[] b, boolean c) {
        int[] t = c ? a : null;
        int[] u = c ? b : null;
        if (t != null) { return first(u); }
        return 0;
    }

    // ---- own-kn4-allocation-rule-dropped: KN4 (c), a new run of an allocation stales what is rooted at its last run.
    // The previous run's array, tested and written: the model would write the present run's.
    static int prevStore(int n) {
        int[] p = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[1];
            if (p != null) { p[0] = 7; }
            s += t[0];
            p = t;
        }
        return s;
    }
    // A copy of the previous run, used without a test (Ref, not M).
    static int prevRef(int n) {
        int[] t = new int[1];
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] p = t;
            t = new int[1];
            p[0] = 5;
            s += t[0];
        }
        return s;
    }
    // The same for an object and for a call's result.
    static int prevBox(int n) {
        Box p = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            Box t = new Box();
            if (p != null) { p.v = 3; }
            s += t.v;
            p = t;
        }
        return s;
    }
    static int[] make(int k) { return new int[k + 1]; }
    static int prevCall(int n) {
        int[] p = null;
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = make(i);
            if (p != null) { p[0] = 2; }
            s += t[0];
            p = t;
        }
        return s;
    }
    // Neighbours: one run per execution of the method; a fresh array each pass that no older local holds.
    static int oneRun(int n) {
        int[] t = new int[n + 1];
        t[0] = n;
        return t[0];
    }
    static int freshEach(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            int[] t = new int[1];
            t[0] = i;
            s += t[0];
        }
        return s;
    }

    // ---- own-kn4-null-arg-unflagged-param: 5.1 rule 1, a null argument for a parameter that the IR does not mark nullable.
    static int passNull() { return first(null); }
    static int passNullLocal() {
        int[] t = null;
        return first(t);
    }
    static int passMaybeArg(int[] a, boolean c) {
        int[] t = c ? a : null;
        return first(t);
    }
    static int newWithNull() { Holder h = new Holder(null); return 0; }
    static void fillMaybe(int[] a, boolean c) {
        int[] t = c ? a : null;
        java.util.Arrays.fill(t, 1);
    }
    // Neighbours at the other boundaries: a return, a row, an unflagged field.
    static int[] retNull() { return null; }
    static void rowNull(int[][] m) { m[0] = null; }
    static void fieldNull(Holder h) { h.f = null; }
    static int passRef(int[] a) { return first(a); }
}
