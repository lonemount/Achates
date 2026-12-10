// achates-fixture
// source: promoted:review-M4-T1c
// feature: ExnShapes
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: twoArms(Z)V
// method: statement()V
// method: nested()V
// method: ternary(Z)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN
// evidence: none
// method: message(Z)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN
// evidence: none
// method: stored()V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:astore, UNSUPPORTED_INSN:aload, UNSUPPORTED_INSN:athrow
// evidence: none
// method: error()V
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none
// method: io()V
// verdict: REJECT
// reason: UNSUPPORTED_INSN, UNKNOWN_EXTERNAL
// evidence: none

package review;

/*
 * L35 pins (M4-T1c review, round 1): two throws in two arms are two `throw` statements; `new E1();` as a statement is nothing (pop);
 * a class whose chain reaches a predefined class through an analysed class with trivial constructors (E3 extends E1, E2 with a
 * fixed message) is modeled; an exception entry that a join carries (ternary: the two `new`s meet at the athrow; message: the
 * `ldc`s are not followed by the constructor) or that a local holds (stored) is refused by the type rows; `new Error("x")` and
 * `new java.io.IOException()` are refused by L31 (UNSUPPORTED_INSN:new, step 1, so the athrow row of step 3 is not asked) and by 7.1 (the
 * constructor has no model, step 4).
 */
public class ExnShapes {
    static void twoArms(boolean c) {
        if (c) {
            throw new E1();
        } else {
            throw new E2();
        }
    }

    static void statement() {
        new E1();
    }

    static void nested() {
        throw new E3();
    }

    static void ternary(boolean c) {
        throw c ? new E1() : new E2();
    }

    static void message(boolean c) {
        throw new E1(c ? "a" : "b");
    }

    static void stored() {
        E1 e = new E1();
        throw e;
    }

    static void error() {
        throw new Error("x");
    }

    static void io() throws Exception {
        throw new java.io.IOException();
    }
}

class E1 extends RuntimeException {
    E1() {
        super();
    }

    E1(String s) {
        super(s);
    }
}

class E2 extends IllegalStateException {
    E2() {
        super("fixed");
    }
}

class E3 extends E1 {
    E3() {
        super();
    }
}
