// achates-fixture
// source: jvm-spec
// feature: Arith
// compilers: javac
// milestone: M12
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// The companion Lean and audit probes change the validation statement, not this verdict.
public class ValidationBoundary {
    public static int value() { return 0; }
}
