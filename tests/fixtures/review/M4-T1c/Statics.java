// achates-fixture
// source: promoted:review-M4-T1c
// feature: Statics
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read
// method: notDerived(Lreview/Cell;)V
// method: writes(ZLreview/Cell;)V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticsDriver#run
// method: viaCast(Z)V
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: StaticsDriver#run

package review;

/*
 * L38 pins (M4-T1c review, round 1): STATIC_ARRAY_WRITE at each array store and putfield whose array or object derives from a static
 * through a join (c ? S.cell : d), a getfield chain (S.cell.next), an aaload (S.rows[0]) and a checkcast; and not at a write whose
 * object came from a parameter or a `new` while the method also reads a static (notDerived: the read's MUTABLE_STATIC alone, L38.2).
 */
public class Statics {
    static void writes(boolean c, Cell d) {
        Cell a = c ? S.cell : d;
        a.x = 1;
        S.cell.next = d;
        (c ? S.arr : new int[1])[0] = 2;
        S.rows[0][1] = 3;
    }

    static void viaCast(boolean c) {
        Object o = S.cell;
        Cell k = (Cell) o;
        k.x = 4;
    }

    static void notDerived(Cell d) {
        int n = S.arr.length;
        d.x = n;
        Cell f = new Cell();
        f.x = n;
    }
}

class Cell {
    int x;
    Cell next;

    Cell() {
        super();
    }
}

class S {
    static int[] arr = new int[2];
    static int[][] rows = new int[2][2];
    static Cell cell = new Cell();
}

final class StaticsDriver {
    static void run() {
        Statics.writes(true, new Cell());
        Statics.viaCast(true);
        Statics.notDerived(new Cell());
    }
}
