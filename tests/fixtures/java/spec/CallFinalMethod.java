// achates-fixture
// source: jvm-spec
// feature: CallFinalMethod
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor
// method: run
// method: viaNew
// method: Acct#<init>(J)V
// method: Acct#deposit(J)V
// method: Acct#sign()I

package spec;

// `invokevirtual` of a `final` method in a class that is not final (JVMS 6.5 `invokevirtual`; docs/ir-spec.md L34). The method
// can have no other selection, so the lifter writes `dispatch: exact`. The descriptors carry a `long` argument, an `int` result
// and a `void` result, and the receiver is a parameter once (`run`) and an object that the method makes once (`viaNew`).
// `Acct` has no subclass in the fixture, so it is a leaf class (docs/ownership.md section 3).
public final class CallFinalMethod {
    static int run(Acct a, long d) {
        a.deposit(d);
        a.deposit(d + 1L);
        return a.sign();
    }
    static int viaNew(long d) {
        Acct a = new Acct(d);
        a.deposit(-d);
        return a.sign();
    }
}

class Acct {
    long balance;

    Acct(long balance) { this.balance = balance; }

    final void deposit(long d) { balance += d; }

    final int sign() {
        if (balance > 0L) { return 1; }
        if (balance < 0L) { return -1; }
        return 0;
    }

    static Acct gen(int seed) { return new Acct(seed * 3L - 4L); }
}
