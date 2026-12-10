package c;
// A: a sibling variant holds the node (a cycle through a node and its variants).
abstract sealed class RA permits NA, XA {}
abstract sealed class NA extends RA permits VA {}
final class VA extends NA { final int x; VA(int x) { this.x = x; } }
final class XA extends RA { final NA n; XA(NA n) { this.n = n; } }
final class HA { final NA n; HA(NA n) { this.n = n; } }
// B: an owned sibling variant; the node below has only value variants.
abstract sealed class RB permits NB, XB {}
abstract sealed class NB extends RB permits VB {}
final class VB extends NB { final int x; VB(int x) { this.x = x; } }
final class XB extends RB { int[] a; XB(int[] a) { this.a = a; } }
final class HB { final NB n; HB(NB n) { this.n = n; } }
final class OB { NB n; OB(NB n) { this.n = n; } }
// C: the root declares a field.
abstract sealed class RC permits NC, YC { final int k; RC(int k) { this.k = k; } }
abstract sealed class NC extends RC permits VC { NC(int k) { super(k); } }
final class VC extends NC { final int x; VC(int x) { super(0); this.x = x; } }
final class YC extends RC { YC() { super(1); } }
final class HC { final NC n; HC(NC n) { this.n = n; } }
// D: three levels; the open variant hangs off the root.
abstract sealed class RD permits ND1, YD {}
abstract sealed class ND1 extends RD permits ND2 {}
abstract sealed class ND2 extends ND1 permits VD {}
final class VD extends ND2 { final int x; VD(int x) { this.x = x; } }
final class YD extends RD { final double d; YD(double d) { this.d = d; } }
final class HD { final ND2 n; HD(ND2 n) { this.n = n; } }
public class M {
  static int tagNA(NA a) { return a instanceof VA ? 1 : 0; }
  static int getHA(HA h) { return h.n instanceof VA ? 1 : 0; }
  static int xVA(VA v) { return v.x; }
  static int tagNB(NB a) { return a instanceof VB ? 1 : 0; }
  static int getHB(HB h) { return h.n instanceof VB ? 1 : 0; }
  static HB idHB(HB h) { return h; }
  static int getOB(OB o) { return o.n instanceof VB ? 1 : 0; }
  static int tagNC(NC a) { return a instanceof VC ? 1 : 0; }
  static int getHC(HC h) { return h.n instanceof VC ? 1 : 0; }
  static int tagND(ND2 a) { return a instanceof VD ? 1 : 0; }
  static int getHD(HD h) { return h.n instanceof VD ? 1 : 0; }
}
