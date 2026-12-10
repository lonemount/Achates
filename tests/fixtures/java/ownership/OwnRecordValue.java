// achates-fixture
// source: ownership-rule
// feature: OwnRecordValue
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:records, rule:type-classes
// method: make
// method: shift
// method: sum
// method: Pair#<init>(II)V
// method: Pair#x()I
// method: Pair#y()I

package ownership;

// A record used as an immutable value: its constructor calls `Record.<init>`, which is no step (docs/ir-spec.md L33), its
// accessors are plain `getfield` methods, and a record of scalars is a value class (docs/ownership.md section 3, rule 1: `super`
// is `java.lang.Record` and every field is final). Nothing here calls the generated `equals`, `hashCode` or `toString`. The
// record's own `gen` hook is a static method of a record, which javac allows.
public final class OwnRecordValue {
    static Pair make(int a, int b) { return new Pair(a, b); }
    static Pair shift(Pair p, int d) { return new Pair(p.x() + d, p.y()); }
    static int sum(Pair p) { return p.x() + p.y(); }
}

record Pair(int x, int y) {
    static Pair gen(int seed) { return new Pair(seed + 2, seed * 7); }
}
