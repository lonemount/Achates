"""Hand-written IR documents for the review of M4-T2b (the checker for calls, frontend/own), each method with the line that the reviewer
reads off docs/ownership.md sections 1, 4, 5.1 and 8 (docs/reviews/M4-T2b.md). Not product code.

The documents are written with the builder of the M4-T3a prototype (docs/notes/ownership-m4/irdsl.py) and made valid by docs2b.fix
(the copies of V-BOOL-1, the receiver checks of V-NN-1, `dispatch: exact` on a constructor's call, the class records a method reaches).

Each probe is (name, document, expectations): for each method id a line
    ACCEPT reads=[..] writes=[..] ret=<kind> assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]
    REJECT [CODE, CODE:detail, ..]                      (the set of codes and details; the lines are judged by expected/probes.txt)
R and W are the summary of section 5.1 (`P<k>` and steps), which no manifest has; the driver recomputes it. A probe whose document has
an overload that docs/naming.md cannot name yet gets the product's pipeline without the names (Judge2b, `UNNAMED`): the name is
M4-T4a/T4b's, the verdict is this task's. Names with `nomodel` are not run on the JVM against the model (the prototype's interpreters
cannot read them, or the document rests on a lifter guarantee that it breaks on purpose).

usage: python3 probes2b.py <out dir>     writes <out dir>/<probe>.ir.json and <out dir>/expect.txt (`<probe> <id> <line>`)."""
import json, os, sys
sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import docs2b                                                                         # noqa: E402
from irdsl import MB, klass, doc, ld, c, null, bi, alen, cmp_, nullcmp, cdesc       # noqa: E402

# ---------------------------------------------------------------- classes
def K(name, fields, kind='final', sup='java.lang.Object'):
    return klass(name, kind, fields, sup)
T = cdesc
BOX, PT, CELL, WRAP, SEG, HOLD, SQ, BASE, BAD, HP, CUBE = 'p.Box', 'p.Pt', 'p.Cell', 'p.Wrap', 'p.Seg', 'p.Hold', 'p.Sq', 'p.Base', 'p.Bad', 'p.HoldPt', 'p.Cube'
NODE = 'p.Node'
G = 'p.G'
CLASSES = [
    K(BOX, [('x', 'I', False), ('w', '[I', False)]),                          # owned
    K(PT, [('x', 'I', True), ('y', 'I', True)]),                              # value
    K(CELL, [('b', T(BOX), False), ('m', '[[I', False), ('k', 'I', False)]),  # owned
    K(WRAP, [('pt', T(PT), False), ('n', 'I', False)]),                       # owned
    K(SEG, [('a', T(PT), True), ('b', T(PT), True)]),                         # value
    K(HOLD, [('s', T(SEG), False), ('n', 'I', False)]),                       # owned
    K(SQ, [('s', 'I', False)]),                                               # owned, the one implementation of an interface
    K(CUBE, [('s', 'I', False)]),                                             # owned
    K(BASE, [('v', 'I', False)], kind='class'),                               # owned: a leaf class (M4-T16c; open before M4-T16d)
    K(BAD, [('w', '[I', False), ('x', 'I', False)]),                          # owned (section 11, example 14)
    K(HP, [('p', T(PT), False)]),                                             # owned: holds a value
    K(NODE, [('next', T(NODE), False), ('v', 'I', False)]),                   # open: a cycle (since M4-T16d's review, e06b)
]
BY_NAME = {k['name']: k for k in CLASSES}

def D(*methods):
    ms = [m.done() if isinstance(m, MB) else m for m in methods]
    d = doc(ms, CLASSES)
    return docs2b.fix(d)

def S(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=True, pnames=pnames)

def I(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=False, pnames=pnames)

def sid(cls, name, params, ret):
    return '%s#%s(%s)%s' % (cls, name, ''.join(params), ret)

def gt0(x):
    return cmp_('icmpgt', ld(x), c(0))

def ternary(b, x, t, cond, then_v, else_v):
    b.local(x, t)
    b.if_(cond, lambda: b.assign(x, then_v, t=t), lambda: b.assign(x, else_v, t=t))

def new_obj(b, x, cls, ctor_params, args):
    """x = new cls(args): the `new` and the constructor's call (L31, L33)"""
    b.new(x, cls)
    b.call(sid(cls, '<init>', ctor_params, 'V'), [ld(x)] + args, dispatch='exact', recv_nn=False)

def dead(b):
    """the unreachable state from here: a null local checked (section 5, check.nonnull of a Null binding)"""
    b.assign('dz', null('[I'), t='[I')
    b.nn('dz')

def block(b, body):
    bid = b.ids; b.ids += 1
    st = {'k': 'block', 'id': bid, 'body': []}
    b.body.append(st)
    b.stack.append(st['body']); body(bid); b.stack.pop()
    return st

def switch(b, sel, cases, default):
    st = {'k': 'switch', 'selector': sel, 'cases': [], 'default': [], 'line': b.emit({'k': 'check.newsize', 'length': c(0)})['line']}
    b.body.pop()
    b.body.append(st)
    for keys, fn in cases:
        case = {'keys': [str(k) for k in keys], 'body': []}
        st['cases'].append(case)
        b.stack.append(case['body']); fn(); b.stack.pop()
    b.stack.append(st['default']); default(); b.stack.pop()
    return st

def outline(b, body):
    """the body of an outline (docs/ir-spec.md 3.5) at this point: `outlined n`, and the statements in outline n"""
    m = b
    oid = len(getattr(m, 'outs', []))
    if not hasattr(m, 'outs'):
        m.outs = []
    st = {'k': 'outlined', 'outline': oid}
    m.body.append(st)
    o = {'id': oid, 'body': []}
    m.outs.append(o)
    m.stack.append(o['body']); body(); m.stack.pop()
    return st

def done(b):
    d = b.done()
    if getattr(b, 'outs', None):
        d['outlines'] = b.outs
    return d

# ---------------------------------------------------------------- expectations
def words(refs=(), narrow=(), cw=False):
    refs = list(refs)
    out = ['nonnull(%s)' % r for r in refs] + ['unshared(%s)' % r for r in refs]
    out += ['disjoint(%s, %s)' % (refs[i], refs[j]) for i in range(len(refs)) for j in range(i + 1, len(refs))]
    out += ['in_range(%s)' % n for n in narrow] + ['clinit_ok'] + (['closed_world'] if cw else []) + ['no_stack_overflow', 'no_oom']
    return out

def acc(reads=(), writes=(), ret='void', refs=(), narrow=(), cw=False, hazards=(), callees=(), R=None, W=None):
    s = 'ACCEPT reads=[%s] writes=[%s] ret=%s assumes=[%s] hazards=[%s] callees=[%s]' % (
        ', '.join(reads), ', '.join(writes), ret, ', '.join(words(refs, narrow, cw)), ', '.join(hazards), ', '.join(sorted(callees, key=lambda x: x.encode())))
    if R is not None:
        s += ' R=[%s] W=[%s]' % (', '.join(R), ', '.join(W or ()))
    return s

def rej(*codes):
    return 'REJECT [%s]' % ', '.join(sorted(set(codes)))

AA, AP, AS, AR, NE, NF, UT, UE = 'ALIAS_ARGS', 'AMBIGUOUS_PATH', 'ALIAS_STORE', 'ALIAS_RETURN', 'NULL_ELEMENTS', 'NULLABLE_FIELD', 'UNSUPPORTED_TYPE', 'UNKNOWN_EXTERNAL'
PROBES = []

def P(name, document, **expect):
    """expect: method id -> line; a key `m_<n>` stands for the id of the n-th method of the document as sorted (ascending ids)"""
    ids = [m['id'] for m in document['methods']]
    out = {}
    for k, v in expect.items():
        out[ids[int(k[2:])] if k.startswith('m_') else k] = v   # `DOC`: a line about the document (NOMANIFEST: the checker gives none)
    PROBES.append((name, document, out))

# ---------------------------------------------------------------- the library
COPY, SUM, FILL = sid(G, 'copy', ['[I', '[I'], 'V'), sid(G, 'sum', ['[I', '[I'], 'I'), sid(G, 'fill', ['[I', 'I'], 'V')

def copy_():
    b = S(G, 'copy', ['[I', '[I'], 'V', ['a', 'b']); b.aload('t', 'b', c(0)); b.astore('a', c(0), ld('t')); b.ret_(); return b
def sum_():
    b = S(G, 'sum', ['[I', '[I'], 'I', ['a', 'b']); b.aload('t', 'a', c(0)); b.aload('u', 'b', c(0)); b.assign('r', bi('iadd', ld('t'), ld('u'))); b.ret_(ld('r')); return b
def fill_():
    b = S(G, 'fill', ['[I', 'I'], 'V', ['a', 'v']); b.astore('a', c(0), ld('v')); b.ret_(); return b
COPY_LINE = acc(['a', 'b'], ['a'], refs=['a', 'b'], R=['P0', 'P1', 'P1[*]'], W=['P0[*]'])
SUM_LINE = acc(['a', 'b'], [], ret='value', refs=['a', 'b'], R=['P0', 'P0[*]', 'P1', 'P1[*]'], W=[])
FILL_LINE = acc(['a'], ['a'], refs=['a'], R=['P0'], W=['P0[*]'])

BOX_INIT = sid(BOX, '<init>', ['I', 'I'], 'V')
def box_init():
    """Box(int x, int n) { this.x = x; this.w = new int[n]; }"""
    b = I(BOX, '<init>', ['I', 'I'], 'V', ['x', 'n']); b.putf('this', BOX, 'x', ld('x')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); return b
BOX_INIT_LINE = acc([], [], ret='fresh', R=[], W=['P0.w', 'P0.x'])
PT_INIT = sid(PT, '<init>', ['I', 'I'], 'V')
def pt_init():
    b = I(PT, '<init>', ['I', 'I'], 'V', ['x', 'y']); b.putf('this', PT, 'x', ld('x')); b.putf('this', PT, 'y', ld('y')); b.ret_(); return b
PT_INIT_LINE = acc([], [], ret='fresh', R=[], W=['P0.x', 'P0.y'])

# ================================================================ a. call sites, rule 3: independence (section 5.1; examples 15 of section 11)
def independence():
    def caller(name, params, pnames, body, ret='V'):
        b = S(G, name, params, ret, pnames); body(b); return b
    b = caller('callCopySame', ['[I'], ['a'], lambda b: (b.call(COPY, [ld('a'), ld('a')]), b.ret_()))
    P('a01_copy_same_array', D(copy_(), b), **{COPY: COPY_LINE, b.id: rej(AA)})
    b = caller('callSumSame', ['[I'], ['a'], lambda b: (b.call(SUM, [ld('a'), ld('a')], dst='r', ret='I'), b.ret_(ld('r'))), ret='I')
    P('a02_sum_same_array_reads_only', D(sum_(), b), **{SUM: SUM_LINE, b.id: acc(['a'], [], ret='value', refs=['a'], callees=[SUM], R=['P0', 'P0[*]'], W=[])})
    def rows(i, j):
        def body(b):
            b.aload('t', 'm', i, t='[I'); b.aload('u', 'm', j, t='[I'); b.call(COPY, [ld('t'), ld('u')]); b.ret_()
        return body
    b = caller('copyRows', ['[[I'], ['m'], rows(c(0), c(1)))
    P('a03_copy_two_constant_rows', D(copy_(), b), **{b.id: acc(['m'], ['m'], refs=['m'], callees=[COPY], R=['P0', 'P0[*]', 'P0[*][*]'], W=['P0[*][*]'])})
    b = caller('sameRow', ['[[I'], ['m'], rows(c(0), c(0)))
    P('a04_copy_one_constant_row_twice', D(copy_(), b), **{b.id: rej(AA)})
    b = caller('sameRowVar', ['[[I', 'I', 'I'], ['m', 'i', 'j'], rows(ld('i'), ld('j')))
    P('a05_copy_rows_i_and_j', D(copy_(), b), **{b.id: rej(AA)})
    b = caller('sameRowVarI', ['[[I', 'I'], ['m', 'i'], rows(ld('i'), ld('i')))
    P('a05b_copy_rows_i_and_i', D(copy_(), b), **{b.id: rej(AA)})
    b = caller('freshAndParam', ['[I'], ['a'], lambda b: (b.newarr('t', '[I', c(3)), b.call(COPY, [ld('t'), ld('a')]), b.ret_()))
    P('a06_fresh_and_parameter', D(copy_(), b), **{b.id: acc(['a'], [], refs=['a'], callees=[COPY], R=['P0', 'P0[*]'], W=[])})
    b = caller('freshTwice', [], [], lambda b: (b.newarr('t', '[I', c(3)), b.call(COPY, [ld('t'), ld('t')]), b.ret_()))
    P('a07_fresh_twice', D(copy_(), b), **{b.id: rej(AA)})
    # a part of a fresh root, twice and two parts (arguments that overlap through a third object)
    b = caller('freshRows', [], [], lambda b: (b.newarr2('g', '[[I', c(2), c(2)), b.aload('t', 'g', c(0), t='[I'), b.aload('u', 'g', c(1), t='[I'),
                                               b.call(COPY, [ld('t'), ld('u')]), b.ret_()))
    P('a08_two_rows_of_a_fresh_root', D(copy_(), b), **{b.id: acc([], [], callees=[COPY], R=[], W=[])})
    b = caller('freshRowTwice', [], [], lambda b: (b.newarr2('g', '[[I', c(2), c(2)), b.aload('t', 'g', c(0), t='[I'), b.aload('u', 'g', c(0), t='[I'),
                                                   b.call(COPY, [ld('t'), ld('u')]), b.ret_()))
    P('a09_one_row_of_a_fresh_root_twice', D(copy_(), b), **{b.id: rej(AA)})
    # interiors of an object (example 15: writeX, writeBoth, readBoth)
    WX, WB, RB = sid(G, 'writeX', [T(BOX), '[I'], 'V'), sid(G, 'writeBoth', [T(BOX), '[I'], 'V'), sid(G, 'readBoth', [T(BOX), '[I'], 'I')
    wx = S(G, 'writeX', [T(BOX), '[I'], 'V', ['b', 'a']); wx.putf('b', BOX, 'x', c(1)); wx.aload('v', 'a', c(0)); wx.ret_()
    wb = S(G, 'writeBoth', [T(BOX), '[I'], 'V', ['b', 'a']); wb.putf('b', BOX, 'x', c(1)); wb.astore('a', c(0), c(2)); wb.ret_()
    rb = S(G, 'readBoth', [T(BOX), '[I'], 'I', ['b', 'a']); rb.getf('x', 'b', BOX, 'x', 'I'); rb.aload('v', 'a', c(0)); rb.assign('r', bi('iadd', ld('x'), ld('v'))); rb.ret_(ld('r'))
    def interior(name, target, ret='V'):
        b = S(G, name, [T(BOX)], ret, ['b']); b.getf('t', 'b', BOX, 'w', '[I')
        if ret == 'V': b.call(target, [ld('b'), ld('t')]); b.ret_()
        else: b.call(target, [ld('b'), ld('t')], dst='r', ret='I'); b.ret_(ld('r'))
        return b
    b = interior('interiorWriteX', WX)
    P('a10_interior_write_x', D(wx, b), **{WX: acc(['a'], ['b'], refs=['b', 'a'], R=['P1', 'P1[*]'], W=['P0.x']),
                                          b.id: acc(['b'], ['b'], refs=['b'], callees=[WX], R=['P0.w', 'P0.w[*]'], W=['P0.x'])})
    b = interior('interiorWriteBoth', WB)
    P('a11_interior_write_both_rule_3b', D(wb, b), **{WB: acc(['a'], ['b', 'a'], refs=['b', 'a'], R=['P1'], W=['P0.x', 'P1[*]']), b.id: rej(AA)})
    b = interior('interiorReadBoth', RB, ret='I')
    P('a12_interior_read_both', D(rb, b), **{RB: acc(['b', 'a'], [], ret='value', refs=['b', 'a'], R=['P0.x', 'P1', 'P1[*]'], W=[]),
                                            b.id: acc(['b'], [], ret='value', refs=['b'], callees=[RB], R=['P0.w', 'P0.w[*]', 'P0.x'], W=[])})
    # two fields of one object through two parameters: the written place and the read place differ by the field name
    FA, FS = sid(G, 'fieldsApart', [T(BOX), T(BOX)], 'I'), sid(G, 'fieldsSame', [T(BOX), T(BOX)], 'I')
    fa = S(G, 'fieldsApart', [T(BOX), T(BOX)], 'I', ['b', 'c']); fa.putf('b', BOX, 'x', c(1)); fa.getf('t', 'c', BOX, 'w', '[I'); fa.aload('r', 't', c(0)); fa.ret_(ld('r'))
    fs = S(G, 'fieldsSame', [T(BOX), T(BOX)], 'I', ['b', 'c']); fs.putf('b', BOX, 'x', c(1)); fs.getf('r', 'c', BOX, 'x', 'I'); fs.ret_(ld('r'))
    b = S(G, 'apartSame', [T(BOX)], 'I', ['b']); b.call(FA, [ld('b'), ld('b')], dst='r', ret='I'); b.ret_(ld('r'))
    P('a13_one_object_write_x_read_w', D(fa, b), **{FA: acc(['c'], ['b'], ret='value', refs=['b', 'c'], R=['P1.w', 'P1.w[*]'], W=['P0.x']),
                                                   b.id: acc(['b'], ['b'], ret='value', refs=['b'], callees=[FA], R=['P0.w', 'P0.w[*]'], W=['P0.x'])})
    b = S(G, 'sameSame', [T(BOX)], 'I', ['b']); b.call(FS, [ld('b'), ld('b')], dst='r', ret='I'); b.ret_(ld('r'))
    P('a14_one_object_write_x_read_x', D(fs, b), **{FS: acc(['c'], ['b'], ret='value', refs=['b', 'c'], R=['P1.x'], W=['P0.x']), b.id: rej(AA)})
    # what the summary counts as a read: check.index and alen of the parameter itself, and not check.nonnull
    LO, NO = sid(G, 'lenOnly', ['[I', '[I'], 'V'), sid(G, 'nnOnly', ['[I', '[I'], 'V')
    lo = S(G, 'lenOnly', ['[I', '[I'], 'V', ['a', 'b']); lo.nn('b'); lo.assign('n', alen('b')); lo.astore('a', c(0), ld('n')); lo.ret_()
    no = S(G, 'nnOnly', ['[I', '[I'], 'V', ['a', 'b']); no.nn('b'); no.astore('a', c(0), c(1)); no.ret_()
    b = caller('lenSame', ['[I'], ['x'], lambda b: (b.call(LO, [ld('x'), ld('x')]), b.ret_()))
    P('a15_alen_is_a_read_of_the_root', D(lo, b), **{LO: acc(['a', 'b'], ['a'], refs=['a', 'b'], R=['P0', 'P1'], W=['P0[*]']), b.id: rej(AA)})
    b = caller('nnSame', ['[I'], ['x'], lambda b: (b.call(NO, [ld('x'), ld('x')]), b.ret_()))
    P('a16_nonnull_check_is_no_read', D(no, b), **{NO: acc(['a'], ['a'], refs=['a', 'b'], R=['P0'], W=['P0[*]']),
                                                  b.id: acc(['x'], ['x'], refs=['x'], callees=[NO], R=['P0'], W=['P0[*]'])})
    # values are left out of rule 3 (section 5.1, rule 3): one object of a value class twice, and a value that is a part of a written owned argument
    PS = sid(G, 'ptSum', [T(PT), T(PT)], 'I')
    ps = S(G, 'ptSum', [T(PT), T(PT)], 'I', ['p', 'q']); ps.getf('x', 'p', PT, 'x', 'I'); ps.getf('y', 'q', PT, 'y', 'I'); ps.assign('r', bi('iadd', ld('x'), ld('y'))); ps.ret_(ld('r'))
    b = S(G, 'ptSame', [T(PT)], 'I', ['p']); b.call(PS, [ld('p'), ld('p')], dst='r', ret='I'); b.ret_(ld('r'))
    P('a17_one_value_twice', D(ps, b), **{PS: acc(['p', 'q'], [], ret='value', refs=['p', 'q'], R=['P0.x', 'P1.y'], W=[]),
                                         b.id: acc(['p'], [], ret='value', refs=['p'], callees=[PS], R=['P0.x', 'P0.y'], W=[])})
    SPR = sid(G, 'setPtRead', [T(WRAP), T(PT)], 'I')
    def spr():
        s = S(G, 'setPtRead', [T(WRAP), T(PT)], 'I', ['w', 'p']); new_obj(s, 'q', PT, ['I', 'I'], [c(5), c(6)]); s.putf('w', WRAP, 'pt', ld('q'))
        s.getf('r', 'p', PT, 'x', 'I'); s.ret_(ld('r')); return s
    SPR_LINE = acc(['p'], ['w'], ret='value', refs=['w', 'p'], callees=[PT_INIT], R=['P1.x'], W=['P0.pt'])
    b = S(G, 'valueInside', [T(WRAP)], 'I', ['w']); b.getf('q', 'w', WRAP, 'pt', T(PT)); b.call(SPR, [ld('w'), ld('q')], dst='r', ret='I'); b.ret_(ld('r'))
    P('a18_value_part_of_a_written_argument', D(pt_init(), spr(), b), **{PT_INIT: PT_INIT_LINE, SPR: SPR_LINE,
        b.id: acc(['w'], ['w'], ret='value', refs=['w'], callees=[SPR], R=['P0.pt', 'P0.pt.x'], W=['P0.pt'])})
    b = S(G, 'valueInsideAfter', [T(WRAP)], 'I', ['w']); b.getf('q', 'w', WRAP, 'pt', T(PT)); b.call(SPR, [ld('w'), ld('q')], dst='r', ret='I')
    b.getf('s', 'q', PT, 'y', 'I'); b.ret_(ld('s'))
    P('a19_value_local_after_its_slot_is_written', D(pt_init(), spr(), b), **{b.id: rej(AP)})
    # a written place under a read argument, and a length read of the whole
    CD, LR = sid(G, 'copyDeep', ['[[I', '[I'], 'V'), sid(G, 'lenRow', ['[[I', '[I'], 'V')
    cd = S(G, 'copyDeep', ['[[I', '[I'], 'V', ['m', 'r']); cd.aload('t', 'm', c(0), t='[I'); cd.aload('v', 'r', c(0)); cd.astore('t', c(0), ld('v')); cd.ret_()
    lr = S(G, 'lenRow', ['[[I', '[I'], 'V', ['m', 'r']); lr.nn('m'); lr.assign('n', alen('m')); lr.astore('r', c(0), ld('n')); lr.ret_()
    b = caller('deepSame', ['[[I'], ['m'], lambda b: (b.aload('t', 'm', c(0), t='[I'), b.call(CD, [ld('m'), ld('t')]), b.ret_()))
    P('a20_write_below_a_read_row', D(cd, b), **{CD: acc(['m', 'r'], ['m'], refs=['m', 'r'], R=['P0', 'P0[*]', 'P1', 'P1[*]'], W=['P0[*][*]']), b.id: rej(AA)})
    b = caller('lenSameRow', ['[[I'], ['m'], lambda b: (b.aload('t', 'm', c(0), t='[I'), b.call(LR, [ld('m'), ld('t')]), b.ret_()))
    P('a21_row_written_while_the_length_of_its_array_is_read', D(lr, b), **{LR: acc(['m', 'r'], ['r'], refs=['m', 'r'], R=['P0', 'P1'], W=['P1[*]']), b.id: rej(AA)})
    b = caller('lenOtherRow', ['[[I', '[[I'], ['m', 'k'], lambda b: (b.aload('t', 'k', c(0), t='[I'), b.call(LR, [ld('m'), ld('t')]), b.ret_()))
    P('a22_row_of_another_parameter', D(lr, b), **{b.id: acc(['m', 'k'], ['k'], refs=['m', 'k'], callees=[LR], R=['P0', 'P1', 'P1[*]'], W=['P1[*][*]'])})
    # the receiver: x.mul(x) and x.dot(x) (section 6, call-sites)
    MUL, DOT = sid(BOX, 'mul', [T(BOX)], 'V'), sid(BOX, 'dot', [T(BOX)], 'I')
    def mul():
        m = I(BOX, 'mul', [T(BOX)], 'V', ['y']); m.getf('t', 'this', BOX, 'w', '[I'); m.getf('u', 'y', BOX, 'w', '[I'); m.aload('v', 'u', c(0)); m.astore('t', c(0), ld('v')); m.ret_(); return m
    def dot():
        m = I(BOX, 'dot', [T(BOX)], 'I', ['y']); m.getf('a', 'this', BOX, 'x', 'I'); m.getf('e', 'y', BOX, 'x', 'I'); m.assign('r', bi('imul', ld('a'), ld('e'))); m.ret_(ld('r')); return m
    b = S(G, 'mulSelf', [T(BOX)], 'V', ['x']); b.call(MUL, [ld('x'), ld('x')], dispatch='exact'); b.ret_()
    P('a23_x_mul_x', D(mul(), b), **{MUL: acc(['this', 'y'], ['this'], refs=['this', 'y'], R=['P0.w', 'P1.w', 'P1.w[*]'], W=['P0.w[*]']), b.id: rej(AA)})
    b = S(G, 'dotSelf', [T(BOX)], 'I', ['x']); b.call(DOT, [ld('x'), ld('x')], dispatch='exact', dst='r', ret='I'); b.ret_(ld('r'))
    P('a24_x_dot_x', D(dot(), b), **{DOT: acc(['this', 'y'], [], ret='value', refs=['this', 'y'], R=['P0.x', 'P1.x'], W=[]),
                                    b.id: acc(['x'], [], ret='value', refs=['x'], callees=[DOT], R=['P0.x'], W=[])})
    # four arguments
    Q = sid(G, 'quad', ['[I', '[I', '[I', '[I'], 'V')
    def quad():
        q = S(G, 'quad', ['[I', '[I', '[I', '[I'], 'V', ['a', 'b', 'e', 'f']); q.aload('s', 'a', c(0)); q.astore('e', c(0), ld('s')); q.aload('t', 'b', c(0)); q.astore('f', c(0), ld('t')); q.ret_(); return q
    QL = acc(['a', 'b', 'e', 'f'], ['e', 'f'], refs=['a', 'b', 'e', 'f'], R=['P0', 'P0[*]', 'P1', 'P1[*]', 'P2', 'P3'], W=['P2[*]', 'P3[*]'])
    for name, args, line in (
            ('quadAllApart', ['x', 'y', 'z', 'v'], acc(['x', 'y', 'z', 'v'], ['z', 'v'], refs=['x', 'y', 'z', 'v'], callees=[Q], R=['P0', 'P0[*]', 'P1', 'P1[*]', 'P2', 'P3'], W=['P2[*]', 'P3[*]'])),
            ('quadReadsShared', ['x', 'x', 'z', 'v'], acc(['x', 'z', 'v'], ['z', 'v'], refs=['x', 'y', 'z', 'v'], callees=[Q], R=['P0', 'P0[*]', 'P2', 'P3'], W=['P2[*]', 'P3[*]'])),
            ('quadWriteReads', ['x', 'y', 'z', 'x'], rej(AA)),
            ('quadWritesShared', ['x', 'y', 'z', 'z'], rej(AA))):
        b = S(G, name, ['[I', '[I', '[I', '[I'], 'V', ['x', 'y', 'z', 'v']); b.call(Q, [ld(a) for a in args]); b.ret_()
        P('a25_' + name, D(quad(), b), **{Q: QL, b.id: line})

# ================================================================ b. effects: rule 4, the paths a call ends (section 4, event 2)
def effects():
    RR, SL = sid(G, 'resetRow', ['[[I'], 'V'), sid(G, 'setLeaf', ['[[I'], 'V')
    def reset_row():
        b = S(G, 'resetRow', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(2)); b.astore('m', c(0), ld('t')); b.ret_(); return b
    def set_leaf():
        b = S(G, 'setLeaf', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I'); b.astore('t', c(0), c(7)); b.ret_(); return b
    b = S(G, 'callKills', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I'); b.call(RR, [ld('m')]); b.astore('t', c(0), c(1)); b.ret_()
    P('b01_call_kills_a_row', D(reset_row(), b), **{RR: acc(['m'], ['m'], refs=['m'], R=['P0'], W=['P0[*]']), b.id: rej(AP)})
    b = S(G, 'callKeeps', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I'); b.call(SL, [ld('m')]); b.astore('t', c(0), c(1)); b.ret_()
    P('b02_call_keeps_a_row', D(set_leaf(), b), **{SL: acc(['m'], ['m'], refs=['m'], R=['P0', 'P0[*]'], W=['P0[*][*]']),
                                                  b.id: acc(['m'], ['m'], refs=['m'], callees=[SL], R=['P0', 'P0[*]'], W=['P0[*][*]'])})
    RB, SB = sid(G, 'resetB', [T(CELL)], 'V'), sid(G, 'setBx', [T(CELL)], 'V')
    def reset_b():
        b = S(G, 'resetB', [T(CELL)], 'V', ['c']); new_obj(b, 't', BOX, ['I', 'I'], [c(1), c(2)]); b.putf('c', CELL, 'b', ld('t')); b.ret_(); return b
    def set_bx():
        b = S(G, 'setBx', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.putf('t', BOX, 'x', c(5)); b.ret_(); return b
    b = S(G, 'callKillsField', [T(CELL)], 'V', ['c']); b.getf('u', 'c', CELL, 'b', T(BOX)); b.getf('w', 'u', BOX, 'w', '[I'); b.call(RB, [ld('c')])
    b.astore('w', c(0), c(1)); b.ret_()
    P('b03_call_replaces_a_field_and_ends_the_path_below', D(box_init(), reset_b(), b), **{BOX_INIT: BOX_INIT_LINE,
        RB: acc([], ['c'], refs=['c'], callees=[BOX_INIT], R=[], W=['P0.b']), b.id: rej(AP)})
    b = S(G, 'keepField', [T(CELL)], 'I', ['c']); b.getf('u', 'c', CELL, 'b', T(BOX)); b.call(SB, [ld('c')]); b.getf('r', 'u', BOX, 'x', 'I'); b.ret_(ld('r'))
    P('b04_call_writes_a_scalar_below_and_keeps_the_path', D(set_bx(), b), **{SB: acc(['c'], ['c'], refs=['c'], R=['P0.b'], W=['P0.b.x']),
        b.id: acc(['c'], ['c'], ret='value', refs=['c'], callees=[SB], R=['P0.b', 'P0.b.x'], W=['P0.b.x'])})
    RW = sid(G, 'replaceRows', ['[[I'], 'V')
    rw = S(G, 'replaceRows', ['[[I'], 'V', ['a']); rw.newarr('t', '[I', c(1)); rw.astore('a', c(0), ld('t')); rw.ret_()
    b = S(G, 'killBelowArg', ['[[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[[I'); b.aload('u', 't', c(1), t='[I'); b.call(RW, [ld('t')]); b.astore('u', c(0), c(1)); b.ret_()
    P('b05_kill_through_the_argument_path', D(rw, b), **{b.id: rej(AP)})
    b = S(G, 'keepAboveArg', ['[[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[[I'); b.call(RW, [ld('t')]); b.aload('u', 't', c(1), t='[I'); b.astore('u', c(0), c(1)); b.ret_()
    P('b06_the_argument_itself_stays', D(rw, b), **{b.id: acc(['m'], ['m'], refs=['m'], callees=[RW], R=['P0', 'P0[*]', 'P0[*][*]'], W=['P0[*][*]', 'P0[*][*][*]'])})
    # the target of the call is the argument's local: the write-back goes to the path from before the call
    RF = sid(G, 'refill', ['[I'], '[I')
    rf = S(G, 'refill', ['[I'], '[I', ['a']); rf.astore('a', c(0), c(1)); rf.newarr('r', '[I', c(2)); rf.ret_(ld('r'))
    b = S(G, 'targetIsArg', ['[[I'], '[I', ['m']); b.aload('t', 'm', c(0), t='[I'); b.call(RF, [ld('t')], dst='t', ret='[I'); b.ret_(ld('t'))
    P('b07_result_into_the_argument_local', D(rf, b), **{RF: acc(['a'], ['a'], ret='fresh', refs=['a'], R=['P0'], W=['P0[*]']),
        b.id: acc(['m'], ['m'], ret='fresh', refs=['m'], callees=[RF], R=['P0', 'P0[*]'], W=['P0[*][*]'])})
    # x = fill9(m[x & 1]): the index of the argument's path mentions the target (section 9, "A call hands over copies")
    F9 = sid(G, 'fill9', ['[I'], 'I')
    f9 = S(G, 'fill9', ['[I'], 'I', ['a']); f9.astore('a', c(0), c(9)); f9.ret_(c(1))
    def x_index(b):
        b.assign('x', c(0)); b.aload('t', 'm', bi('iand', ld('x'), c(1)), t='[I'); b.call(F9, [ld('t')], dst='x', ret='I')
    b = S(G, 'indexTarget', ['[[I'], 'V', ['m']); x_index(b); b.ret_()
    P('b08_index_mentions_the_target', D(f9, b), **{F9: acc(['a'], ['a'], ret='value', refs=['a'], R=['P0'], W=['P0[*]']),
        b.id: acc(['m'], ['m'], refs=['m'], callees=[F9], R=['P0', 'P0[*]'], W=['P0[*][*]'])})
    b = S(G, 'indexTargetUse', ['[[I'], 'V', ['m']); x_index(b); b.astore('t', c(0), c(3)); b.ret_()
    P('b09_index_mentions_the_target_then_used', D(f9, b), **{b.id: rej(AP)})
    # a call in the unreachable state: no effect, no reason, a callee all the same (section 5; section 8, "Callees")
    b = S(G, 'deadAlias', ['[I'], 'V', ['a']); dead(b); b.call(COPY, [ld('a'), ld('a')]); b.ret_()
    P('b10_dead_alias_call', D(copy_(), b), **{b.id: acc([], [], refs=['a'], callees=[COPY], R=[], W=[])})
    BADR = sid(G, 'badRet', ['[I'], '[I')
    bad = S(G, 'badRet', ['[I'], '[I', ['a']); bad.ret_(null('[I'))
    b = S(G, 'deadBadCallee', ['[I'], 'V', ['a']); dead(b); b.call(BADR, [ld('a')], dst='r', ret='[I'); b.ret_()
    P('b11_dead_call_of_a_rejected_callee', D(bad, b), **{BADR: rej(NE), b.id: rej(UE + ':' + BADR)})
    # rule 1: the uses of the arguments
    b = S(G, 'nullConst', [], 'V', []); b.call(FILL, [null('[I'), c(1)]); b.ret_()
    P('b12_const_null_argument', D(fill_(), b), **{FILL: FILL_LINE, b.id: rej(NE)})
    b = S(G, 'nullLocal', [], 'V', []); b.assign('t', null('[I'), t='[I'); b.call(FILL, [ld('t'), c(1)]); b.ret_()
    P('b13_null_local_argument', D(fill_(), b), **{b.id: rej(NE)})
    b = S(G, 'maybeNull', ['I'], 'V', ['n']); b.local('t', '[I'); b.if_(gt0('n'), lambda: b.assign('t', null('[I'), t='[I'), lambda: b.newarr('t', '[I', c(1)))
    b.call(FILL, [ld('t'), c(1)]); b.ret_()
    P('b14_maybe_null_argument', D(fill_(), b), **{b.id: rej(NE)})
    b = S(G, 'twoPaths', ['[[I', 'I'], 'V', ['m', 'n']); b.local('t', '[I')
    b.if_(gt0('n'), lambda: b.aload('t', 'm', c(0), t='[I'), lambda: b.aload('t', 'm', c(1), t='[I'))
    b.call(FILL, [ld('t'), c(1)]); b.ret_()
    P('b15_two_paths_argument', D(fill_(), b), **{b.id: rej(AP)})
    b = S(G, 'staleArg', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I'); b.call(RR, [ld('m')]); b.call(FILL, [ld('t'), c(1)]); b.ret_()
    P('b16_stale_argument', D(fill_(), reset_row(), b), **{b.id: rej(AP)})
    # the alen of a scalar argument: a use and a read of the root
    b = S(G, 'fillLen', ['[I', '[I'], 'V', ['a', 'b']); b.nn('b'); b.call(FILL, [ld('a'), alen('b')]); b.ret_()
    P('b17_alen_in_a_scalar_argument', D(fill_(), b), **{b.id: acc(['a', 'b'], ['a'], refs=['a', 'b'], callees=[FILL], R=['P0', 'P1'], W=['P0[*]'])})
    b = S(G, 'fillLenStale', ['[[I', '[I'], 'V', ['m', 'a']); b.aload('t', 'm', c(0), t='[I'); b.call(RR, [ld('m')]); b.nn('t'); b.call(FILL, [ld('a'), alen('t')]); b.ret_()
    P('b18_alen_of_a_stale_local_in_a_scalar_argument', D(fill_(), reset_row(), b), **{b.id: rej(AP)})
    # the class flow of an argument (section 3): a Cell for a Box parameter (a document the lifter does not write)
    TB = sid(G, 'takeBox', [T(BOX)], 'V')
    tb = S(G, 'takeBox', [T(BOX)], 'V', ['b']); tb.putf('b', BOX, 'x', c(1)); tb.ret_()
    b = S(G, 'cellAsBox', [T(CELL)], 'V', ['c']); b.call(TB, [ld('c')]); b.ret_()
    P('b19_class_flow_of_an_argument', D(tb, b), **{b.id: rej(UT + ':' + T(BOX))})

# ================================================================ c. results: rule 6, a reference result is a root of its own
def results():
    MK = sid(G, 'mk', ['I'], '[I')
    def mk():
        b = S(G, 'mk', ['I'], '[I', ['n']); b.newarr('t', '[I', ld('n')); b.ret_(ld('t')); return b
    MK_LINE = acc([], [], ret='fresh', R=[], W=[])
    b = S(G, 'useMk', ['[[I', 'I'], 'V', ['m', 'n']); b.call(MK, [ld('n')], dst='t', ret='[I'); b.astore('m', c(0), ld('t')); b.astore('t', c(0), c(1)); b.ret_()
    P('c01_use_mk', D(mk(), b), **{MK: MK_LINE, b.id: acc(['m'], ['m'], refs=['m'], callees=[MK], R=['P0', 'P0[*]'], W=['P0[*]', 'P0[*][*]'])})
    b = S(G, 'retMk', ['I'], '[I', ['n']); b.call(MK, [ld('n')], dst='t', ret='[I'); b.ret_(ld('t'))
    P('c02_return_a_result', D(mk(), b), **{b.id: acc([], [], ret='fresh', callees=[MK], R=[], W=[])})
    b = S(G, 'moveTwiceMk', ['[[I'], 'V', ['m']); b.call(MK, [c(1)], dst='t', ret='[I'); b.astore('m', c(0), ld('t')); b.astore('m', c(1), ld('t')); b.ret_()
    P('c03_result_moved_twice', D(mk(), b), **{b.id: rej(AS)})
    b = S(G, 'retAfterMove', ['[[I'], '[I', ['m']); b.call(MK, [c(1)], dst='t', ret='[I'); b.astore('m', c(0), ld('t')); b.ret_(ld('t'))
    P('c04_result_returned_after_its_move', D(mk(), b), **{b.id: rej(AR)})
    MKP = sid(G, 'mkPt', [], T(PT))
    def mkpt():
        b = S(G, 'mkPt', [], T(PT), []); new_obj(b, 'q', PT, ['I', 'I'], [c(1), c(2)]); b.ret_(ld('q')); return b
    b = S(G, 'setTwice', [T(WRAP), T(WRAP)], 'V', ['w', 'v']); b.call(MKP, [], dst='q', ret=T(PT)); b.putf('w', WRAP, 'pt', ld('q')); b.putf('v', WRAP, 'pt', ld('q')); b.ret_()
    P('c05_value_result_stored_twice', D(pt_init(), mkpt(), b), **{MKP: acc([], [], ret='value', callees=[PT_INIT], R=[], W=[]),
        b.id: acc([], ['w', 'v'], refs=['w', 'v'], callees=[MKP], R=[], W=['P0.pt', 'P1.pt'])})
    b = S(G, 'dropMk', [], 'V', []); b.call(MK, [c(3)]); b.ret_()
    P('c06_dropped_result', D(mk(), b), **{b.id: acc([], [], callees=[MK], R=[], W=[])})
    MKB = sid(G, 'mkBox', ['I'], T(BOX))
    def mkbox():
        b = S(G, 'mkBox', ['I'], T(BOX), ['n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.ret_(ld('t')); return b
    b = S(G, 'boxAsCell', [], 'V', []); b.call(MKB, [c(1)], dst='t', ret=T(CELL)); b.ret_()
    P('c07_class_flow_of_a_result', D(box_init(), mkbox(), b), **{b.id: rej(UT + ':' + T(CELL))})
    # a result moved on every pass of a loop: the slot's index is assigned after the move
    b = S(G, 'mkLoop', ['[[I', 'I'], 'V', ['m', 'n']); b.assign('i', c(0))
    def body(lid):
        b.if_(cmp_('icmpge', ld('i'), ld('n')), lambda: b.brk(lid))
        b.call(MK, [c(1)], dst='t', ret='[I'); b.astore('m', ld('i'), ld('t')); b.astore('t', c(0), ld('i')); b.assign('i', bi('iadd', ld('i'), c(1)))
    b.loop(body); b.ret_()
    P('c08_result_moved_in_a_loop', D(mk(), b), **{b.id: acc(['m'], ['m'], refs=['m'], callees=[MK], R=['P0', 'P0[*]'], W=['P0[*]', 'P0[*][*]'])})
    b = S(G, 'mkBoxInner', ['I'], T(BOX), ['n']); b.call(MKB, [ld('n')], dst='t', ret=T(BOX)); b.getf('u', 't', BOX, 'w', '[I'); b.astore('u', c(0), c(1)); b.ret_(ld('t'))
    P('c09_result_object_written_inside_and_returned', D(box_init(), mkbox(), b), **{MKB: acc([], [], ret='fresh', callees=[BOX_INIT], R=[], W=[]),
        b.id: acc([], [], ret='fresh', callees=[MKB], R=[], W=[])})
    ID = sid(G, 'id', [T(PT)], T(PT))
    idm = S(G, 'id', [T(PT)], T(PT), ['p']); idm.ret_(ld('p'))
    b = S(G, 'idId', [T(PT)], 'I', ['p']); b.call(ID, [ld('p')], dst='q', ret=T(PT)); b.call(ID, [ld('q')], dst='r', ret=T(PT)); b.getf('x', 'r', PT, 'x', 'I'); b.ret_(ld('x'))
    P('c10_value_through_two_calls', D(idm, b), **{ID: acc([], [], ret='value', refs=['p'], R=[], W=[]),
        b.id: acc([], [], ret='value', refs=['p'], callees=[ID], R=[], W=[])})
    # the result of a call returns a part of a fresh root of the callee
    PART = sid(G, 'part', ['I'], T(BOX))
    pa = S(G, 'part', ['I'], T(BOX), ['n']); pa.new('c', CELL); pa.call(sid(CELL, '<init>', ['I'], 'V'), [ld('c'), ld('n')], dispatch='exact', recv_nn=False)
    pa.getf('t', 'c', CELL, 'b', T(BOX)); pa.ret_(ld('t'))
    ci = I(CELL, '<init>', ['I'], 'V', ['k']); ci.putf('this', CELL, 'k', ld('k')); new_obj(ci, 't', BOX, ['I', 'I'], [ld('k'), c(2)]); ci.putf('this', CELL, 'b', ld('t'))
    ci.newarr2('mm', '[[I', c(2), c(2)); ci.putf('this', CELL, 'm', ld('mm')); ci.ret_()
    b = S(G, 'usePart', [T(CELL)], 'V', ['c']); b.call(PART, [c(3)], dst='t', ret=T(BOX)); b.putf('c', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(4)); b.ret_()
    P('c11_result_is_a_part_of_the_callees_fresh_root', D(box_init(), pa, ci, b), **{
        sid(CELL, '<init>', ['I'], 'V'): acc([], [], ret='fresh', callees=[BOX_INIT], R=[], W=['P0.b', 'P0.k', 'P0.m']),
        PART: acc([], [], ret='fresh', callees=[sid(CELL, '<init>', ['I'], 'V')], R=[], W=[]),
        b.id: acc([], ['c'], refs=['c'], callees=[PART], R=[], W=['P0.b', 'P0.b.x'])})

# ================================================================ d. constructors: DA, the receiver of a value class (section 4; section 5.1, rule 5)
def constructors():
    b = S(G, 'make', ['I'], T(BOX), ['n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.ret_(ld('t'))
    P('d01_make', D(box_init(), b), **{BOX_INIT: BOX_INIT_LINE, b.id: acc([], [], ret='fresh', callees=[BOX_INIT], R=[], W=[])})
    b = S(G, 'makeStore', [T(CELL), 'I'], 'V', ['c', 'n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.ret_()
    P('d02_make_store', D(box_init(), b), **{b.id: acc([], ['c'], refs=['c'], callees=[BOX_INIT], R=[], W=['P0.b'])})
    b = S(G, 'makeTwice', [T(CELL), T(CELL), 'I'], 'V', ['c', 'd', 'n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.putf('d', CELL, 'b', ld('t')); b.ret_()
    P('d03_make_twice', D(box_init(), b), **{b.id: rej(AS)})
    b = S(G, 'makeThenWrite', [T(CELL), 'I'], 'V', ['c', 'n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(9)); b.ret_()
    P('d04_make_then_write', D(box_init(), b), **{b.id: acc([], ['c'], refs=['c'], callees=[BOX_INIT], R=[], W=['P0.b', 'P0.b.x'])})
    b = S(G, 'newThenInner', ['I'], T(BOX), ['n']); new_obj(b, 't', BOX, ['I', 'I'], [ld('n'), ld('n')]); b.putf('t', BOX, 'x', c(1)); b.getf('u', 't', BOX, 'w', '[I')
    b.astore('u', c(0), c(1)); b.ret_(ld('t'))
    P('d05_the_local_of_a_new_keeps_its_binding', D(box_init(), b), **{b.id: acc([], [], ret='fresh', callees=[BOX_INIT], R=[], W=[])})
    # example 14: a call on `this` before and after the fields are assigned
    HELP = sid(BAD, 'helper', [], 'I')
    def helper():
        h = I(BAD, 'helper', [], 'I', []); h.getf('t', 'this', BAD, 'w', '[I'); h.aload('r', 't', c(0)); h.ret_(ld('r')); return h
    HL = acc(['this'], [], ret='value', refs=['this'], R=['P0.w', 'P0.w[*]'], W=[])
    early = I(BAD, '<init>', ['Z'], 'V', ['f']); early.call(HELP, [ld('this')], dispatch='exact', dst='h', ret='I'); early.newarr('t', '[I', c(1)); early.putf('this', BAD, 'w', ld('t')); early.ret_()
    P('d06_call_on_this_before_the_field', D(helper(), early), **{HELP: HL, early.id: rej(NF)})
    late = I(BAD, '<init>', ['B'], 'V', ['f']); late.newarr('t', '[I', c(1)); late.putf('this', BAD, 'w', ld('t')); late.call(HELP, [ld('this')], dispatch='exact', dst='h', ret='I'); late.ret_()
    P('d07_call_on_this_after_the_field', D(helper(), late), **{HELP: HL, late.id: acc([], [], ret='fresh', narrow=['f'], callees=[HELP], R=['P0.w', 'P0.w[*]'], W=['P0.w'])})
    # this(...) (section 4, "Definite assignment"; overloads that docs/naming.md cannot name yet: UNNAMED)
    ch = I(BOX, '<init>', ['I', 'Z'], 'V', ['x', 'f']); ch.call(BOX_INIT, [ld('this'), ld('x'), c(1)], dispatch='exact', recv_nn=False); ch.ret_()
    P('d08_this_chain', D(box_init(), ch), **{BOX_INIT: BOX_INIT_LINE, ch.id: acc([], [], ret='fresh', narrow=['f'], callees=[BOX_INIT], R=[], W=['P0.w', 'P0.x'])})
    ch = I(BOX, '<init>', ['I', 'S'], 'V', ['x', 'f']); ch.assign('u', ld('this'), t=T(BOX)); ch.call(BOX_INIT, [ld('u'), ld('x'), c(1)], dispatch='exact', recv_nn=False)
    ch.putf('this', BOX, 'x', c(4)); ch.getf('t', 'this', BOX, 'w', '[I'); ch.astore('t', c(0), c(1)); ch.ret_()
    P('d09_this_chain_through_a_copy_then_reads', D(box_init(), ch), **{ch.id: acc([], [], ret='fresh', narrow=['f'], callees=[BOX_INIT], R=['P0.w'], W=['P0.w', 'P0.w[*]', 'P0.x'])})
    bad = I(BOX, '<init>', ['J'], 'V', ['z']); bad.putf('this', BOX, 'x', c(1)); bad.ret_()
    ch = I(BOX, '<init>', ['C'], 'V', ['f']); ch.call(sid(BOX, '<init>', ['J'], 'V'), [ld('this'), c(1, 'J')], dispatch='exact', recv_nn=False); ch.ret_()
    P('d10_this_chain_to_a_rejected_constructor', D(bad, ch), **{bad.id: rej(NF), ch.id: rej(UE + ':' + bad.id)})
    # the receiver passed before and after DA (rule 2); a path below the receiver (rule 1 and the interior)
    PB, SX = sid(G, 'peekBox', [T(BOX)], 'I'), sid(G, 'setX', [T(BOX)], 'V')
    def peek_box():
        p = S(G, 'peekBox', [T(BOX)], 'I', ['b']); p.getf('r', 'b', BOX, 'x', 'I'); p.ret_(ld('r')); return p
    def set_x():
        p = S(G, 'setX', [T(BOX)], 'V', ['b']); p.putf('b', BOX, 'x', c(3)); p.ret_(); return p
    k = I(BOX, '<init>', ['S'], 'V', ['f']); k.call(PB, [ld('this')], dst='h', ret='I'); k.newarr('t', '[I', c(1)); k.putf('this', BOX, 'w', ld('t')); k.ret_()
    P('d11_this_passed_before_da', D(peek_box(), k), **{PB: acc(['b'], [], ret='value', refs=['b'], R=['P0.x'], W=[]), k.id: rej(NF)})
    k = I(BOX, '<init>', ['C'], 'V', ['f']); k.newarr('t', '[I', c(2)); k.putf('this', BOX, 'w', ld('t')); k.call(SX, [ld('this')]); k.getf('r', 'this', BOX, 'x', 'I'); k.ret_()
    P('d12_this_passed_after_da_to_a_writer', D(set_x(), k), **{SX: acc([], ['b'], refs=['b'], R=[], W=['P0.x']),
        k.id: acc([], [], ret='fresh', narrow=['f'], callees=[SX], R=['P0.x'], W=['P0.w', 'P0.x'])})
    k = I(BOX, '<init>', ['B'], 'V', ['f']); k.getf('u', 'this', BOX, 'w', '[I'); k.call(FILL, [ld('u'), c(1)]); k.newarr('t', '[I', c(2)); k.putf('this', BOX, 'w', ld('t')); k.ret_()
    P('d13_unset_field_passed', D(fill_(), k), **{k.id: rej(NF)})
    k = I(BOX, '<init>', ['Z'], 'V', ['f']); k.newarr('t', '[I', c(2)); k.putf('this', BOX, 'w', ld('t')); k.getf('u', 'this', BOX, 'w', '[I'); k.call(FILL, [ld('u'), c(1)]); k.ret_()
    P('d14_assigned_field_passed', D(fill_(), k), **{k.id: acc([], [], ret='fresh', narrow=['f'], callees=[FILL], R=['P0.w'], W=['P0.w', 'P0.w[*]'])})
    # the receiver of a value class (rules 2, 4, 5 and the flag L; section 11, example 20)
    SETPT, PEEK = sid(G, 'setPt', [T(WRAP), T(PT)], 'V'), sid(PT, 'peek', [], 'I')
    def setpt():
        s = S(G, 'setPt', [T(WRAP), T(PT)], 'V', ['w', 'p']); s.putf('w', WRAP, 'pt', ld('p')); s.ret_(); return s
    def peek():
        p = I(PT, 'peek', [], 'I', []); p.getf('r', 'this', PT, 'x', 'I'); p.ret_(ld('r')); return p
    SETPT_LINE = acc([], ['w'], refs=['w', 'p'], R=[], W=['P0.pt'])
    v = I(PT, '<init>', ['I', T(WRAP), '[I'], 'V', ['x', 'w', 'z']); v.putf('this', PT, 'x', ld('x')); v.putf('this', PT, 'y', c(1)); v.call(SETPT, [ld('w'), ld('this')]); v.ret_()
    P('d15_value_leaves_after_its_fields', D(setpt(), v), **{SETPT: SETPT_LINE, v.id: acc([], ['w'], ret='fresh', refs=['w', 'z'], callees=[SETPT], R=[], W=['P0.x', 'P0.y', 'P2.pt'])})
    v = I(PT, '<init>', ['I', T(WRAP)], 'V', ['x', 'w']); v.call(SETPT, [ld('w'), ld('this')]); v.putf('this', PT, 'x', ld('x')); v.ret_()
    P('d16_value_leaves_then_written', D(setpt(), v), **{v.id: rej(NF)})
    v = I(PT, '<init>', ['I'], 'V', ['x']); v.call(PEEK, [ld('this')], dispatch='exact', dst='k', ret='I'); v.putf('this', PT, 'y', ld('k')); v.ret_()
    P('d17_value_read_only_call_then_written', D(peek(), v), **{PEEK: acc(['this'], [], ret='value', refs=['this'], R=['P0.x'], W=[]), v.id: rej(NF)})
    v = I(PT, '<init>', ['I'], 'V', ['x']); v.call(PT_INIT, [ld('this'), ld('x'), c(2)], dispatch='exact', recv_nn=False); v.ret_()
    P('d18_value_this_chain_alone', D(pt_init(), v), **{PT_INIT: PT_INIT_LINE, v.id: acc([], [], ret='fresh', callees=[PT_INIT], R=[], W=['P0.x', 'P0.y'])})
    v = I(PT, '<init>', ['J'], 'V', ['x']); v.call(PT_INIT, [ld('this'), c(1), c(2)], dispatch='exact', recv_nn=False); v.putf('this', PT, 'x', c(3)); v.ret_()
    P('d19_value_this_chain_then_written', D(pt_init(), v), **{v.id: rej(NF)})
    v = I(PT, '<init>', ['S'], 'V', ['x']); v.call(PEEK, [ld('this')], dispatch='exact', dst='k', ret='I'); v.call(PT_INIT, [ld('this'), ld('k'), c(2)], dispatch='exact', recv_nn=False); v.ret_()
    P('d20_value_this_chain_after_a_leave', D(peek(), pt_init(), v), **{v.id: rej(NF)})
    # a leave on one arm, joined; a leave in a loop body before a store at its top (L at the head, the fixpoint's last pass)
    v = I(PT, '<init>', ['I', T(WRAP), 'Z'], 'V', ['x', 'w', 'f'])
    v.if_(cmp_('icmpne', ld('x'), c(0)), lambda: v.call(SETPT, [ld('w'), ld('this')])); v.putf('this', PT, 'x', ld('x')); v.ret_()
    P('d21_value_leaves_on_one_arm', D(setpt(), v), **{v.id: rej(NF)})
    v = I(PT, '<init>', ['I', T(WRAP), 'B'], 'V', ['x', 'w', 'f']); v.assign('i', c(0))
    def lb(lid):
        v.if_(cmp_('icmpge', ld('i'), ld('x')), lambda: v.brk(lid))
        v.putf('this', PT, 'x', ld('i')); v.call(SETPT, [ld('w'), ld('this')]); v.assign('i', bi('iadd', ld('i'), c(1)))
    v.loop(lb); v.ret_()
    P('d22_value_leaves_in_a_loop_body', D(setpt(), v), **{v.id: rej(NF)})
    # the receiver passed to the constructor of another class (a holder of a value)
    HPI = sid(HP, '<init>', [T(PT)], 'V')
    hpi = I(HP, '<init>', [T(PT)], 'V', ['p']); hpi.putf('this', HP, 'p', ld('p')); hpi.ret_()
    v = I(PT, '<init>', ['C'], 'V', ['x']); v.putf('this', PT, 'x', c(1)); new_obj(v, 'h', HP, [T(PT)], [ld('this')]); v.putf('this', PT, 'y', c(2)); v.ret_()
    P('d23_value_passed_to_a_holder_then_written', D(hpi, v), **{HPI: acc([], [], ret='fresh', refs=['p'], R=[], W=['P0.p']), v.id: rej(NF)})
    v = I(PT, '<init>', ['B'], 'V', ['x']); v.putf('this', PT, 'x', c(1)); v.putf('this', PT, 'y', c(2)); new_obj(v, 'h', HP, [T(PT)], [ld('this')]); v.ret_()
    P('d24_value_passed_to_a_holder_last', D(hpi, v), **{v.id: acc([], [], ret='fresh', narrow=['x'], callees=[HPI], R=[], W=['P0.x', 'P0.y'])})
    # a constructor that builds another object of its own class (the receiver is a fresh root: no chain)
    k = I(BOX, '<init>', ['I', 'I', 'I'], 'V', ['x', 'y', 'z']); new_obj(k, 'o', BOX, ['I', 'I'], [ld('x'), ld('y')]); k.getf('v', 'o', BOX, 'x', 'I')
    k.putf('this', BOX, 'x', ld('v')); k.newarr('t', '[I', c(1)); k.putf('this', BOX, 'w', ld('t')); k.ret_()
    P('d25_new_of_its_own_class_in_a_constructor', D(box_init(), k), **{k.id: acc([], [], ret='fresh', callees=[BOX_INIT], R=[], W=['P0.w', 'P0.x'])})
    k = I(BOX, '<init>', ['I', 'I', 'J'], 'V', ['x', 'y', 'z']); new_obj(k, 'o', BOX, ['I', 'I'], [ld('x'), ld('y')]); k.ret_()
    P('d26_new_of_its_own_class_and_no_field', D(box_init(), k), **{k.id: rej(NF)})

# ================================================================ e. summaries over strongly connected components (section 5.1)
def summaries():
    WC = sid(G, 'wrapCopy', ['[I', '[I'], 'V')
    wc = S(G, 'wrapCopy', ['[I', '[I'], 'V', ['x', 'y']); wc.call(COPY, [ld('x'), ld('y')]); wc.ret_()
    b = S(G, 'callWrapSame', ['[I'], 'V', ['a']); b.call(WC, [ld('a'), ld('a')]); b.ret_()
    P('e01_a_callee_of_a_callee_writes', D(copy_(), wc, b), **{WC: acc(['x', 'y'], ['x'], refs=['x', 'y'], callees=[COPY], R=['P0', 'P1', 'P1[*]'], W=['P0[*]']), b.id: rej(AA)})
    EV, OD = sid(G, 'evenPair', ['[I', '[I', 'I'], 'V'), sid(G, 'oddPair', ['[I', '[I', 'I'], 'V')
    def pair():
        ev = S(G, 'evenPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); ev.if_(cmp_('icmple', ld('n'), c(0)), lambda: ev.ret_())
        ev.call(OD, [ld('a'), ld('b'), bi('isub', ld('n'), c(1))]); ev.ret_()
        od = S(G, 'oddPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); od.if_(cmp_('icmple', ld('n'), c(0)), lambda: od.ret_())
        od.aload('t', 'b', c(0)); od.astore('a', c(0), ld('t')); od.call(EV, [ld('a'), ld('b'), bi('isub', ld('n'), c(1))]); od.ret_()
        return ev, od
    PL = lambda me, other: acc(['a', 'b'], ['a'], refs=['a', 'b'], callees=[other], R=['P0', 'P1', 'P1[*]'], W=['P0[*]'])  # noqa: E731
    ev, od = pair()
    b = S(G, 'callEvenSame', ['[I'], 'V', ['a']); b.call(EV, [ld('a'), ld('a'), c(3)]); b.ret_()
    P('e02_mutual_recursion', D(ev, od, b), **{EV: PL(EV, OD), OD: PL(OD, EV), b.id: rej(AA)})
    FR = sid(G, 'fillRec', ['[I', 'I'], 'V')
    fr = S(G, 'fillRec', ['[I', 'I'], 'V', ['a', 'i']); fr.nn('a'); fr.if_(cmp_('icmpge', ld('i'), alen('a')), lambda: fr.ret_()); fr.astore('a', ld('i'), ld('i'))
    fr.call(FR, [ld('a'), bi('iadd', ld('i'), c(1))]); fr.ret_()
    P('e03_self_recursive_writer', D(fr), **{FR: acc(['a'], ['a'], refs=['a'], callees=[FR], R=['P0'], W=['P0[*]'])})
    # a ring of three in which the writer is analysed last, and a caller that passes one array twice
    names = ['ringA', 'ringB', 'ringC']
    ids = [sid(G, n, ['[I', '[I', 'I'], 'V') for n in names]
    ring = []
    for i, n in enumerate(names):
        r = S(G, n, ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); r.if_(cmp_('icmple', ld('n'), c(0)), lambda r=r: r.ret_())
        if n == 'ringC':
            r.aload('t', 'b', c(0)); r.astore('a', c(0), ld('t'))
        r.call(ids[(i + 1) % 3], [ld('a'), ld('b'), bi('isub', ld('n'), c(1))]); r.ret_(); ring.append(r)
    b = S(G, 'callRingSame', ['[I'], 'V', ['a']); b.call(ids[0], [ld('a'), ld('a'), c(5)]); b.ret_()
    P('e04_ring_of_three', D(*ring, b), **dict([(ids[i], acc(['a', 'b'], ['a'], refs=['a', 'b'], callees=[ids[(i + 1) % 3]], R=['P0', 'P1', 'P1[*]'], W=['P0[*]'])) for i in range(3)]
                                              + [(b.id, rej(AA))]))
    # a cycle that permutes its arguments: the writes of both positions
    P1_, P2_ = sid(G, 'perm1', ['[I', '[I', 'I'], 'V'), sid(G, 'perm2', ['[I', '[I', 'I'], 'V')
    p1 = S(G, 'perm1', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); p1.if_(cmp_('icmple', ld('n'), c(0)), lambda: p1.ret_()); p1.call(P2_, [ld('b'), ld('a'), bi('isub', ld('n'), c(1))]); p1.ret_()
    p2 = S(G, 'perm2', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); p2.astore('a', c(0), c(1)); p2.if_(cmp_('icmple', ld('n'), c(0)), lambda: p2.ret_()); p2.call(P1_, [ld('a'), ld('b'), bi('isub', ld('n'), c(1))]); p2.ret_()
    b = S(G, 'permSame', ['[I'], 'V', ['a']); b.call(P1_, [ld('a'), ld('a'), c(2)]); b.ret_()
    b2 = S(G, 'permApart', ['[I', '[I'], 'V', ['a', 'c']); b2.call(P1_, [ld('a'), ld('c'), c(2)]); b2.ret_()
    P('e05_a_cycle_that_permutes_its_arguments', D(p1, p2, b, b2), **{P1_: acc(['a', 'b'], ['a', 'b'], refs=['a', 'b'], callees=[P2_], R=['P0', 'P1'], W=['P0[*]', 'P1[*]']),
        P2_: acc(['a', 'b'], ['a', 'b'], refs=['a', 'b'], callees=[P1_], R=['P0', 'P1'], W=['P0[*]', 'P1[*]']), b.id: rej(AA),
        b2.id: acc(['a', 'c'], ['a', 'c'], refs=['a', 'c'], callees=[P1_], R=['P0', 'P1'], W=['P0[*]', 'P1[*]'])})
    # a member that names a leaf class (M4-T16c's text; a type from M4-T16d): openB's local `t` puts `Base` in N, so openB lists closed_world,
    # and openA and callOpen list it too, since openB is in the closure of their callees (section 8, item 7 and "Callees"). Before M4-T16d
    # `Base` was open and all three were rejected; e06b, built last, keeps that cycle with an open class (`Node`)
    O1, O2 = sid(G, 'openA', ['[I', 'I'], 'V'), sid(G, 'openB', ['[I', 'I'], 'V')
    o1 = S(G, 'openA', ['[I', 'I'], 'V', ['a', 'n']); o1.if_(cmp_('icmple', ld('n'), c(0)), lambda: o1.ret_()); o1.call(O2, [ld('a'), bi('isub', ld('n'), c(1))]); o1.ret_()
    o2 = S(G, 'openB', ['[I', 'I'], 'V', ['a', 'n']); o2.assign('t', null(T(BASE)), t=T(BASE)); o2.call(O1, [ld('a'), ld('n')]); o2.ret_()
    b = S(G, 'callOpen', ['[I'], 'V', ['a']); b.call(O1, [ld('a'), c(2)]); b.ret_()
    P('e06_a_cycle_with_an_open_member', D(o1, o2, b), **{O1: acc([], [], refs=['a'], cw=True, callees=[O2], R=[], W=[]),
        O2: acc([], [], refs=['a'], cw=True, callees=[O1], R=[], W=[]), b.id: acc([], [], refs=['a'], cw=True, callees=[O1], R=[], W=[])})
    # a recursive call that is aliased only under the final summary
    RA = sid(G, 'recAlias', ['[I', '[I', 'I'], 'V')
    ra = S(G, 'recAlias', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n']); ra.if_(gt0('n'), lambda: ra.call(RA, [ld('a'), ld('a'), bi('isub', ld('n'), c(1))]))
    ra.aload('t', 'b', c(0)); ra.astore('a', c(0), ld('t')); ra.ret_()
    P('e07_recursive_call_aliased_under_the_final_summary', D(ra), **{RA: rej(AA)})
    # a callee with other reasons: its summary still judges the call site (section 12), and the caller's own reason stands alone
    BC = sid(G, 'badCopy', ['[I', '[I'], '[I')
    bc = S(G, 'badCopy', ['[I', '[I'], '[I', ['a', 'b']); bc.aload('t', 'b', c(0)); bc.astore('a', c(0), ld('t')); bc.ret_(null('[I'))
    b = S(G, 'callBadSame', ['[I'], 'V', ['a']); b.call(BC, [ld('a'), ld('a')]); b.ret_()
    b2 = S(G, 'callBadApart', ['[I', '[I'], 'V', ['a', 'c']); b2.call(BC, [ld('a'), ld('c')]); b2.ret_()
    P('e08_rejected_callee_summary_judges_the_call', D(bc, b, b2), **{BC: rej(NE), b.id: rej(AA), b2.id: rej(UE + ':' + BC)})
    # a chain of four through fields: the substitution of the argument paths at each level
    F4, F3, F2, F1 = sid(G, 'f4', ['[I'], 'V'), sid(G, 'f3', [T(BOX)], 'V'), sid(G, 'f2', [T(CELL)], 'V'), sid(G, 'f2x', [T(CELL), '[I'], 'I')
    f4 = S(G, 'f4', ['[I'], 'V', ['a']); f4.astore('a', c(0), c(1)); f4.ret_()
    f3 = S(G, 'f3', [T(BOX)], 'V', ['b']); f3.getf('t', 'b', BOX, 'w', '[I'); f3.call(F4, [ld('t')]); f3.ret_()
    f2 = S(G, 'f2', [T(CELL)], 'V', ['c']); f2.getf('t', 'c', CELL, 'b', T(BOX)); f2.call(F3, [ld('t')]); f2.ret_()
    f1 = S(G, 'f2x', [T(CELL), '[I'], 'I', ['c', 'r']); f1.call(F2, [ld('c')]); f1.aload('v', 'r', c(0)); f1.ret_(ld('v'))
    b = S(G, 'chainSame', [T(CELL)], 'I', ['c']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.getf('u', 't', BOX, 'w', '[I'); b.call(F1, [ld('c'), ld('u')], dst='r', ret='I'); b.ret_(ld('r'))
    b2 = S(G, 'chainOther', [T(CELL), T(BOX)], 'I', ['c', 'd']); b2.getf('u', 'd', BOX, 'w', '[I'); b2.call(F1, [ld('c'), ld('u')], dst='r', ret='I'); b2.ret_(ld('r'))
    P('e09_chain_of_four_through_fields', D(f4, f3, f2, f1, b, b2), **{
        F4: acc(['a'], ['a'], refs=['a'], R=['P0'], W=['P0[*]']),
        F3: acc(['b'], ['b'], refs=['b'], callees=[F4], R=['P0.w'], W=['P0.w[*]']),
        F2: acc(['c'], ['c'], refs=['c'], callees=[F3], R=['P0.b', 'P0.b.w'], W=['P0.b.w[*]']),
        F1: acc(['c', 'r'], ['c'], ret='value', refs=['c', 'r'], callees=[F2], R=['P0.b', 'P0.b.w', 'P1', 'P1[*]'], W=['P0.b.w[*]']),
        b.id: rej(AA),
        b2.id: acc(['c', 'd'], ['c'], ret='value', refs=['c', 'd'], callees=[F1], R=['P0.b', 'P0.b.w', 'P1.w', 'P1.w[*]'], W=['P0.b.w[*]'])})
    # a kill through the summary of a recursive callee that writes only at the bottom
    RR = sid(G, 'resetRec', ['[[I', 'I'], 'V')
    rr = S(G, 'resetRec', ['[[I', 'I'], 'V', ['m', 'n'])
    rr.if_(gt0('n'), lambda: rr.call(RR, [ld('m'), bi('isub', ld('n'), c(1))]), lambda: (rr.newarr('t', '[I', c(1)), rr.astore('m', c(0), ld('t'))))
    rr.ret_()
    b = S(G, 'callKillsRec', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I'); b.call(RR, [ld('m'), c(2)]); b.astore('t', c(0), c(1)); b.ret_()
    P('e10_kill_through_a_recursive_summary', D(rr, b), **{RR: acc(['m'], ['m'], refs=['m'], callees=[RR], R=['P0'], W=['P0[*]']), b.id: rej(AP)})
    # a recursive method whose own call ends a path it uses after the call: rejected in the last round, its summary the union of every round
    RK = sid(G, 'recKill', ['[[I', 'I'], 'V')
    rk = S(G, 'recKill', ['[[I', 'I'], 'V', ['m', 'n']); rk.aload('t', 'm', c(0), t='[I'); rk.if_(gt0('n'), lambda: rk.call(RK, [ld('m'), bi('isub', ld('n'), c(1))]))
    rk.aload('v', 't', c(0)); rk.newarr('u', '[I', c(1)); rk.astore('m', c(0), ld('u')); rk.ret_()
    P('e11_recursive_self_kill', D(rk), **{RK: rej(AP)})

# ================================================================ g. dispatch and closed_world (section 8, `assumes` and "Callees")
def dispatch():
    AREA = sid(SQ, 'area', [], 'I')
    def area():
        a = I(SQ, 'area', [], 'I', []); a.getf('s', 'this', SQ, 's', 'I'); a.assign('r', bi('imul', ld('s'), ld('s'))); a.ret_(ld('r')); return a
    AL = acc(['this'], [], ret='value', refs=['this'], R=['P0.s'], W=[])
    VI, VC, TW, TH = sid(G, 'viaIface', [T(SQ)], 'I'), sid(G, 'viaClass', [T(SQ)], 'I'), sid(G, 'twice', [T(SQ)], 'I'), sid(G, 'thrice', [T(SQ)], 'I')
    def via(name, disp):
        v = S(G, name, [T(SQ)], 'I', ['q']); v.call(AREA, [ld('q')], dispatch=disp, dst='r', ret='I'); v.ret_(ld('r')); return v
    def calls(name, target):
        v = S(G, name, [T(SQ)], 'I', ['q']); v.call(target, [ld('q')], dst='r', ret='I'); v.assign('s', bi('iadd', ld('r'), c(1))); v.ret_(ld('s')); return v
    VL = lambda cw, cs: acc(['q'], [], ret='value', refs=['q'], cw=cw, callees=cs, R=['P0.s'], W=[])  # noqa: E731
    P('g01_cha_and_exact', D(area(), via('viaIface', 'cha'), via('viaClass', 'exact'), calls('twice', VI), calls('thrice', TW), calls('onlyExact', VC)), **{
        AREA: AL, VI: VL(True, [AREA]), VC: VL(False, [AREA]), TW: VL(True, [VI]), TH: VL(True, [TW]), sid(G, 'onlyExact', [T(SQ)], 'I'): VL(False, [VC])})
    v = S(G, 'deadCha', [T(SQ)], 'I', ['q']); dead(v); v.call(AREA, [ld('q')], dispatch='cha', dst='r', ret='I'); v.ret_(c(0))
    P('g02_cha_in_the_unreachable_state', D(area(), v), **{v.id: acc([], [], ret='value', refs=['q'], cw=True, callees=[AREA], R=[], W=[])})
    C1, C2 = sid(G, 'cyc1', [T(SQ), 'I'], 'I'), sid(G, 'cyc2', [T(SQ), 'I'], 'I')
    c1 = S(G, 'cyc1', [T(SQ), 'I'], 'I', ['q', 'n']); c1.if_(cmp_('icmple', ld('n'), c(0)), lambda: c1.ret_(c(0))); c1.call(C2, [ld('q'), bi('isub', ld('n'), c(1))], dst='r', ret='I'); c1.ret_(ld('r'))
    c2 = S(G, 'cyc2', [T(SQ), 'I'], 'I', ['q', 'n']); c2.call(AREA, [ld('q')], dispatch='cha', dst='a', ret='I'); c2.call(C1, [ld('q'), ld('n')], dst='r', ret='I')
    c2.assign('s', bi('iadd', ld('a'), ld('r'))); c2.ret_(ld('s'))
    top = S(G, 'cycTop', [T(SQ)], 'I', ['q']); top.call(C1, [ld('q'), c(3)], dst='r', ret='I'); top.ret_(ld('r'))
    P('g03_cha_in_a_cycle', D(area(), c1, c2, top), **{C1: acc(['q'], [], ret='value', refs=['q'], cw=True, callees=[C2], R=['P0.s'], W=[]),
        C2: acc(['q'], [], ret='value', refs=['q'], cw=True, callees=[AREA, C1], R=['P0.s'], W=[]), top.id: acc(['q'], [], ret='value', refs=['q'], cw=True, callees=[C1], R=['P0.s'], W=[])})
    k = I(CUBE, '<init>', ['I', T(SQ)], 'V', ['s', 'q']); k.putf('this', CUBE, 's', ld('s')); k.call(VI, [ld('q')], dst='r', ret='I'); k.ret_()
    P('g04_cha_below_a_constructor', D(area(), via('viaIface', 'cha'), k), **{k.id: acc(['q'], [], ret='fresh', refs=['q'], cw=True, callees=[VI], R=['P2.s'], W=['P0.s'])})
    BADA = sid(SQ, 'bad', [], '[I')
    ba = I(SQ, 'bad', [], '[I', []); ba.ret_(null('[I'))
    v = S(G, 'viaBad', [T(SQ)], 'V', ['q']); v.call(BADA, [ld('q')], dispatch='cha', dst='r', ret='[I'); v.ret_()
    P('g05_cha_target_rejected', D(ba, v), **{BADA: rej(NE), v.id: rej(UE + ':' + BADA)})
    v = S(G, 'narrowCha', [T(SQ), 'Z', 'C'], 'I', ['q', 'z', 'h']); v.call(AREA, [ld('q')], dispatch='cha', dst='r', ret='I'); v.ret_(ld('r'))
    P('g06_order_of_the_words', D(area(), v), **{v.id: acc(['q'], [], ret='value', refs=['q'], narrow=['z', 'h'], cw=True, callees=[AREA], R=['P0.s'], W=[])})
    v = S(G, 'outlinedCha', [T(SQ)], 'I', ['q']); v.assign('r', c(0))
    outline(v, lambda: v.call(AREA, [ld('q')], dispatch='cha', dst='r', ret='I')); v.ret_(ld('r'))
    P('g07_cha_in_an_outline_nomodel', D(area(), done(v)), **{v.id: acc(['q'], [], ret='value', refs=['q'], cw=True, callees=[AREA], R=['P0.s'], W=[])})

# ================================================================ h. descriptors: narrow, long, void, results of every kind (section 5.1, "Narrow arguments")
def descriptors():
    NB = sid(G, 'nb', ['Z', 'B', 'S', 'C'], 'B')
    nb = S(G, 'nb', ['Z', 'B', 'S', 'C'], 'B', ['z', 'b', 's', 'h']); nb.assign('r', bi('iadd', bi('iadd', ld('z'), ld('b')), bi('iadd', ld('s'), ld('h'))))
    nb.ret_({'k': 'conv', 'op': 'toByte', 'arg': ld('r')})
    b = S(G, 'passConsts', [], 'I', []); b.call(NB, [c(1), c(-3), c(300), c(65)], dst='r', ret='I'); b.ret_(ld('r'))
    NBL = acc([], [], ret='value', narrow=['z', 'b', 's', 'h'], hazards=['narrowing'], R=[], W=[])
    P('h01_narrow_constants', D(nb, b), **{NB: NBL, b.id: acc([], [], ret='value', callees=[NB], R=[], W=[])})
    b = S(G, 'forward', ['Z', 'B', 'S', 'C'], 'I', ['z', 'b', 's', 'h']); b.call(NB, [ld('z'), ld('b'), ld('s'), ld('h')], dst='r', ret='I'); b.ret_(ld('r'))
    P('h02_narrow_parameters_forwarded', D(nb, b), **{b.id: acc([], [], ret='value', narrow=['z', 'b', 's', 'h'], callees=[NB], R=[], W=[])})
    LS = sid(G, 'lsum', ['J', '[J', 'J'], 'J')
    ls = S(G, 'lsum', ['J', '[J', 'J'], 'J', ['x', 'a', 'y']); ls.aload('t', 'a', c(0), t='J'); ls.astore('a', c(1), ld('x')); ls.assign('r', bi('ladd', ld('t'), ld('y')), t='J'); ls.ret_(ld('r'))
    b = S(G, 'useLsum', ['[J', 'J'], 'J', ['a', 'x']); b.call(LS, [ld('x'), ld('a'), c(7, 'J')], dst='r', ret='J'); b.ret_(ld('r'))
    P('h03_long_arguments_and_result', D(ls, b), **{LS: acc(['a'], ['a'], ret='value', refs=['a'], R=['P1', 'P1[*]'], W=['P1[*]']),
        b.id: acc(['a'], ['a'], ret='value', refs=['a'], callees=[LS], R=['P0', 'P0[*]'], W=['P0[*]'])})
    NA = sid(G, 'narrowArr', ['[B', 'B'], 'V')
    na = S(G, 'narrowArr', ['[B', 'B'], 'V', ['a', 'v']); na.astore('a', c(0), ld('v')); na.ret_()
    b = S(G, 'useNarrowArr', ['[B', '[B'], 'V', ['a', 'e']); b.aload('t', 'e', c(0)); b.call(NA, [ld('a'), ld('t')]); b.ret_()
    P('h04_narrow_element_read_as_an_argument', D(na, b), **{NA: acc(['a'], ['a'], refs=['a'], narrow=['v'], hazards=['narrow-array'], R=['P0'], W=['P0[*]']),
        b.id: acc(['a', 'e'], ['a'], refs=['a', 'e'], callees=[NA], hazards=['narrow-array'], R=['P0', 'P1', 'P1[*]'], W=['P0[*]'])})
    MM = sid(G, 'mm', ['I'], '[[I')
    mm = S(G, 'mm', ['I'], '[[I', ['n']); mm.newarr2('g', '[[I', ld('n'), c(2)); mm.ret_(ld('g'))
    b = S(G, 'mmRow', ['[[[I'], 'V', ['k']); b.call(MM, [c(2)], dst='g', ret='[[I'); b.aload('r', 'g', c(0), t='[I'); b.astore('r', c(1), c(5)); b.astore('k', c(0), ld('g')); b.astore('r', c(0), c(6)); b.ret_()
    P('h05_two_dimensional_result_rows_follow_the_move', D(mm, b), **{MM: acc([], [], ret='fresh', R=[], W=[]),
        b.id: acc(['k'], ['k'], refs=['k'], callees=[MM], R=['P0', 'P0[*][*]'], W=['P0[*]', 'P0[*][*][*]'])})

# ================================================================ i. structured control (the prototype cannot read these: the pin and the expectations judge them)
def control():
    RR = sid(G, 'resetRow', ['[[I'], 'V')
    rr = S(G, 'resetRow', ['[[I'], 'V', ['m']); rr.newarr('t', '[I', c(2)); rr.astore('m', c(0), ld('t')); rr.ret_()
    b = S(G, 'loopKill', ['[[I', 'I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0), t='[I'); b.assign('i', c(0))
    def body(lid):
        b.if_(cmp_('icmpge', ld('i'), ld('n')), lambda: b.brk(lid))
        b.astore('t', c(0), ld('i')); b.call(RR, [ld('m')]); b.assign('i', bi('iadd', ld('i'), c(1)))
    b.loop(body); b.ret_()
    P('i01_call_in_a_loop_kills_a_path_used_next_pass_nomodel', D(rr, b), **{b.id: rej(AP)})
    b = S(G, 'switchCall', ['[[I', 'I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0), t='[I')
    switch(b, ld('n'), [([1], lambda: b.call(RR, [ld('m')])), ([2], lambda: b.astore('t', c(0), c(2)))], lambda: None)
    b.ret_()
    P('i02_call_in_a_switch_arm_nomodel', D(rr, b), **{b.id: acc(['m'], ['m'], refs=['m'], callees=[RR], R=['P0', 'P0[*]'], W=['P0[*]', 'P0[*][*]'])})
    b = S(G, 'switchCallUse', ['[[I', 'I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0), t='[I')
    switch(b, ld('n'), [([1], lambda: b.call(RR, [ld('m')]))], lambda: None)
    b.astore('t', c(0), c(2)); b.ret_()
    P('i03_call_in_a_switch_arm_then_use_nomodel', D(rr, b), **{b.id: rej(AP)})
    b = S(G, 'outlinedCall', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), t='[I')
    outline(b, lambda: b.call(COPY, [ld('t'), ld('t')])); b.ret_()
    P('i04_alias_call_in_an_outline_nomodel', D(copy_(), done(b)), **{b.id: rej(AA)})
    b = S(G, 'blockBreak', ['[[I', 'I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0), t='[I')
    def blk(bid):
        b.if_(gt0('n'), lambda: b.brk(bid)); b.call(RR, [ld('m')])
    block(b, blk); b.astore('t', c(0), c(1)); b.ret_()
    P('i05_call_skipped_by_a_break_still_joins_nomodel', D(rr, b), **{b.id: rej(AP)})
    MK = sid(G, 'mk', ['I'], '[I')
    mk = S(G, 'mk', ['I'], '[I', ['n']); mk.newarr('t', '[I', ld('n')); mk.ret_(ld('t'))
    b = S(G, 'outlinedResult', ['[[I'], 'V', ['m']); outline(b, lambda: (b.call(MK, [c(2)], dst='t', ret='[I'), b.astore('m', c(0), ld('t')))); b.astore('t', c(1), c(4)); b.ret_()
    P('i06_result_in_an_outline_moved_nomodel', D(mk, done(b)), **{b.id: acc(['m'], ['m'], refs=['m'], callees=[MK], R=['P0', 'P0[*]'], W=['P0[*]', 'P0[*][*]'])})

# ================================================================ n. what rests on the lifter (notes of the verdict; the product's lines are pinned)
def lifter_rests():
    # a constructor called on a parameter: L33 says that the receiver is the local of a `new` or `this`, which the checker reads as a fact
    b = S(G, 'reinitBox', [T(BOX)], 'V', ['b']); b.call(BOX_INIT, [ld('b'), c(1), c(2)], dispatch='exact', recv_nn=False); b.ret_()
    P('n01_constructor_on_a_parameter_rests_on_L33_nomodel', D(box_init(), b), **{b.id: acc([], ['b'], refs=['b'], callees=[BOX_INIT], R=[], W=['P0.w', 'P0.x'])})
    # a constructor called on a null local: the text's "the one reference argument that may be Null is the receiver of a constructor"
    b = S(G, 'nullReceiver', [], 'V', []); b.assign('t', null(T(BOX)), t=T(BOX)); b.call(BOX_INIT, [ld('t'), c(1), c(2)], dispatch='exact', recv_nn=False); b.ret_()
    P('n02_constructor_on_null_rests_on_L33_nomodel', D(box_init(), b), **{b.id: rej(NE)})
    # the same on a parameter of a value class: the summary has a write of the parameter, which section 8 calls a defect of the checker,
    # and `entry` stops the run (an internal error, no manifest) rather than write it
    b = S(G, 'reinitPt', [T(PT)], 'I', ['p']); b.call(PT_INIT, [ld('p'), c(1), c(2)], dispatch='exact', recv_nn=False); b.getf('x', 'p', PT, 'x', 'I'); b.ret_(ld('x'))
    P('n03_value_constructor_on_a_parameter_rests_on_L33_nomodel', D(pt_init(), b), **{'DOC': 'CRASH'})

# ================================================================ j. the limit counts every round of a component (section 1, "Limits"; section 5.1)
def nest(name, depth, width, arr):
    """a static method with `depth` nested counting loops around `width` reads; no call. With an array parameter its summary is not empty, so
    its component (itself) has two rounds: the first changes Σ from empty, the second finds no change; both are counted"""
    params = ['[I', 'I'] if arr else ['I', 'I']
    b = S(G, name, params, 'I', ['a', 'n'])
    b.assign('s', c(0))
    def level(k):
        if k == depth:
            for w in range(width):
                if arr:
                    b.aload('v%d' % w, 'a', c(0)); b.assign('s', bi('iadd', ld('s'), ld('v%d' % w)))
                else:
                    b.assign('s', bi('iadd', ld('s'), ld('a')))
            return
        i = 'i%d' % k
        b.assign(i, c(0))
        def body(lid):
            b.if_(cmp_('icmpge', ld(i), ld('n')), lambda: b.brk(lid))
            level(k + 1)
            b.assign(i, bi('iadd', ld(i), c(1)))
        b.loop(body)
    level(0)
    b.ret_(ld('s'))
    return b

def limits():
    # one round: 360,442 judgements (two rounds 720,884: under the limit); 720,890 (two rounds over it); a scalar method: one round, 458,746
    b = nest('nest12', 12, 20, True)
    P('j01_two_rounds_under_the_limit_noproto', D(b), **{b.id: acc(['a'], [], ret='value', refs=['a'], R=['P0', 'P0[*]'], W=[])})
    b = nest('nest13', 13, 20, True)
    P('j02_two_rounds_over_the_limit_noproto', D(b), **{'DOC': 'NOMANIFEST'})
    b = nest('nest14s', 14, 20, False)
    P('j03_one_round_of_a_method_with_no_summary_noproto', D(b), **{b.id: acc([], [], ret='value', R=[], W=[])})

# ================================================================ k. e06 with an open class (added at M4-T16d's review, built last so that no other line moves)
def open_since_leaf():
    # e06's cycle when its member names a class that no leaf rule makes a type: `Node` is open by its cycle (section 3, rule 2), so openB is
    # UNSUPPORTED_TYPE, and openA and callOpen leave S* (section 8, "Callees"): UNKNOWN_EXTERNAL at the call of the member that left
    O1, O2 = sid(G, 'openA', ['[I', 'I'], 'V'), sid(G, 'openB', ['[I', 'I'], 'V')
    o1 = S(G, 'openA', ['[I', 'I'], 'V', ['a', 'n']); o1.if_(cmp_('icmple', ld('n'), c(0)), lambda: o1.ret_()); o1.call(O2, [ld('a'), bi('isub', ld('n'), c(1))]); o1.ret_()
    o2 = S(G, 'openB', ['[I', 'I'], 'V', ['a', 'n']); o2.assign('t', null(T(NODE)), t=T(NODE)); o2.call(O1, [ld('a'), ld('n')]); o2.ret_()
    b = S(G, 'callOpen', ['[I'], 'V', ['a']); b.call(O1, [ld('a'), c(2)]); b.ret_()
    P('e06b_a_cycle_with_an_open_member', D(o1, o2, b), **{O1: rej(UE + ':' + O2), O2: rej(UT + ':' + T(NODE)), b.id: rej(UE + ':' + O1)})

def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    docs2b.reset_lines()
    for group in (independence, effects, results, constructors, summaries, dispatch, descriptors, control, lifter_rests, limits, open_since_leaf):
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

if __name__ == '__main__':
    main()
