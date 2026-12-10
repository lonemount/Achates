#!/usr/bin/env python3
"""The stage's constructs (plan/M12-tasks.md, M12-T5d; design m12-t1 section 9, stage (d): static places, jdk, cha, marker, the
flags, test, narrow, sealed) are in the covered set (frontend/emit's tv-covered.txt) at stage 4, stages 1 to 3's kinds still at
theirs and no other, and the kinds in no stage of M12 (`call.overlap`, design section 9; the emitter's `call.external`, a non-JDK
target) absent. The op names of IR 3.2.1 and 3.2.2 and the boundary conversions are read as well. Usage: covered.py <repo root>."""
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
data = root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt"
active = {}
for line in data.read_text().splitlines():
    if line.strip() and not line.lstrip().startswith("#"):
        stage, kind = line.split()
        active[kind] = stage
stage1 = ["type.I", "type.J", "type.Z", "type.B", "type.S", "type.C", "type.V", "place.local",
          "expr.const", "expr.load", "expr.unop", "expr.binop", "expr.conv", "cond.cmp",
          "stmt.assign", "stmt.check.divisor", "stmt.return", "stmt.throw", "stmt.if", "stmt.switch", "stmt.block", "stmt.break"]
stage2 = ["stmt.loop", "stmt.continue", "stmt.outlined", "stmt.call", "call.static", "call.exact", "call.recursive"]
stage3 = ["type.arr", "type.cls", "place.elem", "place.field", "expr.alen", "expr.newarray", "expr.multianewarray", "expr.new",
          "stmt.store", "stmt.check.nonnull", "stmt.check.index", "stmt.check.newsize", "cond.nullcmp", "op.isnull", "op.notnull",
          "constructor", "written-parameter"]
stage4 = ["place.static", "call.jdk", "call.cha", "call.marker", "flag.nullable", "flag.unsigned", "expr.test", "narrow", "sealed"]
never = ["call.external", "call.overlap"]
missing = ([k for k in stage1 if active.get(k) != "1"] + [k for k in stage2 if active.get(k) != "2"]
           + [k for k in stage3 if active.get(k) != "3"] + [k for k in stage4 if active.get(k) != "4"])
early = [k for k in never if k in active]
ops = ["ineg", "lneg", "iadd", "isub", "imul", "idiv", "irem", "iand", "ior", "ixor", "ishl", "ishr", "iushr", "ladd", "lsub", "lmul",
       "ldiv", "lrem", "land", "lor", "lxor", "lshl", "lshr", "lushr", "i2l", "l2i", "i2b", "i2s", "i2c", "lcmp",
       "icmpeq", "icmpne", "icmplt", "icmpge", "icmpgt", "icmple", "isnull", "notnull",
       "ofBool", "ofByte", "ofShort", "ofChar", "toBool", "toByte", "toShort", "toChar"]
missing += [f"op.{o}" for o in ops if f"op.{o}" not in active]
extra = [k for k in active if k not in stage1 + stage2 + stage3 + stage4 and not (k.startswith("op.") and k[3:] in ops)]
if missing or early or extra:
    print("FAIL tv-covered.txt:", ("leaves a stage's constructs out or at another stage: " + " ".join(missing)) if missing else "",
          ("activates a kind of no stage: " + " ".join(early)) if early else "",
          ("holds a row outside the four stages' lists: " + " ".join(extra)) if extra else "")
    sys.exit(1)
print(f"ok tv-covered.txt: stages 1 to 4 active ({len(stage1)}+{len(ops)} ops, {len(stage2)}, {len(stage3)}, {len(stage4)} kinds; {len(active)} rows), {len(never)} kinds of no stage absent")
