"""A scratch interpreter of the IR of the M4 examples (section 4's meaning), compared with the JVM in drive.py."""
import json,sys
import os; sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
def w32(v): return ((v+2**31)%2**32)-2**31
def w64(v): return ((v+2**63)%2**64)-2**63
class Obj:
    def __init__(s,cls,fields): s.cls=cls; s.f=fields
class Arr:
    def __init__(s,t,xs): s.t=t; s.xs=xs
class Throw(Exception):
    def __init__(s,c): s.c=c
class Ret(Exception):
    def __init__(s,v): s.v=v
class Brk(Exception):
    def __init__(s,t): s.t=t
def narrow(t,v):
    if t=='Z': return v&1
    if t=='B': v&=0xff; return v-256 if v>=128 else v
    if t=='S': v&=0xffff; return v-65536 if v>=32768 else v
    if t=='C': return v&0xffff
    if t=='J': return w64(v)
    return w32(v)
def default(t): return None if t[0] in 'L[' else 0
class VM:
    def __init__(s,doc):
        s.m={m['id']:m for m in doc['methods']}
        s.cls={c['name']:c for c in doc.get('classes',[])}
    def fields(s,cname):
        fs=[]
        c=cname
        while c in s.cls:
            fs=[(c,f['name'],f['type']) for f in s.cls[c]['fields']]+fs
            c=s.cls[c]['super']
        return fs
    def new(s,cname): return Obj(cname,{(c,n):default(t) for c,n,t in s.fields(cname)})
    def ftype(s,cname,name):
        for f in s.cls[cname]['fields']:
            if f['name']==name: return f['type']
    def call(s,mid,args):
        m=s.m[mid]
        loc={p['name']:a for p,a in zip(m['params'],args)}
        try:
            s.run(m['body'],loc,m)
        except Ret as r: return r.v
        raise Exception('fell off '+mid)
    def run(s,body,loc,m):
        for st in body: s.stmt(st,loc,m)
    def stmt(s,st,loc,m):
        k=st['k']
        if k=='assign':
            loc[st['local']]=s.expr(st['value'],loc,m)
        elif k=='store':
            v=s.expr(st['value'],loc,m); p=st['place']
            if p['k']=='field':
                o=loc[p['base']['name']]; t=s.ftype(p['class'],p['name'])
                o.f[(p['class'],p['name'])]=v if t[0] in 'L[' else narrow(t,v)
            else:
                a=loc[p['array']['name']]; i=s.expr(p['index'],loc,m)
                t=a.t[1:]
                a.xs[i]=v if t[0] in 'L[' else narrow(t,v)
        elif k=='check.nonnull':
            if loc[st['place']['name']] is None: raise Throw('java.lang.NullPointerException')
        elif k=='check.index':
            a=loc[st['array']['name']]; i=s.expr(st['index'],loc,m)
            if i<0 or i>=len(a.xs): raise Throw('java.lang.ArrayIndexOutOfBoundsException')
        elif k=='check.newsize':
            if s.expr(st['length'],loc,m)<0: raise Throw('java.lang.NegativeArraySizeException')
        elif k=='check.divisor':
            if s.expr(st['divisor'],loc,m)==0: raise Throw('java.lang.ArithmeticException')
        elif k=='return':
            v=s.expr(st['value'],loc,m) if 'value' in st else None
            raise Ret(v)
        elif k=='throw': raise Throw(st['class'])
        elif k=='call': s.expr(st,loc,m)
        elif k=='if':
            s.run(st['then'] if s.cond(st['cond'],loc,m) else st['else'],loc,m)
        elif k=='loop':
            while True:
                try: s.run(st['body'],loc,m)
                except Brk as b:
                    if b.t==st['id']: break
                    raise
        elif k=='break': raise Brk(st['target'])
        else: raise Exception('stmt '+k)
    def cond(s,c,loc,m):
        a=s.expr(c['left'],loc,m); b=s.expr(c['right'],loc,m)
        return {'icmpeq':a==b,'icmpne':a!=b,'icmplt':a<b,'icmpge':a>=b,'icmpgt':a>b,'icmple':a<=b}[c['op']]
    def expr(s,e,loc,m):
        k=e['k']
        if k=='const': return None if e['value']=='null' else int(e['value'])
        if k=='load':
            p=e['place']
            if p['k']=='local': return loc[p['name']]
            if p['k']=='field': return loc[p['base']['name']].f[(p['class'],p['name'])]
            if p['k']=='elem': return loc[p['array']['name']].xs[s.expr(p['index'],loc,m)]
        if k=='unop': return w32(-s.expr(e['arg'],loc,m))
        if k=='binop':
            a=s.expr(e['left'],loc,m); b=s.expr(e['right'],loc,m); op=e['op']
            if op=='iadd': return w32(a+b)
            if op=='isub': return w32(a-b)
            if op=='imul': return w32(a*b)
            if op=='idiv':
                if a==-2**31 and b==-1: return a
                q=abs(a)//abs(b); return w32(q if (a<0)==(b<0) else -q)
            raise Exception('op '+op)
        if k=='conv':
            a=s.expr(e['arg'],loc,m); op=e['op']
            if op=='i2b': return narrow('B',a)
            if op in ('ofBool','ofByte','ofShort','ofChar'): return a
            raise Exception('conv '+op)
        if k=='alen': return len(loc[e['array']['name']].xs)
        if k=='new': return s.new(e['class'])
        if k=='newarray': return Arr(e['type'],[default(e['type'][1:])]*s.expr(e['length'],loc,m))
        if k=='call':
            return s.call(e['target'],[s.expr(a,loc,m) for a in e['args']])
        raise Exception('expr '+k)
def show(v):
    if v is None: return 'null'
    if isinstance(v,int): return str(v)
    if isinstance(v,Arr): return '['+','.join(show(x) for x in v.xs)+']'
    if isinstance(v,Obj):
        parts=[]
        for (c,n),x in v.f.items():
            parts.append('%s=%s'%(n,('len%d'%len(x.xs)) if isinstance(x,Arr) else show(x)))
        return '{'+','.join(parts)+'}'
    return str(v)
def attempt(vm,tag,fn):
    try: r=show(fn())
    except Throw as t: r='throws '+t.c
    except IndexError: r='throws java.lang.ArrayIndexOutOfBoundsException'
    print('%s: %s'%(tag,r))
