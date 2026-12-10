#!/usr/bin/env python3
"""Run seven M4-T16c faults against the new module tests, in scratch class directories.

Requires :frontend:own:test and the CLI install. The checkout and its jars stay untouched.
Usage: python3 docs/notes/own-m4-t16d-faults.py
"""
import os
from pathlib import Path
import subprocess
import tempfile
import time

ROOT = Path(__file__).resolve().parents[2]
SOURCE = ROOT / 'frontend/own/src/main/java/achates/own'
GRADLE = Path(os.environ.get('GRADLE_USER_HOME', '/cache/gradle'))
TESTS = ROOT / 'frontend/own/build/classes/java/test'
LIB = ROOT / 'frontend/cli/build/install/achates/lib'
JUNIT = []
for artifact in ['junit-jupiter-api', 'junit-platform-commons', 'opentest4j', 'apiguardian-api']:
    jars = list((GRADLE / 'caches/modules-2/files-2.1').glob(f'*/{artifact}/*/*/*.jar'))
    if len(jars) != 1:
        raise SystemExit(f'expected one installed {artifact} jar, got {jars}')
    JUNIT.append(str(jars[0]))
BASE_CP = os.pathsep.join([str(TESTS), str(LIB / '*'), *JUNIT])

# Each source replacement must have exactly one anchor. No fault is applied to a test.
FAULTS = {
    'leafext': ('everySubclassRecordMakesTheBaseOpenEvenWhenNoMethodNamesTheSubclass', [
        ('TypeClasses.java', ' && !extended.contains(name)', '')]),
    'leafsuper': ('inheritanceAbstractInterfacesOtherSuperclassesAndFieldCyclesRemainOpen', [
        ('TypeClasses.java', ' && c.superName().equals("java.lang.Object") && !extended.contains(name)', ' && !extended.contains(name)')]),
    'nocwfield': ('fieldClosureCountsUntouchedFieldsAtEveryDepthIncludingThroughValueClasses', [
        ('TypeClasses.java', 'if (c != null) {\n                for (Ir.FieldRecord f : c.fields())',
         'if (false) {\n                for (Ir.FieldRecord f : c.fields())')]),
    'nocwctor': ('leafConstructorsAndInstanceMethodsListTheWordEvenWithoutAChaCall', [
        ('Scan.java', 'types.values().forEach(s::nameType);',
         'm.params().stream().filter(p -> !MethodAnalysis.isConstructor(m) || !p.name().equals("this")).forEach(p -> s.nameType(p.type()));\n'
         '        m.locals().forEach(l -> s.nameType(l.type()));'),
        ('Scan.java', 'if (m.hasReceiver()) {', 'if (m.hasReceiver() && !MethodAnalysis.isConstructor(m)) {')]),
    'nocwlocal': ('aLeafParameterLocalResultOrNewTriggersTheWord', [
        ('Scan.java', 'types.values().forEach(s::nameType);', 'm.params().forEach(p -> s.nameType(p.type()));')]),
    'nocwcallee': ('leafNamesPropagateThroughDeepStaticCallsAndRecursiveComponents', [
        ('CallGraph.java', 'pending.addAll(callers.getOrDefault(id, List.of()));', 'pending.addAll(List.of());')]),
    'nocwdeep': ('leafNamesPropagateThroughDeepStaticCallsAndRecursiveComponents', [
        ('CallGraph.java', 'pending.addAll(callers.getOrDefault(id, List.of()));',
         'if (scans.get(id).cha || scans.get(id).namesLeaf()) {\n'
         '                    pending.addAll(callers.getOrDefault(id, List.of()));\n                }')]),
}
DRIVER = '''package achates.own;
import java.lang.reflect.InvocationTargetException;
public class LeafFaults {
    public static void main(String[] args) throws Exception {
        try {
            LeafClassesTest.class.getDeclaredMethod(args[0]).invoke(new LeafClassesTest());
        } catch (InvocationTargetException e) {
            if (args.length == 2 && e.getCause() instanceof AssertionError) {
                System.out.println("test assertion detects fault: " + e.getCause().getMessage());
                return;
            }
            throw e;
        }
        if (args.length == 2) throw new AssertionError("fault escaped the test");
    }
}
'''


def run(args):
    result = subprocess.run(args, cwd=ROOT, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if result.returncode:
        raise SystemExit(result.stdout + f'\nexit {result.returncode}: {args[0]}')
    return result.stdout.strip()


start = time.monotonic()
with tempfile.TemporaryDirectory(prefix='leaf-faults-', dir=ROOT / 'build/m4-t16d') as scratch:
    scratch = Path(scratch)
    driver = scratch / 'LeafFaults.java'
    driver.write_text(DRIVER)
    control = scratch / 'control'
    control.mkdir()
    run(['javac', '-J-XX:ActiveProcessorCount=1', '-cp', BASE_CP, '-d', str(control), str(driver)])
    for test in dict.fromkeys(test for test, _ in FAULTS.values()):
        run(['java', '-XX:ActiveProcessorCount=1', '-cp', str(control) + os.pathsep + BASE_CP, 'achates.own.LeafFaults', test])
    print('control: every targeted module test passes')
    for fault, (test, patches) in FAULTS.items():
        at = time.monotonic()
        mutant = scratch / fault
        mutant.mkdir()
        texts = {p.name: p.read_text() for p in SOURCE.glob('*.java')}
        for name, before, after in patches:
            if texts[name].count(before) != 1:
                raise SystemExit(f'{fault}: expected one {name} anchor')
            texts[name] = texts[name].replace(before, after)
        for name, content in texts.items():
            (mutant / name).write_text(content)
        classes = mutant / 'classes'
        classes.mkdir()
        run(['javac', '-J-XX:ActiveProcessorCount=1', '-cp', BASE_CP, '-d', str(classes),
             *map(str, mutant.glob('*.java')), str(driver)])
        message = run(['java', '-XX:ActiveProcessorCount=1', '-cp', str(classes) + os.pathsep + BASE_CP,
                       'achates.own.LeafFaults', test, 'expect-assertion'])
        print(f'{fault}: detected by {test} ({time.monotonic() - at:.2f}s); {message}')
print(f'7/7 faults detected, control passes; wall {time.monotonic() - start:.2f}s')
