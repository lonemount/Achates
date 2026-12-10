// achates-fixture
// source: jvm-spec
// feature: ThrowNameGrammar
// compilers: javac, ecj
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: dollar
// method: underscore
// method: nested
// method: conditional
// method: unicode
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Überlauf;, UNKNOWN_EXTERNAL:spec.Überlauf#<init>()V
// evidence: none
// method: unicodeMessage
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Überlauf;, UNKNOWN_EXTERNAL:spec.Überlauf#<init>(Ljava/lang/String;)V
// evidence: none
// method: unicodeGuard
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Fehlér;, UNKNOWN_EXTERNAL:spec.Fehlér#<init>()V
// evidence: none

package spec;

// The class of a thrown exception is all that the model keeps of it, so the value format must be able to spell the class name
// (docs/promise/same-behavior.md 2; docs/ir-spec.md 2.6, L35): a modeled exception class has a binary name of ASCII identifier
// segments `[A-Za-z_$][A-Za-z0-9_$]*` joined by single dots (docs/value-format.md section 7). Java allows other letters in a name, and
// 2.2 allows them in an id, so `Überlauf` is an analysed throwable class that can be written and is not modeled: its `new` is
// `UNSUPPORTED_TYPE` with the class's descriptor, and the call of its constructor has no model (`UNKNOWN_EXTERNAL`, the callee's id). The
// class is otherwise as plain as `AppExn` of `ThrowAppExn`, which is accepted: the name is the only difference.
// ACCEPT, the near-misses that the grammar does allow: `$Dollar_Err` (a `$` first, a `_` inside), `_Under` (a `_` first), the nested
// class `Holder.In`, binary name `spec.ThrowNameGrammar$In`, and a conditional throw of one of them.
public final class ThrowNameGrammar {
    static int dollar(int x) { throw new $Dollar_Err(); }
    static int underscore(int x) { throw new _Under("u"); }
    static int nested(int x) { throw new In(); }
    static int conditional(int x) {
        if (x < 0) throw new $Dollar_Err();
        return x;
    }
    static int unicode(int x) { throw new Überlauf(); }
    static int unicodeMessage(int x) { throw new Überlauf("overflow"); }
    static int unicodeGuard(int x) {
        if (x > 100) throw new Fehlér();
        return x;
    }

    static final class In extends IllegalStateException {
        In() { super(); }
    }
}

final class $Dollar_Err extends RuntimeException {
    $Dollar_Err() { super(); }
}

final class _Under extends IllegalArgumentException {
    _Under(String m) { super(m); }
}

final class Überlauf extends ArithmeticException {
    Überlauf() { super(); }
    Überlauf(String m) { super(m); }
}

final class Fehlér extends RuntimeException {
    Fehlér() { super(); }
}
