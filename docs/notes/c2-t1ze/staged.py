#!/usr/bin/env python3
import pathlib, subprocess, sys, re
# staged.py <probe> <members> <params>: C2-T1n's MeasureBoth.lean (Params16_31, read only), regenerated for a cycle of
# <members> members m0.. and a caller of <params> int parameters: every per-member command kept for the members that exist
src = pathlib.Path('/home/wenye/projects/codetrans/achates/wt/C2-T1n/build/C2-T1n/t1zd/Params16_31/pkg/MeasureBoth.lean').read_text().splitlines()
name, m, p = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]); cls = name.replace('-', '_')
d = pathlib.Path('build/t1ze/probes') / name; pkg = d / 'pkg'
names = sorted('m%d' % i for i in range(m)); out = []
def member_of(line):
    mm = re.search(r'Params16_31[.#](m\d+)\b', line); return mm.group(1) if mm else None
for line in src:
    k = re.search(r'achates_tv_component_(member_at|layout_member|dependencies_at|step_at) Ir\.doc _root_\.Params16_31\.m0 (\d+)$', line)
    if k:
        if int(k.group(2)) < m: out.append(line)
        continue
    if 'achates_tv_component_layout_finish' in line: out.append(re.sub(r' 16$', ' %d' % m, line)); continue
    if 'achates_tv_fixed_point_member' in line:
        if member_of(line) in names: pass
        else: continue
        out.append(line); continue
    mem = member_of(line)
    if mem is not None and mem != 'm0' and mem not in names and 'achates_tv_component' not in line: continue
    out.append(line)
# projections are numbered by the sorted names
j = 0; fixed = []
for line in out:
    if 'achates_tv_fixed_point_member' in line:
        line = re.sub(r'"projection/\d+"', '"projection/%d"' % j, line); j += 1
    fixed.append(line)
text = '\n'.join(fixed) + '\n'
text = text.replace('(' + 'I' * 31 + ')I', '(' + 'I' * p + ')I').replace('Params16_31', cls)
(pkg / 'MeasureBoth.lean').write_text(text)
subprocess.run(['bash', 'scripts/lake.sh', '--root', 'build/t1n', '-C', str(pkg), 'build', 'Types', 'Consts', 'Funs', 'Ir'], stdout=open(d / 'build.log', 'w'), stderr=subprocess.STDOUT, check=True)
r = subprocess.run(['bash', 'scripts/lake.sh', '--root', 'build/t1n', '-C', str(pkg), 'env', 'lean', 'MeasureBoth.lean'], stdout=open(d / 'staged.log', 'w'), stderr=subprocess.STDOUT)
t = (d / 'staged.log').read_text(); hb = re.findall(r'BOUND (\S+) raw_hb=(\d+)', t)
big = sorted(((int(h), l) for l, h in hb), reverse=True)[:2]
print(name, 'rc=%d' % r.returncode, 'stages=%d' % len(hb), 'both=%s' % dict(hb).get('both'), 'largest:', big, [l[:200] for l in t.splitlines() if 'error' in l][:2])
