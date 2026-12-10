"""The renumbering commit (decision "M6-T4a-number", items 3 and 5): read `git show -U0 <commit>` on stdin and check that
every changed line pair differs by "10e" -> "10f" alone, that the pairs are exactly the places item 3 lists (file and a
phrase of the line), and nothing else. Usage: git show --format= -U0 <commit> | renumber.py"""
import sys
PLACES = [  # (file, a phrase of the old line), decision "M6-T4a-number", item 3
    ('docs/ir-spec.md', 'Section 10e adds its validator rules'),
    ('docs/ir-spec.md', 'V1 to V6 word for word, in 10e.'),
    ('docs/ir-spec.md', 'its checks are 10e'),
    ('docs/ir-spec.md', '## 10e. Validator rules for closed class trees (M6)'),
    ('docs/ownership.md', "10e's checked facts"),
    ('docs/ownership.md', 'after 10e has checked'),
    ('docs/naming.md', 'ir-spec 2.6.1/10e'),
    ('docs/notes/m6-t4a-text.md', 'Section 10e holds V1'),
    ('docs/notes/m6-t4a-text-check.py', '10e. Validator rules for closed class trees (M6)'),
]
old, new, f, bad = [], [], None, 0
for l in sys.stdin.read().split('\n'):
    if l.startswith('+++ '): f = l[6:]
    elif l.startswith('---'): pass
    elif l.startswith('-'): old.append((f, l[1:]))
    elif l.startswith('+'): new.append((f, l[1:]))
if len(old) != len(new):
    print(f'BAD: {len(old)} removed lines against {len(new)} added'); sys.exit(1)
left = list(PLACES)
for (fo, o), (fn, n) in zip(old, new):
    ok = fo == fn and o.count('10e') == 1 and o.replace('10e', '10f') == n
    hit = next((p for p in left if p[0] == fo and p[1] in o), None)
    if hit: left.remove(hit)
    print(('ok ' if ok and hit else 'BAD'), fo, repr((hit or (None, o[:60]))[1]), '| 10e->10f alone:', ok, '| a listed place:', bool(hit))
    bad += not (ok and hit)
for p in left:
    print('BAD: listed place not changed:', p); bad += 1
print(f'{len(old)} changed line pairs, {len(PLACES)} listed places, bad {bad}')
sys.exit(1 if bad else 0)
