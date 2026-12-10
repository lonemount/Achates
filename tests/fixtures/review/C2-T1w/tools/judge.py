#!/usr/bin/env python3
# judge.py: run.sh's comparisons. Each prints PASS or FAIL lines and exits 1 on any FAIL.
#   judge.py ends <ends.tsv> <honest manifest> <honest Funs.lean> <no-bound manifest> <no-bound Funs.lean>
#   judge.py details <honest manifest> <no-bound Funs.lean>
#   judge.py survivors <honest manifest> <honest Funs.lean> <no-bound manifest> <no-bound Funs.lean>
# The no-bound files are those of the branch's own code with the refusal and the emitter's check taken out (run.sh,
# "the writer"): the model of every block, as main writes it, so that count.py can count a block the checker refuses.
import json, os, re, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import count

fails = 0
def ok(msg): print("PASS: " + msg)
def bad(msg):
    global fails
    fails += 1
    print("FAIL " + msg)

def manifest(p):
    return {e["id"]: e for e in json.load(open(p, encoding="utf-8"))["methods"]}

def blocks(p):
    """first function -> (detail text as the checker writes it, within, the functions' names)"""
    out = {}
    for b in count.blocks(open(p, encoding="utf-8").read()):
        n, R, J, N, Q, P, A, score, per = count.measure(b)
        out[b[0][0]] = ("%s: n=%d, R=%d, N=%d, Q=%d, P=%d, A=%d" % (b[0][0], n, R, N, Q, P, A), score <= 1, [f[0] for f in b])
    return out

def functions(p):
    """Lean name -> the definition's text (its comment line apart)"""
    out, name, cur = {}, None, []
    for line in open(p, encoding="utf-8").read().split("\n"):
        if line.startswith("def "):
            name = count.TOK.match(line[4:]).group(0); cur = [line]; out[name] = cur
        elif name is not None:
            if line.startswith("-- ") or line in ("mutual", "end", ""):
                name = None
            else:
                cur.append(line)
    return {k: "\n".join(v) for k, v in out.items()}

def fixpoint_details(entry):
    return [r.get("detail", "") for r in entry.get("reasons", []) if r["code"] == "FIXPOINT_BLOCK"]

def details(mf, nb_funs, quiet=False):
    """every FIXPOINT_BLOCK detail is my count of a block that is above the bound; every block above has its refusals"""
    mine = blocks(nb_funs)
    seen = set()
    for i, e in mf.items():
        for d in fixpoint_details(e):
            first = d.split(":")[0]
            seen.add(first)
            if first not in mine: bad("%s: FIXPOINT_BLOCK names %s, which is no block's first function" % (i, first))
            elif mine[first][0] != d: bad("%s: the detail is `%s`, my count of the text is `%s`" % (i, d, mine[first][0]))
            elif mine[first][1]: bad("%s: refused for %s, which my count puts within the bound" % (i, first))
    for first, (d, within, names) in mine.items():
        if not within and first not in seen: bad("the block %s is above the bound by my count (%s) and no method is refused for it" % (first, d))
        if within and first in seen: bad("the block %s is within the bound by my count and a method is refused for it" % first)
    if not quiet and not fails: ok("each FIXPOINT_BLOCK detail is my count of its block (%d refused block(s) of %d)" % (len(seen), len(mine)))
    return mine

def survivors(mf, h_funs, nb_mf, nb_funs):
    """within the bound nothing changes: an ACCEPTED entry and its functions' text are the no-bound tool's"""
    hf, nf = functions(h_funs), functions(nb_funs)
    acc = [i for i, e in mf.items() if e["status"] == "ACCEPTED"]
    for i in acc:
        if json.dumps(mf[i], sort_keys=True) != json.dumps(nb_mf[i], sort_keys=True): bad("%s: the ACCEPTED entry differs from the entry without the bound" % i)
    for name, text in hf.items():
        if nf.get(name) != text: bad("%s: the function's text differs from the text without the bound" % name)
    lean = {mf[i]["lean"] for i in acc}
    for name in lean:
        if name not in hf: bad("%s: an ACCEPTED method has no function in the model" % name)
    for i, e in mf.items():
        if e["status"] != "ACCEPTED" and nb_mf[i]["status"] == "ACCEPTED" and nb_mf[i]["lean"] in hf: bad("%s: REJECTED, and the model holds its function" % i)
    if not fails: ok("%d ACCEPTED entries and %d functions are those of the tool without the bound" % (len(acc), len(hf)))

cmd = sys.argv[1]
if cmd == "details":
    details(manifest(sys.argv[2]), sys.argv[3])
elif cmd == "survivors":
    survivors(manifest(sys.argv[2]), sys.argv[3], manifest(sys.argv[4]), sys.argv[5])
elif cmd == "ends":
    tsv, mf, h_funs, nb_mf, nb_funs = sys.argv[2], manifest(sys.argv[3]), sys.argv[4], manifest(sys.argv[5]), sys.argv[6]
    mine = details(mf, nb_funs, quiet=True)
    hb = blocks(h_funs)
    rows = [l.split("\t") for l in open(tsv).read().split("\n") if l and not l.startswith("#")]
    for kind, at, past in rows:
        for size, want in ((at, "ACCEPTED"), (past, "REJECTED")):
            cls = "E_%s_%s" % (kind, size)
            ids = [i for i in mf if i.startswith(cls + "#")]
            first = [f for f in mine if f.startswith(cls + ".")]
            if not ids or len(first) != 1: bad("%s: %d method(s) and %d block(s) in the document" % (cls, len(ids), len(first))); continue
            d, within, names = mine[first[0]]
            if within != (want == "ACCEPTED"): bad("%s: my count puts the block %s the bound (%s); the table expects %s" % (cls, "within" if within else "above", d, want))
            for i in ids:
                e = mf[i]
                if e["status"] != want: bad("%s is %s, the table expects %s (%s)" % (i, e["status"], want, d))
                elif want == "REJECTED" and [(r["code"], r.get("detail")) for r in e["reasons"]] != [("FIXPOINT_BLOCK", d)]:
                    bad("%s: the reasons are %s, expected FIXPOINT_BLOCK[%s] alone" % (i, e["reasons"], d))
            if want == "ACCEPTED" and first[0] not in hb: bad("%s: the block %s is not in the model" % (cls, first[0]))
            if want == "REJECTED" and first[0] in hb: bad("%s: the block %s is in the model" % (cls, first[0]))
        if not fails: ok("%s: %s is ACCEPTED and written, %s is REJECTED with FIXPOINT_BLOCK[%s]" % (kind, at, past, mine[[f for f in mine if f.startswith("E_%s_%s." % (kind, past))][0]][0].split(": ", 1)[1]))
    survivors(mf, h_funs, nb_mf, nb_funs)
else:
    sys.exit("judge: no command " + cmd)
sys.exit(1 if fails else 0)
