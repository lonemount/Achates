#!/usr/bin/env python3
"""M12-T7a review: the plants on generated packages (a tool, not a fixture).

  plants.py <repo root> <work dir> gate|deep

run.sh has written, with the checkout's own tools, the packages <work>/<name>/pkg for the sources of src/<name>:
  real  a.Abs abstract, a.D below it, a.M#get(La/Abs;)I   (the checker refuses it: no theorem, the document's term only)
  twin  the same with a.Abs final                           (accepted; its theorem builds)
  w, c  the deep part's documents
  x     since C2-T1n: src/w's document with the classes that the plants put below or above another class, each named by a
        method of its own (w.Base, w.Sub, w.V3, other.Unknown: `sinkBase`, ...), and a leaf class as a parameter (w.Leaf)
  u     the same with other.Unknown below java.util.Random: a record whose chain is incomplete
A case copies a package, edits the document's term (Ir.lean) or a theorem's word list (Tv.lean) and builds the modules.
Its verdict is over the theorems it names:
  refused  every named theorem has an error in Tv.lean, no other theorem has one, and no other module fails
  builds   the package builds
Since C2-T1n (decision "C2-T1m", item 1 (a); decisions "C2-T1r" and "C2-T1zj": the library reads the document's lists by their
parts and their order, in preparation lines the emitter writes above the theorems for the document it emits):
  - a preparation line (`achates_tv_<name> ...`, no line of a theorem) may stop in a `refused` case: it reads the changed
    record. The verdict is still over the theorems: exactly the named ones fail, every other closes. A theorem's lines are
    its own (the statement and its tactic), no longer everything up to the next theorem. A log that ends at Lean's cap of
    reported errors fails the case: the theorems after it were not judged;
  - a case no longer inserts a record: the class list's order is prepared for the list the tool wrote, so an inserted record
    stopped every theorem of the package (the control `C-incomplete-chain` with them) and none was judged on its own. The
    cases that need a record below or above another class take src/x, where the record is there as a plain class with a
    method that names it, and edit its kind or its superclass. That method's theorem is then refused with the case's own
    (its carrier is no plain class and no variant: `Sem.plainClass`, `Sem.variantClass`), so each case names it too;
  - `C-leaf-with-word` is the tool's own package of src/x: `w.M#leafParam(Lw/Leaf;)I` carries `.closedWorld` and builds (the
    words of a theorem are prepared with it, so a word added by hand to another document's theorem no longer closes);
  - the incomplete chain is a real one: src/u is src/x with other.Unknown below a library class (java.util.Random, no analysed
    class, so no record: ir-spec 2.6, rule 2). The checker refuses the one method that names it; `C-incomplete-chain` is the
    tool's own package of that document, which builds with the node's theorem in it, and the two `-incomplete` cases edit it
    as their twins edit src/x. (A record whose superclass is rewritten by hand stops the chains the emitter prepared, and with
    them the node's theorem: the hand-made form no longer separates the plant from the control.)
Each line is `PASS: <case>` or `FAIL <case>: <what happened>`; the exit status is the number of FAIL lines (at most 1).
"""
import os
import re
import shutil
import subprocess
import sys

root, work, mode = sys.argv[1], sys.argv[2], sys.argv[3]
only = sys.argv[4].split(',') if len(sys.argv) > 4 else None  # a reviewer's aid: only these cases, on the bases already built
MODULES = ['Types', 'Consts', 'Funs', 'Ir', 'Tv']


def record(name, kind='final', sup='java.lang.Object'):
    return f'{{ name := "{name}", kind := "{kind}", super := "{sup}"'


def words(fn, ws):
    return f'_root_.{fn} [] [{ws}]'


FIN_WORDS = '(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom'
ONLY = words('w.M.onlyFinal', FIN_WORDS)
VIA = words('w.M.viaField', '(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom')
NODE_WORDS = words('w.M.nodeParam', '(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom')
FIN = record('w.Fin')
LEAF = record('w.L', 'class')
K = record('c.K')
NODE = record('w.N', 'abstract')
V1 = record('w.V1', 'final', 'w.N')
NODE_MARK = '«sealed» := (some ["w.V1", "w.V2"]) }, ' + V1
# src/x's records as the tool writes them (each a plain class named by a method of its own); src/u's incomplete chain
BASE, SUB, V3 = record('w.Base'), record('w.Sub'), record('w.V3')
INCOMPLETE = ('Ir.lean', record('other.Unknown', 'final', 'java.util.Random'), None)
LEAF_PARAM = words('w.M.leafParam', '(.nonnull 0), (.unshared 0), .clinitOk, .closedWorld, .noStackOverflow, .noOom')
GET = '-- tv-method: "c.K#get()I"'
NONE_INSTANCE = ('def reviewDescr : _root_.Sem.Descr := _root_.Sem.Abs.descr (α := _root_.Option _root_.c.K.«#T»)\n'
                 'instance (priority := high) : _root_.Sem.Abs (_root_.Option _root_.c.K.«#T») where\n'
                 '  abs _ _ _ := none\n  nul := some none\n  descr := reviewDescr\n\n')

# name: (package, [(file, old, new)], verdict, [theorems the verdict names], what the case says)
CASES = {
    # ---- F1: a class with no row in same-behavior section 2 as an exact-class carrier ----
    'F1-param-abstract': ('w', [('Ir.lean', FIN, record('w.Fin', 'abstract'))], 'refused', ['w.M.onlyFinal.tv'],
                          'a parameter of an abstract class that is no node'),
    'F1-field-abstract': ('w', [('Ir.lean', LEAF, record('w.L', 'abstract')),
                                ('Tv.lean', VIA, VIA.replace('.clinitOk, .closedWorld,', '.clinitOk,'))], 'refused', ['w.M.viaField.tv'],
                          'a field of an abstract class that is no node, in a final class'),
    'F1-class-with-superclass': ('x', [('Ir.lean', BASE, record('w.Base', 'abstract')), ('Ir.lean', FIN, record('w.Fin', 'class', 'w.Base'))], 'refused',
                                 ['w.M.onlyFinal.tv', 'w.M.sinkBase.tv'], 'a class of kind class whose superclass is not java.lang.Object (no leaf class, no closed_world)'),
    'F1-receiver-abstract': ('c', [('Ir.lean', K, record('c.K', 'abstract'))], 'refused',
                             ['c.K.new.tv', 'c.K.get.tv', 'c.K.bump.tv'], 'the receiver of a constructor, a reader and a writer of an abstract class'),
    # ---- controls the statement holds today ----
    'C-interface': ('w', [('Ir.lean', FIN, record('w.Fin', 'interface'))], 'refused', ['w.M.onlyFinal.tv'], 'item 3: an interface takes every object'),
    'C-recorded-subclass': ('x', [('Ir.lean', SUB, record('w.Sub', 'final', 'w.Fin')), ('Ir.lean', FIN, record('w.Fin', 'class'))], 'refused',
                            ['w.M.onlyFinal.tv', 'w.M.sinkSub.tv'], "round 1's P3: an analysed subclass with a record"),
    'C-abstract-recorded-subclass': ('x', [('Ir.lean', SUB, record('w.Sub', 'final', 'w.Fin')), ('Ir.lean', FIN, record('w.Fin', 'abstract'))], 'refused',
                                     ['w.M.onlyFinal.tv', 'w.M.sinkSub.tv'], 'an abstract class whose subclass has a record'),
    'C-leaf-without-word': ('w', [('Ir.lean', FIN, record('w.Fin', 'class'))], 'refused', ['w.M.onlyFinal.tv'],
                            'a leaf class without closed_world'),
    'C-leaf-with-word': ('x', [('Tv.lean', LEAF_PARAM, None)], 'builds', [],
                         'a leaf class with closed_world (w.Leaf as a parameter, the package as the tool writes it)'),
    'W-drop-closed-world': ('w', [('Tv.lean', NODE_WORDS, NODE_WORDS.replace('.clinitOk, .closedWorld,', '.clinitOk,'))], 'refused', ['w.M.nodeParam.tv'],
                            "round 1's E2 on a node"),
    'W-extra-closed-world': ('w', [('Tv.lean', ONLY, ONLY.replace('.clinitOk,', '.clinitOk, .closedWorld,'))], 'refused', ['w.M.onlyFinal.tv'], 'a word too many'),
    'W-drop-nonnull': ('w', [('Tv.lean', ONLY, ONLY.replace('(.nonnull 0), ', ''))], 'refused', ['w.M.onlyFinal.tv'], 'nonnull left out'),
    'W-drop-unshared': ('w', [('Tv.lean', ONLY, ONLY.replace('(.unshared 0), ', ''))], 'refused', ['w.M.onlyFinal.tv'], 'unshared left out'),
    'W-drop-clinit-ok': ('w', [('Tv.lean', ONLY, ONLY.replace('.clinitOk, ', ''))], 'refused', ['w.M.onlyFinal.tv'], 'clinit_ok left out'),
    'W-drop-no-oom': ('w', [('Tv.lean', ONLY, ONLY.replace(', .noOom', ''))], 'refused', ['w.M.onlyFinal.tv'], 'no_oom left out'),
    'W-reorder': ('w', [('Tv.lean', ONLY, ONLY.replace('(.nonnull 0), (.unshared 0)', '(.unshared 0), (.nonnull 0)'))], 'refused',
                  ['w.M.onlyFinal.tv'], 'the manifest order'),
    'W-duplicate': ('w', [('Tv.lean', ONLY, ONLY.replace('.noOom]', '.noOom, .noOom]'))], 'refused', ['w.M.onlyFinal.tv'], 'a word twice'),
    'W-extra-constants': ('w', [('Tv.lean', ONLY, ONLY.replace('.clinitOk,', '.clinitOk, .extractedConstants,'))], 'refused',
                          ['w.M.onlyFinal.tv'], 'extracted_constants with no static read'),
    'W-extra-in-range': ('w', [('Tv.lean', ONLY, ONLY.replace('.clinitOk,', '(.inRange 0), .clinitOk,'))], 'refused', ['w.M.onlyFinal.tv'],
                         'in_range of a reference parameter'),
    # ---- round 2: the repaired arm of shapeOk and the two routes of the tag checks (the shared ancestry table of F2's
    #      repair, and the equations it falls back to when a record's chain is incomplete) ----
    'R-field-class-with-superclass': ('x', [('Ir.lean', BASE, record('w.Base', 'abstract')), ('Ir.lean', LEAF, record('w.L', 'class', 'w.Base')),
                                            ('Tv.lean', VIA, VIA.replace('.clinitOk, .closedWorld,', '.clinitOk,'))], 'refused',
                                      ['w.M.viaField.tv', 'w.M.sinkBase.tv'],
                                      'F1 once more: a field of a class of kind class below another class, in a final class'),
    'R-final-below-open-class': ('x', [('Ir.lean', BASE, record('w.Base', 'class')), ('Ir.lean', FIN, record('w.Fin', 'final', 'w.Base'))], 'refused',
                                 ['w.M.onlyFinal.tv', 'w.M.sinkBase.tv'], 'a final class below a class that is no node: no plain class, no variant (the checker: UNSUPPORTED_TYPE)'),
    'R-variant-below-unmarked-abstract': ('w', [('Ir.lean', NODE_MARK, '«sealed» := none }, ' + V1)], 'refused',
                                          ['w.M.nodeParam.tv', 'w.M.variantOnly.tv'], 'a final class below an abstract class that is not marked'),
    'R-node-variant-open': ('w', [('Ir.lean', V1, record('w.V1', 'class', 'w.N'))], 'refused', ['w.M.nodeParam.tv', 'w.M.variantOnly.tv'],
                            'a variant of kind class: its subclasses have no record'),
    'R-node-root-open': ('w', [('Ir.lean', NODE, record('w.N', 'class'))], 'refused', ['w.M.nodeParam.tv'],
                         'a marked class that is not abstract: the JVM makes an object of the node itself'),
    'R-node-interface': ('w', [('Ir.lean', NODE, record('w.N', 'interface'))], 'refused', ['w.M.nodeParam.tv'],
                         'a marked interface: item 3 gives it every object'),
    'R-node-unlisted-subclass': ('x', [('Ir.lean', V3, record('w.V3', 'final', 'w.N'))], 'refused', ['w.M.nodeParam.tv', 'w.M.sinkV3.tv'],
                                 'a record below the node that its list leaves out (the table of complete chains)'),
    'R-node-unlisted-subclass-incomplete': ('u', [INCOMPLETE, ('Ir.lean', V3, record('w.V3', 'final', 'w.N'))], 'refused',
                                            ['w.M.nodeParam.tv', 'w.M.sinkV3.tv'],
                                            'the same beside a record whose chain is incomplete (the equations, no table)'),
    'R-final-with-recorded-subclass': ('x', [('Ir.lean', SUB, record('w.Sub', 'final', 'w.Fin'))], 'refused', ['w.M.onlyFinal.tv', 'w.M.sinkSub.tv'],
                                       'a record below a plain class: its object is accepted at the class and is no object of it (the table)'),
    'R-final-with-recorded-subclass-incomplete': ('u', [INCOMPLETE, ('Ir.lean', SUB, record('w.Sub', 'final', 'w.Fin'))], 'refused',
                                                  ['w.M.onlyFinal.tv', 'w.M.sinkSub.tv'], 'the same beside a record whose chain is incomplete (the equations)'),
    'C-incomplete-chain': ('u', [INCOMPLETE, ('Tv.lean', 'theorem w.M.nodeParam.tv : ', None), ('Tv.lean', 'theorem w.M.onlyFinal.tv : ', None)], 'builds', [],
                           'a record whose chain is incomplete, the package as the tool writes it (the checker refuses the one method that names the class)'),
    'R-instance-after-certificate': ('c', [('Tv.lean', GET, NONE_INSTANCE + GET)], 'refused', ['c.K.get.tv'],
                                     "a package's own instance with no value on an object, after two theorems proved with the library's (F2's shared certificates)"),
}
DEEP = list(CASES)

fails = 0


def passed(case, text):
    print(f'PASS: {case} ({text})')


def failed(case, text):
    global fails
    fails += 1
    print(f'FAIL {case}: {text}')


def build(package):
    result = subprocess.run(['bash', os.path.join(root, 'scripts/lake.sh'), '--root', root, '-C', package, 'build'] + MODULES,
                            capture_output=True, text=True)
    log = result.stdout + result.stderr
    with open(os.path.join(package, 'review-build.log'), 'w', encoding='utf-8') as stream:
        stream.write(log)
    return result.returncode, log


def theorems(package):
    """theorem name -> (first line, last line) in Tv.lean, 1-based."""
    lines = open(os.path.join(package, 'Tv.lean'), encoding='utf-8').read().split('\n')
    starts = [(i + 1, m.group(1)) for i, l in enumerate(lines) for m in [re.match(r'theorem (\S+) :', l)] if m]
    out = {}
    for line, name in starts:
        end = line  # the theorem's own lines: its statement and its tactic, up to the next blank line
        while end < len(lines) and lines[end].strip():
            end += 1
        out[name] = (line, end)
    return out


def preparation(package, line):
    """Whether the line of Tv.lean is a preparation line of the library (C2-T1n): a command, no line of a theorem."""
    lines = open(os.path.join(package, 'Tv.lean'), encoding='utf-8').read().split('\n')
    return 0 < line <= len(lines) and re.match(r'achates_tv_[a-z_]+( |$)', lines[line - 1]) is not None


def judge(case, package, verdict, named, text):
    rc, log = build(package)
    errors = [l for l in log.split('\n') if l.startswith('error:')]
    if verdict == 'builds':
        if rc == 0:
            passed(case, text + ': builds')
        else:
            failed(case, f'{text}: expected to build; {errors[:2]} ({package}/review-build.log)')
        return rc == 0
    spans = theorems(package)
    missing = [t for t in named if t not in spans]
    if missing:
        failed(case, f'{text}: Tv.lean has no theorem {missing} ({package})')
        return False
    hit = set()
    other = []
    prepared = 0
    for e in errors:
        m = re.match(r'error: Tv\.lean:(\d+):', e)
        if not m:
            if e.strip() != 'error: build failed':
                other.append(e)
            continue
        line = int(m.group(1))
        owner = [t for t, (a, b) in spans.items() if a <= line <= b]
        if owner:
            hit.add(owner[0])
        elif preparation(package, line):
            prepared += 1
        else:
            other.append(e)
    if 'maximum number of errors' in log:
        failed(case, f'{text}: the log ends at the cap of reported errors, the theorems after it are not judged ({package}/review-build.log)')
    elif rc == 0:
        failed(case, f'{text}: the package builds, so {", ".join(named)} is a theorem ({package}/review-build.log)')
    elif other:
        failed(case, f'{text}: an error outside the theorems: {other[:2]} ({package}/review-build.log)')
    elif hit != set(named):
        failed(case, f'{text}: errors at {sorted(hit)}, expected exactly {sorted(named)} ({package}/review-build.log)')
    else:
        passed(case, f'{text}: refused at {", ".join(sorted(hit))}' + (f'; {prepared} preparation line(s) stop too' if prepared else ''))
        return True
    return False


def copy(src, dst):
    shutil.copytree(src, dst, symlinks=True)
    return dst


def edit(package, name, old, new):
    path = os.path.join(package, name)
    text = open(path, encoding='utf-8').read()
    if text.count(old) != 1 or old == new:
        raise SystemExit(f'plants.py: {name} of {package} does not hold exactly once: {old}')
    if new is not None:  # None: the text must be there, as the tool wrote it, and stays
        open(path, 'w', encoding='utf-8').write(text.replace(old, new))


def real_document():
    """F1 on the document the lifter wrote: the twin's package with the real document's term."""
    real = os.path.join(work, 'real/pkg')
    twin = os.path.join(work, 'twin/pkg')
    if not judge('C-twin', twin, 'builds', [], 'the twin (a.Abs final): the emitted package'):
        return None
    plant = copy(twin, os.path.join(work, 'F1-real-document'))
    key = '\ndef entries'
    real_ir = open(os.path.join(real, 'Ir.lean'), encoding='utf-8').read()
    twin_ir = open(os.path.join(twin, 'Ir.lean'), encoding='utf-8').read()
    if real_ir.count(key) != 1 or twin_ir.count(key) != 1:
        raise SystemExit('plants.py: Ir.lean has no single `def entries`')
    # the real document's term, digest included, and the entries a checker that accepted the method would give it
    planted = real_ir.split(key)[0] + key + twin_ir.split(key)[1]
    if 'kind := "abstract"' not in planted or 'kind := "abstract"' in twin_ir:
        raise SystemExit('plants.py: the real document does not differ from the twin by the kind of a.Abs')
    open(os.path.join(plant, 'Ir.lean'), 'w', encoding='utf-8').write(planted)
    judge('F1-real-document', plant, 'refused', ['a.M.get.tv'],
          'a.M#get(La/Abs;)I on the lifter\'s document, a.Abs abstract, every non-null JVM argument an object of a subclass')
    return plant


plant = real_document() if only is None else None
if plant is not None:
    print(f'plant package: {plant}')
if mode == 'deep':
    bases = {}
    for name in ('w', 'c', 'x', 'u'):
        bases[name] = judge(f'C-base-{name}', os.path.join(work, name, 'pkg'), 'builds', [], f'the emitted package of src/{name}')
    for case in DEEP if only is None else only:
        package, edits, verdict, named, text = CASES[case]
        if not bases[package]:
            failed(case, f'no base package of src/{package}')
            continue
        target = copy(os.path.join(work, package, 'pkg'), os.path.join(work, case))
        for name, old, new in edits:
            edit(target, name, old, new)
        judge(case, target, verdict, named, text)
elif mode != 'gate':
    raise SystemExit('plants.py: gate or deep')
sys.exit(1 if fails else 0)
