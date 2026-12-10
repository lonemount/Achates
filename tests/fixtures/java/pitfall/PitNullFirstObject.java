// achates-fixture
// source: pitfall
// feature: PitNullFirstObject
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:identity
// method: nullFirst
// method: nullFirstNe
// method: localNull
// method: nullLast
// method: pick

package pitfall;

// `null == o` on an object. javac writes the constant first as `aconst_null; aload_0; if_acmpne` (`==`) and `if_acmpeq` (`!=`);
// ECJ writes `ifnonnull` and `ifnull` for the same source. The two spellings are one verdict: the instruction is the comparison
// with `null` of the other operand (docs/ir-spec.md L37: an operand that is a null entry makes `if_acmp<cond>` the `nullcmp` of the
// other, `isnull` for `eq`), so each method is accepted under both compilers. The objects are of a value class (`Pt`) and of an
// owned class (`Box`). `localNull` compares a local that holds only `null` with an object, the object counterpart of
// `PitNullFirstLocal.eqLocal`. `nullLast` is the same test with the constant last (`ifnonnull` under both compilers, since the
// branch skips the `1`), and `pick` uses the object after a `null`-first test, so the answer depends on the object. A parameter
// is never `null` under `nonnull(p)`, so the `null` arm is never run; the model keeps the test.
public final class PitNullFirstObject {
    static int nullFirst(Pt p) { return null == p ? 1 : 0; }

    static int nullFirstNe(Box b) { return null != b ? 1 : 0; }

    static int localNull(Box b) {
        Box t = null;
        return t == b ? 1 : 0;
    }

    static int nullLast(Pt p) { return p == null ? 1 : 0; }

    static int pick(Box b, int d) { return null == b ? d : b.x; }
}

final class Pt {
    final int x;
    final int y;
    Pt(int x, int y) { this.x = x; this.y = y; }
    static Pt gen(int seed) { return new Pt(seed, seed * 3); }
}

final class Box {
    int x;
    int[] w;
    Box(int x, int[] w) { this.x = x; this.w = w; }
    static Box gen(int seed) { return new Box(seed, new int[seed & 3]); }
}
