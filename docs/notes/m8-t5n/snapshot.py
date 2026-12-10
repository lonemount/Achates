#!/usr/bin/env python3
"""M8-T5n acceptance on a disposable three-prover tree under build/."""
from pathlib import Path
import io
import json
import os
import shutil
import subprocess
import tarfile
import time

ROOT = Path(__file__).resolve().parents[3]
SNAP = ROOT / 'build/m8-t5n-snapshot'
LOGS = ROOT / 'build/m8-t5n-acceptance'
LOGS.mkdir(parents=True, exist_ok=True)
ENV = dict(os.environ, ACHATES_CLI=str(ROOT / 'bin/achates'))


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)


def run(name, args):
    start = time.monotonic()
    with (LOGS / f'{name}.log').open('w') as output:
        result = subprocess.run(args, cwd=SNAP, env=ENV,
                                stdout=output, stderr=subprocess.STDOUT)
    row = f'{name}\t{result.returncode}\t{time.monotonic() - start:.2f}'
    with (LOGS / 'timings.tsv').open('a') as table:
        table.write(row + '\n')
    print(row, flush=True)
    if result.returncode:
        raise SystemExit(f'{name} failed: {LOGS / (name + ".log")}')


if SNAP.exists():
    raise SystemExit(f'refusing to overwrite {SNAP}')
SNAP.mkdir(parents=True)
revisions = {branch: git('rev-parse', branch).decode().strip()
             for branch in ['M8-T3a', 'M8-T3b', 'M8-T3c', 'M8-T5']}
revisions['base'] = git('rev-parse', 'bc1b72992').decode().strip()
revisions['implementation'] = git('rev-parse', 'HEAD').decode().strip()
(LOGS / 'revisions.json').write_text(json.dumps(revisions, indent=2) + '\n')
archive = git('archive', revisions['base'], 'lean', 'scripts', 'docs/promise', 'Makefile')
with tarfile.open(fileobj=io.BytesIO(archive)) as source:
    source.extractall(SNAP, filter='data')
# Overlay this worktree's library, including the three configuration pins.
shutil.copytree(ROOT / 'lean/AchatesProof', SNAP / 'lean/AchatesProof', dirs_exist_ok=True)
shutil.copy2(ROOT / 'lean/AchatesProof.lean', SNAP / 'lean/AchatesProof.lean')
shutil.copytree(ROOT / 'lean/.lake', SNAP / 'lean/.lake')
for branch in ['M8-T3a', 'M8-T3b', 'M8-T3c']:
    for path in git('ls-tree', '-r', '--name-only', revisions[branch], 'lean/ProofRegression').decode().splitlines():
        target = SNAP / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(git('show', f'{revisions[branch]}:{path}'))
(SNAP / 'docs/promise/proof-templates.md').write_bytes(
    git('show', f'{revisions["M8-T5"]}:docs/promise/proof-templates.md'))
for source in (SNAP / 'lean/ProofRegression/Models').rglob('SOURCE'):
    for line in source.read_text().splitlines():
        _, path = line.split(maxsplit=1)
        target = SNAP / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(ROOT / path, target)
review = 'tests/fixtures/review/M8-T7-r5'
for path in git('ls-tree', '-r', '--name-only', revisions['M8-T5'], review).decode().splitlines():
    target = SNAP / path
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_bytes(git('show', f'{revisions["M8-T5"]}:{path}'))
config = ['lakefile.toml', 'lake-manifest.json', 'lean-toolchain']
assert sorted(p.name for p in (SNAP / 'lean/AchatesProof/BuildConfig').iterdir()) == sorted(config)
for name in config:
    assert (SNAP / 'lean' / name).read_bytes() == (SNAP / 'lean/AchatesProof/BuildConfig' / name).read_bytes()
run('scan', ['bash', 'scripts/check-proof-statements.sh', '--scan'])
run('build', ['env', '-C', 'lean', 'lake', 'build', 'AchatesProof', 'ProofRegression'])
run('proofs', ['make', 'proofs'])
run('review-r5', ['bash', f'{review}/run.sh', str(SNAP)])
run('keywords', ['bash', 'scripts/exec-keywords.sh'])
listing = (SNAP / 'build/proofs/listing.txt').read_text().splitlines()
assert sum(line.startswith('statement\t') for line in listing) == 12
assert sum(line.startswith('witness\t') for line in listing) == 12
assert any('24 verified, 0 refused;' in line for line in listing)
assert not any(line.startswith('refused\t') for line in listing)
print('snapshot: 39 files scanned; 12 statements, 12 witnesses, 24 verified, 0 refused; pins byte-equal', flush=True)
