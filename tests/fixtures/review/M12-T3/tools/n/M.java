package n;
abstract sealed class R permits N, X {}
abstract sealed class N extends R permits V {}
final class V extends N { final int x; V(int x) { this.x = x; } }
final class X extends R { final float f; X(float f) { this.f = f; } }
final class H { final N n; H(N n) { this.n = n; } }
abstract sealed class R2 permits N2, Y {}
abstract sealed class N2 extends R2 permits V2 {}
final class V2 extends N2 { final int x; V2(int x) { this.x = x; } }
final class Y extends R2 { final int y; Y(int y) { this.y = y; } }
final class H2 { final N2 n; H2(N2 n) { this.n = n; } }
public class M {
  static int tagN(N a) { return a instanceof V ? 1 : 0; }
  static int getH(H h) { return h.n instanceof V ? 1 : 0; }
  static H idH(H h) { return h; }
  static int tagN2(N2 a) { return a instanceof V2 ? 1 : 0; }
  static int getH2(H2 h) { return h.n instanceof V2 ? 1 : 0; }
  static H2 idH2(H2 h) { return h; }
}
