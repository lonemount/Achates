import json,re
EXP_ARR={'methods','classes','params','locals','body','refused','outlines','then','else','default','cases','fields'}
EXP_STMT={'if','switch','loop','block'}
def compact(v):
    return json.dumps(v,separators=(',',':'),ensure_ascii=False)
def is_exp_obj(o,key):
    if key is None: return True                      # the document
    if 'id' in o and 'compiler' in o: return True    # a method
    if 'kind' in o and 'super' in o and 'fields' in o: return True   # a class record
    if o.get('k') in EXP_STMT: return True
    if set(o.keys())=={'id','body'} and key=='outlines': return True
    if set(o.keys())=={'keys','body'}: return True    # a case
    return False
def emit(v,ind,key):
    pad='  '*ind
    if isinstance(v,dict) and is_exp_obj(v,key):
        lines=[]
        items=list(v.items())
        for n,(k,x) in enumerate(items):
            lines.append('  '*(ind+1)+json.dumps(k)+': '+emit(x,ind+1,k)+(',' if n<len(items)-1 else ''))
        return '{\n'+'\n'.join(lines)+'\n'+pad+'}'
    if isinstance(v,list) and key in EXP_ARR and v:
        lines=[]
        for n,x in enumerate(v):
            lines.append('  '*(ind+1)+emit(x,ind+1,key)+(',' if n<len(v)-1 else ''))
        return '[\n'+'\n'.join(lines)+'\n'+pad+']'
    return compact(v)
def canon(doc):
    return emit(doc,0,None)+'\n'
def spec_examples(path='docs/ir-spec.md'):
    t=open(path,encoding='utf-8').read()
    out={}
    for m in re.finditer(r"<!-- example(?:-m3|-m4)?: valid/([a-z0-9-]+) -->\n```json\n(.*?)\n```\n",t,re.S):
        out[m.group(1)]=m.group(2)+'\n'
    return out
if __name__=='__main__':
    ok=bad=0
    for n,txt in spec_examples().items():
        d=json.loads(txt)
        if canon(d)==txt: ok+=1
        else:
            bad+=1; print('MISMATCH',n)
            a=canon(d).split('\n'); b=txt.split('\n')
            for i,(x,y) in enumerate(zip(a,b)):
                if x!=y: print(i,repr(x[:100]),repr(y[:100])); break
    print(ok,'ok',bad,'bad')
