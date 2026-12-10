package review;

/*
 * The step-3 form of Statics.java's L38 shapes (M5-T2-f1's reviewer step before round 1, 2026-10-19; docs/reviews/M5-T2-f1.md,
 * "Step before round 1"). Not a fixture (no marker): Review1c lifts it with javac and ecj in the dialect of M4 and pins the documents
 * under expected/<compiler>/StaticsTables.ir.json, byte for byte.
 *
 * Since J6 (ir-spec L38 "Writes through statics"; section 7, step 3) L38's flow is a row of step 3, asked only of a method that steps
 * 1 and 2 let through. Statics.java's tables are not final, so its methods are MUTABLE_STATIC at step 1 and the flow is not asked of
 * them any more. The tables here are extracted constants (L38.3, L38.4: a final static int[] and int[][] built by javac's and ecj's
 * initializer forms), so each getstatic gives no reason, steps 1 and 2 let the methods through, and the flow runs: STATIC_ARRAY_WRITE
 * at the array store whose array derives from a static through a join (c ? T.arr : new int[1]), an aaload of a table's row
 * (T.rows[0]), a checkcast ((int[]) o, which L36 writes no statement for: `[I` to `[I`) and an astore/aload copy (viaLocal); and not
 * at a store into a parameter or into a fresh array while the method also reads a table (notDerived: lifted, no reason). The getfield
 * chain and the putfield through an object static of Statics.java have no step-3 form: no object-typed static is an extracted
 * constant (L38.3), so such a method is refused at step 1 and the flow is not asked.
 */
public class StaticsTables {
    static void join(boolean c) {
        (c ? StaticsTablesT.arr : new int[1])[0] = 2;
    }

    static void row() {
        StaticsTablesT.rows[0][1] = 3;
    }

    static void viaCast() {
        Object o = StaticsTablesT.arr;
        int[] k = (int[]) o;
        k[0] = 4;
    }

    static void viaLocal(int i) {
        int[] a = StaticsTablesT.arr;
        a[i] = 5;
    }

    static int notDerived(int[] d) {
        int n = StaticsTablesT.arr.length;
        d[0] = n;
        int[] f = new int[1];
        f[0] = n;
        return f[0];
    }
}

final class StaticsTablesT {
    static final int[] arr = {1, 2};
    static final int[][] rows = {{1, 2}, {3, 4}};
}

final class StaticsTablesDriver {
    static void run() {
        StaticsTables.join(true);
        StaticsTables.row();
        StaticsTables.viaCast();
        StaticsTables.viaLocal(0);
        StaticsTables.notDerived(new int[1]);
    }
}
