// achates-fixture
// source: jvm-spec
// feature: ThrowJdk
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// One method for each of the twelve predefined exception classes of D11 (docs/ir-spec.md 2.6): each throws a new instance
// through its no-argument constructor, and the model throws the class of the same name. The two checked ones, `Exception`
// and `Throwable`, are declared in `throws`, which is only a class-file attribute. No other class of the JDK is modeled
// (a `java.lang.Error` is refused, `IOException` has no model): those are the near-misses of M4's other fixtures.
public final class ThrowJdk {
    static int npe(int x) { throw new NullPointerException(); }
    static int aioobe(int x) { throw new ArrayIndexOutOfBoundsException(); }
    static int ioobe(int x) { throw new IndexOutOfBoundsException(); }
    static int arith(int x) { throw new ArithmeticException(); }
    static int negSize(int x) { throw new NegativeArraySizeException(); }
    static int arrayStore(int x) { throw new ArrayStoreException(); }
    static int illegalArg(int x) { throw new IllegalArgumentException(); }
    static int illegalState(int x) { throw new IllegalStateException(); }
    static int unsupported(int x) { throw new UnsupportedOperationException(); }
    static int runtime(int x) { throw new RuntimeException(); }
    static int exception(int x) throws Exception { throw new Exception(); }
    static int throwable(int x) throws Throwable { throw new Throwable(); }
}
