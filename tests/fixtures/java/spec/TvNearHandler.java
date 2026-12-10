// achates-fixture
// source: jvm-spec
// feature: TvNearHandler
// compilers: javac, ecj
// milestone: M12
// verdict: REJECT
// reason: EXCEPTION_HANDLER
// evidence: none
// covers: corner:tv-near-miss, tricky:try-catch
// method: caught
// method: caughtDiv

package spec;

// Near-miss (M12-F1): an exception handler. The IR has none (docs/ir-spec.md section 5, rule 2: a throw ends the method), so a method with a
// catch is refused with EXCEPTION_HANDLER, whatever its body does.
public final class TvNearHandler {
    static int caught(int[] a, int i) {
        try {
            return a[i];
        } catch (ArrayIndexOutOfBoundsException e) {
            return -1;
        }
    }
    static int caughtDiv(int a, int b) {
        try {
            return a / b;
        } catch (ArithmeticException e) {
            return 0;
        }
    }
}
