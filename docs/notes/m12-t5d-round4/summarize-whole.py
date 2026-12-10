"""Combine disjoint prefix/continuation verdicts; no cost comparison.

Usage: summarize-whole.py whole-PREFIX whole-CONTINUATION
Run only after the continuation has finished, on the unchanged sources.
"""
import collections
import hashlib
import json
import pathlib
import sys

root = pathlib.Path.cwd()
out = root / 'build/m12-t5d-r4'
prefix, continuation = sys.argv[1:]
selection = json.loads((out / (continuation + '-selection.json')).read_text())
assert selection['prefix'] == prefix
completion = json.loads((out / (continuation + '.json')).read_text())
assert completion['exit'] in (0, 1), 'continuation did not finish normally'
snapshot = out / 'final-sources-containers.json'
assert hashlib.sha256(snapshot.read_bytes()).hexdigest() == selection['source_manifest_sha256']
for row in json.loads(snapshot.read_text()):
    assert hashlib.sha256((root / row['path']).read_bytes()).hexdigest() == row['sha256'], row['path']

records = {}
parts = []
uncovered = collections.Counter()
for tag in (prefix, continuation):
    part = dict(tag=tag, packages=0, accepted_methods=0, theorems_built=0, failures=0, memoized=0)
    seen = set()
    reports = out / (tag + '-reports')
    for result in sorted(reports.glob('*.result')):
        lines = [line.split('\t') for line in result.read_text().splitlines()]
        verdict = lines[0]
        status, unit = verdict[:2]
        assert status in ('ok', 'fail') and unit not in records, str(result)
        assert result.name == hashlib.sha256(unit.encode()).hexdigest()[:20] + '.result'
        seen.add(unit)
        part['packages'] += 1
        accepted, theorems, phase = (int(verdict[2]), int(verdict[3]), '') if status == 'ok' else (0, 0, verdict[2])
        part['accepted_methods'] += accepted
        part['theorems_built'] += theorems
        part['failures'] += status == 'fail'
        for line in lines[1:]:
            assert line[1] == unit
            if line[0] == 'uncovered':
                uncovered[line[2]] += int(line[3])
            elif line[0] == 'memoized':
                part['memoized'] += 1
            else:
                raise RuntimeError('unknown report row: ' + str(line))
        records[unit] = [unit, status, str(accepted), str(theorems), phase, tag]
    expected = set(selection['prefix_verdicts']) if tag == prefix else set(selection['remaining'])
    assert seen == expected, (tag, 'missing', sorted(expected - seen), 'unexpected', sorted(seen - expected))
    if tag == prefix:
        for unit, verdict in selection['prefix_verdicts'].items():
            assert (reports / (hashlib.sha256(unit.encode()).hexdigest()[:20] + '.result')).read_text().splitlines()[0].split('\t') == verdict
    parts.append(part)
assert len(records) == selection['total_packages']

verdicts = root / 'docs/notes/m12-t5d-round4/whole-verdicts.tsv'
verdicts.write_text('package\tresult\taccepted_methods\ttheorems_built\tfailure_phase\tpart\n' +
    ''.join('\t'.join(records[unit]) + '\n' for unit in sorted(records)))
summary = {key: sum(part[key] for part in parts) for key in parts[0] if key != 'tag'}
summary.update(parts=parts, uncovered_methods_by_kind=dict(sorted(uncovered.items())),
    failures_by_package_and_phase=[dict(package=unit, phase=row[4]) for unit, row in sorted(records.items()) if row[1] == 'fail'],
    source_manifest_sha256=selection['source_manifest_sha256'],
    verdicts_sha256=hashlib.sha256(verdicts.read_bytes()).hexdigest(), verdicts_bytes=verdicts.stat().st_size,
    continuation_wall_seconds=completion['wall_seconds'],
    prefix_wall_seconds=json.loads((out / (prefix + '.json')).read_text())['wall_seconds'])
evidence = []
for tag in (prefix, continuation):
    paths = list((out / (tag + '-reports')).rglob('*'))
    paths += [out / (tag + '.log'), out / (tag + '.json'), out / (tag + '-process.json')]
    if tag == continuation:
        paths.append(out / (tag + '-selection.json'))
    for path in sorted(paths):
        if path.is_file():
            evidence.append(dict(path=str(path.relative_to(out)), bytes=path.stat().st_size,
                sha256=hashlib.sha256(path.read_bytes()).hexdigest()))
manifest = out / 'whole-combined-report-manifest.json'
manifest.write_text(json.dumps(evidence, indent=2) + '\n')
summary.update(evidence_files=len(evidence), evidence_bytes=sum(row['bytes'] for row in evidence),
    evidence_manifest_bytes=manifest.stat().st_size,
    evidence_manifest_sha256=hashlib.sha256(manifest.read_bytes()).hexdigest())
(out / 'whole-combined-summary.json').write_text(json.dumps(summary, indent=2) + '\n')
print('packages\taccepted methods\ttheorems built\tfailures\tmemoized')
print('\t'.join(str(summary[k]) for k in ['packages', 'accepted_methods', 'theorems_built', 'failures', 'memoized']))
for part in parts:
    print(part['tag'] + '\t' + '\t'.join(str(part[k]) for k in ['packages', 'accepted_methods', 'theorems_built', 'failures', 'memoized']))
print('failures by package and phase')
for failure in summary['failures_by_package_and_phase']:
    print(failure['package'] + '\t' + failure['phase'])
sys.exit(bool(summary['failures']))
