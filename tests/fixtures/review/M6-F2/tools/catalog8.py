#!/usr/bin/env python3
"""catalog8.py <root> [--plant]

The catalog rows, waiting lines and goldens of M6-F2's 29 files, against plan/M6-tasks.md (M6-F2; "Waiting lines at the
switch", groups N, D and none) and tests/fixtures/CATALOG.md's own form:
  1. sections 3.11 and 3.13 keep every row that they had before M6-F2 (the stems of main at the branch's base, pinned below), in
     place; every stem has exactly one row in the whole catalog;
  2. each of the twelve new stems has its row: M6, J·K, `written (M6-F2; group <g>`; the five Kotlin twins of M4 rows keep M4,
     have J·K, and say `the Kotlin twin` with their group; the group of every row is the plan's (below);
  3. a group-none row's R: codes are the codes of its files' headers (both languages), and its Java and Kotlin headers agree on
     verdicts and codes method for method (open question 7's pairs, as the catalog's note counts them);
  4. STATUS.md's waiting entries: no file of the 29 waits (group D's lines were M6-T3b's until its activation, and group N's named
     M6-T1b, M6-T1e, M6-T1c, M6-T1d until M6-T1c's, the last of group N; each activation removes its group's lines:
     plan/M6-tasks.md, "Waiting fixtures", "Each group's last activation commit writes its Done line and removes its lines");
  5. every file of the 29 has, under every compiler of its header, its IR, manifest, evidence and Lean goldens (group D's from
     M6-T3b's activation on, group N's from M6-T1c's);
  6. the `covers` of every group-none part is a rule whose rejects carry the part's codes (docs/ownership.md section 6's table):
     `params-borrowed` (ALIAS_STORE, ALIAS_RETURN: a reference rooted at a parameter, `this` included, stored or returned) for the
     three stems, and `exceptions` (the lifter's codes of section 7) for OwnExnThrowNonFresh.kt, as its M4 Java file has it.
Exit 0 when all hold. --plant mutates the catalog, STATUS.md or the golden list in memory, one plant at a time, and reports
whether a new problem appeared (a plant that adds none is a FAIL of this tool).
"""
import os
import re
import sys

# 1. the rows of main at the branch's base (main...M6-F2's merge base), in section order
BASE_311 = ['OwnExnThrowFresh', 'OwnExnAppClass', 'OwnExnAppSetsField', 'OwnExnErrorChain', 'OwnExnThrowNonFresh', 'OwnRecordValue',
            'OwnRecordEquals', 'OwnRecordHashCode', 'OwnRecordToString', 'OwnKtDataClassCopy', 'OwnKtDataClassEquals']
BASE_313 = ['OwnKtValFields', 'OwnKtNonNullTypes', 'OwnKtOpenClass', 'OwnKtSafeCallField']
# the plan's groups (plan/M6-tasks.md, "Waiting lines at the switch", and the M6-S1 lines of STATUS.md)
GROUP_N = ['OwnKtSafeCallField', 'OwnKtNonNullTypes', 'OwnKtValFields', 'OwnKtLateinitRead', 'OwnKtPlatformJdk', 'OwnKtInteropField']
GROUP_D = ['OwnKtDataClassCopy', 'OwnKtDataClassEquals', 'OwnKtDataCopyArray']
GROUP_D_TWINS = ['OwnRecordValue', 'OwnRecordEquals', 'OwnRecordHashCode', 'OwnRecordToString']  # kotlin/ownership only
GROUP_NONE = ['OwnKtCtorPropParam', 'OwnKtGetterArray', 'OwnKtVarProperty']
NONE_TWIN = 'OwnExnThrowNonFresh'  # kotlin/ownership only (its Java file is M4's)
# docs/ownership.md section 6: the reject codes of the rules these parts name (exceptions: "the lifter's", section 7's table)
RULE_REJECTS = {'params-borrowed': {'ALIAS_STORE', 'ALIAS_RETURN'}, 'exceptions': {'UNSUPPORTED_INSN', 'UNSUPPORTED_TYPE', 'EXCEPTION_HANDLER', 'UNKNOWN_EXTERNAL'}}
WANT_RULE = {'OwnKtCtorPropParam': 'params-borrowed', 'OwnKtGetterArray': 'params-borrowed', 'OwnKtVarProperty': 'params-borrowed',
             'OwnExnThrowNonFresh': 'exceptions'}
N_TASKS = 'M6-T1b, M6-T1e, M6-T1c, M6-T1d'
D_TASKS = 'M6-T3b'  # group D's task: its lines named it until its activation (the plants put them back)
# the groups that wait for no task: none from the switch, D from M6-T3b's activation (the step after its dry run, mismatch 4), N
# from M6-T1c's activation (the step after its dry run)
ACTIVE = ('none', 'D', 'N')


def files():
    """(stem, path under tests/fixtures, group) of the 29 files"""
    out = []
    for s in GROUP_N + GROUP_D + GROUP_NONE:
        g = 'N' if s in GROUP_N else 'D' if s in GROUP_D else 'none'
        out += [(s, 'java/ownership/%s.java' % s, g), (s, 'kotlin/ownership/%s.kt' % s, g)]
    out += [(s, 'kotlin/ownership/%s.kt' % s, 'D') for s in GROUP_D_TWINS]
    out.append((NONE_TWIN, 'kotlin/ownership/%s.kt' % NONE_TWIN, 'none'))
    return out


def section(cat, num):
    m = re.search(r'^### %s .*?$(.*?)(?=^#{2,3} |^---)' % re.escape(num), cat, re.M | re.S)
    return m.group(1) if m else None


def rows(text):
    out = []
    for ln in text.split('\n'):
        m = re.match(r'^\| `([A-Za-z0-9_$]+)` \| (.*) \| (M\d+) \| ([^|]+) \| ([^|]+) \|$', ln)
        if m:
            out.append((m.group(1), m.group(2), m.group(3), m.group(4).strip(), m.group(5).strip()))
    return out


def header(path):
    """[(selector, verdict, codes, milestone, compilers)] of the file's parts, merged with the file part (fixture-format 4); the
    covers of each part go to COVERS. TEXTS holds the planted texts."""
    fp, parts = {}, []
    text = TEXTS[path] if path in TEXTS else open(path, encoding='utf-8').read()
    for ln in text.splitlines(True):
        if not ln.startswith('//'):
            break
        m = re.match(r'^// ([a-z]+): (.*)$', ln.rstrip('\n'))
        if not m:
            continue
        k, v = m.group(1), m.group(2).strip()
        if k == 'method':
            parts.append({'_sel': v})
        else:
            (parts[-1] if parts else fp)[k] = v
    out = []
    for p in parts or [{}]:
        q = dict(fp)
        q.update(p)
        codes = sorted({e.split(':', 1)[0] for e in q.get('reason', '').split(', ') if e}) if q.get('verdict') == 'REJECT' else []
        out.append((q.get('_sel'), q.get('verdict'), codes, q.get('milestone'), q.get('compilers')))
        COVERS[(path, q.get('_sel'))] = q.get('covers', '')
    return out


COVERS = {}
TEXTS = {}
# a waiting line of group D and of group N as M6-S1 wrote them (the plants of the states before the activations)
D_LINE = '- `tests/fixtures/%s` · M6-T3b · architect, 2026-10-18 (M6-S1; M6-F2, group D)'
N_LINE = '- `tests/fixtures/%s` · M6-T1b, M6-T1e, M6-T1c, M6-T1d · architect, 2026-10-18 (M6-S1; M6-F2, group N)'
HEAD = '\n## Waiting fixtures\n'   # the plants' lines go first in the section, whichever lines are left in it


def check(root, cat, status, exists):
    fails = []
    fail = fails.append
    fx = os.path.join(root, 'tests', 'fixtures')
    allrows = rows(cat)
    count = {}
    for r in allrows:
        count[r[0]] = count.get(r[0], 0) + 1
    # 1. nothing dropped
    for num, base in (('3.11', BASE_311), ('3.13', BASE_313)):
        s = section(cat, num)
        if s is None:
            fail('CATALOG.md has no section %s' % num)
            continue
        here = [r[0] for r in rows(s)]
        missing = [b for b in base if b not in here]
        if missing:
            fail('section %s lost the rows of %s' % (num, missing))
        if [b for b in here if b in base] != base:
            fail('section %s: the rows it had are out of their order' % num)
    for s in GROUP_N + GROUP_D + GROUP_NONE + GROUP_D_TWINS + [NONE_TWIN]:
        if count.get(s, 0) != 1:
            fail('%s has %d catalog rows' % (s, count.get(s, 0)))
    byname = {r[0]: r for r in allrows}
    # 2. the rows of M6-F2
    for s in GROUP_N + GROUP_D + GROUP_NONE:
        r = byname.get(s)
        if not r:
            continue
        g = 'N' if s in GROUP_N else 'D' if s in GROUP_D else 'none'
        if r[2] != 'M6' or r[3] != 'J·K' or not r[4].startswith('written (M6-F2; group %s' % g):
            fail('the row of %s: M %s, Lang %s, Status %r (wanted M6, J·K, written (M6-F2; group %s)' % (s, r[2], r[3], r[4], g))
    for s in GROUP_D_TWINS + [NONE_TWIN]:
        r = byname.get(s)
        if not r:
            continue
        g = 'none' if s == NONE_TWIN else 'D'
        if r[2] != 'M4' or r[3] != 'J·K' or not r[4].startswith('written (J); the Kotlin twin') or ('group %s' % g) not in r[4]:
            fail('the row of %s: M %s, Lang %s, Status %r (wanted M4, J·K, the Kotlin twin, group %s)' % (s, r[2], r[3], r[4], g))
    # 3. group none: the row's codes are the headers', and the twins' headers agree
    for s in GROUP_NONE:
        r = byname.get(s)
        hj = header(os.path.join(fx, 'java', 'ownership', s + '.java'))
        hk = header(os.path.join(fx, 'kotlin', 'ownership', s + '.kt'))
        if [(a, b, c) for a, b, c, _, _ in hj] != [(a, b, c) for a, b, c, _, _ in hk]:
            fail('%s: the Java and the Kotlin headers differ: %s / %s' % (s, hj, hk))
        if r:
            row_codes = sorted(set(re.findall(r'R:([A-Z_]+)', r[1])))
            hdr_codes = sorted({c for _, _, cs, _, _ in hj + hk for c in cs})
            if row_codes != hdr_codes:
                fail('the row of %s names %s, the headers %s' % (s, row_codes, hdr_codes))
        for _, v, _, mil, comp in hj + hk:
            if mil != 'M6':
                fail('%s: a part of milestone %s' % (s, mil))
        if hj and hj[0][4] and set(c.strip() for c in hj[0][4].split(',')) != {'javac', 'ecj'}:
            fail('%s.java: compilers %s, not javac and ecj' % (s, hj[0][4]))
    ht = header(os.path.join(fx, 'kotlin', 'ownership', NONE_TWIN + '.kt'))
    hm = header(os.path.join(fx, 'java', 'ownership', NONE_TWIN + '.java'))
    if [x for x in ht if x[0] == 'rethrow'] != [(sel, v, c, 'M6', 'kotlinc') for sel, v, c, _, _ in hm if sel == 'rethrow'] or len(ht) != 1:
        fail('%s.kt: its one part is not the Java file\'s `rethrow` (%s / %s)' % (NONE_TWIN, ht, hm))
    # 6. the covers of the group-none parts
    for s, path, g in files():
        if g != 'none':
            continue
        for sel, v, codes, _, _ in header(os.path.join(fx, path)):
            toks = [t.split(':', 1)[1] for t in COVERS[(os.path.join(fx, path), sel)].split(', ') if t.startswith('rule:')]
            if toks != [WANT_RULE[s]] or not set(codes) <= RULE_REJECTS[WANT_RULE[s]]:
                fail('%s %s: covers %s for the codes %s (wanted rule:%s, whose rejects are %s)' % (path, sel, toks, codes, WANT_RULE[s], sorted(RULE_REJECTS[WANT_RULE[s]])))
    # 4. the waiting entries
    w = {}
    for path, names in re.findall(r'^- `tests/fixtures/((?:java|kotlin)/ownership/[A-Za-z]+\.(?:java|kt))` · ([^·]+) ·', status, re.M):
        w[path] = names.strip()
    dirs = re.findall(r'^- `tests/fixtures/((?:[^`]*)/)` · ([^·]+) ·', status, re.M)   # fixture-format 3.1: a directory line holds what is under it
    for s, path, g in files():
        want = None if g in ACTIVE else N_TASKS
        if w.get(path) != want:
            fail('STATUS.md: %s (group %s) waits for %r, wanted %r' % (path, g, w.get(path), want))
        held = [d for d, _ in dirs if path.startswith(d)]
        if g in ACTIVE and held:
            fail('STATUS.md: %s (group %s) is held by the directory line of %s' % (path, g, held))
    # 5. the goldens
    for s, path, g in files():
        comps = header(os.path.join(fx, path))[0][4]
        for c in [x.strip() for x in comps.split(',')]:
            stem = path.rsplit('.', 1)[0]
            gs = ['ir/%s/%s.ir.json' % (c, stem), 'manifest/%s/%s.manifest.json' % (c, stem), 'evidence/%s/%s.evidence.json' % (c, stem),
                  'lean/%s/%s' % (c, stem)]
            have = [exists(x) for x in gs]
            if g in ACTIVE and not all(have):
                fail('%s [%s] (group %s) lacks goldens: %s' % (path, c, g, [x for x, h in zip(gs, have) if not h]))
            if g not in ACTIVE and any(have):
                fail('%s [%s] waits (group %s) but has goldens: %s' % (path, c, g, [x for x, h in zip(gs, have) if h]))
    return fails


def main():
    root = os.path.abspath(sys.argv[1])
    plant = '--plant' in sys.argv[2:]
    cat = open(os.path.join(root, 'tests', 'fixtures', 'CATALOG.md'), encoding='utf-8').read()
    status = open(os.path.join(root, 'STATUS.md'), encoding='utf-8').read()
    exp = os.path.join(root, 'tests', 'fixtures', 'expected')

    def exists(rel):
        return os.path.exists(os.path.join(exp, rel))
    base = check(root, cat, status, exists)
    for f in base:
        print('FAIL ' + f)
    if not base:
        print('ok   29 files: the rows of 3.11 and 3.13 kept, 17 rows of M6-F2, no waiting line of groups N, D and none, the goldens of the 29 files of groups N, D and none')
    bad = 0
    if plant:
        plants = [
            ('a row of main dropped from 3.13 (OwnKtOpenClass)', 'cat', lambda t: re.sub(r'^\| `OwnKtOpenClass` \|.*\n', '', t, flags=re.M)),
            ('a row of main dropped from 3.11 (OwnExnThrowFresh)', 'cat', lambda t: re.sub(r'^\| `OwnExnThrowFresh` \|.*\n', '', t, flags=re.M)),
            ('the first group-none row marked group N (OwnKtCtorPropParam)', 'cat', lambda t: t.replace('| written (M6-F2; group none) |', '| written (M6-F2; group N) |', 1)),
            ('a row\'s code that the headers do not have (OwnKtCtorPropParam ALIAS_RETURN)', 'cat', lambda t: t.replace('| `OwnKtCtorPropParam` | R:ALIAS_STORE:', '| `OwnKtCtorPropParam` | R:ALIAS_RETURN:')),
            ('a twin row back to J only (OwnRecordValue)', 'cat', lambda t: re.sub(r'^(\| `OwnRecordValue` \|.*\| M4 \| )J·K( \|)', r'\1J\2', t, flags=re.M)),
            ('a row twice (OwnKtVarProperty)', 'cat', lambda t: re.sub(r'^(\| `OwnKtVarProperty` \|.*\n)', r'\1\1', t, flags=re.M)),
            ('a waiting line for a group-none file (OwnKtVarProperty.kt)', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/kotlin/ownership/OwnKtVarProperty.kt` · M6-T1b · x\n', 1)),
            # the state before M6-T3b's activation (one of group D's lines back, then all ten, as M6-S1 wrote them)
            ('a group-D waiting line back (OwnRecordToString.kt, M6-T3b)', 'status', lambda t: t.replace(HEAD, HEAD + D_LINE % 'kotlin/ownership/OwnRecordToString.kt' + '\n', 1)),
            ('group D\'s ten waiting lines back (before the activation)', 'status', lambda t: t.replace(HEAD, HEAD + ''.join(D_LINE % p + '\n' for _, p, g in files() if g == 'D'), 1)),
            # the state before M6-T1c's activation (one of group N's lines back, then all twelve, as M6-S1 wrote them)
            ('a group-N waiting line back (OwnKtLateinitRead.kt)', 'status', lambda t: t.replace(HEAD, HEAD + N_LINE % 'kotlin/ownership/OwnKtLateinitRead.kt' + '\n', 1)),
            ('group N\'s twelve waiting lines back (before the activation)', 'status', lambda t: t.replace(HEAD, HEAD + ''.join(N_LINE % p + '\n' for _, p, g in files() if g == 'N'), 1)),
            ('a group-N file waiting for group D\'s task', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/java/ownership/OwnKtValFields.java` · M6-T3b · x\n', 1)),
            ('a directory line over java/ownership/', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/java/ownership/` · M6-T2c · x\n', 1)),
        ]
        for name, what, mut in plants:
            c2, s2 = (mut(cat), status) if what == 'cat' else (cat, mut(status))
            if (c2, s2) == (cat, status):
                print('FAIL plant did not apply: %s' % name)
                bad += 1
                continue
            new = [p for p in check(root, c2, s2, exists) if p not in base]
            print(('ok   plant caught: %s (%s)' % (name, new[0][:150])) if new else ('FAIL plant NOT caught: %s' % name))
            bad += 0 if new else 1
        for name, path, old, new in [('a covers token of another rule (OwnKtGetterArray.kt fresh-allocations)', 'kotlin/ownership/OwnKtGetterArray.kt',
                                      '// covers: rule:params-borrowed\n', '// covers: rule:fresh-allocations\n')]:
            full = os.path.join(root, 'tests', 'fixtures', path)
            TEXTS[full] = open(full, encoding='utf-8').read().replace(old, new, 1)
            new_p = [p for p in check(root, cat, status, exists) if p not in base]
            del TEXTS[full]
            print(('ok   plant caught: %s (%s)' % (name, new_p[0][:150])) if new_p else ('FAIL plant NOT caught: %s' % name))
            bad += 0 if new_p else 1
        for name, rel, flip in [('a golden missing (ecj OwnKtGetterArray manifest)', 'manifest/ecj/java/ownership/OwnKtGetterArray.manifest.json', False),
                                ('a group-D golden missing (kotlinc OwnRecordValue IR)', 'ir/kotlinc/kotlin/ownership/OwnRecordValue.ir.json', False),
                                ('a group-D evidence result missing (javac OwnKtDataCopyArray)', 'evidence/javac/java/ownership/OwnKtDataCopyArray.evidence.json', False),
                                ('a group-N golden missing (kotlinc OwnKtValFields IR)', 'ir/kotlinc/kotlin/ownership/OwnKtValFields.ir.json', False),
                                ('a group-N evidence result missing (ecj OwnKtInteropField)', 'evidence/ecj/java/ownership/OwnKtInteropField.evidence.json', False),
                                ('a group-N Lean package missing (javac OwnKtPlatformJdk)', 'lean/javac/java/ownership/OwnKtPlatformJdk', False)]:
            ex2 = (lambda r, rel=rel, flip=flip: flip if r == rel else exists(r))
            new = [p for p in check(root, cat, status, ex2) if p not in base]
            print(('ok   plant caught: %s (%s)' % (name, new[0][:150])) if new else ('FAIL plant NOT caught: %s' % name))
            bad += 0 if new else 1
        # the states before M6-T3b's and M6-T1c's activations: no golden of group D, or of group N, under any compiler; then group N's
        # whole state before M6-T1c's activation, its twelve lines back and none of its goldens
        n_lines = (lambda t: t.replace(HEAD, HEAD + ''.join(N_LINE % p + '\n' for _, p, g in files() if g == 'N'), 1))
        for name, grp, mut in [('group D with no golden (before the activation)', 'D', None),
                               ('group N with no golden (before the activation)', 'N', None),
                               ('the state before M6-T1c\'s activation: group N\'s twelve lines back and no golden', 'N', n_lines)]:
            stems = {p.rsplit('.', 1)[0] for _, p, g in files() if g == grp}
            ex3 = (lambda r, stems=stems: False if r.split('/', 2)[2].split('.', 1)[0] in stems else exists(r))   # <kind>/<compiler>/<stem>[.<kind>.json]
            s3 = mut(status) if mut else status
            if mut and s3 == status:
                print('FAIL plant did not apply: %s' % name)
                bad += 1
                continue
            new = [p for p in check(root, cat, s3, ex3) if p not in base]
            print(('ok   plant caught: %s (%s)' % (name, new[0][:150])) if new else ('FAIL plant NOT caught: %s' % name))
            bad += 0 if new else 1
    return 1 if base or bad else 0


if __name__ == '__main__':
    sys.exit(main())
