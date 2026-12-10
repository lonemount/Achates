import sys,struct,zipfile,collections,glob
# opcode lengths; variable ones handled
L=[1]*256
for o in [16,18,188]:L[o]=2
for o in [17,19,20,132,178,179,180,181,182,183,184,187,189,192,193]+list(range(153,169))+[198,199]:L[o]=3
for o in list(range(21,26))+list(range(54,59))+[169]:L[o]=2
L[197]=4
for o in [185,186,200,201]:L[o]=5
def scan(code):
    i=0;n=len(code);c=collections.Counter()
    while i<n:
        o=code[i];c[o]+=1
        if o==170:
            p=(i+4)&~3;lo,hi=struct.unpack('>ii',code[p+4:p+12]);i=p+12+4*(hi-lo+1)
        elif o==171:
            p=(i+4)&~3;k=struct.unpack('>i',code[p+4:p+8])[0];i=p+8+8*k
        elif o==196:
            i+=6 if code[i+1]==132 else 4
        else:i+=L[o]
    return c
def cls(b):
    p=8;cnt=struct.unpack('>H',b[p:p+2])[0];p+=2;k=1;u={}
    while k<cnt:
        t=b[p];
        if t==1:
            l=struct.unpack('>H',b[p+1:p+3])[0];u[k]=b[p+3:p+3+l];p+=3+l
        elif t in(7,8,16,19,20):p+=3
        elif t==15:p+=4
        elif t in(3,4,9,10,11,12,17,18):p+=5
        elif t in(5,6):p+=9;k+=1
        else:return
        k+=1
    p+=6;ni=struct.unpack('>H',b[p:p+2])[0];p+=2+2*ni
    def attrs(p):
        n=struct.unpack('>H',b[p:p+2])[0];p+=2;out=[]
        for _ in range(n):
            nm,l=struct.unpack('>HI',b[p:p+6]);out.append((u.get(nm),p+6,l));p+=6+l
        return p,out
    nf=struct.unpack('>H',b[p:p+2])[0];p+=2
    for _ in range(nf):p,_a=attrs(p+6)
    nm=struct.unpack('>H',b[p:p+2])[0];p+=2
    for _ in range(nm):
        name=u.get(struct.unpack('>H',b[p+2:p+4])[0],b'?');desc=u.get(struct.unpack('>H',b[p+4:p+6])[0],b'?')
        p,a=attrs(p+6)
        for an,s,l in a:
            if an==b'Code':
                cl=struct.unpack('>I',b[s+4:s+8])[0]
                yield name.decode('latin1')+desc.decode('latin1'),scan(b[s+8:s+8+cl])
tot=0;T=[100,180,264,400];stores=(79,80,81,82,83,84,85,86)
rows=[];a=collections.Counter();bb=collections.Counter()
for j in sys.argv[1:]:
    z=zipfile.ZipFile(j)
    for e in z.namelist():
        if not e.endswith('.class'):continue
        for m,c in cls(z.read(e)) or []:
            tot+=1;st=sum(c[o] for o in stores);aal=c[50];inner=min(st,aal)
            for t in T:
                if st>=t:a['stores>=%d'%t]+=1
                if st>=t and aal>=1:a['stores>=%d,aaload>=1'%t]+=1
                if inner>=t:bb['min(stores,aaload)>=%d'%t]+=1
            if st>=100 and aal>=1 or inner>=50:rows.append((st,aal,e[:-6]+'.'+m[:70]))
print('methods',tot);print(sorted(a.items()));print(sorted(bb.items()))
for r in sorted(rows,reverse=True)[:15]:print(r)
