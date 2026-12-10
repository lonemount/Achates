"""The power check of the review set M4-T2b against the product: each plant removes one rule of calls from a scratch copy of the one file
of frontend/own's sources it names (an exact text of the branch; a plant whose text is not found once fails, so that the table follows the
code), compiles that file against the install's jars, runs tools/Judge2b.java with the planted classes first on the class path over the
probes of probes2b.py, and asks that some expectation or some line of expected/probes.txt differ: a plant that nothing sees is a hole in
the probes. Not product code.

M12-S3a (P8 of the test review, docs/notes/m12-s3-test-review.md): a plant edits one statement of one file, so that file alone is compiled
(the classes it declares, nested ones too) and every other class of achates.own is the install's own jar's, which the gate's install step
built from the same sources; before, each plant copied and compiled all of frontend/own's sources (27 files) for it. A plant that changed
a signature or a constant another file compiles in would need the old form: none of the table does (each replaces text inside a method body).

usage: python3 plants2b.py [--all] <set dir> <work dir> <lib dir>      (--all: every plant, --deep; else the gate's four)"""
import os, shutil, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__))
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
SRC = os.path.join(root, 'frontend', 'own', 'src', 'main', 'java', 'achates', 'own')

MA, OC, CG, CA, SU = 'MethodAnalysis.java', 'OwnChecker.java', 'CallGraph.java', 'CallAccess.java', 'Summary.java'
PLANTS = {
    # name: (file, old, new, what the plant removes)
    'rule3aOff': (MA, '            rep("ALIAS_ARGS", line); // 3a: a written place is reached through another parameter\n', '', 'rule 3 (a): a written place reached through another argument'),
    'rule3bOff': (MA, '                    rep("ALIAS_ARGS", line); // 3b: two overlapping write-backs\n', '', 'rule 3 (b): two written arguments that overlap'),
    'valuesInRule3': (MA, 'if (j == k || !classes.isTracked(params.get(j))) {', 'if (j == k) {', 'the arguments of value classes are left out of rule 3 (precision)'),
    'callNoKill': (MA, '                out = write(out, effect, line);\n', '                write(out, effect, line);\n', 'rule 4: a write of the callee ends the paths it covers'),   # M6-T1e reviewer step: the write rule's one function (shape kept, nothing ended)
    'callNoWrite': (MA, '                out = write(out, effect, line);\n', '                out = out.invalidate(effect::covers);\n', 'rule 4: the callee\'s writes are the caller\'s'),   # M6-T1e reviewer step: the end of the paths kept, no shape
    'callNoRead': (MA, '                if (report && effect != null) {\n                    reads.add(effect);\n                }\n', '', 'rule 4: the callee\'s reads are the caller\'s'),
    'starIsNoIndex': (CA, '        return true; // [*] with an index or another [*]', '        return a instanceof Shape.Star && b instanceof Shape.Star;', 'a [*] of a summary may equal every index'),
    'overlapSameLength': (CA, '        if (!argument.root().equals(other.argument.root())) {\n            return false;\n        }', '        if (!argument.root().equals(other.argument.root()) || size() != other.size()) {\n            return false;\n        }', 'two paths may overlap for as many steps as the shorter has'),
    'oneRound': (OC, '                } while (changed);', '                } while (false);', 'the rounds of a component until no summary changes'),
    'sccReplace': (SU, '        Set<Shape> r = new TreeSet<>(reads);\n        Set<Shape> w = new TreeSet<>(writes);', '        Set<Shape> r = new TreeSet<>();\n        Set<Shape> w = new TreeSet<>();', 'a summary is the union of every round'),
    'callersFirst': (CG, '        Collections.reverse(components);\n        return components;', '        return components;', 'components callees first'),
    'cwDirectOnly': (CG, '                pending.addAll(callers.getOrDefault(id, List.of()));\n', '', 'closed_world over the closure of the callees'),
    'cwNever': (OC, '        if (closedWorld) {\n            as.add("closed_world");', '        if (false) {\n            as.add("closed_world");', 'the word closed_world'),
    'budgetPerRound': (OC, 'lifted, summaries, budgets.get(id), MethodAnalysis.MAX_DEPTH);', 'lifted, summaries, new MethodAnalysis.Budget(MethodAnalysis.MAX_STEPS), MethodAnalysis.MAX_DEPTH);', 'the limit counts every round (section 1)'),
    'callRule2Off': (MA, 'if (!(chain && arg.getKey() == 0) && !st.da().containsAll(refFields)) {', 'if (false) {', 'rule 2 at a call: the receiver passed before DA is complete'),
    'callLeaveOff': (MA, '                leaves |= valueCtor;\n', '', 'a call that takes the receiver of a value class is a leave (L)'),
    'chainRule5Off': (MA, 'if (chain && valueCtor && st.left()) {', 'if (false) {', 'rule 5 at this(...)'),
    'chainNoDA': (MA, '                out = out.assigned(field);\n', '', 'this(...) assigns every field (DA)'),
    'resultFlowOff': (MA, '                flow(types.get(x.local()), result, x.line());\n', '', 'the class flow of a result'),
    'argFlowOff': (MA, '                flow(param, types.get(x.name()), line);\n', '', 'the class flow of an argument'),
    'nullArgOff': (MA, '                if (b.isNull()) {\n                    if (!nullable) rep("NULL_ELEMENTS", line);\n                } else if (b.isRef() || b.isMaybe()) {', '                if (b.isNull()) {\n                } else if (b.isRef() || b.isMaybe()) {', 'a Null argument'),   # M6-T1e reviewer step: the text of 5.0's boundary
    'constArgOff': (MA, '            } else if (e instanceof Ir.Const) {\n                if (!SlotFlags.nullable(callee == null ? null : callee.ordinaryParams().get(k))) rep("NULL_ELEMENTS", line);', '            } else if (e instanceof Ir.Const) {', 'a const null argument'),   # M6-T1e reviewer step: the text of 5.0's boundary; M12-S3a: on the line c2963f941 (M6-T3b) moved (params() became ordinaryParams(); the plant's text was in the file 0 times, and --deep failed on it)
    'scalarArgAlenOff': (MA, '                alens(e, st, a, line);\n            } else if (e instanceof Ir.Const) {', '            } else if (e instanceof Ir.Const) {', 'the alen of a scalar argument'),
    'resultIsParam': (MA, '                    out = allocate(x.local(), List.of(), x.line(), a, out, SlotFlags.nullable(callee == null ? null : callee.ret()));', '                    out = out.with(x.local(), Binding.ref(new Path(Root.param(0), List.of())));', 'a reference result is a root of its own (rule 6)'),   # M6-T1e reviewer step: the nullable result's argument
}
GATE = ['rule3aOff', 'callNoKill', 'oneRound', 'callLeaveOff']

def main():
    argv = sys.argv[1:]; every = False
    if argv and argv[0] == '--all': every = True; argv.pop(0)
    setdir, work, lib = argv
    probes = os.path.join(work, 'probes'); tools = os.path.join(work, 'cls')
    pin = open(os.path.join(setdir, 'expected', 'probes.txt')).read()
    fails = 0
    for name in (list(PLANTS) if every else GATE):
        fname, old, new, what = PLANTS[name]
        scratch = os.path.join(work, 'plant-' + name); src = os.path.join(scratch, 'src'); cls = os.path.join(scratch, 'cls')
        if os.path.isdir(scratch): shutil.rmtree(scratch)
        os.makedirs(src); os.makedirs(cls); shutil.copy(os.path.join(SRC, fname), src)
        path = os.path.join(src, fname); s = open(path).read()
        if s.count(old) != 1:
            fails += 1; print('FAIL plant %s: its text occurs %d times in %s' % (name, s.count(old), fname)); continue
        open(path, 'w').write(s.replace(old, new))
        jc = subprocess.run(['javac', '-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-nowarn', '-cp', os.path.join(lib, '*'), '-d', cls, path], capture_output=True, text=True)
        if jc.returncode != 0:
            fails += 1; print('FAIL plant %s does not compile: %s' % (name, jc.stderr[-400:])); continue
        cp = cls + ':' + tools + ':' + os.path.join(lib, '*')
        p = subprocess.run(['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-Xss64m', '-cp', cp, 'achates.own.Judge2b', probes], capture_output=True, text=True)
        out = os.path.join(scratch, 'product.txt'); open(out, 'w').write(p.stdout)
        q = subprocess.run([sys.executable, os.path.join(here, 'compare2b.py'), os.path.join(probes, 'expect.txt'), out], capture_output=True, text=True)
        exp = len([l for l in q.stdout.split('\n') if l.startswith('FAIL')])
        pinned = p.stdout != pin
        if p.returncode != 0 and not p.stdout:
            fails += 1; print('FAIL plant %s: the driver crashed and nothing was judged: %s' % (name, p.stderr[-300:])); continue
        if exp == 0 and not pinned:
            fails += 1; print('FAIL plant %-18s is seen by nothing (%s)' % (name, what))
        else:
            print('ok   plant %-18s seen: %d expectations fail%s (%s)' % (name, exp, ', the pin differs' if pinned else '', what))
        shutil.rmtree(scratch)
    print('plants2b: %d failures' % fails)
    return 1 if fails else 0

if __name__ == '__main__': sys.exit(main())
