"""The power check of the review set M4-T16d against the product: each plant changes the leaf rule in a scratch copy of frontend/own's
sources (exact texts of the branch; a text that is not found exactly once fails, so that the table follows the code), compiles it against
the install's ir jar, runs the M4-T2b set's driver (Judge2b) with the planted classes first on the class path over the probes and the
cases that judge16d.py wrote, and asks that some expectation fail or some pinned line differ. Two plants are equivalent by the IR's own
rules and must change nothing: the method's own class (V-SIG-1 makes it the type of `this`) and the class of a `new` (V-ASG-1 makes it
the type of its local). Not product code.

usage: python3 plants16d.py [--all] <set dir> <work dir> <lib dir>      (--all: every plant; else the gate's)
       python3 plants16d.py --build <plant> <set dir> <work dir> <lib dir>  compiles one plant into <work dir>/plant-<plant>/cls and keeps it
                                                                            (run.sh's power check of judge16d.py's heap step)"""
import os, re, shutil, subprocess, sys
sys.dont_write_bytecode = True
here = os.path.dirname(os.path.abspath(__file__))
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
SRC = os.path.join(root, 'frontend', 'own', 'src', 'main', 'java', 'achates', 'own')
T2B = os.path.join(root, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools')
sys.path.insert(0, here)

TC, SC, CG = 'TypeClasses.java', 'Scan.java', 'CallGraph.java'
LEAF = 'return c != null && c.kind() == Ir.ClassKind.CLASS && c.superName().equals("java.lang.Object") && !extended.contains(name);'
PLANTS = {
    # name: ([(file, old, new), ...], what the plant changes, equivalent)
    'leafExtIgnored': ([(TC, LEAF, LEAF.replace(' && !extended.contains(name)', ''))], 'a record that names the class as super makes it open', False),
    'leafSuperIgnored': ([(TC, LEAF, LEAF.replace(' && c.superName().equals("java.lang.Object")', ''))], 'a leaf class extends java.lang.Object', False),
    'leafAnyKind': ([(TC, LEAF, LEAF.replace('c.kind() == Ir.ClassKind.CLASS', 'c.kind() != Ir.ClassKind.FINAL'))], 'a leaf class is of kind class (not abstract, not an interface)', False),
    'extendedByClassOnly': ([(TC, '            extended.add(c.superName());', '            if (c.kind() == Ir.ClassKind.CLASS) {\n                extended.add(c.superName());\n            }')],
                            'every record counts as a subclass, whatever its kind', False),
    # the plain rule's last clause since 8be33d373 (the class-name guard wraps it in parentheses; M6-T4e's reviewer step before round 1)
    'plainFinalOnly': ([(TC, '                || isLeaf(c.name()));', '                || false);')], 'a leaf class is plain', False),
    'noFieldClosure': ([(TC, '                        pending.add(t.name());', '')], 'N is closed over the fields of a class type', False),
    'noParamsLocals': ([(SC, '        types.values().forEach(s::nameType);\n', '')], 'the parameters and the locals are in N', False),
    'noResult': ([(SC, '        s.nameType(m.ret().type());\n', '')], 'the result is in N', False),
    'staticOwnClass': ([(SC, '        if (m.hasReceiver()) {\n            s.namedClasses.add(', '        if (true) {\n            s.namedClasses.add(')], 'a static method does not name its own class', False),
    'constNames': ([(SC, '                    constClasses.add(t);', '                    constClasses.add(t);\n                    namedClasses.add(t.name());')], 'the type of a const is not in N', False),
    # The two CallGraph plants keep M6's third trigger as the branch has it, and change the leaf trigger alone (M6-T4b reviewer step on
    # the sets). Since M6-T4e that trigger is the named node of promise v4 (ownership.md 8, item 7: `namesNode()`), no longer a match
    # over a closed hierarchy (`closedTree`; M6-T4e's reviewer step before round 1).
    'noLeafTrigger': ([(CG, 'if (entry.getValue().cha || entry.getValue().namesNode() || entry.getValue().namesLeaf()) {', 'if (entry.getValue().cha || entry.getValue().namesNode()) {')], 'the second trigger', False),
    'leafNotPropagated': ([(CG, 'if (entry.getValue().cha || entry.getValue().namesNode() || entry.getValue().namesLeaf()) {\n                pending.add(entry.getKey());\n            }',
                            'if (entry.getValue().cha || entry.getValue().namesNode()) {\n                pending.add(entry.getKey());\n            }\n            if (entry.getValue().namesLeaf()) {\n                self.add(entry.getKey());\n            }'),
                           (CG, '        Map<String, List<String>> callers = new HashMap<>();\n        Deque<String> pending = new ArrayDeque<>();\n        for (var entry : scans.entrySet()) {',
                            '        Map<String, List<String>> callers = new HashMap<>();\n        Deque<String> pending = new ArrayDeque<>();\n        Set<String> self = new HashSet<>();\n        for (var entry : scans.entrySet()) {'),
                           (CG, '        Set<String> needs = new HashSet<>();', '        Set<String> needs = new HashSet<>(self);')],
                          'the leaf trigger reaches the callers, directly or not', False),
    'noOwnClass': ([(SC, '        if (m.hasReceiver()) {\n            s.namedClasses.add(m.id().substring(0, m.id().indexOf(\'#\')));\n        }\n', '')], 'the own class of an instance method (equivalent: V-SIG-1)', True),
    'noNew': ([(SC, '            case Ir.New n -> namedClasses.add(n.className());', '            case Ir.New n -> { }')], 'the class of a new (equivalent: V-ASG-1)', True),
}
GATE = ['leafExtIgnored', 'noFieldClosure', 'leafNotPropagated', 'noResult']

def sources(src):
    """every .java file of the scratch copy, its subpackages too (C2-T1w reviewer step: the checker gained the subpackage
    achates.own.fixpoint, and a directory is no argument of javac; the copy was whole already, the list was the top directory's)"""
    return sorted(os.path.join(d, f) for d, _, fs in os.walk(src) for f in fs if f.endswith('.java'))

def build(name, work, lib):
    """the plant's classes in <work>/plant-<name>/cls; -> that directory, or None (the reason is printed)"""
    edits = PLANTS[name][0]
    scratch = os.path.join(work, 'plant-' + name); src = os.path.join(scratch, 'src'); cls = os.path.join(scratch, 'cls')
    if os.path.isdir(scratch): shutil.rmtree(scratch)
    shutil.copytree(SRC, src); os.makedirs(cls)
    for fname, old, new in edits:
        path = os.path.join(src, fname); s = open(path).read()
        if s.count(old) != 1:
            print('FAIL plant %s: its text occurs %d times in %s' % (name, s.count(old), fname)); return None
        open(path, 'w').write(s.replace(old, new))
    ir = [f for f in os.listdir(lib) if f.startswith('ir-') and f.endswith('.jar')][0]
    jc = subprocess.run(['javac', '-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-J-XX:+UseSerialGC', '-nowarn', '-cp', os.path.join(lib, ir), '-d', cls]
                        + sources(src), capture_output=True, text=True)
    if jc.returncode != 0:
        print('FAIL plant %s does not compile: %s' % (name, jc.stderr[-400:])); return None
    return cls

def main():
    argv = sys.argv[1:]; every = False
    if argv and argv[0] == '--build':
        name = argv[1]; setdir, work, lib = argv[2:]
        cls = build(name, work, lib)
        if cls: print(cls)
        return 0 if cls else 1
    if argv and argv[0] == '--all': every = True; argv.pop(0)
    setdir, work, lib = argv
    import judge16d
    pins = {k: open(os.path.join(setdir, 'expected', k + '.txt')).read() for k in ('probes', 'cases')}
    import cases16, docs2b
    docs2b.reset_lines()
    _, cexp = cases16.build()
    fails = 0
    for name in (list(PLANTS) if every else GATE):
        edits, what, equivalent = PLANTS[name]
        scratch = os.path.join(work, 'plant-' + name)
        cls = build(name, work, lib)
        if cls is None:
            fails += 1; continue
        cp = cls + ':' + os.path.join(work, 'cls') + ':' + os.path.join(lib, '*')
        seen = []
        rc, out, err = judge16d.driver(cp, os.path.join(work, 'probes'))
        if rc != 0 and not out:
            fails += 1; print('FAIL plant %s: the driver crashed on the probes: %s' % (name, err[-300:])); continue
        po = os.path.join(scratch, 'product.txt'); open(po, 'w').write(out)
        q = subprocess.run([sys.executable, os.path.join(T2B, 'compare2b.py'), os.path.join(work, 'probes', 'expect.txt'), po], capture_output=True, text=True)
        n = len([l for l in q.stdout.split('\n') if l.startswith('FAIL')])
        if n: seen.append('%d probe expectations' % n)
        if out != pins['probes']: seen.append('the probes\' pin')
        rc, cout, err = judge16d.driver(cp, os.path.join(work, 'cases'))
        clines = judge16d.parse(cout)[0].get('cases16', {})
        n = sum(1 for mid, e in cexp.items() if mid not in clines or not judge16d.cases16_expect(e)(clines[mid]))
        if n: seen.append('%d case expectations' % n)
        if cout != pins['cases']: seen.append('the cases\' pin')
        if equivalent:
            if seen:
                fails += 1; print('FAIL plant %-20s changes %s, though the IR makes it equivalent (%s)' % (name, ', '.join(seen), what))
            else:
                print('ok   plant %-20s changes nothing, as the IR makes it equivalent (%s)' % (name, what))
        elif not seen:
            fails += 1; print('FAIL plant %-20s is seen by nothing (%s)' % (name, what))
        else:
            print('ok   plant %-20s seen: %s (%s)' % (name, ', '.join(seen), what))
        shutil.rmtree(scratch)
    print('plants16d: %d failures' % fails)
    return 1 if fails else 0

if __name__ == '__main__':
    sys.exit(main())
