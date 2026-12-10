// achates-fixture
// source: ownership-rule
// feature: OwnDispatchPrivate
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:dispatch
// method: run
// method: Cell#twice(I)I
// method: Cell#step(I)I

package ownership;

// A call of a private method: whatever class the receiver has, JVMS 5.4.6 selects the resolved method when it is private, so the
// call is `exact` (docs/ir-spec.md L34, step 2). `Cell` is final so that it is a type of the model (docs/ownership.md section 3); the
// private method is judged on its own as well (`Cell#step`), and `twice` calls it twice, once with a value that reads a field.
public final class OwnDispatchPrivate {
    static int run(Cell c, int x) { return c.twice(x); }
}

final class Cell {
    int base;
    int twice(int x) { return step(x) + step(x + base); }
    private int step(int y) { return y * 2; }
}
