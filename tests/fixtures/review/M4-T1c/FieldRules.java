// achates-fixture
// source: promoted:review-M4-T1c
// feature: FieldRules
// compilers: javac, ecj
// milestone: M4
// evidence: none
// method: both(Lreview/Shadow;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lreview/Shadow;
// method: finalInCtor()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: readInner(Lreview/FieldRules$Inner;)I
// verdict: REJECT
// reason: UNSUPPORTED_INSN:getfield
// method: writeInner(Lreview/FieldRules$Inner;I)V
// verdict: REJECT
// reason: UNSUPPORTED_INSN:putfield
// method: viaStatic()I
// verdict: REJECT
// reason: MUTABLE_STATIC
// evidence: static-read

package review;

/* L32 pins (M4-T1c review, round 1): a field is the one that JVMS 5.4.3.2 resolves (both: Shadowed.x through a cast to Plain, and
 * Shadow.x, two places with two declaring classes); a final field written in a constructor of its declaring class is lifted; a private
 * field of a nestmate is refused (nestmates are left out of L19 (c)). Since M5 a static read is L38's: Plain.count is not final (L38.2).
 */
public class FieldRules {
    static class Inner {
        private int v;

        Inner() {
            super();
        }
    }

    static int both(Shadow s) {
        return ((Plain) s).x + s.x;
    }

    static int finalInCtor() {
        Fin f = new Fin(7);
        return f.fin;
    }

    static int readInner(Inner i) {
        return i.v;
    }

    static void writeInner(Inner i, int n) {
        i.v = n;
    }

    static int viaStatic() {
        return Plain.count;
    }
}

class Plain {
    static int count;
    int x;

    Plain() {
        super();
    }
}

class Shadow extends Plain {
    int x;

    Shadow() {
        super();
    }
}

class Fin {
    final int fin;

    Fin(int n) {
        super();
        fin = n;
    }
}
