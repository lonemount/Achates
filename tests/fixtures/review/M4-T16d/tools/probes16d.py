"""Hand-written IR documents for the review of M4-T16d (the checker for leaf classes, frontend/own), each method with the line that the
reviewer reads off docs/ownership.md sections 3 and 8 and docs/promise/assumptions.md sections 1 and 4 (docs/reviews/M4-T16d.md). Not
product code.

The documents are written with the builder of the M4-T3a prototype (docs/notes/ownership-m4/irdsl.py) and made valid for the product by
the M4-T2b set's docs2b.fix (V-BOOL-1 copies, V-NN-1 receiver checks, `dispatch: exact` on constructor calls). The class records are
then those that V-CLS-2 reaches **with rule 4 of the class set** (docs/ir-spec.md 2.6): a record whose `super` is a reached record of
kind `class` is in the document although no method names it. docs2b.fix alone would cut it, and a leaf class would then look like one.

Each probe is (name, document, expectations): for each method id a line in the form of the M4-T2b set (tools/compare2b.py there):
    ACCEPT reads=[..] writes=[..] ret=<kind> assumes=[..] hazards=[..] callees=[..]       (R and W are left to expected/probes.txt)
    REJECT [CODE, CODE:detail, ..]
The probes named `noproto` hold a construct that the prototype cannot read (block, switch, outline).

usage: python3 probes16d.py <out dir>     writes <out dir>/<probe>.ir.json and <out dir>/expect.txt (`<probe> <id> <line>`)."""
import copy, json, os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(HERE, '..', '..', '..', '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'tests', 'fixtures', 'review', 'M4-T2b', 'tools'))
import docs2b                                                                   # noqa: E402
from irdsl import MB, klass, doc, ld, c, null, bi, cmp_, cdesc                 # noqa: E402

# ---------------------------------------------------------------- the classes
def K(name, fields, kind='final', sup='java.lang.Object'):
    return klass(name, kind, fields, sup)
T = cdesc
G = 'p.G'
CTR, LPT, LL, Z, LWRAP = 'p.Ctr', 'p.LPt', 'p.LL', 'p.Z', 'p.LWrap'
FRAME, OUTER, VSEG, REC, BOX, HOLD = 'p.Frame', 'p.Outer', 'p.VSeg', 'p.Rec', 'p.Box', 'p.Hold'
D1, D2, D3, D4 = 'p.D1', 'p.D2', 'p.D3', 'p.D4'
EXT, EXTF, EXT2, EXT2A, EXT3, EXT3C, EXT3D = 'p.Ext', 'p.Ext$F', 'p.Ext2', 'p.Ext2$A', 'p.Ext3', 'p.Ext3$C', 'p.Ext3$D'
ZB, AS = 'p.Zbase', 'p.A0sub'
ABS, IFC, RECC, OTH, LSTR, LCYC, FEXT = 'p.Abs', 'p.Ifc', 'p.RecC', 'p.Oth', 'p.LStr', 'p.LCyc', 'p.FExt'
LCASE, LCASE2 = 'p.Lcase', 'p.LcaseSub'
CLASSES = [
    K(CTR, [('n', 'I', False), ('w', '[I', False)], kind='class'),             # a leaf class, owned
    K(LPT, [('x', 'I', True), ('y', 'I', True)], kind='class'),                # a leaf class, value
    K(LL, [('m', T(CTR), False), ('k', 'I', False)], kind='class'),            # a leaf class with a field of a leaf class, owned
    K(Z, [], kind='class'),                                                    # a leaf class with no field, value
    K(LWRAP, [('pt', T(LPT), False), ('n', 'I', False)], kind='class'),        # a leaf class holding a leaf value, owned
    K(FRAME, [('c', T(CTR), False), ('k', 'I', False)]),                       # final, names Ctr by a field
    K(OUTER, [('f', T(FRAME), False), ('z', 'I', False)]),                     # final, two levels
    K(VSEG, [('a', T(LPT), True)]),                                            # final value class, names LPt
    K(REC, [('p', T(LPT), True), ('q', 'I', True)], sup='java.lang.Record'),   # a record with a component of a leaf value class
    K(BOX, [('x', 'I', False), ('w', '[I', False)]),                           # final, no leaf below
    K(HOLD, [('b', T(BOX), False), ('k', 'I', False)]),                        # final, no leaf below
    K(D1, [('d', T(D2), False), ('k', 'I', False)]), K(D2, [('d', T(D3), False)]), K(D3, [('d', T(D4), True)]),
    K(D4, [('c', T(CTR), False)]),                                             # Ctr four fields down
    K(EXT, [('v', 'I', False)], kind='class'), K(EXTF, [('f', 'I', False)], sup=EXT),          # a final subclass that no method names
    K(EXT2, [('v', 'I', False)], kind='class'), K(EXT2A, [], kind='abstract', sup=EXT2),       # an abstract subclass that no method names
    K(EXT3, [('v', 'I', False)], kind='class'), K(EXT3C, [], kind='class', sup=EXT3), K(EXT3D, [], sup=EXT3C),   # a chain
    K(ZB, [('v', 'I', False)], kind='class'), K(AS, [], sup=ZB),               # the subclass's record sorts before its superclass's
    K(ABS, [('v', 'I', False)], kind='abstract'),
    K(IFC, [], kind='interface'),
    K(RECC, [('v', 'I', False)], kind='class', sup='java.lang.Record'),
    K(OTH, [('v', 'I', False)], kind='class', sup='p.Missing'),                # another superclass, with no record
    K(LSTR, [('s', 'Ljava/lang/String;', True)], kind='class'),                # leaf by kind and super, open by its field
    K(LCYC, [('next', T(LCYC), False)], kind='class'),                         # leaf by kind and super, open by its cycle
    K(FEXT, [('e', T(EXT), False)]),                                           # final, open by a field of an extended class
    K(LCASE, [('v', 'I', False)], kind='class'), K(LCASE2, [('v', 'I', False)], kind='class', sup='p.lcase'),  # a super that differs in case only
]
BY_NAME = {k['name']: k for k in CLASSES}
IAE = 'java.lang.IllegalArgumentException'

def reach(named):
    """the records that V-CLS-2 asks for, from the classes the methods name: by super, by the type of a field, and by rule 4"""
    reached, work = set(), [n for n in named if n in BY_NAME]
    while work:
        n = work.pop()
        if n in reached:
            continue
        reached.add(n)
        k = BY_NAME[n]
        if k['super'] in BY_NAME:
            work.append(k['super'])
        for f in k['fields']:
            t = f['type']
            if t.startswith('L') and t[1:-1].replace('/', '.') in BY_NAME:
                work.append(t[1:-1].replace('/', '.'))
        if k['kind'] == 'class':
            work += [s['name'] for s in CLASSES if s['super'] == n]   # rule 4: every subclass, named or not
    return sorted(reached, key=lambda x: x.encode())

def D(*methods):
    ms = [m.done() if isinstance(m, MB) else m for m in methods]
    d = docs2b.fix(doc(ms, CLASSES))
    named = set()
    docs2b.names_in(d['methods'], named)
    d['classes'] = [copy.deepcopy(BY_NAME[n]) for n in reach(named)]
    if not d['classes']:
        del d['classes']
    return d

def S(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=True, pnames=pnames)

def I(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=False, pnames=pnames)

def sid(cls, name, params, ret):
    return '%s#%s(%s)%s' % (cls, name, ''.join(params), ret)

# ---------------------------------------------------------------- the expectations (section 8, `assumes`, items 1 to 9)
def words(refs=(), narrow=(), cw=False):
    refs = list(refs)
    out = ['nonnull(%s)' % r for r in refs] + ['unshared(%s)' % r for r in refs]
    out += ['disjoint(%s, %s)' % (refs[i], refs[j]) for i in range(len(refs)) for j in range(i + 1, len(refs))]
    out += ['in_range(%s)' % n for n in narrow] + ['clinit_ok'] + (['closed_world'] if cw else []) + ['no_stack_overflow', 'no_oom']
    return out

def acc(reads=(), writes=(), ret='void', refs=(), narrow=(), cw=False, hazards=(), callees=()):
    return 'ACCEPT reads=[%s] writes=[%s] ret=%s assumes=[%s] hazards=[%s] callees=[%s]' % (
        ', '.join(reads), ', '.join(writes), ret, ', '.join(words(refs, narrow, cw)), ', '.join(hazards), ', '.join(sorted(callees, key=lambda x: x.encode())))

def rej(*codes):
    return 'REJECT [%s]' % ', '.join(sorted(set(codes)))

AA, AS_, AR, NE, UT, UE = 'ALIAS_ARGS', 'ALIAS_STORE', 'ALIAS_RETURN', 'NULL_ELEMENTS', 'UNSUPPORTED_TYPE', 'UNKNOWN_EXTERNAL'
PROBES = []

def Pm(name, methods, *lines):
    """a probe whose expectations are given in the order of `methods`"""
    ms = [m.done() if isinstance(m, MB) else m for m in methods]
    d = D(*ms)
    PROBES.append((name, d, dict(zip([m['id'] for m in ms], lines))))

def ctr_ctor():
    b = I(CTR, '<init>', ['I'], 'V', ['n']); b.putf('this', CTR, 'n', ld('n')); b.newarr('t', '[I', c(2)); b.putf('this', CTR, 'w', ld('t')); b.ret_()
    return b
def lpt_ctor():
    b = I(LPT, '<init>', ['I', 'I'], 'V', ['x', 'y']); b.putf('this', LPT, 'x', ld('x')); b.putf('this', LPT, 'y', ld('y')); b.ret_()
    return b
CTR_INIT, LPT_INIT = sid(CTR, '<init>', ['I'], 'V'), sid(LPT, '<init>', ['I', 'I'], 'V')

# ================================================================ a. the type classes: which classes are plain (section 3)
def types():
    use = lambda cls: S(G, 'use', [T(cls)], 'I', ['o'])  # noqa: E731
    for cls in (CTR, LPT, LL, Z, LWRAP):
        b = use(cls); b.ret_(c(0))
        Pm('a01_leaf_' + cls[2:], [b], acc(ret='value', refs=['o'], cw=True))
    for cls, why in ((EXT, 'final_subclass_no_method_names'), (EXT2, 'abstract_subclass_no_method_names'), (EXT3, 'subclass_chain'),
                     (EXT3C, 'middle_of_a_chain'), (EXT3D, 'end_of_a_chain'), (EXTF, 'final_with_a_class_super'), (ZB, 'subclass_sorts_first'),
                     (AS, 'its_subclass_sorts_first'), (ABS, 'abstract'), (IFC, 'interface'), (RECC, 'class_with_record_super'),
                     (OTH, 'super_without_record'), (LSTR, 'leaf_shape_string_field'), (LCYC, 'leaf_shape_cycle'), (FEXT, 'final_with_extended_field')):
        b = use(cls); b.ret_(c(0))
        Pm('a02_open_%s_%s' % (cls[2:].replace('$', '_'), why), [b], rej(UT + ':' + T(cls)))
    # a `super` that names another class in another case is no subclass of it: Lcase stays a leaf class
    b = use(LCASE); b.ret_(c(0))
    Pm('a03_super_differs_in_case', [b], acc(ret='value', refs=['o'], cw=True))
    # a leaf class and its subclass named by no method: one document, one record set, whatever the methods
    b = use(EXT); b.ret_(c(0)); o = S(G, 'other', ['I'], 'I', ['n']); o.ret_(ld('n'))
    Pm('a04_extended_class_beside_a_scalar_method', [b, o], rej(UT + ':' + T(EXT)), acc(ret='value'))
    # the open class of a parameter, a result, a local and a const of an extended class
    b = S(G, 'retExt', [], T(EXT), []); b.throw(IAE)
    Pm('a05_result_of_an_extended_class', [b], rej(UT + ':' + T(EXT)))
    b = S(G, 'localExt', ['I'], 'I', ['n']); b.assign('t', null(T(EXT)), t=T(EXT)); b.ret_(ld('n'))
    Pm('a06_local_of_an_extended_class', [b], rej(UT + ':' + T(EXT)))
    b = S(G, 'constExt', ['I'], 'I', ['n']); b.if_({'k': 'nullcmp', 'op': 'isnull', 'arg': null(T(EXT))}, lambda: b.ret_(c(1))); b.ret_(c(0))
    Pm('a07_const_of_an_extended_class', [b], rej(UT + ':' + T(EXT)))
    # a const of a leaf class: no reason, and no word (item 7: the type of a const is not counted)
    b = S(G, 'constCtr', ['I'], 'I', ['n']); b.if_({'k': 'nullcmp', 'op': 'isnull', 'arg': null(T(CTR))}, lambda: b.ret_(c(1))); b.ret_(c(0))
    Pm('a08_const_of_a_leaf_class_only', [b], acc(ret='value'))

# ================================================================ b. the set N: each route alone (section 8, item 7)
def routes():
    b = S(G, 'p', [T(CTR)], 'I', ['c']); b.getf('r', 'c', CTR, 'n', 'I'); b.ret_(ld('r'))
    Pm('b01_parameter', [b], acc(reads=['c'], ret='value', refs=['c'], cw=True))
    # the result alone: a method that always throws names Ctr only by its result type
    b = S(G, 'boom', ['I'], T(CTR), ['n']); b.throw(IAE)
    Pm('b02_result_only', [b], acc(ret='fresh', cw=True))
    b = S(G, 'boomLPt', ['I'], T(LPT), ['n']); b.throw(IAE)
    Pm('b02b_result_only_value_class', [b], acc(ret='value', cw=True))
    b = S(G, 'boomBox', ['I'], T(BOX), ['n']); b.throw(IAE)
    Pm('b02c_result_only_final_class', [b], acc(ret='fresh'))
    b = S(G, 'loc', ['I'], 'I', ['n']); b.assign('t', null(T(CTR)), t=T(CTR)); b.ret_(ld('n'))
    Pm('b03_local_only', [b], acc(ret='value', cw=True))
    b = S(G, 'mk', ['I'], 'I', ['n']); b.new('t', CTR); b.call(CTR_INIT, [ld('t'), ld('n')]); b.getf('r', 't', CTR, 'n', 'I'); b.ret_(ld('r'))
    Pm('b04_new_and_constructor', [b, ctr_ctor()], acc(ret='value', cw=True, callees=[CTR_INIT]), acc(ret='fresh', cw=True))
    b = S(G, 'mkRet', ['I'], T(CTR), ['n']); b.new('t', CTR); b.call(CTR_INIT, [ld('t'), ld('n')]); b.ret_(ld('t'))
    Pm('b05_new_returned', [b, ctr_ctor()], acc(ret='fresh', cw=True, callees=[CTR_INIT]), acc(ret='fresh', cw=True))
    # the field closure: one, two, four levels; through a value class and a record; and a final chain with no leaf class
    b = S(G, 'frameK', [T(FRAME)], 'I', ['f']); b.getf('r', 'f', FRAME, 'k', 'I'); b.ret_(ld('r'))
    Pm('b06_field_depth_1', [b], acc(reads=['f'], ret='value', refs=['f'], cw=True))
    b = S(G, 'outerZ', [T(OUTER)], 'I', ['o']); b.getf('r', 'o', OUTER, 'z', 'I'); b.ret_(ld('r'))
    Pm('b07_field_depth_2', [b], acc(reads=['o'], ret='value', refs=['o'], cw=True))
    b = S(G, 'd1k', [T(D1)], 'I', ['d']); b.getf('r', 'd', D1, 'k', 'I'); b.ret_(ld('r'))
    Pm('b08_field_depth_4_through_a_final_value_field', [b], acc(reads=['d'], ret='value', refs=['d'], cw=True))
    b = S(G, 'segIn', [T(VSEG)], 'I', ['s']); b.ret_(c(0))
    Pm('b09_field_of_a_final_value_class', [b], acc(ret='value', refs=['s'], cw=True))
    b = S(G, 'recQ', [T(REC)], 'I', ['r']); b.getf('q', 'r', REC, 'q', 'I'); b.ret_(ld('q'))
    Pm('b10_component_of_a_record', [b], acc(reads=['r'], ret='value', refs=['r'], cw=True))
    b = S(G, 'holdK', [T(HOLD)], 'I', ['h']); b.getf('r', 'h', HOLD, 'k', 'I'); b.ret_(ld('r'))
    Pm('b11_final_chain_without_a_leaf', [b], acc(reads=['h'], ret='value', refs=['h']))
    b = S(G, 'llk', [T(LL)], 'I', ['l']); b.getf('r', 'l', LL, 'k', 'I'); b.ret_(ld('r'))
    Pm('b12_leaf_with_a_leaf_field', [b], acc(reads=['l'], ret='value', refs=['l'], cw=True))
    # the method's own class: an instance method of a final class names the class, and its fields; a static method names neither
    b = I(FRAME, 'getK', [], 'I', []); b.getf('r', 'this', FRAME, 'k', 'I'); b.ret_(ld('r'))
    Pm('b13_instance_method_of_a_final_class_with_a_leaf_field', [b], acc(reads=['this'], ret='value', refs=['this'], cw=True))
    b = S(FRAME, 'twice', ['I'], 'I', ['n']); b.assign('r', bi('iadd', ld('n'), ld('n'))); b.ret_(ld('r'))
    Pm('b14_static_method_of_a_final_class_with_a_leaf_field', [b], acc(ret='value'))
    b = S(CTR, 'plus', ['I', 'I'], 'I', ['a', 'b']); b.assign('r', bi('iadd', ld('a'), ld('b'))); b.ret_(ld('r'))
    Pm('b15_static_method_of_a_leaf_class', [b], acc(ret='value'))
    b = I(CTR, 'next', [], 'I', []); b.getf('v', 'this', CTR, 'n', 'I'); b.assign('r', bi('iadd', ld('v'), c(1))); b.putf('this', CTR, 'n', ld('r')); b.ret_(ld('r'))
    Pm('b16_instance_method_of_a_leaf_class', [b], acc(reads=['this'], writes=['this'], ret='value', refs=['this'], cw=True))
    b = I(Z, 'one', [], 'I', []); b.ret_(c(1))
    Pm('b17_instance_method_of_a_leaf_class_with_no_field', [b], acc(ret='value', refs=['this'], cw=True))
    b = I(BOX, 'getX', [], 'I', []); b.getf('r', 'this', BOX, 'x', 'I'); b.ret_(ld('r'))
    Pm('b18_instance_method_of_a_final_class', [b], acc(reads=['this'], ret='value', refs=['this']))
    # a static `<init>` with a parameter named `this` is no constructor (docs/ir-spec.md 2.3): the parameter names the class all the same.
    # The prototype takes it for a constructor (the standing note m03b of the M4-T1d set), so it does not judge this probe
    b = S(CTR, '<init>', [T(CTR)], 'V', ['this']); b.ret_()
    Pm('b19_static_init_named_this_noproto', [b], acc(ret='void', refs=['this'], cw=True))
    # the word's place among the others: after in_range and clinit_ok, before no_stack_overflow
    b = S(G, 'order', [T(CTR), 'Z', T(BOX)], 'I', ['c', 'z', 'b']); b.ret_(c(0))
    Pm('b20_order_of_the_words', [b], acc(ret='value', refs=['c', 'b'], narrow=['z'], cw=True))

# ================================================================ c. the closure of the callees (section 8, "Callees")
def closure():
    M1 = sid(G, 'leafy', ['I'], 'I')
    def leafy():
        b = S(G, 'leafy', ['I'], 'I', ['n']); b.assign('t', null(T(CTR)), t=T(CTR)); b.ret_(ld('n')); return b
    b = S(G, 'direct', ['I'], 'I', ['n']); b.call(M1, [ld('n')], dst='r', ret='I'); b.ret_(ld('r'))
    Pm('c01_direct_callee', [b, leafy()], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    b1 = S(G, 'up1', ['I'], 'I', ['n']); b1.call(M1, [ld('n')], dst='r', ret='I'); b1.ret_(ld('r'))
    b2 = S(G, 'up2', ['I'], 'I', ['n']); b2.call(sid(G, 'up1', ['I'], 'I'), [ld('n')], dst='r', ret='I'); b2.ret_(ld('r'))
    b3 = S(G, 'up3', ['I'], 'I', ['n']); b3.call(sid(G, 'up2', ['I'], 'I'), [ld('n')], dst='r', ret='I'); b3.ret_(ld('r'))
    Pm('c02_three_levels_up', [b3, b2, b1, leafy()], acc(ret='value', cw=True, callees=[sid(G, 'up2', ['I'], 'I')]),
       acc(ret='value', cw=True, callees=[sid(G, 'up1', ['I'], 'I')]), acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    # a caller of a method that names nothing: no word, though both sit beside a leaf method
    b = S(G, 'plain', ['I'], 'I', ['n']); b.call(sid(CTR, 'plus', ['I', 'I'], 'I'), [ld('n'), ld('n')], dst='r', ret='I'); b.ret_(ld('r'))
    p = S(CTR, 'plus', ['I', 'I'], 'I', ['a', 'b']); p.assign('r', bi('iadd', ld('a'), ld('b'))); p.ret_(ld('r'))
    Pm('c03_caller_of_a_static_method_of_a_leaf_class', [b, p, leafy()], acc(ret='value', callees=[sid(CTR, 'plus', ['I', 'I'], 'I')]), acc(ret='value'), acc(ret='value', cw=True))
    # the callee is in the closure whether the call can run or not: an arm that no execution takes, a call after a certain NPE
    b = S(G, 'deadArm', ['I'], 'I', ['n'])
    def arm(): b.call(M1, [ld('n')], dst='r', ret='I'); b.ret_(ld('r'))
    b.if_(cmp_('icmpne', c(0), c(0)), arm); b.ret_(ld('n'))
    Pm('c04_dead_arm', [b, leafy()], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    b = S(G, 'afterNpe', ['I'], 'I', ['n']); b.assign('a', null('[I'), t='[I'); b.aload('v', 'a', c(0)); b.call(M1, [ld('n')], dst='r', ret='I'); b.assign('u', bi('iadd', ld('r'), ld('v'))); b.ret_(ld('u'))
    Pm('c05_call_after_a_certain_npe', [b, leafy()], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    # a dropped result: the callee names Ctr by its result alone, the caller holds no Ctr (the operand stack's entry, which the IR drops)
    MK = sid(G, 'mkC', ['I'], T(CTR))
    mk = S(G, 'mkC', ['I'], T(CTR), ['n']); mk.new('t', CTR); mk.call(CTR_INIT, [ld('t'), ld('n')]); mk.ret_(ld('t'))
    b = S(G, 'drop', ['I'], 'I', ['n']); b.call(MK, [ld('n')]); b.ret_(ld('n'))
    Pm('c06_dropped_result', [b, mk, ctr_ctor()], acc(ret='value', cw=True, callees=[MK]), acc(ret='fresh', cw=True, callees=[CTR_INIT]), acc(ret='fresh', cw=True))
    # a cycle: one member names Ctr, the other and the caller list the word through it
    A_, B_ = sid(G, 'cycA', ['I'], 'I'), sid(G, 'cycB', ['I'], 'I')
    a = S(G, 'cycA', ['I'], 'I', ['n']); a.if_(cmp_('icmple', ld('n'), c(0)), lambda: a.ret_(c(0))); a.assign('m', bi('isub', ld('n'), c(1))); a.call(B_, [ld('m')], dst='r', ret='I'); a.ret_(ld('r'))
    bb = S(G, 'cycB', ['I'], 'I', ['n']); bb.assign('t', null(T(LPT)), t=T(LPT)); bb.call(A_, [ld('n')], dst='r', ret='I'); bb.ret_(ld('r'))
    top = S(G, 'cycTop', [], 'I', []); top.call(A_, [c(3)], dst='r', ret='I'); top.ret_(ld('r'))
    Pm('c07_cycle', [a, bb, top], acc(ret='value', cw=True, callees=[B_]), acc(ret='value', cw=True, callees=[A_]), acc(ret='value', cw=True, callees=[A_]))
    # a cycle of methods that name no leaf class beside one that does: no word in the cycle
    E_, F_ = sid(G, 'evn', ['I'], 'I'), sid(G, 'odd', ['I'], 'I')
    e = S(G, 'evn', ['I'], 'I', ['n']); e.if_(cmp_('icmple', ld('n'), c(0)), lambda: e.ret_(c(1))); e.assign('m', bi('isub', ld('n'), c(1))); e.call(F_, [ld('m')], dst='r', ret='I'); e.ret_(ld('r'))
    f = S(G, 'odd', ['I'], 'I', ['n']); f.if_(cmp_('icmple', ld('n'), c(0)), lambda: f.ret_(c(0))); f.assign('m', bi('isub', ld('n'), c(1))); f.call(E_, [ld('m')], dst='r', ret='I'); f.ret_(ld('r'))
    Pm('c08_cycle_without_a_leaf_beside_one', [e, f, leafy()], acc(ret='value', callees=[F_]), acc(ret='value', callees=[E_]), acc(ret='value', cw=True))
    # cha and a leaf class in one activation: the word once
    b = S(G, 'tick', [T(CTR)], 'I', ['c']); b.call(sid(CTR, 'next', [], 'I'), [ld('c')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r'))
    nx = I(CTR, 'next', [], 'I', []); nx.getf('v', 'this', CTR, 'n', 'I'); nx.assign('r', bi('iadd', ld('v'), c(1))); nx.putf('this', CTR, 'n', ld('r')); nx.ret_(ld('r'))
    Pm('c09_cha_and_leaf_once', [b, nx], acc(reads=['c'], writes=['c'], ret='value', refs=['c'], cw=True, callees=[sid(CTR, 'next', [], 'I')]),
       acc(reads=['this'], writes=['this'], ret='value', refs=['this'], cw=True))
    # a caller whose only class is a final one, calling an exact method of the final class: no word
    b = S(G, 'boxX', [T(BOX)], 'I', ['b']); b.call(sid(BOX, 'getX', [], 'I'), [ld('b')], dispatch='exact', dst='r', ret='I'); b.ret_(ld('r'))
    gx = I(BOX, 'getX', [], 'I', []); gx.getf('r', 'this', BOX, 'x', 'I'); gx.ret_(ld('r'))
    Pm('c10_exact_call_of_a_final_class', [b, gx], acc(reads=['b'], ret='value', refs=['b'], callees=[sid(BOX, 'getX', [], 'I')]), acc(reads=['this'], ret='value', refs=['this']))
    # a callee that names an open class leaves S*, and its caller with it, whatever the word
    ue = S(G, 'useExt', [T(EXT)], 'I', ['e']); ue.ret_(c(0))
    b = S(G, 'callsOpen', ['I'], 'I', ['n']); b.assign('t', null(T(EXT)), t=T(EXT)); b.call(sid(G, 'useExt', [T(EXT)], 'I'), [ld('t')], dst='r', ret='I'); b.ret_(ld('r'))
    Pm('c11_caller_of_an_open_callee', [b, ue], rej(UT + ':' + T(EXT)), rej(UT + ':' + T(EXT)))

# ================================================================ d. the constructs that the prototype cannot read: outlines, switch, block
def outlined(m, olocals, obody_builder):
    """put the statements that obody_builder emits into outline 0 of m (a finished method), with olocals declared in the method"""
    m['outlines'] = [{'id': 0, 'body': obody_builder}]
    names = {l['name'] for l in m['locals']}
    m['locals'] += [{'name': n, 'type': t} for n, t in olocals if n not in names]
    return m

def unread():
    M1 = sid(G, 'leafy', ['I'], 'I')
    lf = S(G, 'leafy', ['I'], 'I', ['n']); lf.assign('t', null(T(CTR)), t=T(CTR)); lf.ret_(ld('n'))
    # a call in an outline
    b = S(G, 'callInOutline', ['I'], 'I', ['n']); b.emit({'k': 'outlined', 'outline': 0}, line=False); b.ret_(ld('n')); m = b.done()
    o = S(G, 'callInOutline', ['I'], 'I', ['n']); o.call(M1, [ld('n')], dst='r', ret='I')
    outlined(m, [('r', 'I')], o.stack[0])
    Pm('d01_call_in_an_outline_noproto', [m, lf], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    # a new of a leaf class in an outline, whose local the method declares (V-ASG-1: the local has the class's type)
    b = S(G, 'newInOutline', ['I'], 'I', ['n']); b.emit({'k': 'outlined', 'outline': 0}, line=False); b.ret_(ld('n')); m = b.done()
    o = S(G, 'newInOutline', ['I'], 'I', ['n']); o.new('t', CTR); o.call(CTR_INIT, [ld('t'), ld('n')])
    outlined(m, [('t', T(CTR))], o.stack[0])
    Pm('d02_new_in_an_outline_noproto', [m, ctr_ctor()], acc(ret='value', cw=True, callees=[CTR_INIT]), acc(ret='fresh', cw=True))
    # a call in a switch arm and in a block
    b = S(G, 'callInSwitch', ['I'], 'I', ['n'])
    st = {'k': 'switch', 'selector': ld('n'), 'cases': [{'keys': ['1'], 'body': []}], 'default': [], 'line': 0}
    import irdsl
    st['line'] = irdsl.nl(); b.body.append(st)
    b.stack.append(st['cases'][0]['body']); b.call(M1, [ld('n')], dst='r', ret='I'); b.ret_(ld('r')); b.stack.pop()
    b.ret_(c(0))
    Pm('d03_call_in_a_switch_arm_noproto', [b, lf], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    b = S(G, 'callInBlock', ['I'], 'I', ['n'])
    bid = b.ids; b.ids += 1
    st = {'k': 'block', 'id': bid, 'body': []}; b.body.append(st)
    b.stack.append(st['body']); b.if_(cmp_('icmpeq', ld('n'), c(0)), lambda: b.brk(bid)); b.call(M1, [ld('n')], dst='r', ret='I'); b.stack.pop()
    b.ret_(ld('n'))
    Pm('d04_call_in_a_block_noproto', [b, lf], acc(ret='value', cw=True, callees=[M1]), acc(ret='value', cw=True))
    # a local of a leaf class that only an outline assigns
    b = S(G, 'localInOutline', ['I'], 'I', ['n']); b.emit({'k': 'outlined', 'outline': 0}, line=False); b.ret_(ld('n')); m = b.done()
    o = S(G, 'localInOutline', ['I'], 'I', ['n']); o.assign('u', null(T(LPT)), t=T(LPT))
    outlined(m, [('u', T(LPT))], o.stack[0])
    Pm('d05_local_assigned_in_an_outline_noproto', [m], acc(ret='value', cw=True))

# ================================================================ e. a leaf class is treated as a final one (section 3, "The leaf rule")
def as_final():
    CP = sid(G, 'copyN', [T(CTR), T(CTR)], 'V')
    cp = S(G, 'copyN', [T(CTR), T(CTR)], 'V', ['a', 'b']); cp.getf('x', 'b', CTR, 'n', 'I'); cp.putf('a', CTR, 'n', ld('x')); cp.ret_()
    same = S(G, 'same', [T(CTR)], 'V', ['a']); same.call(CP, [ld('a'), ld('a')]); same.ret_()
    Pm('e01_owned_leaf_footprint', [cp, same], acc(reads=['b'], writes=['a'], refs=['a', 'b'], cw=True), rej(AA))
    LW = T(LWRAP)
    b = S(G, 'shareLPt', [LW, LW, T(LPT)], 'V', ['w', 'v', 'p']); b.putf('w', LWRAP, 'pt', ld('p')); b.putf('v', LWRAP, 'pt', ld('p')); b.ret_()
    Pm('e02_leaf_value_copied_twice', [b], acc(writes=['w', 'v'], refs=['w', 'v', 'p'], cw=True))
    b = S(G, 'shareCtr', [T(LL), T(LL), 'I'], 'V', ['a', 'b', 'n']); b.new('t', CTR); b.call(CTR_INIT, [ld('t'), ld('n')]); b.putf('a', LL, 'm', ld('t')); b.putf('b', LL, 'm', ld('t')); b.ret_()
    Pm('e03_fresh_owned_leaf_stored_twice', [b, ctr_ctor()], rej(AS_), acc(ret='fresh', cw=True))
    b = S(G, 'retParam', [T(CTR)], T(CTR), ['c']); b.ret_(ld('c'))
    Pm('e04_owned_leaf_parameter_returned', [b], rej(AR))
    b = S(G, 'retLPt', [T(LPT)], T(LPT), ['p']); b.ret_(ld('p'))
    Pm('e05_leaf_value_parameter_returned', [b], acc(ret='value', refs=['p'], cw=True))
    b = S(G, 'mkLPt', ['I'], T(LPT), ['n']); b.new('t', LPT); b.call(LPT_INIT, [ld('t'), ld('n'), ld('n')]); b.ret_(ld('t'))
    Pm('e06_fresh_leaf_value_returned', [b, lpt_ctor()], acc(ret='value', cw=True, callees=[LPT_INIT]), acc(ret='fresh', cw=True))
    # flow between a leaf class and another class: UNSUPPORTED_TYPE with the descriptor of the place
    b = S(G, 'flow', [T(CTR)], 'V', ['c']); b.assign('u', ld('c'), t=T(LL)); b.ret_()
    Pm('e07_flow_from_a_leaf_class_to_another', [b], rej(UT + ':' + T(LL)))
    # a constructor of a leaf class that leaves `this` unset: the rules of a final class
    b = I(CTR, '<init>', [], 'V', []); b.ret_()
    Pm('e08_leaf_constructor_leaves_a_field_unset', [b], rej('NULLABLE_FIELD'))

def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for f in os.listdir(out):
        if f.endswith('.ir.json'):
            os.unlink(os.path.join(out, f))
    docs2b.reset_lines()
    for group in (types, routes, closure, unread, as_final):
        group()
    names = set()
    with open(os.path.join(out, 'expect.txt'), 'w') as f:
        for name, d, exp in PROBES:
            assert name not in names, name
            names.add(name)
            with open(os.path.join(out, name + '.ir.json'), 'w') as g:
                json.dump(d, g, indent=1)
            for mid, line in sorted(exp.items()):
                f.write('%s %s %s\n' % (name, mid, line))
    print('%d probes, %d expectations' % (len(PROBES), sum(len(e) for _, _, e in PROBES)))

if __name__ == '__main__':
    main()
