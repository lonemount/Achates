// achates-fixture
// source: promoted:review-M4-T3a
// feature: CtorFields
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:field-nonnull
// method: Box#helper()I
// method: Box#<init>(II)V
// bound: n in 0..4
// method: Box#<init>(B)V
// method: Box#<init>(I)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Box#<init>(J)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Box#<init>(Z)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: Box#<init>(CI)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// method: set(Lreview/Box;I)V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
package review;

// Reviewer fixture (M4-T3a, round 1; question 5 of the request): the three rules of docs/ownership.md section 4, "Definite
// assignment", and the store of a maybe-null value, each on its own, as example 14 has them, with the join of `DA` by
// intersection (`Box(char, int)` assigns `w` in one arm only). They are here so that the prototype's planted faults of
// the constructor (`noctorread`, `noctorexit`, `noleak`, `daunion`, `nofieldnull`) are each seen by a fixture that
// passes (run.sh, check 4); the verdicts are the text's.
public class CtorFields {
    static void set(Box b, int c) { int[] t = null; if (c > 0) t = new int[1]; b.w = t; }   // REJECT: a maybe-null value stored into a field
}

final class Box {
    int x;
    int[] w;
    int helper() { return this.w.length; }                       // ACCEPT: reads this
    Box(int x, int n) { this.x = x; this.w = new int[n]; }       // ACCEPT: w assigned before the return
    Box(int n) { int[] t = this.w; this.x = t.length; this.w = new int[n]; }   // REJECT: w read while not in DA (rule 1); t is used, so ECJ keeps the read
    Box(long n) { this.x = (int) n; }                            // REJECT: w not in DA at the return (rule 3)
    Box(boolean f) { int h = this.helper(); this.w = new int[1]; }   // REJECT: this passed while w is not in DA (rule 2)
    Box(byte f) { this.w = new int[1]; int h = this.helper(); }  // ACCEPT: every field assigned before the call
    Box(char c, int n) { if (c != 0) { this.w = new int[n]; } }  // REJECT: DA joins by intersection; w is unset on one path
    Box() { this.w = new int[1]; }                               // the default builder of docs/fixture-format.md 9.1; not judged
}
