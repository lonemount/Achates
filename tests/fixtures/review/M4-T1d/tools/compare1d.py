"""Compares the product's lines (Judge1d) with the reviewer's expectations (probes1d.py): usage compare1d.py expect.txt product.txt.
A REJECT line is compared as the set of codes and details (the lines dropped); an ACCEPT line byte for byte. Prints FAIL/ok per expectation."""
import re, sys

def strip_lines(s):
    inner = s[s.index('[') + 1:s.rindex(']')]
    codes = sorted({re.sub(r'@\d+$', '', e) for e in inner.split(', ') if e})
    return 'REJECT [%s]' % ', '.join(codes)

expect = {}
for line in open(sys.argv[1]):
    probe, mid, rest = line.rstrip('\n').split(' ', 2)
    expect[(probe, mid)] = rest
got = {}
for line in open(sys.argv[2]):
    parts = line.rstrip('\n').split(' ', 2)
    if len(parts) < 2 or parts[1] in ('FACTS', 'INVALID') or parts[0] == 'EMIT':
        continue
    probe, mid = parts[0], parts[1]
    rest = parts[2] if len(parts) > 2 else ''
    got[(probe, mid)] = rest
fails = 0
for key, want in sorted(expect.items()):
    g = got.get(key)
    if g is None:
        print('FAIL %s %s: no line of the product (expected %s)' % (key[0], key[1], want)); fails += 1; continue
    gg = strip_lines(g) if g.startswith('REJECT') else g
    if gg != want:
        print('FAIL %s %s:\n   want %s\n   got  %s' % (key[0], key[1], want, g)); fails += 1
    else:
        print('ok   %s %s' % key)
extra = [k for k in got if k not in expect]
for k in sorted(extra):
    print('FAIL %s %s: a line of the product with no expectation: %s' % (k[0], k[1], got[k])); fails += 1
print('compare1d: %d expectations, %d failures' % (len(expect), fails))
sys.exit(1 if fails else 0)
