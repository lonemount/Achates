// achates-fixture
// source: pitfall
// feature: PitNullFieldRead
// compilers: javac, ecj
// milestone: M4
// covers: pitfall:null
// method: first
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params
// method: guarded
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params
// method: lengthOrZero
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params
// method: lazy
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:null, rule:nonnull-params, rule:fresh-allocations
// method: Late#<init>()V
// verdict: REJECT
// reason: NULLABLE_FIELD
// evidence: none
// covers: pitfall:null, rule:field-nonnull
// method: readUnset
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: pitfall:null, rule:callee-models

package pitfall;

// In Java every field of a class type starts as `null`, and a read through it can throw. The model has no `null` for a field
// (docs/ownership.md section 4, "Null"), and the two sides of that are these methods. The fields of an object that comes in
// through a parameter are non-null by the assumption `nonnull(p)`, which covers fields (docs/promise/assumptions.md section 2): so
// `first` reads `h.data[0]` with no test and is accepted, and the generated inputs never have a `null` field. `guarded` and
// `lengthOrZero` test the field against `null`: the test is a `nullcmp` of a local bound to the path `h.data`, which the checker
// needs nothing for (rule `nonnull-params`), and the arm that runs on `null` is one that no execution under the assumptions
// reaches, so the harness never runs it; the model keeps it all the same. `lazy` is the idiom of a lazily made field: its
// `null` arm makes a fresh array and moves it into the field of the parameter (the move, section 5), accepted, and also never
// run.
// The other side is an object that the method builds: `Late` leaves `data` at its default, so its constructor returns with a field
// of an array type unassigned (`NULLABLE_FIELD`, rule 3 of "Definite assignment"; the checker names no `detail`). `readUnset`
// calls it, and a callee that the checker rejects makes the caller `UNKNOWN_EXTERNAL` (section 6 `callee-models`; the callee's
// id is the detail, left out here). On the JVM `readUnset` throws `NullPointerException`; that is what the cautious rule keeps
// out of the model. Both rejects have the evidence `none` (PLAN 9.4, cautious rules and unsupported features).
public final class PitNullFieldRead {
    static int first(Holder h) { return h.data[0]; }

    static int guarded(Holder h) {
        if (h.data == null) { return -1; }
        return h.data[0];
    }

    static int lengthOrZero(Holder h) {
        int[] d = h.data;
        return d == null ? 0 : d.length;
    }

    static int lazy(Holder h) {
        if (h.data == null) { h.data = new int[4]; }
        return h.data[0];
    }

    static int readUnset() {
        Late l = new Late();
        return l.data[0];
    }
}

final class Holder {
    int[] data;

    Holder(int[] data) { this.data = data; }

    static Holder gen(int seed) {
        int[] a = new int[seed & 3];
        for (int i = 0; i < a.length; i++) { a[i] = seed - i; }
        return new Holder(a);
    }
}

final class Late {
    int[] data;

    Late() { }
}
