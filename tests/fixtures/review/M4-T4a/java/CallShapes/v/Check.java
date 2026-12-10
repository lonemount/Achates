package v;

public final class Check {
    public static void main(String[] args) {
        System.out.println("shapes " + Ops.shapes(2, 300));
        System.out.println("both " + Ops.both(new int[][] {{0}, {0}}));
        int[][] m = {{0, 0}, {0, 0}};
        int r = Ops.tricky(m, 3);
        System.out.println("tricky " + r + " " + m[1][0] + " " + m[0][0]);
    }
}
