package review;

// L32 and L33 pins across packages: a protected field of a superclass in another package is refused (JVMS 5.4.4 allows it from a
// subclass; L19 (c) leaves it out, the sound direction), a public final field is read, a protected constructor of the superclass in
// another package is a call with no model (UNKNOWN_EXTERNAL), the public one is linked.
public class Sub extends q.Base {
    public Sub() {
        super();
    }

    public Sub(int n) {
        super(n);
    }

    int readP() {
        return p;
    }

    int readFin() {
        return fin;
    }
}
