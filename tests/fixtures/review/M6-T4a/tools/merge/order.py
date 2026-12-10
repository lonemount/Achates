"""Order and multiplicity inside each conflict region (M6-T4a, the limited round on the merge of main; regions.py and
threeway.py are M6-T3a's, tests/fixtures/review/M6-T3a/tools/merge/, copied unchanged).
Usage: order.py <auto-merge file> <resolved file> <base file>
A region is ok when: every nonblank line of the resolution is a line of ours or of theirs, verbatim; every nonblank line of
either side is in the resolution or is the base's (then the other side edited it and the edited form is in the resolution);
the lines of each side that are present occur in that side's order; no line occurs more often than ours + theirs have it;
no double blank line and no blank edge. Prints the counts and `region N: ok` or `region N: BAD <why>`."""
import sys, collections
auto=open(sys.argv[1],encoding='utf-8').read().split('\n'); res=open(sys.argv[2],encoding='utf-8').read().split('\n')
base=set(open(sys.argv[3],encoding='utf-8').read().split('\n'))
segs=[];cur=[];i=0
while i<len(auto):
    l=auto[i]
    if l.startswith('<<<<<<< '):
        segs.append(('text',cur));cur=[];o=[];t=[];i+=1
        while not auto[i].startswith('======='): o.append(auto[i]);i+=1
        i+=1
        while not auto[i].startswith('>>>>>>> '): t.append(auto[i]);i+=1
        segs.append(('conflict',o,t))
    else: cur.append(l)
    i+=1
segs.append(('text',cur)); pos=0; regions=[]
for n,s in enumerate(segs):
    if s[0]=='text':
        t=s[1]
        for start in range(pos,len(res)-len(t)+1):
            if res[start:start+len(t)]==t: found=start;break
        if n>0: regions.append(res[pos:found])
        pos=found+len(t)
confls=[s for s in segs if s[0]=='conflict']
def subseq(a,b):
    it=iter(b); return all(x in it for x in a)
nb=lambda L:[x for x in L if x.strip()]
bad_total=0
for r,(c,reg) in enumerate(zip(confls,regions),1):
    _,o,t=c; o,t,rg=nb(o),nb(t),nb(reg); why=[]
    mo,mt,mr=collections.Counter(o),collections.Counter(t),collections.Counter(rg)
    foreign=[x for x in rg if x not in mo and x not in mt]
    if foreign: why.append(f'{len(foreign)} resolution lines from neither side')
    for side,lines in (('ours',o),('theirs',t)):
        dropped=[x for x in lines if x not in mr]
        notbase=[x for x in dropped if x not in base]
        if notbase: why.append(f'{len(notbase)} {side} lines neither in the resolution nor in the base')
        if not subseq([x for x in lines if x in mr], rg): why.append(f'{side} lines out of order')
        print(f'  region {r}: {side} {len(lines)} nonblank lines, {len(lines)-len(dropped)} present, {len(dropped)} dropped (the base\'s: {len(dropped)-len(notbase)})')
    over=[x for x in mr if mr[x]>mo[x]+mt[x]]
    if over: why.append(f'{len(over)} lines more often than ours + theirs')
    if any(not reg[k].strip() and not reg[k-1].strip() for k in range(1,len(reg))): why.append('double blank line')
    if reg and (not reg[0].strip() or not reg[-1].strip()): why.append('blank edge')
    print(f'  region {r}: resolution {len(rg)} nonblank lines; ours + theirs {len(o)+len(t)}')
    print(f'region {r}: ' + ('ok' if not why else 'BAD ' + '; '.join(why)))
    bad_total+=bool(why)
sys.exit(1 if bad_total else 0)
