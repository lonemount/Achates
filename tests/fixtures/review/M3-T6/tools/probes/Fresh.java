// review probe of tests/fixtures/review/M3-T6: not a fixture here; run.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-M3-T6
// feature: Fresh
// compilers: javac, ecj
// milestone: M3
// verdict: REJECT
// evidence: monitor
// covers: rule:params-borrowed
// method: keep([I)V
// reason: ALIAS_STORE
// witness: FreshDriver#one
// method: keep2([I)V
// reason: ALIAS_STORE
// witness: FreshDriver#two

package probe;

// Two parts, two witnesses, one class with static state (docs/fixture-format.md 6.3: a fresh loader per run). Each witness asserts
// that the other's run left nothing behind, then stores its argument in a static of the method's class (check 2).
public final class Fresh {
    static int count;
    static int[] cache;
    static void keep(int[] a) { count++; cache = a; }
    static void keep2(int[] a) { count++; cache = a; }
}
final class FreshDriver {
    static void one() { if (Fresh.count != 0) throw new AssertionError("static state survived from another run: " + Fresh.count); Fresh.keep(new int[1]); }
    static void two() { if (Fresh.count != 0) throw new AssertionError("static state survived from another run: " + Fresh.count); Fresh.keep2(new int[1]); }
}
