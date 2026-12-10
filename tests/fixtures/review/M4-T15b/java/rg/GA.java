package rg;

/** A leaf class whose hook returns an object of an anonymous subclass: a fixture error, never a run. */
public class GA {
    int v;

    static GA gen(int seed) {
        GA a = new GA() {};
        a.v = seed;
        return a;
    }
}
