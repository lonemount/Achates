// achates-fixture
// source: jvm-spec
// feature: ThrowNameGrammar
// compilers: kotlinc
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

package spec

// Twin of the Java file: a thrown class whose name the value format cannot spell (a non-ASCII letter) is an analysed throwable class
// that can be written and is not a modeled exception class, so its `new` and its constructor are refused (docs/ir-spec.md 2.6, L35).
// The names `$Dollar_Err`, `_Under` and the nested `Holder.In` (binary name `spec.Holder$In`) are in the grammar and accepted.
// `_Under` takes a `String?`: a non-null parameter makes kotlinc write an `Intrinsics` call, and the constructor is then not
// trivial (L35).
fun dollar(x: Int): Int = throw `$Dollar_Err`()

fun underscore(x: Int): Int = throw _Under("u")

fun nested(x: Int): Int = throw Holder.In()

fun conditional(x: Int): Int {
    if (x < 0) throw `$Dollar_Err`()
    return x
}

fun unicode(x: Int): Int = throw Überlauf()

fun unicodeMessage(x: Int): Int = throw Überlauf("overflow")

fun unicodeGuard(x: Int): Int {
    if (x > 100) throw Fehlér()
    return x
}

class Holder {
    class In : IllegalStateException()
}

class `$Dollar_Err` : RuntimeException()

class _Under(m: String?) : IllegalArgumentException(m)

class Überlauf : ArithmeticException {
    constructor() : super()
    constructor(m: String) : super(m)
}

class Fehlér : RuntimeException()
