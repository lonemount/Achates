// achates-fixture
// source: promoted:review-M1-T1a
// feature: Sort
// compilers: javac
// milestone: M1
// verdict: ACCEPT
// evidence: diff+monitor

package review;

// Reviewer fixture (M1-T1a): the order of `methods` is the order of the UTF-8 bytes of the ids
// (section 2.1). U+FF21 (Ａ, three UTF-8 bytes) sorts before U+1D465 (𝑥, four bytes); a sort by
// UTF-16 units (`String.compareTo`) puts 𝑥 first, because its surrogate pair starts at U+D835.
// The overloads of `f` pin `)` before `I` and `I` before `J` inside the descriptor. javac only:
// the expected document names one compiler.
public class Sort {
    public static int Ａ() { return 1; }
    public static int 𝑥() { return 2; }
    public static int z() { return 3; }
    public static int $() { return 4; }
    public static int f() { return 5; }
    public static int f(int a) { return a; }
    public static long f(long a) { return a; }
    public static int f(int a, int b) { return a - b; }
    public static long f(int a, long b) { return b; }
}
