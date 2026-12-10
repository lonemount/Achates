import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

// Review set M8-T3a: the JVM's results of the four theorems' methods, as Lean examples that derive the same result from each
// theorem. Each line instantiates the theorem at one input, discharges its `pre` by `decide` and then requires, by `decide`, that the
// theorem's own `spec` (or, for the equivalence, what its `fn` computes: ReviewM8T3a.euclid_gcd) at that input is the value the JVM
// returned.
// A Lean error on a line is an input in `pre` where the statement does not say what the method does, or an input the review expects in
// `pre` that the statement's `pre` leaves out.
//   java -cp <classes of tricky.AlgoGcdIter, tricky.RecursionGcd, tricky.AlgoWrapSum>:<this> Oracle3a [control]
// Prints the Lean lines (no header) on stdout; `control`: three lines that must fail instead (run.sh builds each alone).
// Inputs: fixed edge values, then pseudo-random ones from a fixed seed.
public final class Oracle3a {
    static final int MIN = Integer.MIN_VALUE, MAX = Integer.MAX_VALUE;

    static String bv(int x) { return Integer.toUnsignedString(x) + "#32"; }

    static String arr(int[] a) {
        StringBuilder b = new StringBuilder("(some ⟨[");
        for (int i = 0; i < a.length; i++) { if (i > 0) b.append(", "); b.append(bv(a[i])); }
        return b.append("], by decide⟩)").toString();
    }

    // The number of subtraction rounds gcdSubtract takes on positive a, b: the sum of Euclid's quotients.
    static long subtractRounds(int a, int b) {
        long x = a, y = b, n = 0;
        while (y != 0) { n += x / y; long t = x % y; x = y; y = t; }
        return n;
    }

    public static void main(String[] args) throws Exception {
        Class<?> iter = Class.forName("tricky.AlgoGcdIter"), rec = Class.forName("tricky.RecursionGcd"),
                wrap = Class.forName("tricky.AlgoWrapSum");
        Method euclid = iter.getDeclaredMethod("gcdEuclid", int.class, int.class);
        Method subtract = iter.getDeclaredMethod("gcdSubtract", int.class, int.class);
        Method gcd = rec.getDeclaredMethod("gcd", int.class, int.class);
        Method sum = wrap.getDeclaredMethod("sum", int[].class);
        for (Method m : new Method[] {euclid, subtract, gcd, sum}) m.setAccessible(true);

        // Nonnegative ints: 0, small values, both sides of 2^15 and 2^16, consecutive Fibonacci numbers (Euclid's longest runs),
        // 2^30, MAX - 1 and MAX.
        int[] edges = {0, 1, 2, 3, 6, 12, 18, 46340, 65536, 1 << 30, 1134903170, 1836311903, MAX - 1, MAX};
        Random rnd = new Random(20261026L);
        List<int[]> pairs = new ArrayList<>();
        for (int a : edges) for (int b : edges) pairs.add(new int[] {a, b});
        for (int i = 0; i < 24; i++) pairs.add(new int[] {rnd.nextInt(MAX), rnd.nextInt(1 << (1 + rnd.nextInt(30)))});

        String ge = "(ProofRegression.GcdIter.gcdEuclid_correct _ _ (by decide))";
        String se = "(ProofRegression.GcdSubtract.gcdSubtract_eq_gcdEuclid _ _ (by decide)).symm.trans ((ReviewM8T3a.euclid_gcd _ _)";
        if (args.length > 0 && args[0].equals("control")) {
            // Three lines that must not build: the JVM's result plus one at (12, 18); the JVM's result at (4, -6), outside `pre`,
            // where Java's `%` keeps the dividend's sign and the loop returns -2, not the gcd; gcdSubtract's result plus one at
            // (12, 18), through the equivalence.
            int r = (Integer) euclid.invoke(null, 12, 18);
            System.out.println("example : _root_.tricky.AlgoGcdIter.gcdEuclid " + bv(12) + " " + bv(18) + " = _root_.JResult.ok "
                + bv(r + 1) + " := " + ge + ".trans (congrArg _root_.JResult.ok (by decide))");
            int n = (Integer) euclid.invoke(null, 4, -6);
            System.out.println("example : _root_.tricky.AlgoGcdIter.gcdEuclid " + bv(4) + " " + bv(-6) + " = _root_.JResult.ok "
                + bv(n) + " := " + ge + ".trans (congrArg _root_.JResult.ok (by decide))");
            int s = (Integer) subtract.invoke(null, 12, 18);
            System.out.println("example : _root_.tricky.AlgoGcdIter.gcdSubtract " + bv(12) + " " + bv(18) + " = _root_.JResult.ok "
                + bv(s + 1) + " := " + se + ".trans (congrArg _root_.JResult.ok (by decide)))");
            return;
        }
        for (int[] p : pairs) {
            int r = (Integer) euclid.invoke(null, p[0], p[1]);
            System.out.println("example : _root_.tricky.AlgoGcdIter.gcdEuclid " + bv(p[0]) + " " + bv(p[1]) + " = _root_.JResult.ok "
                + bv(r) + " := " + ge + ".trans (congrArg _root_.JResult.ok (by decide))");
            int g = (Integer) gcd.invoke(null, p[0], p[1]);
            System.out.println("example : _root_.tricky.RecursionGcd.gcd " + bv(p[0]) + " " + bv(p[1]) + " = _root_.JResult.ok "
                + bv(g) + " := (ProofRegression.GcdRec.gcd_correct _ _ (by decide)).trans (congrArg _root_.JResult.ok (by decide))");
            // gcdSubtract on positive ints that end within a million rounds (the theorem says nothing about the time).
            if (p[0] > 0 && p[1] > 0 && subtractRounds(p[0], p[1]) <= 1_000_000) {
                int s = (Integer) subtract.invoke(null, p[0], p[1]);
                System.out.println("example : _root_.tricky.AlgoGcdIter.gcdSubtract " + bv(p[0]) + " " + bv(p[1])
                    + " = _root_.JResult.ok " + bv(s) + " := " + se + ".trans (congrArg _root_.JResult.ok (by decide)))");
            }
        }

        // Arrays (never null: the sum's `pre`): empty, one element at each edge, sums that wrap up, down and twice, then random ones.
        List<int[]> arrays = new ArrayList<>(List.of(
            new int[] {}, new int[] {0}, new int[] {MIN}, new int[] {MAX}, new int[] {-1}, new int[] {MAX, 1}, new int[] {MAX, 1, 5},
            new int[] {MIN, -1}, new int[] {MIN, MIN}, new int[] {MAX, MAX, MAX}, new int[] {MIN, MIN, MIN, MIN, 7},
            new int[] {-1, -1, -1, -1}, new int[] {1, 2, 3, 4, 5, 6, 7, 8, 9, 10}, new int[] {MAX, MIN, MAX, MIN, -3}));
        for (int i = 0; i < 12; i++) {
            int[] a = new int[rnd.nextInt(40)];
            for (int j = 0; j < a.length; j++) a[j] = rnd.nextInt();
            arrays.add(a);
        }
        for (int[] a : arrays) {
            int r = (Integer) sum.invoke(null, (Object) a);
            System.out.println("example : _root_.tricky.AlgoWrapSum.sum " + arr(a) + " = _root_.JResult.ok " + bv(r)
                + " := (ProofRegression.WrapSum.sum_correct _ (by decide)).trans (congrArg _root_.JResult.ok (by decide))");
        }
    }
}
