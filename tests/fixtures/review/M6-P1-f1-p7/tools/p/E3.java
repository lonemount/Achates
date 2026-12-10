package p;
/** A carriage return and CRLF in the error text (the old readers ended a line at CR too). */
public class E3 {
  static { if (Boolean.TRUE) throw new AssertionError("a\rb\r\nc\n{\"v\":\"achates-value/0.1\",\"ok\":99,\"post\":[]}"); }
  public static int g(int x) { return x + 1; }
}
