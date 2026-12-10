"""The deep part of the M4-F4 review over the fixture corpus (not product code): the dumps that `RunCatalog --check-patches --with-waiting
--keep` leaves for the control and each M4-F4 mutant (<jp>/control-<component>/dump, <jp>/<id>/dump: <compiler>/<path>/<Fixture>.ir.json,
.manifest.json, and the Lean package <Fixture>/), judged against each entry's bug:

  own mutants  every method that changes is one that the bug reaches, and the change is the bug's direction:
    own-off-alias-args, -write-read, -both-written, -index-vars-distinct, -receiver-skipped: a method only loses ALIAS_ARGS (a caller
        that was UNKNOWN_EXTERNAL on it may be accepted with it); the last four change a subset of what the first changes; no `writes`
        of a method that both accept moves;
    own-alias-args-read-only-rejected: a method only gains ALIAS_ARGS (and its callers UNKNOWN_EXTERNAL); none is accepted that was not;
    own-summary-drop-callee-writes, -drop-receiver-writes: an accepted method's `writes` only shrinks, and a rejected one only loses
        ALIAS_ARGS (M12-S4: or, under -drop-callee-writes, a STATIC_ARRAY_WRITE that stands at a call of a callee that writes:
        static_write_through_callee); -drop-receiver-writes changes a subset of what -drop-callee-writes changes; `reads` never moves;
    own-summary-scc-single-round: only a method on a cycle of the call graph (its manifest's `callees`), or a caller of one, changes;
  emit mutants  no IR document or manifest changes; the functions (`def` blocks of Funs.lean) that change are the bug's:
    emit-tuple-drop-this and emit-return-entry-this: a method whose manifest `writes` holds `this` (not a constructor), and for the first
        also a method that calls one; emit-call-no-writeback-this: a method that calls one; emit-ctor-result-zero-object: a constructor.
    A loop or join function counts as its method's. M12-S4: a marker method's function is its rejected entry's (marker_functions).
Then each entry's `caught_by` (the javac part of each `<Fixture> (<method>, ...)` it names) is read: a named method the mutant leaves as
it was is listed as a note (`expected/caught-by.txt` pins the notes).

usage: dumps4.py <jp dir> <set dir> [--update]          exit 0 when every check passes and the notes are the pinned ones"""
import json, os, re, sys

OWN = ['own-off-alias-args', 'own-off-alias-args-write-read', 'own-off-alias-args-both-written', 'own-alias-args-index-vars-distinct',
       'own-alias-args-receiver-skipped', 'own-alias-args-read-only-rejected', 'own-summary-drop-callee-writes',
       'own-summary-drop-receiver-writes', 'own-summary-scc-single-round']
EMIT = ['emit-tuple-drop-this', 'emit-return-entry-this', 'emit-call-no-writeback-this', 'emit-ctor-result-zero-object']
fails = 0


def fail(msg):
    global fails
    fails += 1
    print('FAIL ' + msg)


def parts(dump):
    """{part: path without extension} for every manifest of a dump; part = <compiler>/<path>/<Fixture>."""
    out = {}
    for d, _, files in os.walk(dump):
        for f in files:
            if f.endswith('.manifest.json'):
                p = os.path.relpath(os.path.join(d, f[: -len('.manifest.json')]), dump)
                out[p] = os.path.join(d, f[: -len('.manifest.json')])
    return out


def methods(base):
    m = json.load(open(base + '.manifest.json'))
    return {x['id']: x for x in m['methods']}


def codes(x):
    return frozenset(r['code'] for r in x.get('reasons', []))


def defs(base):
    """{function name: text} of Funs.lean's blocks (a block starts at `def` or `mutual`)."""
    f = os.path.join(base, 'Funs.lean')
    if not os.path.isfile(f):
        return {}
    out, name, buf = {}, None, []
    for line in open(f, encoding='utf-8'):
        m = re.match(r'^(?:def|theorem|abbrev) (\S+)', line)
        if m:
            if name:
                out[name] = ''.join(buf)
            name, buf = m.group(1), []
        if name:
            buf.append(line)
    if name:
        out[name] = ''.join(buf)
    return out


def owner(fn, leans):
    """The method's lean name that a function belongs to: itself, or the longest lean name it extends (`f.loop0`, `f.rec.join1`)."""
    best = None
    for l in leans:
        if fn == l or fn.startswith(l + '.'):
            if best is None or len(l) > len(best):
                best = l
    return best


MARKER = 'Lkotlin/jvm/internal/DefaultConstructorMarker;'


def lean_component(c):
    return c if re.fullmatch(r'[A-Za-z_][A-Za-z0-9_]*', c) else '\u00ab' + c + '\u00bb'


def marker_functions(ms):
    """M12-S4. {function name: method id} for the marker methods of a manifest that have a function. docs/naming.md, "Which methods":
    "A marker method in S* has a function and a rejected manifest entry"; "Default-argument markers (M6)": its name comes from the
    checker's callable information, "not from its rejected manifest entry, which has none of those members", and "the method id and
    overload suffix still use the full JVM descriptor, including the marker". So the entry has no `lean` and `owner` found no method
    for such a function (51 lines under emit-ctor-result-zero-object since c2963f941, M6). Read here from the manifest and the ids
    alone: an entry that is not ACCEPTED and has no `lean`, that an ACCEPTED entry lists among its `callees`, and whose id has one of
    the two forms of docs/ir-spec.md L40 (an `<init>` whose last parameter is DefaultConstructorMarker; a `$default` whose last
    parameter is Object). Its function is the class's components and `new` (a constructor) or the method's name, bare or with the
    overload suffix `_<parameters>_<return>` ("Overloads"), each component in guillemets when it is no plain identifier."""
    called = {c for x in ms.values() if x['status'] == 'ACCEPTED' for c in x.get('callees', [])}
    out = {}
    for mid, x in ms.items():
        if x['status'] == 'ACCEPTED' or 'lean' in x or mid not in called:
            continue
        cls, rest = mid.split('#', 1)
        name, desc = rest.split('(', 1)
        params, ret = desc.rsplit(')', 1)
        ctor = name == '<init>' and params.endswith(MARKER)
        if not ctor and not (name.endswith('$default') and params.endswith('Ljava/lang/Object;')):
            continue
        base = 'new' if ctor else name
        for comp in (base, base + '_' + params + '_' + ret):
            out['.'.join(lean_component(c) for c in cls.split('.')) + '.' + lean_component(comp)] = mid
    return out


def static_write_through_callee(base, ms, mid, x, y):
    """M12-S4. Every STATIC_ARRAY_WRITE reason that x has and y lost stands at a line where the method's IR (the control's document)
    calls a method that the control accepts with a non-empty `writes`, and holds no store. docs/ownership.md, rule statics: "At a call,
    any summary write to an actual argument rooted at S(F) is the same code at the call": the reason is the callee's write, which
    own-summary-drop-callee-writes drops (OwnJdkStaticFill#clearViaWrapper, an M6-F5 fixture: `fillAny(TABLE, v)`, W of fillAny {a})."""
    kept = {r.get('line') for r in y.get('reasons', []) if r['code'] == 'STATIC_ARRAY_WRITE'}
    lost = {r.get('line') for r in x.get('reasons', []) if r['code'] == 'STATIC_ARRAY_WRITE'} - kept
    if not lost or None in lost:
        return False
    doc = json.load(open(base + '.ir.json', encoding='utf-8'))
    m = next((q for q in doc['methods'] if q['id'] == mid), None)
    if m is None or 'body' not in m:
        return False
    calls, stores = {}, set()

    def walk(n, line):
        if isinstance(n, dict):
            line = n.get('line', line)
            if n.get('k') == 'call':
                calls.setdefault(line, set()).add(n['target'])
            elif n.get('k') == 'store':
                stores.add(line)
            for q in n.values():
                walk(q, line)
        elif isinstance(n, list):
            for q in n:
                walk(q, line)
    walk(m['body'], None)
    return all(line not in stores and any(t in ms and ms[t]['status'] == 'ACCEPTED' and ms[t].get('writes') for t in calls.get(line, ()))
               for line in lost)


def own_changes(jp, v):
    ctl, mut = parts(os.path.join(jp, 'control-own', 'dump')), parts(os.path.join(jp, v, 'dump'))
    out = {}
    for p, base in ctl.items():
        if p not in mut:
            fail('%s: no manifest for %s' % (v, p))
            continue
        a, b = methods(base), methods(mut[p])
        for mid in a:
            x, y = a[mid], b.get(mid)
            if y is None:
                fail('%s: %s lost %s' % (v, p, mid))
                continue
            if (x['status'], codes(x), x.get('writes'), x.get('reads')) != (y['status'], codes(y), y.get('writes'), y.get('reads')):
                out[(p, mid)] = (x, y)
    return out, ctl


def cyclic(ctl, others):
    """The ids, per part, on a cycle of the call graph, and the ids that reach one. A rejected entry lists no `callees`, so the graph is
    the union of the control's and the mutants' manifests (a method that a mutant accepts lists them there)."""
    on, reach = set(), set()
    for p, base in ctl.items():
        ms = methods(base)
        g = {m: set(c for c in x.get('callees', []) if c in ms) for m, x in ms.items()}
        for o in others:
            if p in o:
                for m, x in methods(o[p]).items():
                    g.setdefault(m, set()).update(c for c in x.get('callees', []) if c in ms)
        for m in g:  # m on a cycle when m reaches itself
            seen, stack = set(), list(g[m])
            while stack:
                n = stack.pop()
                if n == m:
                    on.add((p, m))
                    break
                if n not in seen:
                    seen.add(n)
                    stack.extend(g[n])
        for m in g:
            seen, stack = set(), [m]
            while stack:
                n = stack.pop()
                if (p, n) in on:
                    reach.add((p, m))
                    break
                if n not in seen:
                    seen.add(n)
                    stack.extend(g[n])
    return on, reach


def named(cb):
    """The `<Fixture> (<items>)` groups of a caught_by, with balanced parentheses: (fixture, [method name], the text after the group). An
    item is split at a top-level `,` or `;`, its name read before a top-level `:`: `Cls#name(desc)` gives `name`, a bare word itself."""
    out = []
    for m in re.finditer(r'\b([A-Z][A-Za-z0-9]+) \(', cb):
        depth, i, items, buf = 1, m.end(), [], ''
        while i < len(cb) and depth:
            c = cb[i]
            depth += {'(': 1, ')': -1}.get(c, 0)
            if depth == 1 and c in ',;':
                items.append(buf)
                buf = ''
            elif depth:
                buf += c
            i += 1
        items.append(buf)
        names = []
        for it in items:
            head = it.split(':')[0].strip() if ':' in it and '#' not in it.split(':')[0] or ':' not in it else it.split(':')[0].strip()
            mm = re.match(r'^[A-Za-z0-9_$]+#(<init>|[A-Za-z0-9_$]+)\(', head)
            if mm:
                names.append(mm.group(1))
            elif re.fullmatch(r'[a-z][A-Za-z0-9_$]*', head):
                names.append(head)
        out.append((m.group(1), names, cb[i: i + 40]))
    return out


def show(x):
    return ('A w=' + ','.join(x.get('writes', []))) if x['status'] == 'ACCEPTED' else 'R ' + ','.join(sorted(codes(x)))


def main():
    jp, setdir = sys.argv[1], sys.argv[2]
    update = '--update' in sys.argv
    changes = {}
    ctl = None
    for v in OWN:
        changes[v], ctl = own_changes(jp, v)
    onc, reach = cyclic(ctl, [parts(os.path.join(jp, v, 'dump')) for v in OWN])
    for v in OWN:
        for (p, mid), (x, y) in sorted(changes[v].items()):
            cx, cy = codes(x), codes(y)
            what = '%s: %s %s: %s -> %s' % (v, p, mid, show(x), show(y))
            if v.startswith('own-off-alias-args') or v in ('own-alias-args-index-vars-distinct', 'own-alias-args-receiver-skipped'):
                lost_aa = 'ALIAS_ARGS' in cx and 'ALIAS_ARGS' not in cy
                if not (cy <= cx and (lost_aa or (cx - cy) == {'UNKNOWN_EXTERNAL'} or not cy and 'UNKNOWN_EXTERNAL' in cx)):
                    fail(what + ': not a loss of ALIAS_ARGS (or of a callee\'s UNKNOWN_EXTERNAL)')
                if x['status'] == 'ACCEPTED' and y['status'] == 'ACCEPTED':
                    fail(what + ': the writes of a method accepted by both moved')
                if v != 'own-off-alias-args' and (p, mid) not in changes['own-off-alias-args']:
                    fail(what + ': changed here and not when rule 3 is off as a whole')
            elif v == 'own-alias-args-read-only-rejected':
                if not (cx <= cy and (cy - cx) <= {'ALIAS_ARGS', 'UNKNOWN_EXTERNAL'}) or y['status'] == 'ACCEPTED':
                    fail(what + ': not a gain of ALIAS_ARGS (or of UNKNOWN_EXTERNAL)')
            elif v.startswith('own-summary-drop'):
                if y['status'] == 'ACCEPTED' and x['status'] == 'ACCEPTED':
                    if x.get('reads') != y.get('reads'):
                        fail(what + ': reads moved')
                    if not set(y['writes']) < set(x['writes']):
                        fail(what + ': the writes do not shrink')
                elif not (cy <= cx and (cx - cy) <= {'ALIAS_ARGS', 'UNKNOWN_EXTERNAL'} | (
                        {'STATIC_ARRAY_WRITE'} if v == 'own-summary-drop-callee-writes' and 'STATIC_ARRAY_WRITE' in cx - cy
                        and static_write_through_callee(ctl[p], methods(ctl[p]), mid, x, y) else set())):
                    fail(what + ': not a loss of ALIAS_ARGS (or of UNKNOWN_EXTERNAL, or of a STATIC_ARRAY_WRITE at a call of a writing callee)')
                if v == 'own-summary-drop-receiver-writes' and (p, mid) not in changes['own-summary-drop-callee-writes']:
                    fail(what + ': changed here and not when every callee write is dropped')
            elif v == 'own-summary-scc-single-round':
                if (p, mid) not in onc and (p, mid) not in reach:
                    fail(what + ': not on a cycle of the call graph and no caller of one')
        print('ok   %-40s %3d method(s) change, each as the bug says' % (v, len(changes[v])) if True else '')
    # emit: IR and manifests unchanged, the changed functions are the bug's
    ectl = parts(os.path.join(jp, 'control-emit', 'dump'))
    echanged = {}
    for v in EMIT:
        mut = parts(os.path.join(jp, v, 'dump'))
        got = set()
        nmarker = 0
        for p, base in ectl.items():
            if p not in mut:
                fail('%s: no manifest for %s' % (v, p))
                continue
            for ext in ('.ir.json', '.manifest.json'):
                if open(base + ext, 'rb').read() != open(mut[p] + ext, 'rb').read():
                    fail('%s: %s%s changed: an emitter patch changes no document or manifest' % (v, p, ext))
            ms = methods(base)
            byLean = {x['lean']: x for x in ms.values() if x['status'] == 'ACCEPTED' and 'lean' in x}
            markers = marker_functions(ms)
            a, b = defs(base), defs(mut[p])
            for fn in set(a) | set(b):
                if a.get(fn) == b.get(fn):
                    continue
                o = owner(fn, byLean)
                if o is None:
                    o = owner(fn, markers)   # M12-S4: a marker method's function (a rejected entry, no `lean`)
                    if o is None:
                        fail('%s: %s: the function %s belongs to no method' % (v, p, fn))
                        continue
                    nmarker += 1
                    got.add((p, markers[o]))
                    continue
                got.add((p, byLean[o]['id']))
            for mid in {m for _, m in got if _ == p}:
                x = ms[mid]
                ctor = '#<init>(' in mid
                writesThis = 'this' in x.get('writes', []) and not ctor
                callsWriter = any(c in ms and 'this' in ms[c].get('writes', []) and '#<init>(' not in c for c in x.get('callees', []))
                ok = {'emit-tuple-drop-this': writesThis or callsWriter, 'emit-return-entry-this': writesThis,
                      'emit-call-no-writeback-this': callsWriter, 'emit-ctor-result-zero-object': ctor}[v]
                if not ok:
                    fail('%s: %s %s changes, and the bug does not reach it' % (v, p, mid))
        echanged[v] = got
        print('ok   %-40s %3d method(s) change, each one the bug reaches%s' % (v, len(got), ' (%d function(s) of marker methods among them)' % nmarker if nmarker else ''))
    # the caught_by notes
    notes = []
    root = os.environ.get('ACHATES_ROOT', os.path.abspath(os.path.join(setdir, '..', '..', '..', '..')))
    entries = {}
    cur = None
    for line in open(os.path.join(root, 'mutation', 'catalog.toml'), encoding='utf-8'):
        s = line.strip()
        if s == '[[mutant]]':
            cur = {}
        elif cur is not None and '=' in s and not s.startswith('#'):
            k, _, val = s.partition('=')
            cur[k.strip()] = val.strip().strip('"')
            if k.strip() == 'caught_by':
                entries[cur.get('id')] = cur['caught_by']
    for v in OWN + EMIT:
        cb = entries.get(v, '')
        changed = {(p, m) for p, m in (changes[v] if v in changes else echanged[v])}
        for fx, names, after in named(cb):
            if after.strip().startswith('show nothing'):  # the entry names them as places the mutant does not reach
                continue
            for name in names:
                parts_ = [p for p in ectl if p.startswith('javac/') and p.endswith('/' + fx)]
                if not parts_:
                    notes.append('%s: %s names %s, which has no javac part' % (v, fx, fx))
                    continue
                hit = [(p, m) for (p, m) in changed if p in parts_ and (m.split('#', 1)[1].startswith(name + '('))]
                if not hit and v in EMIT:  # an emit fault reaches a method through the function of a callee, whose text changes
                    for p in parts_:
                        ms = methods(ectl[p])
                        for mid in ms:
                            if not mid.split('#', 1)[1].startswith(name + '('):
                                continue
                            seen, stack = set(), list(ms[mid].get('callees', []))
                            while stack:
                                c = stack.pop()
                                if (p, c) in changed:
                                    hit.append((p, mid))
                                    break
                                if c not in seen and c in ms:
                                    seen.add(c)
                                    stack.extend(ms[c].get('callees', []))
                exists = any(m.split('#', 1)[1].startswith(name + '(') for p in parts_ for m in methods(ectl[p]))
                if not exists:
                    notes.append('%s: %s.%s is no method of the javac part' % (v, fx, name))
                elif not hit:
                    notes.append('%s: %s.%s does not change under the mutant' % (v, fx, name))
    pin = os.path.join(setdir, 'expected', 'caught-by.txt')
    text = ''.join(n + '\n' for n in sorted(set(notes)))
    if update:
        open(pin, 'w').write(text)
    elif not os.path.isfile(pin) or open(pin).read() != text:
        fail('the caught_by notes are not expected/caught-by.txt:\n' + text)
    print('notes: %d caught_by method(s) that a mutant leaves as it was (expected/caught-by.txt)' % len(set(notes)))
    print('dumps4: %d failure(s)' % fails)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
