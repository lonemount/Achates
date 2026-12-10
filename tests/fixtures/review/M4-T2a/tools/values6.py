"""M12-S4 (reviewer): M6's two value shapes over the M4 prototype's heap-against-model runner (docs/notes/ownership-m4/diffrun.py and
model.py, the author's, which goldens4.py --deep drives through review/M4-T16d's heap_doc). Not product code.

The runner is M4's: a reference slot never holds null, and an object at a place of class C is C's structure. Since M6 the goldens hold
accepted methods of two shapes it does not know, and the deep check failed on them on main (252 lines on 20 methods: RESULT 76, CTOR 80,
NOT IN MODEL 96; fixtures ObjSealedResult, review/M6-T4e's Boundary4e, Boundary4eJ and Round4e, OwnKtNullableField, OwnNullReturn,
FieldDefaults, KtNullableOption, review/M4's KRejects). The methods are not left out: the model learns the two shapes, as the texts
give them, and the heap stays the judge of each run.

  1. A nullable reference (docs/ir-spec.md 5.0's `nullable` flag on a field, a parameter and a `ret`; docs/ownership.md section 4, "The
     two null refinements", and the rules review/M4-T2b's own6 reads): the model's value of such a place is none or a tree. So a
     `nullable` reference field of a new object starts none and is assigned ("a `nullable` reference field is outside DA and every
     'all fields assigned' requirement"), where M4's is UNSET; a null stored into a `nullable` field is the null store, where M4's
     model raises "null stored in a slot"; a read of a `nullable` field that holds none gives the null local; a null returned where
     `ret` is `nullable` is the result none, where M4's raises "null returned"; a null argument for a `nullable` parameter is passed
     as none, and a none result of a callee whose `ret` is `nullable` binds the null local. Every other null is M4's NotInModel
     still (a null in a place without the flag is a finding against the checker, as before).
  2. A node of a closed class tree (docs/ir-spec.md 2.6.1; docs/ownership.md 3.1: "A supported node is a type at every ordinary class
     boundary", "A test reads the tag"): the value at a node-typed place is the value of the variant the object is, with that
     variant's fields, where M4's h2t projects the object onto the declared class (a node declares no field, so every variant became
     the same empty structure and no result of a node type could equal the heap's). The projection stays for every other class (an
     object of a class outside the analysed classes at a leaf class's place still "equals no model value").

The inputs learn the shapes too, on a random stream of their own (the runner's stream, and so every other method's inputs, is what it
was): an object the runner makes of a node's own class, which no JVM has (a node is abstract), becomes an object of a variant below
it; a `nullable` reference field of a generated object, and a `nullable` reference argument that holds no object of a class outside
the analysed classes, is null in about one case of four.

ALT (goldens4.py's power checks, each a reading the texts rule out): 'unset' (a nullable field of a new object UNSET, M4's reading),
'nullret' (a null result not in the model, M4's reading), 'project' (a node-typed place projected onto the node, M4's reading),
'first' (a node-typed place read as the first variant below the node, whatever the object is).
"""
import random

ALT = ''


def install(diffrun, model, trees6):
    if getattr(diffrun, '_m6_values', False):
        return
    diffrun._m6_values = True
    is_ref, cname = model.is_ref, model.cname
    TObj, TArr, Bind, NotInModel, Ret, Obj, Arr = model.TObj, model.TArr, model.Bind, model.NotInModel, model.Ret, model.Obj, model.Arr
    mine = random.Random(20261112)
    last = [None, None]

    def trees(D):
        if last[0] is not D:
            last[0], last[1] = D, trees6.Trees(D.cls)
        return last[1]

    def field(D, cn, name):
        """the record of the field `name` read through class cn: cn's own, or the nearest superclass's"""
        seen = set()
        while cn in D.cls and cn not in seen:
            seen.add(cn)
            for f in D.cls[cn]['fields']:
                if f['name'] == name:
                    return f
            cn = D.cls[cn]['super']
        return None

    def nullable_field(D, cn, name):
        f = field(D, cn, name)
        return f is not None and bool(f.get('nullable')) and is_ref(f['type'])

    # ---- 2. the node's value is its variant's
    orig_h2t = model.h2t

    def h2t(v, D=None, t=None):
        if v is None or isinstance(v, int):
            return v
        if isinstance(v, Arr):
            return TArr(v.t, [h2t(x, D, v.t[1:]) for x in v.xs])
        if D is None or t is None:
            return orig_h2t(v)
        cn = cname(t)
        T = trees(D)
        if cn in T.nodes and ALT != 'project':
            below = T.below(cn)
            if ALT == 'first':
                cn = sorted(below)[0]
            elif v.cls in below:
                cn = v.cls
        get = v.f.get if ALT == 'first' else v.f.__getitem__   # 'first' names fields the object may lack
        return TObj(cn, {f['name']: h2t(get(f['name']), D, f['type']) for f in D.cls[cn]['fields']})

    model.h2t = diffrun.h2t = h2t

    orig_mkobj = diffrun.mkobj

    def mkobj(rng, D, cn, fieldgen):
        o = orig_mkobj(rng, D, cn, fieldgen)
        T = trees(D)
        if o.cls in T.nodes:   # no JVM has an object of a node's own class: one of a variant below it, from this module's stream
            vc = mine.choice(sorted(T.below(o.cls)))
            o = Obj(vc, {f['name']: diffrun.gen_val(mine, D, f['type']) for f in D.cls[vc]['fields']})
        for f in D.cls.get(o.cls, {}).get('fields', []):
            if f.get('nullable') and is_ref(f['type']) and o.f.get(f['name']) is not None and mine.random() < 0.25:
                o.f[f['name']] = None
        return o

    diffrun.mkobj = mkobj

    orig_one_run = diffrun.one_run

    def one_run(D, res, mid, m, r, hv, mv, is_ctor, names, args, out):
        for k, p in enumerate(m['params']):
            if p.get('nullable') and is_ref(p['type']) and not (is_ctor and k == 0) and args[k] is not None and mine.random() < 0.25:
                # check_method has counted the objects of outside classes this run meets: an argument that holds one stays
                if not any(diffrun.is_out(o) for o in diffrun.reachable(args[k]).values()):
                    args[k] = None
        return orig_one_run(D, res, mid, m, r, hv, mv, is_ctor, names, args, out)

    diffrun.one_run = one_run

    # ---- 1. the nullable reference
    VM, Act = model.ModelVM, model.Act
    orig_default, orig_return, orig_assign, orig_store, orig_call = VM.default_tree, Act.do_return, Act.assign, Act.store, Act.do_call

    def default_tree(s, cn):
        t = orig_default(s, cn)
        if ALT != 'unset':
            for f in s.D.cls[cn]['fields']:
                if f.get('nullable') and is_ref(f['type']):
                    t.f[f['name']] = None
        return t

    def is_null(a, e):
        return e['k'] == 'const' or a.loc[e['place']['name']] is None

    def do_return(a, st):
        if 'value' in st and is_ref(a.m['ret']['type']) and a.m['ret'].get('nullable') and ALT != 'nullret' and is_null(a, st['value']):
            raise Ret(None)
        return orig_return(a, st)

    def assign(a, st):
        v = st['value']
        if v['k'] == 'load' and v['place']['k'] not in ('local', 'elem'):
            p = v['place']
            b = a.loc[p['base']['name']]
            if b is not None and nullable_field(a.D, p['class'], p['name']) and a.node(b).f[p['name']] is None:
                a.loc[st['local']] = None
                return
        return orig_assign(a, st)

    def store(a, st):
        place, v = st['place'], st['value']
        if place['k'] != 'elem' and nullable_field(a.D, place['class'], place['name']) and is_null(a, v):
            b = a.loc[place['base']['name']]
            if b is not None:
                a.node(b).f[place['name']] = None
                return
        return orig_store(a, st)

    def do_call(a, stmt, call):
        callee = a.D.methods[call['target']]
        ref = [(arg, p) for arg, p in zip(call['args'], callee['params']) if is_ref(p['type'])]
        null_arg = any(p.get('nullable') and is_null(a, arg) for arg, p in ref)
        null_ret = is_ref(callee['ret']['type']) and callee['ret'].get('nullable') and ALT != 'nullret'
        if not null_arg and not null_ret:
            return orig_call(a, stmt, call)
        # the prototype's do_call, with none passed for a null argument of a `nullable` parameter and the null local for a none result
        target = call['target']; res = a.vm.res[target]
        is_ctor = target.split('#')[1].startswith('<init>')
        argvals = []; argb = []
        for k, (arg, p) in enumerate(zip(call['args'], callee['params'])):
            if is_ref(p['type']):
                if is_null(a, arg):
                    if not p.get('nullable'): raise NotInModel('null argument')
                    argvals.append(None); argb.append(None); continue
                b = a.loc[arg['place']['name']]
                tree = a.node(b)
                if not (is_ctor and k == 0) and not model.complete(tree): raise NotInModel('an incomplete object passed')
                argvals.append(model.tcopy(tree)); argb.append(b)
            else:
                argvals.append(a.ev(arg)); argb.append(None)
        val, finals = a.vm.run(target, argvals)
        for k, p in enumerate(callee['params']):
            if argb[k] is None: continue
            if p['name'] in res.writes or (is_ctor and k == 0):
                a.set_at(argb[k], finals[k])
        if is_ref(callee['ret']['type']):
            if val is None and null_ret:
                return None
            r = ('A', id(stmt)); a.roots[r] = val
            return Bind(r, ())
        return val

    VM.default_tree, Act.do_return, Act.assign, Act.store, Act.do_call = default_tree, do_return, assign, store, do_call
