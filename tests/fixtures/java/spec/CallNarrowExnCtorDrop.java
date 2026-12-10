// achates-fixture
// source: jvm-spec
// feature: CallNarrowExnCtorDrop
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: takeByte
// method: takeBool
// method: plainByte
// method: modeledDropThenByte
// method: modeledDropThenBool
// method: dropThenByte
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenBool
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenBoth
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/Throwable;)V
// evidence: none
// method: dropThenByteMsg
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL:java.lang.IllegalStateException#<init>(Ljava/lang/String;Ljava/lang/Throwable;)V, UNSUPPORTED_INSN:ldc
// evidence: none

package spec;

// An exception that is made and never thrown (`new E(...);` as a statement: `new`, `dup`, the arguments, `invokespecial`, `pop`) is an
// exception entry that `pop` drops (docs/ir-spec.md L35). The constructor is modeled only for `()V` and `(String)V`; any other
// descriptor, here `IllegalStateException(Throwable)`, has no model, so the method is refused with `UNKNOWN_EXTERNAL` and the
// callee's id, and the entry stays uninitialized until the `pop`. A call that follows is still judged as L19 asks: a `byte` or a
// `boolean` argument is linked when the IR shows it in range (3.2.3), and the refused constructor must not change that. Each caller
// here narrows its argument (`(byte) x`, `x > 0`), so the only reason is the constructor's.
// `dropThenByteMsg` uses `("m", null)`: its `ldc` is not followed by a modeled `(String)V` constructor, which is the only place L29 and L35
// take an `ldc` of a `String`, so `UNSUPPORTED_INSN:ldc` is a second reason beside the constructor's.
// ACCEPT, the near-misses: `plainByte` has no exception at all; `modeledDropThenByte` and `modeledDropThenBool` drop an exception
// made with the constructor `(String)V`, which is modeled, and then make the same narrow calls.
public final class CallNarrowExnCtorDrop {
    static int takeByte(byte b) { return b; }
    static int takeBool(boolean z) { return z ? 1 : 0; }

    static int plainByte(int x) { return takeByte((byte) x); }
    static int modeledDropThenByte(int x) {
        new IllegalStateException("m");
        return takeByte((byte) x);
    }
    static int modeledDropThenBool(int x) {
        new IllegalStateException("m");
        return takeBool(x > 0);
    }
    static int dropThenByte(int x) {
        new IllegalStateException((Throwable) null);
        return takeByte((byte) x);
    }
    static int dropThenBool(int x) {
        new IllegalStateException((Throwable) null);
        return takeBool(x > 0);
    }
    static int dropThenBoth(int x) {
        int a = takeByte((byte) x);
        new IllegalStateException((Throwable) null);
        return a + takeBool(x > 0);
    }
    static int dropThenByteMsg(int x) {
        new IllegalStateException("m", null);
        return takeByte((byte) x);
    }
}
