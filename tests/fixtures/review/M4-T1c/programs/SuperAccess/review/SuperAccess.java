package review;

/*
 * Round 2 pin (M4-T1c review). q.Pub is public with trivial constructors; its superclass q.Base is package-private, which L35 (b) asks of
 * the subclass (q.Pub, in q) and not of the caller: JVMS 5.4.3.1 checks the superclass's access when Pub is loaded, by Pub. So Pub is a
 * modeled exception class, f and g are `throw q.Pub`, and the JVM throws q.Pub from both.
 */
public class SuperAccess {
    static void f() {
        throw new q.Pub();
    }

    static void g() {
        throw new q.Pub("m");
    }
}
