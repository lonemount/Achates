// achates-fixture
// source: ownership-rule
// feature: OwnClinitCallsUnmodeled
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: read(I)I
// method: CallsOwn#read(I)I

package ownership;

// `<clinit>` calls a method, and a call is outside L38.3's closed list whether or not the callee has a model (docs/ir-spec.md L38.3;
// `<clinit>` is not selectable, so each verdict is on the reader). `read` returns `T[0] + x` for a table whose initializer calls
// `Integer.reverse`, a JDK method that no model lists. `CallsOwn#read` reads a table that the initializer gets from a static method
// of its own class, a callee with a body and a model all the same.
public final class OwnClinitCallsUnmodeled {
    static final int[] T = new int[2];

    static {
        T[0] = Integer.reverse(1);
        T[1] = 2;
    }

    static int read(int x) { return T[0] + x; }
}

final class CallsOwn {
    static final int[] U = make();

    static int[] make() { return new int[] {1, 2}; }

    static int read(int x) { return U[0] + x; }
}
