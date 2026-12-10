package p;
/** P7a: the JVM writes two unified-log warnings to its standard output when a thread of 2^47 bytes of stack cannot start. */
public class W {
  public static int warn(int x) {
    try { new Thread(null, () -> {}, "w", 1L << 47).start(); } catch (Throwable t) { }
    return x + 1;
  }
}
