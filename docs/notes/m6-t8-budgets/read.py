#!/usr/bin/env python3
"""M6-T8's reading: the same work's CPU and wall seconds on OLD and on NEW, from gate and t0 tables already committed.

Run from the repository root: python3 docs/notes/m6-t8-budgets/read.py
It reads git objects only (every source is pinned to a commit below), runs nothing else and writes nothing.
Its output is docs/notes/m6-t8-budgets/read.out; docs/notes/m6-t8-budgets.md says what each section means.
"""
import gzip, math, re, statistics, subprocess

MAIN = '60c7a263c5'        # main after C1-host-probe's merge
OLD_RUNS = MAIN + ':docs/runs/M5.md'
# A gate: (tree, table record, line of its header, the log with its "reads run:" lines or None, what it was).
# OLD (wy-home-linux): the counted gates whose product trees equal NEW's (section 1 checks it).
OLD = [('9b2a25e5', OLD_RUNS, 38831, MAIN + ':docs/notes/m5-f3b-f2-data/round2-repair-gate.log', 'M5-F3b-f2 round-2 repair'),
       ('9605ef8f', OLD_RUNS, 39033, None, 'C1-S2-f1 step 1.6'), ('f776d741', OLD_RUNS, 39194, None, 'C1-S2-f2'),
       ('143a3850', OLD_RUNS, 39367, None, 'C1-S2-f2 repair'), ('315733dd', OLD_RUNS, 39512, None, 'C1-S2-f4 round 1'),
       ('6172f1a6', OLD_RUNS, 39656, None, 'C1-S2-f4 round 2'), ('1fbbb940', OLD_RUNS, 39797, None, 'C1-S2-f4 round 3'),
       ('81fdf06b', OLD_RUNS, 39938, None, 'C1-S2-f4 round 4'), ('4e259a6f', OLD_RUNS, 40081, None, 'C1-S2-f4 round 5')]
# NEW (wy-home-dual), lane T (cpuset 0,2,4,6, cpu.max 400000 100000): every counted gate committed whose product tree is main's.
NEW = [('ed1ae158', MAIN + ':docs/notes/host-move.md', 291, None, 'C1-host-probe, first gate (red on a check)'),
       ('eff4a1a7', MAIN + ':docs/notes/host-move.md', 452, None, 'C1-host-probe, continuation'),
       ('69acdf35', '054389b98e:docs/notes/m6-t1a-repaired-gate-table.txt', 1, '054389b98e:docs/notes/m6-t1a-repaired-gate.log', 'M6-T1a text, repaired'),
       ('ee9467fe', '8a97c1dbd8:docs/notes/m6-t2a-gate-data/gate-1.table.txt', 1, '8a97c1dbd8:docs/notes/m6-t2a-gate-data/gate-1.log.gz', 'M6-T2a text'),
       ('e36a506f', 'f7df5da566:docs/notes/m6-t3a-lane-t/gate.log', 13172, 'f7df5da566:docs/notes/m6-t3a-lane-t/gate.log', 'M6-T3a text'),
       ('84856746', 'f0c4525354:docs/notes/m6-t4a-gate.md', 55, None, 'M6-T4a text'),
       ('7132b752', 'c4f6270d28:docs/notes/kotlin-intrinsics/gate.txt', 4081, 'c4f6270d28:docs/notes/kotlin-intrinsics/gate.txt', 'M6-T5 catalog')]
# NEW, lane T, trees that change the product (keys move): read for what they cost, never for the ratio.
NEW_KEYS = [('c7749957', '70a00cc0e2:docs/notes/m6-p1-f1-data/plain-lane-t/gate.log', None, '70a00cc0e2:docs/notes/m6-p1-f1-data/plain-lane-t/gate.log', 'M6-P1-f1 parts 1 to 6'),
            ('b41dd0fd', '70a00cc0e2:docs/notes/m6-p1-f1-data/part7b/lane-t/gate-table.txt', 1, None, 'M6-P1-f1 parts 7 and 7b'),
            (None, '70a00cc0e2:docs/notes/m6-p1-f1-data/final-lane-t-gate.log', None, '70a00cc0e2:docs/notes/m6-p1-f1-data/final-lane-t-gate.log', 'M6-P1-f1, an earlier gate (red: a set over its cap)'),
            (None, '20eb0c663a:docs/notes/c1-codecache-f1-data/lane-t-gate.log', None, '20eb0c663a:docs/notes/c1-codecache-f1-data/lane-t-gate.log', 'C1-codecache-f1')]
# All-kept t0s (the Gradle step memoized, nothing affected): the same work on both machines.
T0_OLD = [(OLD_RUNS, 36977), (OLD_RUNS, 37382), (OLD_RUNS, 37751)] + \
         [(MAIN + ':docs/notes/c1-s2-f4-build.md', n) for n in (28, 240, 454, 666, 876)]
T0_NEW = [('f0c4525354:docs/notes/m6-t4a-gate.md', 186), ('f7df5da566:docs/notes/m6-t3a-lane-t-runs.patch', 45),
          ('054389b98e:docs/notes/m6-t1a-gate-t0.log', 20), ('054389b98e:docs/notes/m6-t1a-repaired-gate-t0.log', 20)]
# t0s of a docs-only change whose Gradle step ran (the IR spec's example tests): OLD C1-S2-f4's first hooks; NEW's text
# branches, which ran on lane S (cores 12 to 19, the slow cores, where no record is made). None ran on NEW's fast cores.
T0_GRADLE_OLD = [(MAIN + ':docs/notes/c1-s2-f4-build.md', n) for n in (218, 432, 644, 853)]
T0_GRADLE_NEW_S = [('054389b98e:docs/notes/m6-t1a-text-repair-t0.log', 20), ('054389b98e:docs/notes/m6-t1a-text-round2-t0.log', 20),
                   ('8a97c1dbd8:docs/notes/m6-t2a-text-round2-data/t0.log', 20), ('f7df5da566:docs/notes/m6-t3a-text.md', 180),
                   ('f0c4525354:docs/notes/m6-t4a-text.md', 101)]
T0_GRADLE_BRANCH = '272566f053'   # M5-mutdeep-f2: its builder's t0s on lane T, many with the Gradle step run
PRODUCT = ['frontend', 'lean', 'bin', 'mutation', 'conformance', 'tests/fixtures/java', 'tests/fixtures/kotlin',
           'tests/fixtures/expected', 'tests/fixtures/public']
QUIET_OLD, QUIET_NEW = 1906, 847   # scripts/gate-costs.tsv's quiet CPU before and after C1-host-probe (ms)
GRADLE_T0 = 'gradle test (excluding deep, gate)'

ROW = re.compile(r'^\s*(?P<name>\S.*?)\s+(?P<result>ok \(memoized\)|ok|FAILED \(\d+\)|FAILED|cancelled|accounting|OVER CAP)'
                 r'\s+(?P<sec>-|[\d.]+)\s+(?P<limit>-|[\d.]+)\s+(?P<cpu>-|[\d.]+)(?:\s+(?P<factor>none|[\d.]+)\s+[\d.]+\s+\S+)?\s*$')
TOTAL = re.compile(r'total (?P<v>\S+).* wall=(?P<wall>[\d.]+) .*C=(?P<C>[\d.]+) f=(?P<f>[\d.]+) .*Q=(?P<Q>\S+)')
PROBE = re.compile(r'^\s*at\s+[\d.]+\s+took\s+[\d.]+\s+cpu\s+(?P<cpu>[\d.]+)\s+factor')
RUN = re.compile(r'^reads run: (?P<set>\S+) (?P<hint>\S+): (?:exit=(?P<rc>\d+)|OVER CAP) W=[\d.]+ C=(?P<cpu>[\d.]+) ')
COUNTED = 2.0   # a row counts when it ran (ok, not memoized) and used at least this many CPU s
SETS = 'review fixtures: '

_show = {}
def show(spec):
    if spec not in _show:
        data = subprocess.run(['git', 'show', spec], capture_output=True, check=True).stdout
        _show[spec] = (gzip.decompress(data) if spec.endswith('.gz') else data).decode('utf-8', 'replace').splitlines()
    return _show[spec]

def table(spec, line=None):
    """The table whose header is at `line` (or the last in the file): its rows by name, its total and its probe CPU readings."""
    lines = show(spec)
    if line is None:
        line = max(i + 1 for i, l in enumerate(lines) if re.search(r'tier (gate|t0): step', l))
    assert re.search(r'tier (gate|t0): step', lines[line - 1]), (spec, line)
    rows, probes = {}, []
    for raw in lines[line:line + 400]:
        text = raw[1:] if raw.startswith('+') else raw
        t = TOTAL.search(text)
        if t:
            return rows, t.groupdict(), probes
        m = PROBE.match(text)
        if m:
            probes.append(float(m.group('cpu')))
        r = ROW.match(text)
        if r:
            rows[r.group('name')] = r.groupdict()
    raise SystemExit(f'no total line after {spec}:{line}')

def runs(log):
    """A loaded set's own runs (scripts/review-loaded.sh judges each run alone against the cap): (set, kind, rc, CPU s)."""
    out = []
    for l in show(log) if log else []:
        m = RUN.match(l)
        if m:
            kind = m.group('hint') if m.group('hint') in ('whole', 'trace') else 'cut'
            out.append((m.group('set'), kind, m.group('rc') or 'over', float(m.group('cpu'))))
    return out

def label(name):
    # The Lean build rows are named after the build tool; print them without its name.
    return re.sub(r'^\S+ build (AchatesExec.*)$', r'Lean build \1', name)

def set_tree(commit, name):
    s = name[len(SETS):] if name.startswith(SETS) else name
    r = subprocess.run(['git', 'rev-parse', f'{commit}:tests/fixtures/review/{s}'], capture_output=True, text=True)
    return r.stdout.strip()[:8] or 'absent'

def ran(row):
    return row['result'] == 'ok' and row['cpu'] not in ('-', None) and float(row['cpu']) >= COUNTED

def direct(row):
    # gate.sh judges the cap on the row itself (its factor columns); a loaded set's row has none, and its runs are judged.
    return row.get('factor') is not None

med = statistics.median
def spread(xs):
    xs = sorted(xs)
    return f'{len(xs)}: min {xs[0]:.2f} median {med(xs):.2f} max {xs[-1]:.2f}'

print('== 1. Sources and product trees')
ref = None
for machine, gates in (('OLD', OLD), ('NEW', NEW)):
    for commit, spec, line, log, what in gates:
        rows, total, probes = table(spec, line)
        trees = tuple(subprocess.run(['git', 'rev-parse', f'{commit}:{d}'], capture_output=True, text=True).stdout.strip() for d in PRODUCT)
        ref = ref or trees
        sets = sum(1 for n, r in rows.items() if n.startswith(SETS) and ran(r))
        print(f'{machine} {commit} {what:42s} W{float(total["wall"]):7.1f} C{float(total["C"]):7.1f} Q{total["Q"]} '
              f'sets run {sets:2d} probe CPU s {min(probes):.1f}-{max(probes):.1f} product {"= first" if trees == ref else "DIFFERS"}'
              + (f'; log: {len(runs(log))} loaded runs' if log else ''))

print('\n== 2. Rows run on both machines (the same set tree). CPU s and wall s: OLD median, NEW median, NEW/OLD')
def readings(gates):
    out = {}
    for commit, spec, line, _, _ in gates:
        rows, _, _ = table(spec, line)
        for name, row in rows.items():
            if ran(row):
                kind = 'step' if not name.startswith(SETS) else ('direct' if direct(row) else 'loaded')
                tree = set_tree(commit, name) if kind != 'step' else '-'
                out.setdefault((name, tree, kind), []).append((float(row['cpu']), float(row['sec'])))
    return out
O, N = readings(OLD), readings(NEW)
pairs = []
for key in sorted(set(O) & set(N), key=lambda k: (k[2] != 'step', k[2], k[0])):
    if key[2] == 'loaded':      # the row holds the wrapper's work and one or two runs: read run by run below
        continue
    oc, nc = med(c for c, _ in O[key]), med(c for c, _ in N[key])
    ow, nw = med(w for _, w in O[key]), med(w for _, w in N[key])
    pairs.append((key, oc, nc, ow, nw))
    print(f'{label(key[0])[:50]:50s} {key[1]:8s} {key[2]:6s} n{len(O[key])}/{len(N[key])}  CPU {oc:6.1f} {nc:6.1f} {nc / oc:5.2f}'
          f'   wall {ow:6.1f} {nw:6.1f} {nw / ow:5.2f}')
print('loaded sets, run by run (OLD 9b2a25e5\'s log against NEW\'s logs; same set tree, same kind of run, exit 0):')
old_trees = {g[0] for g in OLD}
lo = {}
for commit, _, _, log, _ in OLD + NEW:
    for s, kind, rc, cpu in runs(log):
        if rc == '0':
            lo.setdefault((s, set_tree(commit, s), kind, commit in old_trees), []).append(cpu)
loaded = []
for (s, tree, kind, old), v in sorted(lo.items()):
    if old and (s, tree, kind, False) in lo:
        n = lo[(s, tree, kind, False)]
        loaded.append(med(n) / med(v))
        print(f'    {s:12s} {tree:8s} {kind:5s} n{len(v)}/{len(n)}  CPU {med(v):6.1f} {med(n):6.1f} {med(n) / med(v):5.2f}')
steps = [p[2] / p[1] for p in pairs if p[0][2] == 'step']
sets_d = [p[2] / p[1] for p in pairs if p[0][2] == 'direct']
print(f'CPU ratio: steps {spread(steps)}; sets judged on their rows {spread(sets_d)}; loaded sets\' runs {spread(loaded)}')
print(f'CPU ratio: all {spread(steps + sets_d + loaded)}; weighted over the rows (sum NEW / sum OLD) '
      f'{sum(p[2] for p in pairs) / sum(p[1] for p in pairs):.3f}')
print(f'wall ratio: rows {spread([p[4] / p[3] for p in pairs])}')
only_new = sorted((k, med(c for c, _ in v)) for k, v in N.items() if k not in O and k[2] == 'direct')
print('judged on their rows, run on NEW only (no OLD reading of the same set tree): ' +
      ', '.join(f'{k[0][len(SETS):]} {c:.1f}' for k, c in only_new))

print('\n== 3. The gate as a tier: each NEW text gate against OLD C1-S2-f4 round 5 (the same kind of tree: a docs change, every product result kept)')
o_rows, o_tot, _ = table(OLD_RUNS, 40081)
tier_ratios = []
for commit, spec, line, _, what in NEW[2:6]:
    n_rows, n_tot, _ = table(spec, line)
    common = [n for n in n_rows if n in o_rows and ran(n_rows[n]) and ran(o_rows[n])]
    so, sn = sum(float(o_rows[n]['cpu']) for n in common), sum(float(n_rows[n]['cpu']) for n in common)
    acct = {n: (float(o_rows[n]['cpu']), float(n_rows[n]['cpu'])) for n in ('gradle daemons', "the gate's own shell")}
    tier_ratios.append(float(n_tot['C']) / float(o_tot['C']))
    print(f'{commit} {what:22s} common rows {len(common)}: {so:7.1f} -> {sn:6.1f} = {sn / so:.3f}; '
          f'whole tier C {float(o_tot["C"]):.1f} -> {float(n_tot["C"]):.1f} = {float(n_tot["C"]) / float(o_tot["C"]):.3f}, '
          f'W {float(o_tot["wall"]):.1f} -> {float(n_tot["wall"]):.1f} = {float(n_tot["wall"]) / float(o_tot["wall"]):.3f}; '
          + '; '.join(f'{k} {a:.1f} -> {b:.1f}' for k, (a, b) in acct.items()))

print('\n== 4. t0 as a tier')
def t0s(specs, gradle):
    out = []
    for spec, line in specs:
        rows, total, probes = table(spec, line)
        assert rows[GRADLE_T0]['result'] == gradle, (spec, line)
        out.append((float(total['C']), float(total['wall']), probes[0]))
    return out
to, tn = t0s(T0_OLD, 'ok (memoized)'), t0s(T0_NEW, 'ok (memoized)')
print('every step kept: OLD C ' + ' '.join(f'{c:.1f}' for c, _, _ in to) + ' | W ' + ' '.join(f'{w:.1f}' for _, w, _ in to))
print('                 NEW C ' + ' '.join(f'{c:.1f}' for c, _, _ in tn) + ' | W ' + ' '.join(f'{w:.1f}' for _, w, _ in tn) +
      ' | probe CPU s ' + ' '.join(f'{p:.1f}' for _, _, p in tn))
tier_ratios.append(med(c for c, _, _ in tn) / med(c for c, _, _ in to))
print(f'                 median C {med(c for c, _, _ in to):.1f} -> {med(c for c, _, _ in tn):.1f} = {tier_ratios[-1]:.3f}; '
      f'median W {med(w for _, w, _ in to):.1f} -> {med(w for _, w, _ in tn):.1f} = {med(w for _, w, _ in tn) / med(w for _, w, _ in to):.3f}')
go, gs = t0s(T0_GRADLE_OLD, 'ok'), t0s(T0_GRADLE_NEW_S, 'ok')
print('Gradle step run (a docs change): OLD C ' + ' '.join(f'{c:.1f}' for c, _, _ in go) + ' | W ' + ' '.join(f'{w:.1f}' for _, w, _ in go))
print('                 NEW, lane S     C ' + ' '.join(f'{c:.1f}' for c, _, _ in gs) + ' | W ' + ' '.join(f'{w:.1f}' for _, w, _ in gs) +
      ' | probe CPU s ' + ' '.join(f'{p:.1f}' for _, _, p in gs))

print(f'\n== 5. The probe: quiet CPU {QUIET_OLD} ms on OLD, {QUIET_NEW} ms on NEW: {QUIET_NEW / QUIET_OLD:.3f}')

print('\n== 6. The options\' numbers, and what NEW costs against them (raw CPU; the judged CPU is the same or lower)')
R_B = math.ceil(max(tier_ratios) * 100) / 100          # (b): the largest whole-tier ratio of sections 3 and 4, rounded up
M_C = QUIET_NEW / QUIET_OLD                            # (c): the committed quiet CPU over OLD's
OPTIONS = {'(a)': (60, 600, 60.0), '(b)': (math.ceil(60 * R_B), math.ceil(600 * R_B), 60 * R_B), '(c)': (60 * M_C, 600 * M_C, 60 * M_C)}
print(f'(b) ratio {R_B:.2f} (the largest whole-tier ratio, {max(tier_ratios):.3f}, rounded up); (c) factor {M_C:.4f}')
for o, (bt, bg, cap) in OPTIONS.items():
    print(f'{o}: t0 budget {bt:.1f} s (share {4 * bt:.1f} CPU s at Q 4), gate budget {bg:.1f} s (share {4 * bg:.1f}), '
          f'review cap {cap:.1f} CPU s; limits if they followed the budget: {3 * bt:.0f} s and {3 * bg:.0f} s')
judged = {}
for (name, _, kind), v in N.items():
    if kind == 'direct':
        judged[name[len(SETS):]] = max(judged.get(name[len(SETS):], 0), max(c for c, _ in v))
for _, _, _, log, _ in NEW:
    for s, kind, rc, cpu in runs(log):
        judged[s] = max(judged.get(s, 0), cpu)
top = sorted(judged.items(), key=lambda x: -x[1])[:8]
all_sets = [n[len(SETS):] for n in table(NEW[1][1], NEW[1][2])[0] if n.startswith(SETS)]
print(f'sets with a reading on NEW (a run of 2 CPU s or more, or a loaded run): {len(set(judged) & set(all_sets))} of the {len(all_sets)} '
      f'that the continuation gate eff4a1a7 lists; the others were kept in every committed NEW gate')
print('largest sets on NEW by what the cap reads (the largest run of each): ' + ', '.join(f'{s} {c:.1f}' for s, c in top))
for o, (bt, bg, cap) in OPTIONS.items():
    gates = [float(table(spec, line)[1]['C']) for _, spec, line, _, _ in NEW[2:6]]
    print(f'{o}: NEW text gates {min(gates):.1f}-{max(gates):.1f} CPU s = {min(gates) / (4 * bg):.0%}-{max(gates) / (4 * bg):.0%} of the share; '
          f'all-kept t0 {med(c for c, _, _ in tn):.1f} = {med(c for c, _, _ in tn) / (4 * bt):.1%}; largest sets: '
          + ', '.join(f'{s} {c / cap:.0%}' for s, c in top[:5]))
print(f'OLD for comparison: C1-S2-f4 round 5 {float(o_tot["C"]):.1f} = {float(o_tot["C"]) / 2400:.0%} of 2,400; '
      f'all-kept t0 {med(c for c, _, _ in to):.1f} = {med(c for c, _, _ in to) / 240:.1%} of 240')
for commit, spec, line, log, what in NEW_KEYS:
    rows, total, probes = table(spec, line)
    cpus = [float(r['cpu']) for n, r in rows.items() if n.startswith(SETS) and direct(r)] + [c for _, _, _, c in runs(log)]
    over = [n[len(SETS):] for n, r in rows.items() if r['result'] == 'OVER CAP'] + [s for s, _, rc, _ in runs(log) if rc == 'over']
    print(f'{what}: {total["v"]} W{float(total["wall"]):.1f} C{float(total["C"]):.1f} probe {min(probes):.1f}-{max(probes):.1f}; '
          f'over the cap as run: {", ".join(over) or "none"}; loaded sets\' runs: {"read from its log" if log else "no log, not read"}')
    print('    ' + '; '.join(f'{o} {float(total["C"]) / (4 * bg):.0%} of the share, {sum(1 for c in cpus if c > cap)} over the cap'
                             for o, (bt, bg, cap) in OPTIONS.items()))
files = subprocess.run(['git', 'diff', '--name-only', f'{MAIN}...{T0_GRADLE_BRANCH}'], capture_output=True, text=True).stdout.split()
fresh = []
for f in files:
    if f.endswith(('.gz', '.tgz', '.xz', '.class', '.jar')) or f == 'docs/runs/M5.md':
        continue
    for i, l in enumerate(show(f'{T0_GRADLE_BRANCH}:{f}')):
        if 'tier t0: step' in l:
            try:
                rows, total, probes = table(f'{T0_GRADLE_BRANCH}:{f}', i + 1)
            except SystemExit:   # a listing that quotes a header, with no table under it
                continue
            g = rows.get(GRADLE_T0, {})
            if g.get('result') == 'ok' and float(g['sec']) >= 30 and probes and probes[0] <= 1.0 and total['Q'] == '4/1':
                fresh.append((float(total['wall']), float(total['C'])))
fresh = sorted(set(fresh))
print(f'M5-mutdeep-f2\'s lane-T t0s whose Gradle step ran 30 s or more (fast-core probe, Q 4): {len(fresh)} distinct tables; '
      f'wall {fresh[0][0]:.1f}-{fresh[-1][0]:.1f} s (median {med(w for w, _ in fresh):.1f}), '
      f'CPU {min(c for _, c in fresh):.1f}-{max(c for _, c in fresh):.1f} s (median {med(c for _, c in fresh):.1f})')
for o, (bt, bg, cap) in OPTIONS.items():
    print(f'    {o}: over the t0 share {sum(1 for _, c in fresh if c > 4 * bt)}; '
          f'past a limit of three times the budget ({3 * bt:.0f} s) {sum(1 for w, _ in fresh if w > 3 * bt)}')
