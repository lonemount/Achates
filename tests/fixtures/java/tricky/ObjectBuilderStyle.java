// achates-fixture
// source: tricky-source
// feature: ObjectBuilderStyle
// compilers: javac, ecj
// milestone: M4
// method: low
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: high
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: mark
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: range
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: width
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites
// method: build
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:type-classes
// method: snapshot
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:fresh-allocations, rule:call-sites
// method: run
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed, rule:call-sites, rule:fresh-allocations
// method: fluentLow
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjectBuilderStyleDriver#run
// covers: rule:params-borrowed
// method: fluentRange
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky;

// A builder written as methods that update fields and return `void`, and no method that returns the builder itself. The setters
// `low`, `high` and `mark` write a field or a cell of the object's own array; `range` calls the first two; `width` reads; `build`
// makes a new `Span` (a value class: two `final` int fields) from the fields and returns it, so the result is a fresh object that
// shares nothing with the builder; `snapshot` returns a fresh copy of the builder's array; `run` calls a setter, `mark`, `width`
// and reads the array in one method. All are accepted: each write goes to a field of `this` or a cell of its array, and each result
// is a scalar or a fresh object (docs/ownership.md 6, `params-borrowed` and `fresh-allocations`).
//
// The fluent form is the near miss. `fluentLow` sets the field and returns `this`: the result is the parameter itself, so it shares
// with an argument (`ALIAS_RETURN`; the witness writes through the result and reads the builder). `fluentRange` calls a fluent method
// and returns its result; it has no reason of its own, but its callee has no model (`UNKNOWN_EXTERNAL`). A generated builder has an
// array of length 1 to 4; `Span` is built only as a result.
public final class ObjectBuilderStyle {
    int lo;
    int hi;
    int[] marks;

    ObjectBuilderStyle() { this.marks = new int[4]; }

    void low(int v) { this.lo = v; }

    void high(int v) { this.hi = v; }

    void mark(int i, int v) { this.marks[i] = v; }

    void range(int a, int b) {
        low(a);
        high(b);
    }

    int width() { return hi - lo; }

    Span build() { return new Span(lo, hi); }

    int[] snapshot() {
        int[] c = new int[marks.length];
        for (int i = 0; i < marks.length; i++) { c[i] = marks[i]; }
        return c;
    }

    int run(int a, int b, int i, int v) {
        range(a, b);
        mark(i, v);
        return width() + marks[i];
    }

    ObjectBuilderStyle fluentLow(int v) {
        this.lo = v;
        return this;
    }

    ObjectBuilderStyle fluentRange(int a, int b) { return fluentLow(a); }

    static ObjectBuilderStyle gen(int seed) {
        ObjectBuilderStyle o = new ObjectBuilderStyle();
        o.marks = new int[1 + (seed & 3)];
        for (int i = 0; i < o.marks.length; i++) { o.marks[i] = seed + i; }
        o.lo = seed;
        o.hi = seed * 5;
        return o;
    }
}

final class Span {
    final int lo;
    final int hi;

    Span(int lo, int hi) {
        this.lo = lo;
        this.hi = hi;
    }
}

final class ObjectBuilderStyleDriver {
    static void run() {
        ObjectBuilderStyle b = new ObjectBuilderStyle();
        ObjectBuilderStyle r = b.fluentLow(3);
        r.lo = 11;
        if (b.lo != 11) { throw new IllegalStateException("not shared"); }
    }
}
