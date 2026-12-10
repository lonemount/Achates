package rv;

/** A leaf class whose only field is a final int: a value class. */
public class Imm {
    final int v;

    Imm() { v = 0; }
    Imm(int v) { this.v = v; }
}
