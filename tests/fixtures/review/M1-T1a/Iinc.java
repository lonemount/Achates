// achates-fixture
// source: promoted:review-M1-T1a
// feature: Iinc
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): L6, the immediate of `iinc` and `wide iinc` as a sign-extended decimal
// (127, 128, -128, -129, 32767, -32768), `i += 32768` (not an `iinc`: `iload ldc iadd istore`, the
// same IR), `i++`, `i--` and `i += 0` (javac emits `iinc 0, 0`; L9 keeps it). One line, so every
// statement has the method's line.
public class Iinc {
    public static int imm(int i) { i += 127; i += 128; i -= 128; i -= 129; i += 32767; i -= 32768; i += 32768; i++; i--; i += 0; return i; }
}
