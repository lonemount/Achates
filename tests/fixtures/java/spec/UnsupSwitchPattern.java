// achates-fixture
// source: jvm-spec
// feature: UnsupSwitchPattern
// compilers: javac, ecj
// milestone: M6
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNKNOWN_EXTERNAL, UNSUPPORTED_INSN:new
// evidence: none
// method: area

package spec;

// A `switch` with type patterns over a sealed interface (Java 21, final) is an `invokedynamic` of `SwitchBootstraps.typeSwitch`
// (`INVOKEDYNAMIC`, PLAN §3.2): the lifter does not translate it, whatever the interface is. The same method holds the other two
// things that javac and ECJ write around it, which fire in the same step: a call of `Objects.requireNonNull`, a platform method with no
// model (`UNKNOWN_EXTERNAL`), and the `MatchException` of the default arm, a `new` of a platform class that is not one of the twelve
// predefined exceptions (`UNSUPPORTED_INSN:new`, docs/ir-spec.md section 7, L31; its constructor call is `UNKNOWN_EXTERNAL` too).
// The `checkcast`s and the `athrow` are type rows, which step 3 reads only for a method that steps 1 and 2 did not refuse (7).
// The remaining instructions are translated, so no other code appears: `getfield` of `int` fields of package-private nested classes
// that the file declares (L32), `lookupswitch` or `tableswitch`, `astore`, `aload`, `imul`. The interface is closed by `sealed ...
// permits`, but the closed form of M6 (a `PermittedSubclasses` test through `instanceof`) is not what this method uses: the pattern
// `switch` is refused as a whole, so the verdict does not depend on the hierarchy.
public final class UnsupSwitchPattern {
    sealed interface Shape permits Sq, Ci {}

    static final class Sq implements Shape {
        int side;
    }

    static final class Ci implements Shape {
        int r;
    }

    static int area(Shape s) {
        return switch (s) {
            case Sq q -> q.side * q.side;
            case Ci c -> 3 * c.r * c.r;
        };
    }
}
