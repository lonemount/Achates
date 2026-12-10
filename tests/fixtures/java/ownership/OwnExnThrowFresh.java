// achates-fixture
// source: ownership-rule
// feature: OwnExnThrowFresh
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions
// method: check
// method: always

package ownership;

// `throw new IllegalArgumentException("x")`: a fresh exception of a predefined class, whose message is a constant. The model
// throws the class and keeps no message (D11, docs/ir-spec.md L35); the checker needs nothing for it (docs/ownership.md section 5, the
// row of `throw`: the state after is unreachable). `always` has no `return` at all.
public final class OwnExnThrowFresh {
    static int check(int x) {
        if (x < 0) throw new IllegalArgumentException("x");
        return x;
    }
    static int always(int x) { throw new IllegalArgumentException("x"); }
}
