// achates-fixture
// source: ownership-rule
// feature: OwnExnAppSetsField
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:exceptions
// method: check

package ownership;

// An application exception class whose constructor does more than call the superclass's constructor (it writes a field) has no
// trivial constructors, so it is not a modeled exception class (docs/ir-spec.md 2.6, L35), and a `new` of it is refused at the `new`
// with `UNSUPPORTED_TYPE` and the class's descriptor (L31; docs/ownership.md section 6, `exceptions`). The class is analysed and
// can be written, so the lifter does not use `UNSUPPORTED_INSN:new`. The call of the class's constructor that follows has no model
// either (L35: a constructor of a class that is not modeled is `UNKNOWN_EXTERNAL` with the callee's id), so the reasons are the two
// codes; the text says each of them and does not say that the second goes with the first (STATUS.md, "Findings").
public final class OwnExnAppSetsField {
    static int check(int x) {
        if (x < 0) throw new CodeFailure();
        return x;
    }
}

final class CodeFailure extends RuntimeException {
    int code;
    CodeFailure() {
        super();
        this.code = 7;
    }
}
