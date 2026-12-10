#!/usr/bin/env python3
"""Round 4 of review M5-T1a (F8's first repair, its cost): count the predefined attributes (JVMS 4.7, Table 4.7-B) that class files
hold below the class-file version where the table first defines them, which the pinned JVM ignores and ASM reads. Not run by
run.sh. Usage: attrs.py <dir or jar>... (directories are walked for *.class; jars are read entry by entry; a class file of version
61 or later is skipped, since no attribute is first defined later).
Measured 2026-10-09: build/fixtures (2,692 class files) and the 392 jars of /cache/gradle (219,088): none."""
import collections, os, struct, sys, zipfile

FIRST = {"StackMapTable": 50, "EnclosingMethod": 49, "Signature": 49, "SourceDebugExtension": 49, "LocalVariableTypeTable": 49,
         "RuntimeVisibleAnnotations": 49, "RuntimeInvisibleAnnotations": 49, "RuntimeVisibleParameterAnnotations": 49,
         "RuntimeInvisibleParameterAnnotations": 49, "RuntimeVisibleTypeAnnotations": 52, "RuntimeInvisibleTypeAnnotations": 52,
         "AnnotationDefault": 49, "BootstrapMethods": 51, "MethodParameters": 52, "Module": 53, "ModulePackages": 53,
         "ModuleMainClass": 53, "NestHost": 55, "NestMembers": 55, "Record": 60, "PermittedSubclasses": 61}


def attributes(b):
    """The class file's version and the names of its attributes: of the class, its fields, its methods and their Code."""
    major = struct.unpack('>H', b[6:8])[0]
    n = struct.unpack('>H', b[8:10])[0]
    at, utf, i = 10, {}, 1
    while i < n:
        t = b[at]
        if t == 1:
            length = struct.unpack('>H', b[at + 1:at + 3])[0]
            utf[i] = b[at + 3:at + 3 + length]
            at += 3 + length
        elif t in (3, 4, 9, 10, 11, 12, 17, 18):
            at += 5
        elif t in (5, 6):
            at += 9
            i += 1
        elif t in (7, 8, 16, 19, 20):
            at += 3
        elif t == 15:
            at += 4
        else:
            raise ValueError('constant pool tag %d' % t)
        i += 1
    names = []

    def table(at):
        count = struct.unpack('>H', b[at:at + 2])[0]
        at += 2
        for _ in range(count):
            ni, length = struct.unpack('>HI', b[at:at + 6])
            name = utf[ni].decode('utf-8', 'replace')
            names.append(name)
            if name == 'Code':
                p = at + 6 + 4
                p += 4 + struct.unpack('>I', b[p:p + 4])[0]
                p += 2 + 8 * struct.unpack('>H', b[p:p + 2])[0]
                table(p)
            at += 6 + length
        return at

    at += 6
    at += 2 + 2 * struct.unpack('>H', b[at:at + 2])[0]
    for _ in range(2):
        count = struct.unpack('>H', b[at:at + 2])[0]
        at += 2
        for _ in range(count):
            at = table(at + 6)
    table(at)
    return major, names


def class_files(path):
    if os.path.isdir(path):
        for d, _, fs in os.walk(path):
            for f in sorted(fs):
                if f.endswith('.class'):
                    with open(os.path.join(d, f), 'rb') as h:
                        yield h.read()
    else:
        with zipfile.ZipFile(path) as z:
            for n in z.namelist():
                if n.endswith('.class'):
                    yield z.read(n)


def main(paths):
    early, files, scanned = collections.Counter(), 0, 0
    for p in paths:
        for b in class_files(p):
            if b[:4] != b'\xca\xfe\xba\xbe':
                continue
            files += 1
            if (b[6] << 8 | b[7]) >= 61:
                continue
            scanned += 1
            major, names = attributes(b)
            for name in names:
                if name in FIRST and major < FIRST[name]:
                    early[(name, major)] += 1
    print('%d class files, %d below version 61' % (files, scanned))
    print('predefined attributes below their first version: %s' % (dict(early) if early else 'none'))


if __name__ == '__main__':
    main(sys.argv[1:])
