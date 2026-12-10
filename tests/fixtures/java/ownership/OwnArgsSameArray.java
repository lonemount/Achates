// achates-fixture
// source: ownership-rule
// feature: OwnArgsSameArray
// compilers: javac, ecj
// milestone: M4
// covers: rule:call-sites
// method: copy
// verdict: ACCEPT
// evidence: diff+monitor
// method: copySame
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameArrayDriver#run
// method: selfCopy
// verdict: REJECT
// reason: ALIAS_ARGS
// evidence: monitor
// witness: OwnArgsSameArrayDriver#run

package ownership;

// `copy(a, a)` where `copy` writes its first argument and reads its second: one array under two names (docs/ownership.md section
// 11 example 15: `callCopySame`). `selfCopy` passes the array of one field twice. `copy` by itself is accepted. `copy` stores the
// second cell plus one: a plain `a[i] = b[i]` through one array writes a cell onto itself, changes nothing, and so gives check (5)
// (fixture-format 6.2: a shared object whose own cells differ at return) nothing to see; with the `+ 1` the shared array changes.
public final class OwnArgsSameArray {
    int[] w;

    OwnArgsSameArray() { this.w = new int[4]; }

    static void copy(int[] a, int[] b, int i) { a[i] = b[i] + 1; }

    static void copySame(int[] a, int i) { copy(a, a, i); }

    void selfCopy(int i) { copy(this.w, this.w, i); }
}

final class OwnArgsSameArrayDriver {
    static void run() {
        int[] a = new int[4];
        a[1] = 5;
        OwnArgsSameArray.copySame(a, 1);
        if (a[1] != 6) { throw new IllegalStateException("copySame"); }
        OwnArgsSameArray o = new OwnArgsSameArray();
        o.w[2] = 6;
        o.selfCopy(2);
        if (o.w[2] != 7) { throw new IllegalStateException("selfCopy"); }
    }
}
