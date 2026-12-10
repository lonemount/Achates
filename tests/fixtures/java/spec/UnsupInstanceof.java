// achates-fixture
// source: jvm-spec
// feature: UnsupInstanceof
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_INSN:instanceof
// evidence: none

package spec;

// `instanceof` (JVMS 6.5): a test of the class of an object, whose answer depends on the hierarchy. The lifter refuses it in M4,
// `UNSUPPORTED_INSN:instanceof` (docs/ir-spec.md L36, L39, section 7: PLAN 3.1 lifts it for closed hierarchies in M6). The
// parameter is an abstract class and the target its subclass, both object classes, so the instruction is the only reason.
public final class UnsupInstanceof {
    static int isCircle(Shape s) { return s instanceof Circle ? 1 : 0; }
}

abstract class Shape {
}

final class Circle extends Shape {
    int r;
}
