// achates-fixture
// source: jvm-spec
// feature: StaticClinitNullConst
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: okAt(I)I
// method: noneAt(I)I
// method: noneLength()I

package spec;

// docs/ir-spec.md L38.3: `aconst_null` is outside the closed list of an initializer, so `static final int[] NONE = null;` is not in
// the form: the field is refused with CLINIT_SIDE_EFFECT at its reads, not with NULL_ELEMENTS (a field that no initializer assigns,
// and so holds the default null, is that: StaticNullTop). javac and ECJ both write `aconst_null` then `putstatic` for it. `OK`
// is a table of the same class that the initializer fills in the form, but a failure of the grammar is a failure of D's one
// initializer, which refuses every field of D, so `okAt` is refused too (L38.3: "a failure of any grammar clause ... is
// CLINIT_SIDE_EFFECT at reads of D's constants").
public final class StaticClinitNullConst {
    static final int[] NONE = null;
    static final int[] OK = {1, 2, 3};

    static int okAt(int i) {
        return OK[i];
    }

    static int noneAt(int i) {
        return NONE[i];
    }

    static int noneLength() {
        return NONE.length;
    }
}
