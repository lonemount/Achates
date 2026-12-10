#!/usr/bin/env python3
import re, sys, pathlib
# face.py <A_TV> <name>...: the validation score of each probe's blocks at N_TV 2,048 and the given A_TV
atv = int(sys.argv[1]); wa = 8388608 // atv
for n in sys.argv[2:]:
    for line in (pathlib.Path('build/t1ze/probes') / n / 'counts.log').read_text().split('\n'):
        if '=' not in line: continue
        v = dict(re.findall(r"(\w+)=([\d.]+)", line))
        num = 512*int(v['J']) + 4096*int(v['N']) + int(v['Q']) + 8*int(v['P']) + wa*int(v['A'])
        print(n, 'A=%s N=%s' % (v['A'], v['N']), 'score(A_TV %d)=%.4f' % (atv, num/8388608), 'A share %.3f N share %.3f' % (wa*int(v['A'])/8388608, 4096*int(v['N'])/8388608))
