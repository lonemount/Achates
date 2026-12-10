"""Render IR as pseudo-code (for reading findings)."""
import json
def ex(e):
    k = e['k']
    if k == 'const': return 'null' if e['value'] == 'null' else e['value']
    if k == 'load':
        p = e['place']
        if p['k'] == 'local': return p['name']
        if p['k'] == 'elem': return '%s[%s]' % (p['array']['name'], ex(p['index']))
        return '%s.%s' % (p['base']['name'], p['name'])
    if k == 'binop': return '(%s %s %s)' % (ex(e['left']), e['op'], ex(e['right']))
    if k == 'alen': return '%s.length' % e['array']['name']
    if k == 'new': return 'new ' + e['class']
    if k == 'newarray': return 'new %s[%s]' % (e['type'], ex(e['length']))
    if k == 'multianewarray': return 'new %s[%s]' % (e['type'], ','.join(ex(x) for x in e['lengths']))
    if k == 'call': return '%s%s(%s)' % (e['target'].split('#')[1].split('(')[0] + ('/' + e['dispatch'] if 'dispatch' in e else ''), '@' + e['target'].split('#')[0], ', '.join(ex(a) for a in e['args']))
    return k
def cond(c):
    if c['k'] == 'nullcmp': return '%s %s' % (ex(c['arg']), c['op'])
    return '%s %s %s' % (ex(c['left']), c['op'], ex(c['right']))
def body(b, ind=1):
    out = []
    pad = '  ' * ind
    for st in b:
        k = st['k']
        if k == 'assign': out.append('%s%s = %s' % (pad, st['local'], ex(st['value'])))
        elif k == 'store':
            p = st['place']
            lhs = ('%s[%s]' % (p['array']['name'], ex(p['index']))) if p['k'] == 'elem' else '%s.%s' % (p['base']['name'], p['name'])
            out.append('%s%s := %s' % (pad, lhs, ex(st['value'])))
        elif k.startswith('check'): 
            if k == 'check.nonnull': out.append('%s#nn %s' % (pad, st['place']['name']))
            elif k == 'check.index': out.append('%s#idx %s[%s]' % (pad, st['array']['name'], ex(st['index'])))
            else: out.append('%s#%s' % (pad, k))
        elif k == 'return': out.append('%sreturn %s' % (pad, ex(st['value']) if 'value' in st else ''))
        elif k == 'throw': out.append('%sthrow %s' % (pad, st['class']))
        elif k == 'call': out.append('%s%s' % (pad, ex(st)))
        elif k == 'if':
            out.append('%sif %s:' % (pad, cond(st['cond']))); out += body(st['then'], ind + 1)
            if st['else']: out.append('%selse:' % pad); out += body(st['else'], ind + 1)
        elif k == 'loop': out.append('%sloop %d:' % (pad, st['id'])); out += body(st['body'], ind + 1)
        elif k in ('break', 'continue'): out.append('%s%s %d' % (pad, k, st['target']))
        else: out.append(pad + k)
    return out
def meth(m):
    hdr = '%s(%s) -> %s' % (m['id'], ', '.join('%s:%s' % (p['name'], p['type']) for p in m['params']), m['ret']['type'])
    return '\n'.join([hdr] + body(m['body']))
