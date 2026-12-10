#!/usr/bin/env python3
"""M12-T4 review: Lean's Sem.Ir.canonical of each golden Ir.doc against this script's projection.

usage: canon4.py <repo root> <scratch dir> <jobs> <batch> [<item> ...]
An item is a package directory under tests/fixtures/expected/lean (its IR the golden beside it), or
<package dir>=<IR file>; no item: every golden package.

The projection is the golden IR file's text with the members compiler, line and at deleted
(m12-t1 section 7), by text edits on the canonical layout (section 9 rule 5): an expanded
member `,\\n<indent>"compiler": "<c>"` or `,\\n<indent>"line": <n>`, and a compact `,"line":<n>`
or `,"at":<n>`. JSON escapes every quote inside a string, so no edit can match inside one.
Each batch file holds several packages' Ir.lean, each in its own namespace, and prints, for
each, the canonical text, the term's sha256 constant and a separator; run through
scripts/lake.sh env lean from lean/ (the one route). No product Java is read or run.
"""
import concurrent.futures, hashlib, re, subprocess, sys
from pathlib import Path

root = Path(sys.argv[1]).resolve()
scratch = Path(sys.argv[2]).resolve(); scratch.mkdir(parents=True, exist_ok=True)
jobs, batch = int(sys.argv[3]), int(sys.argv[4])
exp = root / "tests/fixtures/expected"
def item(a):
    if "=" in a:
        p, f = a.split("=", 1)
        return Path(p).resolve(), Path(f).resolve()
    pkg = exp / "lean" / a
    rel = pkg.relative_to(exp / "lean")
    return pkg, exp / "ir" / rel.parent / (rel.name + ".ir.json")
pkgs = [item(a) for a in sys.argv[5:]] or [item(str(p.parent.relative_to(exp / "lean")))
                                            for p in sorted((exp / "lean").rglob("Ir.lean"))]

def projection(text):
    text = re.sub(r',\n *"compiler": "[a-z]+"', "", text)
    text = re.sub(r',\n *"line": [0-9]+', "", text)
    text = re.sub(r',"(?:line|at)":[0-9]+', "", text)
    return text

SEP = "\n<<<review-M12-T4-end>>>\n"
def run(idx, group):
    src, want = ["import AchatesExec.Sem\n"], []
    for j, (pkg, irf) in enumerate(group):
        b = irf.read_bytes()
        ns = f"R{j}"
        term = (pkg / "Ir.lean").read_text(encoding="utf-8")
        assert term.startswith("import AchatesExec.Sem\n") and term.count("\nnamespace Ir\n") == 1 and term.endswith("\nend Ir\n")
        term = term[len("import AchatesExec.Sem\n"):].replace("\nnamespace Ir\n", f"\nnamespace {ns}\n")
        term = term[: -len("\nend Ir\n")] + f"\nend {ns}\n"
        src.append(term)
        src.append(f'\n#eval IO.print (Sem.Ir.canonical {ns}.doc)\n'
                   f'#eval IO.print ("\\n" ++ {ns}.sha256 ++ "\\n<<<review-M12-T4-end>>>\\n")\n')
        want.append(projection(b.decode("utf-8")) + "\n" + hashlib.sha256(b).hexdigest() + SEP)
    f = scratch / f"Batch{idx}.lean"
    f.write_text("".join(src), encoding="utf-8")
    p = subprocess.run(["bash", str(root / "scripts/lake.sh"), "--root", str(root), "env", "lean", str(f)],
                       cwd=root / "lean", capture_output=True)
    out = p.stdout.decode("utf-8", "replace")
    bad = []
    if p.returncode != 0 or p.stderr:
        bad.append(f"batch {idx}: exit {p.returncode} {p.stderr.decode()[:300]} {out[:300]}")
    parts = out.split(SEP)
    for j, (pkg, irf) in enumerate(group):
        got = parts[j] + SEP if j < len(parts) else "<missing>"
        if got != want[j]:
            g, w = got, want[j]
            k = next((i for i in range(min(len(g), len(w))) if g[i] != w[i]), min(len(g), len(w)))
            bad.append(f"{pkg}: canonical/sha differs at {k}: got {g[max(0,k-80):k+80]!r} want {w[max(0,k-80):k+80]!r}")
    return bad

groups = [pkgs[i:i + batch] for i in range(0, len(pkgs), batch)]
fails = []
with concurrent.futures.ThreadPoolExecutor(jobs) as ex:
    for bad in ex.map(lambda a: run(*a), enumerate(groups)):
        fails += bad
for f in fails[:30]:
    print("FAIL", f)
print(f"canon4: {len(pkgs)} packages in {len(groups)} batches; {len(fails)} failure(s)")
sys.exit(1 if fails else 0)
