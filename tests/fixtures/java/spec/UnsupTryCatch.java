// achates-fixture
// source: jvm-spec
// feature: UnsupTryCatch
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: EXCEPTION_HANDLER, UNKNOWN_EXTERNAL
// evidence: none

package spec;

// `try`/`catch`: the class file has an exception table (JVMS 4.7.3): EXCEPTION_HANDLER at the handler. The handler stores, loads and calls
// the exception: `astore` and `aload` are no reason (L22); the calls are translated from M4 (L34) but `getMessage` and `String.length` are
// platform methods with no model (L34 step 3, 7.1): `UNKNOWN_EXTERNAL`. The exception is used so that javac and ECJ agree (an unused one is
// `astore` under javac and `pop` under ECJ); each method returns in the `try` and in the handler, so there is no `goto`.
public final class UnsupTryCatch {
    static int safeDiv(int a, int b) {
        try {
            return a / b;
        } catch (ArithmeticException e) {
            return e.getMessage().length();
        }
    }
    static int safeRem(int a, int b) {
        try {
            return a % b;
        } catch (RuntimeException e) {
            return -e.getMessage().length();
        }
    }
    static long safeLongDiv(long a, long b) {
        try {
            return a / b;
        } catch (Exception e) {
            return e.getMessage().length();
        }
    }
}
