package review;

public class Outer {                                   // a sealed hierarchy nested in a class that is not part of it
  static sealed abstract class S permits S.A, S.B {
    private S() {}
    static final class A extends S { final int x; A(int x) { this.x = x; } }
    static final class B extends S {}
  }
  static int f(boolean c, int x) { S s = c ? new S.A(x) : new S.B(); return s instanceof S.A a ? a.x : -1; }
  public static void main(String[] a) { System.out.println(f(true, 5) + " " + f(false, 5)); }
}
