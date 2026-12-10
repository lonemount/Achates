"""A scratch checker for the M4 examples: a few rules of sections 10 to 10c, enough to catch hand-derivation mistakes."""
import json,re
PRIM={'Z','B','S','C','I','J'}
def acc(t):   # access type
    return 'I' if t in ('Z','B','S','C','I') else t
def is_arr(t): return t.startswith('[')
def is_cls(t): return t.startswith('L')
def check_doc(doc):
    errs=[]
    classes={c['name']:c for c in doc.get('classes',[])}
    names=[c['name'] for c in doc.get('classes',[])]
    if names!=sorted(names,key=lambda x:x.encode()): errs.append('V-CLS-1 order')
    methods={m['id']:m for m in doc['methods']}
    ids=[m['id'] for m in doc['methods']]
    if ids!=sorted(ids,key=lambda x:x.encode()): errs.append('V-DOC-2 order')
    named=set()
    def ftype(cls,name):
        c=cls
        while c in classes:
            for f in classes[c]['fields']:
                if f['name']==name: return c,f['type']
            c=classes[c]['super']
        return None
    for m in doc['methods']:
        if 'refused' in m: continue
        errs+=check_method(m,methods,classes,named)
    # V-CLS-2: every named class has a record
    for n in named:
        if n not in classes and not n.startswith('java.'): errs.append('V-CLS-2 no record for '+n)
    reach=set(named)
    changed=True
    while changed:
        changed=False
        for n in list(reach):
            if n in classes:
                s=classes[n]['super']
                if s in classes and s not in reach: reach.add(s); changed=True
                for f in classes[n]['fields']:
                    t=f['type']
                    if t.startswith('L') and t[1:-1].replace('/','.') in classes and t[1:-1].replace('/','.') not in reach:
                        reach.add(t[1:-1].replace('/','.')); changed=True
    for n in classes:
        if n not in reach: errs.append('V-CLS-2 unreachable record '+n)
    if ('classes' in doc) != bool(named): errs.append('V-CLS-1 presence')
    return errs
def cname(t): return t[1:-1].replace('/','.')
def check_method(m,methods,classes,named):
    errs=[]; mid=m['id']
    locs={p['name']:p['type'] for p in m['params']}
    for l in m['locals']: locs[l['name']]=l['type']
    # signature
    mm=re.match(r'^(.*?)#(.*?)\((.*)\)(.*)$',mid)
    cls,name,desc,ret=mm.groups()
    # parse descriptor params
    ps=[];i=0
    while i<len(desc):
        j=i
        while desc[j]=='[': j+=1
        if desc[j]=='L': j=desc.index(';',j)
        ps.append(desc[i:j+1]); i=j+1
    clsdesc='L'+cls.replace('.','/')+';'
    inst = len(m['params'])==len(ps)+1
    if inst:
        if m['params'][0]['name']!='this' or m['params'][0]['type']!=clsdesc: errs.append(mid+' V-SIG-1 this')
        if [p['type'] for p in m['params'][1:]]!=ps: errs.append(mid+' V-SIG-1 params')
    else:
        if [p['type'] for p in m['params']]!=ps: errs.append(mid+' V-SIG-1 params')
    if m['ret']['type']!=ret: errs.append(mid+' V-SIG-1 ret')
    for t in list(locs.values())+[m['ret']['type']]:
        if is_cls(t): named.add(cname(t))
    assigned=[]
    def etype(e):
        k=e['k']
        if k=='const': return e['type']
        if k=='load': return ptype(e['place'])
        if k=='unop': return 'I' if e['op']=='ineg' else 'J'
        if k=='binop':
            op=e['op']
            if op in ('lcmp',): return 'I'
            return 'J' if op[0]=='l' else 'I'
        if k=='conv':
            op=e['op']
            return {'i2l':'J','l2i':'I','ofBool':'I','ofByte':'I','ofShort':'I','ofChar':'I','i2b':'I','i2s':'I','i2c':'I','toBool':'Z','toByte':'B','toShort':'S','toChar':'C'}[op]
        if k=='alen': return 'I'
        if k=='new': named.add(e['class']); return 'L'+e['class'].replace('.','/')+';'
        if k=='newarray': return e['type']
        if k=='call': return calltype(e)
        raise Exception('etype '+k)
    def ptype(p):
        if p['k']=='local':
            if p['name'] not in locs: errs.append(mid+' V-USE-1 '+p['name']); return '?'
            return locs[p['name']]
        if p['k']=='elem': return acc(ptype(p['array'])[1:])
        if p['k']=='field':
            bt=ptype(p['base'])
            if not is_cls(bt): errs.append(mid+' V-FIELD-1 base not class'); return '?'
            named.add(p['class'])
            # chain
            c=cname(bt); ok=False
            while c in classes:
                if c==p['class']: ok=True;break
                c=classes[c]['super']
            if not ok: errs.append(mid+' V-FIELD-1 class chain')
            f=[f for f in classes.get(p['class'],{}).get('fields',[]) if f['name']==p['name']]
            if not f: errs.append(mid+' V-FIELD-1 no field '+p['name']); return '?'
            return acc(f[0]['type'])
    def calltype(e):
        t=e['target']
        if t not in methods: errs.append(mid+' V-CALL-2 '+t); return '?'
        cm=methods[t]
        if 'refused' in cm: errs.append(mid+' V-CALL-2 refused callee'); return '?'
        if len(e['args'])!=len(cm['params']): errs.append(mid+' V-CALL-1 count '+t)
        else:
            for a,p in zip(e['args'],cm['params']):
                at=etype(a); pt=acc(p['type']) if p['type'] in PRIM else p['type']
                if is_cls(at) and is_cls(pt): continue
                if at!=pt: errs.append(mid+' V-CALL-1 type %s vs %s in %s'%(at,pt,t))
        inst=len(cm['params'])>0 and cm['params'][0]['name']=='this'
        if inst!=('dispatch' in e): errs.append(mid+' V-CALL-3 dispatch '+t)
        if inst and e['args'][0]['k']!='load': errs.append(mid+' V-CALL-3 receiver')
        r=cm['ret']['type']
        return r if r=='V' else acc(r) if r in PRIM else r
    def writes(s,x):
        k=s['k']
        if k=='assign' and s['local']==x: return True
        for key in ('then','else','body','default'):
            if key in s:
                for t in s[key]:
                    if writes(t,x): return True
        if k=='switch':
            for c in s['cases']:
                for t in c['body']:
                    if writes(t,x): return True
        return False
    def needs_nn(s):
        out=[]
        def pl(p):
            if p['k']=='elem': out.append(p['array']['name'])
            if p['k']=='field': out.append(p['base']['name'])
        def ex(e):
            k=e['k']
            if k=='load': pl(e['place']) if e['place']['k']!='local' else None
            if k=='alen': out.append(e['array']['name'])
            if k=='call':
                cm=methods.get(e['target'])
                if cm and 'dispatch' in e and not e['target'].split('#')[1].startswith('<init>'):
                    if e['args'][0]['k']=='load' and e['args'][0]['place']['k']=='local': out.append(e['args'][0]['place']['name'])
                for a in e['args']: ex(a)
            for key in ('arg','left','right'):
                if key in e and isinstance(e[key],dict): ex(e[key])
        if s['k']=='assign': ex(s['value'])
        if s['k']=='store': pl(s['place']); ex(s['value'])
        if s['k']=='check.index': out.append(s['array']['name'])
        if s['k']=='call': ex(s)
        if s['k']=='return' and 'value' in s: ex(s['value'])
        if s['k']=='if': pass
        return out
    def arr(stmts):
        nn=set()
        for s in stmts:
            for x in needs_nn(s):
                if x not in nn: errs.append(mid+' V-NN-1 %s at %s'%(x,json.dumps(s)[:80]))
            k=s['k']
            if k=='assign':
                t=etype(s['value'])
                lt=locs.get(s['local'])
                assigned.append(s['local'])
                if lt is None: errs.append(mid+' V-USE-1 assign '+s['local'])
                elif t=='V': errs.append(mid+' V-CALL-4')
                elif not (lt==t or (is_cls(lt) and is_cls(t))): errs.append(mid+' V-ASG-1 %s := %s (%s)'%(s['local'],t,lt))
            elif k=='store':
                pt=ptype(s['place']); vt=etype(s['value'])
                if not (pt==vt or (is_cls(pt) and is_cls(vt))): errs.append(mid+' V-STORE-1 %s vs %s'%(pt,vt))
            elif k=='check.nonnull':
                nn.add(s['place']['name'])
            elif k=='call': calltype(s)
            elif k=='if':
                arr(s['then']); arr(s['else'])
            elif k in ('loop','block'): arr(s['body'])
            elif k=='return':
                if 'value' in s:
                    rt=m['ret']['type']
                    vt=etype(s['value'])
                    if rt=='V': errs.append(mid+' V-RET-1')
                    elif rt in ('Z','B','S','C'):
                        pass
                    elif not (acc(rt)==vt or (is_cls(rt) and is_cls(vt))): errs.append(mid+' V-RET-1 %s vs %s'%(vt,rt))
            elif k=='throw':
                named.add(s['class'])
            for x in list(nn):
                if writes(s,x) and k!='check.nonnull': nn.discard(x)
    arr(m['body'])
    # V-LOC-1
    firsts=[]
    for x in assigned:
        if x not in firsts and x not in [p['name'] for p in m['params']]: firsts.append(x)
    if firsts!=[l['name'] for l in m['locals']]: errs.append(mid+' V-LOC-1 %s vs %s'%(firsts,[l['name'] for l in m['locals']]))
    return errs
