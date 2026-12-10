// achates-fixture
// source: jvm-spec
// feature: ImmutableValue
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: add
// method: identity
// method: swapXY
// method: pick
// method: sum
// method: mkSeg
// method: flip
// method: span
// method: retag
// method: Point#<init>(II)V
// method: Point#withX(I)Lspec/Point;
// method: Point#plus(Lspec/Point;)Lspec/Point;
// method: Seg#<init>(Lspec/Point;Lspec/Point;)V
// method: Tag#<init>(JZBCS)V

package spec;

// A final class whose fields are all final and scalar (or of such a class) is a value class (docs/ownership.md section 3):
// the model holds it as a Lean value, equal by its fields. It is built by its constructor and never written afterwards.
// So a method may take one, return one (a parameter returned as it is, a new one, one of two parameters), store one in
// a field of another value, and use the same value twice, with no sharing to track (a copy of a value is the value).
// `Point` has two int fields, `Seg` two `Point`s, and `Tag` one field of each other scalar type.
public final class ImmutableValue {
    static Point add(Point a, Point b) { return new Point(a.x + b.x, a.y + b.y); }
    static Point identity(Point p) { return p; }
    static Point swapXY(Point p) { return new Point(p.y, p.x); }
    static Point pick(Point a, Point b, int c) {
        if (c > 0) return a;
        return b;
    }
    static int sum(Point p) { return p.x + p.y; }
    static Seg mkSeg(Point p, Point q) { return new Seg(p, q); }
    static Seg flip(Seg s) { return new Seg(s.b, s.a); }
    static int span(Seg s) { return s.b.x - s.a.x + s.b.y - s.a.y; }
    static Tag retag(Tag t, long id) { return new Tag(id, t.on, t.kind, t.c, t.s); }
}

final class Point {
    final int x;
    final int y;
    Point(int x, int y) { this.x = x; this.y = y; }
    Point withX(int nx) { return new Point(nx, this.y); }
    Point plus(Point o) { return new Point(this.x + o.x, this.y + o.y); }
    static Point gen(int seed) { return new Point(seed - 3, seed * 5); }
}

final class Seg {
    final Point a;
    final Point b;
    Seg(Point a, Point b) { this.a = a; this.b = b; }
    static Seg gen(int seed) { return new Seg(Point.gen(seed), Point.gen(seed + 1)); }
}

final class Tag {
    final long id;
    final boolean on;
    final byte kind;
    final char c;
    final short s;
    Tag(long id, boolean on, byte kind, char c, short s) { this.id = id; this.on = on; this.kind = kind; this.c = c; this.s = s; }
    static Tag gen(int seed) { return new Tag(seed, seed % 2 == 0, (byte) seed, (char) (seed + 60), (short) (seed * 100)); }
}
