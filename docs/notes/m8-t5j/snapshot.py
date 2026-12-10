#!/usr/bin/env python3
"""Rebuild the M8-T5j three-prover snapshot, entirely under this checkout's build/."""
from pathlib import Path
import io
import json
import shutil
import subprocess
import tarfile
import time

ROOT = Path(__file__).resolve().parents[3]
SNAP = ROOT / 'build/m8-t5j-snapshot'
BASE = '122b00f3c'


def git(*args):
    return subprocess.check_output(['git', *args], cwd=ROOT)


def run(name, args, cwd=SNAP):
    start = time.monotonic()
    with (LOGS / f'{name}.log').open('w') as output:
        result = subprocess.run(args, cwd=cwd, env=ENV, stdout=output, stderr=subprocess.STDOUT)
    row = f'{name}\t{result.returncode}\t{time.monotonic() - start:.2f}'
    with (LOGS / 'timings.tsv').open('a') as table:
        table.write(row + '\n')
    print(row, flush=True)
    if result.returncode:
        raise SystemExit(f'{name} failed: {LOGS / (name + ".log")}')


# Never touch another worktree. The disposable directory is fixed below build/.
if SNAP.exists():
    shutil.rmtree(SNAP)
SNAP.mkdir(parents=True)
archive = git('archive', BASE, 'lean', 'scripts', 'docs/promise', 'Makefile')
with tarfile.open(fileobj=io.BytesIO(archive)) as source:
    source.extractall(SNAP, filter='data')
shutil.copytree(ROOT / 'lean/.lake', SNAP / 'lean/.lake')
revisions = {'base': git('rev-parse', BASE).decode().strip(),
             'M8-T5': git('rev-parse', 'M8-T5').decode().strip()}
for branch in ('M8-T3a', 'M8-T3b', 'M8-T3c'):
    revision = git('rev-parse', branch).decode().strip()
    revisions[branch] = revision
    paths = git('ls-tree', '-r', '--name-only', revision, 'lean/ProofRegression').decode().splitlines()
    for path in paths:
        target = SNAP / path
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(git('show', f'{revision}:{path}'))
(SNAP / 'docs/promise/proof-templates.md').write_bytes(
    git('show', f'{revisions["M8-T5"]}:docs/promise/proof-templates.md'))
for source in (SNAP / 'lean/ProofRegression/Models').rglob('SOURCE'):
    for line in source.read_text().splitlines():
        _, path = line.split(maxsplit=1)
        target = SNAP / path
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(ROOT / path, target)

LOGS = SNAP / 'build/m8-t5j'
LOGS.mkdir(parents=True)
(LOGS / 'revisions.json').write_text(json.dumps(revisions, indent=2) + '\n')
import os
ENV = dict(os.environ, ACHATES_CLI=str(ROOT / 'bin/achates'))
modules = sorted('.'.join(p.relative_to(SNAP / 'lean').with_suffix('').parts)
                 for p in (SNAP / 'lean/ProofRegression').rglob('*.lean'))
imports = ''.join(f'import {m}\n' for m in modules)

# Record the twelve #check results under main's old command before installing
# this branch's library. This compares the elaborated statements, not just text.
run('baseline-build', ['env', '-C', 'lean', 'lake', 'build', 'AchatesProof', 'ProofRegression'])
run('baseline-listing', ['env', '-C', 'lean', 'lake', 'env', 'lean', '--run',
                         str(SNAP / 'scripts/check_statements.lean'), *modules])
statements = [line.split('\t')[1] for line in (LOGS / 'baseline-listing.log').read_text().splitlines()
              if line.startswith('statement\t')]
assert len(statements) == 12, statements
checks = LOGS / 'Checks.lean'
checks.write_text(imports + '\n' + ''.join(f'#check {n}\n' for n in statements))
run('baseline-checks', ['env', '-C', 'lean', 'lake', 'env', 'lean', str(checks)])

shutil.copytree(ROOT / 'lean/AchatesProof', SNAP / 'lean/AchatesProof', dirs_exist_ok=True)
shutil.copy2(ROOT / 'lean/AchatesProof.lean', SNAP / 'lean/AchatesProof.lean')
run('build', ['env', '-C', 'lean', 'lake', 'build', 'AchatesProof', 'ProofRegression'])
run('checks', ['env', '-C', 'lean', 'lake', 'env', 'lean', str(checks)])
assert (LOGS / 'baseline-checks.log').read_bytes() == (LOGS / 'checks.log').read_bytes(), 'statement #check changed'

verify = LOGS / 'Verify.lean'
verify.write_text(imports + '''
open Lean Elab Command
run_cmd liftTermElabM do
  let env ← getEnv
  let mut statements : Nat := 0
  let mut witnesses : Nat := 0
  for (n, _) in env.constants.toList do
    let some i := env.getModuleIdxFor? n | continue
    let some m := env.header.moduleNames[i.toNat]? | continue
    unless (`ProofRegression).isPrefixOf m do continue
    let statement := (AchatesProof.Templates.templateAttr.getParam? env n).isSome
    let witness := (AchatesProof.Templates.witnessAttr.getParam? env n).isSome
    if statement || witness then
      AchatesProof.Templates.verify n
      if statement then statements := statements + 1
      if witness then witnesses := witnesses + 1
  unless statements == 12 && witnesses == 12 do
    throwError "wrong snapshot count: {statements} statements, {witnesses} witnesses"
  logInfo m!"reverified {statements} imported statements and {witnesses} imported witnesses"
''')
run('verify', ['env', '-C', 'lean', 'lake', 'env', 'lean', str(verify)])
run('proofs', ['make', 'proofs'])
run('statements', ['bash', 'scripts/check-proof-statements.sh', '--doc', 'docs/promise/proof-templates.md'])
run('keywords', ['bash', 'scripts/exec-keywords.sh'])
print('snapshot: 12 unchanged #checks, 12 statements and 12 witnesses reverified; all checks passed', flush=True)
