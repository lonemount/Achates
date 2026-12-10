#!/usr/bin/env python3
"""The golden Types modules of the M12-T7d review set: an independent reading of each, and its plants.
  goldens.py plan <golden root> <out dir> <every>   every <every>-th golden Types.lean (1 = all), in path order:
      <out>/golden.list, <out>/expected.tsv, and for each chosen golden with a class of one field or more
      <out>/m/<n>-value.lean (one field of one zero definition made nonzero) and <out>/m/<n>-name.lean (one zero renamed)
  goldens.py judge <expected.tsv> <probe output>    compare; exit 1 on any difference
The reading is this file's own: the zero of a class is derived here from the field binders of its achates_class command
(docs/ir-spec.md section 1: every field zero, false or null; docs/naming.md, "The zero object"), in the emitter's
spelling, and compared with the golden's text before the check under review sees either.
"""
import re, sys, zlib
from pathlib import Path

WORDS = ['so' + 'rry', 'ax' + 'iom', 'im' + 'plemented_by', 'un' + 'safe']

def lean_field(name):
    out, i = '#', 0
    while i < len(name):
        rest = name[i:].lower()
        if any(rest.startswith(w) for w in WORDS) and i + 1 < len(name):
            out += name[i] + name[i + 1] + '_'; i += 2
        else:
            out += name[i]; i += 1
    return '«' + out + '»'

def unescape(lit):
    return re.sub(r'\\x([0-9a-fA-F]{2})', lambda m: chr(int(m.group(1), 16)), lit).replace('\\"', '"').replace('\\\\', '\\')

WIDTH = {'_root_.JByte': 8, '_root_.JShort': 16, '_root_.JChar': 16, '_root_.JInt': 32, '_root_.JLong': 64}

def zero(ty):
    if ty == '_root_.Bool': return '_root_.Bool.false'
    if ty in WIDTH: return '0#%d' % WIDTH[ty]
    if ty.startswith('_root_.JArrayRef ') or ty.startswith('_root_.Option '): return '_root_.Option.none'
    raise SystemExit('goldens.py: a field type this reading does not know: ' + ty)

def strip(ty):
    return ty[1:-1] if ty.startswith('(') and ty.endswith(')') else ty

def nonzero(ty, pick, have_zero):
    """A value of the field's type that is not its zero, of identifiers, literals and applications only; None if this
    reading has none (a reference to a class with no earlier zero definition)."""
    if ty == '_root_.Bool': return '_root_.Bool.true'
    if ty in WIDTH:
        w = WIDTH[ty]
        return '%d#%d' % ([1, 1 << w, 1 << (w - 1), (1 << w) - 1][pick % 4], w)
    if ty.startswith('_root_.JArrayRef '):
        return '(_root_.Option.some (_root_.JArray.filled 0 %s))' % zero(strip(ty[len('_root_.JArrayRef '):]))
    cls = ty[len('_root_.Option _root_.'):-len('.«#T»')]
    return '(_root_.Option.some _root_.%s.«#zero»)' % cls if cls in have_zero else None

CLASS = re.compile(r'^achates_class "((?:[^"\\]|\\.)*)" (\S+)\.«#T»\n((?:  \(.*\)\n)*)', re.M)
FIELD = re.compile(r'^  \("((?:[^"\\]|\\.)*)" : (.*?)(?:, _root_\.Bool\.(?:true|false), _root_\.Bool\.(?:true|false))?\)$', re.M)
DEF = re.compile(r'^def (\S+)\.«#zero» : _root_\.(\S+)\.«#T» :=\n  (\{.*\})$', re.M)

def read(path):
    """[(class, [(lean field, type)], span of its zero definition's value or None)], and the text."""
    text = path.read_text()
    classes = []
    for m in CLASS.finditer(text):
        fields = [(lean_field(unescape(f.group(1))), f.group(2)) for f in FIELD.finditer(m.group(3))]
        assert len(fields) == m.group(3).count('\n'), (path, m.group(2))
        classes.append([m.group(2), fields, None])
    names = [c[0] for c in classes]
    defs = list(DEF.finditer(text))
    assert len(defs) == text.count('\ndef '), path
    assert len(defs) == len(classes) == text.count('\nachates_class '), path
    assert text.count('/-') == 0, path
    for d in defs:
        assert d.group(1) == d.group(2) and d.group(1) in names, (path, d.group(1))
        c = classes[names.index(d.group(1))]
        assert c[2] is None and text.index('achates_class "', 0) < d.start(), path
        want = '{ ' + ', '.join('%s := %s' % (f, zero(t)) for f, t in c[1]) + ' }' if c[1] else '{}'
        if d.group(3) != want:
            raise SystemExit('goldens.py: %s: the zero of %s is\n  %s\nand this reading derives\n  %s' % (path, c[0], d.group(3), want))
        c[2] = (d.start(3), d.end(3), d.start(1), d.end(1))
    return classes, text

def plan(root, out, every):
    out.mkdir(parents=True, exist_ok=True); (out / 'm').mkdir(exist_ok=True)
    files = sorted(root.rglob('Types.lean'))
    listing, expected = [], []
    total = zeros = holders = no_value = 0
    for n, path in enumerate(files):
        classes, text = read(path)           # every golden is read and compared with this reading, chosen or not
        total += 1; zeros += len(classes); holders += bool(classes)
        if n % every: continue
        listing.append(str(path)); expected.append('%s\tadmitted %d\n' % (path, len(classes)))
        if not classes: continue
        pick = zlib.crc32(str(path.relative_to(root)).encode())
        k = pick % len(classes)
        s = classes[k][2]
        renamed = out / 'm' / ('%04d-name.lean' % n)
        renamed.write_text(text[:s[2]] + classes[k][0] + ".«#zero'»" + text[s[3] + len('.«#zero»'):])
        listing.append(str(renamed)); expected.append('%s\trefused types.command\n' % renamed)
        # one field of one class, nonzero: the first class from the pick, the first field from the pick, that has a value
        done = False
        for dk in range(len(classes)):
            name, fields, span = classes[(k + dk) % len(classes)]
            have_zero = set(c[0] for c in classes if c[2][0] < span[0])
            for df in range(len(fields)):
                j = (pick // 7 + df) % len(fields)
                value = nonzero(fields[j][1], pick // 3, have_zero)
                if value is None: continue
                parts = ['%s := %s' % (f, value if i == j else zero(t)) for i, (f, t) in enumerate(fields)]
                mutant = out / 'm' / ('%04d-value.lean' % n)
                mutant.write_text(text[:span[0]] + '{ ' + ', '.join(parts) + ' }' + text[span[1]:])
                listing.append(str(mutant)); expected.append('%s\trefused types.zero\n' % mutant)
                done = True; break
            if done: break
        no_value += not done
    (out / 'golden.list').write_text('\n'.join(listing) + '\n')
    (out / 'expected.tsv').write_text(''.join(expected))
    print('goldens: %d files read, %d hold a zero value, %d zero definitions, each equal to this reading; %d listed '
          '(%d without a field to plant in)' % (total, holders, zeros, len(listing), no_value))

def judge(expected, output):
    want = dict(line.rstrip('\n').split('\t') for line in open(expected))
    got = {}
    for line in open(output, errors='replace'):
        p = line.rstrip('\n').split('\t')
        if len(p) >= 3 and p[0] in want: got[p[0]] = p
    bad = 0
    for name, w in want.items():
        g = got.get(name)
        kind, arg = w.split(' ', 1)
        if g is None or g[1] != kind or g[2] not in arg.split('|'):
            bad += 1
            print('FAIL %s: want %s, got %s' % (name, w, ' '.join(g[1:])[:300] if g else 'no line'))
    print('judge: %d cases, %d as expected, %d not' % (len(want), len(want) - bad, bad))
    return 1 if bad or not want else 0

if __name__ == '__main__':
    if sys.argv[1] == 'plan': plan(Path(sys.argv[2]), Path(sys.argv[3]), int(sys.argv[4]))
    elif sys.argv[1] == 'judge': sys.exit(judge(sys.argv[2], sys.argv[3]))
    else: sys.exit(2)
