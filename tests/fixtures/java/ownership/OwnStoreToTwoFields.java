// achates-fixture
// source: ownership-rule
// feature: OwnStoreToTwoFields
// compilers: javac, ecj
// milestone: M4
// verdict: REJECT
// reason: ALIAS_STORE
// evidence: monitor
// witness: OwnStoreToTwoFieldsDriver#run
// covers: rule:params-borrowed
// method: <init>([I)V
// method: setBoth

package ownership;

// A constructor parameter's array stored into two fields (`this.p = a; this.q = a;`): the caller's array, the field `p` and the
// field `q` are one object. Each store of a path rooted at a parameter is `ALIAS_STORE` (docs/ownership.md section 6
// `params-borrowed`: "a constructor that stores one of its array parameters into a field shares the caller's array with the new
// object"). `setBoth` is the same over a parameter object, so that the witness has a static method to run.
public final class OwnStoreToTwoFields {
    int[] p;
    int[] q;

    OwnStoreToTwoFields(int[] a) {
        this.p = a;
        this.q = a;
    }

    static void setBoth(Pair t, int[] a) {
        t.p = a;
        t.q = a;
    }
}

final class Pair {
    int[] p;
    int[] q;
    Pair() {
        this.p = new int[2];
        this.q = new int[2];
    }
}

final class OwnStoreToTwoFieldsDriver {
    static void run() {
        int[] a = new int[3];
        OwnStoreToTwoFields o = new OwnStoreToTwoFields(a);
        a[0] = 7;
        if (o.p[0] != 7 || o.q[0] != 7) { throw new IllegalStateException("not shared"); }
        Pair t = new Pair();
        int[] c = new int[2];
        OwnStoreToTwoFields.setBoth(t, c);
        c[1] = 5;
        if (t.p[1] != 5 || t.q[1] != 5) { throw new IllegalStateException("not shared"); }
    }
}
