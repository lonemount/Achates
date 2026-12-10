package p;
/** C18's accepted shape: an initializer that calls the class whose name, as C's class file spells it, holds a newline. */
public class C {
  static { Gone.touch(); }
  public static int f(int x) { return x + 1; }
}
