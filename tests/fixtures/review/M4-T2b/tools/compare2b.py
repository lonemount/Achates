"""The reviewer's expectations against the product's lines (tools/Judge2b.java): an ACCEPT field by field (R and W as sets), a REJECT as
the set of codes and details (the lines are judged by expected/probes.txt). Not product code.
usage: python3 compare2b.py <expect.txt> <product.txt>; exit 1 on a difference"""
import re, sys

FIELDS = re.compile(r'ACCEPT reads=\[(.*?)\] writes=\[(.*?)\] ret=(\S+) assumes=\[(.*?)\] hazards=\[(.*?)\] callees=\[(.*?)\](?: R=\[(.*?)\] W=\[(.*?)\])?$')

def fields(line):
    m = FIELDS.match(line)
    if not m:
        return None
    g = list(m.groups())
    out = {'reads': g[0], 'writes': g[1], 'ret': g[2], 'assumes': g[3], 'hazards': g[4], 'callees': g[5]}
    if g[6] is not None:
        out['R'] = set(x for x in g[6].split(', ') if x)
        out['W'] = set(x for x in g[7].split(', ') if x)
    return out

def codes(line):
    inner = line[line.index('[') + 1:line.index(']')]
    return sorted(set(re.sub(r'@\d+$', '', e) for e in inner.split(', ') if e))

def same(want, got):
    if want in ('NOMANIFEST', 'CRASH', 'STOP'):
        return got == want
    if want.startswith('REJECT'):
        return got.startswith('REJECT') and codes(want) == codes(got)
    if not got.startswith('ACCEPT'):
        return False
    w, g = fields(want), fields(got)
    for k, v in w.items():
        if g.get(k) != v:
            return False
    return True

def main():
    exp, prod = sys.argv[1], sys.argv[2]
    got = {}
    for l in open(prod):
        ps = l.rstrip('\n').split(' ', 2)
        if len(ps) >= 2 and ps[1] in ('NOMANIFEST', 'CRASH', 'INVALID', 'STOP', 'DRIFT'):
            got[(ps[0], 'DOC')] = ps[1]
        elif len(ps) == 3 and ps[1] not in ('FACTS', 'UNNAMED'):
            got[(ps[0], ps[1])] = ps[2]
    n = bad = 0
    for l in open(exp):
        probe, mid, want = l.rstrip('\n').split(' ', 2)
        n += 1
        g = got.get((probe, mid))
        if g is None or not same(want, g):
            bad += 1
            print('FAIL %s %s\n   want %s\n   got  %s' % (probe, mid, want, g))
        else:
            print('ok   %s %s' % (probe, mid))
    print('%d expectations, %d differ' % (n, bad))
    return 1 if bad else 0

if __name__ == '__main__':
    sys.exit(main())
