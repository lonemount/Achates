// achates-fixture
// source: promoted:review-M1-T1a
// feature: Refuse
// compilers: javac
// milestone: M1
// method: arrays([I[I)I
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// method: fl(I)I
// verdict: REJECT
// reason: FLOAT
// evidence: none
// method: floats(FF)I
// verdict: REJECT
// reason: FLOAT:F
// evidence: none
// method: inst(Lreview/Refuse;)I
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: mixedRefuse([I)D
// milestone: M3
// verdict: REJECT
// reason: FLOAT
// evidence: none
// method: nb(Z)I
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: str(I)Ljava/lang/String;
// milestone: M3
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, INVOKEDYNAMIC
// evidence: none
// method: sync(II)I
// verdict: REJECT
// reason: MONITOR
// evidence: none
// method: tryDiv(II)I
// milestone: M3
// verdict: REJECT
// reason: EXCEPTION_HANDLER
// evidence: none
// method: v()V
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): refusal records of section 7. `floats` and `inst` fire one row twice with one code, detail and no `at`: one reason (V-RSN-2, docs/reviews/M1-T1a.md). `mixedRefuse`: reasons without `at` first. `tryDiv`: `at` = handler_pc. `str`: a class return,
// INVOKEDYNAMIC bare. `fl`: float mnemonics (`fstore`). `nb`: a `Z` parameter and a branch, M2's. M3-T1c (`milestone: M3` parts; expected/Refuse.ir.json stays the M1 lifter's): `mixedRefuse`, `str`, `tryDiv` lose `[I`, `areturn`, `astore` (section 6 translates them);
// `arrays` and `v` are lifted under M3 (an int[] parameter, a void return: docs/ir-spec.md L22 and L8) and accepted by the checker (docs/ownership.md sections 4 to 8: no array
// is read or written, `writes` is empty), so since M3-T4b their parts are ACCEPT with `diff+monitor` (fixture-format 6.2; docs/reviews/M3-T4b.md derived them again from the text).
// They kept M2's REJECT between M3-T1c and M3-T4b, while the emitter had no model (docs/reviews/M3-T1c.md). The header lost two lines and this comment gained two: the methods' lines stand.
public class Refuse {
    public static int arrays(int[] a, int[] b) { return 0; }
    public static int floats(float a, float b) { return 0; }
    public static double mixedRefuse(int[] a) { return 0; }
    public static synchronized int sync(int a, int b) { return a / b; }
    public static void v() { }
    public int inst(Refuse other) { return 0; }
    public static int tryDiv(int a, int b) { try { return a / b; } catch (ArithmeticException e) { return 0; } }
    public static String str(int a) { return "x" + a; }
    public static int fl(int a) { float f = a; return (int) f; }
    public static int nb(boolean p) { return !p ? 1 : 0; }
}

// `nb` (since M2-T2c): the M1 lifter refuses it (`ifne`, `goto`: no copy statement, no partial body, which
// `expected/Refuse.ir.json` still pins for the M1 reading of `Lifter.lift`); the lifter and structurer of M2 lift it as
// an `if` over the parameter's copy. Its part is of milestone M2 and judged by the differential; its golden under
// tests/fixtures/expected is the M2 document (run.sh checks the two documents differ on `nb` alone). This comment is below
// the class so that the methods' lines, which both documents pin, stay where they are.
