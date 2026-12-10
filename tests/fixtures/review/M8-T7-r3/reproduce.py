#!/usr/bin/env python3
import io
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile
subprocess.run(["bash", os.path.join((Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[4]), "scripts/lake.sh"), "--root", (Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[4]), "--check"]).returncode == 0 or sys.exit(1)
"""Promise-review command probes; no JVM fixture/evidence marker applies.
Run: taskset -c 8,10 python3 tests/fixtures/review/M8-T7-r3/reproduce.py [repo]
Expected after repair: exit 0. Each open finding makes one check fail.
All builds and raw evidence stay in a fresh directory under the supplied repo's build/.
"""

repo = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else Path(__file__).resolve().parents[4]
fixtures = repo / 'tests/fixtures/review/M8-T7-r3'
work = Path(tempfile.mkdtemp(prefix='m8-t7-r3-repro-', dir=repo / 'build'))
snapshot = work / 'snapshot'
snapshot.mkdir()

def git(*args):
    return subprocess.check_output(['git', *args], cwd=repo)

refs = ['main', 'M8-T3a', 'M8-T3b', 'M8-T3c']
(work / 'refs.txt').write_text('\n'.join(r + ' ' + git('rev-parse', r).decode().strip() for r in refs) + '\n')
archive = git('archive', 'main', 'lean', 'scripts/check-proof-statements.sh', 'scripts/check_statements.lean')
with tarfile.open(fileobj=io.BytesIO(archive)) as tf:
    tf.extractall(snapshot, filter='data')
for branch in refs[1:]:
    paths = git('diff', '--name-only', 'main...' + branch, '--', 'lean/ProofRegression/').decode().splitlines()
    for name in paths:
        dest = snapshot / name
        dest.parent.mkdir(parents=True, exist_ok=True)
        dest.write_bytes(git('show', branch + ':' + name))
doc = snapshot / 'docs/promise/proof-templates.md'
doc.parent.mkdir(parents=True)
doc.write_bytes((repo / 'docs/promise/proof-templates.md').read_bytes())

failures = []
def run(label, argv, cwd, expect=0):
    with (work / (label + '.log')).open('wb') as out:
        rc = subprocess.run(argv, cwd=cwd, stdout=out, stderr=subprocess.STDOUT).returncode
    print(f'{label}: exit {rc}, expected {expect}', flush=True)
    if rc != expect:
        failures.append(label)
    return rc

# F1: the actual twelve prover statements, with no adversarial source added.
run('F1-prover-statement-check', ['bash', 'scripts/check-proof-statements.sh'], snapshot)
# That check's build log distinguishes a successful Lean build from a listing refusal.
lean = snapshot / 'lean'
model = lean / 'ProofRegression/Models/ReviewR3.lean'
model.write_bytes((fixtures / 'Models.lean').read_bytes())
run('probe-model-build', ['lake', 'build', 'ProofRegression.Models.ReviewR3'], lean)
for stem, label in [('Controls', 'positive-controls'), ('ZeroArgs', 'F2-zero-args'), ('BinderName', 'F3-binder-name')]:
    dest = lean / ('ProofRegression/' + stem + '.lean')
    dest.write_bytes((fixtures / (stem + '.lean')).read_bytes())
    run(label, ['lake', 'env', 'lean', str(dest.relative_to(lean))], lean)
print('Evidence:', work)
print('Failed expectations:', ', '.join(failures) if failures else 'none')
sys.exit(bool(failures))
