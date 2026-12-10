#!/usr/bin/env python3
"""catalog7.py <root> [--plant]

The catalog rows and waiting lines of M6-F4's twelve files, against plan/M6-tasks.md ("How the headers are made", "Waiting lines
at the switch") and tests/fixtures/CATALOG.md's own form:
  1. section 3.15 holds one row for each of the twelve stems, M6, K, `written (M6-F4; group none)` for the eleven judged files and
     group N for OwnKtLateinitIs, and the row's leading rule names are the file's `covers` tokens;
  2. section 3.14 (M3-F1, "Access paths and callee models") is still there, with a row for each of its thirteen written stems
     (M3, J·K, J for OwnStaleDeepPath): finding F1 of docs/reviews/M6-F4.md, round 1, where M6-F4's catalog commit put 3.15 in
     its place;
  3. STATUS.md's waiting entries: none of the twelve waits. OwnKtLateinitIs (group N) waited for M6-T1b, M6-T1e, M6-T1c, M6-T1d
     until M6-T1c's activation, which removed group N's lines (plan/M6-tasks.md, "Waiting fixtures": "Each group's last
     activation commit writes its Done line and removes its lines"; the reviewer's step after M6-T1c's dry run);
  4. the twelve have their goldens (IR, manifest, Lean, evidence), OwnKtLateinitIs's from that activation on.
Exit 0 when all hold. --plant mutates the catalog, STATUS.md or the golden list in memory, one plant at a time, and reports whether
a new problem appeared (a plant that adds none, or does not apply, is a FAIL of this tool).
"""
import os
import re
import sys

JUDGED = ['OwnKtRequire', 'OwnKtStdlibCall', 'OwnKtEqualsOp', 'OwnKtLocalFun', 'OwnKtSpread', 'OwnKtPair', 'OwnKtTopLevelVar',
          'OwnKtInner', 'OwnKtInitOrder', 'OwnKtNothing', 'OwnKtDelegation']
WAITING = 'OwnKtLateinitIs'   # group N: it waited until M6-T1c's activation
# its waiting line as M6-S1 wrote it (the plants of the state before the activation)
N_LINE = '- `tests/fixtures/kotlin/ownership/OwnKtLateinitIs.kt` · M6-T1b, M6-T1e, M6-T1c, M6-T1d · architect, 2026-10-18 (M6-S1; M6-F4, group N)'
HEAD = '\n## Waiting fixtures\n'   # the plants' lines go first in the section, whichever lines are left in it
M3F1 = [('OwnPathStillValid', 'J·K'), ('OwnIndexLenParam', 'J·K'), ('OwnStaleRowMove', 'J·K'), ('OwnStaleIndexInc', 'J·K'),
        ('OwnStaleMayEqual', 'J·K'), ('OwnStaleDeepPath', 'J'), ('OwnIndexLenRow', 'J·K'), ('OwnMoveSlotLen', 'J·K'),
        ('OwnLenReassigned', 'J·K'), ('OwnUsedAfterLen', 'J·K'), ('OwnCalleeAccepted', 'J·K'), ('OwnCalleeRejected', 'J·K'),
        ('OwnCalleeAfterNpe', 'J·K')]
def section(cat, title_re):
    m = re.search(r'^### %s.*?$(.*?)(?=^#{2,3} )' % title_re, cat, re.M | re.S)
    return m.group(1) if m else None


def rows(text):
    out = {}
    for ln in text.split('\n'):
        m = re.match(r'^\| `([A-Za-z0-9_$]+)` \| (.*) \| (M\d+) \| ([^|]+) \| ([^|]+) \|$', ln)
        if m:
            out.setdefault(m.group(1), []).append((m.group(2), m.group(3), m.group(4).strip(), m.group(5).strip()))
    return out


def goldens(stem):
    return [os.path.join('ir', 'kotlinc', 'kotlin', 'ownership', stem + '.ir.json'),
            os.path.join('manifest', 'kotlinc', 'kotlin', 'ownership', stem + '.manifest.json'),
            os.path.join('evidence', 'kotlinc', 'kotlin', 'ownership', stem + '.evidence.json'),
            os.path.join('lean', 'kotlinc', 'kotlin', 'ownership', stem)]


def check(root, cat, status, exists):
    fails = []

    def fail(msg):
        fails.append(msg)
    fx = os.path.join(root, 'tests', 'fixtures')
    # 1. section 3.15
    s315 = section(cat, re.escape('3.15 Kotlin near-misses of M4\'s rules (M6-F4)'))
    if s315 is None:
        fail('CATALOG.md has no section "3.15 Kotlin near-misses of M4\'s rules (M6-F4)"')
    else:
        r = rows(s315)
        for stem in JUDGED + [WAITING]:
            got = r.get(stem, [])
            if len(got) != 1:
                fail('section 3.15: %d rows for %s' % (len(got), stem))
                continue
            feature, mil, lang, st = got[0]
            want = 'written (M6-F4; group N' if stem == WAITING else 'written (M6-F4; group none'
            if mil != 'M6' or lang != 'K' or not st.startswith(want):
                fail('section 3.15, %s: M %s, Lang %s, Status %r' % (stem, mil, lang, st))
            src = open(os.path.join(fx, 'kotlin', 'ownership', stem + '.kt'), encoding='utf-8').read()
            if not re.search(r'^// milestone: M6$', src, re.M):
                fail('%s: milestone is not M6' % stem)
            covers = set()
            for line in re.findall(r'^// covers: (.*)$', src, re.M):
                covers |= {t.split(':', 1)[1] for t in line.split(', ')}
            lead = re.match(r'^((?:`[a-z-]+`(?:, )?)+):', feature)
            named = set(re.findall(r'`([a-z-]+)`', lead.group(1))) if lead else set()
            if named != covers:
                fail('section 3.15, %s: the row names the rules %s, the header covers %s' % (stem, sorted(named), sorted(covers)))
        extra = sorted(set(r) - set(JUDGED) - {WAITING})
        if extra:
            fail('section 3.15 has rows of other stems: %s' % extra)
    # 2. section 3.14 (F1)
    s314 = section(cat, re.escape('3.14 Access paths and callee models (M3-F1)'))
    if s314 is None:
        fail('F1: CATALOG.md has no section "3.14 Access paths and callee models (M3-F1)"; its thirteen rows of written M3 files are gone')
    allrows = rows(cat)
    for stem, lang in M3F1:
        got = allrows.get(stem, [])
        here = rows(s314).get(stem, []) if s314 else []
        if len(got) != 1 or len(here) != 1 or here[0][1] != 'M3' or here[0][2] != lang or here[0][3] != 'written':
            fail('F1: %s (a written M3-F1 file, %s) has %d catalog rows, %d in section 3.14%s' % (
                stem, lang, len(got), len(here), (': ' + repr(here[0])) if here else ''))
    # 3. the waiting entries
    waits = re.findall(r'^- `tests/fixtures/kotlin/ownership/(OwnKt[A-Za-z]+)\.kt` · ([^·]+) ·', status, re.M)
    w = {stem: names.strip() for stem, names in waits}
    dirs = re.findall(r'^- `(tests/fixtures/(?:[^`]*)/)` · ([^·]+) ·', status, re.M)   # fixture-format 3.1: a directory line holds what is under it
    for stem in JUDGED + [WAITING]:
        if stem in w:
            fail('STATUS.md: %s, a file of group %s, has a waiting line (%s)' % (stem, 'N' if stem == WAITING else 'none', w[stem]))
        held = [d for d, _ in dirs if ('tests/fixtures/kotlin/ownership/%s.kt' % stem).startswith(d)]
        if held:
            fail('STATUS.md: %s, a file of group %s, is held by the directory line of %s' % (stem, 'N' if stem == WAITING else 'none', held))
    # 4. the goldens
    for stem in JUDGED + [WAITING]:
        paths = goldens(stem)
        have = [exists(p) for p in paths]
        if not all(have):
            fail('%s lacks goldens: %s' % (stem, [os.path.join('tests', 'fixtures', 'expected', p) for p, h in zip(paths, have) if not h]))
    return fails


def line_back(t):
    return t.replace(HEAD, HEAD + N_LINE + '\n', 1)


PLANTS = [
    ('a 3.15 row dropped (OwnKtPair)', 'cat', lambda t: re.sub(r'^\| `OwnKtPair` \|.*\n', '', t, flags=re.M)),
    ('OwnKtLateinitIs marked group none', 'cat', lambda t: t.replace('written (M6-F4; group N: derive', 'written (M6-F4; group none: derive')),
    ('a row\'s rules differ from its covers (OwnKtNothing callee-models)', 'cat', lambda t: t.replace('| `OwnKtNothing` | `exceptions`:', '| `OwnKtNothing` | `callee-models`:')),
    ('a row of M5 (OwnKtSpread)', 'cat', lambda t: re.sub(r'^(\| `OwnKtSpread` \|.*\| )M6( \| K \|)', r'\1M5\2', t, flags=re.M)),
    ('the waiting line of OwnKtLateinitIs back (before the activation)', 'status', line_back),
    ('OwnKtLateinitIs waiting for one task of group N (M6-T1c)', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/kotlin/ownership/OwnKtLateinitIs.kt` · M6-T1c · x\n', 1)),
    ('a waiting line for a judged file (OwnKtRequire)', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/kotlin/ownership/OwnKtRequire.kt` · M6-T1b · x\n', 1)),
    ('a directory line over kotlin/ownership/', 'status', lambda t: t.replace(HEAD, HEAD + '- `tests/fixtures/kotlin/ownership/` · M6-T2c · x\n', 1)),
]
# (name, the goldens planted missing, with the waiting line back or not)
GOLDEN_PLANTS = [
    ('OwnKtLateinitIs\'s IR golden missing', [goldens(WAITING)[0]], False),
    ('OwnKtLateinitIs\'s manifest golden missing', [goldens(WAITING)[1]], False),
    ('OwnKtLateinitIs\'s evidence result missing', [goldens(WAITING)[2]], False),
    ('OwnKtLateinitIs\'s Lean package missing', [goldens(WAITING)[3]], False),
    ('OwnKtLateinitIs with no golden (before the activation)', goldens(WAITING), False),
    ('the state before the activation: the waiting line of OwnKtLateinitIs back and no golden', goldens(WAITING), True),
    ('a judged file\'s Lean package missing (OwnKtPair)', [goldens('OwnKtPair')[3]], False),
]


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
        print('ok   12 catalog rows of section 3.15, the 13 rows of section 3.14, no waiting line and the goldens of the twelve agree with the plan')
    bad = 0
    if plant:
        for name, what, mut in PLANTS:
            c2, s2 = (mut(cat), status) if what == 'cat' else (cat, mut(status))
            if (c2, s2) == (cat, status):
                print('FAIL plant did not apply: %s' % name)
                bad += 1
                continue
            new = [p for p in check(root, c2, s2, exists) if p not in base]
            if new:
                print('ok   plant caught: %s (%s)' % (name, new[0][:150]))
            else:
                print('FAIL plant NOT caught: %s' % name)
                bad += 1
        for name, gone, line in GOLDEN_PLANTS:
            s2 = line_back(status) if line else status
            if line and s2 == status:
                print('FAIL plant did not apply: %s' % name)
                bad += 1
                continue
            ex2 = (lambda r, gone=gone: False if r in gone else exists(r))
            new = [p for p in check(root, cat, s2, ex2) if p not in base]
            if new:
                print('ok   plant caught: %s (%s)' % (name, new[0][:150]))
            else:
                print('FAIL plant NOT caught: %s' % name)
                bad += 1
    return 1 if base or bad else 0


if __name__ == '__main__':
    sys.exit(main())
