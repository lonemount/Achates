"""REVIEW C1-S4 (reviewer; not product code). The IR and manifest goldens of the builds that expected/records.tsv pins, against the pins:
every method of each manifest with its status, its reasons (code, detail, at, line, in order) and whether `extracted_constants` is among its
assumes; every constant of the IR document (2.7's key and its value tree) and no other; a method or a constant the pins do not name is a
failure, and so is a pinned one the goldens lack.
usage: python3 records4.py <root> <records.tsv>
Lines `ok ...` and `FAIL ...`; exit 1 on a failure.
"""
import json, os, sys
sys.dont_write_bytecode = True


def reason_text(r):
    s = r['code'] + (':' + r['detail'] if r.get('detail') is not None else '')
    if 'at' in r:
        s += '@%d' % r['at']
    if 'line' in r:
        s += '/%d' % r['line']
    return s


def method_text(e):
    if e['status'] == 'ACCEPTED':
        return 'ACCEPTED ' + ('+' if 'extracted_constants' in e.get('assumes', []) else '-') + 'extracted_constants'
    return 'REJECTED ' + ' ; '.join(reason_text(r) for r in e.get('reasons', []))


def tree(c):
    if 'value' in c:
        return c['value']
    nodes = {n['id']: n for n in c['arrays']}
    def go(i):
        n = nodes[i]
        return [go(e) if isinstance(e, int) else int(e) for e in n['elements']]
    return go(c['root'])


def main():
    root, tsv = sys.argv[1], sys.argv[2]
    pins = {}
    for ln, l in enumerate(open(tsv, encoding='utf-8'), 1):
        l = l.rstrip('\n')
        if not l or l.startswith('#'):
            continue
        cells = l.split('\t')
        if len(cells) != 4 or cells[1] not in ('method', 'constant'):
            print('FAIL %s:%d: not four cells of a method or a constant' % (tsv, ln))
            sys.exit(1)
        pins.setdefault(cells[0], {}).setdefault(cells[1], {})[cells[2]] = cells[3]
    fails = methods = consts = 0
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    for build, p in sorted(pins.items()):
        try:
            man = json.load(open(os.path.join(exp, 'manifest', build + '.manifest.json'), encoding='utf-8'))
            ir = json.load(open(os.path.join(exp, 'ir', build + '.ir.json'), encoding='utf-8'))
        except OSError as e:
            fails += 1
            print('FAIL %s: %s' % (build, e))
            continue
        got_m = {e['id']: method_text(e) for e in man['methods']}
        got_c = {'%s#%s:%s' % (c['class'], c['name'], c['type']): json.dumps(tree(c), separators=(',', ':')) for c in ir.get('constants', [])}
        want_m, want_c = p.get('method', {}), p.get('constant', {})
        for i in sorted(set(got_m) | set(want_m)):
            if got_m.get(i) != want_m.get(i):
                fails += 1
                print('FAIL %s %s: golden %r, pinned %r' % (build, i, got_m.get(i), want_m.get(i)))
            else:
                methods += 1
        for k in sorted(set(got_c) | set(want_c)):
            if got_c.get(k) != want_c.get(k):
                fails += 1
                print('FAIL %s constant %s: golden %r, pinned %r' % (build, k, got_c.get(k), want_c.get(k)))
            else:
                consts += 1
        ids = {e['id'] for e in man['methods']}
        if {m['id'] for m in ir['methods']} != ids:
            fails += 1
            print('FAIL %s: the IR document has %s, the manifest %s' % (build, sorted(m['id'] for m in ir['methods']), sorted(ids)))
    if not fails:
        print('ok   %d builds: %d method records and %d constants equal to the pins of the text' % (len(pins), methods, consts))
    sys.exit(1 if fails else 0)


main()
