"""Prints one line per true flag of an IR document: `<id> <param>|ret <flag>` for a method's slot, `<class>.<field> <flag>` for an
instance field of a class record (KN5's slots; M6-T1c's lifter writes them), each after the label. slots.py <label> <ir.json>"""
import json, sys
label = sys.argv[1]
d = json.load(open(sys.argv[2]))
for m in d['methods']:
    for p in m.get('params', []):
        for f in ('nullable', 'unsigned'):
            if p.get(f): print(f"{label} {m['id']} {p['name']} {f}")
    for f in ('nullable', 'unsigned'):
        if m.get('ret', {}).get(f): print(f"{label} {m['id']} ret {f}")
for c in d.get('classes', []):
    for x in c.get('fields', []):
        for f in ('nullable', 'unsigned'):
            if x.get(f): print(f"{label} {c['name']}.{x['name']} {f}")
