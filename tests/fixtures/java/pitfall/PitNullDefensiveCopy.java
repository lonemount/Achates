// achates-fixture
// source: pitfall
// feature: PitNullDefensiveCopy
// compilers: javac, ecj
// milestone: M4
// covers: pitfall:null, pitfall:defensive-copy
// method: copyOrEmpty
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, pitfall:defensive-copy, rule:nonnull-params, rule:fresh-allocations
// method: copyOrThrow
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, pitfall:defensive-copy, rule:nonnull-params, rule:fresh-allocations
// method: copyOrNull
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: pitfall:null, pitfall:defensive-copy, rule:null-elements
// method: copyMaybe
// verdict: REJECT
// reason: NULL_ELEMENTS
// evidence: none
// covers: pitfall:null, pitfall:defensive-copy, rule:null-elements
// method: copyOrAlias
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: PitNullDefensiveCopyDriver#run
// covers: pitfall:null, pitfall:defensive-copy, rule:params-borrowed

package pitfall;

// The defensive copy with a null check that a Java method writes: `if (a == null) ...; copy; return copy`. Five ways to write
// it, one rule each. `copyOrEmpty` answers an empty array for `null` and a fresh copy otherwise: both returns are fresh arrays,
// and the test of a parameter against `null` is a `nullcmp` (rule `nonnull-params`), so it is accepted. `copyOrThrow` throws a
// fresh `NullPointerException` with a message on the `null` arm (a String constant into an exception constructor, `ldc`, and a
// predefined class: docs/ir-spec.md L35), accepted. `copyOrNull` returns `null` for `null`: `return const null` is
// `NULL_ELEMENTS`, because the model has no `null` for an array that is returned (docs/ownership.md section 5, the row of
// `return const null`). `copyMaybe` is the other common way to write it, a local that is `null` unless the copy was made: at the
// `return` the local is `Null` joined with a fresh array, a maybe-null binding (section 4, "Join"), and the use is
// `NULL_ELEMENTS`. `copyOrAlias` forgets the copy for the non-null case and returns the parameter (`ALIAS_RETURN`, rule
// `params-borrowed`; evidence `monitor`: the driver writes through the result and reads the argument). The copy loops run to the
// array's length, so no generated array makes a long run.
public final class PitNullDefensiveCopy {
    static int[] copyOrEmpty(int[] a) {
        if (a == null) { return new int[0]; }
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }

    static int[] copyOrThrow(int[] a) {
        if (a == null) { throw new NullPointerException("a"); }
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }

    static int[] copyOrNull(int[] a) {
        if (a == null) { return null; }
        int[] c = new int[a.length];
        for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        return c;
    }

    static int[] copyMaybe(int[] a) {
        int[] c = null;
        if (a != null) {
            c = new int[a.length];
            for (int i = 0; i < a.length; i++) { c[i] = a[i]; }
        }
        return c;
    }

    static int[] copyOrAlias(int[] a) {
        if (a == null) { return new int[0]; }
        return a;
    }
}

final class PitNullDefensiveCopyDriver {
    static void run() {
        int[] a = new int[3];
        int[] r = PitNullDefensiveCopy.copyOrAlias(a);
        r[0] = 7;
        if (a[0] != 7) { throw new IllegalStateException("not shared"); }
    }
}
