// achates-fixture
// source: ownership-rule
// feature: OwnExternalUnknownTwo
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// evidence: none
// covers: rule:callee-models
// method: modInt
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I
// method: modLong
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(JJ)J
// method: modLongInt
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(JI)I
// method: maxOfMod
// reason: UNKNOWN_EXTERNAL:java.lang.Math#floorMod(II)I

package ownership;

// `Math.floorMod` in its three overloads of JDK 21. `Math` has six admitted rows (docs/ir-spec.md 7.2, E1: `abs`, `min` and `max`
// at `(I)I`/`(II)I` and `(J)J`/`(JJ)J`), but E2 compares the whole descriptor and the name, not the class: none of the three
// `floorMod` rows is one, so each call has no model and each method has `UNKNOWN_EXTERNAL` with its callee id. `maxOfMod` has a linked
// `Math.max` beside the unlinked `floorMod`: only the second is a reason.
public final class OwnExternalUnknownTwo {
    static int modInt(int a, int b) { return Math.floorMod(a, b); }

    static long modLong(long a, long b) { return Math.floorMod(a, b); }

    static int modLongInt(long a, int b) { return Math.floorMod(a, b); }

    static int maxOfMod(int a, int b) { return Math.max(a, Math.floorMod(a, b)); }
}
