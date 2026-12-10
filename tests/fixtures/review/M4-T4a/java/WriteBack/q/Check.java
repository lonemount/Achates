package q;

public final class Check {
    public static void main(String[] args) {
        Out o = new Out(4, 2, 2);
        o.rows[1][0] = 1;
        int r = o.go(1);
        System.out.println(r + " " + o.inn.x + " " + o.rows[1][0] + " " + o.rows[0][0]);
    }
}
