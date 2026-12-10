"""Compare the exact common method IDs and complete package costs with round 2.
Usage: compare.py <packages> <reports> <output-dir>
Retain all increases in build/; commit only the summary and evidence hashes.
"""
import collections, hashlib, json, pathlib, re, statistics, subprocess, sys
packages, reports, out = map(pathlib.Path, sys.argv[1:])
out.mkdir(parents=True, exist_ok=True)
baseline = pathlib.Path('build/m12-t5d-r2/continuation/whole-costs/methods.json')
oldrows = json.loads(baseline.read_text())
oldpackages = {r['package']:r for r in json.loads(pathlib.Path('build/m12-t5d-r2/continuation/whole-costs/packages.json').read_text())}
old = collections.defaultdict(list)
for r in oldrows:
    old[r['package']].append([r['method'], r['seconds']])
records = out/'round2-records.json'
records.write_text(json.dumps([dict(package=p,costs=costs) for p,costs in sorted(old.items())])+'\n')
subprocess.run([sys.executable, 'docs/notes/m12-t5d-round1/summarize-costs.py', str(packages), str(reports), str(out), str(records)], check=True)
rows = json.loads((out/'methods.json').read_text())
current = collections.defaultdict(list)
for r in rows:
    current[r['package']].append([r['method'], r['seconds']])
helpers, packageRows = [], []
for result in sorted(reports.glob('*.result')):
    fields = result.read_text().splitlines()[0].split('\t')
    if fields[0] != 'ok':
        continue
    unit = fields[1]
    commands = json.loads((packages/unit/'tv-timer-helpers.json').read_text())
    times = {int(i):float(t) for i,t in re.findall(r'tv-helper-cost: (\d+) ([0-9.eE+-]+)',result.with_suffix('.log').read_text())}
    assert set(times) == set(range(len(commands))), unit
    helpercost = sum(times.values())
    for i, command in enumerate(commands):
        helpers.append(dict(package=unit, seconds=times[i], **command))
    a,b = dict(old[unit]),dict(current[unit])
    common = sorted(a.keys() & b.keys())
    packageRows.append(dict(package=unit, baseline_seconds=oldpackages[unit]['current_seconds'],
        baseline_method_seconds=sum(a.values()), baseline_helper_seconds=oldpackages[unit]['helper_seconds'],
        current_method_seconds=sum(b.values()), helper_seconds=helpercost,
        current_seconds=sum(b.values())+helpercost, common_methods=len(common),
        baseline_common_seconds=sum(a[k] for k in common), current_common_seconds=sum(b[k] for k in common),
        baseline_first=old[unit][0] if old[unit] else None,
        current_first=current[unit][0] if current[unit] else None,
        added=sorted(b.keys()-a.keys()), removed=sorted(a.keys()-b.keys())))
(out/'helpers.json').write_text(json.dumps(helpers,ensure_ascii=False)+'\n')
(out/'packages.json').write_text(json.dumps(packageRows,ensure_ascii=False)+'\n')
summary = json.loads((out/'summary.json').read_text())
summary['package_costs'] = dict(packages=len(packageRows), baseline_seconds=sum(r['baseline_seconds'] for r in packageRows),
    current_method_seconds=sum(r['current_method_seconds'] for r in packageRows),
    helper_seconds=sum(r['helper_seconds'] for r in packageRows), current_seconds=sum(r['current_seconds'] for r in packageRows),
    raw_increases=sum(r['current_seconds']>r['baseline_seconds'] for r in packageRows))
summary['largest_package_increases'] = sorted((r for r in packageRows if r['current_seconds']>r['baseline_seconds']), key=lambda r:r['current_seconds']-r['baseline_seconds'], reverse=True)[:20]
summary['helper_commands'] = helpers
for p in [baseline,out/'helpers.json',out/'packages.json']:
    summary['evidence'][str(p)]=dict(bytes=p.stat().st_size,sha256=hashlib.sha256(p.read_bytes()).hexdigest())
(out/'comparison.json').write_text(json.dumps(summary,indent=2,ensure_ascii=False)+'\n')
print(json.dumps(summary['package_costs'],indent=2))
