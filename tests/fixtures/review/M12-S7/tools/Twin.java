// The JVM's values for the rows of Rows.lean, statement for statement (not a fixture: ../run.sh compares the two outputs).
public final class Twin {
    static int step(int x) {
        return x * 31 + 7;
    }

    public static void main(String[] args) {
        for (int n : new int[] {0, 1, 2, 300, 4096}) {
            int hi = n, c = 0, s = 0;
            while (true) {
                if (c >= hi) break;
                int t = s + 1;
                s = t;
                c = c + 1;
            }
            System.out.println("value counted " + n + ": " + s + " " + c);
        }
        {
            int hi = 1000, c = 0, s = 0;
            while (true) {
                if (c >= hi) break;
                s = step(s);
                c = c + 1;
            }
            System.out.println("value calling 1000: " + s + " " + c);
        }
        {
            int c = 0, a = 0, b = 0;
            block:
            {
                outer:
                while (true) {
                    if (a >= 40) break block;
                    a = a + 1;
                    b = 0;
                    while (true) {
                        if (b > 5) continue outer;
                        if (c > 100) break block;
                        c = c + a;
                        b = b + 1;
                    }
                }
            }
            System.out.println("value nested: " + c + " " + a + " " + b);
        }
        {
            int[] xs = new int[16];
            int c = 0;
            while (true) {
                if (c >= 16) break;
                xs[c] = c * c;
                c = c + 1;
            }
            int last = xs[15];
            System.out.println("value storing: " + last + " " + c);
        }
        {
            int x = 1, y = 2, z;
            x = x + y;
            z = x;
            y = z;
            System.out.println("value raw duplicate: " + x + " " + y + " " + z);
        }
    }
}
