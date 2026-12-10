"""The power check of the review set M4-T1d against the product: each plant removes one rule from a scratch copy of frontend/own's
sources (an exact text of the branch; a plant whose text is not found fails, so that the table follows the code), compiles it against
the install's ir jar, runs tools/Judge1d.java with the planted classes first on the class path, and asks that some expectation of
probes1d.py or some line of expected/probes.txt differ: a plant that nothing sees is a hole in the probes. Not product code.

usage: python3 plants1d.py [--all] <set dir> <work dir> <lib dir>      (--all: every plant; else the gate's six)"""
import os, shutil, subprocess, sys
here = os.path.dirname(os.path.abspath(__file__))
root = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(here, '..', '..', '..', '..', '..'))
SRC = os.path.join(root, 'frontend', 'own', 'src', 'main', 'java', 'achates', 'own')

MA, ST, OC, SH, SC = 'MethodAnalysis.java', 'State.java', 'OwnChecker.java', 'Shape.java', 'Scan.java'
PLANTS = {
    # name: (file, old, new, what the plant removes)
    'fieldsMayEqual': (MA, "return s1 instanceof PathStep.Field f1 && s2 instanceof PathStep.Field f2 && f1.name().equals(f2.name());", "return s1 instanceof PathStep.Field && s2 instanceof PathStep.Field;", 'two field steps are two slots only when they name one field'),
    'coverSameLength': (MA, "|| p.parts().size() < q.parts().size()) {", "|| p.parts().size() != q.parts().size()) {", 'a slot covers the paths below it'),
    'daAnyBase': (MA, "return ctor && !nullable && base.isRef() && base.path().equals(THIS) && value.isRef()", "return ctor && !nullable && value.isRef()", 'DA grows only through the receiver\'s own path'),   # M6-T1e reviewer step: the text the branch gives the rule
    'rule4Off': (MA, "            if (!receiver || st.left()) rep(\"NULLABLE_FIELD\", line);", "            if (receiver && st.left()) rep(\"NULLABLE_FIELD\", line);", 'rule 4'),   # M6-T1e reviewer step: the text the branch gives the rule
    'rule5Off': (MA, "            if (!receiver || st.left()) rep(\"NULLABLE_FIELD\", line);", "            if (!receiver) rep(\"NULLABLE_FIELD\", line);", 'rule 5'),   # M6-T1e reviewer step: the text the branch gives the rule
    'rule2Off': (MA, "                if (!(chain && arg.getKey() == 0) && !st.da().containsAll(refFields)) {\n                    rep(\"NULLABLE_FIELD\", line); // rule 2", "                if (false) {\n                    rep(\"NULLABLE_FIELD\", line); // rule 2", 'rule 2'),   # M6-T1e reviewer step: the text the branch gives the rule
    'leftAnd': (ST, "return new State(out, assigned, left || other.left);", "return new State(out, assigned, left && other.left);", 'L joins by or'),   # M6-T1e reviewer step: the text the branch gives the rule
    'daUnion': (ST, "assigned.retainAll(other.da);", "assigned.addAll(other.da);", 'DA joins by intersection'),   # M6-T1e reviewer step: the text the branch gives the rule
    'retFlowOff': (MA, "                flow(result, types.get(p.name()), x.line());", "", 'class flow at a return'),
    'shapeDropsFields': (SH, "                case PathStep.Field f -> new Field(f.name());", "                case PathStep.Field f -> STAR;", 'a field step of a shape'),
    'receiverListed': (OC, "boolean receiver = ctor && k == 0;", "boolean receiver = false;", 'the receiver of a constructor is in no list'),
    'valueReturnAlias': (MA, "if ((b.isRef() || b.isMaybe()) && (b.path().root().parameter() || b.path().root().frozen()) && classes.isTracked(result)) {", "if ((b.isRef() || b.isMaybe()) && (b.path().root().parameter() || b.path().root().frozen())) {", 'a value class is returned freely'),   # M6-T1e reviewer step: the text the branch gives the rule
    'copyNoKill': (MA, "        if (classes.isValueClass(type)) {\n            if (report) facts(a).copies = true;", "        if (classes.isValueClass(type)) {\n            out = st;\n            if (report) facts(a).copies = true;", 'a copy ends the paths through its slot'),   # M6-T1e reviewer step: the text the branch gives the rule
    'moveWritesOwner': (MA, "        State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);\n        if (!reference || value.isNull() || !value.isRef()) return out;", "        State out = slot == null ? st : write(st, new CallAccess(base.path(), List.of()), line);\n        if (!reference || value.isNull() || !value.isRef()) return out;", 'a move writes the slot, not the array or object'),   # M6-T1e reviewer step: the text the branch gives the rule
    'throwReachable': (MA, "            case Ir.Throw x -> State.BOT;", "            case Ir.Throw x -> st;", 'the state after a throw is unreachable'),
    'ctorByName': (MA, "return FunctionNames.split(m.id()).name().equals(\"<init>\") && m.hasReceiver();", "return FunctionNames.split(m.id()).name().equals(\"<init>\");", 'a constructor has a receiver by the count of the parameters'),
    'narrowFieldOff': (SC, "hazards.add(Hazard.NARROW_FIELD);", "", 'the hazard narrow-field'),
    'constTypeOff': (SC, "constClasses.add(t);", "", 'a const of an open class'),
    'indexFieldPathOk': (MA, "if (!(b.isRef() && b.path().root().parameter() && b.path().parts().isEmpty())) {", "if (!(b.isRef() && b.path().root().parameter())) {", 'alen in an index only of a parameter\'s own array'),
    'readRule1Off': (MA, "if (!nullable && ctor && bb.isRef() && bb.path().equals(THIS) && !st.da().contains(f.name())) {", "if (false) {", 'a read of an unset field of the receiver'),   # M6-T1e reviewer step: the text the branch gives the rule
    'exitRule3Off': (MA, "if (ctor && !st.da().containsAll(refFields)) {", "if (false) {", 'a return with a field unset'),
    'nullFieldOff': (MA, "            if (binding.isNull() && !nullable) rep(code, line);", "            if (binding.isNull() && !nullable && !code.equals(\"NULLABLE_FIELD\")) rep(code, line);", 'a null stored into a field'),   # M6-T1e reviewer step: the text the branch gives the rule
    'valueKindOwned': (OC, "classes.isTracked(l.ret().type()) ? \"fresh\" : \"value\"", "l.ret().type() instanceof Ir.ArrayType ? \"fresh\" : \"value\"", 'returns.kind fresh for an owned object'),
    'fieldStepMentions': (MA, "if (step instanceof PathStep.Index i && Exprs.mentions(i.expr(), z)) {", "if (step instanceof PathStep.Index i ? Exprs.mentions(i.expr(), z) : true) {", 'a field step is ended by no assignment (precision only)'),
}
GATE = ['fieldsMayEqual', 'daAnyBase', 'rule5Off', 'shapeDropsFields', 'receiverListed', 'copyNoKill']

def sources(src):
    """every .java file of the scratch copy, its subpackages too (C2-T1w reviewer step: the checker gained the subpackage
    achates.own.fixpoint, and a directory is no argument of javac; the copy was whole already, the list was the top directory's)"""
    return sorted(os.path.join(d, f) for d, _, fs in os.walk(src) for f in fs if f.endswith('.java'))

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
        shutil.copytree(SRC, src); os.makedirs(cls)
        path = os.path.join(src, fname); s = open(path).read()
        if s.count(old) != 1:
            fails += 1; print('FAIL plant %s: its text occurs %d times in %s' % (name, s.count(old), fname)); continue
        open(path, 'w').write(s.replace(old, new))
        ir = [f for f in os.listdir(lib) if f.startswith('ir-') and f.endswith('.jar')][0]
        jc = subprocess.run(['javac', '-J-XX:ActiveProcessorCount=1', '-J-XX:TieredStopAtLevel=1', '-nowarn', '-cp', os.path.join(lib, ir), '-d', cls] + sources(src), capture_output=True, text=True)
        if jc.returncode != 0:
            fails += 1; print('FAIL plant %s does not compile: %s' % (name, jc.stderr[-400:])); continue
        cp = cls + ':' + tools + ':' + os.path.join(lib, '*')
        p = subprocess.run(['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-cp', cp, 'achates.own.Judge1d', probes], capture_output=True, text=True)
        out = os.path.join(scratch, 'product.txt'); open(out, 'w').write(p.stdout)
        q = subprocess.run([sys.executable, os.path.join(here, 'compare1d.py'), os.path.join(probes, 'expect.txt'), out], capture_output=True, text=True)
        exp = len([l for l in q.stdout.split('\n') if l.startswith('FAIL')])
        pinned = p.stdout != pin
        if p.returncode != 0 and not p.stdout:
            fails += 1; print('FAIL plant %s: the driver crashed and nothing was judged: %s' % (name, p.stderr[-300:])); continue
        if exp == 0 and not pinned:
            fails += 1; print('FAIL plant %-18s is seen by nothing (%s)' % (name, what))
        else:
            print('ok   plant %-18s seen: %d expectations fail%s (%s)' % (name, exp, ', the pin differs' if pinned else '', what))
        shutil.rmtree(scratch)
    print('plants1d: %d failures' % fails)
    return 1 if fails else 0

if __name__ == '__main__': sys.exit(main())
