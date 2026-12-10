package p;

public final class CheckObjects {
    public static void main(String[] args) {
        A x = new A(7, 3); System.out.println(x.x + " " + x.w.length + " " + x.f + " " + x.b);
        A y = new A(7); System.out.println(y.x + " " + y.w.length);
        A z = A.make(-5); System.out.println(z.x + " " + z.w.length);
        A s = new A(0, 0); s.set(300); int u = s.use(4); s.w = new int[] {6}; System.out.println(s.x + " " + s.f + " " + s.b + " " + u + " " + s.first());
    }
}
