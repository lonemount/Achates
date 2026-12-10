"""A cross-check of the checker of M4-T1d (frontend/own) against the scratch prototype of M4-T3a (docs/notes/ownership-m4/own.py), a literal reading of
docs/ownership.md in Python, on the prototype's own random documents.

Not product code. usage (from the repository root, after `./gradlew :frontend:cli:installDist`):

    python3 docs/notes/own-m4-t1d/xcheck.py FIRST_SEED COUNT       random documents of the prototype's generator
    python3 docs/notes/own-m4-t1d/xcheck.py cases                  the hand-written cases of the prototype, one document for each

For each seed the prototype's generator writes a document. The checker of M4-T1d ends the run on a call of M4 (M4-T2b's), so the document is cut down to
its methods that have no call at all (and one of each class and name: the overload suffix of a constructor is M4-T4b's), with the class records that V-CLS-2
asks for. Each of them is judged by the prototype and by `bin/achates check`,
and the two entries are compared: status, reasons (code, detail, line), reads, writes, returns, assumes and callees. A difference is printed with the
method's id and the seed. Exit 1 when there is one. It writes the documents and the manifests under build/own-m4-t1d, so that a difference can be
looked at with `bin/achates check`."""
import json, os, subprocess, sys

sys.dont_write_bytecode = True   # the prototype's modules are read from docs/notes/ownership-m4: write nothing there
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'ownership-m4'))
from gen import gen_doc          # noqa: E402
import own                       # noqa: E402

ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))


def has_call(stmts):
    for st in stmts:
        k = st['k']
        if k == 'call' or (k == 'assign' and st['value']['k'] == 'call'):
            return True
        for key in ('then', 'else', 'body', 'default'):
            if isinstance(st.get(key), list) and has_call(st[key]):
                return True
        for case in st.get('cases', []):
            if has_call(case['body']):
                return True
    return False


def class_names(node, out):
    """the class names that a piece of a method names: a type L<c>;, the class of a field place, a new and a throw"""
    if isinstance(node, dict):
        if node.get('k') in ('field', 'new', 'throw'):
            out.add(node['class'])
        t = node.get('type')
        if isinstance(t, str) and t.startswith('L') and t.endswith(';'):
            out.add(t[1:-1].replace('/', '.'))
        for v in node.values():
            class_names(v, out)
    elif isinstance(node, list):
        for v in node:
            class_names(v, out)


def cut(doc, alone=False):
    """the call-free methods of doc, and the class records that they reach (V-CLS-2); with `alone`, a list of documents of one method each"""
    methods = sorted((m for m in doc['methods'] if 'refused' not in m and not has_call(m['body'])), key=lambda m: m['id'].encode())
    if alone:
        return [x for x in (build(doc, [m]) for m in methods) if x is not None]
    # one method of each class and name: the overload suffix of a type other than Z, I and J (a constructor returns V) is M4-T4b's, and a document with
    # two accepted overloads of that kind has no manifest
    first, seen = [], set()
    for m in methods:
        base = m['id'].split('(')[0]
        if base not in seen:
            seen.add(base)
            first.append(m)
    return build(doc, first)


def build(doc, methods):
    if not methods:
        return None
    by_name = {c['name']: c for c in doc.get('classes', [])}
    named = set()
    for m in methods:
        class_names(m, named)
    reached, work = set(), [n for n in named if n in by_name]
    while work:
        n = work.pop()
        if n in reached:
            continue
        reached.add(n)
        c = by_name[n]
        if c['super'] in by_name:
            work.append(c['super'])
        for f in c['fields']:
            if f['type'].startswith('L') and f['type'].endswith(';'):
                t = f['type'][1:-1].replace('/', '.')
                if t in by_name:
                    work.append(t)
    out = {'schema': doc['schema'], 'methods': methods}
    used = set()
    lines_of(methods, used)
    renumber(methods, {n: i + 1 for i, n in enumerate(sorted(used))})
    if reached:
        out['classes'] = sorted((by_name[n] for n in reached), key=lambda c: c['name'].encode())
    return out


def renumber(node, rank):
    """the generator counts lines over all its documents, so a late one is past 65535 (V-SYN-3): each document gets the ranks of its own lines"""
    if isinstance(node, dict):
        if 'line' in node and isinstance(node['line'], int):
            node['line'] = rank[node['line']]
        for v in node.values():
            renumber(v, rank)
    elif isinstance(node, list):
        for v in node:
            renumber(v, rank)


def lines_of(node, out):
    if isinstance(node, dict):
        if 'line' in node and isinstance(node['line'], int):
            out.add(node['line'])
        for v in node.values():
            lines_of(v, out)
    elif isinstance(node, list):
        for v in node:
            lines_of(v, out)


def key_reason(r):
    return (r['code'], r.get('detail', ''), r.get('line', 0))


def compare(proto, java):
    """the differences between two entries of one method, as strings"""
    if proto['status'] != java['status']:
        return ['status: prototype %s, checker %s' % (proto['status'], java['status'])] + (
            ['  prototype reasons %s' % proto.get('reasons')] if proto['status'] == 'REJECTED' else []) + (
            ['  checker reasons %s' % java.get('reasons')] if java['status'] == 'REJECTED' else [])
    out = []
    if proto['status'] == 'REJECTED':
        a = sorted(key_reason(r) for r in proto['reasons'])
        b = sorted(key_reason(r) for r in java['reasons'])
        if a != b:
            out.append('reasons: prototype %s, checker %s' % (a, b))
        return out
    for name in ('reads', 'writes', 'assumes', 'callees'):
        if proto[name] != java[name]:
            out.append('%s: prototype %s, checker %s' % (name, proto[name], java[name]))
    if proto['returns'] != java['returns']:
        out.append('returns: prototype %s, checker %s' % (proto['returns'], java['returns']))
    return out


def sources(args):
    """(label, document) pairs: the generator's seeds, or the hand-written cases of the prototype, a document for each of their methods"""
    if args[0] == 'cases':
        from cases import build as cases
        return [('case%d' % i, d) for i, d in enumerate(cut(cases()[0], alone=True))]
    first, count = int(args[0]), int(args[1])
    return [('seed%d' % seed, cut(gen_doc(seed))) for seed in range(first, first + count)]


def main():
    args = [a for a in sys.argv[1:]]
    outdir = os.path.join(ROOT, 'build', 'own-m4-t1d')
    os.makedirs(outdir, exist_ok=True)
    achates = os.path.join(ROOT, 'bin', 'achates')
    methods = accepted = rejected = docs = 0
    diffs = []
    reasons = {}
    for label, doc in sources(args):
        if doc is None:
            continue
        seed = label
        docs += 1
        ir = os.path.join(outdir, '%s.ir.json' % label)
        mf = os.path.join(outdir, '%s.manifest.json' % label)
        with open(ir, 'w') as f:
            json.dump(doc, f, indent=1)
        proto = {e['id']: e for e in own.manifest(doc)}
        p = subprocess.run([achates, 'check', ir, '--out', mf], capture_output=True, text=True)
        if p.returncode != 0:
            diffs.append((seed, '(document)', ['the checker failed (exit %d): %s' % (p.returncode, (p.stdout + p.stderr)[:600])]))
            continue
        java = {e['id']: e for e in json.load(open(mf))['methods']}
        for mid in sorted(proto):
            methods += 1
            if proto[mid]['status'] == 'ACCEPTED':
                accepted += 1
            else:
                rejected += 1
                for r in proto[mid]['reasons']:
                    reasons[r['code']] = reasons.get(r['code'], 0) + 1
            d = compare(proto[mid], java[mid]) if mid in java else ['missing from the checker\'s manifest']
            if d:
                diffs.append((seed, mid, d))
    print('documents %d, methods %d, accepted %d, rejected %d; reasons of the rejected %s' % (docs, methods, accepted, rejected, dict(sorted(reasons.items()))))
    print('differences: %d' % len(diffs))
    for seed, mid, d in diffs[:12]:
        print('%s %s' % (seed, mid))
        for line in d:
            print('   ', line)
    return 1 if diffs else 0


if __name__ == '__main__':
    sys.exit(main())
