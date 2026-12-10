#!/usr/bin/env python3
"""C1-S4-r: the final reports. Quick is the whole run (copied, checked); deep is C1-S5-r's joined deep report with this run's rows (decision C1-S5, item 4)."""
import json, tomllib, subprocess, collections, sys
R = 'docs/runs/'
COMPONENTS = ['runtime', 'jdk', 'lift', 'structure', 'own', 'emit', 'ir', 'kotlin']
STATUSES = ['caught', 'survived', 'equivalent', 'stale', 'does not compile', 'not applicable', 'harness error']
cat = [m['id'] for m in tomllib.load(open('mutation/catalog.toml', 'rb'))['mutant']]
old = {m['id']: m for m in tomllib.loads(subprocess.check_output(['git', 'show', '611ddf3e:mutation/catalog.toml'], text=True))['mutant']}
new = {m['id']: m for m in tomllib.load(open('mutation/catalog.toml', 'rb'))['mutant']}
checks = []
def check(ok, text):
    checks.append((ok, text))
    if not ok: print('CHECK FAILED:', text)
def tab(rows):
    out = []
    for c in COMPONENTS + ['all']:
        rs = [e for e in rows if c == 'all' or e['component'] == c]
        counts = {s: sum(1 for e in rs if e['status'] == s) for s in STATUSES}
        assert sum(counts.values()) == len(rs)
        den = len(rs) - counts['equivalent']
        out.append({'component': c, 'selected': len(rs), 'counts': counts, 'denominator': den,
                    'kill_rate_percent': round(100 * counts['caught'] / den, 2) if den else None})
    return out
qj = json.load(open(R + 'C1-mutate-quick-joined.json')); qf = json.load(open(R + 'C1-mutate-quick-final.json'))
dj = json.load(open(R + 'C1-mutate-deep-joined.json')); dr = json.load(open(R + 'C1-s4r-mutate-deep.json'))
qjm = {e['id']: e for e in qj['entries']}; qfm = {e['id']: e for e in qf['entries']}
djm = {e['id']: e for e in dj['entries']}; drm = {e['id']: e for e in dr['entries']}
only = open(R + 'C1-s4r-deep-only.txt').read().strip().split(',')
catids = open(R + 'C1-s4r-catalog-ids.txt').read().split()
check(sorted(qfm) == sorted(cat) and len(qf['entries']) == 242, 'quick: every catalog id once (242 rows)')
check(sorted(catids) == sorted(i for i in new if new[i] != old.get(i)), f'catalog ids = entries whose table differs from 611ddf3e ({len(catids)})')
moved = sorted(i for i in qfm if qfm[i]['status'] != qjm[i]['status'])
check(sorted(only) == sorted(set(catids) | set(moved)), f'deep --only list ({len(only)}) = catalog ids ({len(catids)}) + quick rows that moved ({len(moved)}), as a set')
check(sorted(drm) == sorted(only) and len(dr['entries']) == len(drm), f'deep rerun ids exactly its selection ({len(drm)})')
check(sorted(djm) == sorted(cat), 'deep: C1-S5-r joined has every catalog id once')
joined = []
for e in dj['entries']:
    r = {k: v for k, v in e.items() if k not in ('source', 'step3_status')}
    if e['id'] in drm:
        e2 = dict(drm[e['id']]); e2['source'] = 's4r'; e2['previous_status'] = e['status']
    else:
        e2 = dict(e); e2['source'] = e.get('source', 'step3')
    joined.append(e2)
check(all({k: v for k, v in e.items() if k != 'source'} == {k: v for k, v in djm[e['id']].items() if k != 'source'} for e in joined if e['source'] != 's4r'), 'deep: every row not in the rerun is C1-S5-r joined row, byte for byte (source tag aside)')
summ = tab(joined)
bt = [s for s in dj['summary'] if s['component'] == 'all'][0]['counts']
for s in STATUSES:
    exp = bt[s] - sum(1 for i in drm if djm[i]['status'] == s) + sum(1 for e in dr['entries'] if e['status'] == s)
    got = [x for x in summ if x['component'] == 'all'][0]['counts'][s]
    check(exp == got, f'deep: total "{s}" = joined {bt[s]} - rerun rows leaving + arriving = {exp}')
check([x for x in summ if x['component'] == 'all'][0]['selected'] == 242, 'deep: 242 rows')
qsum = tab(qf['entries'])
check(qsum == [{**s} for s in qf['summary']] or [ (a['component'], a['counts']) for a in qsum] == [(a['component'], a['counts']) for a in qf['summary']], 'quick: totals counted again from the rows equal the report\'s own summary')
# the quick rows that moved: also listed
json.dump({'schema': 'achates-mutation/1', 'tier': 'deep', 'joined_from': ['C1-mutate-deep-joined.json', 'C1-s4r-mutate-deep.json'],
           'control': {'previous': dj['control'], 's4r': dr['control']}, 'summary': summ, 'entries': joined},
          open('build/C1-mutate-deep-final.json', 'w'), indent=1)
L = ['# Mutation report, final (deep)', '',
     '- Joined deep (C1-S5-r): `docs/runs/C1-mutate-deep-joined.json` (step 3 rows, with C1-S5-r\'s 22 rows).',
     f'- Rerun: `bin/achates mutate --targets all --tier deep --jobs 2 --only <{len(only)} ids of C1-s4r-deep-only.txt> --report build/mutation-deep-s4r.md`; tree `9e1edf65`; jobs 2; "0 of {len(only)} entries come from the memo, {len(only)} to run"; control pass.', '',
     f'Computed by `docs/runs/C1-s4r-join.py`. The {len(drm)} rows of the rerun replace the joined report\'s rows of the same ids. Kill rate = caught / (selected minus equivalent).', '',
     '| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|']
for s in summ:
    c = s['counts']
    L.append(f"| {s['component']} | {s['selected']} | {c['caught']} | {c['survived']} | {c['equivalent']} | {c['stale']} | {c['does not compile']} | {c['not applicable']} | {c['harness error']} | {'—' if s['kill_rate_percent'] is None else '%.2f%%' % s['kill_rate_percent']} |")
L += ['', f'Rows from the rerun ({len(drm)}):', '', '| ID | Component | Before | Now | Caught by | Detection |', '|---|---|---|---|---|---|']
for e in joined:
    if e['source'] == 's4r':
        L.append(f"| {e['id']} | {e['component']} | {e['previous_status']} | {e['status']} | {e['caught_by']} | {e['attempts'][-1]['detection'] if e['attempts'] else ''} |")
L += ['', 'Non-catches of the final report:', '', '| ID | Component | Status | Source |', '|---|---|---|---|']
for e in joined:
    if e['status'] != 'caught':
        L.append(f"| {e['id']} | {e['component']} | {e['status']} | {e['source']} |")
open('build/C1-mutate-deep-final.md', 'w').write('\n'.join(L) + '\n')
print('\n'.join(('ok   ' if ok else 'FAIL ') + t for ok, t in checks))
print('deep', [(s['component'], s['selected'], s['counts']['caught'], s['counts']['harness error'], s['counts']['not applicable'], s['kill_rate_percent']) for s in summ])
print('quick moved', collections.Counter((qjm[i]['status'], qfm[i]['status']) for i in moved))
print('deep moved', collections.Counter((djm[i]['status'], drm[i]['status']) for i in drm))
sys.exit(0 if all(ok for ok, _ in checks) else 1)
