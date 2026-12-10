// achates-fixture
// source: promoted:review-M3-T3b
// feature: OverloadScalar
// compilers: javac, ecj
// milestone: M3
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:params-borrowed
// method: f(I)I
// method: f(IJ)I
// method: f(Z)I
// method: g(I)I
// method: g(II)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -3..40
// covers: rule:callee-models
// method: h(I)I
// verdict: ACCEPT
// evidence: diff+monitor
// bound: k in -3..40
// covers: rule:null-elements
package review;

// Reviewer fixture (M3-T3b, question 5 of the request: the `lean` member, docs/naming.md "Overloads"). The three `f`s
// are overloads whose descriptors hold only I, J and Z, the letters the text spells: each accepted one gets the suffix
// (`f_I_I`, `f_IJ_I`, `f_Z_I`; the pins carry them). `g(I)I` and `g(II)I` are accepted (`g(II)I` was rejected through `h` until M6-T1a's text): each
// needs its suffix, because whether a name needs one depends on every method of the document, accepted or not.
// Overload.java beside this file has an overload with an array type, for which the text has no letter: that document
// is refused as a whole (no manifest), as the pin says.
public class OverloadScalar {
    static int f(int k) { return k + 1; }
    static int f(int k, long l) { return k + (int) l; }
    static int f(boolean z) { return z ? 1 : 0; }
    static int g(int k) { return k * 2; }
    static int g(int k, int j) { return h(k) + j; }
    static int h(int k) {
        int[] t = null;
        if (k > 0) {
            t = new int[k];
        }
        return t == null ? 0 : t[0];
    }
}
