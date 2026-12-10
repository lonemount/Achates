package review;

/**
 * Input of tools/Derive.java (a helper program, no marker): one class whose document has an extracted constant, T, a class record (Box)
 * and a place of each of the six IR rewrites, so that each rewrite is planted, through the lifter and the structurer, in a document with
 * a static table and a class set.
 *
 * <p>f and g read T only in the IR's {@code else} (javac's {@code ifge} jumps over the source's {@code then}; the structurer writes the
 * jump's condition, with the code it jumps to as {@code then}). Dropped together, no lifted method of the document {f, g} reads T, and a
 * document that keeps T's record breaks V-CST-1 while each candidate (one method replaced) is valid. The lifter reads every
 * {@code getstatic} into a temp of its own, assigned at that one site, so the drop also leaves the temp never assigned (V-LOC-1): each
 * place is skipped, and the document stays valid. h reads T in both arms (the document {f, g, h} reads T whatever is dropped).
 */
public class Tables {
    static final int[] T = {1, 2, 3};

    static int f(int x) {
        int r = 0;
        if (x < 0) {
            r = T[0];
        } else {
            r = 1;
        }
        return r;
    }

    static int g(int x) {
        int r = 0;
        if (x < 0) {
            r = T[1];
        } else {
            r = 2;
        }
        return r;
    }

    static int h(int x) {
        int r;
        if (x < 0) {
            r = T[2];
        } else {
            r = T[0] + 1;
        }
        return r;
    }

    /** break-outer: an inner loop with two breaks; swap-arms and cmp-strict. */
    static int loops(int n) {
        int s = T[0];
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                if (j == 3) break;
                if (j == i) break;
                s += j;
            }
        }
        return s;
    }

    /** continue-as-break: a continue from a switch in a while loop. */
    static int cont(int n) {
        int i = 0;
        int s = 0;
        while (i < n) {
            i++;
            switch (i & 3) {
                case 1: continue;
                case 2: s += T[1]; break;
                default: s += i;
            }
            s ^= 1;
        }
        return s;
    }

    /** fallthrough-break: a case that falls into the default, in a switch followed by code, in a loop. */
    static int fall(int k, int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            switch (k) {
                case 0: s += 1; break;
                case 1: s += 2;
                default: s += T[2];
            }
            s += 1;
        }
        return s;
    }

    /** An object class: the document has a class record beside its constant (withMethods carries both). */
    static final class Box {
        int v;
    }

    /** swap-arms and cmp-strict beside a field read of an object class and a static read. */
    static int boxed(Box b, int x) {
        int r = b.v;
        if (x < r) {
            r = T[0];
        }
        return r;
    }

    /** drop-else: an else with no static read. */
    static int arms(int n) {
        int s = T[2];
        if (n > 0) {
            s += 1;
        } else {
            s += 2;
        }
        return s;
    }
}
