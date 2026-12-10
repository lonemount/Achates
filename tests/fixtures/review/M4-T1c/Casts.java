// achates-fixture
// source: promoted:review-M4-T1c
// feature: Casts
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// evidence: none
// method: up(I)I
// reason: UNSUPPORTED_TYPE:Lreview/Sub;
// method: iface(I)I
// reason: UNSUPPORTED_TYPE:Lreview/Sub;
// method: rows([[I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: len(m) in 0..3
// method: nul()I
// verdict: ACCEPT
// evidence: diff+monitor
// method: down(Lreview/Base;)I
// reason: UNSUPPORTED_INSN:checkcast
// method: other(I)I
// reason: UNSUPPORTED_INSN:checkcast
// method: arr(I)I
// reason: UNSUPPORTED_INSN:checkcast

package review;

/*
 * L36 pins (M4-T1c review, round 1): a cast that the analysis' type shows unable to throw is no statement (to a superclass, to an
 * interface that a superclass implements, of an int[][] to Object[], of a null), and every other is the type row UNSUPPORTED_INSN:checkcast
 * (to a subclass, to an unrelated class, of a long[] to int[]; the JVM throws ClassCastException in other() and arr()).
 */
public class Casts {
    static int up(int n) {
        Object o = new Sub();
        Base b = (Base) o;
        return n;
    }

    static int iface(int n) {
        Object o = new Sub();
        Marker m = (Marker) o;
        return n;
    }

    static int rows(int[][] m) {
        Object[] o = (Object[]) (Object) m;
        return m.length;
    }

    static int nul() {
        Object o = null;
        Sub s = (Sub) o;
        return 0;
    }

    static int down(Base b) {
        Sub s = (Sub) b;
        return 1;
    }

    static int other(int n) {
        Object o = new Sub();
        Other x = (Other) o;
        return n;
    }

    static int arr(int n) {
        Object o = new long[1];
        int[] a = (int[]) o;
        return n;
    }
}

interface Marker {}

class Base implements Marker {
    Base() {
        super();
    }
}

class Sub extends Base {
    Sub() {
        super();
    }
}

class Other {
    Other() {
        super();
    }
}
