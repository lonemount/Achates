#!/usr/bin/env python3
"""The table of section 9 of docs/notes/m4-s2-checkpoint.md, from gate-loads.txt and merges.txt beside this file.

Each run: its total, its result, the host's loads before and after, the mean load over the run estimated from the
5- and 15-minute pairs, and the `Merge <task>` commit it ended in (if it ended in one).

The estimate: Linux's load averages decay with time constants of 60, 300 and 900 s, so a run of T seconds at a
constant load n takes an average from L0 to L(T) = L0 * e^(-T/tau) + n * (1 - e^(-T/tau)). Solved for n. It is the
mean over the run, weighted towards its end; it says nothing of the run's profile.

Usage: python3 read.py [all | over | idle]   (over: runs over 450 s; idle: runs that began with a 15-minute load of 1.5 or less)
"""
import datetime as dt
import math
import os
import re
import sys

here = os.path.dirname(os.path.abspath(__file__))


def lines(name):
    with open(os.path.join(here, name)) as f:
        return [l.strip() for l in f if l.strip() and not l.startswith('#')]


merges = []
for l in lines('merges.txt'):
    t, _, s = l.partition(' ')
    m = re.match(r'Merge (\S+)$', s)
    if m:
        merges.append((dt.datetime.fromisoformat(t).replace(tzinfo=None), m.group(1)))


def mean(l0, l1, secs, tau):
    k = math.exp(-secs / tau)
    return (l1 - l0 * k) / (1 - k)


rows = []
for l in lines('gate-loads.txt'):
    name, total, loads = [x.strip() for x in l.split('|')]
    task, stamp = name.split('/')
    secs = float(total.split('s')[0])
    result = total.split(' ', 1)[1]
    b, a = [list(map(float, x.split())) for x in loads.split('->')]
    end = dt.datetime.strptime(stamp, '%Y%m%d-%H%M%S') + dt.timedelta(seconds=secs)
    merged = [m for m in merges if m[1] == task and -5 <= (m[0] - end).total_seconds() <= 90]
    rows.append(dict(task=task, stamp=stamp, secs=secs, result=result, b=b, a=a,
                     m5=mean(b[1], a[1], secs, 300), m15=mean(b[2], a[2], secs, 900),
                     merged=merged[0][0].strftime('%m-%d %H:%M:%S') if merged else '—'))

mode = sys.argv[1] if len(sys.argv) > 1 else 'all'
print('| run (host time) | s | result | load before | load after | mean over the run (5 / 15 min) | `Merge` commit |')
print('|---|---:|---|---|---|---|---|')
for r in sorted(rows, key=lambda r: r['stamp']):
    if mode == 'over' and r['secs'] <= 450:
        continue
    if mode == 'idle' and r['b'][2] > 1.5:
        continue
    f = lambda v: ' '.join(f'{x:.2f}' for x in v)
    print(f"| {r['task']}/{r['stamp']} | {r['secs']:.1f} | {r['result']} | {f(r['b'])} | {f(r['a'])} | "
          f"{r['m5']:.1f} / {r['m15']:.1f} | {r['merged']} |")
print(f'\n{sum(1 for _ in rows)} runs in gate-loads.txt')
