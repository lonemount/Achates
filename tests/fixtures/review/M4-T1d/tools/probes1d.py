"""Hand-written IR documents for the review of M4-T1d (the checker for objects, frontend/own), each with the verdict that the
reviewer reads off docs/ownership.md sections 3 to 6 and 8 (docs/reviews/M4-T1d.md). Not product code.

The documents are written with the builder of the M4-T3a prototype (docs/notes/ownership-m4/irdsl.py: valid IR by construction,
the checks of V-NN-1, V-IDX-1 and V-NEW-1 before the statements that need them). A `new` has no constructor call after it: a
call of M4 is M4-T2b's and ends the checker's run (decision "M4-T1d", item 1), so the objects here are built by hand, field by
field, as the module tests of the task do.

Each probe is (name, document, expectations): for each method id a line
    ACCEPT reads=[..] writes=[..] ret=<kind> assumes=[..] hazards=[..] callees=[..] R=[..] W=[..]
    REJECT [CODE, CODE:detail, ..]                      (the set of codes and details; lines are judged by expected/probes.txt)
R and W are the sets of shapes of section 5.1 (`P<k>` and steps, `[*]` and `.f`), which no manifest has; the driver prints them.

usage: python3 probes1d.py <out dir>     writes <out dir>/<probe>.ir.json and <out dir>/expect.txt (`<probe> <id> <line>`)."""
import json, os, sys
sys.dont_write_bytecode = True   # the prototype is read from docs/notes: write nothing there

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.environ.get('ACHATES_ROOT') or os.path.abspath(os.path.join(HERE, '..', '..', '..', '..', '..'))
sys.path.insert(0, os.path.join(ROOT, 'docs', 'notes', 'ownership-m4'))
from irdsl import MB, klass, doc, ld, c, null, bi, alen, cmp_, nullcmp, cdesc  # noqa: E402

# ---------------------------------------------------------------- the classes (section 11, "The examples of M4", and more)
def K(name, fields, kind='final', sup='java.lang.Object'):
    return klass(name, kind, fields, sup)

T = lambda n: cdesc(n)  # noqa: E731
BOX, PT, CELL, WRAP, SEG, HOLD = 'p.Box', 'p.Pt', 'p.Cell', 'p.Wrap', 'p.Seg', 'p.Hold'
BASE, BOXED, NODE = 'p.Base', 'p.Boxed', 'p.Node'
TWO, A1, B1, VB, HVB, EMPTY, REC, RECARR, RECNF, IFACE, ABS, SUB, SUBR = 'p.Two', 'p.A1', 'p.B1', 'p.VB', 'p.HVB', 'p.Empty', 'p.Rec', 'p.RecArr', 'p.RecNF', 'p.Iface', 'p.Abs', 'p.Sub', 'p.SubR'
FLT, STR, ARRCLS, DEEP, CH1, CH2, VAL3, CYC1, CYC2, CYC3, NAR, NF, HOLD2, WRAP2, SEG2, A2, Z2, RECCLS, BIG = (
    'p.Flt', 'p.Str', 'p.ArrCls', 'p.Deep', 'p.Ch1', 'p.Ch2', 'p.Val3', 'p.Cyc1', 'p.Cyc2', 'p.Cyc3', 'p.Nar', 'p.NF', 'p.Hold2', 'p.Wrap2', 'p.Seg2', 'p.A2', 'p.Z2', 'p.RecCls', 'p.Big')
G = 'p.G'
CLASSES = [
    K(BOX, [('x', 'I', False), ('w', '[I', False)]),                       # owned
    K(PT, [('x', 'I', True), ('y', 'I', True)]),                           # value
    K(CELL, [('b', T(BOX), False), ('m', '[[I', False), ('k', 'I', False)]),  # owned
    K(WRAP, [('pt', T(PT), False), ('n', 'I', False)]),                    # owned
    K(SEG, [('a', T(PT), True), ('b', T(PT), True)]),                      # value
    K(HOLD, [('s', T(SEG), False), ('n', 'I', False)]),                    # owned
    K(BASE, [('v', 'I', False)], kind='class'),                            # owned: a leaf class (M4-T16c; open before M4-T16d)
    K(BOXED, [('v', 'Ljava/lang/Integer;', True)]),                        # open: a field of another type
    K(NODE, [('next', T(NODE), False), ('v', 'I', False)]),                # open: a cycle
    K(TWO, [('u', '[I', False), ('v', '[I', False)]),                      # owned: two array fields
    K(A1, [('b', T(B1), False)]), K(B1, [('b', '[I', False)]),             # owned: one field name in two classes
    K(VB, [('b', T(BOX), True)]),                                          # owned: a final field of an owned class is not a value class
    K(HVB, [('v', T(VB), False)]),                                         # owned
    K(EMPTY, []),                                                          # value: no field
    K(REC, [('a', 'I', True), ('b', 'I', True)], sup='java.lang.Record'),  # value: a record
    K(RECARR, [('w', '[I', True)], sup='java.lang.Record'),                # owned: a record with an array component
    K(RECNF, [('a', 'I', False)], sup='java.lang.Record'),                 # owned: a record whose component is not final (hand-written)
    K(IFACE, [], kind='interface'), K(ABS, [], kind='abstract'),           # open
    K(SUB, [], sup=BOX), K(SUBR, [], sup=REC),                             # open: another superclass
    K(FLT, [('f', 'F', False)]), K(STR, [('s', 'Ljava/lang/String;', True)]), K(ARRCLS, [('a', '[' + T(PT), True)]),  # open
    K(DEEP, [('c', T(CH1), True)]), K(CH1, [('d', T(CH2), True)]), K(CH2, [('e', 'F', True)]),  # open through a chain
    K(VAL3, [('q', T(PT), True), ('r', T(SEG), True), ('z', 'J', True)]),  # value through a chain
    K(CYC1, [('c', T(CYC2), True)]), K(CYC2, [('d', T(CYC1), True)]),      # open: a cycle of two
    K(CYC3, [('x', 'I', False), ('c', T(CYC1), False)]),                   # open: a field of an open class
    K(NAR, [('z', 'Z', False), ('b', 'B', False), ('s', 'S', False), ('c', 'C', False), ('i', 'I', False), ('j', 'J', False), ('w8', '[B', False)]),  # owned
    K(NF, [('x', 'I', False)]),                                            # owned: a scalar field that is not final
    K(HOLD2, [('c', T(CELL), False)]),                                     # owned
    K(WRAP2, [('pt', T(PT), False), ('qt', T(PT), False)]),                # owned
    K(SEG2, [('g', T(SEG), True)]),                                        # value
    K(A2, [('b', T(Z2), True)]), K(Z2, [('x', 'I', True)]),                # value (the dependency sorts last)
    K(RECCLS, [('a', 'I', True)], kind='class', sup='java.lang.Record'),   # open: not final
    K(BIG, [('w', '[' * 255 + 'I', False)]),                               # owned: 255 dimensions
]
BY_NAME = {k['name']: k for k in CLASSES}
IAE = 'java.lang.IllegalArgumentException'

# ---------------------------------------------------------------- the document: the records that the methods reach (V-CLS-2)
def names_in(node, out):
    if isinstance(node, dict):
        if node.get('k') in ('field', 'new', 'throw'):
            out.add(node['class'])
        t = node.get('type')
        if isinstance(t, str) and t.startswith('L') and t.endswith(';'):
            out.add(t[1:-1].replace('/', '.'))
        for v in node.values():
            names_in(v, out)
    elif isinstance(node, list):
        for v in node:
            names_in(v, out)

def D(*methods):
    ms = [m.done() if isinstance(m, MB) else m for m in methods]
    named = set()
    for m in ms:
        names_in(m, named)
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
    return doc(ms, [BY_NAME[n] for n in sorted(reached)])

# ---------------------------------------------------------------- builders
def S(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=True, pnames=pnames)

def I(cls, name, params, ret, pnames):
    return MB(cls, name, params, ret, static=False, pnames=pnames)

def narrow_copies(b):
    """V-BOOL-1 (c): the copies of the Z, B, S and C parameters at the start of the body, no line; -> {param: copy local}"""
    out = {}
    for p, t in b.params:
        if t in ('Z', 'B', 'S', 'C'):
            x = b.fresh('I', 'n_')
            b.emit({'k': 'assign', 'local': x, 'value': {'k': 'conv', 'op': {'Z': 'ofBool', 'B': 'ofByte', 'S': 'ofShort', 'C': 'ofChar'}[t], 'arg': ld(p)}}, line=False)
            out[p] = x
    return out

def block(b, body):
    bid = b.ids; b.ids += 1
    st = {'k': 'block', 'id': bid, 'body': []}
    b.body.append(st)
    b.stack.append(st['body']); body(bid); b.stack.pop()
    return st

def switch(b, sel, cases, default):
    st = {'k': 'switch', 'selector': sel, 'cases': [], 'default': [], 'line': b.emit({'k': 'check.newsize', 'length': c(0)})['line']}
    b.body.pop()  # the newsize was only a way to take a line number
    b.body.append(st)
    for keys, fn in cases:
        case = {'keys': [str(k) for k in keys], 'body': []}
        st['cases'].append(case)
        b.stack.append(case['body']); fn(); b.stack.pop()
    b.stack.append(st['default']); default(); b.stack.pop()
    return st

def gt0(x):
    return cmp_('icmpgt', ld(x), c(0))

def eq0(x):
    return cmp_('icmpeq', ld(x), c(0))

def ternary(b, x, t, cond, then_v, else_v):
    """x = cond ? then_v : else_v, with x a reference local of type t"""
    b.local(x, t)
    b.if_(cond, lambda: b.assign(x, then_v, t=t), lambda: b.assign(x, else_v, t=t))

# ---------------------------------------------------------------- the expectations (the reviewer's reading of sections 5 and 8)
BASE_WORDS = ['clinit_ok', 'no_stack_overflow', 'no_oom']

def words(refs=(), narrow=(), cw=False):
    """section 8, `assumes`: nonnull, unshared, disjoint pairs, in_range, clinit_ok, closed_world (item 7: from M4-T16d, the activation
    names a leaf class), then the two words that are always there"""
    refs = list(refs)
    out = ['nonnull(%s)' % r for r in refs] + ['unshared(%s)' % r for r in refs]
    out += ['disjoint(%s, %s)' % (refs[i], refs[j]) for i in range(len(refs)) for j in range(i + 1, len(refs))]
    out += ['in_range(%s)' % n for n in narrow] + BASE_WORDS[:1] + (['closed_world'] if cw else []) + BASE_WORDS[1:]
    return out

def acc(reads=(), writes=(), ret='void', refs=(), narrow=(), hazards=(), callees=(), R=None, W=None, cw=False):
    s = 'ACCEPT reads=[%s] writes=[%s] ret=%s assumes=[%s] hazards=[%s] callees=[%s]' % (
        ', '.join(reads), ', '.join(writes), ret, ', '.join(words(refs, narrow, cw)), ', '.join(hazards), ', '.join(callees))
    if R is not None:
        s += ' R=[%s] W=[%s]' % (', '.join(sorted(R)), ', '.join(sorted(W or ())))
    return s

def rej(*codes):
    return 'REJECT [%s]' % ', '.join(sorted(set(codes)))

NF_, AP, AS, AR, NE, UT = 'NULLABLE_FIELD', 'AMBIGUOUS_PATH', 'ALIAS_STORE', 'ALIAS_RETURN', 'NULL_ELEMENTS', 'UNSUPPORTED_TYPE'
PROBES = []

def P(name, document, **expect):
    """expect: method id -> line; a key `m_<n>` stands for the id of the n-th method of the document in the order given"""
    ids = [m['id'] for m in document['methods']]
    out = {}
    for k, v in expect.items():
        out[ids[int(k[2:])] if k.startswith('m_') else k] = v
    PROBES.append((name, document, out))

def newint(b, x, n):
    b.newarr(x, '[I', n)

def box_ctor(name, params, pnames):
    return I(BOX, '<init>', params, 'V', pnames)

# ================================================================ 1. constructors: definite assignment (section 4)
def constructors():
    b = box_ctor('c01', ['I'], ['n']); b.putf('this', BOX, 'x', ld('n')); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c01_ctor_assigns_every_field', D(b), m_0=acc(ret='fresh', R=[], W=['P0.x', 'P0.w']))

    b = box_ctor('c02', ['I'], ['n']); b.putf('this', BOX, 'x', ld('n')); b.ret_()
    P('c02_ctor_leaves_w_unset', D(b), m_0=rej(NF_))

    b = box_ctor('c03', ['I'], ['n']); b.getf('t', 'this', BOX, 'w', '[I'); newint(b, 'u', ld('n')); b.putf('this', BOX, 'w', ld('u')); b.ret_()
    P('c03_ctor_reads_w_before_assigned', D(b), m_0=rej(NF_))

    b = box_ctor('c04', ['I'], ['n']); b.assign('u', ld('this'), t=T(BOX)); newint(b, 't', ld('n')); b.putf('u', BOX, 'w', ld('t')); b.ret_()
    P('c04_ctor_assigns_through_copy_of_this', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))

    b = box_ctor('c05', ['I'], ['n']); b.assign('u', ld('this'), t=T(BOX)); b.getf('t', 'u', BOX, 'w', '[I'); newint(b, 'v', ld('n')); b.putf('this', BOX, 'w', ld('v')); b.ret_()
    P('c05_ctor_reads_w_through_copy_of_this', D(b), m_0=rej(NF_))

    b = box_ctor('c06', [T(BOX), 'I'], ['o', 'n']); b.assign('this', ld('o')); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c06_ctor_rebinds_this_then_stores_into_other', D(b), m_0=rej(NF_))

    b = box_ctor('c07', [T(BOX), 'I'], ['o', 'n']); b.assign('u', ld('this'), t=T(BOX)); b.assign('this', ld('o')); newint(b, 't', ld('n')); b.putf('u', BOX, 'w', ld('t')); b.ret_()
    P('c07_copy_of_this_survives_rebinding', D(b), m_0=acc(ret='fresh', refs=['o'], R=[], W=['P0.w']))

    b = box_ctor('c08', ['I'], ['n']); b.if_(gt0('n'), lambda: (newint(b, 't', ld('n')), b.putf('this', BOX, 'w', ld('t')))); b.ret_()
    P('c08_one_arm_assigns', D(b), m_0=rej(NF_))

    b = box_ctor('c09', ['I'], ['n'])
    b.if_(gt0('n'), lambda: (newint(b, 't', ld('n')), b.putf('this', BOX, 'w', ld('t'))), lambda: (newint(b, 'u', c(1)), b.putf('this', BOX, 'w', ld('u')))); b.ret_()
    P('c09_both_arms_assign', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))

    b = box_ctor('c10', ['I'], ['n'])
    def body(lid):
        b.if_(eq0('n'), lambda: b.brk(lid)); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.assign('n', bi('isub', ld('n'), c(1)))
    b.loop(body); b.ret_()
    P('c10_loop_may_run_zero_times', D(b), m_0=rej(NF_))

    b = box_ctor('c11', ['I'], ['n'])
    def body(lid):
        newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.if_(eq0('n'), lambda: b.brk(lid)); b.assign('n', bi('isub', ld('n'), c(1)))
    b.loop(body); b.ret_()
    P('c11_loop_assigns_before_every_break', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))

    b = box_ctor('c12', ['I'], ['n']); b.if_(eq0('n'), lambda: b.throw(IAE), lambda: (newint(b, 't', ld('n')), b.putf('this', BOX, 'w', ld('t')))); b.ret_()
    P('c12_throw_on_the_other_arm', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))

    b = box_ctor('c13', ['I'], ['n']); b.if_(eq0('n'), lambda: b.ret_()); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c13_early_return', D(b), m_0=rej(NF_))

    b = I(WRAP, '<init>', [T(PT)], 'V', ['p']); b.putf('this', WRAP, 'pt', ld('p')); b.putf('this', WRAP, 'n', c(1)); b.ret_()
    P('c14_value_field_assigned_by_a_copy', D(b), m_0=acc(ret='fresh', refs=['p'], R=[], W=['P0.pt', 'P0.n']))

    b = I(WRAP, '<init>', ['I'], 'V', ['n']); b.putf('this', WRAP, 'n', ld('n')); b.ret_()
    P('c15_value_field_left_unset', D(b), m_0=rej(NF_))

    b = box_ctor('c16', ['[I'], ['a']); b.putf('this', BOX, 'w', ld('a')); b.ret_()
    P('c16_parameter_array_into_field', D(b), m_0=rej(AS))

    b = box_ctor('c17', ['I', 'I'], ['n', 'c']); b.assign('t', null('[I'), t='[I'); b.if_(gt0('c'), lambda: newint(b, 't', ld('n'))); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c17_maybe_null_into_field', D(b), m_0=rej(NF_))

    b = box_ctor('c18', ['I'], ['n']); b.putf('this', BOX, 'w', null('[I')); b.ret_()
    P('c18_null_into_field', D(b), m_0=rej(NF_))

    b = box_ctor('c19', ['I'], ['n']); b.throw(IAE)
    P('c19_ctor_that_always_throws', D(b), m_0=acc(ret='fresh', R=[], W=[]))

    b = box_ctor('c20', ['I'], ['n'])
    def body(bid):
        b.if_(eq0('n'), lambda: (newint(b, 't', c(1)), b.putf('this', BOX, 'w', ld('t')), b.brk(bid))); newint(b, 'u', c(2)); b.putf('this', BOX, 'w', ld('u'))
    block(b, body); b.ret_()
    P('c20_block_and_break_both_assign', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))

    b = box_ctor('c21', ['I'], ['n'])
    switch(b, ld('n'), [([0], lambda: (newint(b, 't', c(1)), b.putf('this', BOX, 'w', ld('t'))))], lambda: (newint(b, 'u', c(2)), b.putf('this', BOX, 'w', ld('u')))); b.ret_()
    P('c21a_switch_every_arm_assigns', D(b), m_0=acc(ret='fresh', R=[], W=['P0.w']))
    b = box_ctor('c21', ['I'], ['n'])
    switch(b, ld('n'), [([0], lambda: (newint(b, 't', c(1)), b.putf('this', BOX, 'w', ld('t'))))], lambda: None); b.ret_()
    P('c21b_switch_default_does_not', D(b), m_0=rej(NF_))

    tw = S(G, 'twice', ['I'], 'I', ['n']); tw.assign('r', bi('iadd', ld('n'), ld('n'))); tw.ret_(ld('r'))
    b = box_ctor('c22', ['I'], ['n']); b.call(G + '#twice(I)I', [ld('n')], dst='k', ret='I'); b.putf('this', BOX, 'x', ld('k')); newint(b, 't', c(1)); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c22_m3_call_in_ctor', D(b, tw), m_0=acc(ret='fresh', callees=[G + '#twice(I)I'], R=[], W=['P0.x', 'P0.w']), m_1=acc(ret='value', R=[], W=[]))

    b = I(CELL, '<init>', ['I'], 'V', ['n']); b.new('t', BOX); b.putf('this', CELL, 'b', ld('t')); b.newarr2('m', '[[I', ld('n'), ld('n')); b.putf('this', CELL, 'm', ld('m')); b.ret_()
    P('c23_incomplete_fresh_object_moved_rests_on_L31', D(b), m_0=acc(ret='fresh', R=[], W=['P0.b', 'P0.m']))

    # c23, c24: a fresh object whose constructor never ran is moved into a field, and its field is read: the text's rule 1 is about the receiver only, and L31 (the lifter,
    # backed by the verifier's uninitialized types) says that nothing uses a `new` before its constructor's call. Pinned as what the text says.
    b = I(CELL, '<init>', ['I'], 'V', ['n']); b.new('t', BOX); b.getf('u', 't', BOX, 'w', '[I'); b.putf('this', CELL, 'b', ld('t')); b.newarr2('m', '[[I', ld('n'), ld('n')); b.putf('this', CELL, 'm', ld('m')); b.ret_()
    P('c24_unset_field_of_a_fresh_object_read_rests_on_L31', D(b), m_0=acc(ret='fresh', R=[], W=['P0.b', 'P0.m']))

    b = box_ctor('c25', ['I'], ['n']); b.putf('this', BOX, 'x', ld('n')); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.getf('u', 'this', BOX, 'w', '[I'); b.astore('u', c(0), c(1)); b.ret_()
    P('c25_receiver_reads_and_writes_are_in_no_list', D(b), m_0=acc(ret='fresh', R=['P0.w'], W=['P0.x', 'P0.w', 'P0.w[*]']))

    b = I(PT, '<init>', ['Z', 'C'], 'V', ['f', 'h']); cp = narrow_copies(b); b.putf('this', PT, 'x', ld(cp['f'])); b.putf('this', PT, 'y', ld(cp['h'])); b.ret_()
    P('c26_ctor_with_narrow_parameters', D(b), m_0=acc(ret='fresh', narrow=['f', 'h'], R=[], W=['P0.x', 'P0.y']))

    b = box_ctor('c27', ['I'], ['n']); b.assign('this', null(T(BOX))); b.ret_()
    P('c27_this_assigned_null', D(b), m_0=rej(NF_))

    b = box_ctor('c28', ['I'], ['n']); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.getf('u', 'this', BOX, 'w', '[I'); newint(b, 'v', c(2)); b.putf('this', BOX, 'w', ld('v')); b.putf('this', BOX, 'w', ld('u')); b.ret_()
    P('c28_stale_value_into_field_of_this', D(b), m_0=rej(AP))

    b = box_ctor('c29', ['I'], ['n']); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('c29_moved_array_stored_again', D(b), m_0=rej(AS))

    bad = S(G, 'bad', ['I'], 'I', ['n']); bad.assign('t', null('[I'), t='[I'); bad.if_(gt0('n'), lambda: newint(bad, 't', ld('n'))); bad.aload('r', 't', c(0)); bad.ret_(ld('r'))
    b = box_ctor('c30', ['I'], ['n']); b.call(G + '#bad(I)I', [ld('n')], dst='k', ret='I'); newint(b, 't', ld('k')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    # M6-T1e reviewer step (docs/ownership.md as M6-T1a's text gives it, section 4): bad's check.nonnull before the read refines t, M((A(s))), so
    # bad is accepted and its caller with it (the probe keeps its name: the callee was rejected under the M4 text)
    P('c30_m3_call_of_a_rejected_callee', D(b, bad), m_0=acc(ret='fresh', callees=[G + '#bad(I)I'], R=[], W=['P0.w']), m_1=acc(ret='value', R=[], W=[]))

    b = box_ctor('c31', ['I', 'I'], ['n', 'k']); b.if_(gt0('k'), lambda: b.assign('this', null(T(BOX)))); b.getf('t', 'this', BOX, 'w', '[I'); newint(b, 'u', c(1)); b.putf('this', BOX, 'w', ld('u')); b.ret_()
    P('c31_maybe_null_this_read_and_written', D(b), m_0=rej(NF_))  # M6-T1e reviewer step: the getfield's check refines this, M((P(0))) (section 4); the read before w is assigned stays rule 1, and the store then joins DA

    b = box_ctor('c32', ['I'], ['n'])
    def body(lid):
        b.if_(eq0('n'), lambda: b.brk(lid)); b.if_(cmp_('icmpeq', ld('n'), c(1)), lambda: (b.assign('n', c(0)), b.cont(lid))); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.assign('n', bi('isub', ld('n'), c(1)))
    b.loop(body); b.ret_()
    P('c32_continue_skips_the_store', D(b), m_0=rej(NF_))

    # an outline (3.5): the store into this.w in the body of outline 0, run in place
    b = box_ctor('c33', ['I'], ['n']); b.emit({'k': 'outlined', 'outline': 0}, line=False); b.ret_(); m = b.done()
    o = MB(BOX, '<init>', ['I'], 'V', static=False, pnames=['n']); o.locals = {}; newint(o, 't', ld('n')); o.putf('this', BOX, 'w', ld('t'))
    m['outlines'] = [{'id': 0, 'body': o.stack[0]}]; m['locals'] = [{'name': 't', 'type': '[I'}]
    P('c33_store_inside_an_outline', D(m), m_0=acc(ret='fresh', R=[], W=['P0.w']))
    b = box_ctor('c33', ['I'], ['n']); b.emit({'k': 'outlined', 'outline': 0}, line=False); newint(b, 'u', ld('n')); b.putf('this', BOX, 'w', ld('u')); b.ret_(); m = b.done()
    o = MB(BOX, '<init>', ['I'], 'V', static=False, pnames=['n']); o.locals = {}; o.getf('t', 'this', BOX, 'w', '[I')
    m['outlines'] = [{'id': 0, 'body': o.stack[0]}]; m['locals'] = [{'name': 'u', 'type': '[I'}, {'name': 't', 'type': '[I'}]
    P('c34_read_inside_an_outline_before_the_store', D(m), m_0=rej(NF_))

# ================================================================ 2. the receiver of a value class (rules 2, 4, 5)
def pt_ctor(params, pnames):
    return I(PT, '<init>', params, 'V', pnames)

def value_receiver():
    b = pt_ctor(['I', T(WRAP), 'J'], ['x', 'w', 'z']); b.putf('this', PT, 'x', ld('x')); b.putf('this', PT, 'y', c(1)); b.putf('w', WRAP, 'pt', ld('this')); b.ret_()
    P('v01_leave_after_fields', D(b), m_0=acc(ret='fresh', writes=['w'], refs=['w'], R=[], W=['P0.x', 'P0.y', 'P2.pt']))

    b = pt_ctor(['I', T(WRAP)], ['x', 'w']); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'x', ld('x')); b.putf('this', PT, 'y', c(1)); b.ret_()
    P('v02_leave_first', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP), 'I'], ['x', 'w', 'z']); b.putf('this', PT, 'x', ld('x')); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'y', c(1)); b.ret_()
    P('v03_leave_between_fields', D(b), m_0=rej(NF_))

    b = pt_ctor([T(PT)], ['o']); b.putf('o', PT, 'x', c(7)); b.putf('this', PT, 'x', c(0)); b.putf('this', PT, 'y', c(0)); b.ret_()
    P('v04_other_instance_written', D(b), m_0=rej(NF_))

    b = I(PT, 'setX', ['I'], 'V', ['v']); b.putf('this', PT, 'x', ld('v')); b.ret_()
    P('v05_instance_method_writes_value_field', D(b), m_0=rej(NF_))

    b = S(G, 'makeWrite', [], 'V', []); b.new('t', PT); b.putf('t', PT, 'x', c(1)); b.ret_()
    P('v06_static_writes_fresh_value_object', D(b), m_0=rej(NF_))

    b = pt_ctor(['I'], ['v']); b.new('q', PT); b.putf('q', PT, 'x', c(1)); b.putf('this', PT, 'x', ld('v')); b.putf('this', PT, 'y', ld('v')); b.ret_()
    P('v07_ctor_writes_object_it_made', D(b), m_0=rej(NF_))

    b = I(SEG, '<init>', [T(PT)], 'V', ['a']); b.putf('this', SEG, 'a', ld('a')); b.getf('t', 'this', SEG, 'a', T(PT)); b.putf('t', PT, 'x', c(5)); b.putf('this', SEG, 'b', ld('a')); b.ret_()
    P('v08_part_of_receiver_written', D(b), m_0=rej(NF_))

    b = I(SEG, '<init>', [T(PT), T(PT), T(HOLD), 'J'], 'V', ['a', 'b', 'h', 'z']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.putf('h', HOLD, 's', ld('this')); b.ret_()
    P('v09_seg_leaves_after_both', D(b), m_0=acc(ret='fresh', writes=['h'], refs=['a', 'b', 'h'], R=[], W=['P0.a', 'P0.b', 'P3.s']))

    b = I(SEG, '<init>', [T(PT), T(PT), T(HOLD)], 'V', ['a', 'b', 'h']); b.putf('this', SEG, 'a', ld('a')); b.putf('h', HOLD, 's', ld('this')); b.putf('this', SEG, 'b', ld('b')); b.ret_()
    P('v10_seg_leaves_between', D(b), m_0=rej(NF_))

    b = I(SEG, '<init>', [T(PT), T(HOLD)], 'V', ['a', 'h']); b.putf('h', HOLD, 's', ld('this')); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('a')); b.ret_()
    P('v11_seg_leaves_first', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP), 'I'], ['v', 'w', 'c']); b.if_(gt0('c'), lambda: b.putf('w', WRAP, 'pt', ld('this'))); b.putf('this', PT, 'y', ld('v')); b.putf('this', PT, 'x', ld('v')); b.ret_()
    P('v12_leave_on_one_arm_then_write', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP), 'I'], ['v', 'w', 'c']); b.putf('this', PT, 'x', ld('v')); b.if_(gt0('c'), lambda: b.putf('w', WRAP, 'pt', ld('this'))); b.ret_()
    P('v13_leave_on_one_arm_after_write', D(b), m_0=acc(ret='fresh', writes=['w'], refs=['w'], R=[], W=['P0.x', 'P2.pt']))

    b = pt_ctor(['I', T(WRAP)], ['n', 'w'])
    def body(lid):
        b.putf('this', PT, 'x', ld('n')); b.putf('w', WRAP, 'pt', ld('this')); b.if_(eq0('n'), lambda: b.brk(lid)); b.assign('n', bi('isub', ld('n'), c(1)))
    b.loop(body); b.ret_()
    P('v14_leave_in_loop_body_write_at_its_top', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP)], ['n', 'w'])
    def body(lid):
        b.if_(eq0('n'), lambda: b.brk(lid)); b.putf('this', PT, 'x', ld('n')); b.assign('n', bi('isub', ld('n'), c(1)))
    b.loop(body); b.putf('w', WRAP, 'pt', ld('this')); b.ret_()
    P('v15_writes_in_loop_leave_after', D(b), m_0=acc(ret='fresh', writes=['w'], refs=['w'], R=[], W=['P0.x', 'P2.pt']))

    b = pt_ctor(['I', T(WRAP)], ['v', 'w']); b.assign('u', ld('this'), t=T(PT)); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('u')); b.putf('this', PT, 'y', ld('v')); b.ret_()
    P('v16_leave_through_copy_of_this', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP)], ['v', 'w']); b.assign('u', ld('this'), t=T(PT)); b.putf('w', WRAP, 'pt', ld('this')); b.putf('u', PT, 'y', ld('v')); b.ret_()
    P('v17_write_through_copy_after_leave', D(b), m_0=rej(NF_))

    b = pt_ctor([T(PT), 'I'], ['o', 'v']); b.assign('this', ld('o')); b.putf('this', PT, 'x', ld('v')); b.ret_()
    P('v18_this_rebound_to_parameter', D(b), m_0=rej(NF_))

    b = pt_ctor(['I'], ['v']); b.putf('this', PT, 'x', ld('v')); b.new('w', WRAP); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'y', ld('v')); b.ret_()
    P('v19a_leave_into_fresh_object_then_write', D(b), m_0=rej(NF_))
    b = pt_ctor(['I'], ['v']); b.putf('this', PT, 'x', ld('v')); b.putf('this', PT, 'y', ld('v')); b.new('w', WRAP); b.putf('w', WRAP, 'pt', ld('this')); b.ret_()
    P('v19b_leave_into_fresh_object_last', D(b), m_0=acc(ret='fresh', R=[], W=['P0.x', 'P0.y']))

    b = I(SEG, '<init>', [T(PT), T(PT)], 'V', ['a', 'b']); b.new('h', HOLD); b.putf('h', HOLD, 's', ld('this')); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.ret_()
    P('v20_leave_into_fresh_before_fields', D(b), m_0=rej(NF_))

    b = I(VB, '<init>', [T(BOX)], 'V', ['o']); b.putf('this', VB, 'b', ld('o')); b.ret_()
    P('v21a_vb_is_owned_parameter_into_field', D(b), m_0=rej(AS))
    b = I(VB, '<init>', [T(HVB)], 'V', ['h']); b.new('t', BOX); newint(b, 'a', c(1)); b.putf('t', BOX, 'w', ld('a')); b.putf('this', VB, 'b', ld('t')); b.putf('h', HVB, 'v', ld('this')); b.ret_()
    P('v21b_vb_is_owned_this_into_field', D(b), m_0=rej(AS))

    b = pt_ctor([T(PT), T(PT), 'I'], ['p', 'q', 'k']); ternary(b, 't', T(PT), gt0('k'), ld('p'), ld('q')); b.putf('t', PT, 'x', c(1)); b.putf('this', PT, 'x', c(0)); b.putf('this', PT, 'y', c(0)); b.ret_()
    P('v22_rule4_needs_a_usable_base', D(b), m_0=rej(AP))

    b = pt_ctor([T(PT), 'I'], ['p', 'k']); ternary(b, 't', T(PT), gt0('k'), ld('p'), null(T(PT))); b.putf('t', PT, 'x', c(1)); b.putf('this', PT, 'x', c(0)); b.putf('this', PT, 'y', c(0)); b.ret_()
    P('v23_maybe_null_base_of_value_store', D(b), m_0=rej(NF_))   # M6-T1e reviewer step: the check refines t, M((P(1))) (section 4); rule 4 then refuses the write to another instance

    b = I(PT, 'sum', [], 'I', []); b.getf('x', 'this', PT, 'x', 'I'); b.getf('y', 'this', PT, 'y', 'I'); b.assign('r', bi('iadd', ld('x'), ld('y'))); b.ret_(ld('r'))
    P('v24_value_instance_method_reads', D(b), m_0=acc(reads=['this'], ret='value', refs=['this'], R=['P0.x', 'P0.y'], W=[]))

    b = I(PT, 'self', [], T(PT), []); b.ret_(ld('this'))
    P('v25_value_self_returned', D(b), m_0=acc(ret='value', refs=['this'], R=[], W=[]))

    b = I(WRAP, 'set', [T(PT)], 'V', ['p']); b.putf('this', WRAP, 'pt', ld('p')); b.ret_()
    P('v26_wrap_set', D(b), m_0=acc(writes=['this'], refs=['this', 'p'], R=[], W=['P0.pt']))

    b = S(G, 'setPtTwice', [T(WRAP), T(WRAP), T(PT)], 'V', ['w', 'v', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.putf('v', WRAP, 'pt', ld('p')); b.ret_()
    P('v27_value_stored_twice', D(b), m_0=acc(writes=['w', 'v'], refs=['w', 'v', 'p'], R=[], W=['P0.pt', 'P1.pt']))

    b = S(G, 'valueField', [T(WRAP)], 'I', ['w']); b.getf('t', 'w', WRAP, 'pt', T(PT)); b.getf('x', 't', PT, 'x', 'I'); b.ret_(ld('x'))
    P('v28_value_field_read', D(b), m_0=acc(reads=['w'], ret='value', refs=['w'], R=['P0.pt', 'P0.pt.x'], W=[]))

    b = I(SEG, '<init>', [T(PT), T(PT), T(SEG2)], 'V', ['a', 'b', 's']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.putf('s', SEG2, 'g', ld('this')); b.ret_()
    P('v29_store_into_field_of_another_value_class', D(b), m_0=rej(NF_))

    b = pt_ctor(['I'], ['v']); b.new('w', WRAP); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'x', ld('v')); b.ret_()
    P('v30_scalar_only_value_class_leave_then_write', D(b), m_0=rej(NF_))

    b = pt_ctor(['I', T(WRAP)], ['v', 'w']); b.putf('this', PT, 'x', ld('v')); b.putf('this', PT, 'y', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.getf('k', 'this', PT, 'x', 'I'); b.ret_()
    P('v32_read_after_leave', D(b), m_0=acc(ret='fresh', writes=['w'], refs=['w'], R=['P0.x'], W=['P0.x', 'P0.y', 'P2.pt']))

    b = pt_ctor(['I', T(WRAP)], ['v', 'w']); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.putf('w', WRAP, 'pt', ld('this')); b.ret_()
    P('v33_two_leaves_no_write', D(b), m_0=acc(ret='fresh', writes=['w'], refs=['w'], R=[], W=['P0.x', 'P2.pt']))

    b = pt_ctor(['I', T(WRAP)], ['v', 'w']); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.getf('t', 'w', WRAP, 'pt', T(PT)); b.putf('t', PT, 'y', ld('v')); b.ret_()
    P('v34_write_through_the_copy_in_the_holder', D(b), m_0=rej(NF_))

    b = S(G, 'f', [T(PT)], 'V', ['p']); b.putf('p', PT, 'x', c(1)); b.ret_()
    P('v35_value_parameter_written_in_static', D(b), m_0=rej(NF_))

    b = I(SEG, '<init>', [T(PT), T(HOLD), 'I'], 'V', ['a', 'h', 'k'])
    def body(lid):
        b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('a')); b.putf('h', HOLD, 's', ld('this')); b.if_(eq0('k'), lambda: b.brk(lid)); b.assign('k', bi('isub', ld('k'), c(1)))
    b.loop(body); b.ret_()
    P('v36_seg_leave_in_loop_rule5_next_pass', D(b), m_0=rej(NF_))

    b = I(SEG, '<init>', [T(PT)], 'V', ['a']); b.getf('t', 'this', SEG, 'a', T(PT)); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('a')); b.ret_()
    P('v37_value_field_of_receiver_read_before_assigned', D(b), m_0=rej(NF_))
    b = I(SEG, '<init>', ['I'], 'V', ['v']); b.new('t', PT); b.putf('this', SEG, 'a', ld('t')); b.putf('this', SEG, 'b', ld('t')); b.ret_()
    P('v38_fresh_value_object_copied_into_two_fields', D(b), m_0=acc(ret='fresh', R=[], W=['P0.a', 'P0.b']))
    b = S(G, 'f', [T(WRAP)], 'V', ['w']); b.new('t', PT); b.putf('w', WRAP, 'pt', ld('t')); b.putf('t', PT, 'x', c(1)); b.ret_()
    P('v39_fresh_value_object_written_after_its_copy', D(b), m_0=rej(NF_))

# ================================================================ 3. paths through fields
def paths():
    b = S(G, 'staleField', [T(BOX)], 'V', ['b']); b.getf('t', 'b', BOX, 'w', '[I'); newint(b, 'u', c(2)); b.putf('b', BOX, 'w', ld('u')); b.astore('t', c(0), c(1)); b.ret_()
    P('p01_store_into_field_ends_path_through_it', D(b), m_0=rej(AP))

    b = S(G, 'otherField', [T(TWO)], 'V', ['o']); b.getf('t', 'o', TWO, 'u', '[I'); newint(b, 'r', c(2)); b.putf('o', TWO, 'v', ld('r')); b.astore('t', c(0), c(1)); b.ret_()
    P('p02_store_into_other_field_keeps_path', D(b), m_0=acc(reads=['o'], writes=['o'], refs=['o'], R=['P0.u'], W=['P0.v', 'P0.u[*]']))

    b = S(G, 'ambig', [T(BOX), T(BOX), 'I'], 'V', ['a', 'b', 'k']); b.local('t', '[I')
    b.if_(gt0('k'), lambda: b.getf('t', 'a', BOX, 'w', '[I'), lambda: b.getf('t', 'b', BOX, 'w', '[I')); b.astore('t', c(0), c(1)); b.ret_()
    P('p03_two_fields_of_two_parameters_meet', D(b), m_0=rej(AP))

    b = S(G, 'same', [T(BOX), 'I'], 'V', ['a', 'k']); b.local('t', '[I')
    b.if_(gt0('k'), lambda: b.getf('t', 'a', BOX, 'w', '[I'), lambda: b.getf('t', 'a', BOX, 'w', '[I')); b.astore('t', c(0), c(1)); b.ret_()
    P('p04_same_field_of_same_object_meets', D(b), m_0=acc(reads=['a'], writes=['a'], refs=['a'], R=['P0.w'], W=['P0.w[*]']))

    b = S(G, 'copyKills', [T(WRAP), T(PT)], 'I', ['w', 'p']); b.getf('t', 'w', WRAP, 'pt', T(PT)); b.putf('w', WRAP, 'pt', ld('p')); b.getf('x', 't', PT, 'x', 'I'); b.ret_(ld('x'))
    P('p05_copy_into_value_slot_ends_path_through_it', D(b), m_0=rej(AP))

    b = S(G, 'copyKeeps', [T(WRAP2), T(PT)], 'I', ['w', 'p']); b.getf('t', 'w', WRAP2, 'pt', T(PT)); b.putf('w', WRAP2, 'qt', ld('p')); b.getf('x', 't', PT, 'x', 'I'); b.ret_(ld('x'))
    P('p06_copy_into_other_value_slot_keeps_path', D(b), m_0=acc(reads=['w'], writes=['w'], ret='value', refs=['w', 'p'], R=['P0.pt', 'P0.pt.x'], W=['P0.qt']))

    b = S(G, 'sameName', [T(A1)], 'V', ['a']); b.getf('t', 'a', A1, 'b', T(B1)); b.getf('u', 't', B1, 'b', '[I'); newint(b, 'r', c(1)); b.putf('t', B1, 'b', ld('r')); b.astore('u', c(0), c(1)); b.ret_()
    P('p07a_same_field_name_in_two_classes_inner_store', D(b), m_0=rej(AP))
    b = S(G, 'sameName2', [T(A1)], 'V', ['a']); b.getf('t', 'a', A1, 'b', T(B1)); b.getf('u', 't', B1, 'b', '[I'); b.new('s', B1); newint(b, 'r', c(1)); b.putf('s', B1, 'b', ld('r')); b.putf('a', A1, 'b', ld('s')); b.astore('r', c(0), c(1)); b.ret_()
    P('p07b_outer_store_then_write_through_moved', D(b), m_0=acc(reads=['a'], writes=['a'], refs=['a'], R=['P0.b', 'P0.b.b'], W=['P0.b', 'P0.b.b[*]']))
    b = S(G, 'sameName3', [T(A1)], 'V', ['a']); b.getf('t', 'a', A1, 'b', T(B1)); b.getf('u', 't', B1, 'b', '[I'); b.new('s', B1); newint(b, 'r', c(1)); b.putf('s', B1, 'b', ld('r')); b.putf('a', A1, 'b', ld('s')); b.astore('u', c(0), c(1)); b.ret_()
    P('p07c_outer_store_then_old_inner_path_used', D(b), m_0=rej(AP))

    b = S(G, 'rows', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r0', 't', c(0)); newint(b, 'n', c(1)); b.astore('t', c(1), ld('n')); b.astore('r0', c(0), c(1)); b.ret_()
    P('p08a_other_row_of_field_array', D(b), m_0=acc(reads=['c'], writes=['c'], refs=['c'], R=['P0.m', 'P0.m[*]'], W=['P0.m[*]', 'P0.m[*][*]']))
    b = S(G, 'rows2', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r0', 't', c(0)); newint(b, 'n', c(1)); b.astore('t', c(0), ld('n')); b.astore('r0', c(0), c(1)); b.ret_()
    P('p08b_same_row_of_field_array', D(b), m_0=rej(AP))
    b = S(G, 'rows3', [T(CELL), 'I'], 'V', ['c', 'i']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r0', 't', c(0)); newint(b, 'n', c(1)); b.astore('t', ld('i'), ld('n')); b.astore('r0', c(0), c(1)); b.ret_()
    P('p08c_variable_row_may_equal', D(b), m_0=rej(AP))

    b = S(G, 'baseLocal', [T(CELL), T(CELL)], 'V', ['c', 'd']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.assign('c', ld('d')); b.putf('t', BOX, 'x', c(1)); b.ret_()
    P('p09_assignment_to_base_local_keeps_field_path', D(b), m_0=acc(reads=['c'], writes=['c'], refs=['c', 'd'], R=['P0.b'], W=['P0.b.x']))

    b = S(G, 'idx', [T(CELL), 'I'], 'V', ['c', 'i']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r', 't', ld('i')); b.assign('i', bi('iadd', ld('i'), c(1))); b.astore('r', c(0), c(1)); b.ret_()
    P('p10_index_local_assigned', D(b), m_0=rej(AP))

    b = S(G, 'moveWrite', [T(CELL), 'I'], 'V', ['c', 'n']); b.new('t', BOX); newint(b, 'a', ld('n')); b.putf('t', BOX, 'w', ld('a')); b.putf('c', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(9)); b.ret_()
    P('p11_moved_object_written_through_local', D(b), m_0=acc(writes=['c'], refs=['c'], R=[], W=['P0.b', 'P0.b.x']))

    b = S(G, 'moveTwice', [T(CELL), T(CELL)], 'V', ['c', 'd']); b.new('t', BOX); newint(b, 'a', c(1)); b.putf('t', BOX, 'w', ld('a')); b.putf('c', CELL, 'b', ld('t')); b.putf('d', CELL, 'b', ld('t')); b.ret_()
    P('p12_object_moved_twice', D(b), m_0=rej(AS))

    b = S(G, 'chain', [T(HOLD2)], T(BOX), ['h']); b.new('t', CELL); b.new('x', BOX); newint(b, 'a', c(1)); b.putf('x', BOX, 'w', ld('a')); b.putf('t', CELL, 'b', ld('x')); b.newarr2('m', '[[I', c(1), c(1)); b.putf('t', CELL, 'm', ld('m')); b.putf('h', HOLD2, 'c', ld('t')); b.ret_(ld('x'))
    P('p13_part_of_moved_chain_returned', D(b), m_0=rej(AR))

    b = S(G, 'partRet', [], T(BOX), []); b.new('t', CELL); b.new('x', BOX); newint(b, 'a', c(1)); b.putf('x', BOX, 'w', ld('a')); b.putf('t', CELL, 'b', ld('x')); b.ret_(ld('x'))
    P('p14_part_of_unmoved_fresh_returned', D(b), m_0=acc(ret='fresh', R=[], W=[]))

    b = S(G, 'partStore', [T(TWO)], 'V', ['o']); b.new('t', BOX); newint(b, 'a', c(2)); b.putf('t', BOX, 'w', ld('a')); b.getf('u', 't', BOX, 'w', '[I'); b.putf('o', TWO, 'u', ld('u')); b.ret_()
    P('p15_part_of_fresh_object_stored', D(b), m_0=rej(AS))

    b = S(G, 'follow', [T(CELL)], 'V', ['c']); b.new('t', BOX); newint(b, 'r', c(1)); b.putf('t', BOX, 'w', ld('r')); b.putf('c', CELL, 'b', ld('t')); b.astore('r', c(0), c(1)); b.ret_()
    P('p16_array_inside_moved_object_follows', D(b), m_0=acc(reads=['c'], writes=['c'], refs=['c'], R=['P0.b.w'], W=['P0.b', 'P0.b.w[*]']))

    b = S(G, 'deeper', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.getf('u', 't', BOX, 'w', '[I'); b.new('s', BOX); newint(b, 'a', c(1)); b.putf('s', BOX, 'w', ld('a')); b.putf('c', CELL, 'b', ld('s')); b.astore('u', c(0), c(1)); b.ret_()
    P('p17_replacement_above_a_deeper_path', D(b), m_0=rej(AP))

    b = I(BOX, 'get', ['I'], 'I', ['i']); b.getf('t', 'this', BOX, 'w', '[I'); b.aload('r', 't', ld('i')); b.ret_(ld('r'))
    P('p18a_get', D(b), m_0=acc(reads=['this'], ret='value', refs=['this'], R=['P0.w', 'P0.w[*]'], W=[]))
    b = I(BOX, 'resetW', ['I'], 'V', ['n']); newint(b, 't', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('p18b_resetW', D(b), m_0=acc(writes=['this'], refs=['this'], R=[], W=['P0.w']))
    b = I(BOX, 'resetWrite', [], 'V', []); newint(b, 't', c(4)); b.putf('this', BOX, 'w', ld('t')); b.astore('t', c(0), c(1)); b.ret_()
    P('p18c_resetWrite', D(b), m_0=acc(reads=['this'], writes=['this'], refs=['this'], R=['P0.w'], W=['P0.w', 'P0.w[*]']))

    b = S(G, 'nested', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.putf('t', BOX, 'x', c(5)); b.ret_()
    P('p19_nested', D(b), m_0=acc(reads=['c'], writes=['c'], refs=['c'], R=['P0.b'], W=['P0.b.x']))

    b = S(G, 'setW', [T(BOX), '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'w', ld('a')); b.ret_()
    P('p20a_setW', D(b), m_0=rej(AS))
    b = S(G, 'fieldFromField', [T(BOX), T(BOX)], 'V', ['a', 'b']); b.getf('t', 'b', BOX, 'w', '[I'); b.putf('a', BOX, 'w', ld('t')); b.ret_()
    P('p20b_fieldFromField', D(b), m_0=rej(AS))
    b = I(BOX, 'getW', [], '[I', []); b.getf('t', 'this', BOX, 'w', '[I'); b.ret_(ld('t'))
    P('p20c_getW', D(b), m_0=rej(AR))
    b = I(BOX, 'self', [], T(BOX), []); b.ret_(ld('this'))
    P('p20d_owned_self', D(b), m_0=rej(AR))
    b = S(G, 'retFieldOfParam', [T(BOX)], '[I', ['o']); b.getf('t', 'o', BOX, 'w', '[I'); b.ret_(ld('t'))
    P('p20e_retFieldOfParam', D(b), m_0=rej(AR))
    b = S(G, 'retValuePart', [T(SEG)], T(PT), ['s']); b.getf('t', 's', SEG, 'a', T(PT)); b.ret_(ld('t'))
    P('p22_value_part_returned', D(b), m_0=acc(reads=['s'], ret='value', refs=['s'], R=['P0.a'], W=[]))

    b = S(G, 'movedPartRet', [T(CELL)], '[I', ['c']); b.new('t', BOX); newint(b, 'a', c(2)); b.putf('t', BOX, 'w', ld('a')); b.putf('c', CELL, 'b', ld('t')); b.getf('u', 't', BOX, 'w', '[I'); b.ret_(ld('u'))
    P('p23_part_of_moved_object_returned', D(b), m_0=rej(AR))

    b = S(G, 'lenField', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('u', 't', bi('iand', alen('t'), c(1))); b.astore('u', c(0), c(1)); b.ret_()
    P('p24a_alen_of_field_path_in_index', D(b), m_0=rej(AP))
    b = S(G, 'lenParam', [T(CELL), '[I'], 'V', ['c', 'a']); b.getf('t', 'c', CELL, 'm', '[[I'); b.nn('a'); b.aload('u', 't', bi('iand', alen('a'), c(1))); b.astore('u', c(0), c(1)); b.ret_()
    P('p24b_alen_of_parameter_in_index', D(b), m_0=acc(reads=['c', 'a'], writes=['c'], refs=['c', 'a'], R=['P0.m', 'P0.m[*]', 'P1'], W=['P0.m[*][*]']))

    b = S(G, 'moveSlotLen', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); newint(b, 'r', c(2)); b.nn('r'); b.astore('t', bi('iand', alen('r'), c(1)), ld('r')); b.astore('r', c(0), c(1)); b.ret_()
    P('p25_move_slot_index_reads_moved_length', D(b), m_0=rej(AP))

    b = S(G, 'valueCopyElsewhere', [T(WRAP), T(WRAP)], 'I', ['w', 'v']); b.getf('t', 'w', WRAP, 'pt', T(PT)); b.putf('v', WRAP, 'pt', ld('t')); b.getf('x', 't', PT, 'x', 'I'); b.ret_(ld('x'))
    P('p26_copy_into_other_root', D(b), m_0=acc(reads=['w'], writes=['v'], ret='value', refs=['w', 'v'], R=['P0.pt', 'P0.pt.x'], W=['P1.pt']))

    b = S(G, 'nullBase', [], 'V', []); b.assign('t', null(T(BOX)), t=T(BOX)); b.putf('t', BOX, 'x', c(1)); b.ret_()
    P('p27_null_base_is_unreachable_after_its_check', D(b), m_0=acc(R=[], W=[]))

    b = S(G, 'maybeBase', [T(BOX), 'I'], 'V', ['b', 'k']); ternary(b, 't', T(BOX), gt0('k'), ld('b'), null(T(BOX))); b.putf('t', BOX, 'x', c(1)); b.ret_()
    P('p28_maybe_null_base', D(b), m_0=acc(writes=['b'], refs=['b'], R=[], W=['P0.x']))   # M6-T1e reviewer step: the putfield's check refines t, M((P(0))) (section 4)

    b = S(G, 'both', [T(TWO), 'I'], 'V', ['o', 'k']); b.local('t', '[I')
    b.if_(gt0('k'), lambda: b.getf('t', 'o', TWO, 'u', '[I'), lambda: b.assign('t', null('[I'))); newint(b, 'r', c(1)); b.putf('o', TWO, 'u', ld('r')); b.putf('o', TWO, 'v', ld('t')); b.ret_()
    P('p29_stale_and_maybe_null_value', D(b), m_0=rej(AP, NF_))

    b = S(G, 'rowMaybe', ['[[I', 'I'], 'V', ['m', 'k']); b.local('t', '[I')
    b.if_(gt0('k'), lambda: b.aload('t', 'm', c(0)), lambda: b.assign('t', null('[I'))); b.astore('m', c(1), ld('t')); b.ret_()
    P('p30_maybe_null_row_is_null_elements', D(b), m_0=rej(NE))

    b = S(G, 'nullField', [T(BOX)], 'V', ['b']); b.putf('b', BOX, 'w', null('[I')); b.ret_()
    P('p31a_null_into_array_field', D(b), m_0=rej(NF_))
    b = S(G, 'nullValue', [T(WRAP)], 'V', ['w']); b.putf('w', WRAP, 'pt', null(T(PT))); b.ret_()
    P('p31b_null_into_value_field', D(b), m_0=rej(NF_))

    b = S(G, 'nullLocal', [T(BOX)], 'V', ['b']); b.assign('t', null('[I'), t='[I'); b.putf('b', BOX, 'w', ld('t')); b.ret_()
    P('p31c_null_local_into_field', D(b), m_0=rej(NF_))

    b = S(G, 'retNullBox', [], T(BOX), []); b.ret_(null(T(BOX)))
    P('p32a_return_null_owned', D(b), m_0=rej(NE))
    b = S(G, 'retNullPt', [], T(PT), []); b.ret_(null(T(PT)))
    P('p32b_return_null_value', D(b), m_0=rej(NE))

    b = S(G, 'staleValue', [T(TWO)], 'V', ['o']); b.getf('t', 'o', TWO, 'u', '[I'); newint(b, 'r', c(1)); b.putf('o', TWO, 'u', ld('r')); b.putf('o', TWO, 'v', ld('t')); b.ret_()
    P('p33_stale_value_into_field', D(b), m_0=rej(AP))

    b = I(CELL, '<init>', ['I'], 'V', ['n']); b.new('t', BOX); newint(b, 'a', ld('n')); b.putf('t', BOX, 'w', ld('a')); b.putf('this', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(1)); b.newarr2('m', '[[I', ld('n'), ld('n')); b.putf('this', CELL, 'm', ld('m')); b.ret_()
    P('p35_ctor_moves_fresh_object_then_writes_it', D(b), m_0=acc(ret='fresh', R=[], W=['P0.b', 'P0.b.x', 'P0.m']))

    b = S(G, 'leafThroughField', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r', 't', c(0)); b.astore('r', c(1), c(5)); b.ret_()
    P('p36_scalar_write_below_field', D(b), m_0=acc(reads=['c'], writes=['c'], refs=['c'], R=['P0.m', 'P0.m[*]'], W=['P0.m[*][*]']))

    b = S(G, 'len', [T(BOX)], 'I', ['b']); b.getf('t', 'b', BOX, 'w', '[I'); b.nn('t'); b.assign('n', alen('t')); b.ret_(ld('n'))
    P('p37_alen_of_field_path_is_a_read', D(b), m_0=acc(reads=['b'], ret='value', refs=['b'], R=['P0.w'], W=[]))

    b = S(G, 'twoFresh', [T(CELL)], 'V', ['c']); b.new('t', BOX); b.new('u', BOX); newint(b, 'a', c(1)); b.putf('t', BOX, 'w', ld('a')); b.putf('u', BOX, 'w', ld('a')); b.ret_()
    P('p38_fresh_array_into_two_fresh_objects', D(b), m_0=rej(AS))

    b = S(G, 'freshIntoFreshThenParam', [T(CELL), T(HOLD2)], 'V', ['c', 'h']); b.new('t', CELL); b.new('x', BOX); newint(b, 'a', c(1)); b.putf('x', BOX, 'w', ld('a')); b.putf('t', CELL, 'b', ld('x')); b.newarr2('m', '[[I', c(1), c(1)); b.putf('t', CELL, 'm', ld('m')); b.putf('h', HOLD2, 'c', ld('t')); b.putf('c', CELL, 'b', ld('x')); b.ret_()
    P('p39_part_of_moved_fresh_into_parameter', D(b), m_0=rej(AS))

# ================================================================ 4. type classes and class flow
def types():
    # `Base` (kind class, super java.lang.Object, no record names it as super) is a leaf class since M4-T16c's text and a type from M4-T16d:
    # an owned class (rule 2: a scalar field that is not final), named by the parameter, so `closed_world` (section 8, item 7). The probes
    # t01, t03 to t07 keep their names from M4-T1d, when `Base` was open; M4-T16d's review read their expectations again from the text.
    for cls in (BASE, BOXED, NODE, IFACE, ABS, SUB, SUBR, FLT, STR, ARRCLS, DEEP, CYC1, CYC3, RECCLS):
        b = S(G, 'use', [T(cls)], 'I', ['o']); b.ret_(c(0))
        P('t01_open_' + cls.split('.')[1], D(b), m_0=acc(ret='value', refs=['o'], R=[], W=[], cw=True) if cls == BASE else rej(UT + ':' + T(cls)))

    b = S(G, 'h', [T(REC)], 'I', ['p']); b.getf('a', 'p', REC, 'a', 'I'); b.getf('bb', 'p', REC, 'b', 'I'); b.assign('r', bi('iadd', ld('a'), ld('bb'))); b.ret_(ld('r'))
    P('t02a_record_is_value', D(b), m_0=acc(reads=['p'], ret='value', refs=['p'], R=['P0.a', 'P0.b'], W=[]))
    b = S(G, 'g', [T(RECARR)], 'V', ['r']); b.getf('w', 'r', RECARR, 'w', '[I'); b.astore('w', c(0), c(1)); b.ret_()
    P('t02b_record_with_array_is_owned', D(b), m_0=acc(reads=['r'], writes=['r'], refs=['r'], R=['P0.w'], W=['P0.w[*]']))
    b = S(G, 'idRA', [T(RECARR)], T(RECARR), ['r']); b.ret_(ld('r'))
    P('t02c_owned_record_returned', D(b), m_0=rej(AR))
    b = S(G, 'f', [T(VAL3)], 'I', ['v']); b.getf('r', 'v', VAL3, 'r', T(SEG)); b.getf('a', 'r', SEG, 'a', T(PT)); b.getf('x', 'a', PT, 'x', 'I'); b.ret_(ld('x'))
    P('t02d_value_chain', D(b), m_0=acc(reads=['v'], ret='value', refs=['v'], R=['P0.r', 'P0.r.a', 'P0.r.a.x'], W=[]))
    b = S(G, 'idE', [T(EMPTY)], T(EMPTY), ['e']); b.ret_(ld('e'))
    P('t02e_empty_class_is_value', D(b), m_0=acc(ret='value', refs=['e'], R=[], W=[]))
    b = S(G, 'idNF', [T(NF)], T(NF), ['e']); b.ret_(ld('e'))
    P('t02f_non_final_scalar_field_is_owned', D(b), m_0=rej(AR))
    b = S(G, 'idRNF', [T(RECNF)], T(RECNF), ['e']); b.ret_(ld('e'))
    P('t02g_record_with_non_final_component_is_owned', D(b), m_0=rej(AR))
    b = S(G, 'idVB', [T(VB)], T(VB), ['e']); b.ret_(ld('e'))
    P('t02h_final_owned_field_is_owned', D(b), m_0=rej(AR))
    b = S(G, 'big', [T(BIG)], 'I', ['o']); b.ret_(c(0))
    P('t02i_255_dimensions_is_owned_nomodel', D(b), m_0=acc(ret='value', refs=['o'], R=[], W=[]))
    b = S(G, 'f', [T(A2)], 'I', ['a']); b.getf('t', 'a', A2, 'b', T(Z2)); b.getf('x', 't', Z2, 'x', 'I'); b.ret_(ld('x'))
    P('t12_dependency_sorts_last', D(b), m_0=acc(reads=['a'], ret='value', refs=['a'], R=['P0.b', 'P0.b.x'], W=[]))

    b = S(G, 'newBase', [], 'I', []); b.new('t', BASE); b.ret_(c(0))
    P('t03_new_of_open_class', D(b), m_0=acc(ret='value', R=[], W=[], cw=True))   # the new and the local name Base

    b = S(G, 'nullConst', ['I'], 'I', ['n']); b.if_({'k': 'nullcmp', 'op': 'isnull', 'arg': null(T(BASE))}, lambda: b.ret_(c(1))); b.ret_(c(0))
    P('t04_const_null_of_open_class_only', D(b), m_0=acc(ret='value', R=[], W=[]))   # a leaf class is no open class; a const names no class for N

    b = S(G, 'several', [T(BASE), T(NODE), T(BASE)], 'I', ['b', 'n', 'c']); b.ret_(c(0))
    P('t05_one_reason_per_descriptor', D(b), m_0=rej(UT + ':' + T(NODE)))   # Node alone: Base is a leaf class

    b = S(G, 'typeThenAlias', [T(BOX), '[I'], 'V', ['b', 'a']); b.assign('t', null(T(BASE)), t=T(BASE)); b.putf('b', BOX, 'w', ld('a')); b.ret_()
    P('t06_open_local_stops_the_analysis', D(b), m_0=rej(AS))   # Base is a leaf class, so the rules run: the parameter array into a field

    b = S(G, 'clean', [T(BOX)], 'I', ['b']); b.getf('x', 'b', BOX, 'x', 'I'); b.ret_(ld('x'))
    o = S(G, 'dirty', [T(BASE)], 'I', ['o']); o.ret_(c(0))
    P('t07_other_methods_are_not_judged_by_it', D(b, o), m_0=acc(reads=['b'], ret='value', refs=['b'], R=['P0.x'], W=[]),
      m_1=acc(ret='value', refs=['o'], R=[], W=[], cw=True))   # the word for dirty alone: clean names no leaf class and calls nothing

    b = S(G, 'flowCopy', [T(CELL)], 'V', ['c']); b.getf('t', 'c', CELL, 'b', T(BOX)); b.assign('u', ld('t'), t=T(CELL)); b.ret_()
    P('t08a_flow_local_copy', D(b), m_0=rej(UT + ':' + T(CELL)))
    b = S(G, 'flowRead', [T(CELL)], 'V', ['c']); b.getf('u', 'c', CELL, 'b', T(CELL)); b.ret_()
    P('t08b_flow_field_read', D(b), m_0=rej(UT + ':' + T(CELL)))
    b = S(G, 'flowStore', [T(CELL), T(CELL)], 'V', ['c', 'd']); b.putf('c', CELL, 'b', ld('d')); b.ret_()
    P('t08c_flow_store_of_parameter', D(b), m_0=rej(UT + ':' + T(BOX), AS))
    b = S(G, 'flowStoreFresh', [T(CELL)], 'V', ['c']); b.new('t', CELL); b.putf('c', CELL, 'b', ld('t')); b.ret_()
    P('t08d_flow_store_of_fresh', D(b), m_0=rej(UT + ':' + T(BOX)))
    b = S(G, 'flowRet', [], T(BOX), []); b.new('t', CELL); b.ret_(ld('t'))
    P('t08e_flow_return_fresh', D(b), m_0=rej(UT + ':' + T(BOX)))
    b = S(G, 'flowRet2', [T(CELL)], T(BOX), ['c']); b.ret_(ld('c'))
    P('t08f_flow_return_parameter', D(b), m_0=rej(UT + ':' + T(BOX), AR))
    b = S(G, 'flowNew', [], 'V', []); b.local('t', T(CELL)); b.assign('t', {'k': 'new', 'class': BOX}); b.ret_()
    P('t08g_flow_new', D(b), m_0=rej(UT + ':' + T(CELL)))
    b = S(G, 'flowValue', [T(SEG)], T(PT), ['s']); b.getf('t', 's', SEG, 'a', T(PT)); b.assign('u', ld('t'), t=T(SEG)); b.ret_(ld('t'))
    P('t09_flow_between_value_classes', D(b), m_0=rej(UT + ':' + T(SEG)))
    b = S(G, 'nullFlows', [], T(BOX), []); b.assign('t', null(T(PT)), t=T(PT)); b.assign('u', null(T(BOX)), t=T(BOX)); b.ret_(ld('u'))
    P('t10_null_flows_anywhere', D(b), m_0=rej(NE))
    b = S(G, 'flowStoreValue', [T(WRAP), T(SEG)], 'V', ['w', 's']); b.putf('w', WRAP, 'pt', ld('s')); b.ret_()
    P('t11_flow_copy_of_other_value_class', D(b), m_0=rej(UT + ':' + T(PT)))

# ================================================================ 5. the manifest
def manifest():
    b = I(BOX, 'f', [T(PT), '[I'], 'I', ['p', 'a']); b.aload('v', 'a', c(0)); b.getf('x', 'p', PT, 'x', 'I'); b.getf('y', 'this', BOX, 'x', 'I'); b.assign('r', bi('iadd', bi('iadd', ld('v'), ld('x')), ld('y'))); b.ret_(ld('r'))
    P('m01_words_of_this_and_two_parameters', D(b), m_0=acc(reads=['this', 'p', 'a'], ret='value', refs=['this', 'p', 'a'], R=['P0.x', 'P1.x', 'P2', 'P2[*]'], W=[]))

    b = S(G, '<init>', ['I'], 'I', ['n']); b.ret_(ld('n'))
    P('m03a_static_init_is_no_constructor', D(b), m_0=acc(ret='value', R=[], W=[]))
    b = S(BOX, '<init>', [T(BOX)], 'V', ['this']); newint(b, 't', c(1)); b.putf('this', BOX, 'w', ld('t')); b.ret_()
    P('m03b_static_init_with_parameter_named_this', D(b), m_0=acc(writes=['this'], refs=['this'], R=[], W=['P0.w']))

    b = S(G, 'mkBox', [], T(BOX), []); b.new('t', BOX); newint(b, 'a', c(1)); b.putf('t', BOX, 'w', ld('a')); b.ret_(ld('t'))
    P('m04a_kind_fresh_owned', D(b), m_0=acc(ret='fresh', R=[], W=[]))
    b = S(G, 'mkPt', [], T(PT), []); b.new('t', PT); b.ret_(ld('t'))
    P('m04b_kind_value_object', D(b), m_0=acc(ret='value', R=[], W=[]))
    b = S(G, 'mkA', ['I'], '[I', ['n']); newint(b, 't', ld('n')); b.ret_(ld('t'))
    P('m04c_kind_fresh_array', D(b), m_0=acc(ret='fresh', R=[], W=[]))
    b = S(G, 'k', [], 'J', []); b.ret_(c(1, 'J'))
    P('m04d_kind_value_scalar', D(b), m_0=acc(ret='value', R=[], W=[]))
    b = S(G, 'v', [T(BOX)], 'V', ['b']); b.ret_()
    P('m04e_kind_void_unused_parameter', D(b), m_0=acc(refs=['b'], R=[], W=[]))

    b = S(G, 'readZ', [T(NAR)], 'I', ['n']); b.getf('z', 'n', NAR, 'z', 'Z'); b.ret_(ld('z'))
    P('m05a_narrow_field_read', D(b), m_0=acc(reads=['n'], ret='value', refs=['n'], hazards=['narrow-field'], R=['P0.z'], W=[]))
    b = S(G, 'writeC', [T(NAR)], 'V', ['n']); b.putf('n', NAR, 'c', c(70000)); b.ret_()
    P('m05b_narrow_field_write', D(b), m_0=acc(writes=['n'], refs=['n'], hazards=['narrow-field'], R=[], W=['P0.c']))
    b = S(G, 'readI', [T(NAR)], 'J', ['n']); b.getf('i', 'n', NAR, 'i', 'I'); b.getf('j', 'n', NAR, 'j', 'J'); b.ret_(ld('j'))
    P('m05c_wide_fields_no_hazard', D(b), m_0=acc(reads=['n'], ret='value', refs=['n'], R=['P0.i', 'P0.j'], W=[]))
    b = S(G, 'readW8', [T(NAR)], 'I', ['n']); b.getf('t', 'n', NAR, 'w8', '[B'); b.aload('v', 't', c(0)); b.ret_(ld('v'))
    P('m05d_byte_array_field_is_narrow_array', D(b), m_0=acc(reads=['n'], ret='value', refs=['n'], hazards=['narrow-array'], R=['P0.w8', 'P0.w8[*]'], W=[]))
    b = S(G, 'all', [T(NAR), 'I'], 'I', ['n', 'k']); b.getf('t', 'n', NAR, 'w8', '[B'); b.aload('v', 't', c(0)); b.getf('s', 'n', NAR, 's', 'S'); b.div(ld('k')); b.assign('q', bi('idiv', ld('v'), ld('k'))); b.assign('r', bi('ishl', ld('q'), ld('s'))); b.ret_(ld('r'))
    P('m05e_hazard_order', D(b), m_0=acc(reads=['n'], ret='value', refs=['n'], hazards=['shift', 'division', 'narrow-array', 'narrow-field'], R=['P0.w8', 'P0.w8[*]', 'P0.s'], W=[]))
    b = S(G, 'dead', [], 'V', []); b.assign('t', null(T(NAR)), t=T(NAR)); b.putf('t', NAR, 'z', c(1)); b.ret_()
    P('m05f_hazard_in_unreachable_statement', D(b), m_0=acc(hazards=['narrow-field'], R=[], W=[]))

    b = I(BOX, 'k', [T(BOX)], 'I', ['b']); b.ret_(c(1))
    P('m08_this_unused', D(b), m_0=acc(ret='value', refs=['this', 'b'], R=[], W=[]))

    tw = S(G, 'twice', ['I'], 'I', ['n']); tw.assign('r', bi('iadd', ld('n'), ld('n'))); tw.ret_(ld('r'))
    b = I(BOX, 'f', ['I'], 'I', ['n']); b.call(G + '#twice(I)I', [ld('n')], dst='k', ret='I'); b.getf('x', 'this', BOX, 'x', 'I'); b.assign('r', bi('iadd', ld('k'), ld('x'))); b.ret_(ld('r'))
    P('m09_m3_call_in_instance_method', D(b, tw), m_0=acc(reads=['this'], ret='value', refs=['this'], callees=[G + '#twice(I)I'], R=['P0.x'], W=[]), m_1=acc(ret='value', R=[], W=[]))

    b = I(BOX, 'inst', ['I', T(PT)], 'V', ['n', 'p']); b.putf('this', BOX, 'x', ld('n')); b.ret_()
    P('m10_this_first_in_words_and_lists', D(b), m_0=acc(writes=['this'], refs=['this', 'p'], R=[], W=['P0.x']))

# ================================================================ 6. the shapes of the examples (section 11, 12 and 15), for M4-T2b's Σ
def shapes():
    b = S(G, 'resetRow', ['[[I'], 'V', ['m']); newint(b, 't', c(2)); b.astore('m', c(0), ld('t')); b.ret_()
    P('s01_resetRow', D(b), m_0=acc(reads=['m'], writes=['m'], refs=['m'], R=['P0'], W=['P0[*]']))
    b = S(G, 'setLeaf', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0)); b.astore('t', c(0), c(7)); b.ret_()
    P('s02_setLeaf', D(b), m_0=acc(reads=['m'], writes=['m'], refs=['m'], R=['P0', 'P0[*]'], W=['P0[*][*]']))
    b = S(G, 'fill', ['[I', 'I'], 'V', ['a', 'v']); b.astore('a', c(0), ld('v')); b.ret_()
    P('s03_fill', D(b), m_0=acc(reads=['a'], writes=['a'], refs=['a'], R=['P0'], W=['P0[*]']))
    b = S(G, 'copy', ['[I', '[I'], 'V', ['a', 'b']); b.aload('v', 'b', c(0)); b.astore('a', c(0), ld('v')); b.ret_()
    P('s04_copy', D(b), m_0=acc(reads=['a', 'b'], writes=['a'], refs=['a', 'b'], R=['P0', 'P1', 'P1[*]'], W=['P0[*]']))
    b = S(G, 'sum', ['[I', '[I'], 'I', ['a', 'b']); b.aload('x', 'a', c(0)); b.aload('y', 'b', c(0)); b.assign('r', bi('iadd', ld('x'), ld('y'))); b.ret_(ld('r'))
    P('s05_sum', D(b), m_0=acc(reads=['a', 'b'], ret='value', refs=['a', 'b'], R=['P0', 'P0[*]', 'P1', 'P1[*]'], W=[]))
    b = S(G, 'writeX', [T(BOX), '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.aload('v', 'a', c(0)); b.ret_()
    P('s06_writeX', D(b), m_0=acc(reads=['a'], writes=['b'], refs=['b', 'a'], R=['P1', 'P1[*]'], W=['P0.x']))
    b = S(G, 'writeBoth', [T(BOX), '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.astore('a', c(0), c(2)); b.ret_()
    P('s07_writeBoth', D(b), m_0=acc(reads=['a'], writes=['b', 'a'], refs=['b', 'a'], R=['P1'], W=['P0.x', 'P1[*]']))
    b = S(G, 'readBoth', [T(BOX), '[I'], 'I', ['b', 'a']); b.getf('x', 'b', BOX, 'x', 'I'); b.aload('v', 'a', c(0)); b.assign('r', bi('iadd', ld('x'), ld('v'))); b.ret_(ld('r'))
    P('s08_readBoth', D(b), m_0=acc(reads=['b', 'a'], ret='value', refs=['b', 'a'], R=['P0.x', 'P1', 'P1[*]'], W=[]))
    b = S(G, 'mk', ['I'], '[I', ['n']); newint(b, 't', ld('n')); b.ret_(ld('t'))
    P('s09_mk', D(b), m_0=acc(ret='fresh', R=[], W=[]))
    b = S(G, 'setPt', [T(WRAP), T(PT)], 'V', ['w', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.ret_()
    P('s10_setPt', D(b), m_0=acc(writes=['w'], refs=['w', 'p'], R=[], W=['P0.pt']))
    b = S(G, 'last', ['[[I', 'I'], 'V', ['m', 'x']); b.aload('t', 'm', bi('isub', alen('m'), c(1))); b.astore('t', c(0), ld('x')); b.ret_()
    P('s11_last', D(b), m_0=acc(reads=['m'], writes=['m'], refs=['m'], R=['P0', 'P0[*]'], W=['P0[*][*]']))
    b = S(G, 'checkOnly', ['[I', 'I'], 'V', ['a', 'i']); b.nn('a'); b.idx('a', ld('i')); b.ret_()
    P('s12_check_index_reads_the_array', D(b), m_0=acc(reads=['a'], refs=['a'], R=['P0'], W=[]))
    b = S(G, 'deadWrite', ['[I', 'I'], 'V', ['a', 'i']); b.assign('t', null('[I'), t='[I'); b.astore('t', c(0), c(1)); b.ret_()
    P('s13_dead_write_is_no_write', D(b), m_0=acc(refs=['a'], R=[], W=[]))

# ================================================================ 7. the verdicts of M3 (section 11, examples 2 to 9)
def m3():
    b = S(G, 'rowAlias', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(1)); b.astore('m', c(0), ld('t')); b.ret_()
    P('x01_rowAlias', D(b), m_0=rej(AS))
    b = S(G, 'swapRows', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0)); b.aload('u', 'm', c(1)); b.astore('m', c(0), ld('u')); b.astore('m', c(1), ld('t')); b.ret_()
    P('x02_swapRows', D(b), m_0=rej(AS, AP))   # M6-T1e reviewer step: the refused first store is write((P(0), [0])) (section 4, the write rule), so t is stale at the second
    b = S(G, 'moveThenWrite', ['[[I'], 'V', ['m']); newint(b, 't', c(4)); b.astore('m', c(0), ld('t')); b.astore('t', c(0), c(1)); b.ret_()
    P('x03_moveThenWrite', D(b), m_0=acc(reads=['m'], writes=['m'], refs=['m'], R=['P0', 'P0[*]'], W=['P0[*]', 'P0[*][*]']))
    b = S(G, 'stale', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0)); newint(b, 'u', c(2)); b.astore('m', c(0), ld('u')); b.astore('t', c(0), c(1)); b.ret_()
    P('x04_stale', D(b), m_0=rej(AP))
    b = S(G, 'ifjoin', ['[I', '[I', 'I'], 'V', ['a', 'b', 'k']); b.local('t', '[I'); b.if_(gt0('k'), lambda: b.assign('t', ld('a')), lambda: b.assign('t', ld('b'))); b.astore('t', c(0), c(1)); b.ret_()
    P('x05_ifjoin', D(b), m_0=rej(AP))
    b = S(G, 'mk', ['I'], '[I', ['n']); b.assign('r', null('[I'), t='[I'); b.if_(gt0('n'), lambda: newint(b, 'r', ld('n'))); b.ret_(ld('r'))
    P('x06_mk_maybe_null', D(b), m_0=rej(NE))
    b = S(G, 'lenRow', ['[[I', '[[I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0)); b.nn('t'); b.aload('u', 'n', bi('iand', alen('t'), c(1))); b.astore('u', c(0), c(1)); b.ret_()
    P('x07_lenRow', D(b), m_0=rej(AP))
    b = S(G, 'lenReassigned', ['[[I', '[I', '[I'], 'V', ['m', 'a', 'b']); b.nn('a'); b.aload('t', 'm', bi('iand', alen('a'), c(1))); b.assign('a', ld('b')); b.astore('t', c(0), c(1)); b.ret_()
    P('x08_lenReassigned', D(b), m_0=rej(AP))
    b = S(G, 'twoParams', ['[[I', '[I', '[I', 'I'], 'V', ['m', 'a', 'b', 'k']); b.assign('x', ld('a'), t='[I'); b.local('t', '[I')
    b.if_(eq0('k'), lambda: (b.nn('x'), b.aload('t', 'm', bi('iand', alen('x'), c(1)))), lambda: (b.assign('x', ld('b')), b.nn('x'), b.aload('t', 'm', bi('iand', alen('x'), c(1))))); b.astore('t', c(0), c(7)); b.ret_()
    P('x09_twoParams', D(b), m_0=acc(reads=['m', 'a', 'b'], writes=['m'], refs=['m', 'a', 'b'], R=['P0', 'P0[*]', 'P1', 'P2'], W=['P0[*][*]']))
    b = S(G, 'nt', ['[I'], 'I', ['a']); b.if_(nullcmp('isnull', 'a'), lambda: b.ret_(c(0))); b.aload('v', 'a', c(0)); b.ret_(ld('v'))
    P('x10_null_test_of_a_ref', D(b), m_0=acc(reads=['a'], ret='value', refs=['a'], R=['P0', 'P0[*]'], W=[]))

# ================================================================ 8. the calls (since M4-T2b; until then a call of M4 ended the checker's run naming M4-T2b)
def stops():
    """the three documents that stopped the checker before M4-T2b, now judged by section 5.1 (the reviewer step of M4-T2b): a `new` and its
    constructor's call, an instance call, a call whose descriptor has an array. The statements (and so the lines) are those of the stops"""
    b = S(G, 'mk', ['I'], T(BOX), ['n']); b.new('t', BOX); b.call(BOX + '#<init>(I)V', [ld('t'), ld('n')], dispatch='exact', recv_nn=False); b.ret_(ld('t'))
    k = box_ctor('stop', ['I'], ['n']); k.putf('this', BOX, 'x', ld('n')); newint(k, 'w', ld('n')); k.putf('this', BOX, 'w', ld('w')); k.ret_()
    P('z01_call_of_m4_judged_new_and_constructor', D(b, k), **{k.id: acc(ret='fresh', R=[], W=['P0.x', 'P0.w']),
                                                             b.id: acc(ret='fresh', callees=[BOX + '#<init>(I)V'], R=[], W=[])})
    b = I(BOX, 'inst', ['I'], 'I', ['n']); b.getf('x', 'this', BOX, 'x', 'I'); b.ret_(ld('x'))
    g = S(G, 'callsInst', [T(BOX)], 'I', ['b']); g.call(BOX + '#inst(I)I', [ld('b'), c(1)], dispatch='exact', dst='r', ret='I'); g.ret_(ld('r'))
    P('z02_instance_call_judged', D(b, g), **{b.id: acc(reads=['this'], ret='value', refs=['this'], R=['P0.x'], W=[]),
                                            g.id: acc(reads=['b'], ret='value', refs=['b'], callees=[BOX + '#inst(I)I'], R=['P0.x'], W=[])})
    b = S(G, 'arrayCall', ['[I'], 'V', ['a']); b.call(G + '#fill([II)V', [ld('a'), c(1)]); b.ret_()
    f = S(G, 'fill', ['[I', 'I'], 'V', ['a', 'v']); f.astore('a', c(0), ld('v')); f.ret_()
    P('z03_array_descriptor_call_judged', D(b, f), **{f.id: acc(reads=['a'], writes=['a'], refs=['a'], R=['P0'], W=['P0[*]']),
                                                    b.id: acc(reads=['a'], writes=['a'], refs=['a'], callees=[G + '#fill([II)V'], R=['P0'], W=['P0[*]'])})

# ================================================================ 9. N1 with a class that the leaf rule leaves open (added at M4-T16c's merge of main)
def n1_open_since_leaf():
    # t06's `Base` is a leaf class by M4-T16c's text (a type from M4-T16d), so the rules run over t06. N1 itself (the analysis is not run over a method that names an open class) is kept
    # with `Node`, open by its cycle (section 3, rule 2), which no leaf rule makes a type. Built last, so that no other probe's lines move.
    b = S(G, 'typeThenAlias', [T(BOX), '[I'], 'V', ['b', 'a']); b.assign('t', null(T(NODE)), t=T(NODE)); b.putf('b', BOX, 'w', ld('a')); b.ret_()
    P('t06b_open_cycle_local_stops_the_analysis', D(b), m_0=rej(UT + ':' + T(NODE)))

def main():
    out = sys.argv[1]
    os.makedirs(out, exist_ok=True)
    for f in os.listdir(out):
        if f.endswith('.ir.json'):
            os.unlink(os.path.join(out, f))   # a document of a probe that was renamed must not stay
    for build in (constructors, value_receiver, paths, types, manifest, shapes, m3, stops, n1_open_since_leaf):
        build()
    names = set()
    with open(os.path.join(out, 'expect.txt'), 'w') as f:
        for name, document, expect in PROBES:
            assert name not in names, name
            names.add(name)
            with open(os.path.join(out, name + '.ir.json'), 'w') as d:
                json.dump(document, d, indent=1)
            for mid, line in expect.items():
                f.write('%s %s %s\n' % (name, mid, line))
    print('%d probes, %d expectations' % (len(PROBES), sum(len(e) for _, _, e in PROBES)))

if __name__ == '__main__':
    main()
