"""Planted faults for the checker of M4-T1d: each one switches off one part of a rule in frontend/own (the names are those of the prototype's faults,
docs/notes/ownership-m4.md section 5, where it has one), runs `:frontend:own:test`, and says which test classes fail. A fault that no test sees is a
hole in the tests.

Not product code. usage (from the repository root): python3 docs/notes/own-m4-t1d/faults.py [NAME ...]

It edits a source file in place and puts it back (from a copy in build/own-m4-t1d/) after each run, also when it is interrupted: do not run it while
anything else works on frontend/own."""
import os, re, shutil, subprocess, sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..', '..'))
SRC = os.path.join(ROOT, 'frontend', 'own', 'src', 'main', 'java', 'achates', 'own')
RESULTS = os.path.join(ROOT, 'frontend', 'own', 'build', 'test-results', 'test')
SAVE = os.path.join(ROOT, 'build', 'own-m4-t1d', 'save')

# name: (file, [(old, new)], what it switches off)
FAULTS = {
    'noctorexit': ('MethodAnalysis.java', [('if (ctor && !st.da().containsAll(refFields)) {', 'if (false) {')], 'the check at a constructor\'s return (DA rule 3)'),
    'noctorread': ('MethodAnalysis.java', [('&& bb.path().equals(THIS) && !st.da().contains(f.name())) {', '&& false) {')], 'the read of an unset field (DA rule 1)'),
    'noleak': ('MethodAnalysis.java', [('if (!st.da().containsAll(refFields)) {\n                rep("NULLABLE_FIELD", line); // rule 2', 'if (false) {\n                rep("NULLABLE_FIELD", line); // rule 2')],
               'the copy of the receiver before every field is assigned (rule 2)'),
    'daunion': ('State.java', [('both.retainAll(o.da);', 'both.addAll(o.da);')], 'DA joins by union'),
    'nofieldnull': ('MethodAnalysis.java', [('if (bt.isNull()) {\n                    rep("NULLABLE_FIELD", line); // a field never holds null in the model\n                    return st;\n                }', 'if (bt.isNull()) {\n                    return st;\n                }'),
                                              ('Binding bt = use(t.name(), st, a, line, "NULLABLE_FIELD");', 'Binding bt = use(t.name(), st, a, line, "NULL_ELEMENTS");')],
                    'a null or maybe-null value stored into a field'),
    'nofieldconst': ('MethodAnalysis.java', [('case Ir.Const k -> {\n                rep("NULLABLE_FIELD", line);\n                return st;\n            }', 'case Ir.Const k -> {\n                return st;\n            }')],
                     'const null stored into a field'),
    'norewrite': ('MethodAnalysis.java', [('ps.add(rewrite ? q.append(p.steps()) : p);', 'ps.add(p);')], 'the rewrite of the bindings at a move'),
    'nomovewrite': ('MethodAnalysis.java', [('        Path q = owner.plus(step);\n        write(q);', '        Path q = owner.plus(step);')], 'the write of a move (the parameter is not in writes)'),
    'nokillmove': ('MethodAnalysis.java', [('            boolean covered = false;\n            for (Path p : b.paths()) {\n                if (!p.root().equals(moved) && covered(q, p)) {\n                    covered = true;\n                }\n            }\n            Binding killed = covered ? b.makeStale() : b;',
                                              '            boolean covered = false;\n            Binding killed = b;')], 'the paths a move covers (event 2)'),
    'nokillcopy': ('MethodAnalysis.java', [('        State out = killCovered(st, slot, null);', '        State out = st;')], 'the paths a copy into a value-class slot covers'),
    'coverexact': ('MethodAnalysis.java', [('            return true;\n        }\n        return s1 instanceof PathStep.Field f1', '            return i1.equals(i2);\n        }\n        return s1 instanceof PathStep.Field f1')],
                   '"may equal" is expression equality'),
    'coverfield': ('MethodAnalysis.java', [('return s1 instanceof PathStep.Field f1 && s2 instanceof PathStep.Field f2 && f1.name().equals(f2.name());', 'return s1 instanceof PathStep.Field && s2 instanceof PathStep.Field;')],
                   'two field steps may equal each other whatever the field (too strong: only precision)'),
    'noleft': ('MethodAnalysis.java', [('            } else if (st.left()) {\n                rep("NULLABLE_FIELD", line); // rule 5', '            } else if (false) {\n                rep("NULLABLE_FIELD", line); // rule 5')],
               'the flag L: a field written after the receiver left (rule 5)'),
    'noleave': ('MethodAnalysis.java', [('            out = out.leaves();', '            out = out;')], 'the receiver leaving sets L'),
    'ljoin': ('State.java', [('return new State(Collections.unmodifiableMap(n), d, left || o.left);', 'return new State(Collections.unmodifiableMap(n), d, left && o.left);')], 'L joins by and'),
    'nobase': ('MethodAnalysis.java', [('            if (!ownReceiver) {\n                rep("NULLABLE_FIELD", line); // rule 4', '            if (false) {\n                rep("NULLABLE_FIELD", line); // rule 4')],
               'the base rule: a store into a field of a value class through anything but a constructor\'s own receiver (rule 4)'),
    'noaliasstore': ('MethodAnalysis.java', [('                    rep("ALIAS_STORE", line);\n                    out = st;', '                    out = st;'),
                                                ('                if (!freshRoot) {\n                    rep("ALIAS_STORE", line);\n                    return st;\n                }', '                if (!freshRoot) {\n                    return st;\n                }')],
                     'ALIAS_STORE'),
    'noaliasreturn': ('MethodAnalysis.java', [('if (b.isRef() && b.path().root().parameter() && classes.isTracked(result)) {', 'if (false) {')], 'ALIAS_RETURN'),
    'valuealiasreturn': ('MethodAnalysis.java', [('classes.isTracked(result)) {', 'result.isReference()) {')], 'a value class may be returned (too strong: only precision)'),
    'nojoin': ('MethodAnalysis.java', [('        if (b.stale() || b.paths().size() >= 2) {\n            rep("AMBIGUOUS_PATH", line);\n        }', '')], 'a use of a binding with two paths or a stale one'),
    'nomaybenull': ('MethodAnalysis.java', [('        if (b.nullable() && !b.paths().isEmpty()) {\n            rep(maybeNullCode, line);\n        }', '')], 'a use of a maybe-null binding'),
    'nokillassign': ('MethodAnalysis.java', [('return st.mapAll(b -> stepsMention(b, z) ? b.makeStale() : b);', 'return st;')], 'the paths an assignment ends (event 1)'),
    'noindexok': ('MethodAnalysis.java', [('        boolean[] ok = {true};\n        Exprs.forEachAlen(e, x -> {\n            Binding b = st.get(x);\n            if (!(b.isRef() && b.path().root().parameter() && b.path().steps().isEmpty())) {\n                ok[0] = false;',
                                             '        boolean[] ok = {true};\n        Exprs.forEachAlen(e, x -> {\n            Binding b = st.get(x);\n            if (false) {\n                ok[0] = false;')], 'the rule for alen in an index'),
    'noda': ('MethodAnalysis.java', [('return ctor && bb.path().equals(THIS) ? out.assigned(place.name()) : out;', 'return out;')], 'a store into a field of the receiver puts the field in DA'),
    'dathisanypath': ('MethodAnalysis.java', [('return ctor && bb.path().equals(THIS) ? out.assigned(place.name()) : out;', 'return ctor ? out.assigned(place.name()) : out;')],
                      'DA by any base, not the path of the receiver'),
    'noflow': ('MethodAnalysis.java', [('if (place instanceof Ir.ClassType p && value instanceof Ir.ClassType v && !p.equals(v)) {', 'if (false) {')], 'class flow'),
    'novaluector': ('MethodAnalysis.java', [('this.valueCtor = ctor && classes.isValueClass(receiver);', 'this.valueCtor = false;')], 'a constructor of a value class is one (rules 2 and 5)'),
    'ctorbyname': ('MethodAnalysis.java', [('return FunctionNames.split(m.id()).name().equals("<init>") && m.hasReceiver();', 'return FunctionNames.split(m.id()).name().equals("<init>");')],
                   'the receiver is found by the count of parameters'),
    'valuewrites': ('OwnChecker.java', [('                if (classes.isValueClass(p.type())) {', '                if (false) {')], 'the defect check: a parameter of a value class is never in writes'),
    'ctorreceiverlist': ('OwnChecker.java', [('boolean receiver = ctor && k == 0;', 'boolean receiver = false;')], 'the receiver of a constructor is in no list'),
    'nothisinassumes': ('OwnChecker.java', [('if (p.type().isReference() && !receiver) {', 'if (p.type() instanceof Ir.ArrayType && !receiver) {')], 'an object parameter has the words of a reference parameter'),
    'ctorkind': ('OwnChecker.java', [('(ctor ? "fresh" : "void")', '"void"')], 'returns.kind is fresh for a constructor'),
    'objectkind': ('OwnChecker.java', [('classes.isTracked(l.ret().type()) ? "fresh" : "value"', 'l.ret().type() instanceof Ir.ArrayType ? "fresh" : "value"')], 'returns.kind is fresh for an owned object'),
    'nonarrowfield': ('Scan.java', [('hazards.add(Hazard.NARROW_FIELD);', '')], 'the hazard narrow-field'),
    'noconsttype': ('Scan.java', [('constClasses.add(t);', '')], 'a const of an open class is UNSUPPORTED_TYPE'),
    'newnotalloc': ('Scan.java', [(' || x.value() instanceof Ir.New) {', ') {')], 'a new is an allocation statement with a number'),
    'copyfact': ('MethodAnalysis.java', [('            facts(a).copies = true;', '')], 'the resolution says that a store is a copy'),
    'throwreach': ('MethodAnalysis.java', [('            case Ir.Throw x -> State.BOT;', '            case Ir.Throw x -> st;')], 'the state after a throw is unreachable'),
}


def run_tests():
    p = subprocess.run(['./gradlew', ':frontend:own:test', '--console=plain', '-q', '--continue'], cwd=ROOT, capture_output=True, text=True)
    failed = {}
    for f in os.listdir(RESULTS):
        if not f.endswith('.xml'):
            continue
        s = open(os.path.join(RESULTS, f)).read()
        for m in re.finditer(r'<testcase name="([^"]+)" classname="([^"]+)"[^>]*>\s*<failure', s):
            failed.setdefault(m.group(2).split('.')[-1], []).append(m.group(1))
    return p.returncode, p.stdout + p.stderr, failed


def main():
    names = sys.argv[1:] or list(FAULTS)
    os.makedirs(SAVE, exist_ok=True)
    unseen = []
    for name in names:
        fname, edits, what = FAULTS[name]
        path = os.path.join(SRC, fname)
        shutil.copy(path, os.path.join(SAVE, fname))
        try:
            s = open(path).read()
            for old, new in edits:
                if s.count(old) != 1:
                    print('%-18s the text to change occurs %d times in %s: %r' % (name, s.count(old), fname, old[:70]))
                    raise SystemExit(2)
                s = s.replace(old, new)
            open(path, 'w').write(s)
            rc, out, failed = run_tests()
        finally:
            shutil.copy(os.path.join(SAVE, fname), path)
        if failed:
            n = sum(len(v) for v in failed.values())
            print('%-18s seen by %d tests in %s  (%s)' % (name, n, ', '.join(sorted(failed)), what))
        elif rc != 0:
            print('%-18s the build failed: %s' % (name, out[-300:].replace('\n', ' ')))
            unseen.append(name)
        else:
            print('%-18s NOT SEEN  (%s)' % (name, what))
            unseen.append(name)
        sys.stdout.flush()
    print('not seen:', unseen)
    return 1 if unseen else 0


if __name__ == '__main__':
    sys.exit(main())
