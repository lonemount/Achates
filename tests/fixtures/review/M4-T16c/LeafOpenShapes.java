// achates-fixture
// source: promoted:review-M4-T16c
// feature: LeafOpenShapes
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// covers: rule:type-classes
// method: useExt(Lreview/Ext;)I
// reason: UNSUPPORTED_TYPE:Lreview/Ext;
// method: useExtSub(Lreview/ExtSub;)I
// reason: UNSUPPORTED_TYPE:Lreview/ExtSub;
// method: useTail(Lreview/Tail;)I
// reason: UNSUPPORTED_TYPE:Lreview/Tail;
// method: useMid(Lreview/Mid;)I
// reason: UNSUPPORTED_TYPE:Lreview/Mid;
// method: useAbs(Lreview/Abs;)I
// reason: UNSUPPORTED_TYPE:Lreview/Abs;
// method: useShape(Lreview/Shape;)I
// reason: UNSUPPORTED_TYPE:Lreview/Shape;
// method: useAnon(Lreview/Anon;)I
// reason: UNSUPPORTED_TYPE:Lreview/Anon;
// method: mkAnon()V
// method: useLoc(Lreview/Loc;)I
// reason: UNSUPPORTED_TYPE:Lreview/Loc;
// method: mkLoc()V
// method: useBase2(Lreview/Base2;)I
// reason: UNSUPPORTED_TYPE:Lreview/Base2;
// method: tickExt(Lreview/Ext;)I
// reason: UNSUPPORTED_TYPE:Lreview/Ext;
// method: Ext#<init>()V
// reason: UNSUPPORTED_TYPE:Lreview/Ext;
// method: Ext#get()I
// reason: UNSUPPORTED_TYPE:Lreview/Ext;
package review;

// Reviewer fixture (M4-T16c, round 1): the classes of kind `class` that look like leaf classes to the eye and are open by
// docs/ownership.md section 3, each as the type of a parameter. `Ext` is extended by a final class; `Tail` is extended by
// nothing, but its super is `Mid` (which is open too); `Abs` is abstract; `Shape` an interface; `Anon` is extended by the
// anonymous class LeafOpenShapes$1 that mkAnon makes (javac writes it with kind `class`, tools/Kinds.java), `Loc` by the
// local class LeafOpenShapes$1L2 that mkLoc makes, `Base2` by an abstract class: a record names each of the three as
// its super, whether or not any judged method names the subclass. `tickExt` is a call that class-hierarchy analysis
// resolves to Ext.get (ExtSub overrides nothing): the class is refused all the same (example 17, tickAcc). The reject is
// `UNSUPPORTED_TYPE` with the descriptor of the open class; mkAnon and mkLoc carry the subclass's descriptor.
class Ext { int v; int get() { return v; } }
final class ExtSub extends Ext { int d; }
class Mid { int v; }
class Tail extends Mid { int t; }
abstract class Abs { int v; }
interface Shape { int area(); }
class Anon { int v; }
class Loc { int v; }
class Base2 { int v; }
abstract class AbsSub extends Base2 { }

public class LeafOpenShapes {
    static int useExt(Ext e) { return e.v; }
    static int useExtSub(ExtSub e) { return e.d; }
    static int useTail(Tail t) { return t.t; }
    static int useMid(Mid m) { return m.v; }
    static int useAbs(Abs a) { return a.v; }
    static int useShape(Shape s) { return 0; }
    static int useAnon(Anon a) { return a.v; }
    static void mkAnon() { new Anon() { }; }
    static int useLoc(Loc l) { return l.v; }
    static void mkLoc() { class L2 extends Loc { } new L2(); }
    static int useBase2(Base2 b) { return b.v; }
    static int tickExt(Ext e) { return e.get(); }
}
