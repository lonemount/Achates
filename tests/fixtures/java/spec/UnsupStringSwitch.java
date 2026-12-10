// achates-fixture
// source: jvm-spec
// feature: UnsupStringSwitch
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNSUPPORTED_INSN:ldc, UNKNOWN_EXTERNAL
// evidence: none

package spec;

// A `switch` on a `String`: the parameter is `UNSUPPORTED_TYPE:Ljava/lang/String;`; the compilers write the switch over
// `s.hashCode()` and then `s.equals("a")` for each label, so the labels are `ldc` of a `String` that no place of L29 or L35 takes
// (`UNSUPPORTED_INSN:ldc`, docs/ir-spec.md section 7), and `hashCode` and `equals` of `String` are platform callees with no model
// (`UNKNOWN_EXTERNAL`; `String` overrides `hashCode`, so the call is not `IDENTITY`, L37). The three codes come with the one
// construct, and none of them is the whole answer: a parameter of another type with the same body would not exist.
public final class UnsupStringSwitch {
    static int code(String s) {
        switch (s) {
            case "a": return 1;
            case "b": return 2;
            default: return 0;
        }
    }
}
