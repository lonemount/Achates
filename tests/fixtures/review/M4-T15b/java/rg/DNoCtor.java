package rg;

/** Neither a hook nor a constructor without parameters: a fixture error. */
public final class DNoCtor {
    int v;

    DNoCtor(int v) { this.v = v; }
}
