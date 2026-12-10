#!/usr/bin/env python3
"""headers1b.py <root> [--built <dir>] [--plant] <fixture>...

The reviewer's judge of M6-F1b's goldens (review/M6-F1's headers6.py, carried over: descriptor selectors with a
return type, the implicit entry of section 4, promise v4's `closed_world` and `in_range` words, a checker reason with
`line` and no `at` (docs/ownership.md section 7), a result's evidence `detail`, and plants on M6-F1b's files) against the headers, written from docs/fixture-format.md (sections 2 to 4, 6.1, 6.2,
8, 12.1) and docs/ir-spec.md section 7, and not from the tool. For each fixture and each compiler of its header:
  * the header is parsed by the format's own rules (file part, method parts, required fields, the verdict's fields, the
    reason grammar of 3.2, the covers grammar of 3.3, the package rule of section 8);
  * each `method:` selector is resolved against `javap -p -s` of the primary class (exactly one method, as section 4 says);
  * the manifest golden's entry of each judged method has the header's verdict (ACCEPT = ACCEPTED, REJECT = REJECTED) and,
    for a REJECT, its reasons compare by 3.2's four rules; for an ACCEPT its `assumes` words are the promise's and its
    Lean name is defined in Funs.lean and registered in Main.lean;
  * the evidence golden lists exactly the judged methods, each with the header's verdict, the manifest's status, the
    manifest's reasons as `CODE[:detail]` strings in the manifest's order, and one evidence kind, the header's, `pass`;
  * the manifest's `ir_sha256` is the SHA-256 of the IR golden, and the manifest's ids are the IR golden's;
  * a package with no accepted method has an empty registry and names each refused judged method in Funs.lean.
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

# docs/fixture-format.md 6.1: code -> evidence kind(s)
EVIDENCE_OF = {
    'ALIAS_STORE': {'monitor'}, 'ALIAS_RETURN': {'monitor'}, 'ALIAS_ARGS': {'monitor'},
    'MUTABLE_STATIC': {'static-write', 'static-read'}, 'STATIC_ARRAY_WRITE': {'static-write'},
    'IDENTITY': {'shared-vs-copied'},
    'FLOAT': {'none'}, 'INVOKEDYNAMIC': {'none'}, 'UNSUPPORTED_INSN': {'none'}, 'IRREDUCIBLE_CFG': {'none'},
    'EXCEPTION_HANDLER': {'none'}, 'NULL_ELEMENTS': {'none'}, 'MONITOR': {'none'}, 'UNSUPPORTED_TYPE': {'none'},
    'UNKNOWN_EXTERNAL': {'none'}, 'CLINIT_SIDE_EFFECT': {'none'}, 'VERIFIER_CHOICE': {'none'},
    'UNRESOLVED_DISPATCH': {'none'}, 'AMBIGUOUS_PATH': {'none'}, 'NULLABLE_FIELD': {'none'},
    'OBJECT_METHOD': {'none'},  # 6.1's row since M6-T3a-f2: a cautious rule, evidence none
    'CTOR_EARLY_STORE': {'none'},  # 6.1's row since M12-T10a: a cautious rule, evidence none
    'FIXPOINT_BLOCK': {'none'},  # 6.1's row since C2-T1w: a cautious rule, evidence none
}
KEYS = {'source', 'feature', 'compilers', 'milestone', 'verdict', 'reason', 'evidence', 'witness', 'covers', 'bound', 'method'}
FILE_ONLY = {'source', 'feature', 'compilers'}
COMPILERS = {'javac', 'ecj', 'kotlinc', 'assembler'}
# docs/promise/assumptions.md section 4: the words a manifest may list (the ones M6-F1's entries can carry)
ASSUME_RE = re.compile(r'^(clinit_ok|no_stack_overflow|no_oom|extracted_constants|closed_world|in_range\([A-Za-z_][A-Za-z0-9_]*\)|nonnull\([A-Za-z_][A-Za-z0-9_]*\)|'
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
JAVAP = ['javap', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-J-XX:ActiveProcessorCount=1']
_JAVAP = {}


def _javap_build(classpath):
    """one `javap -p -v` over every class file of a build: {binary: [(name, desc, flags line)]}."""
    if classpath in _JAVAP:
        return _JAVAP[classpath]
    binaries = sorted(os.path.relpath(os.path.join(dp, f), classpath)[:-6].replace(os.sep, '.')
                      for dp, _, fs in os.walk(classpath) for f in fs if f.endswith('.class'))
    out = subprocess.run(JAVAP + ['-p', '-v', '-cp', classpath] + binaries, capture_output=True, text=True)
    if out.returncode != 0 or not binaries:
        raise Judge('javap -v in %s failed: %s' % (classpath, out.stderr.strip()[:200]))
    chunks, cur = [], None
    for ln in out.stdout.split('\n'):
        if ln.startswith('Classfile '):
            cur = []
            chunks.append(cur)
        if cur is not None:
            cur.append(ln)
    if len(chunks) != len(binaries):
        raise Judge('javap -v in %s: %d classes, %d outputs' % (classpath, len(binaries), len(chunks)))
    res = {}
    for binary_name, lines in zip(binaries, chunks):
        if not lines[0].endswith('/' + binary_name.replace('.', '/') + '.class'):
            raise Judge('javap -v output out of order at %s' % binary_name)
        simple = binary_name.rsplit('.', 1)[-1]
        ms = []
        for k, ln in enumerate(lines):
            if ln.startswith('  ') and not ln.startswith('   ') and k + 2 < len(lines) and lines[k + 1].strip().startswith('descriptor: (') \
                    and lines[k + 2].strip().startswith('flags:'):
                head = re.sub(r' throws .*$', '', ln.strip().rstrip(';'))
                d = lines[k + 1].strip()[len('descriptor: '):]
                if head.startswith('static {}'):
                    n = '<clinit>'
                else:
                    n = re.sub(r'<.*>$', '', head[:head.index('(')].split()[-1])
                    if n == binary_name or n == simple or n.endswith('.' + simple):
                        n = '<init>'
                ms.append((n, d, lines[k + 2]))
        res[binary_name] = ms
    _JAVAP[classpath] = res
    return res


def javap_methods(classpath, binary_name):
    ms = _javap_build(classpath).get(binary_name)
    if ms is None:
        raise Judge('javap %s: no such class in %s' % (binary_name, classpath))
    return [(n, d) for n, d, _ in ms]


def javap_flags(classpath, binary_name):
    """(name, desc, flags) of each method, from `javap -p -v`."""
    javap_methods(classpath, binary_name)
    return _javap_build(classpath)[binary_name]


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
        # section 4, "No method part": every method of the primary class but <init>, <clinit>, synthetic or bridge methods,
        # a method that a witness names, and the input hook `static C gen(int)` of the primary class C
        witnessed = {w.strip() for w in parts[0].get('witness', '').split(',') if w.strip()}
        for (n, d, flags) in javap_flags(cp, binary):
            if n in ('<init>', '<clinit>') or 'ACC_SYNTHETIC' in flags or 'ACC_BRIDGE' in flags:
                continue
            if '%s#%s' % (primary, n) in witnessed or '%s#%s%s' % (primary, n, d) in witnessed:
                continue
            if n == 'gen' and d == '(I)L%s/%s;' % (pkg, primary) and 'ACC_STATIC' in flags:
                continue
            judged.append(('%s#%s%s' % (binary, n, d), parts[0]))
        loaded['_implicit'] = len(judged)
        if not judged:
            problems.append('%s: the implicit entry covers no method' % rel)
        parts = [p for _, p in judged]
    for p in (parts if parts[0].get('_sel') is not None else []):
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
            msg = reasons_equal_by_32(p, rs, where)
            if msg:
                problems.append(msg)
            if not accepted_any:
                # the package of a refused-only document: Funs.lean names the method with its reasons
                if ('  %s:' % i) not in funs:
                    problems.append('%s: Funs.lean does not name the refused method' % where)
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
        kinds = [{'kind': k, 'status': 'pass'} for k in ([p['evidence']] if p['evidence'] in ('none', 'diff+monitor') else p['evidence'].split(', '))]
        got_kinds = [{k: v for k, v in x.items() if k != 'detail'} for x in m.get('evidence', [])]
        if any(not isinstance(x.get('detail', ''), str) for x in m.get('evidence', [])):
            problems.append('%s: an evidence detail that is no string' % where)
        if got_kinds != kinds:
            problems.append('%s: evidence %s, wanted %s' % (where, m.get('evidence'), kinds))
    return problems


def load_goldens(root, rel, compiler):
    stem = rel.rsplit('.', 1)[0]
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    ir_path = os.path.join(exp, 'ir', compiler, stem + '.ir.json')
    man_path = os.path.join(exp, 'manifest', compiler, stem + '.manifest.json')
    ev_path = os.path.join(exp, 'evidence', compiler, stem + '.evidence.json')
    lean_dir = os.path.join(exp, 'lean', compiler, stem)
    for p in (ir_path, man_path, ev_path, os.path.join(lean_dir, 'Funs.lean'), os.path.join(lean_dir, 'Main.lean')):
        if not os.path.isfile(p):
            raise Judge('%s %s: golden %s is missing' % (compiler, rel, os.path.relpath(p, root)))
    return {
        'ir': json.load(open(ir_path)), 'ir_sha256': sha256(ir_path),
        'manifest': json.load(open(man_path)), 'evidence': json.load(open(ev_path)),
        'funs': open(os.path.join(lean_dir, 'Funs.lean'), encoding='utf-8').read(),
        'main': open(os.path.join(lean_dir, 'Main.lean'), encoding='utf-8').read(),
    }


# ---------------------------------------------------------------- plants: each must be caught
def plants(root, built, fixtures):
    """Each plant: (name, fixture stem, compiler, mutate(header_text, loaded) -> (header_text, loaded))."""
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

    def with_header(f):
        def m(text, loaded):
            return f(text), loaded
        return m

    def entry(man, suffix):
        return [e for e in man['methods'] if e['id'].endswith(suffix)][0]

    def p_flip(man):
        entry(man, '#addU-feOb9K0(II)I')['status'] = 'REJECTED'

    def p_drop(man):
        e = entry(man, '#safeBoxed([I)Ljava/lang/Integer;')
        e['reasons'] = e['reasons'][:1]

    def p_extra(man):
        entry(man, 'Pt#toString()Ljava/lang/String;')['reasons'].append({'code': 'FLOAT', 'detail': 'F'})

    def p_detail(man):
        for r in entry(man, '#boxed-ExVfyTY(Lkotlin/UInt;)Lkotlin/UInt;')['reasons']:
            if r['code'] == 'UNSUPPORTED_TYPE':
                r['detail'] = 'Lkotlin/ULong;'

    def p_sha(man):
        man['ir_sha256'] = '0' * 64

    def p_assume(man):
        [e for e in man['methods'] if e.get('status') == 'ACCEPTED'][0]['assumes'].append('no_jit')

    def p_lean(man):
        e = entry(man, '$Companion#twice(I)I')
        e['lean'] = e['lean'] + 'X'

    def p_ambig(man):
        e = entry(man, 'Seg#copy$default(Lspec/Seg;Lspec/Pt;Lspec/Pt;ILjava/lang/Object;)Lspec/Seg;')
        e['reasons'] = [r for r in e['reasons'] if r['code'] != 'AMBIGUOUS_PATH']

    def p_closure(man):
        e = entry(man, '#replaceA(Ltricky/Seg;Ltricky/Pt;)Ltricky/Seg;')
        e['reasons'].append({'code': 'UNKNOWN_EXTERNAL', 'detail': 'tricky.Seg#copy$default(Ltricky/Seg;Ltricky/Pt;Ltricky/Pt;ILjava/lang/Object;)Ltricky/Seg;', 'line': 1})

    def p_ev_status(ev):
        ev['methods'][0]['evidence'][0]['status'] = 'fail'

    def p_ev_missing(ev):
        ev['methods'] = ev['methods'][1:]

    def p_ev_extra(ev):
        ev['methods'].append({'id': 'tricky.KtSafeCallKt#gen(I)Ltricky/Cell;', 'verdict': 'ACCEPT', 'manifest': 'ACCEPTED', 'reasons': [],
                              'evidence': [{'kind': 'diff+monitor', 'status': 'pass'}]})

    def p_ev_kind(ev):
        ev['methods'][0]['evidence'] = [{'kind': 'monitor', 'status': 'pass'}]

    def p_hdr_reason_on_accept(text):
        return text.replace('// method: addU-*(II)I\n', '// method: addU-*(II)I\n// reason: FLOAT\n', 1)

    def p_hdr_evidence(text):
        return text.replace('// evidence: none\n', '// evidence: monitor\n', 1)

    def p_hdr_code(text):
        return text.replace('// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;, UNKNOWN_EXTERNAL:java.lang.Integer#valueOf(I)Ljava/lang/Integer;\n',
                            '// reason: UNSUPPORTED_TYPE:Ljava/lang/Integer;\n', 1)

    def p_hdr_selector(text):
        return text.replace('// method: addU-*(II)I\n', '// method: addV-*(II)I\n', 1)

    return [
        ('a verdict flipped in the manifest (addU REJECTED)', 'kotlin/tricky/KtUnsignedAdd.kt', 'kotlinc', with_manifest(p_flip)),
        ('a reason dropped from the manifest (safeBoxed keeps UNSUPPORTED_TYPE)', 'kotlin/tricky/KtSafeCall.kt', 'kotlinc', with_manifest(p_drop)),
        ('an unlisted code added to the manifest (Pt.toString FLOAT:F)', 'kotlin/spec/KtDataClass.kt', 'kotlinc', with_manifest(p_extra)),
        ('a listed detail changed in the manifest (boxed UNSUPPORTED_TYPE:Lkotlin/ULong;)', 'kotlin/spec/KtUnsignedTypes.kt', 'kotlinc', with_manifest(p_detail)),
        ('ir_sha256 not the IR golden\'s', 'java/spec/ObjSealedParam.java', 'ecj', with_manifest(p_sha)),
        ('an assumes word outside the promise (no_jit)', 'java/spec/ObjInstanceofSealed.java', 'javac', with_manifest(p_assume)),
        ('a Lean name that Funs.lean does not define', 'kotlin/tricky/KtCompanion.kt', 'kotlinc', with_manifest(p_lean)),
        ('Seg.copy$default without AMBIGUOUS_PATH (the first post-evidence header change)', 'kotlin/spec/KtDataClass.kt', 'kotlinc', with_manifest(p_ambig)),
        ('a closure UNKNOWN_EXTERNAL beside NULL_ELEMENTS (replaceA, the second change)', 'kotlin/tricky/KtDataCopy.kt', 'kotlinc', with_manifest(p_closure)),
        ('an evidence status fail', 'kotlin/tricky/KtElvis.kt', 'kotlinc', with_evidence(p_ev_status)),
        ('a method of the implicit entry missing from the evidence result', 'java/spec/JdkUnsignedInt.java', 'javac', with_evidence(p_ev_missing)),
        ('an unselected method in the evidence result (the gen hook)', 'kotlin/tricky/KtSafeCall.kt', 'kotlinc', with_evidence(p_ev_extra)),
        ('an evidence kind that is not the header\'s (monitor for diff+monitor)', 'kotlin/tricky/KtUnsignedMul.kt', 'kotlinc', with_evidence(p_ev_kind)),
        ('a reason line in an ACCEPT part', 'kotlin/tricky/KtUnsignedAdd.kt', 'kotlinc', with_header(p_hdr_reason_on_accept)),
        ('evidence monitor for codes of kind none', 'kotlin/tricky/KtCompanion.kt', 'kotlinc', with_header(p_hdr_evidence)),
        ('a code the manifest has, dropped from the header (safeBoxed)', 'kotlin/tricky/KtSafeCall.kt', 'kotlinc', with_header(p_hdr_code)),
        ('a selector that names no method (addV-*)', 'kotlin/tricky/KtUnsignedAdd.kt', 'kotlinc', with_header(p_hdr_selector)),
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
            fail('%s: milestone %s, M6-F1b writes M6' % (rel, file_part['milestone']))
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
                total_judged += len(parts) if parts[0].get('_sel') is not None else loaded.get('_implicit', 0)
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
