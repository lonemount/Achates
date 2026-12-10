#!/usr/bin/env python3
# table.py: every probe of decision "C2-T1ze" under build/t1ze/probes: its block's measures by the reviewer's counter, the
# validation's score at N_TV 2,048 and A_TV 131,072 (today), 32,768 and 16,384, the largest production count (probe.py
# measure: each emitted Tv command, C2-T1n's measure_tv) and the staged two-direction body (staged.py), in thousands.
import re, pathlib
base = pathlib.Path('build/t1ze/probes')
def meas(n):
    t = base / n / 'counts.log'
    if t.exists():
        for line in t.read_text().splitlines():
            if '=' in line: return {k: int(v) for k, v in re.findall(r'\b(J|N|Q|P|A)=(\d+)', line)}
def score(v, atv): return (512 * v['J'] + 4096 * v['N'] + v['Q'] + 8 * v['P'] + (8388608 // atv) * v['A']) / 8388608
def prod(n):
    log = base / n / 'measure.log'
    if not log.exists(): return '-'
    t = log.read_text(); hb = [int(h) for h in re.findall(r'raw_hb=(\d+)', t)]
    return ('%d' % (max(hb) // 1000)) + (' (timeout)' if 'error' in t else '') if hb else '-'
def staged(n):
    log = base / n / 'staged.log'
    m = re.search(r'BOUND both raw_hb=(\d+)', log.read_text()) if log.exists() else None
    return '%d' % (int(m.group(1)) // 1000) if m else '-'
for d in sorted(p.name for p in base.iterdir()):
    v = meas(d)
    if v and (prod(d) != '-' or staged(d) != '-'):
        print('%-14s J=%-4d N=%-5d Q=%-6d P=%-6d A=%-6d today=%.4f A32k=%.4f A16k=%.4f production=%s staged=%s' % (
            d, v['J'], v['N'], v['Q'], v['P'], v['A'], score(v, 131072), score(v, 32768), score(v, 16384), prod(d), staged(d)))
