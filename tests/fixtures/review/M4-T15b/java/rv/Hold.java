package rv;

/** An owned class that holds one of each: an owned Box, a value P, a leaf owned Cell, a leaf value Imm, a value Q and a value record R. */
public final class Hold {
    Box box;
    P p;
    Cell c;
    Imm i;
    Q q;
    R r;

    Hold() { box = new Box(); p = new P(); c = new Cell(); i = new Imm(); q = new Q(); r = new R(0, 0); }
}
