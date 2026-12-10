// achates-fixture
// source: jvm-spec
// feature: NamesRuntimeRenameClash
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// A variable named like a global gets a `_` appended (`Java` is `Java_`); if that spelling is taken by another variable of the
// method, a `_` is appended until it is free (`docs/naming.md`, "Names", "Variables"). Here the other variable is a parameter
// or a local that is really called `Java_`. Each body weighs its variables differently, so a swap changes the answer.
public final class NamesRuntimeRenameClash {
    static int javaPair(int Java, int Java_) { return Java * 5 + Java_; }
    static int javaTriple(int Java, int Java_, int Java__) { return Java - Java_ * 2 + Java__ * 3; }
    static int javaDivision(int Java, int Java_) { return Java / Java_; }
    static int boolPair(int Bool, int Bool_) { return Bool - Bool_ * 4; }
    static long localAndParam(long a, long Java_) {
        long Java = a * 3L;
        return Java - Java_ * 2L;
    }
    static int bothLocals(int a, int b) {
        int Java = a + 7;
        int Java_ = b - 7;
        return Java * 2 - Java_;
    }
    static long bridgeChain(long Bridge, long Bridge_, long Bridge__) { return Bridge + 2L * Bridge_ + 3L * Bridge__; }
}
