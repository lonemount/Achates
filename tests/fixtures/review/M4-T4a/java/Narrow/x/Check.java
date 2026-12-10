package x;

public final class Check {
    public static void main(String[] args) {
        N n = new N();
        n.set(300);
        System.out.println(n.get());
        n.set(-1);
        System.out.println(n.get());
        System.out.println(N.useHalf(70000));
        System.out.println(N.useUp(65535));
    }
}
