import sys, re
path = sys.argv[1]
s = open(path, encoding='utf-8').read().split('\n')
# 1. the waiting lines and the comments that head them, except the heading and its first (form) comment
i = s.index('## Waiting fixtures')
j = s.index('## Blockers')
sec = s[i:j]
assert sec[1].startswith('<!-- read by the tools from M2-T12 on; keep the form.')
entries = [l for l in sec if l.startswith('- `tests/fixtures/')]
comments = [l for l in sec[2:] if l.startswith('<!--')]
rest = [l for l in sec[2:] if not l.startswith('- `tests/fixtures/') and not l.startswith('<!--')]
assert rest == [''], rest
print(len(entries), 'waiting lines and', len(comments), 'comments removed')
assert (len(entries), len(comments)) == (154, 7), (len(entries), len(comments))
s[i:j] = sec[:2] + ['']
open(path, 'w', encoding='utf-8').write('\n'.join(s))
