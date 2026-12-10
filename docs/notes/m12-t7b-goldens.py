#!/usr/bin/env python3
"""Round-2 evidence harness: one check per golden, four foreground workers.
Run from the repository root after the library and CLI have been built.
Outputs (including complete refusals) stay under build/m12-t7b-r2-goldens/.
After repairing findings, --refused rechecks all refused/build-failed packages
in a separate build/m12-t7b-r2-goldens-recheck/ tree, preserving the first run.
"""
import concurrent.futures, collections, json, os, pathlib, re, shutil, subprocess, sys, time
root = pathlib.Path.cwd()
base = root/'tests/fixtures/expected'
original = root/'build/m12-t7b-r2-goldens'
packages = sorted((base/'lean').rglob('Tv.lean'))
assert len(packages) == 2184, len(packages)
if sys.argv[1:] == ['--refused']:
    assert (original/'summary.json').is_file(), 'finish the full census first'
    prior = [json.loads(s) for s in (original/'results.jsonl').read_text().splitlines()]
    assert len(prior) == len(packages)
    refused = {r['package'] for r in prior if r['rule'] or r['build_rc']}
    packages = [p for p in packages if str(p.parent.relative_to(base/'lean')) in refused]
    assert packages and len(packages) == len(refused)
    work = root/'build/m12-t7b-r2-goldens-recheck'
else:
    assert not sys.argv[1:], 'usage: m12-t7b-goldens.py [--refused]'
    work = original
work.mkdir(exist_ok=True)
# Obtain only the build configuration from the emitter. Every checked Lean
# source below is copied byte for byte from the golden package.
first = packages[0].parent.relative_to(base/'lean')
template = work/'config-template'
with (work/'config-template.log').open('wb') as log:
    subprocess.run([str(root/'bin/achates'), 'lean', '--lean-dir', str(root/'lean'),
        '--manifest', str(base/'manifest'/f'{first}.manifest.json'), '--out', str(template),
        str(base/'ir'/f'{first}.ir.json')], stdout=log, stderr=subprocess.STDOUT, check=True)
config = (template/'lakefile.toml').read_bytes()
toolchain = (root/'lean/lean-toolchain').read_bytes()
env = dict(os.environ, ACHATES_NO_REBUILD='1')
start = time.monotonic()

def run(cmd, out, err=None):
    with out.open('wb') as f:
        if err is None:
            return subprocess.run(cmd, stdout=f, stderr=subprocess.STDOUT, env=env).returncode
        with err.open('wb') as e:
            return subprocess.run(cmd, stdout=f, stderr=e, env=env).returncode

def one(tv):
    rel = tv.parent.relative_to(base/'lean')
    pkg = work/rel
    pkg.mkdir(parents=True, exist_ok=True)
    for src in tv.parent.glob('*.lean'):
        shutil.copyfile(src, pkg/src.name)
    (pkg/'lakefile.toml').write_bytes(config)
    (pkg/'lean-toolchain').write_bytes(toolchain)
    ir = base/'ir'/f'{rel}.ir.json'
    mf = base/'manifest'/f'{rel}.manifest.json'
    assert ir.is_file() and mf.is_file(), rel
    accepted = sum(m['status'] == 'ACCEPTED' for m in json.loads(mf.read_text())['methods'])
    emitter_files = None
    if sys.argv[1:] == ['--refused']:
        emitted = work/'emitter'/rel
        emitted.mkdir(parents=True, exist_ok=True)
        rc = run([str(root/'bin/achates'), 'lean', '--lean-dir', str(root/'lean'),
            '--manifest', str(mf), '--out', str(emitted), str(ir)], emitted/'emit.log')
        assert rc == 0, (rel, 'emitter failed')
        sources = list(tv.parent.glob('*.lean'))
        for src in sources:
            assert src.read_bytes() == (emitted/src.name).read_bytes(), (rel, src.name, 'golden differs from emitter')
        emitter_files = len(sources)
    then = time.monotonic()
    build_rc = run(['bash', 'scripts/lake.sh', '--root', str(root), '-C', str(pkg), 'build', 'Types', 'Consts', 'Funs', 'Ir', 'Tv'], pkg/'build.log')
    check_rc = run(['bash', 'scripts/lake.sh', '--root', str(root), '-C', str(root/'lean'), 'env', 'lean', '--run', str(root/'lean/AchatesProof/TvCheck/Main.lean'), '--package', str(pkg), '--manifest', str(mf), '--ir', str(ir)], pkg/'check.out', pkg/'check.err')
    out, err = (pkg/'check.out').read_text(), (pkg/'check.err').read_text()
    summaries = re.findall(r'^tv-check: (\d+) accepted, (\d+) validated, (\d+) uncovered$', out, re.M)
    row = dict(package=str(rel), accepted=accepted, build_rc=build_rc, check_rc=check_rc, seconds=round(time.monotonic()-then, 3), emitter_files=emitter_files)
    if check_rc == 0 and len(summaries) == 1:
        a,v,u = map(int,summaries[0])
        assert a == accepted and v+u == a, row
        assert len(re.findall('^ok\t', out, re.M)) == v
        assert len(re.findall('^uncovered\t', out, re.M)) == u
        row.update(validated=v, uncovered=u, rule=None)
    else:
        rules = re.findall(r'^refused\t[^\n]*?\t([^\t\n]+)\t', err, re.M)
        rules = [r for r in rules if r not in ['stage1.run', 'stage2.run']]
        row.update(validated=0, uncovered=0, rule=rules[0] if rules else 'NO_RULE', detail=err[:4000])
    (pkg/'result.json').write_text(json.dumps(row,sort_keys=True)+'\n')
    return row

rows=[]
with (work/'results.jsonl').open('w') as results, concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    for future in concurrent.futures.as_completed([pool.submit(one,tv) for tv in packages]):
        row=future.result()
        rows.append(row)
        results.write(json.dumps(row, sort_keys=True)+'\n'); results.flush()
        if row['rule'] or row['build_rc']:
            print('REFUSED', row['package'], 'build', row['build_rc'], 'check', row['check_rc'], row['rule'], flush=True)
        if len(rows)%25==0 or len(rows)==len(packages):
            print('PROGRESS',len(rows),'/',len(packages),'validated',sum(r['validated'] for r in rows),'uncovered',sum(r['uncovered'] for r in rows),'refused',sum(bool(r['rule']) for r in rows),'wall',round(time.monotonic()-start,1), flush=True)
summary = dict(packages=len(rows), accepted=sum(r['accepted'] for r in rows), validated=sum(r['validated'] for r in rows), uncovered=sum(r['uncovered'] for r in rows), refused=sum(bool(r['rule']) for r in rows), build_failures=sum(bool(r['build_rc']) for r in rows), rules=dict(collections.Counter(r['rule'] for r in rows if r['rule'])), wall_seconds=round(time.monotonic()-start,3))
(work/'summary.json').write_text(json.dumps(summary,sort_keys=True,indent=2)+'\n')
print('GOLDEN SUMMARY',json.dumps(summary,sort_keys=True),flush=True)
raise SystemExit(bool(summary['refused'] or summary['build_failures']))
