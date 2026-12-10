// achates-fixture
// source: promoted:review-M2-T1c
// feature: NoInit
// compilers: javac
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: f(I)I
// method: NoInitIface#f(I)I
// method: NoInitEnum#f(I)I
// method: NoInitRecord#f(I)I
// method: NoInitLambda#f(I)I
// method: NoInitNest$Inner#g(I)I
// method: NoInitImpl#f(I)I

// L12 "The verifier comes first": the class of every judged method is linked by the JVM's verifier before it is lifted,
// and nothing is initialized. Every class here has a static initializer that sets a system property
// (achates.review.M2-T1c.noinit.<k>), in the shapes where initialization is reached by something other than running
// the class: a superclass chain (NoInitBase), an interface with a static field initializer and a default method
// (NoInitIface, which the JVM initializes together with a class that implements it, JLS 12.4.1: NoInit, NoInitImpl),
// an enum (whose <clinit> builds its constants), a record, a class whose static field is a lambda (an invokedynamic in
// <clinit>, after the marker), a nest host and its nest member with a private static method (linking a nest member may load the host),
// and a <clinit> that throws (NoInitBoom). tools/Drive.java `noinit` lifts every judged method and NoInitBoom#f(I)I,
// then checks that no property was set, then initializes each class in a loader of its own and checks that the property
// IS set (the markers work), and runs the lifted bodies against the JVM on the edge values. Each body is plain int
// arithmetic, so the scan lets it through and the verifier is reached.
//
// NoInitBoom#f(I)I is lifted by Drive by name and is not a judged part. An ACCEPT part has `diff+monitor` as its only
// evidence (docs/fixture-format.md section 6.2), and that evidence runs the method on the JVM; NoInitBoom cannot be
// initialized, so every call of f on the JVM is ExceptionInInitializerError (JVMS 5.5) and the harness reports an
// error, not a result (M2-S1, docs/runs/M2.md). The property this file pins, that linking initializes nothing, is
// Drive's check on the marker `boom` and does not need the part. For the M3 promise draft: the model of f is `x + 3`
// while the JVM never returns from it; PLAN section 7 and docs/fixture-format.md section 4 judge `<clinit>` on a
// reader of a static, and f reads none, so the package has to say whether a class whose initialization fails is
// outside the promise (an assumption word) or a reason code on every method of the class.
package p;

interface NoInitIface {
    int MARK = NoInitMarks.mark("iface");

    default int d(int x) { return x + MARK; }

    static int f(int x) { return x + 1; }
}

class NoInitBase {
    static { NoInitMarks.mark("base"); }
}

public class NoInit extends NoInitBase implements NoInitIface {
    static { NoInitMarks.mark("self"); }

    public static int f(int x) { return x * 2; }
}

enum NoInitEnum {
    A, B;

    static { NoInitMarks.mark("enum"); }

    static int f(int x) { return x - 1; }
}

record NoInitRecord(int a) {
    static { NoInitMarks.mark("record"); }

    static int f(int x) { return x ^ 1; }
}

class NoInitLambda {
    static final java.util.function.IntUnaryOperator OP = NoInitMarks.mark("lambda") > 0 ? y -> y : y -> -y;

    static int f(int x) { return x << 1; }
}

class NoInitNest {
    static { NoInitMarks.mark("host"); }

    static class Inner {
        static { NoInitMarks.mark("inner"); }

        private static int g(int x) { return x & 7; }
    }
}

class NoInitImpl implements NoInitIface {
    static int f(int x) { return x | 1; }
}

class NoInitBoom {
    static { NoInitMarks.mark("boom"); if (true) throw new IllegalStateException("the static initializer ran"); }

    static int f(int x) { return x + 3; }
}

final class NoInitMarks {
    static int mark(String k) {
        System.setProperty("achates.review.M2-T1c.noinit." + k, "ran");
        return 1;
    }
}
