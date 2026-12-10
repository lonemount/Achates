import java.lang.reflect.InvocationTargetException;
import java.lang.reflect.Method;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/**
 * Reviewer's JVM oracle for M8-T3c (no achates-fixture marker: a driver). Runs the three target methods of
 * tests/fixtures/java/tricky/{AlgoPrecondition,AlgoBinSearch,AlgoNestedLoops}.java, compiled by javac, on edge inputs,
 * and prints a Lean module whose `decide`s state that each statement's pre and post agree with the JVM there:
 *  - dotPrefix: dotPrefixPre a b holds exactly when the JVM's dotPrefix(a, b) returns;
 *  - search: nonNullPre holds exactly when the JVM's search returns; sortedPre is the JVM's signed sortedness; on a
 *    sorted array, searchPost a key r holds exactly when r is a right answer as tests/fixtures/proof-targets.md says it
 *    (an index holding key, or -(p + 1) for the insertion point 0 <= p <= length), for the JVM's answer and its neighbours;
 *  - triSum: the post `fun n r => r = BitVec.ofNat 32 (pairSum n.toInt.toNat)` holds at n and the JVM's triSum(n).
 * The driver also checks, on the JVM, that the methods meet the target's sentences (exit 1 otherwise).
 * Usage: java -cp <classes>:<this> Oracle3c > Oracle.lean
 */
public final class Oracle3c {
    static final StringBuilder out = new StringBuilder();
    static int failures = 0;

    static void fail(String m) { System.err.println("Oracle3c: " + m); failures++; }

    static String lit(int v) { return v < 0 ? "(BitVec.ofInt 32 (" + v + "))" : v + "#32"; }

    static String arr(int[] a) {
        if (a == null) return "none";
        StringBuilder b = new StringBuilder("some ⟨[");
        for (int i = 0; i < a.length; i++) { if (i > 0) b.append(", "); b.append(lit(a[i])); }
        return b.append("], by decide⟩").toString();
    }

    /** Each array is a named Lean definition, written once: a literal's length proof per case is too slow to elaborate. */
    static final java.util.Map<String, String> names = new java.util.LinkedHashMap<>();
    static final StringBuilder defs = new StringBuilder();

    static String ref(int[] a) {
        if (a == null) return "none";
        String key = java.util.Arrays.toString(a);
        String n = names.get(key);
        if (n == null) {
            n = "arr" + names.size();
            names.put(key, n);
            defs.append("/-- ").append(key).append(" -/\ndef ").append(n).append(" : JArrayRef JInt := ").append(arr(a)).append("\n");
        }
        return n;
    }

    static String show(int[] a) { return a == null ? "null" : java.util.Arrays.toString(a); }

    /** The outcome of a reflective call: the int result, or the exception's class name. */
    record Outcome(Integer value, String thrown) {}

    static Outcome call(Method m, Object... args) throws IllegalAccessException {
        try {
            return new Outcome((Integer) m.invoke(null, args), null);
        } catch (InvocationTargetException e) {
            return new Outcome(null, e.getCause().getClass().getName());
        }
    }

    static boolean sortedSigned(int[] a) {
        for (int i = 0; i + 1 < a.length; i++) if (a[i] > a[i + 1]) return false;
        return true;
    }

    /** proof-targets.md's sentence for `search` on a sorted array: an index holding key, or -(p + 1) for p the insertion point. */
    static boolean rightAnswer(int[] a, int key, int r) {
        if (r >= 0) return r < a.length && a[r] == key;
        long p = -((long) r + 1);
        if (p > a.length) return false;
        for (int j = 0; j < a.length; j++) {
            if (j < p && !(a[j] < key)) return false;
            if (j >= p && !(a[j] > key)) return false;
        }
        return true;
    }

    public static void main(String[] args) throws Exception {
        Method dot = Class.forName("tricky.AlgoPrecondition").getDeclaredMethod("dotPrefix", int[].class, int[].class);
        Method search = Class.forName("tricky.AlgoBinSearch").getDeclaredMethod("search", int[].class, int.class);
        Method tri = Class.forName("tricky.AlgoNestedLoops").getDeclaredMethod("triSum", int.class);
        for (Method m : new Method[] {dot, search, tri}) m.setAccessible(true);
        int MIN = Integer.MIN_VALUE, MAX = Integer.MAX_VALUE;


        // dotPrefix: every pair from a small set of arrays, `null` included, and a few of one array passed twice.
        int[][] dArrs = {null, {}, {7}, {2, 3}, {1, 2, 3}, {MIN, MAX, -1}, {0, 0, 0, 0}};
        List<String> dCases = new ArrayList<>();
        int dOk = 0;
        for (int[] a : dArrs) for (int[] b : dArrs) {
            Outcome o = call(dot, a, b);
            boolean ok = o.thrown == null;
            boolean want = a != null && (b != null ? a.length <= b.length : a.length == 0);
            if (ok != want) fail("dotPrefix(" + show(a) + ", " + show(b) + ") " + (ok ? "returned" : "threw " + o.thrown));
            if (ok) dOk++;
            dCases.add("(" + ref(a) + ", " + ref(b) + ", " + ok + ")");
        }
        for (int[] a : dArrs) if (a != null) {
            Outcome o = call(dot, a, a);
            if (o.thrown != null) fail("dotPrefix(x, x) threw for " + show(a));
            dCases.add("(" + ref(a) + ", " + ref(a) + ", " + (o.thrown == null) + ")");
            dOk++;
        }
        out.append("/-- dotPrefix: (a, b, the JVM returned); ").append(dCases.size()).append(" cases, ").append(dOk)
            .append(" returned. -/\ndef dotCases : List (JArrayRef JInt × JArrayRef JInt × Bool) := [\n  ")
            .append(String.join(",\n  ", dCases)).append("]\n\n");
        out.append("theorem dot_pre_agrees : dotCases.all (fun (a, b, ok) =>\n"
            + "    decide (AlgoPreconditionDotPrefix.dotPrefixPre a b) == ok) = true := by decide +kernel\n\n");

        // search: sorted and unsorted arrays, and null.
        int[][] sorted = {{}, {7}, {1, 3, 5}, {-5, -1, 0, 3, 3, 9}, {MIN, -1, 0, MAX}, {2, 2, 2, 2},
            {0, 10, 20, 30, 40, 50, 60, 70}, {MIN, MIN, MAX, MAX}};
        int[][] unsorted = {{3, 1, 2}, {0, -1}, {MAX, MIN}, {5, 4, 3, 2, 1}, {1, 2, 3, 2}, {1, 3, 5, 0}};
        List<String> nCases = new ArrayList<>();
        Outcome on = call(search, null, 0);
        if (on.thrown == null) fail("search(null, 0) returned");
        nCases.add("(none, 0#32, " + (on.thrown == null) + ", false)");
        StringBuilder post = new StringBuilder();
        int pAll = 0, pTrue = 0;
        for (int[] a : sorted) {
            List<String> pCases = new ArrayList<>();
            Set<Integer> keys = new LinkedHashSet<>(List.of(MIN, MAX, 0));
            for (int v : a) { keys.add(v); if (v != MIN) keys.add(v - 1); if (v != MAX) keys.add(v + 1); }
            for (int key : keys) {
                Outcome o = call(search, a, key);
                if (o.thrown != null) { fail("search(" + show(a) + ", " + key + ") threw " + o.thrown); continue; }
                int r = o.value;
                nCases.add("(" + ref(a) + ", " + lit(key) + ", true, " + sortedSigned(a) + ")");
                if (!rightAnswer(a, key, r)) fail("search(" + show(a) + ", " + key + ") = " + r + " is not a right answer");
                Set<Integer> cands = new LinkedHashSet<>(List.of(r, r - 1, r + 1, -r - 1, 0, -1, a.length, -(a.length + 1),
                    -(a.length + 2), MIN, MAX));
                for (int c : cands) {
                    boolean want = rightAnswer(a, key, c);
                    if (want) pTrue++;
                    pCases.add("(" + lit(key) + ", " + lit(c) + ", " + want + ")");
                }
            }
            String n = ref(a);
            pAll += pCases.size();
            post.append("/-- search on ").append(show(a)).append(": (key, a candidate answer, it is right by proof-targets.md). -/\n")
                .append("def post_").append(n).append(" : List (JInt × JInt × Bool) := [\n  ")
                .append(String.join(",\n  ", pCases)).append("]\n\n")
                .append("theorem post_").append(n).append("_agrees : post_").append(n).append(".all (fun (key, r, right) =>\n")
                .append("    decide (AlgoBinSearchSearch.searchPost ").append(n).append(" key r) == right) = true := by decide +kernel\n\n");
        }
        for (int[] a : unsorted) for (int key : new int[] {MIN, 0, 2, MAX}) {
            Outcome o = call(search, a, key);
            if (o.thrown != null) fail("search(" + show(a) + ", " + key + ") threw " + o.thrown);
            nCases.add("(" + ref(a) + ", " + lit(key) + ", " + (o.thrown == null) + ", " + sortedSigned(a) + ")");
        }
        for (int key : new int[] {MIN, 2, MAX}) {
            Outcome o = call(search, null, key);
            if (o.thrown == null) fail("search(null, " + key + ") returned");
            nCases.add("(none, " + lit(key) + ", " + (o.thrown == null) + ", false)");
        }
        out.append("/-- search: (a, key, the JVM returned, a is sorted in the JVM's signed order). -/\n"
            + "def searchCases : List (JArrayRef JInt × JInt × Bool × Bool) := [\n  ")
            .append(String.join(",\n  ", nCases)).append("]\n\n");
        out.append("theorem search_pres_agree : searchCases.all (fun (a, key, ok, srt) =>\n"
            + "    decide (AlgoBinSearchSearch.nonNullPre a key) == ok &&\n"
            + "    decide (AlgoBinSearchSearch.sortedPre a key) == (ok && srt)) = true := by decide +kernel\n\n");
        out.append("/-! search on sorted arrays: ").append(pAll).append(" cases, ").append(pTrue).append(" right. For each key (every element,\n"
            + "each one less and one more, MIN_VALUE, MAX_VALUE, 0) the candidates are the JVM's answer r, r - 1, r + 1, -r - 1, 0, -1,\n"
            + "length, -(length + 1), -(length + 2), MIN_VALUE, MAX_VALUE. -/\n\n").append(post);

        // triSum: the post at the JVM's result, through the reviewer's closed form for the larger n.
        int[] ns = {MIN, -100, -1, 0, 1, 2, 3, 4, 5, 6, 10, 31, 64, 300, 430, 431, 432, 500, 1000, 4097, 20000};
        for (int n : ns) {
            Outcome o = call(tri, n);
            if (o.thrown != null) { fail("triSum(" + n + ") threw " + o.thrown); continue; }
            BigInteger exact = BigInteger.ZERO;
            for (long i = 0; i < n; i++) exact = exact.add(BigInteger.valueOf(i * (i * (i - 1) / 2)));
            if (exact.intValue() != o.value) fail("triSum(" + n + ") = " + o.value + ", the pair sum mod 2^32 is " + exact.intValue());
            out.append("example : ((fun n r => r = BitVec.ofNat 32 (AlgoNestedLoopsTriSum.pairSum n.toInt.toNat)) : JInt → JInt → Prop)\n    ").append(lit(n))
                .append(" ").append(lit(o.value)).append(" := by simp only [pairSum_eq_closed]; decide +kernel  -- n = ")
                .append(n).append(", exact sum ").append(exact).append("\n");
        }
        out.append("\nend ReviewM8T3c.Oracle\n");
        String head = "-- Generated by tests/fixtures/review/M8-T3c/java/Oracle3c.java from the JVM's runs. Do not edit.\n"
            + "import ReviewM8T3c.Read\n\nnamespace ReviewM8T3c.Oracle\nopen ProofRegression ReviewM8T3c\n\n";
        System.out.print(head + defs + "\n" + out);
        if (failures > 0) { System.err.println("Oracle3c: " + failures + " failure(s)"); System.exit(1); }
    }
}
