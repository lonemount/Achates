package review;

/** JDK oracle for the two D3 models (reviewer, M0-T6). PLAN §6.3's loop and the spike's `scale`. */
public class D3Oracle {
    static final long MASK = 0xFFFFFFFL;
    static final long[] V = {0L, 1L, -1L, 0xFFFFFFFL, 0x10000000L, Long.MIN_VALUE, Long.MAX_VALUE,
        0xFFFFFFF0L, 0x123456789ABCDEF0L, -0xFFFFFFFL, Long.MIN_VALUE + 1, Long.MAX_VALUE - 1};
    static final int[] I = {Integer.MIN_VALUE, -1, 0, 1, 2, 3, 4, 5, Integer.MAX_VALUE};

    static String loop0(long[] w, long carry, int i) {
        try {
            while (i < 4) {
                long d = w[i] + carry;
                w[i] = d & MASK;
                carry = d >> 28;
                i++;
            }
            StringBuilder sb = new StringBuilder("ok [");
            for (int j = 0; j < w.length; j++) { if (j > 0) sb.append(", "); sb.append(w[j]); }
            return sb.append("] ").append(carry).toString();
        } catch (ArrayIndexOutOfBoundsException e) {
            return "throw " + e.getClass().getName();
        }
    }

    static String scale(int a, int b, int c) {
        try {
            int s = a + b;
            int q = s / c;
            int r = q << 2;
            return "ok " + (r + (s >> 31));
        } catch (ArithmeticException e) {
            return "throw " + e.getClass().getName();
        }
    }

    static void row(long[] w, long carry, int i) {
        StringBuilder sb = new StringBuilder("loop0 [");
        for (int j = 0; j < w.length; j++) { if (j > 0) sb.append(", "); sb.append(w[j]); }
        sb.append("] ").append(carry).append(' ').append(i).append(" = ");
        System.out.println(sb.append(loop0(w.clone(), carry, i)));
    }

    public static void main(String[] args) {
        int n = V.length;
        // length-4 arrays: rotations of V, every carry in V, every i in I
        for (int t = 0; t < n; t++)
            for (long carry : V)
                for (int i : I)
                    row(new long[]{V[t % n], V[(t + 1) % n], V[(t + 2) % n], V[(t + 3) % n]}, carry, i);
        // other lengths
        for (int len = 0; len <= 6; len++) {
            long[] w = new long[len];
            for (int j = 0; j < len; j++) w[j] = V[(j * 5 + 3) % n];
            for (int i : I) { row(w, 0L, i); row(w, Long.MIN_VALUE, i); row(w, 0xFFFFFFFL, i); }
        }
        // scale: a grid of edge values
        int[] E = {Integer.MIN_VALUE, Integer.MIN_VALUE + 1, -0x40000000, -12345, -7, -2, -1, 0, 1, 2, 7,
            12345, 0x40000000, Integer.MAX_VALUE - 1, Integer.MAX_VALUE};
        for (int a : E) for (int b : E) for (int c : E)
            System.out.println("scale " + a + " " + b + " " + c + " = " + scale(a, b, c));
    }
}
