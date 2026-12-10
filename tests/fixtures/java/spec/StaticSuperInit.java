// achates-fixture
// source: jvm-spec
// feature: StaticSuperInit
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: baseAt(I)I
// method: baseSize()I
// method: ownAt(I)I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// method: ownSize()I
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none

package spec;

// The class that holds a table must extend `java.lang.Object` directly (docs/ir-spec.md L38.2, D2). `StaticSuperInit` extends
// `StaticSuperInitBase`, which has a table and an initializer of its own, so the reads of its own table (`ownAt`, `ownSize`) are
// `CLINIT_SIDE_EFFECT`. The reads of the superclass's table, named by the superclass itself (`StaticSuperInitBase.TABLE`, which
// is the declaring class D), are not: D is the base class, which extends `Object`, and its initializer is in the form. They are
// accepted. (A read of the base table by its simple name would name the subclass in the constant pool and be unlinked.) The two
// classes are not final, since the entry is about a class with a superclass. Kotlin has no twin: its only static carriers are the
// file facade, a companion and an object, and the last two build an instance in `<clinit>`.
public class StaticSuperInit extends StaticSuperInitBase {
    static final int[] OWN = {4, 5, 6};

    static int ownAt(int i) {
        return OWN[i];
    }

    static int ownSize() {
        return OWN.length;
    }

    static int baseAt(int i) {
        return StaticSuperInitBase.TABLE[i];
    }

    static int baseSize() {
        return StaticSuperInitBase.TABLE.length;
    }
}

class StaticSuperInitBase {
    static final int[] TABLE = {1, 2, 3, 4};
}
