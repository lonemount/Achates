// achates-fixture
// source: jvm-spec
// feature: StaticClinitAssert
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: sum(I)I
// method: at(I)I

package spec;

// A class with an `assert` statement gets a synthetic `static final boolean $assertionsDisabled`, which its `<clinit>` sets from
// `Class.desiredAssertionStatus()`: an `ldc` of a class and an `invokevirtual`, both outside the closed list of docs/ir-spec.md
// L38.3. The initializer is out of form, so the reads of the table in `sum` and `at` (which hold no assert of their own) are
// `CLINIT_SIDE_EFFECT`. `checked` is the method with the assert; it is not judged here (it also builds an `AssertionError`).
// Kotlin has no twin: its `assert` is a call of the library (`kotlin._Assertions`), with no field in the class.
public final class StaticClinitAssert {
    static final int[] TABLE = {2, 4, 6, 8};

    static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += TABLE[i];
        }
        return s;
    }

    static int at(int i) {
        return TABLE[i];
    }

    static int checked(int i) {
        assert i >= 0;
        return TABLE[i];
    }
}
