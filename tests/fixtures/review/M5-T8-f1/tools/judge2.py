#!/usr/bin/env python3
"""judge2.py [--union] [--engine-leaf] --exit <gradle exit> <module dir>...: R3 of M5-T8-f1's redesign as the reviewer reads it.

A module dir holds build/deep-selection.tsv (r2/recorder/java/achates/deep/Select.java: "leaf|root KIND id", "issue SEV msg")
and build/deep-record/*.tsv (Recorder.java: "KIND STATUS id"). Two verdicts are printed:
  R3      the text: exit 0; every module has its selection and its record; the union of the selections is not empty; every
          entry has a result (a TEST event at or below it); every event is SUCCESSFUL; every TEST event is at or below
          exactly one entry; every line parses; a selection that reported an issue fails.
  repair  R3, and every entry and every identifier above it (the engine root included) has its own finished event: the
          rule this round proposes for X2 (a record that stops after each entry's first result).
Readings: by default each module's entries are judged against its own record; --union pools the modules (R3's "the union
of the selections", a set of ids); --engine-leaf counts the engine root of an empty plan as an entry (R1's "an identifier
with no children"). The reviewer's stand-in, not the builder's judge."""
import os, re, sys

args = sys.argv[1:]
union = '--union' in args; engine_leaf = '--engine-leaf' in args
rc = int(args[args.index('--exit') + 1]); mods = [a for i, a in enumerate(args) if not a.startswith('--') and args[i - 1] != '--exit']
SEG = re.compile(r'\[[^\[\]/:]+:[^\[\]/]*\]$')
def segs(uid):
    s = uid.split('/')
    if not all(SEG.match(x) for x in s): raise ValueError('bad unique id: ' + uid)
    return tuple(s)
def under(u, e): return len(u) >= len(e) and u[:len(e)] == e

red, groups = [], []
for m in mods:
    name = os.path.basename(m.rstrip('/'))
    sel, rec = os.path.join(m, 'build/deep-selection.tsv'), os.path.join(m, 'build/deep-record')
    entries, events = [], []
    if not os.path.isfile(sel): red.append(f'{name}: no selection')
    else:
        for ln in open(sel, encoding='utf-8'):
            p = ln.rstrip('\n').split('\t')
            if p[0] == 'issue': red.append(f'{name}: the selection reported an issue: {p[1]} {p[2][:90]}')
            elif p[0] == 'leaf' or (p[0] == 'root' and engine_leaf): entries.append(segs(p[2]))
    files = sorted(os.listdir(rec)) if os.path.isdir(rec) else None
    if files is None: red.append(f'{name}: no record')
    for f in files or []:
        for ln in open(os.path.join(rec, f), encoding='utf-8'):
            p = ln.rstrip('\n').split('\t')
            if not ln.endswith('\n') or len(p) != 3 or p[0] not in ('TEST', 'CONTAINER') or p[1] not in ('SUCCESSFUL', 'FAILED', 'ABORTED', 'SKIPPED'):
                red.append(f'{name}: a line that does not parse: {ln!r}'); continue
            try: events.append((p[0], p[1], segs(p[2])))
            except ValueError as x: red.append(f'{name}: {x}')
    groups.append((name, entries, events))
if union:
    groups = [('union', sorted({e for _, es, _ in groups for e in es}), [v for _, _, vs in groups for v in vs])]

def judge(repair):
    out = list(red); n = [0, 0, 0, 0]
    if rc != 0: out.append(f'gradle exit {rc}')
    if not any(es for _, es, _ in groups): out.append('the union of the selections is empty')
    for name, entries, events in groups:
        tests = [v for v in events if v[0] == 'TEST']
        n[0] += len(entries); n[1] += len(tests); n[3] += len(events)
        for e in entries:
            mine = [v for v in tests if under(v[2], e)]
            if not mine: out.append(f'{name}: entry without a result: {"/".join(e)}')
            elif any(v[1] == 'SUCCESSFUL' for v in mine): n[2] += 1
        for v in events:
            if v[1] != 'SUCCESSFUL': out.append(f'{name}: {v[0]} {v[1]}: {"/".join(v[2])}')
        for v in tests:
            k = sum(1 for e in entries if under(v[2], e))
            if k != 1: out.append(f'{name}: a result at or below {k} entries: {"/".join(v[2])}')
        if repair:
            done = {v[2] for v in events}
            need = sorted({e[:i] for e in entries for i in range(1, len(e) + 1)})
            for x in need:
                if x not in done: out.append(f'{name}: no finished event of {"/".join(x)}')
    return n, out

for label, repair in (('R3', False), ('repair', True)):
    n, out = judge(repair)
    head = f'{label}: entries={n[0]} results={n[1]} passes={n[2]} events={n[3]} exit={rc}'
    if not out: print(head + ' -> ok')
    else:
        print(head + f' -> RED ({len(out)})')
        for r in out[:6]: print('    ' + r)
