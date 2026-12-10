"""python3 -I mutate.py <javac ir.json> <asm ir.json> <dir>: writes the validator's and the judge's planted inputs into <dir>.
  v-at.json, v-nodetail.json, v-empty.json, v-ctrl.json: p.Self#<init>(II)V's one CTOR_EARLY_STORE with an at, without its
  detail, with an empty detail, with a U+0085 in it (the validator must reject each: V-RSN-4, V-RSN-3, V-RSN-1, V-RSN-1)
  j-drop.json: the assembler run without any CTOR_EARLY_STORE; j-swap.json: rv.Names#<init>()V's reasons in UTF-16 order
  (the judge must fail on each)."""
import copy, json, os, sys

javac, asm, out = json.load(open(sys.argv[1])), json.load(open(sys.argv[2])), sys.argv[3]

def put(name, doc):
    with open(os.path.join(out, name), "w", encoding="utf-8") as f:
        json.dump(doc, f, ensure_ascii=False)

def self_reason(doc):
    m = next(m for m in doc["methods"] if m["id"] == "p.Self#<init>(II)V")
    assert [r["code"] for r in m["refused"]] == ["CTOR_EARLY_STORE"], m["refused"]
    return m["refused"][0]

for name, edit in [("v-at.json", lambda r: r.__setitem__("at", 0)), ("v-nodetail.json", lambda r: r.pop("detail")),
                   ("v-empty.json", lambda r: r.__setitem__("detail", "")),
                   ("v-ctrl.json", lambda r: r.__setitem__("detail", "p.Self#<init>(Lp/a\u0085;)V"))]:
    d = copy.deepcopy(javac)
    edit(self_reason(d))
    put(name, d)

d = copy.deepcopy(asm)
for m in d["methods"]:
    if "refused" in m:
        m["refused"] = [r for r in m["refused"] if r["code"] != "CTOR_EARLY_STORE"]
put("j-drop.json", d)
d = copy.deepcopy(asm)
m = next(m for m in d["methods"] if m["id"] == "rv.Names#<init>()V")
m["refused"].sort(key=lambda r: r["detail"])  # Python orders str by code point: U+1F600 last too, so order by UTF-16 units
m["refused"].sort(key=lambda r: r["detail"].encode("utf-16-be"))
put("j-swap.json", d)
