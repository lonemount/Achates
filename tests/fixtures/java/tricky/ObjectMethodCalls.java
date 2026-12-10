// achates-fixture
// source: tricky-source
// feature: ObjectMethodCalls
// compilers: javac, ecj
// milestone: M4
// method: len
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: at
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: put
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: push
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: total
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: pushPair
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: scaleAll
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: sumFrom
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch, tricky:recursion-bounded
// bound: i in -3..40
// method: addInto
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries
// method: addToCount
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries
// method: countOwn
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:call-sites, rule:summaries, rule:dispatch
// method: selfAdd
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: ObjectMethodCallsDriver#run
// covers: rule:call-sites
// method: raw
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: ObjectMethodCallsDriver#run
// covers: rule:params-borrowed
// method: viaRaw
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package tricky;

// Calls between the instance methods of one final class, which is an owned class: its field `w` is an array, so an object is in the
// footprint. A call of an instance method of a final class is `exact` (docs/ir-spec.md L34): the callee is the one method, the
// receiver `this` is the first argument, and the callee's summary names `this.w[*]` and `this.n` where it reads and writes. `len`
// and `at` read, `put` writes a cell, `push` calls `put` and then writes `pos`, `pushPair` calls `push` twice and `total`, and
// `scaleAll` calls `at` and `put` in a loop. `sumFrom` calls itself on the same receiver. `addInto` and `addToCount` take an array
// and write, respectively, the array (`a[*]`) and the field `count`; `countOwn` passes the object's own array to `addToCount`,
// which writes `this.count` and only reads `a[*]`: the argument `this.w` lies inside the receiver's tree, but the places that the
// callee writes (`.count`) and reads through the other argument (`.w[*]`) are different, so rule 3a does not fire and the call is
// accepted. The same call shape with `addInto`, which writes the array it was given and reads `this.w` (it adds into `a[i]` the cell
// `w[i]`), is `selfAdd`: `this.w` overlaps `this` where the callee writes through one and reads through the other (`ALIAS_ARGS`).
//
// `raw` returns the field (`ALIAS_RETURN`); `viaRaw` calls it, and a call of a method that the checker rejected has no model
// (`UNKNOWN_EXTERNAL`): the caller has no reason of its own. The witness shows the sharing on the JVM: a write through the array that
// `raw` returned is seen through the field. A generated object has an array of length 1 to 4 and every loop runs to its length.
public final class ObjectMethodCalls {
    int[] w;
    int pos;
    int count;

    ObjectMethodCalls() {
        this.w = new int[4];
        this.pos = 0;
        this.count = 0;
    }

    int len() { return w.length; }

    int at(int i) { return w[i]; }

    void put(int i, int v) { w[i] = v; }

    void push(int v) {
        put(pos, v);
        pos = pos + 1;
    }

    int total() {
        int s = 0;
        for (int i = 0; i < len(); i++) { s += at(i); }
        return s;
    }

    int pushPair(int a, int b) {
        push(a);
        push(b);
        return total();
    }

    void scaleAll(int k) {
        for (int i = 0; i < len(); i++) { put(i, at(i) * k); }
    }

    int sumFrom(int i) {
        if (i >= len()) return 0;
        return at(i) + sumFrom(i + 1);
    }

    void addInto(int[] a, int i) { a[i] += w[i]; }

    void addToCount(int[] a, int i) { count += a[i]; }

    int countOwn(int i) {
        addToCount(this.w, i);
        return count;
    }

    void selfAdd(int i) { addInto(this.w, i); }

    int[] raw() { return w; }

    int[] viaRaw() { return raw(); }

    static ObjectMethodCalls gen(int seed) {
        ObjectMethodCalls o = new ObjectMethodCalls();
        o.w = new int[1 + (seed & 3)];
        for (int i = 0; i < o.w.length; i++) { o.w[i] = seed * 3 + i; }
        o.pos = seed & 1;
        o.count = seed;
        return o;
    }
}

final class ObjectMethodCallsDriver {
    static void run() {
        ObjectMethodCalls o = new ObjectMethodCalls();
        o.w[1] = 4;
        o.selfAdd(1);
        if (o.w[1] != 8) { throw new IllegalStateException("selfAdd"); }
        int[] r = o.raw();
        r[2] = 9;
        if (o.w[2] != 9) { throw new IllegalStateException("not shared"); }
    }
}
