// achates-fixture
// source: promoted:review-M4-T3a
// feature: ValueLeaveRoutes
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull, rule:type-classes, rule:call-sites
// method: segAfter(Lreview/Hold;I)I
// method: holderAfter(Lreview/Hold;I)I
// method: peekLate(Lreview/Wrap;I)I
// method: Pt#peek()I
// method: Pt#<init>(Lreview/Hold;J)V
// method: Pt#<init>(Lreview/Hold;B)V
// method: Pt#<init>(Lreview/Wrap;Z)V
// method: Pt#<init>(Lreview/Wrap;IS)V
// method: Pt#<init>(Lreview/Wrap;II)V
// bound: n in 0..4
// method: Pt#<init>(Lreview/Wrap;JI)V
// method: Pt#<init>(Lreview/Wrap;I)V
// method: Pt#<init>(IS)V
// method: Seg#<init>(Lreview/Pt;Lreview/Pt;)V
// method: Pt#<init>(Lreview/Hold;I)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Hold;S)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Wrap;C)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Wrap;IB)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Pt#<init>(Lreview/Wrap;IC)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: segLeak(Lreview/Hold;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(Lreview/Hold;I)V
// evidence: none
// method: holderLeak(Lreview/Hold;I)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:review.Pt#<init>(Lreview/Hold;S)V
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 2; question 3 of the request as round 2 restated it: "look for a route by which the
// receiver leaves that L does not see"). docs/ownership.md section 4, "The receiver of a value class": the receiver of a
// constructor of a value class *leaves* at a copy of it into a slot of a value-class type and at any call that takes it, and
// after a leave no field of it may be written (rule 5, NULLABLE_FIELD, on every path). The routes that section 12 names for
// attack, each as a reject (a field written after it) beside the accept (the same route after the fields are written):
//   new Seg(this, this)          the receiver inside a value object that the constructor builds and then stores (a call: a leave)
//   Wrap t = new Wrap(); t.pt = this; ... h.w = t
//                                the receiver inside a fresh owned object that is moved afterwards (the copy: a leave)
//   this.peek()                  a call on the receiver whose callee only reads (section 12: a leave all the same, the cost)
//   Pt q = this; w.pt = q        the receiver through a copy of its binding
// and the control flow of L: a leave in one arm with the write in the other arm is an accept (no path has both), a leave
// in one arm with a write after the join is a reject (L joins by or), a loop whose body only leaks is an accept, and a
// leave after this(…) is an accept (nothing is written after it). javac's own rules shape the Java here: a blank final is
// assigned exactly once on every path, so a write after a leave is a write of the *other* field. The verdicts are the
// reviewer's reading of the text; the model is compared with the JVM on every accept.
public class ValueLeaveRoutes {
    static int segLeak(Hold h, int v)    { new Pt(h, v); return h.s.a.x; }                       // REJECT: its callee is rejected (JVM v, a model that copies at the leak 0)
    static int segAfter(Hold h, int v)   { new Pt(h, (long) v); return h.s.a.x + h.s.b.y; }     // ACCEPT: v + 1 on both sides
    static int holderLeak(Hold h, int v) { new Pt(h, (short) v); return h.w.pt.x; }              // REJECT: its callee is rejected
    static int holderAfter(Hold h, int v) { new Pt(h, (byte) v); return h.w.pt.x; }              // ACCEPT
    static int peekLate(Wrap w, int v)   { new Pt(w, v, (short) 0); return w.n; }                // ACCEPT: v
}

final class Pt {
    final int x;
    final int y;
    int peek() { return this.x; }                                                                // ACCEPT: reads this
    Pt(Hold h, int v)    { Seg s = new Seg(this, this); this.x = v; this.y = 1; h.s = s; }       // REJECT: a leave through new Seg(this, this), then writes
    Pt(Hold h, long v)   { this.x = (int) v; this.y = 1; Seg s = new Seg(this, this); h.s = s; } // ACCEPT, writes h: the same after the fields
    Pt(Hold h, short v)  { Wrap t = new Wrap(); t.pt = this; this.x = v; this.y = 1; h.w = t; } // REJECT: a copy into a fresh holder, then writes, then the holder is moved
    Pt(Hold h, byte v)   { Wrap t = new Wrap(); this.x = v; this.y = 1; t.pt = this; h.w = t; } // ACCEPT, writes h
    Pt(Wrap w, boolean c) { if (c) { this.x = 2; this.y = 0; w.pt = this; } else { this.x = 1; this.y = 0; } }  // ACCEPT, writes w: the leave in one arm, every write before it on its path
    Pt(Wrap w, char c)   { if (c != 0) { this.x = 2; w.pt = this; } else { this.x = 1; } this.y = 0; }         // REJECT: a leave in one arm, a write after the join (L joins by or)
    Pt(Wrap w, int v, short z) { this.x = v; this.y = v; int k = this.peek(); w.n = k; }         // ACCEPT, writes w: the call on this after the fields
    Pt(Wrap w, int v, byte z)  { this.x = v; int k = this.peek(); this.y = k; }                  // REJECT: a call on this (a leave, though peek only reads) before y is written
    Pt(Wrap w, int v, char z)  { Pt q = this; w.pt = q; this.x = v; this.y = 0; }                // REJECT: the receiver through a copy of its binding
    Pt(Wrap w, int v, int n)   { this.x = v; this.y = 0; for (int i = 0; i < n; i++) { w.pt = this; } }   // ACCEPT, writes w: a loop whose body only leaks
    Pt(Wrap w, long v, int z)  { this((int) v, (short) 0); w.pt = this; }                        // ACCEPT, writes w: a leave after this(…)
    Pt(int v, short z)         { this.x = v; this.y = v; }                                       // ACCEPT: no leave
    Pt(Wrap w, int v)          { this(v, (short) 0); }                                           // ACCEPT: the chain alone (w unused: in no list)
    static Pt gen(int seed) { return new Pt(seed, (short) 0); }                                  // the input hook of docs/fixture-format.md 9.1
}

final class Seg {
    final Pt a;
    final Pt b;
    Seg(Pt a, Pt b) { this.a = a; this.b = b; }                                                  // ACCEPT: two copies of values
    static Seg gen(int seed) { return new Seg(Pt.gen(seed), Pt.gen(seed + 1)); }
}

final class Wrap {
    Pt pt;
    int n;
    Wrap() { this.pt = new Pt(0, (short) 0); }                                                   // a callee of two constructors above (accepted: pt is assigned); the default builder of 9.1
}

final class Hold {
    Seg s;
    Wrap w;
    Hold() { }                                                                                   // not judged
}
