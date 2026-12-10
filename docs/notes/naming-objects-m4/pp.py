import json,sys
def ty(t): return t
def place(p):
    k=p['k']
    if k=='local': return p['name']
    if k=='elem': return '%s[%s]'%(place(p['array']),expr(p['index']))
    if k=='field': return '%s.%s@%s'%(place(p['base']),p['name'],p['class'])
def expr(e):
    k=e['k']
    if k=='const': return '%s:%s'%(e['value'],e['type'])
    if k=='load': return place(e['place'])
    if k in('unop','conv'): return '%s(%s)'%(e['op'],expr(e['arg']))
    if k=='binop': return '%s(%s, %s)'%(e['op'],expr(e['left']),expr(e['right']))
    if k=='alen': return 'alen(%s)'%place(e['array'])
    if k=='newarray': return 'newarray %s[%s]'%(e['type'],expr(e['length']))
    if k=='new': return 'new %s'%e['class']
    if k=='call': return 'call %s(%s)%s'%(e['target'],', '.join(expr(a) for a in e['args']),'/'+e['dispatch'] if 'dispatch' in e else '')
    return json.dumps(e)
def cond(c):
    if c['k']=='cmp': return '%s %s %s'%(expr(c['left']),c['op'],expr(c['right']))
    return '%s %s'%(c['op'],expr(c['arg']))
def stmts(b,ind):
    for s in b:
        k=s['k']; pre=' '*ind
        ln=' // line %d'%s['line'] if 'line' in s else ''
        if k=='assign': print(pre+'%s := %s%s'%(s['local'],expr(s['value']),ln))
        elif k=='store': print(pre+'%s <- %s%s'%(place(s['place']),expr(s['value']),ln))
        elif k=='if':
            print(pre+'if %s%s'%(cond(s['cond']),ln)); stmts(s['then'],ind+2); print(pre+'else'); stmts(s['else'],ind+2)
        elif k in('loop','block'):
            print(pre+'%s#%d'%(k,s['id'])); stmts(s['body'],ind+2)
        elif k=='switch':
            print(pre+'switch %s'%expr(s['selector']))
            for c in s['cases']: print(pre+' case %s'%c['keys']); stmts(c['body'],ind+4)
            print(pre+' default'); stmts(s['default'],ind+4)
        elif k=='call': print(pre+expr(s)+ln)
        elif k=='return': print(pre+'return %s%s'%(expr(s['value']) if 'value' in s else '',ln))
        elif k in('break','continue'): print(pre+'%s %d'%(k,s['target']))
        elif k=='outlined': print(pre+'outlined %d'%s['outline'])
        elif k.startswith('check.'):
            args=[x for x in s if x not in('k','line')]
            print(pre+k+' '+', '.join('%s'%(expr(s[a]) if isinstance(s[a],dict) and s[a].get('k') in('const','load','binop','unop','conv','alen') else place(s[a]) if isinstance(s[a],dict) else s[a]) for a in args)+ln)
        elif k=='throw': print(pre+'throw %s%s'%(s['class'],ln))
        else: print(pre+json.dumps(s))
d=json.load(open(sys.argv[1]))
for c in d.get('classes',[]): print('class',c['name'],c['kind'],'super',c['super'],[(f['name'],f['type'],'final' if f['final'] else '') for f in c['fields']])
for m in d['methods']:
    if 'refused' in m: print('REFUSED',m['id'],m['refused']); continue
    print(m['id'],'params',[(p['name'],p['type']) for p in m['params']],'ret',m['ret']['type'],'locals',[(l['name'],l['type']) for l in m['locals']])
    stmts(m['body'],2)
    for o in m.get('outlines',[]): print('  outline',o['id']); stmts(o['body'],4)
