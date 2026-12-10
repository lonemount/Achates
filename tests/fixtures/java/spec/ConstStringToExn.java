// achates-fixture
// source: jvm-spec
// feature: ConstStringToExn
// compilers: javac, ecj
// milestone: M4
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// `ldc` of a String constant whose only use is the argument of an exception constructor, `(Ljava/lang/String;)V`
// (docs/ir-spec.md L29, L35). The model drops the message: an exception is its class and nothing else (D11). Each method
// throws under a condition, so both the throwing and the returning paths run. The constants are chosen to be awkward in
// a class file: empty, with a quote, a backslash, a newline, a character above 0x7f, a NUL (modified UTF-8 writes it as
// two bytes), a supplementary character (a surrogate pair), and one lone surrogate. None of them is ever read.
public final class ConstStringToExn {
    static int check(int n) {
        if (n < 0) throw new IllegalArgumentException("negative");
        return n;
    }
    static int twoMessages(int a, int b) {
        if (a < 0) throw new IllegalArgumentException("a is negative");
        if (b < 0) throw new IllegalStateException("b is negative");
        return a + b;
    }
    static int sameTextTwice(int n) {
        if (n == 1) throw new UnsupportedOperationException("same");
        if (n == 2) throw new RuntimeException("same");
        return n;
    }
    static int noMessage(int n) {
        if (n == 0) throw new IllegalArgumentException();
        return n;
    }
    static int emptyMessage(int n) {
        if (n == 0) throw new IllegalStateException("");
        return n;
    }
    static int oddText(int n) {
        if (n == 1) throw new UnsupportedOperationException("quote \" backslash \\ newline \n tab \t");
        if (n == 2) throw new ArithmeticException("e-acute é snowman ☃");
        if (n == 3) throw new IllegalStateException("nul \u0000 in the middle");
        if (n == 4) throw new IndexOutOfBoundsException("pair 😀 end");
        if (n == 5) throw new NullPointerException("lone \uD800 surrogate");
        return n;
    }
    static void inLoop(int[] a) {
        for (int i = 0; i < a.length; i++) {
            if (a[i] < 0) throw new ArrayIndexOutOfBoundsException("element is negative");
        }
    }
}
