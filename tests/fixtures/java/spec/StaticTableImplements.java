// achates-fixture
// source: jvm-spec
// feature: StaticTableImplements
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: at(I)I
// method: sum(I)I
// method: StaticTableImplementsOwn#at(I)I
// method: StaticTableImplementsOwn#size()I

package spec;

// The class that holds a table must declare no superinterface (docs/ir-spec.md L38.2, D2): `StaticTableImplements` implements
// `java.lang.Runnable`, a platform interface, and `StaticTableImplementsOwn` implements `Marker`, an interface of the fixture.
// Both tables are otherwise in the closed form, and the readers of both are `CLINIT_SIDE_EFFECT`. Kotlin has no twin: its
// static carriers are the file facade (which implements nothing), a companion and an object (whose initializers build an
// instance).
public final class StaticTableImplements implements Runnable {
    static final int[] T = {2, 4, 6};

    public void run() {
    }

    static int at(int i) {
        return T[i];
    }

    static int sum(int n) {
        int s = 0;
        for (int i = 0; i < n; i++) {
            s += T[i];
        }
        return s;
    }
}

final class StaticTableImplementsOwn implements Marker {
    static final int[] U = {3, 5, 7};

    static int at(int i) {
        return U[i];
    }

    static int size() {
        return U.length;
    }
}

interface Marker {
}
