// achates-fixture
// source: jvm-spec
// feature: StaticReadViaSubclass
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:statics
// method: viaDeclaring(I)I
// method: viaSubclass(I)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:getstatic
// evidence: none
// method: lengthViaSubclass()I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:getstatic
// evidence: none

package spec;

// docs/ir-spec.md L38.1: a `getstatic` is linked only when its reference names the class D that declares the field. A field that
// JVMS 5.4.3.2 finds in a superclass is not linked, although the JVM would resolve it. javac and ECJ both write the qualifying
// type of a field access as the owner, so `StaticViaSub.TABLE` is `getstatic StaticViaSub.TABLE`, and the pool entry names the
// subclass, not the declaring class `StaticViaBase`. `viaDeclaring` names the declaring class and is accepted: the control. The
// other two read the same table through the subclass and are `UNSUPPORTED_INSN:getstatic`, an unlinked read. The classes are not
// final: the entry is about a class with a superclass. Kotlin has no twin: it does not read a Java static through a subclass.
public final class StaticReadViaSubclass {
    static int viaDeclaring(int i) {
        return StaticViaBase.TABLE[i];
    }

    static int viaSubclass(int i) {
        return StaticViaSub.TABLE[i];
    }

    static int lengthViaSubclass() {
        return StaticViaSub.TABLE.length;
    }
}

class StaticViaBase {
    static final int[] TABLE = {5, 6, 7};
}

class StaticViaSub extends StaticViaBase {
}
