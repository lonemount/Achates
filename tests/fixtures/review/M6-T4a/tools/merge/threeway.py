"""For each conflict region: which side's lines are the base's (unchanged by that side),
and for every resolved line, the word-level edits from the base, from ours and from theirs."""
import difflib, re, sys
auto = open(sys.argv[1], encoding='utf-8').read().split('\n')
res = open(sys.argv[2], encoding='utf-8').read().split('\n')
base = open(sys.argv[3], encoding='utf-8').read().split('\n')
segs=[];cur=[];i=0
while i < len(auto):
    l=auto[i]
    if l.startswith('<<<<<<< '):
        segs.append(('text',cur));cur=[];o=[];t=[];i+=1
        while not auto[i].startswith('======='): o.append(auto[i]);i+=1
        i+=1
        while not auto[i].startswith('>>>>>>> '): t.append(auto[i]);i+=1
        segs.append(('conflict',o,t))
    else: cur.append(l)
    i+=1
segs.append(('text',cur))
pos=0;regions=[]
for n,s in enumerate(segs):
    if s[0]=='text':
        t=s[1]
        for start in range(pos,len(res)-len(t)+1):
            if res[start:start+len(t)]==t: found=start;break
        if n>0: regions.append(res[pos:found])
        pos=found+len(t)
confls=[s for s in segs if s[0]=='conflict']
def words(s): return re.findall(r'\S+|\s+', s)
def wdiff(a,b):
    sm=difflib.SequenceMatcher(None,words(a),words(b)); out=[]
    for tag,i1,i2,j1,j2 in sm.get_opcodes():
        if tag!='equal': out.append(f'{tag} {"".join(words(a)[i1:i2])!r} -> {"".join(words(b)[j1:j2])!r}')
    return out or ['(equal)']
def closest(line, pool):
    return max(pool, key=lambda x: difflib.SequenceMatcher(None,x,line).ratio()) if pool else ''
for r,(c,region) in enumerate(zip(confls,regions),1):
    _,ours,theirs=c
    print(f'\n== region {r}')
    for side,lines in (('ours',ours),('theirs',theirs)):
        for line in lines:
            if not line.strip(): continue
            print(f'  {side} line {"IN BASE verbatim" if line in base else "edited by this side"}: {line[:60]!r}')
    for line in region:
        if not line.strip(): continue
        if line in ours and line in theirs: print(f'  resolved = both sides: {line[:60]!r}'); continue
        if line in ours: print(f'  resolved = ours verbatim: {line[:60]!r}'); continue
        if line in theirs: print(f'  resolved = theirs verbatim: {line[:60]!r}'); continue
        b=closest(line,base); o=closest(line,ours); t=closest(line,theirs)
        print(f'  resolved line (neither side): {line[:60]!r}')
        print('     base->ours:    ', '; '.join(wdiff(b,o)))
        print('     base->theirs:  ', '; '.join(wdiff(b,t)))
        print('     base->resolved:', '; '.join(wdiff(b,line)))
