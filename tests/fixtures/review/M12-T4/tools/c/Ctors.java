package rv4c;

/** M12-T4 review, SEM: constructors (this(...), a written array parameter), an object parameter and a written one. */
final class Pt {
    int x;
    int y;

    Pt(int x, int y) {
        this.x = x;
        this.y = y;
    }

    Pt(int x) {
        this(x, x + 1);
    }

    Pt(int[] src, int k) {
        src[0] = k;
        this.x = src.length;
        this.y = k;
    }
}

public final class Ctors {
    static int sum(Pt p) {
        return p.x + p.y;
    }

    static void bump(int[] a, Pt p) {
        a[0] += p.x;
        p.y = a.length;
    }

    static Pt make(int k) {
        return new Pt(k);
    }
}
