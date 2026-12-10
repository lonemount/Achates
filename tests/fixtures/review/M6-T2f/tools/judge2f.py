#!/usr/bin/env python3
"""Reviewer tool for M6-T2f, round 1 (docs/reviews/M6-T2f.md). Usage:
  judge2f.py verdicts <tag> <ir.json> [<manifest.json>]
      one line per method: <tag> <status> <id> u=<param flags>/<return flag> ext=[...] callees=[...] rs=[...]. With a manifest, its
      status, externals, callees and reasons (offsets and lines left out); without one, the IR's LIFTED/REFUSED, the call targets of a
      lifted body as callees and the refused record's reasons.
  judge2f.py inputs <ir.json> <manifest.json> <out.tsv> [<id prefix>]
      one line per input of every accepted method but a constructor (and, with a prefix, only those whose id starts with it):
      <id> TAB <achates-value/0.1 args>. The edge values are the narrow boundaries KU2 and 10g read (127, 128, 255, 256, 32767, 32768,
      65535 and their negatives), every combination of them for the method's parameters; review2f.F is built by jvm-run's no-argument
      constructor from its field values.
  judge2f.py lean <Funs.lean> <ir.json> <manifest.json>
      every call of a K row in an accepted method is one call of its model (docs/naming.md's M6 table); a B/S row's result is read at
      once with Java.ofByte/ofShort (KU2, 10g: "B/S call results have their ordinary boundary-to-I reading"; ownership 5.3: "B/S
      boundary, read as I"), an I/J row's and a dropped result with nothing. M6-F1b reviewer step: the binding is docs/naming.md's
      "Calls (M4)" case 2 (and "Control flow (M2)"'s `assign x (call ...)` row): `let bN ← <model> args` and on the next line
      `let x := _root_.Java.ofByte bN` (ofShort), x the IR's own local of the statement, bN the method's counter of "The numbers of
      the temporaries" (from 1 in the IR's text order over all the method's functions, a spelling a parameter or local has skipped);
      an I/J row's `let x ← ...` and a dropped one's `let _ ← ...`. Each Lean function is paired with its method by its name (the
      quotes and a loop's, outline's or join's component left out); every K line of a method's functions against its IR statements
      as a multiset of (model, binder, converted local, conversion).
"""
import collections, itertools, json, re, sys

I = [0, 1, -1, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769, 65535, 65536, 2147483647, -2147483648]
SC = {'I': I, 'J': ['0', '1', '-1', '255', '4294967295', '9223372036854775807', '-9223372036854775808'],
      'B': [0, 1, -1, 127, -128], 'S': [0, 1, -1, 127, -128, 255, 32767, -32768], 'C': [0, 1, 127, 128, 255, 32768, 65535],
      'Z': [False, True], '[B': [[0], [-1], [127], [-128, 5]], '[S': [[0], [-1], [32767], [-32768], [255, 1]],
      '[C': [[0], [65535], [32768]]}
OBJ = {'review2f.F': [{'b': b, 'c': c, 's': s} for b, c, s in [(0, 0, 0), (-1, 65535, -1), (127, 128, 32767), (-128, 32768, -32768)]]}
MODELS = {'kotlin.UInt#constructor-impl(I)I': ('uintConstructor', None), 'kotlin.ULong#constructor-impl(J)J': ('ulongConstructor', None),
          'kotlin.UByte#constructor-impl(B)B': ('ubyteConstructor', 'ofByte'),
          'kotlin.UShort#constructor-impl(S)S': ('ushortConstructor', 'ofShort'),
          'kotlin.jvm.internal.Intrinsics#compare(II)I': ('compare_i', None), 'kotlin.UnsignedKt#uintCompare(II)I': ('uintCompare', None),
          'kotlin.UnsignedKt#ulongCompare(JJ)I': ('ulongCompare', None)}


def utf8(ids):
    return sorted(set(ids), key=lambda s: s.encode('utf-8'))


def calls(node, out):
    if isinstance(node, dict):
        if node.get('k') == 'call':
            out.append(node['target'])
        for v in node.values():
            calls(v, out)
    elif isinstance(node, list):
        for v in node:
            calls(v, out)
    return out


def verdicts(tag, ipath, mpath=None):
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']} if mpath else None
    for x in d['methods']:
        fl = ''.join('1' if p['unsigned'] else '0' for p in x.get('params', [])) + '/' + \
            ('1' if x.get('ret', {}).get('unsigned') else '0') if 'params' in x else '-'
        if man is not None:
            e = man[x['id']]
            status, ext, cal, reasons = e['status'], e.get('externals', []), e.get('callees', []), e.get('reasons', [])
        else:
            status = 'REFUSED' if 'refused' in x else 'LIFTED'
            ext, cal = [], utf8(calls(x.get('body', []), []) + calls(x.get('outlines', []), []))
            reasons = x.get('refused', [])
        # the reasons' at offsets and lines are left out
        rs = ','.join(r['code'] + (':' + r['detail'] if r.get('detail') else '') for r in reasons)
        print('%s %s %s u=%s ext=[%s] callees=[%s] rs=[%s]' % (tag, status, x['id'], fl, ' '.join(ext), ' '.join(cal), rs))
    return 0


def accepted(ipath, mpath):
    d = json.load(open(ipath, encoding='utf-8'))
    man = {e['id']: e for e in json.load(open(mpath, encoding='utf-8'))['methods']}
    return [m for m in d['methods'] if man[m['id']]['status'] == 'ACCEPTED']


def vals(t):
    if t.startswith('L'):
        return OBJ[t[1:-1].replace('/', '.')]
    return SC[t]


def inputs(ipath, mpath, opath, prefix=''):
    with open(opath, 'w', encoding='utf-8') as out:
        for m in accepted(ipath, mpath):
            if '#<init>' in m['id'] or not m['id'].startswith(prefix):
                continue
            for c in itertools.product(*[vals(p['type']) for p in m['params']]):
                out.write(m['id'] + '\t' + json.dumps({'v': 'achates-value/0.1', 'args': list(c)}, separators=(',', ':')) + '\n')
    return 0


def stmts(node, out):
    """The call statements in the IR's text order: (local or None, target); a call is only a statement (naming, "Control flow")."""
    if isinstance(node, dict):
        if node.get('k') == 'switch':
            out.append(('switch', None))  # its default is numbered before its cases: not read here, and none is expected
        if node.get('k') == 'assign' and isinstance(node.get('value'), dict) and node['value'].get('k') == 'call':
            out.append((node['local'], node['value']['target']))
            return out
        if node.get('k') == 'call':
            out.append((None, node['target']))
            return out
        for v in node.values():
            stmts(v, out)
    elif isinstance(node, list):
        for v in node:
            stmts(v, out)
    return out


PLAIN = re.compile(r'^[A-Za-z_][A-Za-z0-9_]*$')


def fnkey(lean_name):
    """A Lean function's method key: the quotes left out, then a trailing loop<id>, outline<id> or join<n> component."""
    k = re.sub(r'[«»]', '', lean_name)
    while re.search(r'\.(loop|outline|join)\d+$', k):
        k = re.sub(r'\.(loop|outline|join)\d+$', '', k)
    return k


def lean(fpath, ipath, mpath):
    ms = accepted(ipath, mpath)
    want = sum(1 for m in ms for t in calls(m.get('body', []), []) + calls(m.get('outlines', []), []) if t in MODELS)
    # a statement's source line is a comment after it (-- line N), not part of the text compared
    lines = [re.sub(r'\s+-- line \d+$', '', x) for x in open(fpath, encoding='utf-8').read().split('\n')]
    bad, got = [], 0
    # what the text wants of each method with a K call: a multiset of (model, binder, converted local, conversion)
    keys = {}
    for m in ms:
        keys.setdefault(m['id'][:m['id'].index('(')].replace('#', '.'), []).append(m)
    wants = {}
    for m in ms:
        st = stmts(m.get('body', []), []) + stmts(m.get('outlines', []), [])
        if not any(t in MODELS for _, t in st):
            continue
        variables = {p['name'] for p in m.get('params', [])} | {x['name'] for x in m.get('locals', [])}
        n, w = 0, collections.Counter()
        for x, t in st:
            if x == 'switch':
                bad.append('%s: a switch, whose numbering this judge does not read' % m['id'])
                continue
            ret = t[t.index(')') + 1:]
            if t not in MODELS:
                if x is not None and ret in ('Z', 'B', 'S', 'C'):
                    bad.append('%s: %s\'s narrow result takes a bN this judge does not read' % (m['id'], t))
                continue
            model, conv = MODELS[t]
            if x is not None and not PLAIN.match(x):
                bad.append('%s: local %r has no plain spelling, which this judge does not read' % (m['id'], x))
            if x is None:
                w[(model, '_', None, None)] += 1
            elif conv:
                n += 1
                while 'b%d' % n in variables:
                    n += 1
                w[(model, 'b%d' % n, x, conv)] += 1
            else:
                w[(model, x, None, None)] += 1
        k = m['id'][:m['id'].index('(')].replace('#', '.')
        if len(keys[k]) != 1:
            bad.append('%s: %d accepted methods share the Lean name %s: not paired' % (m['id'], len(keys[k]), k))
        wants[k] = (m['id'], w)
    found, where, fn = {}, {}, None
    for k, line in enumerate(lines):
        md = re.match(r'^\s*def ((?:«[^»]*»|[^\s«])+)', line)
        if md:
            fn = fnkey(md.group(1))
            continue
        for target, (model, conv) in MODELS.items():
            mt = re.match(r'^(\s*)let (\S+) ← _root_\.Jdk\.Kotlin\.' + re.escape(model) + r' ', line)
            if not mt:
                continue
            got += 1
            nxt = lines[k + 1] if k + 1 < len(lines) else ''
            v = mt.group(2)
            mc = re.match(r'^\s*let (\S+) := _root_\.Java\.(of\w+) (\S+)$', nxt)
            if mc and mc.group(3) == v:
                t = (model, v, mc.group(1), mc.group(2))
            else:
                t = (model, v, None, None)
                if re.match(r'^\s*let %s := _root_\.Java\.of' % re.escape(v), nxt):
                    t = (model, v, v, 'in place')
            found.setdefault(fn, collections.Counter())[t] += 1
            where.setdefault((fn, t), []).append('line %d: %r then %r' % (k + 1, line.strip(), nxt.strip()))
    for fk in sorted(set(found) | set(wants), key=str):
        mid, w = wants.get(fk, (fk, collections.Counter()))
        f = found.get(fk, collections.Counter())
        if fk not in wants:
            bad.append('function %s: K calls in a function paired with no accepted method: %s' % (fk, sorted(f)))
            continue
        for t in sorted(w - f, key=str):
            model, b, x, conv = t
            if conv:
                text = 'let %s ← _root_.Jdk.Kotlin.%s …, then let %s := _root_.Java.%s %s' % (b, model, x, conv, b)
            else:
                text = 'let %s ← _root_.Jdk.Kotlin.%s …, then no conversion' % (b, model)
            bad.append('%s: %s\'s result %s is not read as the text says (%s)' % (mid, model, x if x else b, text))
        for t in sorted(f - w, key=str):
            bad.append('%s: a K line the text does not give: %s' % (mid, '; '.join(where[(fk, t)])))
    if got != want:
        bad.append('%d model calls in Funs.lean, %d K calls in the accepted methods\' IR' % (got, want))
    for b in bad:
        print('DIFF ' + b)
    print('lean: %d K calls, each one call of its model; B/S results bound as bN and read with ofByte/ofShort into the IR\'s local at '
          'once, I/J and dropped ones not: %d difference(s)' % (got, len(bad)))
    return 1 if bad else 0

if __name__ == '__main__':
    cmd, args = sys.argv[1], sys.argv[2:]
    sys.exit({'verdicts': verdicts, 'inputs': inputs, 'lean': lean}[cmd](*args))
