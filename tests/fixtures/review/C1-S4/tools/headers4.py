"""REVIEW C1-S4 (reviewer; not product code). The manifest, evidence and Lean goldens of the given fixtures against their headers, read from
docs/fixture-format.md alone (sections 2 to 4: the header and its parts; 3.2: the reasons; 6.1 and 6.2: the evidence a verdict needs, the
witness, the checks a sharing code is shown by, the static-read detail; 8: the primary class, selectors and witnesses; 12.1: the evidence
result) and docs/naming.md ("Constants (M5)": the names and definitions of Consts.lean; the comment block of Funs.lean lists the methods
with no model with their reasons). For each fixture and each compiler of its header:
  - the header itself: a verdict per part, `reason` iff REJECT, the codes in 6.1's table, the 3.2 syntax, the evidence set exactly one 6.1
    derives (MUTABLE_STATIC's choice; `none` iff every code is a none row), a witness iff a kind needs one;
  - every judged method has a manifest entry: ACCEPTED (no `reasons`, a `lean` name, `clinit_ok` among `assumes`) for an ACCEPT part;
    REJECTED with reasons that 3.2 matches for a REJECT part;
  - the evidence golden names the fixture and compiler, lists exactly the judged methods, each with the part's verdict, the manifest's status
    and reasons (`CODE:detail` strings), one result per evidence kind, every one `pass`; a `monitor` detail names the part's witness, at least
    one activation and a check 6.1 names for each sharing code; a `static-read` detail names SR1's clause (a) or (b) with the read, for (b)
    a writer whose putstatic has F's name and descriptor, and SR2;
  - the Lean golden has its seven modules (JdkExternal_Template.lean beside them exactly when a reason is UNKNOWN_EXTERNAL), Main's registry
    names exactly the ACCEPTED methods, Funs.lean defines each and lists every method with no model under the right heading with the
    manifest's reasons, and Consts.lean defines exactly the IR golden's constants as naming.md says.
usage: python3 headers4.py <root> <fixture>... [--plant]
Lines `ok ...` and `FAIL ...`; exit 1 on a failure. --plant: errors planted in memory, each must be reported.
"""
import copy, json, os, re, sys
sys.dont_write_bytecode = True

NONE_CODES = {'FLOAT', 'INVOKEDYNAMIC', 'UNSUPPORTED_INSN', 'IRREDUCIBLE_CFG', 'EXCEPTION_HANDLER', 'NULL_ELEMENTS', 'MONITOR',
              'UNSUPPORTED_TYPE', 'UNKNOWN_EXTERNAL', 'CLINIT_SIDE_EFFECT', 'VERIFIER_CHOICE', 'UNRESOLVED_DISPATCH', 'AMBIGUOUS_PATH',
              'NULLABLE_FIELD', 'OBJECT_METHOD',   # OBJECT_METHOD: 6.1's row since M6-T3a-f2 (a cautious rule, evidence none)
              'CTOR_EARLY_STORE',   # CTOR_EARLY_STORE: 6.1's row since M12-T10a (a cautious rule, evidence none)
              'FIXPOINT_BLOCK'}   # FIXPOINT_BLOCK: 6.1's row since C2-T1w (a cautious rule, evidence none)
KIND_OF = {'ALIAS_STORE': [{'monitor'}], 'ALIAS_RETURN': [{'monitor'}], 'ALIAS_ARGS': [{'monitor'}],
           'MUTABLE_STATIC': [{'static-write'}, {'static-read'}], 'STATIC_ARRAY_WRITE': [{'static-write'}], 'IDENTITY': [{'shared-vs-copied'}]}
for _c in NONE_CODES:
    KIND_OF[_c] = [set()]
CHECKS_OF = {'ALIAS_STORE': {1, 2}, 'ALIAS_RETURN': {3, 1}, 'ALIAS_ARGS': {5}}   # 6.1's "Why" column
WITNESS_KINDS = {'monitor', 'static-write', 'shared-vs-copied'}
MODULES = ['Bridge.lean', 'Consts.lean', 'Funs.lean', 'Ir.lean', 'Main.lean', 'Tv.lean', 'Types.lean']   # docs/naming.md "The package": seven since M12-T4
LIFTER_HEAD = '-- No model, refused by the lifter (docs/ir-spec.md section 7):'
CHECKER_HEAD = '-- No model, rejected by the checker (docs/ownership.md section 7):'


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
        m = {k: p.get(k, filep.get(k)) for k in ('verdict', 'reason', 'evidence', 'witness', 'covers')}
        m['method'] = p['method']
        merged.append(m)
    return filep, merged


def package(path):
    for l in open(path, encoding='utf-8'):
        m = re.match(r'\s*package\s+([\w.]+)', l)
        if m:
            return m.group(1)
    if path.endswith('.asm'):
        for l in open(path, encoding='utf-8'):
            t = l.strip()
            if t.startswith('.class'):
                return t.split(';')[0].split()[-2].rsplit('/', 1)[0].replace('/', '.')
    return 'spec'


def primary(path, ids):
    stem = os.path.basename(path).rsplit('.', 1)[0]
    if path.endswith('.asm'):
        for l in open(path, encoding='utf-8'):
            t = l.strip()
            if t.startswith('.class'):
                return t.split(';')[0].split()[-2].replace('/', '.')
    pkg = package(path)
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


def witness_id(w, prim):
    c, m = w.split('#', 1)
    if '=' in c:
        c = c.split('=', 1)[1]
    cls = c if '.' in c else prim.rsplit('.', 1)[0] + '.' + c
    return cls + '#' + m


def reason_str(r):
    return r['code'] + (':' + r['detail'] if r.get('detail') is not None else '')


def header_check(p):
    """Sections 2, 3, 3.2, 6.1 and 6.2 on one merged part. Returns problems."""
    out = []
    v = p.get('verdict')
    if v not in ('ACCEPT', 'REJECT'):
        return ['verdict %r' % v]
    kinds = [k.strip() for k in (p.get('evidence') or '').split(',')] if p.get('evidence') else []
    if v == 'ACCEPT':
        if p.get('reason') is not None:
            out.append('ACCEPT with a reason')
        if kinds != ['diff+monitor']:
            out.append('ACCEPT with evidence %s (6.2: diff+monitor)' % kinds)
        if p.get('witness'):
            out.append('ACCEPT with a witness')
        return out
    if not p.get('reason'):
        return ['REJECT without a reason']
    want = [x.strip() for x in p['reason'].split(', ')]
    codes = []
    for x in want:
        code = x.split(':', 1)[0]
        if not re.fullmatch(r'[A-Z][A-Z0-9_]*', code) or code not in KIND_OF:
            out.append('code %s is not in 6.1' % code)
        codes.append(code)
    for code in set(codes):
        bare = [x for x in want if x == code]
        det = [x for x in want if x.startswith(code + ':')]
        if bare and det:
            out.append('%s both bare and with a detail (3.2 rule 4)' % code)
        if len(det) != len(set(det)) or len(bare) > 1:
            out.append('%s listed twice (3.2 rule 4)' % code)
    if out:
        return out
    options = [set()]
    for code in sorted(set(codes)):
        options = [s | a for s in options for a in KIND_OF[code]]
    declared = set(kinds) - {'none'}
    if kinds == ['none']:
        declared = set()
    if 'none' in kinds and kinds != ['none'] or 'diff+monitor' in kinds:
        out.append('evidence %s combines none or diff+monitor with another kind' % kinds)
    elif declared not in options:
        out.append('evidence %s for %s: 6.1 derives %s' % (sorted(declared) or ['none'], sorted(set(codes)), [sorted(o) or ['none'] for o in options]))
    needs = declared & WITNESS_KINDS
    if needs and not p.get('witness'):
        out.append('kinds %s need a witness' % sorted(needs))
    if not needs and p.get('witness'):
        out.append('a witness with kinds %s' % sorted(declared))
    if p.get('witness') and len(needs) > 1:
        ws = [w.strip() for w in p['witness'].split(',')]
        if sorted(w.split('=', 1)[0] for w in ws) != sorted(needs):
            out.append('witness %s does not name each of %s once' % (p['witness'], sorted(needs)))
    return out


def match32(header_reasons, manifest_reasons):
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


def hexs(s):
    return s.encode('utf-8').hex()


def lean_type(desc, ref):
    """naming.md: the Lean type of an array descriptor; ref gives the JArrayRef form, else the JArray node form."""
    leaf = {'I': '_root_.JInt', 'J': '_root_.JLong', 'Z': '_root_.Bool', 'B': '_root_.JByte', 'S': '_root_.JShort', 'C': '_root_.JChar'}
    comp = desc[1:]
    inner = leaf[comp] if comp in leaf else lean_type(comp, True)
    if comp not in leaf:
        inner = '(%s)' % inner
    return ('_root_.JArrayRef %s' if ref else '_root_.JArray %s') % inner


def scalar_lit(desc, v):
    w = {'I': 32, 'J': 64, 'B': 8, 'S': 16, 'C': 16}[desc]
    return ('(-%s#%d)' % (v[1:], w)) if v.startswith('-') else '%s#%d' % (v, w)


def consts_defs(constants):
    """The def lines naming.md gives for the IR golden's constants, in order."""
    out = []
    for c in constants:
        base = '«#constants».f_%s_%s_%s' % (hexs(c['class']), hexs(c['name']), hexs(c['type']))
        if 'value' in c:
            out.append('def %s : ' % base)   # a scalar: the type and literal are not pinned here (none in the set); the name is
            continue
        for n in c['arrays']:
            if n['type'][1] in 'IJBSC':
                els = ', '.join(scalar_lit(n['type'][1], e) for e in n['elements'])
            elif n['type'][1] == 'Z':
                els = ', '.join('_root_.Bool.true' if e == '1' else '_root_.Bool.false' for e in n['elements'])
            else:
                els = ', '.join('_root_.Option.some _root_.%s_a%d' % (base, e) for e in n['elements'])
            out.append('def %s_a%d : %s := ⟨[%s], by decide⟩' % (base, n['id'], lean_type(n['type'], False), els))
        out.append('def %s : %s := _root_.Option.some _root_.%s_a%d' % (base, lean_type(c['type'], True), base, c['root']))
    return out


def comment_line(i, reasons):
    parts = []
    for r in reasons:
        s = reason_str(r)
        if 'at' in r:
            s += ' at %d' % r['at']
        if 'line' in r:
            s += ' line %d' % r['line']
        parts.append(s + ';')
    return '--   %s: %s' % (i, ' '.join(parts))


def judge(root, fx, comp, man, ev, ir, lean):
    """lean: {module name: text}. Returns (problems, judged count)."""
    out = []
    filep, parts = header(os.path.join(root, fx))
    entries = {e['id']: e for e in man['methods']}
    prim = primary(os.path.join(root, fx), list(entries))
    for p in parts:
        for prob in header_check(p):
            out.append('header part %s: %s' % (p['method'] or '(file)', prob))
    judged = []
    witnesses = set()
    for p in parts:
        if p.get('witness'):
            for w in p['witness'].split(','):
                witnesses.add(witness_id(w.strip(), prim))
    for p in parts:
        if p['method'] is None:
            for i in sorted(entries):
                cls, rest = i.split('#', 1)
                if cls == prim and not rest.startswith('<init>') and not rest.startswith('<clinit>') and i not in witnesses:
                    judged.append((i, p))
        else:
            try:
                judged.append((resolve(p['method'], prim, list(entries)), p))
            except ValueError as e:
                out.append(str(e))
    for i, p in judged:
        e = entries.get(i)
        if e is None:
            out.append('%s: no manifest entry' % i)
            continue
        if p['verdict'] == 'ACCEPT':
            if e['status'] != 'ACCEPTED' or 'reasons' in e:
                out.append('%s: ACCEPT, the manifest %s %s' % (i, e['status'], e.get('reasons')))
            elif not e.get('lean') or 'clinit_ok' not in e.get('assumes', []):
                out.append('%s: ACCEPTED without a lean name or clinit_ok (%s)' % (i, e.get('assumes')))
        else:
            if e['status'] != 'REJECTED':
                out.append('%s: REJECT, the manifest %s' % (i, e['status']))
            else:
                bad = match32(p['reason'], e['reasons'])
                if bad:
                    out.append('%s: REJECT %s: %s' % (i, p['reason'], bad))
                if 'lean' in e:
                    out.append('%s: a REJECTED entry with a lean name' % i)
    # the lifter's reasons are copied into the manifest (ownership.md 7)
    refused = {m['id']: m['refused'] for m in ir['methods'] if 'refused' in m}
    for i, rs in refused.items():
        e = entries.get(i)
        if e is None or e.get('status') != 'REJECTED' or e.get('reasons') != rs:
            out.append('%s: the IR refuses it with %s, the manifest has %s' % (i, rs, e and e.get('reasons')))
    # evidence
    evm = {m['id']: m for m in ev['methods']}
    if sorted(evm) != sorted(i for i, _ in judged):
        out.append('the evidence lists %s, the judged methods are %s' % (sorted(evm), sorted(i for i, _ in judged)))
    if ev.get('schema') != 'achates-evidence/0.1' or ev.get('compiler') != comp or ev.get('fixture') != fx[len('tests/fixtures/'):]:
        out.append('the evidence names %s (%s), schema %s' % (ev.get('fixture'), ev.get('compiler'), ev.get('schema')))
    for i, p in judged:
        m, e = evm.get(i), entries.get(i)
        if m is None or e is None:
            continue
        kinds = [k.strip() for k in p['evidence'].split(',')]
        got = copy.deepcopy(m)
        details = {}
        for r in got.get('evidence', []):
            if 'detail' in r:
                details[r['kind']] = r.pop('detail')
        want = {'id': i, 'verdict': p['verdict'], 'manifest': e['status'], 'reasons': [reason_str(r) for r in e.get('reasons', [])],
                'evidence': [{'kind': k, 'status': 'pass'} for k in kinds]}
        if got != want:
            out.append('%s: the evidence result %s, wanted %s' % (i, json.dumps(got, ensure_ascii=False)[:300], json.dumps(want, ensure_ascii=False)[:300]))
            continue
        codes = {r['code'] for r in e.get('reasons', [])}
        for k in kinds:
            d = details.get(k)
            if k == 'monitor':
                mm = re.fullmatch(r'witness (\S+#\S+): (\d+) activation\(s\), checks \[([0-9, ]*)\]', d or '')
                wit = witness_id(p['witness'], prim) if p.get('witness') and '=' not in p['witness'] else None
                if not mm:
                    out.append('%s: monitor detail %r is not the witness, its activations and the checks' % (i, d))
                elif wit and mm.group(1) != wit or int(mm.group(2)) < 1:
                    out.append('%s: monitor detail %r: witness %s, activations' % (i, d, wit))
                else:
                    checks = {int(x) for x in mm.group(3).split(',') if x.strip()}
                    for code in codes & set(CHECKS_OF):
                        if not checks & CHECKS_OF[code]:
                            out.append('%s: monitor checks %s show no check of %s (6.1: %s)' % (i, sorted(checks), code, sorted(CHECKS_OF[code])))
            elif k == 'static-read':
                mm = re.fullmatch(r'SR1 \((a|b)\): getstatic @(\d+) (\S+)\.(\S+):(\S+); (?:writer (\S+) putstatic @(\d+) (\S+)\.(\S+):(\S+); )?SR2: no putstatic', d or '')
                if not mm:
                    out.append('%s: static-read detail %r is not SR1 (a|b) with the read and SR2' % (i, d))
                elif mm.group(1) == 'b' and (not mm.group(6) or (mm.group(9), mm.group(10)) != (mm.group(4), mm.group(5))):
                    out.append('%s: SR1 (b) without a writer of F\'s name and descriptor: %r' % (i, d))
                elif mm.group(1) == 'a' and mm.group(6):
                    out.append('%s: SR1 (a) with a writer: %r' % (i, d))
            elif k in ('none', 'diff+monitor') and d is not None:
                out.append('%s: a detail on %s: %r' % (i, k, d))
    # Lean
    mods = sorted(lean)
    unknown = any(r['code'] == 'UNKNOWN_EXTERNAL' for e in man['methods'] for r in e.get('reasons', []))
    externals = any(e.get('externals') for e in man['methods'])
    if 'JdkExternal_Template.lean' in mods:
        mods.remove('JdkExternal_Template.lean')
        t = lean['JdkExternal_Template.lean']
        if not t.startswith('-- Achates external template; entries are comments for user models.\n') or not t.endswith('\n') \
                or any(l.strip() and not l.startswith('--') for l in t.split('\n')):
            out.append('the external template is not the comment-only form of docs/naming.md')
        if not unknown and not externals:
            out.append('an external template with no UNKNOWN_EXTERNAL reason and no externals')
    elif unknown:
        out.append('UNKNOWN_EXTERNAL without the external template')
    if mods != MODULES:
        out.append('the Lean golden has %s' % mods)
        return out, len(judged)
    acc = {e['id']: e['lean'] for e in man['methods'] if e['status'] == 'ACCEPTED'}
    reg = dict(re.findall(r'\("([^"]+)", _root_\.(\S+)\.«#call»\)', lean['Main.lean']))
    if reg != acc:
        out.append('Main registry %s, the ACCEPTED entries %s' % (sorted(reg.items()), sorted(acc.items())))
    funs = lean['Funs.lean']
    for i, name in acc.items():
        if not re.search(r'^def %s ' % re.escape(name), funs, re.M):
            out.append('Funs.lean has no def %s (%s)' % (name, i))
        if '-- %s (%s)\n' % (i, comp) not in funs:
            out.append('Funs.lean has no comment line for %s (%s)' % (i, comp))
    want_l = {comment_line(i, rs) for i, rs in refused.items()}
    want_c = {comment_line(e['id'], e['reasons']) for e in man['methods'] if e['status'] == 'REJECTED' and e['id'] not in refused}
    got_l, got_c, cur = set(), set(), None
    for l in funs.split('\n'):
        if l == LIFTER_HEAD:
            cur = got_l
        elif l == CHECKER_HEAD:
            cur = got_c
        elif l.startswith('--   '):
            if cur is None:
                out.append('Funs.lean: an entry line under no heading: %s' % l[:120])
            else:
                cur.add(l)
        elif not l.startswith('--'):
            cur = None
    if got_l != want_l:
        out.append('Funs.lean lists under the lifter heading %s, wanted %s' % (sorted(got_l), sorted(want_l)))
    if got_c != want_c:
        out.append('Funs.lean lists under the checker heading %s, wanted %s' % (sorted(got_c), sorted(want_c)))
    if (LIFTER_HEAD in funs) != bool(want_l) or (CHECKER_HEAD in funs) != bool(want_c):
        out.append('Funs.lean headings: lifter %s, checker %s' % (LIFTER_HEAD in funs, CHECKER_HEAD in funs))
    want_d = consts_defs(ir.get('constants', []))
    got_d = [l for l in lean['Consts.lean'].split('\n') if l.startswith('def ')]
    if len(got_d) != len(want_d) or any(not g.startswith(w) for g, w in zip(got_d, want_d)):
        out.append('Consts.lean defines %s, naming.md gives %s for the IR golden\'s constants' % ([g[:90] for g in got_d], [w[:90] for w in want_d]))
    return out, len(judged)


def load(root, fx, comp):
    stem = fx[len('tests/fixtures/'):].rsplit('.', 1)[0]
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    man = json.load(open(os.path.join(exp, 'manifest', comp, stem + '.manifest.json'), encoding='utf-8'))
    ev = json.load(open(os.path.join(exp, 'evidence', comp, stem + '.evidence.json'), encoding='utf-8'))
    ir = json.load(open(os.path.join(exp, 'ir', comp, stem + '.ir.json'), encoding='utf-8'))
    d = os.path.join(exp, 'lean', comp, stem)
    lean = {m: open(os.path.join(d, m), encoding='utf-8').read() for m in sorted(os.listdir(d))} if os.path.isdir(d) else {}
    return man, ev, ir, lean


def main():
    plant = '--plant' in sys.argv
    args = [a for a in sys.argv[1:] if a != '--plant']
    root, fixtures = args[0], args[1:]
    fails = builds = methods = 0
    first = None
    for fx in fixtures:
        filep, _ = header(os.path.join(root, fx))
        for comp in [c.strip() for c in filep['compilers'].split(',')]:
            try:
                man, ev, ir, lean = load(root, fx, comp)
            except OSError as e:
                fails += 1
                print('FAIL %s (%s): %s' % (fx, comp, e))
                continue
            probs, n = judge(root, fx, comp, man, ev, ir, lean)
            builds += 1
            methods += n
            for p in probs:
                fails += 1
                print('FAIL %s (%s): %s' % (fx, comp, p))
            if first is None and not probs and ir.get('constants') and any(e['status'] == 'REJECTED' and len(e['reasons']) >= 2 for e in man['methods']) \
                    and any(m['kind'] == 'monitor' for e in ev['methods'] for m in e['evidence']):
                first = (fx, comp, man, ev, ir, lean)
    if not fails:
        print('ok   the manifest, evidence and Lean goldens of %d builds against their headers: %d judged methods' % (builds, methods))
    if plant and first:
        fx, comp, man, ev, ir, lean = first
        def m_rej(f):
            m = copy.deepcopy(man)
            f(next(x for x in m['methods'] if x['status'] == 'REJECTED' and len(x['reasons']) >= 2))
            return m, ev, ir, lean
        def e_one(f):
            e = copy.deepcopy(ev)
            f(next(x for x in e['methods'] if x['evidence'][0]['kind'] == 'monitor'))
            return man, e, ir, lean
        def l_text(mod, f):
            l = dict(lean)
            l[mod] = f(l[mod])
            return man, ev, ir, l
        acc_line = next(x for x in lean['Main.lean'].split('\n') if '«#call»' in x)
        plants = [('a manifest reason dropped', m_rej(lambda e: e['reasons'].pop())),
                  ('a manifest line changed', m_rej(lambda e: e['reasons'][0].__setitem__('line', e['reasons'][0].get('line', 0) + 1))),
                  ('a rejected entry accepted', m_rej(lambda e: (e.__setitem__('status', 'ACCEPTED'), e.pop('reasons'), e.__setitem__('lean', 'x'), e.__setitem__('assumes', ['clinit_ok'])))),
                  ('an evidence status fail', e_one(lambda m: m['evidence'][0].__setitem__('status', 'fail'))),
                  ('an evidence kind changed', e_one(lambda m: m['evidence'][0].__setitem__('kind', 'static-write'))),
                  ('an evidence verdict changed', e_one(lambda m: m.__setitem__('verdict', 'ACCEPT' if m['verdict'] == 'REJECT' else 'REJECT'))),
                  ('a monitor check of another code', e_one(lambda m: m['evidence'][0].__setitem__('detail', re.sub(r'checks \[[0-9, ]*\]', 'checks [4]', m['evidence'][0]['detail'])))),
                  ('a monitor witness of another class', e_one(lambda m: m['evidence'][0].__setitem__('detail', m['evidence'][0]['detail'].replace('Driver#', 'Other#')))),
                  ('a constant element changed', l_text('Consts.lean', lambda t: re.sub(r'\[(\d+)#32', lambda mm: '[%d#32' % (int(mm.group(1)) + 1), t, count=1))),
                  ('a constant def dropped', l_text('Consts.lean', lambda t: '\n'.join(l for l in t.split('\n') if not l.startswith('def ')) )),
                  ('a registry entry dropped', l_text('Main.lean', lambda t: t.replace(acc_line + '\n', ''))),
                  ('a comment line\'s line number changed', l_text('Funs.lean', lambda t: re.sub(r'(--   .*line )(\d+);', lambda mm: mm.group(1) + str(int(mm.group(2)) + 1) + ';', t, count=1)))]
        for name, (m, e, i, l) in plants:
            probs, _ = judge(root, fx, comp, m, e, i, l)
            if probs:
                print('ok   plant %s in %s (%s): reported' % (name, fx, comp))
            else:
                fails += 1
                print('FAIL plant %s in %s (%s): not reported' % (name, fx, comp))
        # a header plant: a REJECT ALIAS_STORE part with evidence none must be refused by the header rules
        if header_check({'verdict': 'REJECT', 'reason': 'ALIAS_STORE', 'evidence': 'none'}) and header_check({'verdict': 'REJECT', 'reason': 'MUTABLE_STATIC', 'evidence': 'none'}) \
                and not header_check({'verdict': 'REJECT', 'reason': 'MUTABLE_STATIC', 'evidence': 'static-read'}) \
                and not header_check({'verdict': 'REJECT', 'reason': 'MUTABLE_STATIC, STATIC_ARRAY_WRITE', 'evidence': 'static-read, static-write', 'witness': 'D#run'}) \
                and header_check({'verdict': 'REJECT', 'reason': 'CLINIT_SIDE_EFFECT', 'evidence': 'static-read'}) \
                and header_check({'verdict': 'REJECT', 'reason': 'ALIAS_ARGS', 'evidence': 'monitor'}):
            print('ok   plant header rules: six vectors of 6.1 and 6.2 decided as the table says')
        else:
            fails += 1
            print('FAIL plant header rules: a vector of 6.1 and 6.2 decided against the table')
    elif plant:
        fails += 1
        print('FAIL no build has a rejected entry with two reasons, a constant and a monitor result to plant in')
    sys.exit(1 if fails else 0)


main()
