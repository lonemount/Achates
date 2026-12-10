// achates-fixture
// source: ownership-rule
// feature: OwnStaticArrayWriteLocal
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: STATIC_ARRAY_WRITE
// evidence: static-write
// witness: OwnStaticArrayWriteLocalDriver#run
// covers: rule:statics
// method: viaLocal

package ownership;

// `int[] t = TABLE; t[0] = x;`: a local that holds the static's array derives from the static (an `astore` carries the flag, and
// the `aload` after it), so the `iastore` through it is `STATIC_ARRAY_WRITE` all the same (docs/ir-spec.md L38); the read adds no code.
public final class OwnStaticArrayWriteLocal {
    static final int[] TABLE = new int[4];

    static void viaLocal(int x) {
        int[] t = TABLE;
        t[0] = x;
    }
}

final class OwnStaticArrayWriteLocalDriver {
    static void run() {
        OwnStaticArrayWriteLocal.viaLocal(5);
    }
}
