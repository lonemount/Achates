"""The reviewer's expectations for M12-T10b, written from docs/ir-spec.md L33 ("Early stores (M12)") and section 7's step-4 row,
not from the tool's output. Prints expected/verdicts.json (sorted keys, ASCII escapes). Each method of a run is one of:
  ["store", [details...]]   refused; its CTOR_EARLY_STORE reasons are exactly these details, in this order (V-RSN-2: UTF-8)
  ["closure", callee]       refused by the closure (UNKNOWN_EXTERNAL:<callee>), no CTOR_EARLY_STORE
  ["lifted"]                lifted: the rule's words do not refuse it, and nothing else here does
"""
import json

def ctor(c, d):
    return c + "#<init>" + d

def every(c, descs, storing):
    return {ctor(c, d): ["store", [ctor(c, s) for s in storing]] for d in descs}

asm = {}
asm.update(every("rv.Pair", ["()V", "([I)V"], ["([I)V"]))
asm.update(every("rv.Box", ["(I)V", "([I)V"], ["(I)V"]))
asm.update(every("rv.A52", ["()V", "([I)V"], ["([I)V"]))
asm.update(every("rv.A49", ["()V", "([I)V"], ["([I)V"]))
asm.update(every("rv.B52", ["()V", "(Lrv/B52;)V"], ["(Lrv/B52;)V"]))
asm.update(every("rv.Out", ["()V"], ["([I)V"]))
# UTF-8 byte order of the details: 'L' < '[', "Object" < "Runnable", "[L" < "[[".
asm.update(every("rv.Kinds", ["()V", "(J)V", "(Ljava/lang/Runnable;)V", "(Ljava/lang/Object;)V", "([[I)V", "([Ljava/lang/String;)V"],
                 ["(Ljava/lang/Object;)V", "(Ljava/lang/Runnable;)V", "([Ljava/lang/String;)V", "([[I)V"]))
# U+0085, U+0086 and the unpaired U+D800, U+DBFF each become U+FFFD: one detail, one reason. Then UTF-8 order:
# 'a' (61) < U+E000 (EE 80 80) < U+1F600 (F0 9F 98 80); UTF-16 order would put U+1F600 (D83D) before U+E000.
asm.update(every("rv.Names", ["()V"], ["(Lrv/a�;)V", "(Lrv/;)V", "(Lrv/\U0001f600;)V"]))
asm.update(every("rv.Dead", ["()V", "([I)V"], ["([I)V"]))
asm.update(every("rv.Jsr49", ["()V", "([I)V"], ["([I)V"]))
asm.update(every("rv.AfterRef", ["()V", "([I)V"], ["([I)V"]))
asm["rv.PairUse#mk()I"] = ["closure", "rv.Pair#<init>()V"]
asm["rv.BoxUse#len(I)I"] = ["closure", "rv.Box#<init>(I)V"]
for c, ds in [("rv.Scalar", ["()V", "(I)V"]), ("rv.Cap", ["(Lrv/Scalar;)V"]), ("rv.Split", ["()V", "([I)V"]),
              ("rv.Other", ["()V", "(I)V"]), ("rv.After", ["()V", "(I)V"]), ("rv.Factory", ["()V"])]:
    for d in ds:
        asm[ctor(c, d)] = ["lifted"]
asm["rv.Factory#make()Lrv/Factory;"] = ["lifted"]

javac = {}
javac.update(every("p.Self", ["(I)V", "(II)V"], ["(I)V"]))
javac["p.Self#len(I)I"] = ["closure", "p.Self#<init>(II)V"]
for m in ["p.Chain#<init>(I)V", "p.Chain#<init>([II)V", "p.Chain#len(I)I", "p.Outer$In#<init>(Lp/Outer;)V", "p.Outer$In#<init>(Lp/Outer;I)V"]:
    javac[m] = ["lifted"]

print(json.dumps({"assembler": asm, "javac": javac}, sort_keys=True, indent=1, ensure_ascii=True))
