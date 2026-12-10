#!/usr/bin/env python3
"""headers7.py <root> [--built <dir>] [--plant] <fixture>...

The reviewer's judge of M6-F2's goldens against the headers (from review/M6-F4's headers7.py, itself from review/M6-F1's
headers6.py; only the plants are new), written from
docs/fixture-format.md (sections 2 to 4, 6.1, 6.2, 8, 12.1), docs/ir-spec.md section 7 and docs/ownership.md sections 7 and 8,
and not from the tool. For each fixture and each compiler of its header:
  * the header is parsed by the format's own rules (file part, method parts, required fields, the verdict's fields, the
    reason grammar of 3.2, the covers grammar of 3.3, the package rule of section 8);
  * each `method:` selector is resolved against `javap -p -s` of the primary class (exactly one method, as section 4 says);
  * the manifest golden's entry of each judged method has the header's verdict (ACCEPT = ACCEPTED, REJECT = REJECTED) and,
    for a REJECT, its reasons compare by 3.2's four rules; for an ACCEPT its `assumes` words are the promise's and its
    Lean name is defined in Funs.lean and registered in Main.lean;
  * the evidence golden lists exactly the judged methods, each with the header's verdict, the manifest's status, the
    manifest's reasons as `CODE[:detail]` strings in the manifest's order, and one evidence kind, the header's, `pass`;
  * the manifest's `ir_sha256` is the SHA-256 of the IR golden, and the manifest's ids are the IR golden's;
  * a package with no accepted method has an empty registry; Funs.lean's comment names every refused or rejected method of the
    document with the manifest's reasons, under the lifter's or the checker's heading (the IR record decides which);
  * each `witness` names a static method of the build, unique by name in its class (section 8);
  * each evidence kind's detail says what 6.2 asks: `monitor` at least one activation and a check that 6.1 names for each sharing
    code; `static-write` at least one activation and a changed static; `static-read` SR1 at a getstatic that the judged method
    holds at that offset (by javap), of a field that lacks ACC_FINAL or that another method writes, and SR2 (no putstatic);
  * a Consts.lean definition for each extracted constant that an accepted method reads, with the value its <clinit> stores.
--plant mutates a loaded header, manifest, evidence result or IR in memory, one plant at a time, and reports whether the
judge caught it (a plant that is not caught is a FAIL of this tool).
Exit 0 when every check passed, 1 otherwise. Prints `ok   ...` and `FAIL ...` lines.
"""
import hashlib
import json
import os
import re
import subprocess
import sys

# one JVM at a time, cheaply (the set runs beside the gate's pool)
JFLAGS = ['-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:-UsePerfData']

# docs/fixture-format.md 6.1: code -> evidence kind(s)
EVIDENCE_OF = {
    'ALIAS_STORE': {'monitor'}, 'ALIAS_RETURN': {'monitor'}, 'ALIAS_ARGS': {'monitor'},
    'MUTABLE_STATIC': {'static-write', 'static-read'}, 'STATIC_ARRAY_WRITE': {'static-write'},
    'IDENTITY': {'shared-vs-copied'},
    'FLOAT': {'none'}, 'INVOKEDYNAMIC': {'none'}, 'UNSUPPORTED_INSN': {'none'}, 'IRREDUCIBLE_CFG': {'none'},
    'EXCEPTION_HANDLER': {'none'}, 'NULL_ELEMENTS': {'none'}, 'MONITOR': {'none'}, 'UNSUPPORTED_TYPE': {'none'},
    'UNKNOWN_EXTERNAL': {'none'}, 'CLINIT_SIDE_EFFECT': {'none'}, 'VERIFIER_CHOICE': {'none'},
    'UNRESOLVED_DISPATCH': {'none'}, 'AMBIGUOUS_PATH': {'none'}, 'NULLABLE_FIELD': {'none'},
}
KEYS = {'source', 'feature', 'compilers', 'milestone', 'verdict', 'reason', 'evidence', 'witness', 'covers', 'bound', 'method'}
FILE_ONLY = {'source', 'feature', 'compilers'}
COMPILERS = {'javac', 'ecj', 'kotlinc', 'assembler'}
# docs/promise/assumptions.md section 4: the words a manifest may list (the ones the entries of these files can carry)
ASSUME_RE = re.compile(r'^(clinit_ok|no_stack_overflow|no_oom|extracted_constants|nonnull\([A-Za-z_][A-Za-z0-9_]*\)|'
                       r'unshared\([A-Za-z_][A-Za-z0-9_]*\)|disjoint\([A-Za-z_][A-Za-z0-9_]*, [A-Za-z_][A-Za-z0-9_]*\))$')

fails = []
oks = 0


def ok(msg):
    global oks
    oks += 1


def fail(msg):
    fails.append(msg)
    print('FAIL ' + msg)


class Judge(Exception):
    pass


# ---------------------------------------------------------------- the header (fixture-format 2 to 4)
def parse_header(text, path):
    lines = text.split('\n')
    if lines[0] != '// achates-fixture':
        raise Judge('%s:1: line 1 is not `// achates-fixture`' % path)
    parts = [{'_sel': None, '_line': 1}]
    i = 1
    while i < len(lines) and lines[i].startswith('//'):
        ln = lines[i]
        i += 1
        if ln == '//':
            continue
        if '\t' in ln:
            raise Judge('%s:%d: tab in a header line' % (path, i))
        m = re.match(r'^// ([a-z]+): (.*)$', ln)
        if not m:
            raise Judge('%s:%d: not a field' % (path, i))
        key, value = m.group(1), m.group(2).strip()
        if key not in KEYS:
            raise Judge('%s:%d: unknown key %s' % (path, i, key))
        if not value:
            raise Judge('%s:%d: empty value' % (path, i))
        if key == 'method':
            parts.append({'_sel': value, '_line': i})
            continue
        part = parts[-1]
        if key in FILE_ONLY and part['_sel'] is not None:
            raise Judge('%s:%d: misplaced-key %s' % (path, i, key))
        if key in part:
            raise Judge('%s:%d: key %s twice in one part' % (path, i, key))
        part[key] = value
    file_part = parts[0]
    for k in ('source', 'feature', 'compilers', 'milestone'):
        if k not in file_part:
            raise Judge('%s: missing %s' % (path, k))
    if file_part['source'] not in ('jvm-spec', 'ownership-rule', 'tricky-source', 'pitfall') \
            and not re.match(r'^(public:[A-Za-z0-9._-]+|promoted:[A-Za-z0-9._-]+)$', file_part['source']):
        raise Judge('%s: bad source' % path)
    if not re.match(r'^[A-Za-z][A-Za-z0-9_.:]*$', file_part['feature']):
        raise Judge('%s: bad feature' % path)
    comps = [c.strip() for c in file_part['compilers'].split(',')]
    if not comps or any(c not in COMPILERS for c in comps) or len(set(comps)) != len(comps):
        raise Judge('%s: bad compilers' % path)
    file_part['_compilers'] = comps
    merged = []
    for p in parts[1:] if len(parts) > 1 else []:
        q = dict(file_part)
        for k in ('verdict', 'reason', 'evidence', 'witness', 'covers', 'bound', 'milestone'):
            if k in p:
                q[k] = p[k]
            elif k in file_part:
                q[k] = file_part[k]
        q['_sel'] = p['_sel']
        q['_line'] = p['_line']
        merged.append(q)
    if not merged:
        merged = [dict(file_part)]
    for q in merged:
        check_part(q, path)
    return file_part, merged


def parse_reason(value, path):
    entries = value.split(', ')
    seen = set()
    bare = set()
    detailed = {}
    for e in entries:
        m = re.match(r'^([A-Z][A-Z0-9_]*)(?::(.+))?$', e)
        if not m or ',' in (m.group(2) or ''):
            raise Judge('%s: bad reason entry %r' % (path, e))
        code, detail = m.group(1), m.group(2)
        if code not in EVIDENCE_OF:
            raise Judge('%s: unknown code %s' % (path, code))
        if e in seen:
            raise Judge('%s: reason entry %r twice' % (path, e))
        seen.add(e)
        if detail is None:
            bare.add(code)
        else:
            detailed.setdefault(code, set()).add(detail)
    for code in bare:
        if code in detailed:
            raise Judge('%s: code %s bare and with a detail' % (path, code))
    return bare, detailed


def check_part(q, path):
    if not re.match(r'^M[1-9][0-9]*$', q.get('milestone', '')):
        raise Judge('%s: bad milestone' % path)
    v = q.get('verdict')
    if v not in ('ACCEPT', 'REJECT'):
        raise Judge('%s: verdict missing or bad in part %s' % (path, q.get('_sel')))
    ev = q.get('evidence')
    if ev is None:
        raise Judge('%s: evidence missing in part %s' % (path, q.get('_sel')))
    if 'covers' in q:
        for t in q['covers'].split(', '):
            if not re.match(r'^(pitfall|corner|tricky|rule):[a-z][a-z0-9-]*(@(int|long|byte|short|char|boolean|ref))?$', t):
                raise Judge('%s: bad covers token %r' % (path, t))
    if q['source'] in ('ownership-rule', 'tricky-source', 'pitfall') and 'covers' not in q:
        raise Judge('%s: covers required for %s' % (path, q['source']))
    if v == 'ACCEPT':
        if 'reason' in q:
            raise Judge('%s: reason forbidden for ACCEPT (part %s)' % (path, q.get('_sel')))
        if ev != 'diff+monitor':
            raise Judge('%s: ACCEPT needs evidence diff+monitor (part %s)' % (path, q.get('_sel')))
        if 'witness' in q:
            raise Judge('%s: witness forbidden with diff+monitor' % path)
        q['_bare'], q['_detailed'] = set(), {}
    else:
        if 'reason' not in q:
            raise Judge('%s: REJECT needs reason (part %s)' % (path, q.get('_sel')))
        if 'bound' in q:
            raise Judge('%s: bound forbidden for REJECT' % path)
        q['_bare'], q['_detailed'] = parse_reason(q['reason'], path)
        codes = q['_bare'] | set(q['_detailed'])
        # 6.1 and 6.2: the evidence set is derived from the codes; MUTABLE_STATIC chooses
        kinds = set(q['evidence'].split(', ')) if ev != 'none' else {'none'}
        fixed = set()
        for c in codes:
            if c != 'MUTABLE_STATIC':
                fixed |= EVIDENCE_OF[c]
        fixed.discard('none')
        if 'MUTABLE_STATIC' in codes:
            ok_sets = [fixed | {'static-write'}, fixed | {'static-read'}]
        else:
            ok_sets = [fixed]
        want = [s if s else {'none'} for s in ok_sets]
        if kinds not in want:
            raise Judge('%s: evidence-mismatch in part %s: %s for %s' % (path, q.get('_sel'), q['evidence'], sorted(codes)))
        needs_witness = kinds & {'monitor', 'static-write', 'shared-vs-copied'}
        if needs_witness and 'witness' not in q:
            raise Judge('%s: witness missing' % path)
        if not needs_witness and 'witness' in q:
            raise Judge('%s: witness forbidden' % path)
    q['_codes'] = q['_bare'] | set(q['_detailed'])


# ---------------------------------------------------------------- javap of the primary class (section 4 and 8)
def javap_methods(classpath, binary_name):
    out = subprocess.run(['javap'] + JFLAGS + ['-p', '-s', '-cp', classpath, binary_name], capture_output=True, text=True)
    if out.returncode != 0:
        raise Judge('javap %s failed: %s' % (binary_name, out.stderr.strip()[:200]))
    methods = []
    lines = out.stdout.split('\n')
    simple = binary_name.rsplit('.', 1)[-1]
    for k, ln in enumerate(lines):
        if k + 1 < len(lines) and lines[k + 1].strip().startswith('descriptor: ('):
            desc = lines[k + 1].strip()[len('descriptor: '):]
            head = ln.strip().rstrip(';')
            head = re.sub(r' throws .*$', '', head)
            if head.startswith('static {}'):
                name = '<clinit>'
            else:
                before = head[:head.index('(')]
                name = before.split()[-1]
                name = re.sub(r'<.*>$', '', name)
                if name == binary_name or name == simple or name.endswith('.' + simple):
                    name = '<init>'
            methods.append((name, desc))
    return methods


def resolve(selector, methods, path, classes_of_file):
    """section 4: `name(desc)`, `name`, `Class#name(desc)`, `Class#name`; names exact, `-*`/`$*` wildcard."""
    cls = None
    sel = selector
    if '#' in sel:
        cls, sel = sel.split('#', 1)
    m = re.match(r'^([^()]+)(\([^()]*\)[^()]+)?$', sel)
    if not m:
        raise Judge('%s: bad selector %s' % (path, selector))
    name, desc = m.group(1), m.group(2)
    if name == '<clinit>':
        raise Judge('%s: <clinit> is not selectable' % path)
    pool = methods if cls is None else classes_of_file(cls)

    def name_matches(n):
        if name.endswith('-*') or name.endswith('$*'):
            pre = name[:-2]
            sep = name[-2]
            return n.startswith(pre) and sep in n[len(pre):] and n[len(pre)] == sep
        return n == name

    cands = [(n, d) for (n, d) in pool if name_matches(n) and (desc is None or d == desc)]
    if len(cands) != 1:
        raise Judge('%s: selector %s matches %d methods' % (path, selector, len(cands)))
    return cands[0]


# ---------------------------------------------------------------- the goldens
def sha256(path):
    h = hashlib.sha256()
    with open(path, 'rb') as f:
        h.update(f.read())
    return h.hexdigest()


def reasons_equal_by_32(part, manifest_reasons, where):
    """fixture-format 3.2, rules 1 to 3, on the manifest's reasons [{code, detail?}]."""
    codes_in_manifest = {r['code'] for r in manifest_reasons}
    if codes_in_manifest != part['_codes']:
        return '%s: manifest codes %s != header codes %s' % (where, sorted(codes_in_manifest), sorted(part['_codes']))
    for code, details in part['_detailed'].items():
        got = {r.get('detail') for r in manifest_reasons if r['code'] == code}
        if got != details:
            return '%s: details of %s: manifest %s, header %s' % (where, code, sorted(map(str, got)), sorted(details))
    return None


def judge_build(root, built, fx, compiler, file_part, parts, loaded, where_prefix):
    """loaded: dict with 'ir', 'manifest', 'evidence', 'funs', 'main' (strings/objects), so that plants can mutate them."""
    problems = []
    rel = os.path.relpath(fx, os.path.join(root, 'tests', 'fixtures'))
    stem = rel.rsplit('.', 1)[0]
    pkg = os.path.basename(os.path.dirname(rel))
    name = os.path.basename(stem)
    src = open(fx, encoding='utf-8').read()
    # section 8: the package line
    pm = re.search(r'^package ([A-Za-z0-9_.]+);?$', src, re.M)
    if not pm or pm.group(1) != pkg:
        problems.append('%s: package is not %s' % (rel, pkg))
    if file_part['feature'] != name:
        problems.append('%s: feature %s is not the stem %s' % (rel, file_part['feature'], name))
    if fx.endswith('.kt'):
        primary = name if re.search(r'^(?:[a-z ]*\b)?(?:class|object)\s+%s\b' % re.escape(name), src, re.M) else name + 'Kt'
    else:
        primary = name
    cp = os.path.join(built, compiler, stem)
    binary = '%s.%s' % (pkg, primary)
    try:
        methods = javap_methods(cp, binary)
    except Judge as e:
        return [str(e)]

    def classes_of_file(c):
        return javap_methods(cp, c if '.' in c else '%s.%s' % (pkg, c))

    judged = []  # (id, part)
    if parts[0].get('_sel') is None:
        problems.append('%s: no method part; the implicit entry is not judged by this tool (the files judged here all have parts)' % rel)
        return problems
    for p in parts:
        try:
            n, d = resolve(p['_sel'], methods, rel, classes_of_file)
        except Judge as e:
            problems.append(str(e))
            continue
        cls = binary
        if '#' in p['_sel']:
            c = p['_sel'].split('#', 1)[0]
            cls = c if '.' in c else '%s.%s' % (pkg, c)
        judged.append(('%s#%s%s' % (cls, n, d), p))
    ids = [i for i, _ in judged]
    if len(set(ids)) != len(ids):
        problems.append('%s: two parts select one method' % rel)

    ir = loaded['ir']
    man = loaded['manifest']
    evd = loaded['evidence']
    funs = loaded['funs']
    main = loaded['main']
    # the manifest's hash of the IR golden, and the same ids
    if man.get('schema') != 'achates-manifest/0.1':
        problems.append('%s %s: manifest schema' % (compiler, rel))
    if man.get('ir_sha256') != loaded['ir_sha256']:
        problems.append('%s %s: ir_sha256 %s is not the IR golden\'s %s' % (compiler, rel, man.get('ir_sha256'), loaded['ir_sha256']))
    ir_ids = [m['id'] for m in ir.get('methods', [])]
    man_ids = [m['id'] for m in man.get('methods', [])]
    if sorted(ir_ids) != sorted(man_ids):
        problems.append('%s %s: manifest ids differ from the IR golden\'s' % (compiler, rel))
    for i in ids:
        if i not in ir_ids:
            problems.append('%s %s: judged %s has no IR record' % (compiler, rel, i))
    by_id = {m['id']: m for m in man.get('methods', [])}
    ir_by_id = {m['id']: m for m in ir.get('methods', [])}
    accepted_any = any(m.get('status') == 'ACCEPTED' for m in man.get('methods', []))
    for i, p in judged:
        e = by_id.get(i)
        where = '%s %s %s' % (compiler, rel, i)
        if e is None:
            problems.append('%s: no manifest entry' % where)
            continue
        want = 'ACCEPTED' if p['verdict'] == 'ACCEPT' else 'REJECTED'
        if e.get('status') != want:
            problems.append('%s: manifest status %s, header %s' % (where, e.get('status'), p['verdict']))
            continue
        if want == 'REJECTED':
            rs = e.get('reasons', [])
            if not rs:
                problems.append('%s: refused with no reason (V-RSN-1)' % where)
            for r in rs:
                if r['code'] in ('UNSUPPORTED_INSN', 'FLOAT', 'UNSUPPORTED_TYPE', 'UNKNOWN_EXTERNAL') and not r.get('detail'):
                    problems.append('%s: %s without detail (V-RSN-3)' % (where, r['code']))
                if r['code'] in ('INVOKEDYNAMIC', 'EXCEPTION_HANDLER', 'MONITOR', 'IRREDUCIBLE_CFG', 'NULL_ELEMENTS', 'IDENTITY',
                                 'MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'UNRESOLVED_DISPATCH') and r.get('detail'):
                    problems.append('%s: %s with a detail (V-RSN-3)' % (where, r['code']))
                lifter = 'refused' in ir_by_id.get(i, {})
                if lifter and 'line' in r and 'at' not in r:
                    problems.append('%s: a lifter reason with a line and no at' % where)
                if not lifter and 'at' in r:
                    problems.append('%s: a checker reason with an at (ownership.md section 7: the checker never sets at)' % where)
            msg = reasons_equal_by_32(p, rs, where)
            if msg:
                problems.append(msg)
        else:
            for w in e.get('assumes', []):
                if not ASSUME_RE.match(w):
                    problems.append('%s: assumes word %r is none of the promise\'s' % (where, w))
            if e.get('reasons'):
                problems.append('%s: accepted with reasons' % where)
            lean = e.get('lean')
            if not lean or ('def %s ' % lean) not in funs:
                problems.append('%s: Lean name %s is not defined in Funs.lean' % (where, lean))
            if ('("%s", _root_.%s.«#call»)' % (i, lean)) not in main:
                problems.append('%s: not in Main.lean\'s registry' % where)
    lifter_lines, checker_lines = [], []
    for e in man.get('methods', []):
        if e.get('status') != 'REJECTED':
            continue
        txt = ''.join('%s%s%s%s; ' % (r['code'], ':' + r['detail'] if r.get('detail') else '', ' at %d' % r['at'] if 'at' in r else '',
                                       ' line %d' % r['line'] if 'line' in r else '') for r in e.get('reasons', [])).rstrip(' ')
        (lifter_lines if 'refused' in ir_by_id.get(e['id'], {}) else checker_lines).append('--   %s: %s' % (e['id'], txt))
    for head, lines in (('-- No model, refused by the lifter (docs/ir-spec.md section 7):', lifter_lines),
                        ('-- No model, rejected by the checker (docs/ownership.md section 7):', checker_lines)):
        if lines:
            block = '\n'.join([head] + lines) + '\n'
            if block not in funs:
                problems.append('%s %s: Funs.lean does not hold the block %r' % (compiler, rel, block[:200]))
        elif head in funs:
            problems.append('%s %s: Funs.lean has the heading %r with nothing under it in the manifest' % (compiler, rel, head))
    for e in man.get('methods', []):
        if e.get('status') == 'ACCEPTED' and ('("%s", _root_.%s.«#call»)' % (e['id'], e.get('lean'))) not in main:
            problems.append('%s %s %s: an accepted entry missing from Main.lean\'s registry' % (compiler, rel, e['id']))
    if main.count('_root_.Bridge.Entry) :=') != 1 or main.count('.«#call»)') != sum(1 for e in man.get('methods', []) if e.get('status') == 'ACCEPTED'):
        problems.append('%s %s: Main.lean\'s registry does not hold exactly the accepted entries' % (compiler, rel))
    # the extracted constants: one Consts.lean definition per (class, field, descriptor) that an accepted record reads, its value
    # the one the class's <clinit> stores (`bipush`/`sipush`/`iconst` then `putstatic`, the only shape in these builds)
    want_consts = {}
    for e in man.get('methods', []):
        if e.get('status') == 'ACCEPTED' and 'extracted_constants' in e.get('assumes', []):
            irm = ir_by_id[e['id']]
            for owner, field, desc in re.findall(r'"k": "static", "class": "([^"]+)", "name": "([^"]+)", "type": "([^"]+)"', json.dumps(irm)):
                want_consts[(owner, field, desc)] = None
    for (owner, field, desc) in list(want_consts):
        cp = os.path.join(built, compiler, stem)
        out = subprocess.run(['javap'] + JFLAGS + ['-c', '-p', '-cp', cp, owner], capture_output=True, text=True).stdout
        clinit = out.split('static {};', 1)[1] if 'static {};' in out else ''
        mm = re.search(r'(bipush|sipush|iconst_m?\d)\s*(-?\d*)\s*\n\s*\d+: putstatic\s+#\d+\s+// Field %s:%s\n' % (re.escape(field), re.escape(desc)), clinit)
        if not mm:
            problems.append('%s %s: no plain store of %s.%s in <clinit> (javap)' % (compiler, rel, owner, field))
            continue
        want_consts[(owner, field, desc)] = int(mm.group(2)) if mm.group(2) else int(mm.group(1).split('_')[1].replace('m1', '-1'))
    got_consts = {}
    for name, val in re.findall(r'^def «#constants»\.f_([0-9a-f_]+) : _root_\.JInt := (-?\d+)#32$', loaded['consts'], re.M):
        o, f, d = [bytes.fromhex(x).decode('utf-8') for x in name.split('_')]
        got_consts[(o, f, d)] = int(val)
    if got_consts != want_consts:
        problems.append('%s %s: Consts.lean defines %s, the accepted records read %s' % (compiler, rel, got_consts, want_consts))
    ir_consts = {(k['class'], k['name'], k['type']): int(k['value']) for k in ir.get('constants', [])}
    if ir_consts != want_consts:
        problems.append('%s %s: the IR\'s constants are %s, the accepted records read %s' % (compiler, rel, ir_consts, want_consts))
    if not accepted_any and 'registry : _root_.List (_root_.String × _root_.Bridge.Entry) :=\n  []' not in main:
        problems.append('%s %s: no accepted method but the registry is not empty' % (compiler, rel))
    # the evidence result (12.1)
    if evd.get('schema') != 'achates-evidence/0.1' or evd.get('fixture') != rel or evd.get('compiler') != compiler:
        problems.append('%s %s: evidence result header' % (compiler, rel))
    ev_ids = [m['id'] for m in evd.get('methods', [])]
    if sorted(ev_ids) != sorted(ids):
        problems.append('%s %s: evidence result judges %s, the header selects %s' % (compiler, rel, sorted(ev_ids), sorted(ids)))
    for m in evd.get('methods', []):
        i = m['id']
        where = '%s %s %s' % (compiler, rel, i)
        p = dict(judged).get(i)
        e = by_id.get(i)
        if p is None or e is None:
            continue
        if m.get('verdict') != p['verdict']:
            problems.append('%s: evidence verdict %s, header %s' % (where, m.get('verdict'), p['verdict']))
        if m.get('manifest') != e.get('status'):
            problems.append('%s: evidence manifest %s, manifest %s' % (where, m.get('manifest'), e.get('status')))
        want_rs = [r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in e.get('reasons', [])]
        if m.get('reasons') != want_rs:
            problems.append('%s: evidence reasons %s, manifest %s' % (where, m.get('reasons'), want_rs))
        kinds = [k for k in ([p['evidence']] if p['evidence'] in ('none', 'diff+monitor') else p['evidence'].split(', '))]
        got = m.get('evidence') or []
        if [g.get('kind') for g in got] != kinds or any(g.get('status') != 'pass' for g in got):
            problems.append('%s: evidence %s, wanted %s, each pass' % (where, got, kinds))
            continue
        wit = p.get('witness')
        for g in got:
            k, det = g['kind'], g.get('detail', '')
            if k in ('none', 'diff+monitor'):
                if 'detail' in g:
                    problems.append('%s: %s with a detail' % (where, k))
                continue
            if k in ('monitor', 'static-write'):
                w = '%s.%s' % (pkg, wit) if wit and '.' not in wit.split('#')[0] else wit
                mm = re.match(r'^witness %s: (\d+) activation\(s\), (.*)$' % re.escape(w or '?'), det)
                if not mm or int(mm.group(1)) < 1:
                    problems.append('%s: %s detail %r does not name the witness %s and an activation' % (where, k, det, w))
                    continue
                if k == 'monitor':
                    cm = re.match(r'^checks \[([0-9, ]+)\]$', mm.group(2))
                    named = {'ALIAS_STORE': {1, 2}, 'ALIAS_RETURN': {3, 1}, 'ALIAS_ARGS': {5}}
                    checks = {int(x) for x in cm.group(1).split(', ')} if cm else set()
                    for code in p['_codes']:
                        if code in named and not checks & named[code]:
                            problems.append('%s: monitor reported %s, none of the checks 6.1 names for %s' % (where, sorted(checks), code))
                elif mm.group(2) != 'static value changed':
                    problems.append('%s: static-write detail %r' % (where, det))
            elif k == 'static-read':
                mm = re.match(r'^SR1 \((a|b)\): getstatic @(\d+) ([\w/$]+)\.([\w$]+):(\S+) \(.*\); SR2: no putstatic$', det)
                if not mm:
                    problems.append('%s: static-read detail %r' % (where, det))
                    continue
                cls_, name_ = i.split('#')[0], i.split('#')[1]
                code_out = subprocess.run(['javap'] + JFLAGS + ['-c', '-p', '-cp', cp, cls_], capture_output=True, text=True).stdout
                sig = re.escape(name_.split('(')[0])
                body = re.split(r'\n  [^ ].*\b%s\(' % sig, code_out, maxsplit=1)
                body = body[1].split('\n\n', 1)[0] if len(body) > 1 else ''
                if ('%s: getstatic' % mm.group(2)) not in body or 'putstatic' in body:
                    problems.append('%s: static-read detail %r, javap of the method disagrees' % (where, det))
                fm = re.search(r'^  (.*) %s;\n    descriptor: %s$' % (re.escape(mm.group(4)), re.escape(mm.group(5))),
                               subprocess.run(['javap'] + JFLAGS + ['-p', '-s', '-cp', cp, mm.group(3).replace('/', '.')], capture_output=True, text=True).stdout, re.M)
                if not fm or (mm.group(1) == 'a' and 'final' in fm.group(1).split() and 'static' in fm.group(1).split()):
                    problems.append('%s: SR1 (a) names %s.%s, which is static final or not declared' % (where, mm.group(3), mm.group(4)))
        if wit:
            for w in [x.split('=', 1)[-1] for x in wit.split(', ')]:
                wc, wn = w.split('#', 1)
                wb = wc if '.' in wc else '%s.%s' % (pkg, wc)
                out = subprocess.run(['javap'] + JFLAGS + ['-p', '-cp', cp, wb], capture_output=True, text=True).stdout
                statics = [ln for ln in out.split('\n') if re.search(r'\bstatic\b.*\b%s\(' % re.escape(wn), ln)]
                if len(statics) != 1:
                    problems.append('%s: witness %s is not one static method of %s (%d)' % (where, w, wb, len(statics)))
    return problems


def load_goldens(root, rel, compiler):
    stem = rel.rsplit('.', 1)[0]
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    ir_path = os.path.join(exp, 'ir', compiler, stem + '.ir.json')
    man_path = os.path.join(exp, 'manifest', compiler, stem + '.manifest.json')
    ev_path = os.path.join(exp, 'evidence', compiler, stem + '.evidence.json')
    lean_dir = os.path.join(exp, 'lean', compiler, stem)
    for p in (ir_path, man_path, ev_path, os.path.join(lean_dir, 'Funs.lean'), os.path.join(lean_dir, 'Main.lean'), os.path.join(lean_dir, 'Consts.lean')):
        if not os.path.isfile(p):
            raise Judge('%s %s: golden %s is missing' % (compiler, rel, os.path.relpath(p, root)))
    return {
        'ir': json.load(open(ir_path)), 'ir_sha256': sha256(ir_path),
        'manifest': json.load(open(man_path)), 'evidence': json.load(open(ev_path)),
        'funs': open(os.path.join(lean_dir, 'Funs.lean'), encoding='utf-8').read(),
        'main': open(os.path.join(lean_dir, 'Main.lean'), encoding='utf-8').read(),
        'consts': open(os.path.join(lean_dir, 'Consts.lean'), encoding='utf-8').read(),
    }


# ---------------------------------------------------------------- plants: each must be caught
def plants(root, built, fixtures):
    """Each plant: (name, fixture, compiler, mutate(header_text, loaded) -> (header_text, loaded)), on M6-F2's seven files."""
    import copy

    def with_manifest(f):
        def m(text, loaded):
            loaded = copy.deepcopy(loaded)
            f(loaded['manifest'])
            return text, loaded
        return m

    def with_evidence(f):
        def m(text, loaded):
            loaded = copy.deepcopy(loaded)
            f(loaded['evidence'])
            return text, loaded
        return m

    def with_loaded(f):
        def m(text, loaded):
            loaded = copy.deepcopy(loaded)
            f(loaded)
            return text, loaded
        return m

    def with_header(f):
        def m(text, loaded):
            t2 = f(text)
            assert t2 != text, 'a header plant that changes nothing'
            return t2, loaded
        return m

    def entry(man, suffix):
        return [e for e in man['methods'] if e['id'].endswith(suffix)][0]

    def p_accept(man):
        e = entry(man, '#getW()[I')
        e['status'] = 'ACCEPTED'

    def p_code(man):
        entry(man, '#setW([I)V')['reasons'] = [{'code': 'ALIAS_RETURN', 'line': 27}]

    def p_extra(man):
        entry(man, '#<init>([I)V')['reasons'].append({'code': 'FLOAT', 'detail': 'F'})

    def p_detail(man):
        entry(man, '#rethrow(Ljava/lang/RuntimeException;)V')['reasons'][0]['detail'] = 'Ljava/lang/Exception;'

    def p_sha(man):
        man['ir_sha256'] = '0' * 64

    def p_checker_at(man):
        entry(man, '#getCells()[I')['reasons'][0]['at'] = 1

    def p_lifter_line(man):
        entry(man, '#rethrow(Ljava/lang/RuntimeException;)V')['reasons'][0]['line'] = 19

    def p_no_reason(man):
        entry(man, '#<init>([I)V')['reasons'] = []

    def p_ev_status(ev):
        ev['methods'][0]['evidence'][0]['status'] = 'fail'

    def p_ev_missing(ev):
        ev['methods'] = [m for m in ev['methods'] if not m['id'].endswith('#setW([I)V')]

    def p_ev_extra(ev):
        ev['methods'].append({'id': 'ownership.OwnExnThrowNonFreshKt#nothing(I)I', 'verdict': 'REJECT', 'manifest': 'REJECTED',
                              'reasons': ['UNSUPPORTED_INSN:athrow'], 'evidence': [{'kind': 'none', 'status': 'pass'}]})

    def p_ev_kind(ev):
        ev['methods'][0]['evidence'] = [{'kind': 'none', 'status': 'pass'}]

    def p_ev_return_checks(ev):
        for m in ev['methods']:
            for g in m['evidence']:
                g['detail'] = g['detail'].replace('checks [1, 3]', 'checks [2]')

    def p_ev_store_checks(ev):
        for m in ev['methods']:
            if m['id'].endswith('#setW([I)V'):
                for g in m['evidence']:
                    g['detail'] = g['detail'].replace('checks [1]', 'checks [3]')

    def p_ev_zero(ev):
        for m in ev['methods']:
            for g in m['evidence']:
                g['detail'] = g['detail'].replace('1 activation(s)', '0 activation(s)')

    def p_ev_witness(ev):
        for m in ev['methods']:
            for g in m['evidence']:
                g['detail'] = g['detail'].replace('OwnKtGetterArrayDriver#run', 'OwnKtGetterArray#getCells')

    def p_ev_reasons(ev):
        ev['methods'][0]['reasons'] = ['UNSUPPORTED_TYPE']

    def p_ev_verdict(ev):
        ev['methods'][0]['verdict'] = 'ACCEPT'

    def p_funs_line(loaded):
        loaded['funs'] = loaded['funs'].replace('ALIAS_RETURN line 26;', 'ALIAS_RETURN line 25;')

    def p_funs_heading(loaded):
        loaded['funs'] = loaded['funs'].replace('rejected by the checker (docs/ownership.md section 7)', 'refused by the lifter (docs/ir-spec.md section 7)')

    def p_funs_lifter(loaded):
        loaded['funs'] = loaded['funs'].replace('UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;;', 'UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;')

    def p_main(loaded):
        loaded['main'] = loaded['main'].replace(':=\n  []', ':=\n  [ ("ownership.OwnKtGetterArray#getCells()[I", _root_.ownership.OwnKtGetterArray.getCells.«#call»)\n  ]')

    def p_consts(loaded):
        loaded['consts'] += 'def «#constants».f_6f776e657273686970_77_5b49 : _root_.JInt := 1#32\n'

    def p_hdr_reason(text):
        return text.replace('// reason: ALIAS_STORE\n', '// reason: ALIAS_RETURN\n', 1)

    def p_hdr_evidence(text):
        return text.replace('// evidence: monitor\n', '// evidence: none\n', 1)

    def p_hdr_selector(text):
        return text.replace('// method: <init>([I)V\n', '// method: <init>(I)V\n', 1)

    def p_hdr_witness(text):
        return text.replace('// witness: OwnKtCtorPropParamDriver#run\n', '// witness: OwnKtCtorPropParamDriver#go\n', 1)

    def p_hdr_detail(text):
        return text.replace('// reason: UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;\n', '// reason: UNSUPPORTED_TYPE:Ljava/lang/Throwable;\n', 1)

    def p_hdr_accept(text):
        return text.replace('// verdict: REJECT\n', '// verdict: ACCEPT\n', 1)

    def p_hdr_bare_code(text):
        return text.replace('// reason: UNSUPPORTED_TYPE:Ljava/lang/RuntimeException;\n', '// reason: UNKNOWN_EXTERNAL\n', 1)

    def p_hdr_two_parts(text):
        return text.replace('// method: setW([I)V\n', '// method: getW()[I\n', 1)

    K, J = 'kotlinc', 'javac'
    VK, VJ = 'kotlin/ownership/OwnKtVarProperty.kt', 'java/ownership/OwnKtVarProperty.java'
    CK, CJ = 'kotlin/ownership/OwnKtCtorPropParam.kt', 'java/ownership/OwnKtCtorPropParam.java'
    GK, GJ = 'kotlin/ownership/OwnKtGetterArray.kt', 'java/ownership/OwnKtGetterArray.java'
    EK = 'kotlin/ownership/OwnExnThrowNonFresh.kt'
    return [
        ('a getter marked ACCEPTED in the manifest (getW)', VK, K, with_manifest(p_accept)),
        ('setW\'s ALIAS_STORE turned into ALIAS_RETURN in the manifest', VJ, J, with_manifest(p_code)),
        ('an unlisted code added to the manifest (<init> FLOAT:F)', CK, K, with_manifest(p_extra)),
        ('the listed detail of rethrow changed in the manifest (Exception)', EK, K, with_manifest(p_detail)),
        ('ir_sha256 not the IR golden\'s', GJ, 'ecj', with_manifest(p_sha)),
        ('an `at` on a checker reason (getCells)', GK, K, with_manifest(p_checker_at)),
        ('a line on a lifter reason with no `at` (rethrow)', EK, K, with_manifest(p_lifter_line)),
        ('a REJECTED entry with no reason (<init>)', CJ, 'ecj', with_manifest(p_no_reason)),
        ('an evidence status fail', CJ, J, with_evidence(p_ev_status)),
        ('a judged method missing from the evidence result (setW)', VK, K, with_evidence(p_ev_missing)),
        ('an unselected method in the evidence result', EK, K, with_evidence(p_ev_extra)),
        ('an evidence kind that is not the header\'s (none for monitor)', GJ, J, with_evidence(p_ev_kind)),
        ('a monitor that reported only check 2 for ALIAS_RETURN', GK, K, with_evidence(p_ev_return_checks)),
        ('a monitor that reported only check 3 for ALIAS_STORE (setW)', VJ, 'ecj', with_evidence(p_ev_store_checks)),
        ('a monitor with 0 activations (<init>)', CK, K, with_evidence(p_ev_zero)),
        ('a monitor detail naming another method as the witness', GJ, 'ecj', with_evidence(p_ev_witness)),
        ('evidence reasons that are not the manifest\'s', EK, K, with_evidence(p_ev_reasons)),
        ('an evidence verdict that is not the header\'s', CK, K, with_evidence(p_ev_verdict)),
        ('a checker line changed in Funs.lean\'s comment (getW 25)', VK, K, with_loaded(p_funs_line)),
        ('the checker\'s comment block under the lifter\'s heading in Funs.lean', GK, K, with_loaded(p_funs_heading)),
        ('the lifter\'s comment line respelled in Funs.lean (rethrow)', EK, K, with_loaded(p_funs_lifter)),
        ('a registry entry for a rejected method in Main.lean', GJ, J, with_loaded(p_main)),
        ('an extracted constant in Consts.lean that no accepted record reads', VJ, J, with_loaded(p_consts)),
        ('setW\'s reason ALIAS_STORE written ALIAS_RETURN in the header', VK, K, with_header(p_hdr_reason)),
        ('evidence none for ALIAS_STORE in the header', CJ, J, with_header(p_hdr_evidence)),
        ('a selector that names no method (<init>(I)V)', CK, K, with_header(p_hdr_selector)),
        ('a witness that names no static method (OwnKtCtorPropParamDriver#go)', CJ, 'ecj', with_header(p_hdr_witness)),
        ('a listed detail the manifest lacks (Throwable)', EK, K, with_header(p_hdr_detail)),
        ('ACCEPT with a reason in the header', GK, K, with_header(p_hdr_accept)),
        ('a code the manifest does not have, in the header (UNKNOWN_EXTERNAL)', EK, K, with_header(p_hdr_bare_code)),
        ('two parts that select one method (getW twice)', VJ, J, with_header(p_hdr_two_parts)),
    ]


def run_one(root, built, fx, compiler, text, loaded):
    rel = os.path.relpath(fx, os.path.join(root, 'tests', 'fixtures'))
    file_part, parts = parse_header(text, rel)
    if compiler not in file_part['_compilers']:
        raise Judge('%s: compiler %s is not in the header' % (rel, compiler))
    return judge_build(root, built, fx, compiler, file_part, parts, loaded, '')


def main():
    args = sys.argv[1:]
    if not args:
        print(__doc__)
        return 2
    root = os.path.abspath(args.pop(0))
    built = os.path.join(root, 'build', 'fixtures')
    plant = False
    fixtures = []
    while args:
        a = args.pop(0)
        if a == '--built':
            built = os.path.abspath(args.pop(0))
        elif a == '--plant':
            plant = True
        else:
            fixtures.append(a)
    total_builds = 0
    total_judged = 0
    for f in fixtures:
        fx = os.path.join(root, f)
        rel = os.path.relpath(fx, os.path.join(root, 'tests', 'fixtures'))
        try:
            text = open(fx, encoding='utf-8').read()
            file_part, parts = parse_header(text, rel)
        except Judge as e:
            fail(str(e))
            continue
        if file_part['milestone'] != 'M6':
            fail('%s: milestone %s, M6-F2 writes M6' % (rel, file_part['milestone']))
        for c in file_part['_compilers']:
            try:
                loaded = load_goldens(root, rel, c)
                problems = judge_build(root, built, fx, c, file_part, parts, loaded, '')
            except Judge as e:
                problems = [str(e)]
            total_builds += 1
            if problems:
                for p in problems:
                    fail(p)
            else:
                total_judged += len(parts)
                ok('%s %s' % (c, rel))
    if not fails:
        print('ok   the manifest, evidence and Lean goldens of %d builds against their headers: %d judged methods' % (total_builds, total_judged))
    if plant:
        caught = 0
        for name, stem, c, mutate in plants(root, built, fixtures):
            fx = os.path.join(root, 'tests', 'fixtures', stem)
            text = open(fx, encoding='utf-8').read()
            try:
                loaded = load_goldens(root, stem, c)
                text2, loaded2 = mutate(text, loaded)
                problems = run_one(root, built, fx, c, text2, loaded2)
            except Judge as e:
                problems = [str(e)]
            if problems:
                caught += 1
                print('ok   plant caught: %s (%s)' % (name, problems[0][:160]))
            else:
                fail('plant NOT caught: %s' % name)
        print('ok   %d plants reported' % caught)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
