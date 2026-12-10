// achates-fixture
// source: ownership-rule
// feature: OwnTypeImmutableNested
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: grow
// method: width
// method: start
// method: Seg#<init>(Lownership/Pt;Lownership/Pt;)V

package ownership;

// A value class with fields of another value class is a value class too (docs/ownership.md section 3, rule 1, the least fixed
// point): `Seg` holds two `Pt`s. `grow` builds a `Seg` from the parts of one; `start` returns a part, a copy of the value (a value
// class is never `ALIAS_RETURN`, section 5); `width` reads through two levels of fields.
public final class OwnTypeImmutableNested {
    static Seg grow(Seg s, int d) { return new Seg(s.a, new Pt(s.b.x + d, s.b.y + d)); }
    static int width(Seg s) { return s.b.x - s.a.x; }
    static Pt start(Seg s) { return s.a; }
}

final class Pt {
    final int x;
    final int y;
    Pt(int x, int y) { this.x = x; this.y = y; }
    static Pt gen(int seed) { return new Pt(seed + 1, seed * 2); }
}

final class Seg {
    final Pt a;
    final Pt b;
    Seg(Pt a, Pt b) { this.a = a; this.b = b; }
    static Seg gen(int seed) { return new Seg(Pt.gen(seed), Pt.gen(seed + 5)); }
}
