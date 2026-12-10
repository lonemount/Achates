#!/usr/bin/env python3
"""The backward walk alone on a package's models (C2-T1zr review): `achates_tv` reports one direction's stop, and a
stale value must be refused by each direction on its own.

  python3 -I backward.py gen PKG_DIR ID...             writes PKG_DIR/TvB.lean: the commands of Tv.lean above its first
                                                       theorem, then one `Walk.buildTypedBackward` per ID; the caller
                                                       elaborates it in the package
  python3 -I backward.py judge NAME VERDICTS.tsv OUT ID...
                                                       OUT is that elaboration's output: an ID with a row of NAME in
                                                       VERDICTS.tsv must be `refused: stuck at statement`, every other
                                                       `proved`. Prints `ok <summary>` (exit 0) or `FAIL <reason>` (exit 1).
"""
import os, re, sys

BLOCK = '''
open Lean Meta Elab Command in
run_cmd liftTermElabM <| Lean.Elab.Term.withoutErrToSorry do
  let doc := mkConst ``Ir.doc
  for (id, model) in ([%s] : List (String × Name)) do
    let selected ← withTransparency .all <| whnf (← mkAppM ``Sem.findMethod #[doc, mkStrLit id])
    unless selected.isAppOfArity ``Option.some 2 do throwError "method not found"
    let record ← withTransparency .all <| whnf selected.appArg!
    let verdict ← tryCatchRuntimeEx (do
        let proof ← withLetDecl `tvMethod (mkConst ``Sem.Ir.Method) record.appArg! fun m => do
          mkLetFVars #[m] (← AchatesProof.Tv.Walk.buildTypedBackward doc m (mkConst model))
        let proof ← instantiateMVars proof
        if proof.hasSorry || proof.hasMVar then pure "OPEN" else pure "proved")
      (fun err => do pure s!"refused: {(← err.toMessageData.toString).replace "\\n" " / "}")
    logInfo m!"backward-alone {id}: {verdict}"
'''

if sys.argv[1] == "gen":
    pkg, ids = sys.argv[2], sys.argv[3:]
    tv = open(os.path.join(pkg, "Tv.lean"), encoding="utf-8").read()
    pairs = []
    for i in ids:
        m = re.search(r'^theorem \S+\.tv : _root_\.Sem\.tv _root_\.Ir\.doc "%s" _root_\.(\S+) ' % re.escape(i), tv, re.M)
        if not m:
            sys.exit(f"FAIL no theorem for {i}")
        pairs.append('("%s", `%s)' % (i, m.group(1)))
    head = tv[:tv.index("-- tv-method:")]
    open(os.path.join(pkg, "TvB.lean"), "w", encoding="utf-8").write(head + BLOCK % ", ".join(pairs))
elif sys.argv[1] == "judge":
    name, verdicts, out, ids = sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[5:]
    planted = {c[1] for c in (l.split("\t") for l in open(verdicts, encoding="utf-8").read().splitlines()) if len(c) == 3 and c[0] == name}
    text = open(out, encoding="utf-8", errors="replace").read()
    got = dict(re.findall(r"backward-alone (\S+): (.*)$", text, re.M))
    bad = []
    for i in ids:
        v = got.get(i)
        if v is None:
            bad.append(f"{i}: no line")
        elif i in planted and not v.startswith("refused: stuck at statement "):
            bad.append(f"{i} is planted and the backward walk says `{v[:120]}`")
        elif i not in planted and v != "proved":
            bad.append(f"{i}: {v[:160]}")
    if bad:
        print(f"FAIL {name}: " + "; ".join(bad)); sys.exit(1)
    print(f"ok {name}: backward alone, {len(ids) - len(planted & set(ids))} proved, {len(planted & set(ids))} planted refused")
else:
    sys.exit("usage: backward.py gen|judge ...")
