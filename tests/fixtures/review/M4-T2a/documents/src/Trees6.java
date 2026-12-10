package review2a6;

// M6-T4c reviewer step after the dry run: closed class trees (docs/ir-spec.md 2.6.1, docs/ownership.md 3.1 and 8) for goldens4.py's
// readings in review/M4-T2a, documents/Trees6.ir.json (achates extract --compiler javac --closure, the entries in Trees6.entries); the
// manifest is the product checker's of the run (run.sh). Not a fixture.

// A typed tree: TA a value variant, TB an owned one, so TN is an owned node. M6-T4e's reviewer step before round 1: TN declares an
// instance method (its `this` a node, judged by the same rules: docs/ownership.md 3.1, "The boundary (promise v4)") and a static one
// (a static declaring class names no class: section 8, item 7), and its constructor is an entry of its own (ir-spec 6.1's omitted
// delegation, presented as an entry: UNSUPPORTED_TYPE of the node).
sealed abstract class TN permits TB, TA { int one() { return 1; } static int two() { return 2; } }
final class TA extends TN { final int a; TA(int a) { this.a = a; } }
final class TB extends TN { int b; TB(int b) { this.b = b; } }

// An open tree by a node's field: FN declares k, so FA and FB (their chains through FN) are open, and FN.
sealed abstract class FN permits FA, FB { int k; }
final class FA extends FN { int a; FA(int a) { this.a = a; } }
final class FB extends FN { int b; FB(int b) { this.b = b; } }

// An open tree by a variant: GF has a float field, so GN and GM are open ("every variant of its tree"), though GA and GB, below GM,
// are types.
sealed abstract class GN permits GM, GF { }
sealed abstract class GM extends GN permits GA, GB { }
final class GA extends GM { int a; GA(int a) { this.a = a; } }
final class GB extends GM { int b; GB(int b) { this.b = b; } }
final class GF extends GN { float f; GF(float f) { this.f = f; } }

// M6-T4e's reviewer step before round 1: node-typed fields (docs/ownership.md 3.1 under promise v4: "A node-typed field is judged in
// the same least fixed point as the other class-typed fields: it is supported when that node is supported. A cycle through a node and
// its variants remains open, including a cycle between trees"): a final class holding the typed node TN (NH, owned), a variant holding
// another tree's node (HA of HN, so HN typed), and two trees whose variants hold each other's node (CA of CN, DA of DN: both open;
// CB and DB, whose chains declare no field, keep their structures).
final class NH { TN n; NH(TN n) { this.n = n; } }
sealed abstract class HN permits HA { }
final class HA extends HN { TN t; HA(TN t) { this.t = t; } }
sealed abstract class CN permits CA, CB { }
final class CA extends CN { DN d; CA(DN d) { this.d = d; } }
final class CB extends CN { int b; CB(int b) { this.b = b; } }
sealed abstract class DN permits DA, DB { }
final class DA extends DN { CN c; DA(CN c) { this.c = c; } }
final class DB extends DN { int b; DB(int b) { this.b = b; } }

// M6-T4e's reviewer step after the dry run: a node with one variant, whose abstract method the variant implements, so class-hierarchy
// analysis selects the variant's method for a node receiver (ir-spec 6.1, L34): the receiver flows from the node into the variant
// method's `this`, an ordinary unequal-class flow (docs/ownership.md 3.1, "Flow and narrowing"; section 3, "Class flow").
sealed abstract class ON permits OA { abstract int f(); }
final class OA extends ON { int v; OA(int v) { this.v = v; } int f() { return v + 1; } }

public final class Trees6 {
    // a node local by injection, no test or narrowing: no closed_world before M6-T4e ("A plain injection or node local alone adds no
    // further trigger"); since M6-T4e it lists closed_world ("A plain injection into a node local therefore lists it too", ownership 8)
    static int inject(int k) { TN n = k > 0 ? new TA(k) : new TB(k); return k; }
    // a test: closed_world (M6-T4c's match trigger; since M6-T4e the node that the local names)
    static int test(int k) { TN n = k > 0 ? new TA(k) : new TB(k); return n instanceof TA ? 1 : 0; }
    // the trigger through a callee
    static int callsTest(int k) { return test(k) + 1; }
    // a pattern binding on one allocation: its cast keeps the variant's class (L36: no narrowing), the test lists closed_world
    static int narrow(int k) { TN n = new TB(k); if (n instanceof TB b) { return b.b; } return 0; }
    // a narrowing of a node local (a join of two allocations): the field read through it is a use of two paths
    static int narrowJoin(int k) { TN n = k > 0 ? new TA(k) : new TB(k); if (n instanceof TB b) { return b.b; } return 0; }
    // a variant parameter: a type at parameters (3.1)
    static int variantParam(TA a) { return a.a; }
    // a node parameter: refused by the first boundary rule (KS7) before M6-T4e; since M6-T4e a type at parameters, closed_world (a node named)
    static int nodeParam(TN n) { return 0; }
    // M6-T4e's reviewer step before round 1: a node result; a node-typed field reached from a parameter (closed_world by the field, the
    // method naming no node itself) and from a variant's field; a node's own method on a variant receiver (the one selected target, its
    // `this` a node: closed_world through the callee); a node's static method (no class named, no closed_world); the open trees of the
    // cycle at a parameter, and their variants that keep their structures
    static TN nodeResult(int k) { return k > 0 ? new TA(k) : new TB(k); }
    static int nodeField(NH h) { return 1; }
    static int variantNodeField(HA a) { return 1; }
    static int nodeMethod(TA a) { return a.one(); }
    static int nodeStatic() { return TN.two(); }
    // M6-T4e's reviewer step after the dry run: the one target selected for a node receiver is a variant's method: UNSUPPORTED_TYPE of the
    // variant at the call's line
    static int nodeCallsVariant(ON o) { return o.f(); }
    static int cycleNode(CN c) { return 0; }
    static int cycleVariant(CB b, DB d) { return b.b + d.b; }
    // the open trees: a variant below a node with a field and that node as a local (a join: L36 types a local by its values, so one
    // allocation keeps its variant's type), a variant of a tree with an open variant, and an intermediate node of that tree as a local
    static int fieldVariant(FA a) { return a.a; }
    static int fieldNode(int k) { FN n = k > 0 ? new FA(k) : new FB(k); return k; }
    static int openTreeVariant(GA a) { return a.a; }
    static int openTreeMiddle(int k) { GM m = k > 0 ? new GA(k) : new GB(k); return k; }
}
