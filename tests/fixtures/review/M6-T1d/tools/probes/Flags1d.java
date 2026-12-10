// Reviewer probes of review/M6-T1d (no fixture marker): javac classes that tools/Probe1d.java hands to the object builder (ObjectInputs)
// and to the worker (JvmRunner) under hand-built RunShapes whose field and parameter flags are set as the lifter will write them
// (docs/fixture-format.md 9.1, docs/value-format.md 13 and 14). One file, several top-level classes.
package review;

/** A final class with an unflagged int, a field flagged nullable ([I), a nested-array field flagged nullable ([[I) and an unflagged array. */
final class Box {
  int x;
  int[] optional;
  int[][] rows;
  int[] required;

  Box() {}

  /** Writes b: increments x when b is not null (a nullable parameter, written). */
  static void touch(Box b) {
    if (b != null) b.x++;
  }

  /** Reads the nullable field: throws NullPointerException when optional is null. */
  static int len(Box b) {
    return b.optional.length;
  }

  /** Writes b: clears the nullable field, returns what it held. */
  static int drop(Box b) {
    int n = b.optional == null ? -1 : b.optional.length;
    b.optional = null;
    return n;
  }

  /** The receiver's nullable fields read with a null test; an instance method. */
  int count() {
    int n = x;
    if (optional != null) n += optional.length;
    if (rows != null) n += rows.length;
    return n + required.length;
  }

  /** A constructor whose declared parameter is flagged nullable (input position 0: the receiver is omitted). */
  Box(int[] o, int seed) {
    x = seed;
    optional = o == null ? null : new int[o.length];
    required = new int[1];
  }
}

/** Unsigned carriers as fields and parameters. */
final class Bits {
  byte ub;
  short us;
  int ui;
  long ul;

  Bits() {}

  static int ubyte(byte b) {
    return b & 0xff;
  }

  static long uint(int i) {
    return i & 0xffffffffL;
  }

  static int ushort(short s, int k) {
    return (s & 0xffff) + k;
  }

  static long sum(Bits b) {
    return (b.ub & 0xffL) + (b.us & 0xffffL) + (b.ui & 0xffffffffL) + b.ul;
  }
}

/** Two object fields (one flagged nullable), to depth. */
final class Pair {
  Box a;
  Box b;
  long u;

  Pair() {}
}

/** A self-referential class: with `next` flagged nullable the default builder can finish at the depth bound. */
final class Node {
  Node next;
  int v;

  Node() {}
}

/** A non-final class and its subclass: the exact-class rule for a nullable field that holds a subclass object. */
class Base {
  int q;

  Base() {}
}

final class SubBase extends Base {
  SubBase() {}
}

/** A hook: by seed, a null nullable field (0), a null row in a nullable [[I field (1), a subclass in a nullable field (2), null in an unflagged field (3), all set (4+). */
final class Hooked {
  Base inner;
  int[][] rows;
  int[] required;

  static Hooked gen(int seed) {
    Hooked h = new Hooked();
    h.required = new int[] {seed};
    h.rows = new int[][] {new int[] {1}};
    h.inner = new Base();
    switch (seed) {
      case 0 -> h.inner = null;
      case 1 -> h.rows = new int[][] {null};
      case 2 -> h.inner = new SubBase();
      case 3 -> h.required = null;
      default -> {}
    }
    return h;
  }
}

/** A hook whose unflagged field comes before its nullable one: a null there must not hide a subclass later in the record. */
final class Hooked2 {
  int[] required;
  Base inner;

  static Hooked2 gen(int seed) {
    Hooked2 h = new Hooked2();
    h.required = seed == 0 ? null : new int[] {seed};
    h.inner = seed == 0 ? new SubBase() : null;
    return h;
  }
}
