// achates-fixture
// source: jvm-spec
// feature: KtDataClass
// compilers: kotlinc
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor
// covers: rule:type-classes
// method: sumPt(Lspec/Pt;)I
// method: mkPt(II)Lspec/Pt;
// method: mid(Lspec/Seg;)I
// method: span(Lspec/Seg;)Lspec/Pt;
// method: bump(Lspec/Cell;)I
// method: mkWide(I)Lspec/Wide;
// method: same(Lspec/Pt;Lspec/Pt;)Z
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: hashOf(Lspec/Pt;)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: shown(Lspec/Pt;)Ljava/lang/String;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/String;, UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: tagHash(Lspec/Tagged;)I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models, rule:object-methods
// method: Pt#getX()I
// method: Pt#getY()I
// method: Pt#component1()I
// method: Pt#component2()I
// method: Pt#copy(II)Lspec/Pt;
// method: Pt#copy$default(Lspec/Pt;IIILjava/lang/Object;)Lspec/Pt;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: Pt#toString()Ljava/lang/String;
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: Pt#hashCode()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: Pt#equals(Ljava/lang/Object;)Z
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: rule:type-classes
// method: Seg#getA()Lspec/Pt;
// method: Seg#getB()Lspec/Pt;
// method: Seg#component1()Lspec/Pt;
// method: Seg#component2()Lspec/Pt;
// method: Seg#copy(Lspec/Pt;Lspec/Pt;)Lspec/Seg;
// method: Seg#copy$default(Lspec/Seg;Lspec/Pt;Lspec/Pt;ILjava/lang/Object;)Lspec/Seg;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, AMBIGUOUS_PATH
// evidence: none
// covers: rule:type-classes, rule:merge-paths
// method: Seg#toString()Ljava/lang/String;
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: Seg#hashCode()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: Seg#equals(Ljava/lang/Object;)Z
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, UNSUPPORTED_INSN:instanceof, UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:type-classes
// method: Wide#getN()I
// method: Wide#getF()J
// method: Wide#getOk()Z
// method: Wide#getB()B
// method: Wide#getS()S
// method: Wide#getC()C
// method: Wide#component1()I
// method: Wide#component2()J
// method: Wide#component3()Z
// method: Wide#component4()B
// method: Wide#component5()S
// method: Wide#component6()C
// method: Wide#copy(IJZBSC)Lspec/Wide;
// method: Wide#copy$default(Lspec/Wide;IJZBSCILjava/lang/Object;)Lspec/Wide;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: Wide#toString()Ljava/lang/String;
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: Wide#hashCode()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: Wide#equals(Ljava/lang/Object;)Z
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: rule:type-classes
// method: Cell#getV()I
// method: Cell#setV(I)V
// method: Cell#getW()J
// method: Cell#setW(J)V
// method: Cell#component1()I
// method: Cell#component2()J
// method: Cell#copy(IJ)Lspec/Cell;
// method: Cell#copy$default(Lspec/Cell;IJILjava/lang/Object;)Lspec/Cell;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: Cell#toString()Ljava/lang/String;
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: Cell#hashCode()I
// verdict: REJECT
// reason: UNKNOWN_EXTERNAL
// evidence: none
// covers: rule:callee-models
// method: Cell#equals(Ljava/lang/Object;)Z
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: rule:type-classes
// method: Tagged#getTag()I
// method: Tagged#hashCode()I
// verdict: REJECT
// reason: OBJECT_METHOD
// evidence: none
// covers: rule:object-methods
// method: Tagged#component1()I
// method: Tagged#copy(I)Lspec/Tagged;
// method: Tagged#copy$default(Lspec/Tagged;IILjava/lang/Object;)Lspec/Tagged;
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;
// evidence: none
// covers: rule:type-classes
// method: Tagged#toString()Ljava/lang/String;
// verdict: REJECT
// reason: INVOKEDYNAMIC, UNSUPPORTED_TYPE:Ljava/lang/String;
// evidence: none
// covers: rule:type-classes
// method: Tagged#equals(Ljava/lang/Object;)Z
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Ljava/lang/Object;, UNSUPPORTED_INSN:instanceof
// evidence: none
// covers: rule:type-classes

package spec

// A Kotlin data class is an ordinary class record (docs/ownership.md 3, "Data classes (M6, KD1)"): `Pt`, `Seg` (two `Pt`) and `Wide` (every scalar
// width) have only `final` fields of scalar or value-class type, so they are value classes; `Cell` has `var` fields, so it is an owned
// class. Their constructor, getters, `componentN` and `copy` are ordinary methods that read and store the fields or allocate, "no
// exemption for a generated method": each is ACCEPT. `copy$default` is the marker method of KD3 (`ACC_SYNTHETIC`, a static method of
// the name `$default` whose last parameter is an `Object` that no instruction names): lifted, but its own entry is REJECT with the
// marker descriptor `UNSUPPORTED_TYPE:Ljava/lang/Object;` (ownership 8, "Marker entries"). `Seg#copy$default` has a second reason of its own:
// its two reference parameters are reassigned from `this.a` and `this.b` on the arms where the mask bit is set, and are then passed to
// `copy`, so at the join each local holds the parameter's path on one arm and a field of `this` on the other: two paths, unusable at the call
// argument, `AMBIGUOUS_PATH` (section 4, "Join" and "Uses"; it is no marker rule, and the ints of `Pt`'s have no such local).
//
// The three generated `Object` methods are refused (KD4 and the lifter), each for the reason of its own bytecode:
//  - `toString()` is one `invokedynamic` (`makeConcatWithConstants`) returning a `String`: `INVOKEDYNAMIC` and `UNSUPPORTED_TYPE:Ljava/lang/String;`.
//  - `hashCode()` calls `Integer.hashCode`, `Long.hashCode`, ... or the `hashCode` of a field's class, no row of the table: the lifter
//    refuses it with `UNKNOWN_EXTERNAL`, so it is never lifted and KD4's own judgement does not apply to it.
//  - `equals(Object)` takes an `Object` (`UNSUPPORTED_TYPE:Ljava/lang/Object;`) and tests `instanceof` a class that is in no closed class
//    tree (`UNSUPPORTED_INSN:instanceof`, section 7); `Seg`'s also calls `Intrinsics.areEqual` on its two fields (`UNKNOWN_EXTERNAL`).
// `Tagged` declares `hashCode()I` itself as `tag`: nothing in it is refused by the lifter, so it is lifted, and the checker rejects the
// lifted instance method whose name and descriptor are `hashCode()I` with `OBJECT_METHOD` alone (ownership 6, `object-methods`:
// "reports OBJECT_METHOD, once, with no detail, at or line ... The rule reads only the name, descriptor and instance flag"). A caller of it
// (`tagHash`) has `UNKNOWN_EXTERNAL` through the callable closure; so have the callers of the generated methods: `same` (`a == b` is
// `Intrinsics.areEqual`), `hashOf` and `shown`.
// The callers that use only the fields, the getters, the constructor and the setters (`sumPt`, `mkPt`, `mid`, `span`, `bump`,
// `mkWide`) are ACCEPT. Each class has a `gen` hook for the harness' inputs (a data class has no constructor with no parameters).

data class Pt(val x: Int, val y: Int) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Pt = Pt(seed, -seed * 3)
    }
}

data class Seg(val a: Pt, val b: Pt) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Seg = Seg(Pt(seed, 1), Pt(seed + 2, 3))
    }
}

data class Wide(val n: Int, val f: Long, val ok: Boolean, val b: Byte, val s: Short, val c: Char) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Wide = Wide(seed, seed.toLong() shl 33, seed > 1, seed.toByte(), seed.toShort(), 'q')
    }
}

data class Cell(var v: Int, var w: Long) {
    companion object {
        @JvmStatic
        fun gen(seed: Int): Cell = Cell(seed, seed.toLong() * 5)
    }
}

data class Tagged(val tag: Int) {
    override fun hashCode(): Int = tag

    companion object {
        @JvmStatic
        fun gen(seed: Int): Tagged = Tagged(seed)
    }
}

fun sumPt(p: Pt): Int = p.x + p.y

fun mkPt(x: Int, y: Int): Pt = Pt(x, y)

fun mid(s: Seg): Int = (s.a.x + s.b.x) / 2

fun span(s: Seg): Pt = Pt(s.b.x - s.a.x, s.b.y - s.a.y)

fun bump(c: Cell): Int {
    c.v = c.v + 1
    c.w = c.w * 2
    return c.v
}

fun mkWide(n: Int): Wide = Wide(n, n.toLong() shl 32, n > 0, n.toByte(), n.toShort(), 'x')

fun same(a: Pt, b: Pt): Boolean = a == b

fun hashOf(a: Pt): Int = a.hashCode()

fun shown(a: Pt): String = a.toString()

fun tagHash(t: Tagged): Int = t.hashCode()
