package p;
public class A {
    public static int find(int n, int m) {
        int r = 0;
        outer:
        for (int i = 0; i < n; i++) {
            for (int j = 0; j < m; j++) {
                if (j == 3) continue outer;
                if (i * j == 12) { r = i; break outer; }
                r += j;
            }
        }
        return r;
    }
    public static int count(int n, int m) {
        int c = 0, i = 0;
        outer:
        while (i < n) {
            i++;
            for (int j = 0; j < m; j++) {
                if ((i + j) % 5 == 0) continue outer;
                c++;
            }
            c += 100;
        }
        return c;
    }
    public static int pair(int n) {
        for (int i = 1; i < n; i++) {
            for (int j = 1; j < i; j++) {
                if (i * j == 12) return i + j;
            }
        }
        return -1;
    }
}
