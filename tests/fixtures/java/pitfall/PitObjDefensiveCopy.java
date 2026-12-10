// achates-fixture
// source: pitfall
// feature: PitObjDefensiveCopy
// compilers: javac, ecj
// milestone: M4
// covers: pitfall:defensive-copy
// method: make
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Copied#<init>([I)V
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Copied#snapshot
// verdict: ACCEPT
// evidence: diff+monitor
// covers: pitfall:defensive-copy, rule:fresh-allocations
// method: Kept#<init>([I)V
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: PitObjDefensiveCopyDriver#run
// covers: pitfall:defensive-copy, rule:params-borrowed
// method: Kept#expose
// verdict: REJECT
// reason: ALIAS_RETURN
// evidence: monitor
// witness: PitObjDefensiveCopyDriver#run
// covers: pitfall:defensive-copy, rule:params-borrowed

package pitfall;

// A Java object that keeps the array it was given, or hands out the array it holds, shares that array with its caller: the caller
// writes through its own reference and the object changes. Rust's ownership makes the author copy or move; Java makes the
// author remember to copy. The two classes are the same program twice. `Copied` copies in (the constructor allocates its own array
// and moves it into the field, docs/ownership.md section 6 `fresh-allocations`, section 4 "Definite assignment") and copies out
// (`snapshot` returns a fresh array), so every method is accepted; `make` is a caller that builds one. `Kept` stores the
// parameter (`this.w = src`, `ALIAS_STORE`) and returns the field (`ALIAS_RETURN`): the rule `params-borrowed` for a constructor's
// receiver and for `this` (section 6: "a constructor that stores one of its array parameters into a field shares the caller's
// array with the new object"). Each reject has the evidence `monitor`: the driver builds a `Kept` on an array, writes through the
// array and reads the field, then writes through the array that `expose` returned and reads the field again; the monitor sees
// the array reachable twice from the arguments and the result (checks 1 and 3 of PLAN 9.2). The array of a generated `Copied`
// has length 0 to 3, and the copy loops run to the array's length, so no input is big. `Kept` has no `gen`: its parts are
// witnessed, not run in the differential.
public final class PitObjDefensiveCopy {
    static Copied make(int[] src) { return new Copied(src); }
}

final class Copied {
    int[] w;

    Copied(int[] src) {
        int[] c = new int[src.length];
        for (int i = 0; i < src.length; i++) { c[i] = src[i]; }
        this.w = c;
    }

    int[] snapshot() {
        int[] c = new int[w.length];
        for (int i = 0; i < w.length; i++) { c[i] = w[i]; }
        return c;
    }

    static Copied gen(int seed) {
        int[] a = new int[seed & 3];
        for (int i = 0; i < a.length; i++) { a[i] = seed + i; }
        return new Copied(a);
    }
}

final class Kept {
    int[] w;

    Kept(int[] src) { this.w = src; }

    int[] expose() { return this.w; }
}

final class PitObjDefensiveCopyDriver {
    static void run() {
        int[] a = new int[3];
        Kept k = new Kept(a);
        a[0] = 7;
        if (k.w[0] != 7) { throw new IllegalStateException("not shared"); }
        int[] out = k.expose();
        out[1] = 5;
        if (k.w[1] != 5) { throw new IllegalStateException("not shared"); }
    }
}
