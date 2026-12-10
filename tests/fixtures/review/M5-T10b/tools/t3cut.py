#!/usr/bin/env python3
"""Does a set's cut move at a merge? (the reviewer's check of M5-T10b1's measurement with complete traces)

    t3cut.py <before install> <after install> <trace>...

Each trace is a hint file as the gate stores it (`<jar file>\t<class entry>` lines, ReviewInstall's format). The cut of a trace (R2):
the external jars and both start scripts by their bytes; the CLI's jar (the one holding achates/cli/Main.class) by its traced class
entries and every entry that is not a class; every other project jar whole (its entries) when the trace loaded a class from it, else
absent. A project jar is one whose name starts with a module directory of the checkout and a dash (the gate's rule); the module names
are read from the after install's own project jars, so pass the checkout's modules with --modules a,b,c to be exact.
Prints, per trace, `moves` or `stays` and the first difference. Exit 0.
"""
import functools, hashlib, os, sys, zipfile

@functools.lru_cache(maxsize=None)
def entries(jar):
    out = []
    with zipfile.ZipFile(jar) as z:
        for i in z.infolist():
            out.append((i.filename, hashlib.sha256(z.read(i)).hexdigest()))
    return tuple(out)

@functools.lru_cache(maxsize=None)
def filehash(path):
    return hashlib.sha256(open(path, 'rb').read()).hexdigest()

def cut(install, trace, modules):
    lib = os.path.join(install, 'lib')
    t = set()
    for line in open(trace, encoding='utf-8'):
        line = line.rstrip('\n')
        if line:
            t.add(tuple(line.split('\t', 1)))
    jars = {j for j, _ in t}
    rows = []
    for s in ('bin/achates', 'bin/achates.bat'):
        rows.append(('raw', s, '', filehash(os.path.join(install, s))))
    for name in sorted(os.listdir(lib)):
        path = os.path.join(lib, name)
        if not any(name.startswith(m + '-') for m in modules):
            rows.append(('raw', 'lib/' + name, '', filehash(path)))
            continue
        es = entries(path)
        if any(e == 'achates/cli/Main.class' for e, _ in es):
            rows += [('cli', name, e, h) for e, h in es if not e.endswith('.class') or (name, e) in t]
        elif name in jars:
            rows += [('project', name, e, h) for e, h in es]
    return rows

def main(argv):
    modules = None
    if argv[:1] == ['--modules']:
        modules = argv[1].split(','); argv = argv[2:]
    before, after, traces = argv[0], argv[1], argv[2:]
    if modules is None:
        sys.exit('t3cut.py: --modules a,b,c is required')
    for tr in traces:
        a, b = cut(before, tr, modules), cut(after, tr, modules)
        if a == b:
            print('stays', tr)
        else:
            sa, sb = set(a), set(b)
            diff = sorted(sa ^ sb)[:3]
            print('moves', tr, '; '.join('%s %s %s' % (k, f, e) for k, f, e, _ in diff))

if __name__ == '__main__':
    main(sys.argv[1:])
