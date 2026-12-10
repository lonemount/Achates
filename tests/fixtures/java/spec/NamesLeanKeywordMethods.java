// achates-fixture
// source: jvm-spec
// feature: NamesLeanKeywordMethods
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Method names that are words of Lean: `spec.NamesLeanKeywordMethods.end` is written `spec.NamesLeanKeywordMethods.«end»`
// (`docs/naming.md`, "Names", rule 2). Each is a legal Java method name. Every method has a different body, so the registry
// entry of one cannot be answered by another. No branch, no call.
public final class NamesLeanKeywordMethods {
    static int end(int a) { return a + 1; }
    static int fun(int a) { return a * 2; }
    static int def(int a) { return a - 3; }
    static int let(int a) { return a ^ 5; }
    static int match(int a) { return a << 1; }
    static int with(int a) { return a >> 1; }
    static int at(int a) { return -a; }
    static int from(int a) { return a & 12; }
    static int where(int a) { return a | 3; }
    static int then(int a) { return ~a; }
    static int show(int a) { return a >>> 3; }
    static int open(int a) { return a * a; }
    static long theorem(long a) { return a + 100L; }
    static long Type(long a) { return a * 7L; }
    static long Prop(long a) { return a - 11L; }
    static long Sort(long a) { return a ^ 0x55L; }
    static int instance(int a, int b) { return a / b; }
    static int structure(int a, int b) { return a % b; }
}
