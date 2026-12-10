"""The IR of the reviewer's cases for M4-T16c (the leaf rule), written with the author's builder (docs/notes/ownership-m4/irdsl.py)
in the forms of docs/ir-spec.md L30 to L35, with the reviewer's expectation for each method, read from docs/ownership.md
sections 3 and 8 and docs/promise/assumptions.md sections 1 and 4. The documents mirror the fixtures of the set
(LeafRoutes.java, LeafOpenShapes.java, LeafRecordSuper.asm, KLeafRoutes.kt: the ids are the fixture ids of
docs/fixture-format.md section 8, so that judge16.py can match them with the header parts), and `Only` holds the shapes that
no compiler writes (a local of a leaf class's type assigned null and never read; a call that no execution reaches).

An expectation is `ACCEPT reads=[..] writes=[..] ret=<kind> cw` or `... !cw` (the word is listed, or it is not), or
`REJECT [CODE:detail` (a prefix of the prototype's line, as docs/notes/ownership-m4/run_cases.py reads it)."""
from irdsl import *

P = 'review.'
def C(n): return P + n
def T(n): return cdesc(C(n))
CTR, LPT, FRAME, OUTER, SEG, BOX, HOLD, Z, LL, LH = [C(x) for x in ('Ctr', 'LPt', 'Frame', 'Outer', 'Seg', 'Box', 'Hold', 'Z', 'LL', 'LH')]
EXT, EXTSUB, MID, TAIL, ABS, SHAPE, ANON, ANON1, LOC, LOC1, BASE2, ABSSUB = [C(x) for x in ('Ext', 'ExtSub', 'Mid', 'Tail', 'Abs', 'Shape', 'Anon', 'LeafOpenShapes$1', 'Loc', 'LeafOpenShapes$1L2', 'Base2', 'AbsSub')]
R, Q, LX, LC = [C(x) for x in ('R', 'Q', 'LX', 'LC')]
KCTR, KOPEN, KSUB, KFRAME = [C(x) for x in ('KCtr', 'KOpen', 'KSub', 'KFrame')]

def classes():
    """every class of the set, in one universe (a fixture file is compiled alone, but the verdicts of the methods below do not depend
    on the other files' classes: none of them extends or names a class of another file)"""
    return [
        klass(CTR, 'class', [('n', 'I', False), ('w', '[I', False)]),          # a leaf class with mutable fields: owned
        klass(LPT, 'class', [('x', 'I', True), ('y', 'I', True)]),             # a leaf class with final scalar fields: a value class
        klass(FRAME, 'final', [('c', T('Ctr'), False), ('k', 'I', False)]),    # a final class that names a leaf class through a field
        klass(OUTER, 'final', [('f', T('Frame'), False), ('z', 'I', False)]),  # two levels
        klass(SEG, 'final', [('a', T('LPt'), True)]),                          # a final value class with a field of a leaf value class
        klass(BOX, 'final', [('x', 'I', False)]),
        klass(HOLD, 'final', [('b', T('Box'), False), ('k', 'I', False)]),     # a final chain with no leaf class
        klass(Z, 'class', []),                                                 # a leaf class with no field: a value class (rule 1 holds vacuously)
        klass(LL, 'class', [('m', T('Ctr'), False), ('k', 'I', False)]),       # a leaf class with a field of a leaf class
        klass(LH, 'class', [('h', 'I', False)]),                               # a leaf class that hosts a static method
        klass(EXT, 'class', [('v', 'I', False)]), klass(EXTSUB, 'final', [('d', 'I', False)], sup=EXT),      # extended: open; another superclass: open
        klass(MID, 'class', [('v', 'I', False)]), klass(TAIL, 'class', [('t', 'I', False)], sup=MID),        # Tail: no subclass, but super Mid
        klass(ABS, 'abstract', [('v', 'I', False)]),
        klass(SHAPE, 'interface', []),
        klass(ANON, 'class', [('v', 'I', False)]), klass(ANON1, 'class', [], sup=ANON),                      # an anonymous subclass (javac: no ACC_FINAL)
        klass(LOC, 'class', [('v', 'I', False)]), klass(LOC1, 'class', [], sup=LOC),                         # a local class that extends it
        klass(BASE2, 'class', [('v', 'I', False)]), klass(ABSSUB, 'abstract', [], sup=BASE2),               # an abstract subclass is a record like another
        klass(R, 'class', [('v', 'I', False)], sup='java.lang.Record'),        # kind class, super Record: neither final nor leaf (section 10's row lacks it)
        klass(Q, 'class', [('v', 'I', False)]),                                # the same, super Object: a leaf class
        klass(LX, 'class', [('o', 'Ljava/lang/Integer;', True)]),              # open by a field of another type
        klass(LC, 'class', [('next', T('LC'), False), ('v', 'I', False)]),     # open by a cycle
        klass(KCTR, 'class', [('n', 'I', False)]),
        klass(KOPEN, 'class', [('v', 'I', False)]), klass(KSUB, 'final', [], sup=KOPEN),
        klass(KFRAME, 'final', [('c', T('KCtr'), False), ('k', 'I', False)]),
    ]

M = {}
def add(b, e):
    m = b.done(); M[m['id']] = (m, e); return m
def S(cls, name, params, ret, pnames=None): return MB(cls, name, params, ret, static=True, pnames=pnames)
def I(cls, name, params, ret, pnames=None): return MB(cls, name, params, ret, static=False, pnames=pnames)

def build():
    M.clear()
    G = C('LeafRoutes'); O = C('LeafOpenShapes'); A = C('LeafRecordSuper'); X = C('Only'); K = C('KLeafRoutesKt')
    # ---------------- LeafRoutes.java: the routes by which an object reaches an activation, and the triggers of the word
    b = S(G, 'useCtr', [T('Ctr')], 'I', ['c']); b.getf('r', 'c', CTR, 'n', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['c'] writes=[] ret=value cw")
    b = S(G, 'setCtr', [T('Ctr'), 'I'], 'V', ['c', 'v']); b.putf('c', CTR, 'n', ld('v')); b.ret_(); add(b, "ACCEPT reads=[] writes=['c'] ret=void cw")
    b = S(G, 'tick', [T('Ctr')], 'I', ['c']); b.call(CTR + '#next()I', [ld('c')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['c'] writes=['c'] ret=value cw")
    b = S(G, 'frameK', [T('Frame')], 'I', ['f']); b.getf('r', 'f', FRAME, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['f'] writes=[] ret=value cw")
    b = S(G, 'outerZ', [T('Outer')], 'I', ['o']); b.getf('r', 'o', OUTER, 'z', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['o'] writes=[] ret=value cw")
    b = S(G, 'segX', [T('Seg')], 'I', ['s']); b.getf('a', 's', SEG, 'a', T('LPt')); b.getf('r', 'a', LPT, 'x', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['s'] writes=[] ret=value cw")
    b = S(G, 'holdK', [T('Hold')], 'I', ['h']); b.getf('r', 'h', HOLD, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['h'] writes=[] ret=value !cw")
    b = S(G, 'ctrSumNew', ['I'], 'I', ['n']); b.new('t', CTR); b.call(CTR + '#<init>(I)V', [ld('t'), ld('n')]); b.getf('r', 't', CTR, 'n', 'I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'callsInside', ['I'], 'I', ['n']); b.call(G + '#ctrSumNew(I)I', [ld('n')], dst='r', ret='I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'callsDeep', ['I'], 'I', ['n']); b.call(G + '#callsInside(I)I', [ld('n')], dst='r', ret='I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'mutA', ['I'], 'I', ['n'])
    def arm(): b.assign('m', bi('isub', ld('n'), c(1))); b.call(G + '#mutB(I)I', [ld('m')], dst='r', ret='I'); b.ret_(ld('r'))
    b.if_(cmp_('icmpgt', ld('n'), c(0)), arm, None); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'mutB', ['I'], 'I', ['n']); b.new('t', CTR); b.call(CTR + '#<init>(I)V', [ld('t'), ld('n')]); b.getf('v', 't', CTR, 'n', 'I'); b.call(G + '#mutA(I)I', [ld('v')], dst='r', ret='I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'sumLPt', [T('LPt')], 'I', ['p']); b.getf('a', 'p', LPT, 'x', 'I'); b.getf('c2', 'p', LPT, 'y', 'I'); b.assign('r', bi('iadd', ld('a'), ld('c2'))); b.ret_(ld('r')); add(b, "ACCEPT reads=['p'] writes=[] ret=value cw")
    b = S(G, 'retLPt', [T('LPt')], T('LPt'), ['p']); b.ret_(ld('p')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(G, 'scalar', ['I'], 'I', ['n']); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value !cw')
    b = S(G, 'copyCtr', [T('Ctr'), T('Ctr')], 'V', ['a', 'b']); b.getf('x', 'b', CTR, 'n', 'I'); b.putf('a', CTR, 'n', ld('x')); b.ret_(); add(b, "ACCEPT reads=['b'] writes=['a'] ret=void cw")
    b = S(G, 'sameCtr', [T('Ctr')], 'V', ['a']); b.call(G + '#copyCtr(Lreview/Ctr;Lreview/Ctr;)V', [ld('a'), ld('a')]); b.ret_(); add(b, 'REJECT [ALIAS_ARGS')
    b = I(CTR, '<init>', ['I'], 'V', ['n']); b.putf('this', CTR, 'n', ld('n')); b.newarr('t', '[I', c(2)); b.putf('this', CTR, 'w', ld('t')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(CTR, 'next', [], 'I'); b.getf('v', 'this', CTR, 'n', 'I'); b.assign('r', bi('iadd', ld('v'), c(1))); b.putf('this', CTR, 'n', ld('r')); b.ret_(ld('r')); add(b, "ACCEPT reads=['this'] writes=['this'] ret=value cw")
    b = S(CTR, 'plus', ['I', 'I'], 'I', ['a', 'b']); b.assign('r', bi('iadd', ld('a'), ld('b'))); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value !cw')   # a static method of a leaf class names it not
    b = I(LPT, '<init>', ['I', 'I'], 'V', ['x', 'y']); b.putf('this', LPT, 'x', ld('x')); b.putf('this', LPT, 'y', ld('y')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(FRAME, '<init>', ['I'], 'V', ['n']); b.new('t', CTR); b.call(CTR + '#<init>(I)V', [ld('t'), ld('n')]); b.putf('this', FRAME, 'c', ld('t')); b.putf('this', FRAME, 'k', ld('n')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(FRAME, 'getK', [], 'I'); b.getf('r', 'this', FRAME, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['this'] writes=[] ret=value cw")   # the own class, then its field
    b = I(OUTER, '<init>', ['I'], 'V', ['n']); b.new('t', FRAME); b.call(FRAME + '#<init>(I)V', [ld('t'), ld('n')]); b.putf('this', OUTER, 'f', ld('t')); b.putf('this', OUTER, 'z', ld('n')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(SEG, '<init>', [T('LPt')], 'V', ['a']); b.putf('this', SEG, 'a', ld('a')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(BOX, '<init>', ['I'], 'V', ['x']); b.putf('this', BOX, 'x', ld('x')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh !cw')
    b = I(HOLD, '<init>', ['I'], 'V', ['k']); b.new('t', BOX); b.call(BOX + '#<init>(I)V', [ld('t'), ld('k')]); b.putf('this', HOLD, 'b', ld('t')); b.putf('this', HOLD, 'k', ld('k')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh !cw')
    # ---------------- LeafOpenShapes.java: the shapes that stay open
    b = S(O, 'useExt', [T('Ext')], 'I', ['e']); b.getf('r', 'e', EXT, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Ext;')
    b = S(O, 'useExtSub', [T('ExtSub')], 'I', ['e']); b.getf('r', 'e', EXTSUB, 'd', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/ExtSub;')
    b = S(O, 'useTail', [T('Tail')], 'I', ['t']); b.getf('r', 't', TAIL, 't', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Tail;')
    b = S(O, 'useMid', [T('Mid')], 'I', ['m']); b.getf('r', 'm', MID, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Mid;')
    b = S(O, 'useAbs', [T('Abs')], 'I', ['a']); b.getf('r', 'a', ABS, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Abs;')
    b = S(O, 'useShape', [T('Shape')], 'I', ['s']); b.ret_(c(0)); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Shape;')
    b = S(O, 'useAnon', [T('Anon')], 'I', ['a']); b.getf('r', 'a', ANON, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Anon;')
    b = S(O, 'mkAnon', [], 'V'); b.new('t', ANON1); b.call(ANON1 + '#<init>()V', [ld('t')]); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LeafOpenShapes$1;')
    b = I(ANON1, '<init>', [], 'V'); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LeafOpenShapes$1;')
    b = S(O, 'useLoc', [T('Loc')], 'I', ['l']); b.getf('r', 'l', LOC, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Loc;')
    b = S(O, 'mkLoc', [], 'V'); b.new('t', LOC1); b.call(LOC1 + '#<init>()V', [ld('t')]); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LeafOpenShapes$1L2;')
    b = I(LOC1, '<init>', [], 'V'); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LeafOpenShapes$1L2;')
    b = S(O, 'useBase2', [T('Base2')], 'I', ['b']); b.getf('r', 'b', BASE2, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Base2;')
    b = I(EXT, '<init>', [], 'V'); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Ext;')
    b = I(EXT, 'get', [], 'I'); b.getf('r', 'this', EXT, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Ext;')
    b = S(O, 'tickExt', [T('Ext')], 'I', ['e']); b.call(EXT + '#get()I', [ld('e')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Ext;')
    # ---------------- LeafRecordSuper.asm: kind `class` with super java.lang.Record (open), beside the same with super Object (a leaf class)
    b = S(A, 'useR', [T('R')], 'I', ['r']); b.getf('v', 'r', R, 'v', 'I'); b.ret_(ld('v')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/R;')
    b = S(A, 'useQ', [T('Q')], 'I', ['q']); b.getf('v', 'q', Q, 'v', 'I'); b.ret_(ld('v')); add(b, "ACCEPT reads=['q'] writes=[] ret=value cw")
    b = I(R, '<init>', ['I'], 'V', ['v']); b.putf('this', R, 'v', ld('v')); b.ret_(); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/R;')
    b = I(Q, '<init>', ['I'], 'V', ['v']); b.putf('this', Q, 'v', ld('v')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    # ---------------- KLeafRoutes.kt (kotlinc: `fun` is final unless `open`, so the call is exact; Intrinsics.checkNotNullParameter is no callee, L29)
    b = S(K, 'useKCtr', [T('KCtr')], 'I', ['c']); b.getf('r', 'c', KCTR, 'n', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['c'] writes=[] ret=value cw")
    b = S(K, 'tickK', [T('KCtr')], 'I', ['c']); b.call(KCTR + '#next()I', [ld('c')], dispatch='exact', dst='r', ret='I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['c'] writes=['c'] ret=value cw")
    b = S(K, 'frameK', [T('KFrame')], 'I', ['f']); b.getf('r', 'f', KFRAME, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['f'] writes=[] ret=value cw")
    b = S(K, 'useKOpen', [T('KOpen')], 'I', ['o']); b.getf('r', 'o', KOPEN, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/KOpen;')
    b = S(K, 'useKSub', [T('KSub')], 'I', ['s']); b.getf('r', 's', KOPEN, 'v', 'I'); b.ret_(ld('r')); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/KSub;')
    b = I(KCTR, '<init>', ['I'], 'V', ['n']); b.putf('this', KCTR, 'n', ld('n')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(KCTR, 'next', [], 'I'); b.getf('v', 'this', KCTR, 'n', 'I'); b.assign('r', bi('iadd', ld('v'), c(1))); b.putf('this', KCTR, 'n', ld('r')); b.ret_(ld('r')); add(b, "ACCEPT reads=['this'] writes=['this'] ret=value cw")
    b = I(KFRAME, '<init>', ['I'], 'V', ['n']); b.new('t', KCTR); b.call(KCTR + '#<init>(I)V', [ld('t'), ld('n')]); b.putf('this', KFRAME, 'c', ld('t')); b.putf('this', KFRAME, 'k', ld('n')); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = I(KFRAME, 'k2', [], 'I'); b.getf('r', 'this', KFRAME, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['this'] writes=[] ret=value cw")
    # ---------------- Only: hand-written IR (no compiler writes these)
    b = S(X, 'localOnly', ['I'], 'I', ['n']); b.local('t', T('Ctr')); b.assign('t', null(T('Ctr')), T('Ctr')); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')          # a local's type alone
    b = S(X, 'localBox', ['I'], 'I', ['n']); b.local('t', T('Box')); b.assign('t', null(T('Box')), T('Box')); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value !cw')
    b = S(X, 'deadCallee', ['I'], 'I', ['n']); b.local('r', '[I'); b.assign('r', null('[I'), '[I'); b.aload('v', 'r', c(0)); b.call(G + '#ctrSumNew(I)I', [ld('n')], dst='s', ret='I'); b.assign('u', bi('iadd', ld('s'), ld('v'))); b.ret_(ld('u')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')   # the call follows a certain NullPointerException
    b = S(X, 'deadArm', ['I'], 'I', ['n'])
    def dead(): b.call(G + '#ctrSumNew(I)I', [ld('n')], dst='s', ret='I'); b.ret_(ld('s'))
    b.if_(cmp_('icmpne', c(0), c(0)), dead, None); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')      # the arm that no execution takes
    b = S(X, 'useZ', [T('Z')], 'I', ['z']); b.ret_(c(1)); add(b, "ACCEPT reads=[] writes=[] ret=value cw")                 # a leaf class with no field is a value class
    b = I(Z, '<init>', [], 'V'); b.ret_(); add(b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
    b = S(X, 'useLL', [T('LL')], 'I', ['l']); b.getf('r', 'l', LL, 'k', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['l'] writes=[] ret=value cw")
    b = S(X, 'useLH', [T('LH')], 'I', ['l']); b.getf('r', 'l', LH, 'h', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['l'] writes=[] ret=value cw")
    b = S(LH, 's', ['I'], 'I', ['n']); b.ret_(ld('n')); add(b, 'ACCEPT reads=[] writes=[] ret=value !cw')                   # a static method of a leaf class, whose class is named elsewhere
    b = S(X, 'useLX', [T('LX')], 'I', ['x']); b.ret_(c(0)); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LX;')
    b = S(X, 'useLC', [T('LC')], 'I', ['x']); b.ret_(c(0)); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/LC;')
    b = S(X, 'useAbsSub', [T('AbsSub')], 'I', ['x']); b.ret_(c(0)); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/AbsSub;')
    b = S(X, 'newExt', [], 'I'); b.new('t', EXT); b.call(EXT + '#<init>()V', [ld('t')]); b.ret_(c(0)); add(b, 'REJECT [UNSUPPORTED_TYPE:Lreview/Ext;')
    b = S(X, 'callsNewExt', [], 'I'); b.call(X + '#newExt()I', [], dst='r', ret='I'); b.ret_(ld('r')); add(b, 'REJECT [UNKNOWN_EXTERNAL:review.Only#newExt()I')
    b = S(X, 'chaFinal', [T('Box')], 'I', ['b']); b.call(BOX + '#get()I', [ld('b')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['b'] writes=[] ret=value cw")   # the first trigger alone (as an interface call to a final class is)
    b = I(BOX, 'get', [], 'I'); b.getf('r', 'this', BOX, 'x', 'I'); b.ret_(ld('r')); add(b, "ACCEPT reads=['this'] writes=[] ret=value !cw")
    b = S(X, 'ctrThenCall', ['I'], 'I', ['n']); b.new('t', CTR); b.call(CTR + '#<init>(I)V', [ld('t'), ld('n')]); b.call(CTR + '#next()I', [ld('t')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')
    b = S(X, 'retNewLPt', ['I'], T('LPt'), ['n']); b.new('t', LPT); b.call(LPT + '#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.ret_(ld('t')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')   # a value class's object is a value, also when fresh
    b = S(X, 'callsRetNewLPt', ['I'], 'I', ['n']); b.call(X + '#retNewLPt(I)Lreview/LPt;', [ld('n')], dst='t', ret=T('LPt')); b.getf('r', 't', LPT, 'x', 'I'); b.ret_(ld('r')); add(b, 'ACCEPT reads=[] writes=[] ret=value cw')   # a call's result
    methods = [m for m, _ in M.values()]
    return doc(methods, classes()), {m['id']: e for m, e in M.values()}
