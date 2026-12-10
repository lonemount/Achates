#!/usr/bin/env python3
"""judge3.py --exit <gradle exit> <module dir>...: R4 (a) to (h) of M5-T8-f1's second redesign (plan/M5-tasks.md), the architect's
stand-in (docs/notes/m5-t8-f1-round3.md); not the builder's judge.

A module dir holds build/deep-selection.tsv ("classes N", "root KIND id", "leaf KIND id", "issue SEV msg") and build/deep-record/*.tsv
(Recorder.java: "plan started ...", "event KIND STATUS id" lines, "plan finished"). Each module is judged against its own
record; within a module, an entry is matched only inside one file (one execution of the worker's plan). --union and
--engine-leaf (the reviewer's readings of round 2) are accepted and ignored: the form has neither."""
import os, re, sys

args = sys.argv[1:]
rc = int(args[args.index('--exit') + 1])
mods = [a for i, a in enumerate(args) if not a.startswith('--') and args[i - 1] != '--exit']
SEG = re.compile(r'\[[^\[\]/:]+:[^\[\]/]*\]$')
def segs(uid):
    s = uid.split('/')
    if not all(SEG.match(x) for x in s): raise ValueError('bad unique id: ' + uid)
    return tuple(s)
def at_or_below(u, e): return len(u) >= len(e) and u[:len(e)] == e
def show(u): return '/'.join(u)

red, n = [], dict(modules=0, entries=0, files=0, lines=0, tests=0)
if rc != 0: red.append(f'(a) gradle exit {rc}')
union = 0
for m in mods:
    name = os.path.basename(m.rstrip('/')); n['modules'] += 1
    sel, rec = os.path.join(m, 'build/deep-selection.tsv'), os.path.join(m, 'build/deep-record')
    if not os.path.isfile(sel): red.append(f'(b) {name}: no selection'); continue
    entries, roots, classes = [], set(), None
    for ln in open(sel, encoding='utf-8'):
        p = ln.rstrip('\n').split('\t')
        if p[0] == 'issue': red.append(f'(b) {name}: the selection reported an issue: {p[1]} {p[2][:80]}')
        elif p[0] == 'leaf': entries.append(segs(p[2]))
        elif p[0] == 'root': roots.add(segs(p[2]))
        elif p[0] == 'classes': classes = int(p[1])
    union += len(entries); n['entries'] += len(entries)
    files = sorted(os.listdir(rec)) if os.path.isdir(rec) else []
    if not files and classes != 0: red.append(f'(c) {name}: no record (the selection read {classes} class files)')
    closed = {}
    for f in files:
        n['files'] += 1
        text = open(os.path.join(rec, f), encoding='utf-8').read()
        if text and not text.endswith('\n'): red.append(f'(c) {name}/{f}: a cut line at the end')
        L = text.split('\n')[:-1] if text.endswith('\n') else text.split('\n')
        if not L or L[0].split('\t')[:2] != ['plan', 'started']: red.append(f'(c) {name}/{f}: no "plan started" first')
        if not L or L[-1] != 'plan\tfinished': red.append(f'(c) {name}/{f}: no "plan finished" last: the execution did not end')
        opened, term = set(), {}
        for ln in (L[1:-1] if L and L[-1] == 'plan\tfinished' else L[1:]):
            p = ln.split('\t'); n['lines'] += 1
            if len(p) != 4 or p[0] not in ('registered', 'started', 'skipped', 'finished') or p[1] not in ('TEST', 'CONTAINER') \
                    or (p[0] == 'finished') != (p[2] in ('SUCCESSFUL', 'FAILED', 'ABORTED')):
                red.append(f'(c) {name}/{f}: a line that does not parse: {ln[:90]!r}'); continue
            try: u = segs(p[3])
            except ValueError as x: red.append(f'(c) {name}/{f}: {x}'); continue
            ev, kind, status = p[0], p[1], ('SKIPPED' if p[0] == 'skipped' else p[2])
            if ev in ('registered', 'started'): opened.add(u)
            else:
                if u in term: red.append(f'(c) {name}/{f}: two ends of {show(u)}')
                term[u] = (kind, status)
                if status != 'SUCCESSFUL': red.append(f'(d) {name}: {kind} {status}: {show(u)}')
            mine = [e for e in entries if at_or_below(u, e)]
            above = any(at_or_below(e, u) and e != u for e in entries)
            if len(mine) > 1 or (kind == 'TEST' and len(mine) != 1) or (kind == 'CONTAINER' and not mine and not above and u not in roots):
                red.append(f'(e) {name}: {kind} {ev} at or below {len(mine)} entries: {show(u)}')
        for u in sorted(opened - term.keys()): red.append(f'(c) {name}/{f}: started or registered, never ended: {show(u)}')
        tests = [u for u, (k, s) in term.items() if k == 'TEST' and s == 'SUCCESSFUL']
        n['tests'] += len(tests)
        for u, (k, s) in sorted(term.items()):
            if k == 'CONTAINER' and any(at_or_below(u, e) for e in entries) and not any(at_or_below(t, u) for t in tests):
                red.append(f'(g) {name}: a container that ran no test: {show(u)}')
        for e in entries:
            if e in term and all(e[:i] in term for i in range(1, len(e))) and any(at_or_below(t, e) for t in tests):
                closed[e] = True
    for e in entries:
        if not closed.get(e): red.append(f'(f) {name}: an entry not run to its end, with a test, in one file: {show(e)}')
if union == 0: red.append('(h) the union of the selections is empty')
head = 'round3: modules={modules} entries={entries} files={files} lines={lines} passed-tests={tests}'.format(**n) + f' exit={rc}'
if not red: print(head + ' -> ok')
else:
    print(head + f' -> RED ({len(red)})')
    for r in red[:8]: print('    ' + r)
