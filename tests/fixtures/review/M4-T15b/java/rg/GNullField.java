package rg;

/** A hook that leaves a field null for an even seed: those inputs are outside nonnull and skipped; odd seeds are inputs. */
public final class GNullField {
    GLeaf c;

    GNullField() {}

    static GNullField gen(int seed) {
        GNullField g = new GNullField();
        if (seed % 2 != 0) {
            g.c = new GLeaf();
            g.c.v = seed;
        }
        return g;
    }
}
