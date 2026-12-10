package z;

public final class Check {
    public static void main(String[] args) {
        O o = new O(2);
        o.g(new O.B(1));
        o.g(o, 3);
        O.f(new int[1], 4L);
        O.h(new Unsafe(5));
        O.h(6);
        System.out.println(O.f(3));
    }
}
