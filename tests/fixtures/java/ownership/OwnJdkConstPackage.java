// achates-fixture
// source: ownership-rule
// feature: OwnJdkConstPackage
// compilers: javac, ecj
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics, rule:callee-models, rule:call-sites
// method: score(I)I
// method: load([I)V
// method: scaled(I)[I
// method: wipe([II)V
// method: viaHelper(I)I
// method: window([II)I
// method: Mixer#mix(I)I

package ownership;

import java.util.Arrays;

// A compiled unit that holds constants and JDK calls together, the shape of a real package: a class of tables, a helper class that
// reads them, and the entry class that calls `Math`, `Integer`, `Arrays` and `System.arraycopy` over them. Every call links to a row
// of docs/ir-spec.md 7.2 and every read of a table is a frozen constant (L38), so every method is accepted; no method writes a table.
//   score      `Math.abs` of a table cell chosen by the low bits of x, plus `Integer.bitCount(x)`.
//   load       the table as the source of `System.arraycopy` into a parameter of any length (a short one throws).
//   scaled     a fresh copy of the table (`Arrays.copyOf`), each cell then clamped with `Math.min` and `Math.max` in the copy.
//   wipe       `Arrays.fill` of a parameter with a clamped value.
//   viaHelper  a call of a method of another class that itself reads the table and calls the JDK.
//   window     the table is read inside a loop whose bound is the parameter's length (cost follows the array, not a scalar).
public final class OwnJdkConstPackage {
    static int score(int x) { return Math.abs(Tables.W[x & 3]) + Integer.bitCount(x); }

    static void load(int[] dst) { System.arraycopy(Tables.W, 0, dst, 0, Tables.W.length); }

    static int[] scaled(int k) {
        int[] c = Arrays.copyOf(Tables.W, Tables.W.length);
        for (int i = 0; i < c.length; i++) {
            c[i] = Math.max(-100, Math.min(c[i] * k, 100));
        }
        return c;
    }

    static void wipe(int[] a, int v) { Arrays.fill(a, Math.min(Math.abs(v), 50)); }

    static int viaHelper(int x) { return Mixer.mix(x) + Integer.numberOfTrailingZeros(x); }

    static int window(int[] a, int k) {
        int s = 0;
        for (int i = 0; i < a.length; i++) {
            s += Math.min(a[i], k) * Tables.W[i & 3];
        }
        return s;
    }
}

final class Tables {
    static final int[] W = {-3, 8, -13, 21};
    static final int[][] M = {{1, 2}, {3, 4}};
}

final class Mixer {
    static int mix(int x) { return Math.max(Tables.M[x & 1][1], Math.abs(x) >> 1) ^ Tables.W[(x >> 1) & 3]; }
}
