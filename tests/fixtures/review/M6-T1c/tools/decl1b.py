"""decl1b.py <class root> <flags tsv> <fixture .kt>...: M6-F1b reviewer step. The flags of docs/ir-spec.md 6a (KN1's member lists,
KN2's arity and type guards, KN3's placement) derived from each fixture's Kotlin declarations, not from metadata, against the reader's
lines (Dump1c's tsv) on the fixture's class files under <class root>/<fixture without .kt>/. Reads the shapes these fixtures declare:
top-level and extension functions (the file facade `<File>Kt`), member functions, properties (getter `get<P>`/`is<P>`, setter, backing
field; `@JvmField` the field alone; `const` and companion properties: a static field, no record), primary-constructor properties, a data
class's `componentN`, `copy` and `equals(Any?)`, constructors, companion and object members (an `@JvmStatic` copy in the outer class has
no fact: KN3's coverage limits). A JVM member is matched by its name (a mangled `name-<hash>` too) and the guards; two candidates give
none. Prints each member whose sets differ and one summary line; exit 1 on a difference, 2 on a member this reading cannot match."""
import json, os, re, subprocess, sys

U = {'UByte': 'B', 'UShort': 'S', 'UInt': 'I', 'ULong': 'J'}
PRIM = {'Boolean': 'Z', 'Byte': 'B', 'Short': 'S', 'Char': 'C', 'Int': 'I', 'Long': 'J'}
BOX = {'Z': 'Boolean', 'B': 'Byte', 'S': 'Short', 'C': 'Character', 'I': 'Integer', 'J': 'Long'}
PARR = {'BooleanArray': '[Z', 'ByteArray': '[B', 'ShortArray': '[S', 'CharArray': '[C', 'IntArray': '[I', 'LongArray': '[J'}


def split_desc(desc):
    out, i = [], 1
    while desc[i] != ')':
        j = i
        while desc[j] == '[':
            j += 1
        j = desc.index(';', j) + 1 if desc[j] == 'L' else j + 1
        out.append(desc[i:j])
        i = j
    return out, desc[i + 1:]


def compared(t, d):
    """KN2 3: True when the descriptor is in the row's set or the type is not compared; False on a mismatch."""
    b = t.rstrip('?').strip()
    if b in PARR:
        return d == PARR[b]
    if b in PRIM:
        return d in (PRIM[b], 'Ljava/lang/' + BOX[PRIM[b]] + ';')
    if b in U:
        return d in (U[b], 'Lkotlin/' + b + ';')
    if b == 'Unit':
        return d in ('V', 'Lkotlin/Unit;')
    return True


def place(t, d, slot):
    """KN3's placement: nullable on a marked value at an array or class position; unsigned on U* at its own width."""
    out = set()
    if t.strip().endswith('?') and d[0] in 'L[':
        out.add(slot + ':nullable')
    b = t.rstrip('?').strip()
    if not t.strip().endswith('?') and b in U and d == U[b]:
        out.add(slot + ':unsigned')
    return out


def member_flags(values, ret, desc):
    """None when a guard fails (no fact), else the set of flags."""
    ps, r = split_desc(desc)
    if len(ps) != len(values):
        return None
    if any(not compared(t, d) for t, d in zip(values, ps)) or (ret is not None and not compared(ret, r)):
        return None
    got = set()
    for i, (t, d) in enumerate(zip(values, ps)):
        got |= place(t, d, f'p{i}')
    if ret is not None:
        got |= place(ret, r, 'ret')
    return got


def split_top(s):
    """Split a parameter list at top-level commas."""
    out, depth, cur = [], 0, ''
    for ch in s:
        if ch in '<(':
            depth += 1
        elif ch in '>)':
            depth -= 1
        if ch == ',' and depth == 0:
            out.append(cur)
            cur = ''
        else:
            cur += ch
    if cur.strip():
        out.append(cur)
    return out


def param_types(plist):
    out = []
    for p in split_top(plist):
        p = re.sub(r'@\w+(\([^)]*\))?\s*', '', p).strip()
        p = re.sub(r'^(private|internal|public|protected|override)\s+', '', p)
        p = re.sub(r'^(val|var)\s+', '', p)
        name, typ = p.split(':', 1)
        out.append(typ.split('=')[0].strip())
    return out


def paren(text, i):
    """The text inside the parentheses that open at text[i]."""
    depth = 0
    for j in range(i, len(text)):
        depth += text[j] == '('
        depth -= text[j] == ')'
        if depth == 0:
            return text[i + 1:j], j
    raise ValueError('unbalanced')


def rettype(text, j):
    m = re.match(r'\s*:\s*([\w.<>?, ]+?)\s*(=|\{|$|\n)', text[j + 1:])
    return m.group(1).strip() if m else 'Unit'


def declarations(src, pkg, facade):
    """(class internal name, jvm name kind, values, ret, how) for every declaration this reading takes."""
    decls = []
    lines = src.split('\n')
    stack = []   # (indent, class internal name, kind)
    text = src
    pos = 0
    for ln in lines:
        start = pos
        pos += len(ln) + 1
        s = ln.strip()
        if not s or s.startswith('//') or s.startswith('*') or s.startswith('/*'):
            continue
        ind = len(ln) - len(ln.lstrip())
        while stack and ind <= stack[-1][0]:
            stack.pop()
        if s.startswith('}'):
            continue
        owner = stack[-1][1] if stack else facade
        okind = stack[-1][2] if stack else 'facade'
        jvmfield = '@JvmField' in s
        jvmstatic = '@JvmStatic' in s
        s2 = re.sub(r'@\w+(\([^)]*\))?\s*', '', s)
        mods = set(re.findall(r'^((?:(?:private|internal|public|protected|open|abstract|sealed|data|value|inline|override|operator|infix|const|lateinit|companion|enum)\s+)*)', s2)[0].split())
        body = re.sub(r'^((?:(?:private|internal|public|protected|open|abstract|sealed|data|value|inline|override|operator|infix|const|lateinit|companion|enum)\s+)*)', '', s2)
        m = re.match(r'(class|interface|object)\b\s*(\w*)', body)
        if m:
            kind, name = m.group(1), m.group(2)
            if 'companion' in mods:
                cname = (stack[-1][1] if stack else facade) + '$' + (name or 'Companion')
            else:
                cname = (stack[-1][1] + '$' + name) if stack else (pkg + name)
            stack.append((ind, cname, 'companion' if 'companion' in mods else kind))
            k = s.find('(', s.find(name) if name else 0) if kind == 'class' else -1
            if kind == 'class' and k >= 0 and s[s.find(name) + len(name):].lstrip().startswith('('):
                k = s.index('(', s.find(name) + len(name))
                inner, _ = paren(s, k)
                vals = param_types(inner) if inner.strip() else []
                decls.append((cname, '<init>', vals, None, 'constructor'))
                props = []
                for p in split_top(inner):
                    jf = '@JvmField' in p
                    q = re.sub(r'@\w+(\([^)]*\))?\s*', '', p).strip()
                    q = re.sub(r'^(private|internal|public|protected|override)\s+', '', q)
                    mm = re.match(r'(val|var)\s+(\w+)\s*:\s*(.+)$', q)
                    if mm:
                        typ = mm.group(3).split('=')[0].strip()
                        props.append(typ)
                        decls += prop(cname, mm.group(2), typ, mm.group(1) == 'var', jf, 'private' in p.split(':')[0])
                if 'data' in mods:
                    for n, t in enumerate(props, 1):
                        decls.append((cname, f'component{n}', [], t, 'data'))
                    decls.append((cname, 'copy', vals, 'X', 'data'))
                    decls.append((cname, 'equals', ['Any?'], 'Boolean', 'data'))
                    decls.append((cname, 'hashCode', [], 'Int', 'data'))
                    decls.append((cname, 'toString', [], 'String', 'data'))
            continue
        m = re.match(r'fun\s+(?:<[^>]*>\s*)?(?:([\w.<>?]+)\.)?([\w`]+)\s*\(', body)
        if m:
            k = body.index('(', m.end() - 1)
            inner, j = paren(body, k)
            vals = ([m.group(1)] if m.group(1) else []) + (param_types(inner) if inner.strip() else [])
            decls.append((owner, m.group(2), vals, rettype(body, j), 'static copy' if jvmstatic else 'function'))
            continue
        m = re.match(r'(val|var)\s+(?:([\w.<>?]+)\.)?(\w+)\s*:\s*([\w.<>?, ]+?)\s*(=|$|by\b)', body)
        if m:
            if 'const' in mods or okind == 'companion':
                continue   # a static field (the outer class's, or a const): no record, no flag (KN3); accessors of a companion: none here
            decls += prop(owner, m.group(3), m.group(4).strip(), m.group(1) == 'var', jvmfield, 'private' in mods,
                          m.group(5) == 'by')
    return decls


def prop(owner, name, typ, var, jvmfield, private, delegated=False):
    out = []
    if not delegated:
        out.append((owner, 'field:' + name, [], typ, 'field'))
    if jvmfield or private:
        return out
    cap = name[0].upper() + name[1:]
    getter = name if re.match(r'is[A-Z]', name) else 'get' + cap
    out.append((owner, getter, [], typ, 'getter'))
    if var:
        setter = 'set' + (name[2:] if re.match(r'is[A-Z]', name) else cap)
        out.append((owner, setter, [typ], 'Unit', 'setter'))
    return out


def javap(root, rels):
    """javap -p -s once over the class files of every fixture, as {fixture: text}; kept in $DECL1B_CACHE when it is set (the plants)."""
    cache = os.environ.get('DECL1B_CACHE')
    if cache and os.path.exists(cache):
        return json.load(open(cache))
    out = {}
    for rel in rels:
        d0 = os.path.join(root, rel)
        files = sorted(os.path.join(d, f) for d, _, fs in os.walk(d0) for f in fs if f.endswith('.class'))
        out[rel] = files
    allf = [f for fs in out.values() for f in fs]
    txt = subprocess.run(['javap', '-p', '-s'] + allf, capture_output=True, text=True, check=True).stdout if allf else ''
    parts = [x for x in re.split(r'^(?=Compiled from )', txt, flags=re.M) if x.strip()]
    if len(parts) != len(allf):
        raise SystemExit(f'decl1b: javap gave {len(parts)} parts for {len(allf)} class files (a class file without SourceFile)')
    res, i = {}, 0
    for rel, files in out.items():   # javap writes the files in the order given
        res[rel] = ''.join(parts[i:i + len(files)])
        i += len(files)
    if cache:
        json.dump(res, open(cache, 'w'))
    return res


def members(txt):
    """{class internal name: [(kind, name, desc)]} from javap -p -s's text of a fixture's class files."""
    out = {}
    cls = None
    last = None
    for ln in txt.split('\n'):
        m = re.match(r'^(?:[\w ]*\s)?(?:class|interface)\s+([\w.$]+)', ln)
        if m and not ln.startswith(' '):
            cls = m.group(1).replace('.', '/')
            out[cls] = []
            continue
        s = ln.strip()
        if s.startswith('descriptor:') and last is not None:
            out[cls].append((last[0], last[1], s.split(':', 1)[1].strip()))
            last = None
        elif s.endswith(';') and cls:
            if '(' in s:
                name = s[:s.index('(')].split()[-1]
                name = '<init>' if name.replace('.', '/') == cls or name.split('.')[-1] == cls.split('/')[-1] else name
                last = ('m', name)
            else:
                last = ('f', s.rstrip(';').split()[-1])
    return out


def main():
    root, tsv, files = sys.argv[1], sys.argv[2], sys.argv[3:]
    reader = {}
    for line in open(tsv):
        p, member, flags = line.rstrip('\n').split('\t')
        reader[(p.split('/')[0] + '/' + p.split('/')[1] + '/' + p.split('/')[2], member)] = set(flags.split(','))
    diffs = unmatched = judged = flagged = 0
    texts = javap(root, [f.split('tests/fixtures/', 1)[1][:-3] for f in files])
    for f in files:
        rel = f.split('tests/fixtures/', 1)[1][:-3]   # kotlin/<group>/<Name>
        src = open(f, encoding='utf-8').read()
        pm = re.search(r'^package\s+([\w.]+)', src, re.M)
        pkg = (pm.group(1).replace('.', '/') + '/') if pm else ''
        fm = re.search(r'@file:JvmName\("(\w+)"\)', src)
        facade = pkg + (fm.group(1) if fm else os.path.basename(f)[:-3] + 'Kt')
        decls = declarations(src, pkg, facade)
        ms = members(texts[rel])
        want = {}
        for cls, ml in ms.items():
            for kind, name, desc in ml:
                key = (cls + '.' + name + ':' + desc) if kind == 'f' else (cls + '#' + name + desc)
                if kind == 'f':
                    cands = [d for d in decls if d[0] == cls and d[1] == 'field:' + name]
                    res = [member_flags([], d[3], '()' + desc) for d in cands]
                    res = [{'field:' + x.split(':')[1] for x in r} for r in res if r is not None]
                else:
                    base = name.split('-')[0] if '-' in name and not name.startswith('<') else name
                    cands = [d for d in decls if d[0] == cls and d[1] == base and d[4] != 'static copy']
                    res = []
                    for d in cands:
                        ret = cls.split('/')[-1] if d[3] == 'X' else d[3]
                        r = member_flags(d[2], None if name == '<init>' else ret, desc)
                        if r is not None:
                            res.append(r)
                    if not cands and (name.startswith('access$') or name.endswith('$default') or name in ('<clinit>',)
                                      or any(d[0] == cls.rsplit('$', 1)[0] + '$Companion' or d[4] == 'static copy' for d in decls if d[1] == base)):
                        res = [set()]
                exp = res[0] if res and all(r == res[0] for r in res) else (set() if not res else None)   # candidates that agree (an override of a data class's member)
                got = reader.get((rel, key.replace('.class', '')), set())
                judged += 1
                flagged += bool(got)
                if exp is None:
                    unmatched += 1
                    print(f'UNMATCHED {rel} {key}: {len(res)} candidate reading(s); reader {sorted(got)}')
                elif exp != got:
                    diffs += 1
                    print(f'DIFF {rel} {key}: declarations {sorted(exp)} reader {sorted(got)}')
        used = {k for k in reader if k[0] == rel}
        for k in sorted(used):
            if not any(k[1] == ((c + '.' + n + ':' + d) if kd == 'f' else (c + '#' + n + d)) for c, ml in ms.items() for kd, n, d in ml):
                diffs += 1
                print(f'DIFF {rel} {k[1]}: a reader line for no member of the class files')
    print(f'decl1b: {len(files)} fixtures, {judged} members, {flagged} with a reader flag, {diffs} difference(s), {unmatched} unmatched')
    sys.exit(1 if diffs else 2 if unmatched else 0)


main()
