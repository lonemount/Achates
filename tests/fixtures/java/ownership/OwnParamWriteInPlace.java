// achates-fixture
// source: ownership-rule
// feature: OwnParamWriteInPlace
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed
// method: setW
// method: setX
// method: get
// method: tab
// method: nested
// method: tabNested
// method: crossWrite

package ownership;

// The field form of `OwnParamWriteInPlace`/`OwnTabIJ`: a parameter's object, `this` included, is borrowed, so it may be read and
// written in place through any path (docs/ownership.md section 6 `params-borrowed`, section 11 example 10). `this.w[i] = v` writes
// an element of the array in `this.w`; `tab` copies an element value, not a reference (`tab[i] = tab[j]` through a field); `nested`
// and `tabNested` go through two fields (`c.b.w`); `crossWrite` reads one parameter's array and writes another's. No reference is
// stored or returned, so nothing is shared.
public final class OwnParamWriteInPlace {
    int x;
    int[] w;

    OwnParamWriteInPlace() { this.w = new int[4]; }

    void setW(int i, int v) { this.w[i] = v; }
    void setX(int v) { this.x = v; }
    int get(int i) { return this.w[i]; }
    void tab(int i, int j) { this.w[i] = this.w[j]; }
    static void nested(Cell c, int i, int v) { c.b.w[i] = v; }
    static void tabNested(Cell c, int i, int j) { c.b.w[i] = c.b.w[j]; }
    static void crossWrite(Box a, Box b, int i) { a.w[i] = b.w[i]; }
}

final class Box {
    int x;
    int[] w;
    Box() { this.w = new int[4]; }
}

final class Cell {
    Box b;
    Cell() { this.b = new Box(); }
}
