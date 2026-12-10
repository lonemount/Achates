#!/usr/bin/env python3
"""C1-S5-r: join step 3's reports with the rerun's, by entry (decision C1-S5, item 4)."""
import json, re, sys, tomllib, collections
R = 'docs/runs/'
COMPONENTS = ['runtime', 'jdk', 'lift', 'structure', 'own', 'emit', 'ir', 'kotlin']
STATUSES = ['caught', 'survived', 'equivalent', 'stale', 'does not compile', 'not applicable', 'harness error']
cat = [m['id'] for m in tomllib.load(open('mutation/catalog.toml', 'rb'))['mutant']]
assert len(cat) == len(set(cat)) == 242, len(cat)
plan = open('plan/C1-tasks.md').read()
out = {}
def memo(path):
    return [l for l in open(path).read().splitlines() if 'come from the memo' in l][0]
def snap(path):
    return open(path).read().split('mutation-snapshot\t')[1].split()[0]
def invocations(tier):
    s3 = f'{R}C1-s3-{tier}.log'; r = f'{R}C1-s5r-{tier}.log'
    only = re.search(r'^bin/achates mutate --targets lift,own,ir --tier %s --jobs 2 --only (\S+)' % tier, plan, re.M).group(1)
    return [f'- Step 3: `bin/achates mutate --targets all --tier {tier} --report build/mutation-{tier}.md`; tree `a300a798`; jobs 1; "{memo(s3)}"; snapshot `{snap(s3)}`; control pass.',
            f'- Rerun: `bin/achates mutate --targets lift,own,ir --tier {tier} --jobs 2 --only {only} --report build/mutation-{tier}-s5r.md`; tree `611ddf3e`; jobs 2; "{memo(r)}"; snapshot `{snap(r)}`; control pass.']
checks = []
def check(ok, text):
    checks.append((ok, text))
    if not ok: print('CHECK FAILED:', text)
for tier in ('quick', 'deep'):
    base = json.load(open(f'{R}C1-mutate-{tier}.json'))
    rer = json.load(open(f'{R}C1-s5r-mutate-{tier}.json'))
    assert base['tier'] == rer['tier'] == tier
    cmd = re.search(r'^bin/achates mutate --targets lift,own,ir --tier %s --jobs 2 --only (\S+) --report' % tier, plan, re.M).group(1).split(',')
    bmap = {e['id']: e for e in base['entries']}
    rmap = {e['id']: e for e in rer['entries']}
    check(sorted(bmap) == sorted(cat), f'{tier}: step 3 has every catalog id once ({len(bmap)} rows, {len(base["entries"])} entries)')
    check(len(base['entries']) == len(bmap), f'{tier}: step 3 ids unique')
    check(len(rer['entries']) == len(rmap), f'{tier}: rerun ids unique')
    derived = sorted(i for i, e in bmap.items()
                     if (e['status'] == 'harness error' and i != 'lift-cf2-name-only') or e['status'] == 'survived')
    check(sorted(cmd) == derived, f'{tier}: the --only list ({len(cmd)}) = step 3 harness errors other than kind (a), plus survivors ({len(derived)})')
    check(sorted(rmap) == sorted(cmd), f'{tier}: rerun ids exactly its selection ({len(rmap)})')
    joined = []
    for e in base['entries']:
        e2 = dict(rmap[e['id']]) if e['id'] in rmap else dict(e)
        e2['source'] = 'rerun' if e['id'] in rmap else 'step3'
        if e['id'] in rmap: e2['step3_status'] = e['status']
        joined.append(e2)
    summary = []
    for c in COMPONENTS + ['all']:
        rows = [e for e in joined if c == 'all' or e['component'] == c]
        counts = {s: sum(1 for e in rows if e['status'] == s) for s in STATUSES}
        assert sum(counts.values()) == len(rows)
        den = len(rows) - counts['equivalent']
        summary.append({'component': c, 'selected': len(rows), 'counts': counts, 'denominator': den,
                        'kill_rate_percent': round(100 * counts['caught'] / den, 2) if den else None})
    # totals counted again against the parts: step 3's row count, minus the rerun's rows, plus the rerun's
    bt = [s for s in base['summary'] if s['component'] == 'all'][0]['counts']
    for s in STATUSES:
        expect = bt[s] - sum(1 for i in rmap if bmap[i]['status'] == s) + sum(1 for e in rer['entries'] if e['status'] == s)
        got = [x for x in summary if x['component'] == 'all'][0]['counts'][s]
        check(expect == got, f'{tier}: total "{s}" = step 3 {bt[s]} - rerun rows leaving + rerun rows arriving = {expect}')
    check([x for x in summary if x['component'] == 'all'][0]['selected'] == 242, f'{tier}: 242 rows')
    check(all(e['source'] == 'step3' and {k: v for k, v in e.items() if k != 'source'} == bmap[e['id']] for e in joined if e['id'] not in rmap), f'{tier}: every other row is step 3\'s, byte for byte')
    out[tier] = dict(base=base, rer=rer, joined=joined, summary=summary, bmap=bmap, rmap=rmap)
    json.dump({'schema': 'achates-mutation/1', 'tier': tier, 'joined_from': ['C1-mutate-%s.json' % tier, 'C1-s5r-mutate-%s.json' % tier],
               'control': {'step3': base['control'], 'rerun': rer['control']}, 'summary': summary, 'entries': joined},
              open(f'build/C1-mutate-{tier}-joined.json', 'w'), indent=1)
    L = [f'# Mutation report, joined ({tier})', '',
         *invocations(tier), '',
         f'Computed by `build/join_s5r.py` from `C1-mutate-{tier}.json` (step 3, 242 rows) and `C1-s5r-mutate-{tier}.json` (C1-S5-r, {len(rmap)} rows, which replace step 3\'s rows of the same ids). Kill rate = caught / (selected minus equivalent).', '',
         '| Component | Selected | Caught | Survived | Equivalent | Stale | Does not compile | Not applicable | Harness error | Kill rate |', '|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|']
    for s in summary:
        c = s['counts']
        L.append(f"| {s['component']} | {s['selected']} | {c['caught']} | {c['survived']} | {c['equivalent']} | {c['stale']} | {c['does not compile']} | {c['not applicable']} | {c['harness error']} | {'—' if s['kill_rate_percent'] is None else '%.2f%%' % s['kill_rate_percent']} |")
    L += ['', f'Rows from the rerun ({len(rmap)}), with step 3\'s status:', '', '| ID | Component | Step 3 | Rerun | Caught by | Detection |', '|---|---|---|---|---|---|']
    for e in joined:
        if e['source'] == 'rerun':
            L.append(f"| {e['id']} | {e['component']} | {e['step3_status']} | {e['status']} | {e['caught_by']} | {e['attempts'][-1]['detection'] if e['attempts'] else ''} |")
    L += ['', 'Non-catches of the joined report:', '', '| ID | Component | Status | Source |', '|---|---|---|---|']
    for e in joined:
        if e['status'] != 'caught':
            L.append(f"| {e['id']} | {e['component']} | {e['status']} | {e['source']} |")
    open(f'build/C1-mutate-{tier}-joined.md', 'w').write('\n'.join(L) + '\n')
print('\n'.join(('ok   ' if ok else 'FAIL ') + t for ok, t in checks))
for tier in out:
    print(tier, [(s['component'], s['selected'], s['counts']['caught'], s['counts']['harness error'], s['kill_rate_percent']) for s in out[tier]['summary']])
    mv = [(i, out[tier]['bmap'][i]['status'], out[tier]['rmap'][i]['status']) for i in out[tier]['rmap']]
    print(tier, 'moved:', collections.Counter((a, b) for _, a, b in mv))
sys.exit(0 if all(ok for ok, _ in checks) else 1)
