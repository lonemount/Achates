package p;
/** Round 16 F2 (P6a/b): an accepted initializer that throws an Error whose message holds two newlines. */
public class E2 {
  static { if (Boolean.TRUE) throw new AssertionError("first line\nsecond line\nthird line"); }
  public static int g(int x) { return x + 1; }
}
