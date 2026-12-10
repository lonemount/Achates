// achates-fixture
// source: jvm-spec
// feature: TvObjects
// compilers: javac, ecj
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor
// covers: corner:tv-objects, rule:params-borrowed, rule:fresh-allocations
// method: sumPoint
// method: lineDx
// method: shift
// method: setX
// method: make
// method: makeSum
// method: makeLine
// method: nullLocal
// method: nullLocalWrite
// method: chain
// method: Point#<init>(II)V
// method: Point#<init>(I)V
// method: Point#<init>()V
// method: Line#<init>(IIII)V
// method: Point#sum()I
// method: Point#scale(I)V
// method: Point#swap()V
// method: Line#dx()I
// method: Line#grow(I)V

package spec;

// Translation validation (M12-F1): objects (docs/ir-spec.md 3.1, 3.2, section 5 rule 9). Constructors that call another constructor, field reads and
// writes through two levels (a field of a field is read into a local first, V-FIELD-1), a written parameter, a fresh object, a receiver that may be
// null (a local that is null on one path: check.nonnull before the access), and the instance methods of the helper classes with `this` as their
// first parameter. The helper classes are final and carry a `gen` hook that builds a usable object (docs/fixture-format.md 9.1).
public final class TvObjects {
    static int sumPoint(Point p) { return p.x + p.y; }
    static int lineDx(Line l) { return l.b.x - l.a.x; }
    static void shift(Line l, int d) {
        l.a.x += d;
        l.b.y -= d;
    }
    static void setX(Point p, int v) { p.x = v; }
    static Point make(int x, int y) { return new Point(x, y); }
    static int makeSum(int x) {
        Point p = new Point(x);
        return p.x + p.y;
    }
    static int makeLine(int a, int b) {
        Line l = new Line(a, b, b, a);
        return l.dx() + l.a.y;
    }
    static int nullLocal(boolean z) {
        Point p = z ? null : new Point(1, 2);
        return p.sum();
    }
    static void nullLocalWrite(boolean z, int v) {
        Point p = z ? null : new Point(0, 0);
        p.x = v;
    }
    static int chain(Line l) {
        Point q = l.a;
        q.scale(2);
        return q.sum() + l.b.sum();
    }
}

final class Point {
    int x;
    int y;

    Point(int x, int y) {
        this.x = x;
        this.y = y;
    }

    Point(int x) { this(x, x + 1); }

    Point() { this(0); }

    int sum() { return x + y; }

    void scale(int k) {
        x *= k;
        y *= k;
    }

    void swap() {
        int t = x;
        x = y;
        y = t;
    }

    static Point gen(int seed) { return new Point(seed * 3 - 4, 1000 - seed); }
}

final class Line {
    Point a;
    Point b;

    Line(int x1, int y1, int x2, int y2) {
        this.a = new Point(x1, y1);
        this.b = new Point(x2, y2);
    }

    int dx() { return b.x - a.x; }

    void grow(int d) { b.x += d; }

    static Line gen(int seed) { return new Line(seed, 2 * seed, 3 * seed - 1, 7); }
}
