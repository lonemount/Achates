#!/usr/bin/env python3
"""M12-T7a review: batches for the words differential (a tool, not a fixture).

  words.py <repo root> <out dir> sample|all

For each golden package under tests/fixtures/expected/lean it writes, into batch files B<nnn>.lean of 40 documents,
the package's Ir.lean (the document as a Lean term and the emitter's entries, whose word lists are the manifest's)
inside a namespace of its own, and two evaluations:
  MISMATCH <package> <id> ...   an accepted method whose emitted words are not Sem.expectedWords of the document
  BADCLASS <package> <class>    an `achates_class` of the package's Types.lean whose record is neither Sem.plainClass
                                nor Sem.variantClass (the classes F1's repair would refuse)
  DONE <package> <entries>      the package was evaluated
`sample` takes every 55th package (40 documents, one batch); `all` takes every package.
"""
import os
import re
import sys

root, out, mode = sys.argv[1], sys.argv[2], sys.argv[3]
lean_root = os.path.join(root, 'tests/fixtures/expected/lean')
dirs = sorted(d for d, _, fs in os.walk(lean_root) if 'Ir.lean' in fs and 'Types.lean' in fs)
if mode == 'sample':
    dirs = dirs[::55]
elif mode != 'all':
    raise SystemExit('words.py: sample or all')
os.makedirs(out, exist_ok=True)
size = 40
for bi in range(0, len(dirs), size):
    parts = ['import AchatesExec.Sem\nset_option maxRecDepth 16384\n']
    for k, d in enumerate(dirs[bi:bi + size]):
        rel = d[len(lean_root) + 1:]
        src = open(os.path.join(d, 'Ir.lean'), encoding='utf-8').read()
        body = '\n'.join(l for l in src.split('\n') if not l.startswith('import ') and not l.startswith('set_option '))
        types = open(os.path.join(d, 'Types.lean'), encoding='utf-8').read()
        classes = re.findall(r'^achates_class ("(?:[^"\\]|\\.)*")', types, re.M)
        ns = f'G{bi // size}_{k}'
        parts.append(f'namespace {ns}\n{body}\nend {ns}\n')
        parts.append(
            f'#eval IO.println (String.intercalate "\\n" ('
            f'(({ns}.Ir.entries.filter (fun (id, _, ws) => ws != Sem.expectedWords {ns}.Ir.doc id)).map '
            f'(fun (id, _, ws) => s!"MISMATCH {rel} {{id}} emitted={{repr ws}} expected={{repr (Sem.expectedWords {ns}.Ir.doc id)}}")) ++ '
            f'((([{", ".join(classes)}] : List String).filter (fun n => !((Sem.findClass {ns}.Ir.doc n).any '
            f'(fun c => Sem.plainClass {ns}.Ir.doc c || Sem.variantClass {ns}.Ir.doc c)))).map (fun n => s!"BADCLASS {rel} {{n}}")) ++ '
            f'[s!"DONE {rel} {{{ns}.Ir.entries.length}}"]))\n')
    open(os.path.join(out, f'B{bi // size:03d}.lean'), 'w', encoding='utf-8').write(''.join(parts))
print(len(dirs))
