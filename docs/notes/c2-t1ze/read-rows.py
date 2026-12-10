#!/usr/bin/env python3
# read-rows.py <rows.tsv>: decision "C2-T1ze"'s readings of scan-cycles-and-carried.py's rows (--rows=<file>).
# Cycles: the columns of the scan (members, calls, largest p_f, sum p_f, ins, N~, A, score~ at N_TV 2,048 and A_TV 131,072);
#   a cycle's score at another A_TV adds (8,388,608 / A_TV - 64) x A / 8,388,608.
# Loops: a region with two or more functions is a block; its upper readings J~ = 2 fn^2 (every join reached twice),
#   N~ = 1.5 ins + 4.5 fn loc (C2-T1zd's 1.5 tokens an instruction; each function's signature and the calls into it carry
#   every slot: 4.3 to 5.3 tokens a parameter a function in F3's probes), Q~ = st^2, P~ = b x N~, A~ = fn x loc^2.
import collections, sys
cy, lo = [], []
for l in open(sys.argv[1]):
    f = l.rstrip('\n').split('\t')
    if f[0] == 'cycle':
        m, calls, mp, sp, ins, N, A = map(int, f[1:8]); cy.append((m, calls, mp, sp, ins, N, A, float(f[8]), f[9], f[10]))
    else:
        loc, fn = int(f[1]), int(f[2]); ins, st, b = map(int, f[7:10]); lo.append((loc, fn, ins, st, b, f[5], f[6]))
def cs(c, atv): return c[7] + (8388608 // atv - 64) * c[6] / 8388608
def ls(r, atv):
    loc, fn, ins, st, b = r[:5]; N = 1.5 * ins + 4.5 * fn * loc
    return (512 * 2 * fn * fn + 4096 * N + st * st + 8 * b * N + (8388608 // atv) * fn * loc * loc) / 8388608
print('== cycles (two or more methods)')
multi = [c for c in cy if c[0] >= 2]; w = [c for c in multi if c[7] <= 1]
print('cycles', len(multi), 'within today', len(w), '| within: most members', max(c[0] for c in w), 'largest p_f', max(c[2] for c in w),
      'most in all', max(c[3] for c in w), 'largest N~', max(c[5] for c in w), 'largest A', max(c[6] for c in w))
print('every cycle: largest p_f', max(c[2] for c in cy), '| one method calling itself: largest p_f', max(c[2] for c in cy if c[0] == 1))
print('within today, by members', sorted(collections.Counter(c[0] for c in w).items()))
for atv in (16384, 8192):
    w2 = [c for c in w if cs(c, atv) <= 1]
    print('A_TV %d: within %d (cut %d); within with p_f > 16: %d, with more than 128 in all: %d' % (
        atv, len(w2), len(w) - len(w2), sum(1 for c in w2 if c[2] > 16), sum(1 for c in w2 if c[3] > 128)))
print('within today, the 8 highest score~ (members, largest p_f, in all, N~, A, score~, a member):')
for c in sorted(w, key=lambda c: -c[7])[:8]: print('  ', c[0], c[2], c[3], c[5], c[6], round(c[7], 3), c[9][:100])
print('within today, the 5 most in all:')
for c in sorted(w, key=lambda c: -c[3])[:5]: print('  ', c[0], c[2], c[3], c[5], c[6], round(c[7], 3), c[9][:100])
print('== loop regions')
blocks = [r for r in lo if r[1] >= 2]
print('regions', len(lo), 'with two or more functions (a block)', len(blocks), '| largest loc of any region', max(r[0] for r in lo))
prev = None
for atv in (131072, 65536, 32768, 16384, 8192):
    wl = [r for r in blocks if ls(r, atv) <= 1]
    print('A_TV %6d: within %5d%s | largest loc within %d | loc >= 32 within %d, >= 41 %d, >= 48 %d' % (
        atv, len(wl), '' if prev is None else ' (%d fewer than today)' % (prev - len(wl)), max(r[0] for r in wl),
        sum(1 for r in wl if r[0] >= 32), sum(1 for r in wl if r[0] >= 41), sum(1 for r in wl if r[0] >= 48)))
    prev = prev if prev is not None else len(wl)
print('within at 16,384, the 4 largest loc (loc, fn, ins, score~ today, at 16,384, method):')
for r in sorted((r for r in blocks if ls(r, 16384) <= 1), key=lambda r: (-r[0], -r[1]))[:4]:
    print('  ', r[0], r[1], r[2], round(ls(r, 131072), 3), round(ls(r, 16384), 3), r[6][:100])
print('regions with loc > 48 (loc, fn, ins, score~ today):', [(r[0], r[1], r[2], round(ls(r, 131072), 2)) for r in lo if r[0] > 48])
