// achates-fixture
// source: jvm-spec
// feature: NamesOverloadClass
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: size(Lspec/Box;)I
// method: size(Lspec/Cell;)I
// method: size(Lspec/Box;Lspec/Cell;)I
// method: size(Lspec/Cell;Lspec/Box;)I
// method: touch(Lspec/Box;)V
// method: touch(Lspec/Cell;)V
// method: make(I)Lspec/Box;
// method: make(II)Lspec/Cell;
// method: callAll
// method: Box#<init>()V
// method: Box#<init>(I)V
// method: Box#<init>(Lspec/Box;)V
// method: Box#<init>(Lspec/Cell;)V
// method: Box#add(I)I
// method: Box#add(Lspec/Cell;)I
// method: Box#add(J)J
// method: Cell#<init>(II)V

package spec;

// Overloads that differ in a class type, in the parameters and in the result: `size(Lspec/Box;)I`, `size(Lspec/Cell;)I` and two
// with both, `touch` on each, `make(I)` that returns a `Box` beside `make(II)` that returns a `Cell`; four constructors of `Box`,
// `<init>()V`, `<init>(I)V`, `<init>(Lspec/Box;)V` and `<init>(Lspec/Cell;)V`, which the document counts under one name, `new`
// (`new__V`, `new_I_V`, and a suffix that holds the class, `new_Lspec/Box;_V`, written between guillemets), and the instance
// methods `Box#add(I)I`, `Box#add(Lspec/Cell;)I` and `Box#add(J)J`. The suffix of `docs/naming.md`, "Names", "Overloads" spells a
// class by its descriptor, `Lp/A;`, so two classes in one position give two names. `callAll` calls the four `size` and the two
// `touch` on its two parameters: `touch(b)` writes only `b`, and `size(b, c)` only reads both, so no call has overlapping arguments.
public final class NamesOverloadClass {
    static int size(Box b) { return b.n; }
    static int size(Cell c) { return c.a + c.b; }
    static int size(Box b, Cell c) { return b.n * (c.a + c.b); }
    static int size(Cell c, Box b) { return b.n - c.a; }
    static void touch(Box b) { b.n += 1; }
    static void touch(Cell c) { c.a += 1; }
    static Box make(int n) { return new Box(n); }
    static Cell make(int a, int b) { return new Cell(a, b); }
    static int callAll(Box b, Cell c) {
        touch(b);
        touch(c);
        return size(b) + size(c) + size(b, c) + size(c, b);
    }
}

final class Box {
    int n;

    Box() { }

    Box(int n) { this.n = n; }

    Box(Box o) { this.n = o.n; }

    Box(Cell c) { this.n = c.a; }

    int add(int d) {
        n += d;
        return n;
    }

    int add(Cell c) {
        n += c.a;
        return n;
    }

    long add(long d) {
        n += (int) d;
        return n;
    }

    static Box gen(int seed) { return new Box(seed * 4 - 3); }
}

final class Cell {
    int a;
    int b;

    Cell(int a, int b) {
        this.a = a;
        this.b = b;
    }

    static Cell gen(int seed) { return new Cell(seed + 1, seed * 2); }
}
