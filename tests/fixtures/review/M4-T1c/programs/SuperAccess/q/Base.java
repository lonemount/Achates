package q;

/** Package-private: accessible to q.Pub (its subclass, in q) and not to review.SuperAccess, which never names it. */
class Base extends RuntimeException {
    Base() {
        super();
    }

    Base(String m) {
        super(m);
    }
}
