#!/usr/bin/env python3
"""act1c.py <ir.json> <manifest.json>: round 2's reading of probes/Act1c.kt (run.sh check 6).

One line per manifest entry, in the manifest's order: the status, the id, the flags the document gives the method (p<i> for a
nullable IR parameter, counted with the IR's `this`; ret for a nullable return; - for none), then the reasons' code:detail, or
for an accepted method the words it assumes besides clinit_ok, no_stack_overflow and no_oom. expected/act1c.txt is this output,
each line read against the texts in docs/reviews/M6-T1c.md, "Round 2".
"""
import json
import sys

ir = json.load(open(sys.argv[1]))
man = json.load(open(sys.argv[2]))
flags = {}
for m in ir['methods']:
    f = [f"p{i}" for i, p in enumerate(m.get('params', [])) if p.get('nullable')]
    f += [f"p{i}:unsigned" for i, p in enumerate(m.get('params', [])) if p.get('unsigned')]
    if m.get('ret', {}).get('nullable'):
        f.append('ret')
    flags[m['id']] = f
for e in man['methods']:
    words = ';'.join(r['code'] + (':' + r['detail'] if 'detail' in r else '') for r in e.get('reasons', []))
    if e['status'] == 'ACCEPTED':
        words = 'assumes ' + (','.join(a for a in e['assumes'] if a not in ('clinit_ok', 'no_stack_overflow', 'no_oom')) or '-')
    print(e['status'], e['id'], ' '.join(flags.get(e['id'], [])) or '-', words)
