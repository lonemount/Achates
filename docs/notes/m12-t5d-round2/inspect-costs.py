"""Inspect every raw method/package increase against round 1, without a tolerance.
Usage: inspect-costs.py <whole-costs>. Raw row-by-row evidence stays under build/.
"""
import collections, hashlib, json, pathlib, re, sys

out = pathlib.Path(sys.argv[1])
old = pathlib.Path('build/m12-t5d-r1/all-acceptance-packages')
new = pathlib.Path('build/m12-t5d-r2/continuation/whole-packages')
methods = json.loads((out/'methods.json').read_text())
packages = json.loads((out/'packages.json').read_text())
by_package = {p['package']: p for p in packages}
assert len(by_package) == len(packages) == 2192
assert len({(r['package'], r['method']) for r in methods}) == len(methods) == 12571
identical = collections.Counter()
source_rows = []
commands = 0
for p in packages:
    unit = p['package']
    assert not p['added'] and not p['removed'], unit
    row = dict(package=unit, files={})
    for name in ['Types.lean', 'Consts.lean', 'Funs.lean', 'Ir.lean', 'Tv.unmeasured.txt']:
        a, b = old/unit/name, new/unit/name
        x, y = a.read_bytes(), b.read_bytes()
        if name == 'Tv.unmeasured.txt':
            # Remove exactly the authorized command plus its emitted leading blank.
            lines = re.findall(rb'^achates_tv_helper .*$', y, re.M)
            commands += len(lines)
            for line in lines:
                y = y.replace(b'\n'+line+b'\n', b'')
        assert x == y, (unit, name)
        identical[name] += 1
        row['files'][name] = dict(baseline_sha256=hashlib.sha256(x).hexdigest(),
            current_sha256=hashlib.sha256(b.read_bytes()).hexdigest())
    source_rows.append(row)
assert commands == 15

def group(row):
    kinds = set(row['kinds'])
    for label, keys in [
        ('static reads', {'place.static'}), ('marker calls', {'call.marker'}),
        ('JDK calls', {'call.jdk'}), ('CHA calls', {'call.cha'}),
        ('nullable', {'flag.nullable'}), ('unsigned', {'flag.unsigned'}),
        ('closed trees', {'sealed', 'expr.test', 'narrow'}),
        ('constructors', {'constructor'}), ('ordinary calls', {'call.exact', 'call.static'}),
        ('loops', {'stmt.loop', 'stmt.while'})]:
        if kinds & keys:
            return label
    return 'other scalar/control'

increases = []
groups = collections.defaultdict(list)
for row in methods:
    assert row['baseline'] is not None
    if row['seconds'] <= row['baseline']:
        continue
    p = by_package[row['package']]
    inspected = dict(row, delta=row['seconds']-row['baseline'], group=group(row),
        package_delta=p['current_seconds']-p['baseline_seconds'],
        package_helper_seconds=p['helper_seconds'],
        first_theorem=row['method'] == p['current_first'][0],
        disposition='whole-run measurement; identical model, IR, statement and order; no failure')
    groups[inspected['group']].append(inspected)
    increases.append(inspected)
package_increases = [dict(p, delta=p['current_seconds']-p['baseline_seconds'],
    disposition='whole-run measurement; complete theorem plus helper-command cost; no failure')
    for p in packages if p['current_seconds'] > p['baseline_seconds']]
assert len(increases) == 5436 and len(package_increases) == 765
group_rows = []
for name, rows in sorted(groups.items()):
    top = max(rows, key=lambda r: r['delta'])
    group_rows.append(dict(group=name, increases=len(rows),
        baseline_seconds=sum(r['baseline'] for r in rows), current_seconds=sum(r['seconds'] for r in rows),
        max_delta=top['delta'], max_package=top['package'], max_method=top['method']))
raw = out/'increase-inspection.json'
raw.write_text(json.dumps(dict(methods=increases, packages=package_increases,
    source_comparisons=source_rows), ensure_ascii=False)+'\n')
summary = dict(method_increases=len(increases), package_increases=len(package_increases),
    identical_files=dict(identical), helper_commands=commands, groups=group_rows,
    first_theorem_increases=sum(r['first_theorem'] for r in increases),
    increases_in_falling_or_equal_packages=sum(r['package_delta'] <= 0 for r in increases),
    raw=dict(path=str(raw), bytes=raw.stat().st_size, sha256=hashlib.sha256(raw.read_bytes()).hexdigest()))
(out/'inspection-summary.json').write_text(json.dumps(summary, indent=2)+'\n')
print(json.dumps(summary, indent=2))
