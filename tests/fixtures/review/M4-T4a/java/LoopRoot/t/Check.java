package t;

public final class Check {
    public static void main(String[] args) {
        Counter c = new Counter(5);
        c.count(3);
        System.out.println(c.x);
        int[] a = {1, 2, 3};
        int s = c.sum(a);
        System.out.println(s + " " + c.x + " " + a[0] + " " + a[2]);
        c.rec(3);
        System.out.println(c.x);
        int u = c.until(12);
        System.out.println(u + " " + c.x);
    }
}
