// achates-fixture
// source: jvm-spec
// feature: CtorWritesTwoParams
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: Sink#<init>([ILspec/Cell;I)V
// method: Sink#<init>([ILspec/Cell;)V
// method: build

package spec;

// A constructor that writes an array parameter and an object parameter, and a second constructor that chains to it with `this(...)`
// and writes both parameters again. A parameter is borrowed: it may be written in place, and it is a root of the constructor like in
// any method (docs/ownership.md section 2, `params-borrowed`); the receiver is the object being built and is no parameter, so the
// constructor's `writes` lists `out` and `c`. The updated parameters are compared with the JVM's exactly as for a method
// (docs/fixture-format.md 9.1; docs/promise/same-behavior.md 3.4). `this(out, c, 7)` passes the two parameters on, each to one
// parameter of the callee, and the callee's writes reach the caller's parameters through the call (docs/ownership.md 5.1). The arrays
// are shorter than the indexes for some inputs, so the write that throws, after other writes, is part of the comparison.
// `build` calls both constructors, so the same code is also seen as a call: it returns what the objects hold and the parameters'
// final state matters to the caller's reads.
public final class CtorWritesTwoParams {
    static int build(int[] out, Cell c, int k) {
        Sink a = new Sink(out, c, k);
        Sink b = new Sink(out, c);
        return a.count * 31 + b.count + out[0] + c.v + c.w[0];
    }
}

final class Cell {
    int v;
    int[] w = new int[2];
}

final class Sink {
    int[] log;
    int count;

    Sink(int[] out, Cell c, int k) {
        out[0] = k;
        c.v = k + out.length;
        c.w[0] = k - 1;
        this.log = new int[3];
        this.count = k;
    }

    Sink(int[] out, Cell c) {
        this(out, c, 7);
        out[1] = c.v;
        c.w[1] = out[0];
    }
}
