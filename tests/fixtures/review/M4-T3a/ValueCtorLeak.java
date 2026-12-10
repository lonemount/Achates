// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueCtorLeak
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes, rule:field-nonnull
// method: id(Lreview/Pt;)Lreview/Pt;
// method: setPt(Lreview/Wrap;Lreview/Pt;)V
// method: readAfter(Lreview/Wrap;I)I
// method: Pt#<init>(ILreview/Wrap;J)V
// method: Pt#<init>(ILreview/Wrap;)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(ILreview/Wrap;I)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(ILreview/Wrap;[I)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: readBack(Lreview/Wrap;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(ILreview/Wrap;)V
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 1, the finding: question 3 of the request, docs/ownership.md sections 3, 4 "Definite
// assignment" and 12 "A value class is copied, never moved"). `Pt` is a value class (final, one final int field) and `Wrap`
// an owned class with a field of type `Pt`. The text copies a value-class object wherever it is stored, passed or returned
// (section 2, "the copy"; section 5.1 rule 6; section 6 `type-classes`), because "it is built by its constructor and never
// written afterwards" (section 3). But the constructor of `Pt` can let `this` out before it has written its fields, and
// write them afterwards: the JVM then writes the object that the caller already holds, and the model wrote a copy that
// stays at 0. Three leaks, each compiled by javac and ECJ as written (the JVM allows `this` anywhere once `Object.<init>`
// has run; javac's definite assignment only forbids a *read* of a blank final):
//   Pt(int, Wrap)        w.pt = this (the copy of section 5) before this.x = v
//   Pt(int, Wrap, int)   Pt q = id(this) (a value returned by a callee, a new root holding a copy) before this.x = v, then w.pt = q
//   Pt(int, Wrap, int[]) setPt(w, this) (a callee that stores the copy; `setPt` is example 13's accept) before this.x = v
// The text accepts all three (the `DA` of section 4 holds the fields of array or class type only, so rule 2 never fires
// for `Pt`, and the copy has no rule), with `writes: [w]`; on the JVM `w.pt.x` is `v` after the call, in the model 0.
// `readBack` shows it from a static method with no sharing at entry: the JVM returns `v`, the model 0. The verdict the
// pins give is the reviewer's reading of the rule that closes it: in a constructor of a value class the receiver may not
// leave (be stored, or passed to any call but as the receiver of `this(…)`) before every field is definitely assigned, and
// no field of the receiver is written after it left; `NULLABLE_FIELD`, the code of rule 2, whose reason is the same (the
// copy must not see a field that is not yet its value). The code is the builder's to name: the pins and this header
// follow it. `Pt(int, Wrap, long)` leaks after the one field is assigned (javac and ECJ never write a final field twice):
// the copy is the object, ACCEPT; `readAfter` reads through it. ValueCtorOther.asm has the shapes a compiler never
// writes, ValueInitLeak.kt the Kotlin form (an `init` block before the property's initializer).
public class ValueCtorLeak {
    static Pt id(Pt p) { return p; }                                   // ACCEPT: a value returned (returns: value)
    static void setPt(Wrap w, Pt p) { w.pt = p; }                      // ACCEPT: the copy of a value into a field; writes w
    static int readBack(Wrap w, int v) { Pt q = new Pt(v, w); return w.pt.x; }    // the text: ACCEPT, JVM v, model 0; the pin: UNKNOWN_EXTERNAL
    static int readAfter(Wrap w, int v) { Pt q = new Pt(v, w, 0L); return w.pt.x + q.x; }  // ACCEPT: 2 v on both sides
}

final class Pt {
    final int x;
    Pt(int v, Wrap w) { w.pt = this; this.x = v; }                              // REJECT: the receiver copied into a field before x is assigned
    Pt(int v, Wrap w, int z) { Pt q = ValueCtorLeak.id(this); this.x = v; w.pt = q; }   // REJECT: the receiver leaves through a call that returns it
    Pt(int v, Wrap w, int[] z) { ValueCtorLeak.setPt(w, this); this.x = v; }    // REJECT: the receiver leaves through a call that stores it
    Pt(int v, Wrap w, long z) { this.x = v; w.pt = this; }                      // ACCEPT: every field assigned before the receiver leaves
    static Pt gen(int seed) { return new Pt(seed, new Wrap(), 0L); }            // the input hook of docs/fixture-format.md 9.1
}

final class Wrap {
    Pt pt;
    int n;
    Wrap() { }                                                                  // the default builder of 9.1 fills pt by reflection; not judged
}
