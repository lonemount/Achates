#!/usr/bin/env python3
"""Reproduce M8-T5l's census and snapshot under this worktree's build/."""
from pathlib import Path
import io
import json
import shutil
import subprocess
import sys
import tarfile

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'build/m8-t5l'
OUT.mkdir(parents=True, exist_ok=True)

def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)

def emit():
    census = OUT / 'census'
    census.mkdir(exist_ok=True)
    rows, refused = [], []
    goldens = sorted((ROOT / 'tests/fixtures/expected/ir').rglob('*.ir.json'))
    with (OUT / 'emitter.log').open('w') as log:
        for i, ir in enumerate(goldens):
            rel = ir.relative_to(ROOT / 'tests/fixtures/expected/ir')
            manifest = ROOT / 'tests/fixtures/expected/manifest' / str(rel).replace('.ir.json', '.manifest.json')
            pkg = census / f'C{i:04d}'
            cmd = [str(ROOT / 'bin/achates'), 'lean', f'--manifest={manifest}', f'--out={pkg}', str(ir)]
            run = subprocess.run(cmd, cwd=ROOT, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
            log.write(f'== {rel}\n{run.stdout}')
            if run.returncode:
                refused.append((str(rel), run.returncode, run.stdout))
                continue
            prefix = f'ProofRegression.Models.C{i:04d}'
            modules = {p.stem for p in pkg.glob('*.lean')}
            for path in sorted(pkg.glob('*.lean')):
                # Header-only renaming, as proof-models.sh does. No term changes.
                lines = path.read_text().splitlines(keepends=True)
                path.write_text(''.join('import ' + prefix + '.' + l[7:] if l.startswith('import ') and l[7:].strip() in modules else l for l in lines))
                rows.append((prefix + '.' + path.stem, str(path), str(rel)))
            if (i + 1) % 250 == 0:
                print(f'census: {i + 1}/{len(goldens)} goldens', flush=True)
    (OUT / 'census.tsv').write_text(''.join('\t'.join(row) + '\n' for row in rows))
    (OUT / 'emitter-refusals.json').write_text(json.dumps(refused, indent=2) + '\n')
    print(f'census: {len(goldens)} goldens, {len(rows)} modules, {len(refused)} emitter refusals', flush=True)
    if refused:
        raise SystemExit('emitter refusals: see build/m8-t5l/emitter-refusals.json')

def snapshot():
    snap = OUT / 'snapshot'
    if snap.exists():
        raise SystemExit('snapshot already exists; inspect it instead of overwriting')
    snap.mkdir()
    archive = git('archive', 'main', 'lean', 'scripts', 'docs/promise', 'Makefile')
    with tarfile.open(fileobj=io.BytesIO(archive)) as source:
        source.extractall(snap, filter='data')
    shutil.copytree(ROOT / 'lean/.lake', snap / 'lean/.lake')
    shutil.copytree(ROOT / 'lean/AchatesProof', snap / 'lean/AchatesProof', dirs_exist_ok=True)
    shutil.copy2(ROOT / 'lean/AchatesProof.lean', snap / 'lean/AchatesProof.lean')
    revisions = {'main': git('rev-parse', 'main').decode().strip()}
    for branch in ('M8-T3a', 'M8-T3b', 'M8-T3c'):
        revisions[branch] = git('rev-parse', branch).decode().strip()
        for path in git('ls-tree', '-r', '--name-only', branch, 'lean/ProofRegression').decode().splitlines():
            target = snap / path
            target.parent.mkdir(parents=True, exist_ok=True)
            target.write_bytes(git('show', f'{branch}:{path}'))
    revisions['M8-T5'] = git('rev-parse', 'M8-T5').decode().strip()
    (snap / 'docs/promise/proof-templates.md').write_bytes(git('show', 'M8-T5:docs/promise/proof-templates.md'))
    for source in (snap / 'lean/ProofRegression/Models').rglob('SOURCE'):
        for line in source.read_text().splitlines():
            _, path = line.split(maxsplit=1)
            target = snap / path
            target.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(ROOT / path, target)
    rows = []
    for path in sorted([snap / 'lean/ProofRegression.lean', *(snap / 'lean/ProofRegression').rglob('*.lean')]):
        module = '.'.join(path.relative_to(snap / 'lean').with_suffix('').parts)
        rows.append((module, str(path), str(path.relative_to(snap))))
    (OUT / 'snapshot.tsv').write_text(''.join('\t'.join(row) + '\n' for row in rows))
    (OUT / 'revisions.json').write_text(json.dumps(revisions, indent=2) + '\n')
    print(f'snapshot: {len(rows)} files', flush=True)

def plants():
    out = OUT / 'plants'
    out.mkdir(exist_ok=True)
    rows = []
    for name, path in (
        ('Order', 'M8-T7-r4/Order.lean'),
        ('QuotedAttribute', 'M8-T7-r4/QuotedAttribute.lean'),
        ('Interpolation', 'M8-T7-r5/Interpolation.lean'),
        ('RootVacuous', 'M8-T7-r5/RootVacuous.lean'),
    ):
        target = out / (name + '.lean')
        target.write_bytes(git('show', 'M8-T5:tests/fixtures/review/' + path))
        rows.append(('ProofRegression.' + name, str(target)))
    target = out / 'Funs.lean'
    target.write_bytes(git('show', 'M8-T5:tests/fixtures/review/M8-T7-r5/Model.lean'))
    model = ('ProofRegression.Models.Funs', str(target))
    rows.append(model)
    target = out / 'ModelsProbe.lean'
    target.write_text('import Lean\nrun_cmd Lean.logError "models plant ran"\n')
    rows.append(('ProofRegression.Models.Probe', str(target)))
    (out / 'refused.tsv').write_text(''.join('\t'.join(row) + '\n' for row in rows))
    target = out / 'ExecOnly.lean'
    target.write_text('import AchatesExec\ndef jstep (x : Nat) := x\ndef x := jstep 1\n')
    (out / 'admitted.tsv').write_text('\t'.join(model) + '\nProofRegression.ExecOnly\t' + str(target) + '\n')

if __name__ == '__main__':
    {'emit': emit, 'snapshot': snapshot, 'plants': plants}[sys.argv[1]]()
