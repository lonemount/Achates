package p;

public class A {
    public interface Shape { int area(); }

    public static final class Sq implements Shape {
        final int s;
        public Sq(int s) { this.s = s; }
        public int area() { return s * s; }
    }

    public static int viaIface(int n) {
        Shape sh = new Sq(n);
        return sh.area();
    }

    public static int viaClass(Sq q) { return q.area(); }

    public static int cast(Sq q) { return ((Sq) (Shape) q).s; }
}
