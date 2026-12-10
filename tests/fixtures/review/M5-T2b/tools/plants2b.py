#!/usr/bin/env python3
"""Review M5-T2b: wrong readings of the JDK models, planted one at a time in a copy of lean/ (run.sh --deep).

    plants2b.py list                    the names, one a line
    plants2b.py apply <lean dir> <name> plant <name> in the copy's lean/AchatesExec/Jdk (the file must hold the text once)

Each plant is a reading of the pinned JDK that a model could get wrong and that still builds (the length proofs inside the
definitions still go through): the differential of run.sh (tools/Run2b.lean against the JVM's answers) must disagree on at least one
case and still answer every case. `sealed-abs_j` is the one plant of the scan, not of the behaviour: `Jdk.Math.abs_j` written with a
plain `def`, which `AchatesProof.Sealed` must name.
"""
import sys

PLANTS = {
    # Math: the MIN edge, signedness, the selected operand
    "abs-saturates": ("Math.lean",
        "sealed def abs_i (a : JInt) : JResult JInt := .ok (if a.slt 0#32 then -a else a)",
        "sealed def abs_i (a : JInt) : JResult JInt := .ok (if a.slt 0#32 then (if a == 0x80000000#32 then 0x7fffffff#32 else -a) else a)"),
    "min-unsigned": ("Math.lean",
        "sealed def min_i (a b : JInt) : JResult JInt := .ok (if a.slt b then a else b)",
        "sealed def min_i (a b : JInt) : JResult JInt := .ok (if a.ult b then a else b)"),
    "max_j-is-min": ("Math.lean",
        "sealed def max_j (a b : JLong) : JResult JLong := .ok (if a.slt b then b else a)",
        "sealed def max_j (a b : JLong) : JResult JLong := .ok (if a.slt b then a else b)"),
    # Integer and Long: the counts at zero, the width they read, the rotation distance
    "ntz-zero-is-0": ("Integer.lean",
        "sealed def numberOfTrailingZeros (a : JInt) : JResult JInt := .ok (a.ctz)",
        "sealed def numberOfTrailingZeros (a : JInt) : JResult JInt := .ok (if a == 0#32 then 0#32 else a.ctz)"),
    "rotr-negative-is-0": ("Integer.lean",
        ".ok (a.rotateRight distance.toNat)",
        ".ok (a.rotateRight distance.toInt.toNat)"),
    "long-nlz-low-word": ("Long.lean",
        ".ok (a.clz.setWidth 32)",
        ".ok ((a.setWidth 32).clz)"),
    "long-bitcount-low-word": ("Long.lean",
        ".ok (a.cpop.setWidth 32)",
        ".ok ((a.setWidth 32).cpop)"),
    "long-rotl-mod-32": ("Long.lean",
        ".ok (a.rotateLeft distance.toNat)",
        ".ok (a.rotateLeft (distance.toNat % 32))"),
    # System.arraycopy: zero length still checks both positions; the source is read, not the destination; the exception's class
    "copy-zero-length-skips-ranges": ("System.lean",
        "  | some source, some dest =>\n    if h :",
        "  | some source, some dest =>\n    if length == 0#32 then .ok (some dest) else\n    if h :"),
    "copy-reads-destination": ("System.lean",
        "let saved := (source.val.drop srcPos.toNat).take length.toNat",
        "let saved := (dest.val.drop srcPos.toNat).take length.toNat"),
    "copy-ioobe": ("System.lean",
        "    else .throw JExn.arrayIndexOutOfBoundsException",
        "    else .throw JExn.indexOutOfBoundsException"),
    # Arrays: copyOf's padding and its null-before-length order; fill's null
    "copyOf-pads-with-first": ("Arrays.lean",
        "List.replicate (newLength.toNat - arr.val.length) zero",
        "List.replicate (newLength.toNat - arr.val.length) (arr.val.headD zero)"),
    "copyOf-length-before-null": ("Arrays.lean",
        "  | none => .throw JExn.nullPointerException\n  | some arr =>\n    if h : newLength.toNat",
        "  | none => if newLength.toNat ≤ 2147483647 then .throw JExn.nullPointerException else .throw JExn.negativeArraySizeException\n"
        "  | some arr =>\n    if h : newLength.toNat"),
    "fill-null-is-ok": ("Arrays.lean",
        "  | none => .throw JExn.nullPointerException\n  | some arr => .ok (some ⟨List.replicate arr.val.length value",
        "  | none => .ok none\n  | some arr => .ok (some ⟨List.replicate arr.val.length value"),
    # the scan
    "sealed-abs_j": ("Math.lean",
        "sealed def abs_j (a : JLong)",
        "def abs_j (a : JLong)"),
}


def main():
    if sys.argv[1] == "list":
        for n in PLANTS:
            print(n)
        return
    _, _, lean, name = sys.argv
    f, old, new = PLANTS[name]
    path = "%s/AchatesExec/Jdk/%s" % (lean, f)
    text = open(path, encoding="utf-8").read()
    if text.count(old) != 1:
        sys.exit("plants2b: %s: %s holds the text %d times, not once" % (name, f, text.count(old)))
    open(path, "w", encoding="utf-8").write(text.replace(old, new))


main()
