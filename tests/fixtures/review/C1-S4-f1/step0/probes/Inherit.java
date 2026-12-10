// review probe of tests/fixtures/review/C1-S4-f1/step0: not a fixture here; probe.sh puts the "// achates-fixture" marker on this line in a scratch root
// source: promoted:review-C1-S4-f1
// feature: Inherit
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models

package probe;

// Two call shapes the form must place. `viaBuf`: `b.add(x)` names the fixture class `probe/Buf` as its owner (javap), while the
// method that runs is `java.util.ArrayList.add`; the named owner is defined by the application loader, so the form opens no
// check (5) there. `each`: `l.forEach(...)` names `java/util/List` (the platform's), so the form opens a token, and the JDK call
// calls back into this class's `lambda$each$0`, a fixture method with a token of its own. The checker's verdict on both is the
// record wanted (the run prints it): a platform callee outside the admitted rows is `UNKNOWN_EXTERNAL`, so neither shape reaches
// a `monitor` witness.
public final class Inherit {
    static void viaBuf(Buf b, int[] x) { b.add(x); }

    static void each(java.util.List<int[]> l) { l.forEach(x -> x[0]++); }
}

final class Buf extends java.util.ArrayList<int[]> {
    private static final long serialVersionUID = 1L;
}
