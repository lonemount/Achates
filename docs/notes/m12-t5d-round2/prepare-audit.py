"""Append only axiom queries to a generated Tv module, preserving its options.
Usage: prepare-audit.py <package> [--paths].
"""
import pathlib, re, sys
pkg = pathlib.Path(sys.argv[1])
p = pkg/'Tv.lean'
text = p.read_text()
theorems = re.findall(r'^theorem (\S+) :',text,re.M)
text += '\n' + '\n'.join('#print axioms '+t for t in theorems) + '\n'
if '--paths' in sys.argv:
    for doc, mid, fn in re.findall(r'^achates_tv_helper (\S+) ("[^"]*") (\S+)$',text,re.M):
        text += f'''\nrun_cmd Lean.Elab.Command.liftTermElabM do
  let doc := Lean.mkConst ``{doc.removeprefix('_root_.')}
  let id := Lean.mkStrLit {mid}
  let selected ← AchatesProof.Tv.MethodLookup.value doc id
  let record ← Lean.Meta.withTransparency .all <| Lean.Meta.whnf selected.appArg!
  let relational ← AchatesProof.Tv.ReferenceCall.needsHeap doc record.appArg!
  Lean.logInfo m!"helper-path: {{{mid}}} {{relational}}"
'''
p.write_text(text)
print('axiom queries:',len(theorems))
