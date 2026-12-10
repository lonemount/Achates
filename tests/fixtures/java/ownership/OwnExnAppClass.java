// achates-fixture
// source: ownership-rule
// feature: OwnExnAppClass
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:exceptions
// method: check
// method: pick

package ownership;

// An application exception class whose constructors only call the superclass's constructor is a modeled exception class: its chain
// reaches a predefined class (`RuntimeException`) and its constructors are trivial (docs/ir-spec.md 2.6, L35). The model throws it
// by its name, a superclass not being the class (docs/promise/same-behavior.md 2). `check` throws it with a message and `pick`
// chooses between it and a predefined one.
public final class OwnExnAppClass {
    static int check(int x) {
        if (x == 0) throw new AppFailure("zero");
        return x;
    }
    static int pick(int x) {
        if (x > 10) throw new AppFailure();
        if (x < 0) throw new IllegalStateException("neg");
        return x;
    }
}

final class AppFailure extends RuntimeException {
    AppFailure() { super(); }
    AppFailure(String message) { super(message); }
}
