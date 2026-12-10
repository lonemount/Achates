#!/usr/bin/env python3
"""C2-T1zm (docs/notes/c2-t1zm.md) sampler: every second, the cgroup's counts and each lean process's RSS split. Args: out.tsv stopfile"""
import os, sys, time
out, stop = sys.argv[1], sys.argv[2]
def stat():
    d = {}
    for l in open('/sys/fs/cgroup/memory.stat'):
        k, v = l.split(); d[k] = int(v)
    return d
with open(out, 'w') as f:
    f.write('t\tcurrent\tanon\tfile\tfile_mapped\tshmem\tprocs\n')
    while not os.path.exists(stop):
        cur = int(open('/sys/fs/cgroup/memory.current').read()); s = stat(); ps = []
        for p in os.listdir('/proc'):
            if not p.isdigit(): continue
            try:
                if open(f'/proc/{p}/comm').read().strip() != 'lean': continue
                v = {}
                for l in open(f'/proc/{p}/status'):
                    if l.startswith(('VmRSS', 'RssAnon', 'RssFile', 'RssShmem')): k, x = l.split(':'); v[k] = int(x.split()[0])
                ps.append(f"{p}:{v.get('VmRSS',0)}:{v.get('RssAnon',0)}:{v.get('RssFile',0)}:{v.get('RssShmem',0)}")
            except OSError: pass
        f.write(f"{time.time():.1f}\t{cur}\t{s['anon']}\t{s['file']}\t{s['file_mapped']}\t{s['shmem']}\t{','.join(ps)}\n"); f.flush()
        time.sleep(1)
