// achates-fixture
// source: promoted:review-M1-S1
// feature: LeanNames
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor
package review;

// Reviewer fixture (M1-S1): names that meet docs/naming.md's rules end to end (lifter, emitter, build of the generated
// package, differential run). Method names that are tokens of Lean (`end`, `at`, `Type`), parameters that are tokens (`fun`,
// `def`, `by`, `in`, `let`, `Prop`, `Sort`, `theorem`, `have`, `show`, `from`, `with`, `where`, `match`, `open`, `calc`,
// `example`, `structure`, `inductive`, `universe`, `variable`, `namespace`, `mutual`, `partial`, `local`, `omit`, `then`),
// parameters named like the globals the generated text uses (`Java`, `JInt`, `Bool`, `Unit`, `Bridge`, and `Java_` beside
// `Java`), parameters named like the temporaries of divisions (`q1`, `r1`, `q2`), methods that hold one of the four words
// (`sorry`, `unsafeAdd`, `axiom`, `implemented_by`, `Sorry`), four overloads of `f`, and a method of twelve parameters of all
// three types (the argument product of the entry; its booleans are copied and never read). Every method is straight-line; the JVM is the judge of each.
public class LeanNames {
    public static int end(int fun, int def) { return fun + def; }
    public static int at(int by, int in) { return by - in; }
    public static long Type(long Prop, long Sort) { return Prop ^ Sort; }
    public static int tokens1(int let, int theorem, int have, int show, int from) { return let + theorem * have - show ^ from; }
    public static int tokens2(int with, int where, int match, int open, int calc) { return with | where & match ^ open - calc; }
    public static long tokens3(long example, long structure, long inductive, long universe) { return example * structure + inductive - universe; }
    public static int tokens4(int variable, int namespace, int mutual, int partial, int local, int omit, int then) {
        int x = variable + namespace;
        x ^= mutual * partial;
        x -= local | omit;
        return x & then;
    }
    public static int globals(int Java, int JInt, int Bool, int Unit, int Bridge) { return Java + JInt * Bool - Unit ^ Bridge; }
    public static int globalsTaken(int Java, int Java_) { return Java - Java_; }
    public static long globalsLong(long JLong, long JResult, long JExn) { return JLong + JResult * JExn; }
    public static boolean globalsBool(boolean JBool, boolean Bool) { return JBool ^ Bool; }
    public static int quotientNames(int q1, int r1, int b) { return q1 / b + r1 % b; }
    public static int quotientTaken(int q2, int b) { return (q2 / b) / (q2 / b | 1); }
    public static int remainderTaken(int r1, int r2, int b) { return (r1 % b) % (r2 % b | 1); }
    public static int sorry(int a) { return a + 1; }
    public static int Sorry(int a) { return a + 2; }
    public static int unsafeAdd(int a, int b) { return a + b; }
    public static long axiom(long a) { return -a; }
    public static int implemented_by(int a) { return a * 2; }
    public static int f(int a) { return a; }
    public static long f(long a) { return a; }
    public static int f(int a, int b) { return a ^ b; }
    public static boolean f(boolean a) { return a; }
    public static long many(int a, long b, boolean c, int d, long e, boolean f, int g, long h, boolean i, int j, long k, boolean l) {
        long s = a + b;
        s += d + e;
        return s + g + h + j + k;
    }
}
