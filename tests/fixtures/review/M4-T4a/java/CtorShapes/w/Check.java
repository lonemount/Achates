package w;

public final class Check {
    public static void main(String[] args) {
        System.out.println("sum " + Box.sum(new Box(3)));
        Box b = new Box();
        System.out.println("box " + b.p.x() + " " + b.p.y() + " " + b.n);
        Box f = Box.fresh(4);
        System.out.println("fresh " + f.n + " " + f.p.x());
    }
}
