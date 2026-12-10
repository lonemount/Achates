"""Record final-run summaries/hashes; keep all raw rows and logs under build/."""
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)
import collections, hashlib, json, pathlib, re, shutil

base = pathlib.Path('build/m12-t5d-r2')
whole = base/'continuation'
dest = pathlib.Path('docs/notes/m12-t5d-round2')
def evidence(path):
    return dict(path=str(path), bytes=path.stat().st_size, sha256=hashlib.sha256(path.read_bytes()).hexdigest())

probes = json.loads((dest/'probes.json').read_text())
for row in probes['source_files']:
    assert hashlib.sha256(pathlib.Path(row['path']).read_bytes()).hexdigest() == row['sha256'], row['path']
actual = {str(p) for p in pathlib.Path('lean/AchatesProof/Tv').rglob('*.lean')}
actual |= {'lean/AchatesExec/Sem/Tv.lean', 'frontend/emit/src/main/java/achates/emit/TvEmitter.java'}
assert actual == {r['path'] for r in probes['source_files']}
assert subprocess.check_output(['git','diff','40b498613','--','frontend','lean'],text=True) == ''

reports = []
for result in sorted((whole/'whole-reports').glob('*.result')):
    fields = result.read_text().splitlines()[0].split('\t')
    assert fields[0] == 'ok' and len(fields) == 4
    unit = fields[1]
    files = [result, result.with_suffix('.log'), result.with_suffix('.listing'), result.with_suffix('.sources.tsv')]
    files += [whole/'whole-packages'/unit/name for name in ['Tv.unmeasured.txt','tv-timer-methods.json','tv-timer-helpers.json']]
    reports.append(dict(package=unit, accepted=int(fields[2]), theorems=int(fields[3]), evidence=[evidence(p) for p in files]))
assert len(reports) == 2192
manifest = whole/'whole-evidence.json'
manifest.write_text(json.dumps(reports,ensure_ascii=False)+'\n')

commands = {
    'whole-continuation': '2192 packages / 12622 accepted / 12571 audited theorems / 0 failures / 0 memoized',
    'paired-costs-continuation': '32/32 full package builds pass (two pairs, reversed source order, eight fixed packages)',
    'profile-costs-plain-continuation': 'round1: full package profile passed; round2: full package profile passed',
    'review-main-gate-continuation': 'M12-T5d: 0 failure(s)',
    'review-main-deep-continuation': 'M12-T5d: 0 failure(s)',
    'review-t4-continuation': 'M12-T4 review: 0 failure(s)',
    'proofs-continuation': 'proofs: ok',
    't0-continuation': 'total ok',
}
runs = []
for name, summary in commands.items():
    row = json.loads((base/(name+'.json')).read_text())
    assert row['exit'] == 0, name
    log = base/(name+'.log')
    if name.startswith('review-') or name.startswith('proofs-') or name.startswith('t0-'):
        assert summary in log.read_text(), name
    if name == 't0-continuation':
        summary = next(line for line in reversed(log.read_text().splitlines()) if 'total ok' in line)
    runs.append(dict(row, summary=summary, log=evidence(log)))

paired = json.loads((whole/'paired/records.json').read_text())
assert len(paired) == 32 and all(r['exit']==0 for r in paired)
units = collections.defaultdict(dict)
for row in paired:
    units[row['package']][row['version'],row['rep']] = row
pair_summary = []
for unit, versions in units.items():
    pairs = []
    for rep in range(2):
        a,b = versions['round1',rep], versions['round2',rep]
        pairs.append(dict(rep=rep, baseline_seconds=a['complete_seconds'], current_seconds=b['complete_seconds'],
            delta=b['complete_seconds']-a['complete_seconds']))
    pair_summary.append(dict(package=unit,pairs=pairs))

raw_files = [manifest, whole/'paired/records.json', whole/'paired/library-round1.log',
    whole/'paired/profile-plain-round1.log', whole/'paired/profile-plain-round2.log']
raw_files += [whole/'whole-costs'/name for name in ['methods.json','methods.tsv','raw-increases.json',
    'packages.json','helpers.json','increase-inspection.json']]
diagnostics = []
for name, pid in [('profile-costs-continuation',744278),('profile-costs-light-continuation',744426)]:
    row = json.loads((base/(name+'.json')).read_text())
    options = ['profiler true', 'trace.profiler true', 'trace.profiler.threshold 25', 'profiler.threshold 20']
    if name == 'profile-costs-continuation':
        options.append('trace.Kernel true')
    diagnostics.append(dict(row, stopped_leaf_pid=pid,
        diagnostic_options=options,
        disposition='detailed diagnostic tracing stopped deliberately while active; no acceptance test failure; no cost claim',
        log=evidence(base/(name+'.log'))))
result = dict(starting_head='195872e00', source_commit='40b498613',
    source_sha256=probes['source_sha256'], source_files=len(probes['source_files']),
    source_unchanged=True, cores='12-15', workers=3, alone=True,
    round1_source='9e308dad6', counts=dict(packages=2192,accepted=12622,theorems=12571,failures=0,memoized=0),
    outside_failures=[], runs=runs, paired=pair_summary, evidence=[evidence(p) for p in raw_files],
    abandoned_trace_diagnostics=diagnostics)
(dest/'continuation.json').write_text(json.dumps(result,indent=2,ensure_ascii=False)+'\n')
for a,b in [('comparison.json','whole-comparison.json'),('inspection-summary.json','cost-inspection.json')]:
    shutil.copyfile(whole/'whole-costs'/a, dest/b)
print('final continuation: source unchanged; whole 2192/12622/12571/0/0; 32 paired builds and all required final runs pass')
