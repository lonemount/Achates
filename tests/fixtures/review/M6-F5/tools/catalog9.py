#!/usr/bin/env python3
"""catalog9.py <root> [--plant]

The catalog rows, waiting lines and goldens of M6-F5's 21 files, against plan/M6-tasks.md (M6-F5; "Waiting lines at the switch":
`UnsupNelDetail` is group N, the class-name file `UnsupClassNameGrammar` (round 2) group N or none by the architect's answer, every
other file group none; "Waiting fixtures": "Each group's last activation commit writes its Done line and removes its lines", and
M6-T1c's activation, the last of group N, removed group N's 21 lines, UnsupNelDetail's two among them), docs/fixture-format.md 3.1
(`waiting-active`; a part with no waiting entry is active, and an active fixture of the current milestone has its goldens after the
milestone's S1 step) and tests/fixtures/CATALOG.md's own form. Sections are found by their titles, not their numbers (M6-F7's branch
numbers a section 3.16 too; the branch that merges second renumbers its own):
  1. "Access paths and callee models (M3-F1)" and "Kotlin near-misses of M4's rules (M6-F4)" keep every row they had on main
     before M6-F5 (their stems pinned below, in order: the request's "no row of an earlier section lost");
  2. "The coverage asks carried from M5 (M6-F5)" has one row per stem of the eleven, `M6`, the language its files have (J·K: a Java
     and a Kotlin file; asm: a listing; asm·K: a listing and a Kotlin file), and its group: `group N` for UnsupNelDetail, `group
     none` for the nine others, `group N` or `group none` for UnsupClassNameGrammar (the row decides; plan/M6-tasks.md, "The test
     writer's group in the catalog decides a file's row", and R8: the architect's line or answer on this branch); every code the row names (`R:` prose included) is a code of its files' headers; each of the ten
     stems has exactly one row in the whole catalog; "Notes on the M6-F5 files" exists; "Dropped fixtures" says that
     OwnStaticNonFinalRead, which M5-F2b dropped, is written by M6-F5;
  3. STATUS.md's waiting entries: no file of a group in ACTIVE waits, by a line of its own or by a directory line over it
     (group none from the switch; group N from M6-T1c's activation, whose lines named M6-T1b, M6-T1e, M6-T1c, M6-T1d); a file of
     a group that still waited would wait for them;
  4. every file of a group in ACTIVE has, under every compiler of its header, its IR, manifest and evidence goldens and its five
     Lean modules ("Judged at once: their goldens come from the F branch's triage step"; UnsupNelDetail's from triage's step after
     the activation, 42052ceb3); a file of a group that still waited would have no golden under any compiler (its line and a golden
     are lint error `waiting-active`, docs/fixture-format.md 3.1: "a waiting entry ... never switches off a check that runs");
  5. a Java file and its Kotlin twin agree, method by method (by name), on verdicts and codes where both have the method; the
     differences the catalog states are the only ones (StaticBatchMix.kt has no readMix and no peek; UnsupNelDetailLifter's callee
     is NelFloat#h in the listing and the facade's h in the Kotlin file, the same codes).
Exit 0 when all hold. --plant mutates the catalog, STATUS.md or the golden list in memory, one plant at a time, and reports
whether a new problem appeared (a plant that adds none is a FAIL of this tool); three of the plants undo round 1's repairs of F1
and F2 (the text of 77d43a5ac), so both stay caught, and five are on UnsupNelDetail since M6-T1c's activation: a line of its own
as M6-S1 wrote it, a directory line over it, its manifest golden and one Lean module taken away, and the whole state before the
activation (both lines, no golden). A golden that gives another verdict is headers9.py's to catch (its plants on UnsupNelDetail),
not this tool's: this one reads which goldens exist, not what they say.
--routes (round 2, F3): the two repairs that F3 states, applied in memory to the class-name file alone, each with all three of its
parts: (a) group none: the row says `group none`, no waiting line, the goldens of both builds; (b) group N: the row says `group N`,
the two lines naming M6-T1b, M6-T1e, M6-T1c, M6-T1d, no golden. The judge must find nothing on either (so the repair stated is one
the texts allow), and two plants on each must be caught. The routes do not depend on which repair the branch takes. Since M6-T1c's
activation group N waits for nothing, so route (b) is the row's `group N` with what an active file has: no waiting line, the
goldens of both builds; F3's (b) as round 2 stated it (the two lines, no golden) is the state before the activation, one of (b)'s
two plants.
"""
import os
import re
import sys

T_314 = 'Access paths and callee models (M3-F1)'
T_315 = "Kotlin near-misses of M4's rules (M6-F4)"
T_F5 = 'The coverage asks carried from M5 (M6-F5)'
# main's rows of the two sections before M6-F5 (main...M6-F5's merge base a025322ed, byte-equal to main on 2026-10-21)
BASE_314 = None  # filled from expected/catalog-base.txt
BASE_315 = None
STEMS = {  # stem -> (files under tests/fixtures, Lang column, group)
    'OwnJdkStaticFill': (['java/ownership/OwnJdkStaticFill.java', 'kotlin/ownership/OwnJdkStaticFill.kt'], 'J·K', 'none'),
    'OwnJdkCopyOfFresh': (['java/ownership/OwnJdkCopyOfFresh.java', 'kotlin/ownership/OwnJdkCopyOfFresh.kt'], 'J·K', 'none'),
    'OwnJdkConstPackage': (['java/ownership/OwnJdkConstPackage.java', 'kotlin/ownership/OwnJdkConstPackage.kt'], 'J·K', 'none'),
    'OwnExternalRefusedCaller': (['java/ownership/OwnExternalRefusedCaller.java', 'kotlin/ownership/OwnExternalRefusedCaller.kt'], 'J·K', 'none'),
    'UnsupArraycopyDead': (['java/spec/UnsupArraycopyDead.asm'], 'asm', 'none'),
    'OwnIdentityCopyLinked': (['java/ownership/OwnIdentityCopyLinked.java', 'kotlin/ownership/OwnIdentityCopyLinked.kt'], 'J·K', 'none'),
    'OwnStaticNonFinalRead': (['java/ownership/OwnStaticNonFinalRead.java', 'kotlin/ownership/OwnStaticNonFinalRead.kt'], 'J·K', 'none'),
    'StaticBatchMix': (['java/spec/StaticBatchMix.java', 'kotlin/spec/StaticBatchMix.kt'], 'J·K', 'none'),
    'UnsupNelDetailLifter': (['java/spec/UnsupNelDetailLifter.asm', 'kotlin/spec/UnsupNelDetailLifter.kt'], 'asm·K', 'none'),
    'UnsupNelDetail': (['java/spec/UnsupNelDetail.asm', 'kotlin/spec/UnsupNelDetail.kt'], 'asm·K', 'N'),
    # round 2: the group is the row's (N or none), the architect's answer of R8; the lines and goldens must agree with it
    'UnsupClassNameGrammar': (['java/spec/UnsupClassNameGrammar.asm', 'kotlin/spec/UnsupClassNameGrammar.kt'], 'asm·K', None),
}
CN = 'UnsupClassNameGrammar'
CN_FILES = STEMS[CN][0]
CN_GOLDENS = {'%s/%s/%s%s' % (k, c, f.rsplit('.', 1)[0], suf) for f, c in ((CN_FILES[0], 'assembler'), (CN_FILES[1], 'kotlinc'))
              for k, suf in (('ir', '.ir.json'), ('manifest', '.manifest.json'), ('evidence', '.evidence.json'), ('lean', '/Funs.lean'),
                             ('lean', '/Types.lean'), ('lean', '/Consts.lean'), ('lean', '/Bridge.lean'), ('lean', '/Main.lean'))}
N_TASKS = 'M6-T1b, M6-T1e, M6-T1c, M6-T1d'
# the groups that wait for no task: none from the switch, N from M6-T1c's activation (bed3dc3de removed group N's 21 lines; plan/M6-tasks.md,
# "Each group's last activation commit writes its Done line and removes its lines"). review/M6-F2's catalog8.py pins the same.
ACTIVE = ('none', 'N')
# a group-N line as M6-S1 wrote it (the plants of the state before the activation)
N_LINE = '- `tests/fixtures/%s` · M6-T1b, M6-T1e, M6-T1c, M6-T1d · architect, 2026-10-18 (M6-S1; M6-F5, group N)\n'
LEAN_MODULES = ('Funs', 'Types', 'Consts', 'Bridge', 'Main')
CODES = {'ALIAS_STORE', 'ALIAS_RETURN', 'ALIAS_ARGS', 'MUTABLE_STATIC', 'STATIC_ARRAY_WRITE', 'IDENTITY', 'FLOAT', 'INVOKEDYNAMIC',
         'UNSUPPORTED_INSN', 'IRREDUCIBLE_CFG', 'EXCEPTION_HANDLER', 'NULL_ELEMENTS', 'MONITOR', 'UNSUPPORTED_TYPE', 'UNKNOWN_EXTERNAL',
         'CLINIT_SIDE_EFFECT', 'VERIFIER_CHOICE', 'UNRESOLVED_DISPATCH', 'AMBIGUOUS_PATH', 'NULLABLE_FIELD', 'OBJECT_METHOD'}
TWIN_ONLY_JAVA = {'StaticBatchMix': {'readMix', 'peek'}}
# round 1's F1 and F2 (docs/reviews/M6-F5.md), the text of 77d43a5ac, for the plants
F1_ROW = ('| `OwnStaticNonFinalRead` | R:MUTABLE_STATIC: a method reads a static that is not final and that no method writes | M5 | J·K | '
          '**dropped** (M5-F2b): no `static-write` evidence can pass, see "Notes on the M5-F2b files" |\n')
F2_WAS = ("The class name that the value format cannot spell has no file yet: it waits for M6-T1a's text (STATUS, M6-F5, and "
          '"Notes on the M6-F5 files").')
# the section's sentence now, whatever its parenthesis says: round 2 read "(group N, from M6-T1a's text in `docs/ownership.md` section 3)",
# and F3's repair by route (a) (16751569c, decision "M6-F5-F3") made it "(group none, from M6-T1a's text ... decision "M6-F5-F3")"
F2_NOW = re.compile(r"The class name that the value format cannot spell is `UnsupClassNameGrammar` \([^)]*\)\.")

problems = []


def fail(msg):
    problems.append(msg)


def section(cat, title):
    m = re.search(r'^### 3\.\d+ %s\s*$(.*?)(?=^#{2,3} |^---)' % re.escape(title), cat, re.M | re.S)
    return m.group(1) if m else None


def rows(text):
    return [r for r in re.findall(r'^\| `([A-Za-z0-9_]+)` \|(.*)$', text, re.M)]


def header(path):
    """[(method name, verdict, codes)] of a header's parts (the file part's fields merged in)."""
    parts, filep, cur = [], {}, None
    for ln in open(path, encoding='utf-8'):
        if not ln.startswith('//'):
            break
        m = re.match(r'^// ([a-z]+): (.*)$', ln.rstrip('\n'))
        if not m:
            continue
        k, v = m.group(1), m.group(2)
        if k == 'method':
            cur = {'method': v}
            parts.append(cur)
        elif cur is None:
            filep[k] = v
        else:
            cur[k] = v
    out = []
    for p in parts:
        q = dict(filep)
        q.update(p)
        name = q['method'].split('#')[-1].split('(')[0]
        codes = sorted({e.split(':', 1)[0] for e in q.get('reason', '').split(', ') if e}) if q.get('verdict') == 'REJECT' else []
        out.append((name, q.get('verdict'), codes))
    return out


def judge(root, cat, status, goldens, base):
    global problems
    problems = []
    fx = os.path.join(root, 'tests', 'fixtures')
    # 1. the two earlier sections keep their rows
    for title, want in ((T_314, base['314']), (T_315, base['315'])):
        sec = section(cat, title)
        if sec is None:
            fail('CATALOG.md: no section "%s"' % title)
            continue
        got = [s for s, _ in rows(sec)]
        if got != want:
            fail('CATALOG.md "%s": rows %s, main had %s (lost %s)' % (title, got, want, [s for s in want if s not in got]))
    # 2. the M6-F5 section
    sec = section(cat, T_F5)
    if sec is None:
        fail('CATALOG.md: no section "%s"' % T_F5)
        sec = ''
    rs = dict(rows(sec))
    if set(rs) != set(STEMS):
        fail('CATALOG.md "%s": rows %s, wanted %s' % (T_F5, sorted(rs), sorted(STEMS)))
    groups = {}
    for s, (files, lang, group) in STEMS.items():
        r = rs.get(s)
        if r is None:
            groups[s] = group or 'N'
            continue
        cells = [c.strip() for c in r.split('|')]
        if group is None:  # the row decides: exactly one of `group N` and `group none`
            gs = [g for g in ('N', 'none') if re.search(r'\bgroup %s\b' % g, cells[3] if len(cells) > 3 else '')]
            group = gs[0] if len(gs) == 1 else '?'
        groups[s] = group
        if len(cells) < 5 or cells[1] != 'M6' or cells[2] != lang or ('group %s' % group) not in cells[3]:
            fail('CATALOG.md %s: row %r, wanted M6, %s, group %s' % (s, r[:120], lang, group if group != '?' else 'N or none'))
        hcodes = set()
        for f in files:
            if not os.path.isfile(os.path.join(fx, f)):
                fail('%s: no file %s' % (s, f))
                continue
            for _, _, codes in header(os.path.join(fx, f)):
                hcodes |= set(codes)
        named = set()
        for run in re.findall(r'R:((?:`[^`]*`|[A-Z][A-Z0-9_]*)(?:, (?:`[^`]*`|[A-Z][A-Z0-9_]*))*)', cells[0] if cells else ''):
            named |= {c for c in run.split(', ') if c in CODES}
        if not named <= hcodes:
            fail('CATALOG.md %s: the row names %s, the headers have %s' % (s, sorted(named), sorted(hcodes)))
        # CATALOG.md section 0: one entry per stem; its M is the header's milestone, and its Status is `written` once the file exists
        # and its evidence passes, `dropped` (with "Dropped fixtures") only when the evidence cannot pass
        allrows = re.findall(r'^\| `%s` \|([^|]*)\|([^|]*)\|([^|]*)\|([^|\n]*)\|' % re.escape(s), cat, re.M)
        if len(allrows) != 1:
            fail('CATALOG.md: %d entry rows for %s (%s)' % (len(allrows), s, '; '.join('M %s, %s' % (r[1].strip(), r[3].strip()[:40]) for r in allrows)))
        for r in allrows:
            if r[1].strip() != 'M6' or 'dropped' in r[3]:
                fail('CATALOG.md %s: an entry row with M %s and Status %r, while its files say milestone M6 and are written' % (s, r[1].strip(), r[3].strip()[:60]))
    if '## Notes on the M6-F5 files' not in cat:
        fail('CATALOG.md: no "Notes on the M6-F5 files"')
    dm = re.search(r'^## Dropped fixtures\s*\n\n(.*?)\n\n', cat, re.M | re.S)
    if not dm:
        fail('CATALOG.md: no "Dropped fixtures"')
    elif re.search(r'`OwnStaticNonFinalRead` \(M5-F2b(?![^)]*written)', dm.group(1)):
        fail('CATALOG.md "Dropped fixtures": OwnStaticNonFinalRead is listed as dropped, and M6-F5 writes it')
    # plan/M6-tasks.md, M6-F5, and decision "M6-plan", item 8: the fixture of a class name that the value format cannot spell is
    # M6-F5's; its text (docs/ownership.md section 3, the class-name guard) is on the branch, so the section may not say it waits
    own = open(os.path.join(root, 'docs', 'ownership.md'), encoding='utf-8').read()
    if 'is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open' in own:
        if re.search(r"waits for M6-T1a's text", sec):
            fail("CATALOG.md \"%s\": the class name that the value format cannot spell is said to wait for M6-T1a's text, which "
                 "docs/ownership.md section 3 holds (the class-name guard)" % T_F5)
        vf = [st for st, r in rows(sec) if re.search(r'value format|cannot spell', r)]
        if not vf:
            fail('CATALOG.md "%s": no row for the class name that the value format cannot spell (plan/M6-tasks.md, M6-F5; decision '
                 '"M6-plan", item 8)' % T_F5)
    # 3. the waiting entries
    w = dict(re.findall(r'^- `tests/fixtures/((?:java|kotlin)/[a-z]+/[A-Za-z0-9]+\.(?:java|kt|asm))` · ([^·]+) ·', status, re.M))
    for s, (files, _, _) in STEMS.items():
        group = groups[s]
        for f in files:
            want = None if group in ACTIVE else N_TASKS
            got = w.get(f)
            if (got.strip() if got else None) != want:
                fail('STATUS.md: %s (group %s in its row) waits for %r, wanted %r%s' % (f, group, got, want, (
                    ' (group N waits for nothing since M6-T1c\'s activation removed its lines: plan/M6-tasks.md, "Each group\'s last '
                    'activation commit writes its Done line and removes its lines")') if group == 'N' else ''))
    # fixture-format 3.1: an entry is "a file, or a directory when it ends in `/`", so a directory line holds every file under it
    dirs = re.findall(r'^- `tests/fixtures/([^`]*/)` · ([^·]+) ·', status, re.M)
    for s, (files, _, _) in STEMS.items():
        if groups[s] in ACTIVE:
            for f in files:
                held = [d for d, _ in dirs if f.startswith(d)]
                if held:
                    fail('STATUS.md: %s (group %s) is held by the directory line of %s' % (f, groups[s], held[0]))
    # 4. the goldens
    for s, (files, _, _) in STEMS.items():
        group = groups[s]
        for f in files:
            comps = ['assembler'] if f.endswith('.asm') else ['kotlinc'] if f.endswith('.kt') else ['javac', 'ecj']
            stem = f.rsplit('.', 1)[0]
            for c in comps:
                want = {'ir/%s/%s.ir.json' % (c, stem), 'manifest/%s/%s.manifest.json' % (c, stem), 'evidence/%s/%s.evidence.json' % (c, stem)}
                want |= {'lean/%s/%s/%s.lean' % (c, stem, m) for m in LEAN_MODULES}
                have = {g for g in want if g in goldens}
                if group in ACTIVE and have != want:
                    fail('%s (group %s) under %s: goldens %s missing' % (f, group, c, sorted(want - have)))
                if group not in ACTIVE and any(g.startswith(tuple('%s/%s/%s%s' % (k, c, stem, sep) for k in ('ir', 'manifest', 'evidence', 'lean') for sep in ('.', '/'))) for g in goldens):
                    fail('%s under %s: a golden for a file of group %s, which waits (with its waiting line, fixture-format 3.1 `waiting-active`)' % (f, c, group))
    # 5. the twins
    for s, (files, _, _) in STEMS.items():
        if len(files) != 2:
            continue
        a = {n: (v, c) for n, v, c in header(os.path.join(fx, files[0]))}
        b = {n: (v, c) for n, v, c in header(os.path.join(fx, files[1]))}
        only = set(a) - set(b)
        if only != TWIN_ONLY_JAVA.get(s, set()) or set(b) - set(a):
            fail('%s: the twins select %s / %s' % (s, sorted(a), sorted(b)))
        for n in set(a) & set(b):
            if a[n] != b[n]:
                fail('%s %s: %s in %s, %s in %s' % (s, n, a[n], files[0], b[n], files[1]))
    return problems


def goldens_of(root):
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')
    out = set()
    for dp, _, fs in os.walk(exp):
        for f in fs:
            out.add(os.path.relpath(os.path.join(dp, f), exp))
    return out


def main():
    args = sys.argv[1:]
    root = os.path.abspath(args[0])
    plant = '--plant' in args
    here = os.path.dirname(os.path.abspath(__file__))
    base = {'314': [], '315': []}
    for ln in open(os.path.join(here, '..', 'expected', 'catalog-base.txt'), encoding='utf-8'):
        if ln.startswith('#') or not ln.strip():
            continue
        k, v = ln.rstrip('\n').split('\t')
        base[k].append(v)
    cat = open(os.path.join(root, 'tests', 'fixtures', 'CATALOG.md'), encoding='utf-8').read()
    status = open(os.path.join(root, 'STATUS.md'), encoding='utf-8').read()
    goldens = goldens_of(root)
    p0 = judge(root, cat, status, goldens, base)
    for p in p0:
        print('FAIL ' + p)
    ok = not p0
    if ok:
        print('ok   21 files: the rows of 3.14 and 3.15 kept, the rows of M6-F5 (one entry per stem, M6, written), the class-name file, no waiting line (group N active since M6-T1c\'s activation), every golden of every file, the twins agree')
    if '--routes' in args:
        def route(group):
            def f(c, s, g):
                c = re.sub(r'^(\| `%s` \|[^\n]*)\bgroup (?:N|none)\b' % CN, lambda m: m.group(1) + 'group ' + group, c, count=1, flags=re.M)
                for x in CN_FILES:
                    s = re.sub(r'^- `tests/fixtures/%s`[^\n]*\n' % re.escape(x), '', s, flags=re.M)
                g = set(g) - CN_GOLDENS
                if group not in ACTIVE:  # F3's (b) as round 2 stated it, while group N waited
                    s = s.replace('## Waiting fixtures\n', '## Waiting fixtures\n' + ''.join(
                        '- `tests/fixtures/%s` · %s · architect (F3, route b)\n' % (x, N_TASKS) for x in CN_FILES), 1)
                else:
                    g |= CN_GOLDENS
                return c, s, g
            return f
        for label, group, plants_r in (
                ('a (group none)', 'none', [('a waiting line back', lambda c, s, g: (c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n- `tests/fixtures/%s` · %s · x\n' % (CN_FILES[1], N_TASKS), 1), g)),
                                            ('a manifest golden missing', lambda c, s, g: (c, s, g - {'manifest/assembler/java/spec/UnsupClassNameGrammar.manifest.json'}))]),
                ('b (group N)', 'N', [('F3\'s (b) as round 2 stated it, before the activation: the two lines, no golden', lambda c, s, g: (c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n' + ''.join(
                                          '- `tests/fixtures/%s` · %s · architect (F3, route b)\n' % (x, N_TASKS) for x in CN_FILES), 1), g - CN_GOLDENS)),
                                      ('a Lean module missing', lambda c, s, g: (c, s, g - {'lean/kotlinc/kotlin/spec/UnsupClassNameGrammar/Bridge.lean'}))])):
            c1, s1, g1 = route(group)(cat, status, set(goldens))
            pr = judge(root, c1, s1, g1, base)
            for x in pr:
                print('FAIL route %s: %s' % (label, x))
            if pr:
                ok = False
                continue
            n = 0
            for name, mut in plants_r:
                c2, s2, g2 = mut(c1, s1, set(g1))
                if judge(root, c2, s2, g2, base):
                    n += 1
                else:
                    print('FAIL route %s: plant NOT caught: %s' % (label, name))
                    ok = False
            print('ok   route %s: F3 repaired this way, the judge finds nothing; %d of 2 plants caught' % (label, n))
    if plant:
        caught = 0
        plants = [
            ('a row of 3.14 lost', lambda c, s, g: (c.replace('| `OwnStaleRowMove` |', '| `OwnStaleRowMoveX` |', 1), s, g)),
            ('the 3.15 section dropped', lambda c, s, g: (c.replace("### 3.15 Kotlin near-misses of M4's rules (M6-F4)", '### 3.15 Gone', 1), s, g)),
            ('a 3.16 row with group N for a group-none file', lambda c, s, g: (c.replace('written (M6-F5; group none) |', 'written (M6-F5; group N) |', 1), s, g)),
            ('a 3.16 row with J for J·K', lambda c, s, g: (c.replace('| M6 | J·K | written (M6-F5; group none) |', '| M6 | J | written (M6-F5; group none) |', 1), s, g)),
            ('a 3.16 row naming a code no header has', lambda c, s, g: (c.replace('R:MUTABLE_STATIC, `static-read`', 'R:STATIC_ARRAY_WRITE, `static-read`', 1), s, g)),
            ('a second row for a stem', lambda c, s, g: (c.replace('### 3.14 ', '| `StaticBatchMix` | x | M6 | J·K | y |\n\n### 3.14 ', 1), s, g)),
            ('the notes dropped', lambda c, s, g: (c.replace('## Notes on the M6-F5 files', '## Notes on other files', 1), s, g)),
            ('the dropped line kept as it was', lambda c, s, g: (c.replace('(M5-F2b; written by M6-F5, see', '(M5-F2b; see', 1), s, g)),
            ('a waiting line for a group-none file', lambda c, s, g: (c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n- `tests/fixtures/java/spec/StaticBatchMix.java` · M6-T1b · x\n', 1), g)),
            ('a manifest golden missing', lambda c, s, g: (c, s, g - {'manifest/ecj/java/spec/StaticBatchMix.manifest.json'})),
            # the state before M6-T1c's activation, and a golden of the group-N file taken away (until the activation: "UnsupNelDetail.kt's
            # waiting line removed" and "a golden for the waiting file", which change nothing since)
            ("UnsupNelDetail.kt's waiting line back, as M6-S1 wrote it", lambda c, s, g: (c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n' + N_LINE % 'kotlin/spec/UnsupNelDetail.kt', 1), g)),
            ("a directory line over kotlin/spec/ (it holds UnsupNelDetail.kt)", lambda c, s, g: (c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n- `tests/fixtures/kotlin/spec/` · M6-T1d · x\n', 1), g)),
            ("UnsupNelDetail.asm's manifest golden missing", lambda c, s, g: (c, s, g - {'manifest/assembler/java/spec/UnsupNelDetail.manifest.json'})),
            ("UnsupNelDetail.kt's Types.lean missing", lambda c, s, g: (c, s, g - {'lean/kotlinc/kotlin/spec/UnsupNelDetail/Types.lean'})),
            ("the state before M6-T1c's activation: UnsupNelDetail's two lines back and none of its goldens", lambda c, s, g: (
                c, s.replace('## Waiting fixtures\n', '## Waiting fixtures\n' + ''.join(N_LINE % f for f in STEMS['UnsupNelDetail'][0]), 1),
                {x for x in g if '/spec/UnsupNelDetail.' not in x and '/spec/UnsupNelDetail/' not in x})),
            # round 1's F1 and F2 as the branch had them on 77d43a5ac (the repair ee7ff9173 undone, one part at a time)
            ("F1: 3.7's M5 row of OwnStaticNonFinalRead back", lambda c, s, g: (re.sub(r'^(\| `OwnStaticRowStored` \|[^\n]*\n)', lambda m: m.group(1) + F1_ROW, c, count=1, flags=re.M), s, g)),
            ("F2: the section says the class-name file waits for M6-T1a's text", lambda c, s, g: (F2_NOW.sub(lambda m: F2_WAS, c, count=1), s, g)),
            ('F2: the class-name row removed', lambda c, s, g: (re.sub(r'^\| `UnsupClassNameGrammar` \|[^\n]*\n', '', c, count=1, flags=re.M), s, g)),
        ]
        for name, mut in plants:
            c2, s2, g2 = mut(cat, status, set(goldens))
            if (c2, s2, g2) == (cat, status, goldens):
                print('FAIL plant changed nothing: %s' % name)
                ok = False
                continue
            p2 = judge(root, c2, s2, g2, base)
            new = [x for x in p2 if x not in p0]
            if new:
                caught += 1
                print('ok   plant caught: %s (%s)' % (name, new[0][:140]))
            else:
                print('FAIL plant NOT caught: %s' % name)
                ok = False
        print('ok   %d plants reported' % caught)
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
