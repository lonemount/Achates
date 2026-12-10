// achates-fixture
// source: jvm-spec
// feature: NamesJavaClass
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: div(II)I
// method: rem(II)I
// method: divLong(JJ)J
// method: remLong(JJ)J
// method: add(II)I
// method: mixed(III)I
// method: widen(I)J
// method: Java#idiv(II)I
// method: Java#irem(II)I
// method: Java#ldiv(JJ)J
// method: Java#lrem(JJ)J
// method: Java#iadd(II)I
// method: Java#ineg(I)I
// method: Java#i2l(I)J
// method: Java#quot(II)I

package spec;

// A class `spec.Java` whose methods have the names and the Lean types of the runtime's operations: `idiv(II)I` is
// `JInt -> JInt -> JResult JInt`, exactly what `Java.idiv` is. Inside `def spec.NamesJavaClass.div`, Lean looks a name up in the open
// namespaces first (`spec.NamesJavaClass`, `spec`), so an unqualified `Java.idiv` is `spec.Java.idiv` and the model computes the
// helper's answer; `Java.quot` divides, and the same happens inside it (`docs/naming.md`, "Generated code": every global is written from the root). The JVM calls `a / b`, not the
// helper. The helper's bodies differ from the operation they are named after, so a capture shows in every row. No branch, no call.
public final class NamesJavaClass {
    static int div(int a, int b) { return a / b; }
    static int rem(int a, int b) { return a % b; }
    static long divLong(long a, long b) { return a / b; }
    static long remLong(long a, long b) { return a % b; }
    static int add(int a, int b) { return a + b; }
    static int mixed(int a, int b, int c) { return -(a * b) + (c << 2); }
    static long widen(int a) { return a; }
}

final class Java {
    static int idiv(int a, int b) { return a - b; }
    static int irem(int a, int b) { return a + b; }
    static long ldiv(long a, long b) { return a * b; }
    static long lrem(long a, long b) { return a ^ b; }
    static int iadd(int a, int b) { return a - b - 1; }
    static int ineg(int a) { return a; }
    static long i2l(int a) { return 7L; }
    static int quot(int a, int b) { return a / b; }
}
