package ex;

/**
 * Builder-owned JVM programs for the corpus harness's allocation option (M7-T7); module tests, not verdict fixtures. A class with no
 * {@code gen(int)} hook and no no-argument constructor, as a library's often is. Their constructors throw, so a run that completes shows that none ran.
 */
public class Ctorless {
  /** How many times a constructor of {@link Bare} or {@link Plain} has run; the option must leave {@code Bare}'s at 0. */
  public static int constructed;

  public static final class Bare {
    public int x;
    public int[] data;
    public Bare(int x, int[] data) {
      constructed++;
      throw new IllegalStateException("a constructor of Bare ran");
    }
    public int sum() {
      int s = x;
      for (int d : data) s += d;
      return s;
    }
  }

  /** A no-argument constructor exists, so it runs even under the option. */
  public static final class Plain {
    public int x;
    public Plain() { constructed++; }
  }

  /** A field of a class with no constructor to run: the option reaches objects inside objects. */
  public static final class Outer {
    public Bare inner;
    public int tag;
    public Outer(Bare inner) { throw new IllegalStateException("a constructor of Outer ran"); }
  }

  /** Its static initialiser fails, as a kotlinc lambda class's did in the harness JVM (`GeometryKt$splitRings$1`): a failure under the option too. */
  public static final class BadInit {
    public int x;
    static final int WHY = Integer.parseInt("not a number");
    public BadInit(int x) { this.x = x; }
  }

  public static int sum(Bare bare) { return bare.sum(); }
  public static int tag(Outer outer) { return outer.tag + outer.inner.x; }
}
