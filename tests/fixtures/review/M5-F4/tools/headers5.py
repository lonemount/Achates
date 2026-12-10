"""REVIEW M5-F4 (reviewer; not product code). The manifest and evidence goldens of the given fixtures against their headers, read
from docs/fixture-format.md alone: sections 2 to 4 (the parts after the merge), 3.2 (the reasons: codes as a set, a code listed with
details has exactly those), 6.1 and 6.2 (the evidence a verdict needs) and 8 (the primary class, the selectors). For each fixture and
each compiler of its header:
  - every judged method has a manifest entry, ACCEPTED for an ACCEPT part and REJECTED, with reasons that 3.2 matches, for a REJECT
    part; an ACCEPTED entry has no `reasons`;
  - the evidence golden lists exactly the judged methods, each with the part's verdict, the manifest's status and reasons (as
    `CODE:detail` strings) and one result per evidence kind of the part, every one `pass`;
  - the Lean golden has its seven modules (M12-T4), and Main's registry names exactly the ACCEPTED methods (by the manifest's `lean`). From M5-T2c
    (its reviewer step) a sixth file may stand beside them, docs/naming.md's external template `JdkExternal_Template.lean`: comment
    lines only, under the header line; its entries are judged by review/M2-T6a (tools/JdkTemplate.java) and review/M5-T2c.
usage: python3 headers5.py <root> <fixture>... [--plant]
Lines `ok ...` and `FAIL ...`; exit 1 on a failure. --plant: errors planted in memory, each must be reported.
"""
import copy, json, os, re, sys
sys.dont_write_bytecode = True

def header(path):
    lines = open(path, encoding='utf-8').read().split('\n')
    assert lines[0] == '// achates-fixture', path
    filep, parts, cur = {}, [], None
    for l in lines[1:]:
        if not l.startswith('//'):
            break
        t = l[2:].strip()
        if ':' not in t:
            continue
        k, v = t.split(':', 1)
        k, v = k.strip(), v.strip()
        if k == 'method':
            cur = {'method': v}
            parts.append(cur)
        elif cur is None:
            filep[k] = v
        else:
            cur[k] = v
    merged = []
    for p in parts or [{'method': None}]:
        m = {k: p.get(k, filep.get(k)) for k in ('verdict', 'reason', 'evidence')}
        m['method'] = p['method']
        merged.append(m)
    return filep, merged

def primary(path, ids):
    stem = os.path.basename(path).rsplit('.', 1)[0]
    if path.endswith('.asm'):
        for l in open(path, encoding='utf-8'):
            t = l.strip()
            if t.startswith('.class'):
                tok = t.split(';')[0].split()
                return tok[-2].replace('/', '.')
    pkg = 'spec'
    for l in open(path, encoding='utf-8'):
        m = re.match(r'\s*package\s+([\w.]+)', l)
        if m:
            pkg = m.group(1)
            break
    if path.endswith('.kt') and not any(i.startswith(pkg + '.' + stem + '#') for i in ids):
        return pkg + '.' + stem + 'Kt'
    return pkg + '.' + stem

def resolve(sel, prim, ids):
    cls, s = prim, sel
    if '#' in sel:
        c, s = sel.split('#', 1)
        cls = c if '.' in c else prim.rsplit('.', 1)[0] + '.' + c
    if '(' in s:
        return cls + '#' + s
    got = [i for i in ids if i.startswith(cls + '#' + s + '(')]
    if len(got) != 1:
        raise ValueError('selector %s matches %d methods' % (sel, len(got)))
    return got[0]

def reason_str(r):
    return r['code'] + (':' + r['detail'] if r.get('detail') is not None else '')

def match32(header_reasons, manifest_reasons):
    """fixture-format 3.2"""
    want = [x.strip() for x in header_reasons.split(', ')]
    hc = {x.split(':', 1)[0] for x in want}
    mc = {r['code'] for r in manifest_reasons}
    if hc != mc:
        return 'codes %s, the manifest %s' % (sorted(hc), sorted(mc))
    for code in hc:
        listed = {x.split(':', 1)[1] for x in want if x.startswith(code + ':')}
        if not listed:
            continue
        have = {r.get('detail') for r in manifest_reasons if r['code'] == code}
        if listed != have:
            return '%s details %s, the manifest %s' % (code, sorted(listed), sorted(x or '' for x in have))
    return None

KINDS = {'ACCEPT': 'diff+monitor'}

def judge(root, fx, comp, man, ev, lean_dir):
    out = []
    filep, parts = header(os.path.join(root, fx))
    entries = {e['id']: e for e in man['methods']}
    prim = primary(os.path.join(root, fx), list(entries))
    judged = []
    for p in parts:
        if p['method'] is None:
            for i in sorted(entries):
                cls, rest = i.split('#', 1)
                if cls == prim and not rest.startswith('<init>') and not rest.startswith('<clinit>'):
                    judged.append((i, p))
        else:
            judged.append((resolve(p['method'], prim, list(entries)), p))
    for i, p in judged:
        e = entries.get(i)
        if e is None:
            out.append('%s: no manifest entry' % i)
            continue
        if p['verdict'] == 'ACCEPT':
            if e['status'] != 'ACCEPTED' or 'reasons' in e:
                out.append('%s: ACCEPT, the manifest %s %s' % (i, e['status'], e.get('reasons')))
        else:
            if e['status'] != 'REJECTED':
                out.append('%s: REJECT, the manifest %s' % (i, e['status']))
            else:
                bad = match32(p['reason'], e['reasons'])
                if bad:
                    out.append('%s: REJECT %s: %s' % (i, p['reason'], bad))
    # evidence
    evm = {m['id']: m for m in ev['methods']}
    if sorted(evm) != sorted(i for i, _ in judged):
        out.append('the evidence lists %s, the judged methods are %s' % (sorted(evm), sorted(i for i, _ in judged)))
    if ev.get('compiler') != comp or ev.get('fixture') != fx[len('tests/fixtures/'):]:
        out.append('the evidence names %s (%s)' % (ev.get('fixture'), ev.get('compiler')))
    for i, p in judged:
        m, e = evm.get(i), entries.get(i)
        if m is None or e is None:
            continue
        kinds = [k.strip() for k in p['evidence'].split(',')]
        want = {'id': i, 'verdict': p['verdict'], 'manifest': e['status'], 'reasons': [reason_str(r) for r in e.get('reasons', [])],
                'evidence': [{'kind': k, 'status': 'pass'} for k in kinds]}
        if m != want:
            out.append('%s: the evidence result %s, wanted %s' % (i, json.dumps(m, ensure_ascii=False)[:300], json.dumps(want, ensure_ascii=False)[:300]))
        if p['verdict'] == 'ACCEPT' and kinds != ['diff+monitor'] or p['verdict'] == 'REJECT' and kinds != ['none']:
            out.append('%s: evidence %s for %s (6.1: these codes need diff+monitor or none)' % (i, kinds, p['verdict']))
    # Lean
    mods = sorted(os.listdir(lean_dir)) if os.path.isdir(lean_dir) else []
    if 'JdkExternal_Template.lean' in mods:
        mods.remove('JdkExternal_Template.lean')
        t = open(os.path.join(lean_dir, 'JdkExternal_Template.lean'), encoding='utf-8').read()
        if not t.startswith('-- Achates external template; entries are comments for user models.\n') or not t.endswith('\n') \
                or any(l.strip() and not l.startswith('--') for l in t.split('\n')):
            out.append('the external template is not the comment-only form of docs/naming.md')
    if mods != ['Bridge.lean', 'Consts.lean', 'Funs.lean', 'Ir.lean', 'Main.lean', 'Tv.lean', 'Types.lean']:   # seven since M12-T4 (docs/naming.md)
        out.append('the Lean golden has %s' % mods)
    else:
        main = open(os.path.join(lean_dir, 'Main.lean'), encoding='utf-8').read()
        reg = set(re.findall(r'\("([^"]+)",', main))
        acc = {e['id'] for e in man['methods'] if e['status'] == 'ACCEPTED'}
        if reg != acc:
            out.append('Main registry %s, the ACCEPTED entries %s' % (sorted(reg), sorted(acc)))
    return out, len(judged)

def main():
    plant = '--plant' in sys.argv
    args = [a for a in sys.argv[1:] if a != '--plant']
    root, fixtures = args[0], args[1:]
    fails = builds = methods = 0
    first = None
    for fx in fixtures:
        filep, _ = header(os.path.join(root, fx))
        stem = fx[len('tests/fixtures/'):].rsplit('.', 1)[0]
        for comp in [c.strip() for c in filep['compilers'].split(',')]:
            exp = os.path.join(root, 'tests', 'fixtures', 'expected')
            try:
                man = json.load(open(os.path.join(exp, 'manifest', comp, stem + '.manifest.json'), encoding='utf-8'))
                ev = json.load(open(os.path.join(exp, 'evidence', comp, stem + '.evidence.json'), encoding='utf-8'))
            except OSError as e:
                fails += 1
                print('FAIL %s (%s): %s' % (fx, comp, e))
                continue
            lean = os.path.join(exp, 'lean', comp, stem)
            probs, n = judge(root, fx, comp, man, ev, lean)
            builds += 1
            methods += n
            for p in probs:
                fails += 1
                print('FAIL %s (%s): %s' % (fx, comp, p))
            if first is None and not probs and any(e['status'] == 'REJECTED' and len(e['reasons']) >= 2 for e in man['methods']):
                first = (fx, comp, man, ev, lean)
    if not fails:
        print('ok   the manifest, evidence and Lean goldens of %d builds against their headers: %d judged methods' % (builds, methods))
    if plant and first:
        fx, comp, man, ev, lean = first
        def m_rej(f):
            m = copy.deepcopy(man)
            e = next(x for x in m['methods'] if x['status'] == 'REJECTED' and len(x['reasons']) >= 2)
            f(e)
            return m, ev
        def e_one(f):
            e = copy.deepcopy(ev)
            f(e['methods'][0])
            return man, e
        plants = [('a manifest reason dropped', m_rej(lambda e: e['reasons'].pop())),
                  ('a manifest detail changed', m_rej(lambda e: e['reasons'][0].__setitem__('detail', (e['reasons'][0].get('detail') or '') + 'x'))),
                  ('a rejected entry accepted', m_rej(lambda e: (e.__setitem__('status', 'ACCEPTED'), e.pop('reasons')))),
                  ('an evidence status fail', e_one(lambda m: m['evidence'][0].__setitem__('status', 'fail'))),
                  ('an evidence kind changed', e_one(lambda m: m['evidence'][0].__setitem__('kind', 'monitor'))),
                  ('an evidence verdict changed', e_one(lambda m: m.__setitem__('verdict', 'ACCEPT' if m['verdict'] == 'REJECT' else 'REJECT')))]
        for name, (m, e) in plants:
            probs, _ = judge(root, fx, comp, m, e, lean)
            if probs:
                print('ok   plant %s in %s (%s): reported' % (name, fx, comp))
            else:
                fails += 1
                print('FAIL plant %s in %s (%s): not reported' % (name, fx, comp))
    elif plant:
        fails += 1
        print('FAIL no build has a rejected entry with two reasons to plant in')
    sys.exit(1 if fails else 0)

main()
