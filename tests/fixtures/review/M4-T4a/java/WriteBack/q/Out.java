package q;

public final class Out {
    In inn;
    int[][] rows;
    long n;

    public Out(int v, int n, int m) {
        this.inn = new In(v);
        this.rows = new int[n][m];
    }

    public int go(int i) {
        int r = inn.incr();
        int[] row = rows[i];
        fill(row);
        return r;
    }

    static void fill(int[] a) {
        a[0] = 9;
    }
}
