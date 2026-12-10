package review;

// Reviewer program (M3-T3b, question 5 of the request; no fixture header). `f(int[])` and `f(int[][])` are overloads whose
// descriptors hold an array type. Until M4-T4b docs/naming.md ("Overloads") had no letter for `[` and the checker refused the
// whole document; since M4-T4b the suffix is the descriptors verbatim, quoted by rule 2: `«f_[I_I»` and `«f_[[I_I»`, and `g`
// keeps its plain name. The pin in expected/ has the three entries (the M4-T4b reviewer step derived them from the text).
public class Overload {
    static int f(int[] a) { return a.length; }
    static int f(int[][] m) { return m.length; }
    static int g(int k) { return k + 1; }
}
