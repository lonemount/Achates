// achates-fixture
// source: ownership-rule
// feature: OwnFieldAllPaths
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: Buf#<init>(IZ)V
// method: Buf#<init>(I)V
// method: Hold#<init>(II)V
// method: make
// method: total

package ownership;

// Every constructor path gives every field of an array or class type a non-null value before any read, and the object is not
// passed on before then (docs/ownership.md section 4, "Definite assignment"; rule `field-nonnull`). `Buf(int, boolean)` assigns
// `w` in both arms of an `if`, so `w` is in `DA` at the join (the sets meet by intersection); `Buf(int)` is `this(...)`, which makes
// every field assigned; `Hold` assigns an array and a value-class object (the copy of section 5) in a straight line. The sizes are
// masked so that no generated `n` asks for a huge array.
public final class OwnFieldAllPaths {
    static Buf make(int n, boolean big) { return new Buf(n, big); }
    static int total(Hold h) { return h.w.length + h.p.x + h.p.y + h.n; }
}

final class Pt {
    final int x;
    final int y;
    Pt(int x, int y) { this.x = x; this.y = y; }
}

final class Buf {
    int[] w;
    int n;
    Buf(int n, boolean big) {
        if (big) {
            this.w = new int[(n & 7) + 1];
        } else {
            this.w = new int[2];
        }
        this.n = n;
    }
    Buf(int n) { this(n, n > 0); }
    static Buf gen(int seed) { return new Buf(seed, seed % 2 == 0); }
}

final class Hold {
    int[] w;
    Pt p;
    int n;
    Hold(int a, int b) {
        this.w = new int[(a & 3) + 1];
        this.p = new Pt(a, b);
        this.n = a + b;
    }
    static Hold gen(int seed) { return new Hold(seed, seed * 2); }
}
