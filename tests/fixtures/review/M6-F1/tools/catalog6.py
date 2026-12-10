#!/usr/bin/env python3
"""catalog6.py <root> [--plant]: the catalog rows, the waiting lines, the goldens and the coverage tokens of M6-F1's seven files,
against the headers and plan/M6-tasks.md's rule for the groups (the test writer's group decides the waiting line; "Each group's
last activation commit writes its Done line and removes its lines"), from docs/fixture-format.md 3.1 and 3.3 and the "Waiting
lines at the switch" section. Group none waits for nothing from the switch on; group N (KtBangBang) waited for M6-T1b, M6-T1e,
M6-T1c, M6-T1d with no golden until M6-T1c's activation, and from it on waits for nothing either (the reviewer's step after
M6-T1c's dry run). So no file has a waiting line, and each has, under every compiler of its header, its IR, manifest, evidence
and Lean goldens. Prints ok/FAIL lines; exit 1 on any FAIL. --plant mutates STATUS.md, the catalog or the golden list in memory,
one plant at a time, and reports whether a new problem appeared (a plant that adds none, or does not apply, is a FAIL)."""
import os
import re
import sys

FILES = {
    # stem: (catalog name, group, compilers column)
    'kotlin/tricky/KtBangBang.kt': ('KtBangBang', 'N', 'K'),
    'kotlin/tricky/KtLetApplyAlso.kt': ('KtLetApplyAlso', 'none', 'K'),
    'kotlin/tricky/KtNamedArgs.kt': ('KtNamedArgs', 'none', 'K'),
    'kotlin/spec/UnsupCoroutine.kt': ('UnsupCoroutine', 'none', 'K'),
    'kotlin/spec/UnsupKotlinLambda.kt': ('UnsupKotlinLambda', 'none', 'K'),
    'kotlin/spec/UnsupKotlinStringTemplate.kt': ('UnsupKotlinStringTemplate', 'none', 'K'),
    'java/spec/UnsupSwitchPattern.java': ('UnsupSwitchPattern', 'none', 'J'),
}
GROUP_N_TASKS = ['M6-T1b', 'M6-T1e', 'M6-T1c', 'M6-T1d']
# the groups that wait for no task: none from the switch, N from M6-T1c's activation (the step after its dry run)
ACTIVE = ('none', 'N')
# KtBangBang's waiting line as M6-S1 wrote it (the plants of the state before the activation)
N_LINE = '- `tests/fixtures/kotlin/tricky/KtBangBang.kt` · M6-T1b, M6-T1e, M6-T1c, M6-T1d · architect, 2026-10-18 (M6-S1; M6-F1, group N)'


def goldens(c, stem):
    """the four goldens of a build, under tests/fixtures/expected (the Lean package is a directory)"""
    return ['ir/%s/%s.ir.json' % (c, stem), 'manifest/%s/%s.manifest.json' % (c, stem), 'evidence/%s/%s.evidence.json' % (c, stem),
            'lean/%s/%s' % (c, stem)]


def check(root, catalog, status, tokens, exists):
    fails = []
    fail = fails.append
    # the waiting entries of STATUS.md (fixture-format 3.1)
    waiting = {}
    sec = status.split('\n## Waiting fixtures', 1)
    if len(sec) == 2:
        body = sec[1].split('\n## ', 1)[0]
        for ln in body.split('\n'):
            if ln.startswith('- '):
                m = re.match(r'^- `([^`]+)` · ([^·]+?)(?: · .*)?$', ln)
                if not m:
                    fail('waiting-syntax: %s' % ln[:80])
                    continue
                waiting.setdefault(m.group(1), []).extend(t.strip() for t in m.group(2).split(','))
    for stem, (name, group, comp) in FILES.items():
        fx = os.path.join(root, 'tests/fixtures', stem)
        text = open(fx, encoding='utf-8').read()
        head = text.split('\n\n', 1)[0]
        rows = [ln for ln in catalog if ln.startswith('| `%s` |' % name)]
        if len(rows) != 1:
            fail('%s: %d catalog rows named `%s`' % (stem, len(rows), name))
            continue
        cells = [c.strip() for c in rows[0].strip().strip('|').split('|')]
        if 'M6' not in cells:
            fail('%s: the catalog row has no M6 column: %s' % (stem, rows[0][:120]))
        if not re.search(r'^// milestone: M6$', head, re.M):
            fail('%s: header milestone is not M6' % stem)
        last = cells[-1]
        if not last.startswith('written (M6-F1; group %s' % group):
            fail('%s: catalog status %r does not say written (M6-F1; group %s ...)' % (stem, last, group))
        if comp not in cells:
            fail('%s: the compilers column is not %s' % (stem, comp))
        hc = re.search(r'^// compilers: (.*)$', head, re.M).group(1)
        if (comp == 'K' and hc != 'kotlinc') or (comp == 'J' and set(hc.split(', ')) != {'javac', 'ecj'}):
            fail('%s: header compilers %s against the catalog column %s' % (stem, hc, comp))
        path = 'tests/fixtures/' + stem
        ids = waiting.get(path, [])
        if group in ACTIVE and ids:
            fail('%s: group %s but a waiting line names %s' % (stem, group, ids))
        held = [d for d in waiting if d.endswith('/') and path.startswith(d)]   # fixture-format 3.1: a directory line holds what is under it
        if group in ACTIVE and held:
            fail('%s: group %s but the directory line of %s holds it' % (stem, group, held))
        if group not in ACTIVE and sorted(ids) != sorted(GROUP_N_TASKS):
            fail('%s: group %s but the waiting line names %s' % (stem, group, ids))
        for c in hc.split(', '):
            gs = goldens(c, stem.rsplit('.', 1)[0])
            have = [exists(g) for g in gs]
            if group in ACTIVE and not all(have):
                fail('%s: group %s without its %s goldens %s' % (stem, group, c, [g for g, h in zip(gs, have) if not h]))
            if group not in ACTIVE and any(have):
                fail('%s: waiting with %s goldens %s (waiting-active)' % (stem, c, [g for g, h in zip(gs, have) if h]))
        for cm in re.finditer(r'^// covers: (.*)$', head, re.M):
            for t in cm.group(1).split(', '):
                base = t.split('@')[0]
                if base.startswith('rule:'):
                    if not (base + '@accept' in tokens and base + '@reject' in tokens):
                        fail('%s: covers token %s has no @accept/@reject pair in plan/coverage.toml [M6]' % (stem, t))
                elif base not in tokens:
                    fail('%s: covers token %s is not in plan/coverage.toml [M6]' % (stem, t))
    return fails


def main():
    root = os.path.abspath(sys.argv[1])
    plant = '--plant' in sys.argv[2:]
    catalog = open(os.path.join(root, 'tests/fixtures/CATALOG.md'), encoding='utf-8').read().split('\n')
    status = open(os.path.join(root, 'STATUS.md'), encoding='utf-8').read()
    coverage = open(os.path.join(root, 'plan/coverage.toml'), encoding='utf-8').read()
    # the M6 tokens of plan/coverage.toml ([M6] and [M6.kotlin])
    m6_text = ''
    for part in re.split(r'(?m)^(?=\[)', coverage):
        if part.startswith('[M6]') or part.startswith('[M6.'):
            m6_text += part
    tokens = set(re.findall(r'"((?:pitfall|corner|tricky|rule):[a-z][a-z0-9-]*(?:@[a-z]+)?)"', m6_text))
    exp = os.path.join(root, 'tests/fixtures/expected')

    def exists(rel):
        return os.path.exists(os.path.join(exp, rel))
    base = check(root, catalog, status, tokens, exists)
    for f in base:
        print('FAIL ' + f)
    if not base:
        print('ok   %d catalog rows, waiting lines, goldens and covers tokens agree with the headers and the groups' % len(FILES))
    bad = 0
    if plant:
        head = '\n## Waiting fixtures\n'
        bang = goldens('kotlinc', 'kotlin/tricky/KtBangBang')

        def at_head(lines):
            return lambda t: t.replace(head, head + ''.join(ln + '\n' for ln in lines), 1)

        def without(rels):
            return lambda r: False if r in rels else exists(r)
        plants = [
            # (name, STATUS.md mutation or None, catalog mutation or None, exists or None)
            ('KtBangBang\'s waiting line back (before the activation)', at_head([N_LINE]), None, None),
            ('KtBangBang waiting for one task of group N (M6-T1c)', at_head(['- `tests/fixtures/kotlin/tricky/KtBangBang.kt` · M6-T1c · x']), None, None),
            ('a waiting line for a group-none file (KtNamedArgs)', at_head(['- `tests/fixtures/kotlin/tricky/KtNamedArgs.kt` · M6-T1b · x']), None, None),
            ('a directory line over KtBangBang\'s directory (kotlin/tricky/)', at_head(['- `tests/fixtures/kotlin/tricky/` · M6-T2c · x']), None, None),
            ('the catalog row of KtBangBang marked group none', None, lambda c: [ln.replace('written (M6-F1; group N', 'written (M6-F1; group none') for ln in c], None),
            ('KtBangBang\'s IR golden missing (kotlinc)', None, None, without({bang[0]})),
            ('KtBangBang\'s manifest golden missing (kotlinc)', None, None, without({bang[1]})),
            ('KtBangBang\'s evidence result missing (kotlinc)', None, None, without({bang[2]})),
            ('KtBangBang\'s Lean package missing (kotlinc)', None, None, without({bang[3]})),
            ('KtBangBang with no golden (before the activation)', None, None, without(set(bang))),
            ('the state before the activation: KtBangBang\'s line back and no golden', at_head([N_LINE]), None, without(set(bang))),
            ('a group-none evidence result missing (ecj UnsupSwitchPattern)', None, None, without({goldens('ecj', 'java/spec/UnsupSwitchPattern')[2]})),
            ('a group-none Lean package missing (kotlinc KtNamedArgs)', None, None, without({goldens('kotlinc', 'kotlin/tricky/KtNamedArgs')[3]})),
        ]
        for name, ms, mc, ex in plants:
            s2 = ms(status) if ms else status
            c2 = mc(catalog) if mc else catalog
            if (ms and s2 == status) or (mc and c2 == catalog):
                print('FAIL plant did not apply: %s' % name)
                bad += 1
                continue
            new = [p for p in check(root, c2, s2, tokens, ex or exists) if p not in base]
            print(('ok   plant caught: %s (%s)' % (name, new[0][:150])) if new else ('FAIL plant NOT caught: %s' % name))
            bad += 0 if new else 1
    return 1 if base or bad else 0


if __name__ == '__main__':
    sys.exit(main())
