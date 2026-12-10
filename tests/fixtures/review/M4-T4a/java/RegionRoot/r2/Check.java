package r2;

public final class Check {
    public static void main(String[] args) {
        Acc a = new Acc(3);
        int r = a.findOut(4);
        System.out.println(r + " " + a.x);
        Acc b = new Acc(8);
        int m = b.mixed(5);
        System.out.println(m + " " + b.x);
        Acc c = new Acc(0);
        int m2 = c.mixed(3);
        System.out.println(m2 + " " + c.x);
    }
}
