// achates-fixture
// source: jvm-spec
// feature: NamesRuntimeParams
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

package spec;

// Parameters and locals named like the globals that generated code uses (`docs/naming.md`, "Names", "Variables": `Java`, `JResult`,
// `JExn`, `JInt`, `JLong`, `JByte`, `JShort`, `JChar`, `JBool`, `Bool`, `Unit`, `Bridge`). The divisions are there because a
// model that wrote a local `Java` unqualified would hide `Java.idiv`. No branch, no call.
public final class NamesRuntimeParams {
    static int divJava(int Java, int JInt) { return Java / JInt; }
    static int remBridge(int Bridge, int Bool) { return Bridge % Bool; }
    static long divLong(long JLong, long JResult) { return JLong / JResult; }
    static long remLong(long Unit, long JExn) { return Unit % JExn; }
    static int allTypes(int JByte, int JShort, int JChar, int JBool, int Unit, int JExn) {
        return JByte + 3 * JShort - (JChar << 2) + (JBool ^ Unit) - JExn;
    }
    static long localsJava(long a, long b) {
        long Java = a * 31L;
        long Bridge = Java - b;
        return Java ^ Bridge;
    }
    static int localDivision(int a, int b) {
        int Java = a + 1;
        int JInt = b - 1;
        return Java / JInt;
    }
    static int widen(int Bool, int JResult) { return (int) ((long) Bool * JResult); }
}
