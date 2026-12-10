package rg;

/** A null field first, an anonymous subclass of GLeaf in the next: the class check goes on past the null, so a fixture error, not a skip. */
public final class GNullThenAnon {
    GLeaf a;
    GLeaf b;

    GNullThenAnon() {}

    static GNullThenAnon gen(int seed) {
        GNullThenAnon g = new GNullThenAnon();
        g.b = new GLeaf() {};
        return g;
    }
}
