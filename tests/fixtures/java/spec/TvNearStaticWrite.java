// achates-fixture
// source: jvm-spec
// feature: TvNearStaticWrite
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-write
// witness: TvNearStaticWriteDriver#run
// covers: rule:statics
// method: count
// method: store

package spec;

// Near-miss (M12-F1): a static field written in the method. `count` reads and writes a non-final static (the read is MUTABLE_STATIC too,
// docs/ir-spec.md L38.2), `store` writes it. The semantics has no static state of its own: a method that writes a static is outside the
// rules, and the witness shows the change on the JVM.
public final class TvNearStaticWrite {
    static int total;

    static int count(int d) {
        total += d;
        return total;
    }
    static void store(int v) { total = v; }
}

final class TvNearStaticWriteDriver {
    static void run() {
        TvNearStaticWrite.count(3);
        TvNearStaticWrite.store(9);
    }
}
