// achates-fixture
// source: jvm-spec
// feature: UnsupEnum
// compilers: javac, ecj
// milestone: M5
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none

package spec;

// An enum constant is a `public static final` field whose type is the enum class itself, which is not one of the types of
// docs/ir-spec.md 2.7 (`Z B S C I J` or an array of one): at the read, L38.2 reports `UNSUPPORTED_TYPE:<the field's descriptor>`
// and no later stage runs, so the enum's `<clinit>` (an object array, objects that extend `java.lang.Enum`) is never looked at.
// The result type of each method is the enum too, and its reason is the same code with the same descriptor.
public final class UnsupEnum {
    static Dir first() {
        return Dir.UP;
    }

    static Dir second() {
        return Dir.DOWN;
    }
}

enum Dir {
    UP, DOWN
}
