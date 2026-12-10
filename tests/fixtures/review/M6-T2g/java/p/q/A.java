package p.q;

/** The subclass at p/q/A.class, the path the JVM looks up for p.q.A: it overrides f. */
public class A extends Base {
    @Override
    public int f() {
        return 2;
    }
}
