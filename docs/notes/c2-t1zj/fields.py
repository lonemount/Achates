#!/usr/bin/env python3
# fields.py <jar>...: the instance fields of every class file of the jars (docs/ir-spec.md 2.6: a class record lists the
# instance fields the class declares, static fields not listed), as the expected-word search reads them
# (`Sem.wordsNamesLeaf.go` and `Sem.wordsNamesNode.go`, lean/AchatesExec/Sem/Words.lean: a class's object field types,
# `wordsTypeNames`, an array type giving none). Per jar it prints:
#   classes           the class files (module-info and package-info left out);
#   fields            the instance fields in all, and the most in one class;
#   object fields     the instance fields of an object type `L...;` in all (the queue entries a search that expands every
#                     class would enqueue from fields), the most in one class, and the most of one type in one class (the
#                     multiplicity of one name in a class's expansion);
#   top 2,048         the most object fields any 2,048 classes of the jar hold together (a document within the class
#                     bound holds at most 2,048 records);
#   over 255          the classes with more than 255 instance fields (the IR writer outlines such a record's fields);
#   permitted         the classes with a PermittedSubclasses attribute, and the most names in one.
# Only the class file is read; no class is loaded.
import struct, sys, zipfile, collections

def parse(b):
    if b[:4] != b'\xca\xfe\xba\xbe': return None
    n = struct.unpack('>H', b[8:10])[0]; i = 10; utf = {}; cls = {}; k = 1
    while k < n:
        t = b[i]
        if t == 1:
            ln = struct.unpack('>H', b[i+1:i+3])[0]; utf[k] = b[i+3:i+3+ln].decode('utf-8', 'replace'); i += 3 + ln
        elif t in (7, 8, 16, 19, 20):
            if t == 7: cls[k] = struct.unpack('>H', b[i+1:i+3])[0]
            i += 3
        elif t == 15: i += 4
        elif t in (3, 4, 9, 10, 11, 12, 17, 18): i += 5
        elif t in (5, 6): i += 9; k += 1
        else: raise ValueError('constant tag %d' % t)
        k += 1
    access, this = struct.unpack('>HH', b[i:i+4]); i += 6
    ni = struct.unpack('>H', b[i:i+2])[0]; i += 2 + 2 * ni
    nf = struct.unpack('>H', b[i:i+2])[0]; i += 2
    fields = []
    def attrs(i):
        na = struct.unpack('>H', b[i:i+2])[0]; i += 2; out = []
        for _ in range(na):
            an, al = struct.unpack('>HI', b[i:i+6]); out.append((utf.get(an), b[i+6:i+6+al])); i += 6 + al
        return i, out
    for _ in range(nf):
        fa, fn, fd = struct.unpack('>HHH', b[i:i+6]); i += 6
        i, _a = attrs(i)
        if not fa & 0x0008: fields.append(utf[fd])
    nm = struct.unpack('>H', b[i:i+2])[0]; i += 2
    for _ in range(nm):
        i += 6; i, _a = attrs(i)
    i, ca = attrs(i)
    permitted = 0
    for an, ab in ca:
        if an == 'PermittedSubclasses': permitted = struct.unpack('>H', ab[:2])[0]
    return utf[cls[this]], access, fields, permitted

def main():
    for jar in sys.argv[1:]:
        rows = []
        with zipfile.ZipFile(jar) as z:
            for e in z.namelist():
                if not e.endswith('.class') or e.endswith(('module-info.class', 'package-info.class')): continue
                if e.startswith('META-INF/versions/'): continue
                r = parse(z.read(e))
                if r: rows.append(r)
        obj = []; most_one = 0; most_one_at = ''; over = 0; perm = [r[3] for r in rows if r[3]]
        for name, access, fields, permitted in rows:
            o = [f for f in fields if f.startswith('L')]
            obj.append(len(o))
            if o:
                c = collections.Counter(o).most_common(1)[0][1]
                if c > most_one: most_one, most_one_at = c, name
            if len(fields) > 255: over += 1
        allf = [len(r[2]) for r in rows]
        top = sum(sorted(obj, reverse=True)[:2048])
        print(jar.rsplit('/', 1)[-1])
        print('  classes', len(rows))
        print('  fields', sum(allf), 'most in a class', max(allf) if allf else 0)
        print('  object fields', sum(obj), 'most in a class', max(obj) if obj else 0,
              'most of one type in a class', most_one, '(' + most_one_at + ')')
        print('  top 2,048 classes object fields', top)
        print('  classes over 255 fields', over)
        print('  permitted classes', len(perm), 'most names', max(perm) if perm else 0)

main()
