// achates-fixture
// source: jvm-spec
// feature: UnsupTryFinally
// compilers: javac, ecj
// milestone: M2
// verdict: REJECT
// reason: EXCEPTION_HANDLER
// evidence: none

package spec;

// `try`/`finally`: the body of `finally` is written once for the normal path and once in a catch-any handler (JVMS 4.7.3) that stores the
// exception, runs the body and rethrows it with `athrow`: EXCEPTION_HANDLER alone. `astore`, `aload` are no reason (L22); `athrow` is
// translated from M4 (L35) and its refusal is a type row of step 3, asked only if steps 1 and 2 found nothing: the table is a step-1 reason.
// Each method returns in the `try`, so there is no `goto` (a branch is translated from M2 and is no reason).
public final class UnsupTryFinally {
    static int returnInTry(int a, int b) {
        try {
            return a / b;
        } finally {
            a = a + 1;
        }
    }
    static int doubleInTry(int a) {
        try {
            return a * 2;
        } finally {
            a = a - 1;
        }
    }
    static long longInTry(long a, long b) {
        try {
            return a - b;
        } finally {
            b = b + 1L;
        }
    }
}
