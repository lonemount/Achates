// achates-fixture
// source: jvm-spec
// feature: StaticClinitCycle
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics
// method: at(I)I
// method: k()I
// method: StaticClinitCycleB#at(I)I
// method: StaticClinitCycleB#k()I

package spec;

// Two classes whose initializers read each other's constants. Each `<clinit>` does a `getstatic` of the other class's field, and
// the closed form of docs/ir-spec.md L38.3 allows `getstatic` only of a field the class declares itself: the extraction of one
// class would have to initialize the other, and extraction defines only D. So all the reads of both classes' constants, the table
// and the scalar alike, are `CLINIT_SIDE_EFFECT`. On the JVM the result also depends on which class is initialized first (the
// second sees the first one's fields at their defaults), which the model would not reproduce. Kotlin has no twin: its static
// carriers are one facade per file, a companion and an object.
public final class StaticClinitCycle {
    static final int K;
    static final int[] TA;

    static {
        K = 1;
        TA = new int[] {StaticClinitCycleB.K + 1, 2};
    }

    static int at(int i) {
        return TA[i];
    }

    static int k() {
        return K;
    }
}

final class StaticClinitCycleB {
    static final int K;
    static final int[] TB;

    static {
        K = 2;
        TB = new int[] {StaticClinitCycle.K + 1, 3};
    }

    static int at(int i) {
        return TB[i];
    }

    static int k() {
        return K;
    }
}
