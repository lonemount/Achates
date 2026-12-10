// achates-fixture
// source: jvm-spec
// feature: KtSealedInductive
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: tricky:sealed-class, rule:type-classes
// method: isNum(Lspec/Expr;)Z
// method: isBin(Lspec/Expr;)Z
// method: isAdd(Lspec/Expr;)Z
// method: eval(Lspec/Expr;)J
// method: binKind(Lspec/Expr;)I
// method: binEval(Lspec/Bin;)J
// method: leftOf(Lspec/Expr;)I
// method: upcast(Lspec/Add;)Lspec/Expr;
// method: mkNum(I)Lspec/Expr;
// method: mkAdd(II)Lspec/Bin;
// method: passBin(Lspec/Expr;)I

package spec

// A sealed class with an intermediate sealed class: `Expr` permits `Num` and `Bin`, `Bin` permits `Add` and `Mul`. Both are abstract with a
// `PermittedSubclasses` attribute, every leaf is `final`: one closed tree of docs/ir-spec.md 2.6.1 whose nodes are `Expr` and `Bin` and
// whose variants are `Num`, `Add` and `Mul` (variants with `Int` and with `Long` fields). No node declares an instance field and every
// variant is a value class, so both nodes are types (docs/ownership.md 3.1): the model of `Expr` is an inductive with a case for
// each of the three variants (an intermediate node's variants are in place). The IR's `test` of 3.2.4 takes a node or a variant as its
// class: `isNum`, `isBin` (a test against the intermediate node), `isAdd`; `eval`, `binKind` (a test of `Bin` and then of `Add` inside it)
// and `leftOf` narrow after the test; `binEval` takes the intermediate node as its parameter; `upcast`, `mkNum` and `mkAdd` return a
// fresh variant as a node (an upcast `checkcast` to a node that is above the class writes no statement; the model injects the
// variant into the inductive). Every method is ACCEPT with `closed_world` listed, and the model must tell the variants apart exactly
// as the JVM does (the input builder builds each variant in turn through the variants' `gen` hooks). A recursive tree (a variant with a field of its node's type)
// is not here: it stays open (ownership 10, M6-T4a-f1).

sealed class Expr

class Num(@JvmField val v: Int) : Expr() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Num = Num(seed)
    }
}

sealed class Bin : Expr()

class Add(@JvmField val l: Int, @JvmField val r: Int) : Bin() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Add = Add(seed, seed * 3)
    }
}

class Mul(@JvmField val l: Long, @JvmField val r: Long) : Bin() {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Mul = Mul(seed.toLong(), seed.toLong() shl 20)
    }
}

fun isNum(e: Expr): Boolean = e is Num

fun isBin(e: Expr): Boolean = e is Bin

fun isAdd(e: Expr): Boolean = e is Add

fun eval(e: Expr): Long {
    if (e is Num) return e.v.toLong()
    if (e is Add) return (e.l + e.r).toLong()
    if (e is Mul) return e.l * e.r
    return 0L
}

fun binKind(e: Expr): Int {
    if (e is Bin) {
        if (e is Add) return 1
        return 2
    }
    return 0
}

fun binEval(b: Bin): Long {
    if (b is Add) return (b.l + b.r).toLong()
    if (b is Mul) return b.l * b.r
    return 0L
}

fun leftOf(e: Expr): Int {
    if (e is Add) return e.l
    return -1
}

fun upcast(a: Add): Expr = a

fun mkNum(v: Int): Expr = Num(v)

fun mkAdd(l: Int, r: Int): Bin = Add(l, r)

fun passBin(e: Expr): Int = binKind(e) + (if (e is Bin) 10 else 0)
