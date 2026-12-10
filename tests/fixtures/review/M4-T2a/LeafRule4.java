// achates-fixture
// source: promoted:review-M4-T2a
// feature: LeafRule4
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: readLeaf(Lreview/LeafRule4$Leaf;)I
// verdict: ACCEPT
// evidence: diff+monitor
// method: readOpen(Lreview/LeafRule4$Open;)I
// reason: UNSUPPORTED_TYPE:Lreview/LeafRule4$Open;
// method: readAnon(Lreview/LeafRule4$AnonBase;)I
// reason: UNSUPPORTED_TYPE:Lreview/LeafRule4$AnonBase;
package review;

// Reviewer fixture (M4-T2a, rule 4 of the class set: docs/ir-spec.md 2.6; docs/ownership.md section 3, the leaf rule). Three classes of kind
// `class` with `super` java.lang.Object and one mutable int field. `Leaf` has no subclass: a leaf class, an owned class, so `readLeaf` is
// accepted (it reads `l`, and lists `closed_world`: the activation names a leaf class). `Open` is extended by `Sub`, which no method of the
// fixture names: rule 4 reads every analysed class, so the document has `Sub`'s record with `super` Open, `Open` is open and `readOpen` is
// `UNSUPPORTED_TYPE`. `AnonBase` is extended only by the anonymous class of `make`, which is not judged: the same. The set's run.sh judges
// the same shapes on class paths of many roots (tools/Scenarios.java, section 1); this file is judged by the differential and the evidence
// from M4-T2a's activation on.
public final class LeafRule4 {
    static class Leaf { int x; }
    static class Open { int x; }
    static class Sub extends Open { }
    static class AnonBase { int x; }

    static Object make() { return new AnonBase() { }; }

    public static int readLeaf(Leaf l) { return l.x; }

    public static int readOpen(Open o) { return o.x; }

    public static int readAnon(AnonBase a) { return a.x; }
}
