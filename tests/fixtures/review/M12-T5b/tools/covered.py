#!/usr/bin/env python3
"""The stage's constructs (plan/M12-tasks.md, M12-T5b: loop, continue, outlined, the call statement, static and exact calls,
recursive) are in the covered set (frontend/emit's tv-covered.txt) at stage 2, and stage 1's kinds still at stage 1 (design
m12-t1 section 9, stages (a) and (b)). Usage: covered.py <repo root>."""
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
data = root / "frontend/emit/src/main/resources/achates/emit/tv-covered.txt"
active = {}
for line in data.read_text().splitlines():
    if line.strip() and not line.lstrip().startswith("#"):
        stage, kind = line.split()
        active[kind] = stage
required = ["type.I", "type.J", "type.Z", "type.B", "type.S", "type.C", "type.V", "place.local",
            "expr.const", "expr.load", "expr.unop", "expr.binop", "expr.conv", "cond.cmp",
            "stmt.assign", "stmt.check.divisor", "stmt.return", "stmt.throw", "stmt.if", "stmt.switch", "stmt.block", "stmt.break",
            "op.ineg", "op.lneg",
            "op.iadd", "op.isub", "op.imul", "op.idiv", "op.irem", "op.iand", "op.ior", "op.ixor", "op.ishl", "op.ishr", "op.iushr",
            "op.ladd", "op.lsub", "op.lmul", "op.ldiv", "op.lrem", "op.land", "op.lor", "op.lxor", "op.lshl", "op.lshr", "op.lushr", "op.lcmp",
            "op.i2l", "op.l2i", "op.i2b", "op.i2s", "op.i2c", "op.ofBool", "op.ofByte", "op.ofShort", "op.ofChar",
            "op.toBool", "op.toByte", "op.toShort", "op.toChar",
            "op.icmpeq", "op.icmpne", "op.icmplt", "op.icmpge", "op.icmpgt", "op.icmple"]
stage2 = ["stmt.loop", "stmt.continue", "stmt.outlined", "stmt.call", "call.static", "call.exact", "call.recursive"]
missing = [k for k in required if active.get(k) != "1"] + [k for k in stage2 if active.get(k) != "2"]
if missing:
    print("FAIL tv-covered.txt leaves the stage's constructs out:", " ".join(missing))
    sys.exit(1)
print(f"ok tv-covered.txt: stage 1's {len(required)} kinds and stage 2's {len(stage2)} kinds are active")
