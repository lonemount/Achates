// achates-fixture
// source: jvm-spec
// feature: NamesRuntimeClasses
// compilers: javac, ecj
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor
// method: div(II)I
// method: JInt#f(I)I
// method: JLong#f(J)J
// method: Bool#f(II)I
// method: JResult#ok(I)I
// method: JResult#f(II)I
// method: Unit#f(I)I
// method: List#f(I)I
// method: IO#f(II)I
// method: Bridge#respond(II)I
// method: Bridge#serve(I)I
// method: UInt32#f(I)I

package spec;

// Classes named like the types and modules that generated code uses (`docs/naming.md`, "Generated code": `JInt`, `JLong`, `Bool`,
// `JResult`, `Unit`, `List`, `IO`, `Bridge`, `UInt32`), each in the package `spec`, so their Lean names are `spec.JInt.f` and
// so on and the runtime's `_root_.JInt` is another name. The emitter writes every global from the root, so none is hidden.
// `JResult#ok` and `Bridge#respond` carry the names of runtime definitions (`.ok` of the result type, `Bridge.respond`).
// The primary class divides, which uses `Java.idiv`, `JResult` and `Bridge` in the model of `div`. No branch, no call.
public final class NamesRuntimeClasses {
    static int div(int a, int b) { return a / b; }
}

final class JInt {
    static int f(int a) { return a + 1; }
}

final class JLong {
    static long f(long a) { return a + 2L; }
}

final class Bool {
    static int f(int a, int b) { return a - b; }
}

final class JResult {
    static int ok(int a) { return a * 3; }
    static int f(int a, int b) { return a / b; }
}

final class Unit {
    static int f(int a) { return a ^ 5; }
}

final class List {
    static int f(int a) { return a << 1; }
}

final class IO {
    static int f(int a, int b) { return a % b; }
}

final class Bridge {
    static int respond(int a, int b) { return a * b; }
    static int serve(int a) { return -a; }
}

final class UInt32 {
    static int f(int a) { return a >>> 4; }
}
