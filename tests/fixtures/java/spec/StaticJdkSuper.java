// achates-fixture
// source: jvm-spec
// feature: StaticJdkSuper
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: CLINIT_SIDE_EFFECT
// evidence: none
// covers: rule:statics

package spec;

// The class that holds a table must extend `java.lang.Object` directly (docs/ir-spec.md L38.2, D2). `StaticJdkSuper` extends
// `java.util.ArrayList`, a class of the JDK, so its table is `CLINIT_SIDE_EFFECT` at the reads (`tableAt`, `tableLen`), whatever the class's
// initializer holds: the clause is about the superclass named in the class file, and a superclass of the platform is not `Object`.
// (`StaticSuperInit` has a superclass of the program, which no loader of the extraction could define either way; a class of the JDK
// is one that the extraction's loader can define, so only this clause keeps the table out.) The methods that read nothing of the
// class are not extracted. Kotlin has no twin: its static carriers are the file facade, a companion and an object, and none of them
// can name a superclass for a table of this kind.
public class StaticJdkSuper extends java.util.ArrayList<Integer> {
    private static final long serialVersionUID = 1L;
    static final int[] TABLE = {4, 5, 6};

    static int tableAt(int i) {
        return TABLE[i];
    }

    static int tableLen() {
        return TABLE.length;
    }
}
