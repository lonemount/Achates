// achates-fixture
// source: jvm-spec
// feature: CallInstance
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: tick
// method: viaNew
// method: total
// method: scale
// method: wipe
// method: selfPlus
// method: Counter#<init>(I)V
// method: Counter#add(I)V
// method: Counter#get()I
// method: Counter#scaled(J)J
// method: Counter#sumInto([I)I
// method: Counter#reset()V
// method: Counter#plus(Lspec/Counter;)I
// method: Counter#addTwice(I)I

package spec;

// `invokevirtual` on a final class (JVMS 6.5 `invokevirtual`; docs/ir-spec.md L34): the class that the instruction names has no
// subclass, so the call runs the method it names and the lifter writes `dispatch: exact` (no `closed_world`). The receiver is a
// parameter (`tick`, `total`, `scale`, `wipe`, `selfPlus`), or an object that the method made (`viaNew`). The methods read and write
// `this`, take an array (`sumInto`), a `long` (`scaled`) and another object of the class (`plus`), and `addTwice` calls two of them
// on `this`. `selfPlus` passes one object as the receiver and as the argument: `plus` only reads, so the call is accepted
// (docs/ownership.md section 5.1, rule 3).
public final class CallInstance {
    static int tick(Counter c, int d) {
        c.add(d);
        c.add(d + 1);
        return c.get();
    }
    static int viaNew(int d) {
        Counter c = new Counter(d);
        c.add(1);
        return c.get();
    }
    static int total(Counter c, int[] a) { return c.sumInto(a); }
    static long scale(Counter c, long k) { return c.scaled(k); }
    static void wipe(Counter c) { c.reset(); }
    static int selfPlus(Counter c) { return c.plus(c); }
}

final class Counter {
    int total;
    long wide;

    Counter(int start) { total = start; }

    void add(int d) { total += d; }

    int get() { return total; }

    long scaled(long k) {
        wide += k * total;
        return wide;
    }

    int sumInto(int[] a) {
        for (int i = 0; i < a.length; i++) { total += a[i]; }
        return total;
    }

    void reset() {
        total = 0;
        wide = 0L;
    }

    int plus(Counter o) { return total + o.total; }

    int addTwice(int d) {
        add(d);
        add(d);
        return get();
    }

    static Counter gen(int seed) { return new Counter(seed * 5 - 7); }
}
