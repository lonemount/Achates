// achates-fixture
// source: jvm-spec
// feature: NamesLeanKeywordParams
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Parameters and locals that are words of Lean (`docs/naming.md`, "Names", rule 2: written between guillemets). Each is a legal
// Java identifier and a token of Lean, so a model that writes `fun end => end` is a parse error. The bodies use each name in a
// way that a mix-up of two names changes the answer (`end - 2 * fun` is not `fun - 2 * end`). No branch, no call.
public final class NamesLeanKeywordParams {
    static int endFun(int end, int fun) { return end - 2 * fun; }
    static int defLet(int def, int let) { return def * 3 + let; }
    static int matchWith(int match, int with) { return match - with + 7; }
    static long atFrom(long at, long from) { return at - 5L * from; }
    static int whereThen(int where, int then) {
        int show = where + then;
        return show - then * 2;
    }
    static int openTheorem(int open, int theorem) { return (open ^ theorem) + open; }
    static int instanceStructure(int instance, int structure, int namespace) { return instance - structure + 2 * namespace; }
    static int typeSortProp(int Type, int Sort, int Prop) { return Type * 100 + Sort * 10 + Prop; }
    static long keywordLocals(long a, long b) {
        long end = a * 3L;
        long fun = b - end;
        long let = end ^ fun;
        return let + a;
    }
    static int keywordDivision(int end, int fun) { return end / fun; }
    static int keywordRem(int end, int fun) { return end % fun; }
    static long keywordDivisionLong(long end, long fun) { return end / fun; }
    static long keywordRemLong(long end, long fun) { return end % fun; }
}
