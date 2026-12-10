package review3t4a7;

// M6-T4c reviewer step after the dry run: closed class trees (docs/ir-spec.md 2.6.1, docs/ownership.md 3.1) for check 11 of
// review/M3-T4a, documents/m6t/Trees.ir.json (achates extract --compiler javac --closure, the entries in Trees.entries). Not a fixture.

// 1. A node whose name comes before its variants', and a list against the names' order: "This traversal order, not alphabetical
//    record order, numbers the variants"; the search visits the variants from the node, Zq2 before Zq1.
sealed abstract class AaNode permits Zq2, Zq1 { }
final class Zq2 extends AaNode { final int b; Zq2(int b) { this.b = b; } }
final class Zq1 extends AaNode { int a; Zq1(int a) { this.a = a; } }

// 2. An intermediate node: NestR's list is [NestM, NestB], NestM's is [NestC, NestA]. NestR's cases are NestC, NestA, NestB (the
//    traversal, flattening NestM); NestM has its own inductive over NestC, NestA.
sealed abstract class NestR permits NestM, NestB { }
sealed abstract class NestM extends NestR permits NestC, NestA { }
final class NestB extends NestR { int b; NestB(int b) { this.b = b; } }
final class NestC extends NestM { final long c; NestC(long c) { this.c = c; } }
final class NestA extends NestM { final int a; NestA(int a) { this.a = a; } }

// 3. A variant with a field of a final class and one with a field of another tree's variant: the structures of the field types come
//    before the variant's, and a final class holding a variant (Hold) after it.
final class Pt { int x; Pt(int x) { this.x = x; } }
sealed abstract class Fv permits FvB, FvA { }
final class FvB extends Fv { Pt p; FvB(Pt p) { this.p = p; } }
final class FvA extends Fv { Zq1 z; FvA(Zq1 z) { this.z = z; } }
final class Hold { NestA n; Hold(NestA n) { this.n = n; } }

// 4. An open tree, by a variant: OpB has a float field, so OaNode is open (no inductive); OpC and OpA keep their structures.
//    OaNode's name comes before its variants', its list is [OpC, OpB, OpA].
sealed abstract class OaNode permits OpC, OpB, OpA { }
final class OpC extends OaNode { int c; OpC(int c) { this.c = c; } }
final class OpB extends OaNode { float f; OpB(float f) { this.f = f; } }
final class OpA extends OaNode { int a; OpA(int a) { this.a = a; } }

// 5. An open tree, by a node's field: FdM declares k, so FdW below it is open and FaR, FdM are open; FdX and FdV (their chains
//    FdX, FaR and FdV, FaR have no field) keep their structures. FaR's name comes before its classes', its list is [FdX, FdM, FdV].
sealed abstract class FaR permits FdX, FdM, FdV { }
sealed abstract class FdM extends FaR permits FdW { int k; }
final class FdW extends FdM { int w; FdW(int w) { this.w = w; } }
final class FdX extends FaR { int x; FdX(int x) { this.x = x; } }
final class FdV extends FaR { int v; FdV(int v) { this.v = v; } }

// 6. "every variant of its tree": SbF, beside the intermediate node SbM and not below it, has a float field, so SbR and SbM are both
//    open, though every variant below SbM (SbA) is a type and keeps its structure.
sealed abstract class SbR permits SbM, SbF { }
sealed abstract class SbM extends SbR permits SbA { }
final class SbA extends SbM { int a; SbA(int a) { this.a = a; } }
final class SbF extends SbR { float f; SbF(float f) { this.f = f; } }

// 7. M6-T4e reviewer step before round 1 (docs/ownership.md 3.1 under promise v4: "A node-typed field is judged in the same least fixed
//    point as the other class-typed fields: it is supported when that node is supported. A cycle through a node and its variants remains
//    open, including a cycle between trees"): a final class holding a typed node (NHold, owned through AaNode's owned Zq1); a variant
//    with a field of another tree's node (GvA of Gv holds a NestM, whose variants are values: GvA a value class, Gv typed); two trees
//    whose variants hold each other's node (CyA of CyR, CzA of CzR: a cycle between trees, so both trees are open, and CyB, CzB, whose
//    chains declare no field, keep their structures); a variant holding its own tree's node (RcA of RcR: the recursive tree, open).
final class NHold { AaNode n; NHold(AaNode n) { this.n = n; } }
sealed abstract class Gv permits GvA, GvB { }
final class GvA extends Gv { final NestM m; GvA(NestM m) { this.m = m; } }
final class GvB extends Gv { final int b; GvB(int b) { this.b = b; } }
sealed abstract class CyR permits CyA, CyB { }
final class CyA extends CyR { CzR z; CyA(CzR z) { this.z = z; } }
final class CyB extends CyR { int b; CyB(int b) { this.b = b; } }
sealed abstract class CzR permits CzA, CzB { }
final class CzA extends CzR { CyR y; CzA(CyR y) { this.y = y; } }
final class CzB extends CzR { int b; CzB(int b) { this.b = b; } }
sealed abstract class RcR permits RcA, RcB { }
final class RcA extends RcR { RcR next; RcA(RcR next) { this.next = next; } }
final class RcB extends RcR { int b; RcB(int b) { this.b = b; } }

public final class Trees {
    static int zq(Zq1 a, Zq2 b) { return a.a + b.b; }
    static int nest(NestA a, NestB b, NestC c) { return a.a + b.b + (int) c.c; }
    static int fv(FvA a, FvB b) { return a.z.a + b.p.x; }
    static int hold(Hold h) { return h.n.a; }
    static int op(OpA a, OpC c) { return a.a + c.c; }
    static int fd(FdV v, FdX x) { return v.v + x.x; }
    static int sb(SbA a) { return a.a; }
    static Zq1 make(int k) { return new Zq1(k); }
    static int nhold(NHold h) { return 1; }
    static int gv(GvA a, GvB b) { return b.b; }
    static int cy(CyB b, CzB c) { return b.b + c.b; }
    static int rc(RcB b) { return b.b; }
}
