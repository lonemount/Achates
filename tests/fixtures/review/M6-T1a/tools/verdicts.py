"""Prints one line per method of a document and its manifest: id, lifted or refused (with the codes), the checker's status, its
reasons, and the assumptions of an accepted method. verdicts.py <label> <ir.json> <manifest.json>"""
import json, sys
label, irf, manf = sys.argv[1:4]
ir = json.load(open(irf)); man = json.load(open(manf))
by = {m['id']: m for m in man['methods']}
for m in ir['methods']:
    e = by[m['id']]
    lift = 'refused ' + ','.join(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in m['refused']) if 'refused' in m else 'lifted'
    reasons = ','.join(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', []))
    print(f"{label} {m['id']} | {lift} | {e['status']} {reasons} {' '.join(e.get('assumes', []))}".rstrip())
    if 'body' in m and m['id'].split('#')[1] in ('topNullable([I)I', 'readW()I', 'outer(Z)[I', 'copyThenTest([I)I', 'nullStore()I', 'clearV()V', 'clearThenUse()I', 'copyTestParam([IZ)I', 'condMove(I)I', 'usual(I)I', 'nullStoreJoin(Z)I', 'scalarStoreKeepsHold()I', 'storeBack()I', 'outerCast(Z)[I'):
        print(f"{label}   body {json.dumps(m['body'], separators=(',', ':'))}")
