// achates-fixture
// source: promoted:review-M4-T1c
// feature: ExnMembers
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: thrown()V
// method: make()I
// method: def()V
// method: m()I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none
// method: inner()V
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL, UNSUPPORTED_INSN
// evidence: none
// method: cov()V
// verdict: REJECT
// reason: UNSUPPORTED_TYPE, UNKNOWN_EXTERNAL
// evidence: none

package review;

/*
 * Round 2 pins (M4-T1c review) around the amended L35 and 2.6. The fixture's class is itself a modeled exception class (trivial
 * constructors, a clean chain), so its members are entries: m() is an instance method of a throwable class, whose `this` is no IR
 * type (UNSUPPORTED_TYPE); thrown() throws the class; make() constructs and drops it (`new ExnMembers("x");` is nothing). inner()
 * throws a nested class whose constructor is private: javac 21 calls it directly across the nest, L33's link leaves a nestmate out,
 * so the constructor has no model (UNKNOWN_EXTERNAL) and the entry stays uninitialized at the athrow (UNSUPPORTED_INSN); the JVM
 * throws Inner (the sound direction). def() throws a class that inherits a default fillInStackTrace() from an interface: the chain's
 * classes declare none, the class is modeled, and the JVM runs Throwable's (a class method wins over a default, JVMS 5.4.6). cov()
 * throws a class with a covariant override, Cov fillInStackTrace(): javac and ECJ write the bridge ()Ljava/lang/Throwable; too, so
 * the chain is not clean (UNSUPPORTED_TYPE, and the constructor has no model); the JVM ends cov() with IllegalStateException.
 */
public class ExnMembers extends RuntimeException {
    public ExnMembers() {
        super();
    }

    public ExnMembers(String m) {
        super(m);
    }

    public int m() {
        return 1;
    }

    static void thrown() {
        throw new ExnMembers();
    }

    static int make() {
        new ExnMembers("x");
        return 1;
    }

    private static class Inner extends RuntimeException {
        private Inner() {
            super();
        }
    }

    static void inner() {
        throw new Inner();
    }

    interface Filler {
        default Throwable fillInStackTrace() {
            throw new IllegalArgumentException();
        }
    }

    static class Def extends RuntimeException implements Filler {
        Def() {
            super();
        }
    }

    static void def() {
        throw new Def();
    }

    static class Cov extends RuntimeException {
        Cov() {
            super();
        }

        @Override
        public Cov fillInStackTrace() {
            throw new IllegalStateException();
        }
    }

    static void cov() {
        throw new Cov();
    }
}
