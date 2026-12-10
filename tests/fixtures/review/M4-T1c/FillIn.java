// achates-fixture
// source: promoted:review-M4-T1c
// feature: FillIn
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: ok()V
// method: f()V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none
// method: mid()V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none

package review;

/*
 * Finding 1 (M4-T1c review, round 1). L35 models an analysed exception class by the shape of its constructors alone, but every
 * constructor of java.lang.Throwable calls the virtual fillInStackTrace(), which an analysed class may override. Stackless and Mid
 * have trivial constructors in the sense of L35 and override it to throw; so `new Stackless()` ends with IllegalStateException on
 * the JVM, and `new Leaf()` (a trivial subclass of Mid) with IllegalArgumentException, while the lifter writes `throw review.Stackless`
 * and `throw review.Leaf`: a class file whose model differs from the JVM. The verdict asks for a refusal (the class is not a modeled
 * exception class, so its `new` is UNSUPPORTED_TYPE by L31); ok() keeps the plain case lifted.
 */
public class FillIn {
    static void f() {
        throw new Stackless();
    }

    static void mid() {
        throw new Leaf();
    }

    static void ok() {
        throw new Plain();
    }
}

class Stackless extends RuntimeException {
    Stackless() {
        super();
    }

    @Override
    public synchronized Throwable fillInStackTrace() {
        throw new IllegalStateException("fillInStackTrace");
    }
}

class Mid extends RuntimeException {
    Mid() {
        super();
    }

    @Override
    public synchronized Throwable fillInStackTrace() {
        throw new IllegalArgumentException("fillInStackTrace");
    }
}

class Leaf extends Mid {
    Leaf() {
        super();
    }
}

class Plain extends RuntimeException {
    Plain() {
        super();
    }
}
