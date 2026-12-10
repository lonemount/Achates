package rg;

/** A hook that puts an object of an anonymous subclass of the leaf class GLeaf in a field: a fixture error. */
public final class GF {
    GLeaf leaf;

    GF() {}

    static GF gen(int seed) {
        GF f = new GF();
        f.leaf = new GLeaf() {};
        f.leaf.v = seed;
        return f;
    }
}
