"""The hand-written cases of the scratch prototype: one document, the methods of docs/ownership.md section 11 and more."""
from irdsl import *

BOX, PT, CELL, WRAP, SQ, BASE, BOXED, NODE, BAD, SEG, HOLD = 'p.Box', 'p.Pt', 'p.Cell', 'p.Wrap', 'p.Sq', 'p.Base', 'p.Boxed', 'p.Node', 'p.Bad', 'p.Seg', 'p.Hold'
tBox, tPt, tCell, tWrap, tSq, tBase, tBoxed, tNode, tBad, tSeg, tHold = [cdesc(x) for x in (BOX, PT, CELL, WRAP, SQ, BASE, BOXED, NODE, BAD, SEG, HOLD)]
# M4-T16c: leaf classes (kind `class`, super Object, no record extends them) and the shapes that stay open
CTR, LPT, LWRAP, FRAME, OUTER, DERIVED, MID, TAIL, ABS, LBOXED, LNODE, ACC, ACCSUB = 'p.Ctr', 'p.LPt', 'p.LWrap', 'p.Frame', 'p.Outer', 'p.Derived', 'p.Mid', 'p.Tail', 'p.Abs', 'p.LBoxed', 'p.LNode', 'p.Acc', 'p.AccSub'
tCtr, tLPt, tLWrap, tFrame, tOuter, tDerived, tMid, tTail, tAbs, tLBoxed, tLNode, tAcc, tAccSub = [cdesc(x) for x in (CTR, LPT, LWRAP, FRAME, OUTER, DERIVED, MID, TAIL, ABS, LBOXED, LNODE, ACC, ACCSUB)]

CLASSES = [
    klass(BOX, 'final', [('x', 'I', False), ('w', '[I', False)]),
    klass(PT, 'final', [('x', 'I', True), ('y', 'I', True)]),
    klass(CELL, 'final', [('b', tBox, False), ('m', '[[I', False), ('k', 'I', False)]),
    klass(WRAP, 'final', [('pt', tPt, False), ('n', 'I', False)]),
    klass(SQ, 'final', [('s', 'I', False)]),
    klass(BASE, 'class', [('v', 'I', False)]),
    klass(BOXED, 'final', [('v', 'Ljava/lang/Integer;', True)]),
    klass(NODE, 'final', [('next', tNode, False), ('v', 'I', False)]),
    klass(BAD, 'final', [('w', '[I', False), ('x', 'I', False)]),
    klass(SEG, 'final', [('a', tPt, True), ('b', tPt, True)]),       # a value class with fields of a value class
    klass(HOLD, 'final', [('s', tSeg, False), ('n', 'I', False)]),   # an owned class with a field of a value class
    klass(DERIVED, 'final', [('d', 'I', False)], sup=BASE),           # a record names Base as its super: Base is no leaf class, and Derived has another superclass
    klass(CTR, 'class', [('n', 'I', False), ('w', '[I', False)]),     # a leaf class with mutable fields: an owned class
    klass(LPT, 'class', [('x', 'I', True), ('y', 'I', True)]),        # a leaf class with final scalar fields: a value class
    klass(LWRAP, 'final', [('pt', tLPt, False), ('n', 'I', False)]),  # an owned class with a field of a leaf value class
    klass(FRAME, 'final', [('c', tCtr, False), ('k', 'I', False)]),   # a final class that names a leaf class through a field
    klass(OUTER, 'final', [('f', tFrame, False), ('z', 'I', False)]), # and one more level
    klass(MID, 'class', [('v', 'I', False)]),                         # extended by Tail: open
    klass(TAIL, 'class', [('t', 'I', False)], sup=MID),               # no record extends it, but its super is not Object: open
    klass(ABS, 'abstract', [('v', 'I', False)]),                      # open
    klass(LBOXED, 'class', [('v', 'Ljava/lang/Integer;', True)]),     # no subclass, a field of another type: open
    klass(LNODE, 'class', [('next', tLNode, False), ('v', 'I', False)]),   # no subclass, a cycle of field types: open
    klass(ACC, 'class', [('n', 'I', False)]),                         # extended by AccSub, which overrides nothing: the lifter's one selection is Acc's own, but Acc is open
    klass(ACCSUB, 'final', [('m', 'I', False)], sup=ACC),
]

M = {}      # name -> (method dict, expected string prefix)
def add(name, mb, expect):
    M[name] = (mb.done(), expect)
    return mb
def S(name, params, ret, pnames=None, cls='p.G'): return MB(cls, name, params, ret, static=True, pnames=pnames)
def I(cls, name, params, ret, pnames=None): return MB(cls, name, params, ret, static=False, pnames=pnames)

# --- fields and this: params-borrowed
b = I(BOX, 'setX', ['I'], 'V', ['v']); b.putf('this', BOX, 'x', ld('v')); b.ret_(); add('setX', b, 'ACCEPT reads=[] writes=[\'this\']')
b = I(BOX, 'get', ['I'], 'I', ['i']); b.getf('t', 'this', BOX, 'w', '[I'); b.aload('r', 't', ld('i')); b.ret_(ld('r')); add('get', b, "ACCEPT reads=['this'] writes=[]")
b = I(BOX, 'getW', [], '[I'); b.getf('t', 'this', BOX, 'w', '[I'); b.ret_(ld('t')); add('getW', b, 'REJECT [ALIAS_RETURN')
b = I(BOX, 'self', [], tBox); b.ret_(ld('this')); add('self', b, 'REJECT [ALIAS_RETURN')
b = S('setW', [tBox, '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'w', ld('a')); b.ret_(); add('setW', b, 'REJECT [ALIAS_STORE')
b = I(BOX, 'resetW', ['I'], 'V', ['n']); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); add('resetW', b, "ACCEPT reads=[] writes=['this']")
b = I(BOX, 'resetWrite', [], 'V'); b.newarr('t', '[I', c(4)); b.putf('this', BOX, 'w', ld('t')); b.astore('t', c(0), c(1)); b.ret_(); add('resetWrite', b, "ACCEPT reads=['this'] writes=['this']")
b = S('moveTwice', [tBox, tBox], 'V', ['a', 'b2']); b.newarr('t', '[I', c(4)); b.putf('a', BOX, 'w', ld('t')); b.putf('b2', BOX, 'w', ld('t')); b.ret_(); add('moveTwice', b, 'REJECT [ALIAS_STORE')
b = I(BOX, 'moveRet', [], '[I'); b.newarr('t', '[I', c(4)); b.putf('this', BOX, 'w', ld('t')); b.ret_(ld('t')); add('moveRet', b, 'REJECT [ALIAS_RETURN')
b = S('fieldFromField', [tBox, tBox], 'V', ['a', 'b2']); b.getf('t', 'b2', BOX, 'w', '[I'); b.putf('a', BOX, 'w', ld('t')); b.ret_(); add('fieldFromField', b, 'REJECT [ALIAS_STORE')
b = S('retFieldOfParam', [tBox], '[I', ['o']); b.getf('t', 'o', BOX, 'w', '[I'); b.ret_(ld('t')); add('retFieldOfParam', b, 'REJECT [ALIAS_RETURN')
b = S('ambig', [tBox, tBox, 'I'], 'V', ['a', 'b2', 'c'])
def th(): b.getf('t', 'a', BOX, 'w', '[I')
def el(): b.getf('t', 'b2', BOX, 'w', '[I')
b.local('t', '[I')
b.if_(cmp_('icmpgt', ld('c'), c(0)), th, el); b.astore('t', c(0), c(1)); b.ret_(); add('ambig', b, 'REJECT [AMBIGUOUS_PATH')
b = S('staleField', [tBox], 'V', ['b']); b.getf('t', 'b', BOX, 'w', '[I'); b.newarr('u', '[I', c(2)); b.putf('b', BOX, 'w', ld('u')); b.astore('t', c(0), c(1)); b.ret_(); add('staleField', b, 'REJECT [AMBIGUOUS_PATH')
b = S('nested', [tCell], 'V', ['c']); b.getf('t', 'c', CELL, 'b', tBox); b.putf('t', BOX, 'x', c(5)); b.ret_(); add('nested', b, "ACCEPT reads=['c'] writes=['c']")
b = S('nestedArr', [tCell], 'V', ['c']); b.getf('t', 'c', CELL, 'm', '[[I'); b.aload('r', 't', c(0), '[I'); b.astore('r', c(1), c(3)); b.ret_(); add('nestedArr', b, "ACCEPT reads=['c'] writes=['c']")
b = S('valueField', [tWrap], 'I', ['w']); b.getf('p', 'w', WRAP, 'pt', tPt); b.getf('r', 'p', PT, 'x', 'I'); b.ret_(ld('r')); add('valueField', b, "ACCEPT reads=['w'] writes=[]")
b = S('setPt', [tWrap, tPt], 'V', ['w', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.ret_(); add('setPt', b, "ACCEPT reads=[] writes=['w']")
b = S('setPtTwice', [tWrap, tWrap, tPt], 'V', ['w', 'v', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.putf('v', WRAP, 'pt', ld('p')); b.ret_(); add('setPtTwice', b, "ACCEPT reads=[] writes=['w', 'v']")
b = S('retPt', [tPt], tPt, ['p']); b.ret_(ld('p')); add('retPt', b, 'ACCEPT reads=[] writes=[] ret=value')
b = S('retPtField', [tWrap], tPt, ['w']); b.getf('p', 'w', WRAP, 'pt', tPt); b.ret_(ld('p')); add('retPtField', b, "ACCEPT reads=['w'] writes=[] ret=value")
b = S('sumPt', [tPt], 'I', ['p']); b.getf('a', 'p', PT, 'x', 'I'); b.getf('c2', 'p', PT, 'y', 'I'); b.assign('r', bi('iadd', ld('a'), ld('c2'))); b.ret_(ld('r')); add('sumPt', b, "ACCEPT reads=['p'] writes=[]")

# --- constructors and new
b = I(BOX, '<init>', ['I', 'I'], 'V', ['x', 'n']); b.putf('this', BOX, 'x', ld('x')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_()
add('boxInit', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = I(BOX, '<init>', ['I'], 'V', ['x']); b.putf('this', BOX, 'x', ld('x')); b.ret_(); add('boxInitNoW', b, 'REJECT [NULLABLE_FIELD')
b = I(BAD, '<init>', ['I'], 'V', ['x']); b.local('t', '[I'); b.getf('t', 'this', BAD, 'w', '[I'); b.putf('this', BAD, 'x', ld('x')); b.newarr('u', '[I', c(1)); b.putf('this', BAD, 'w', ld('u')); b.ret_(); add('badReadEarly', b, 'REJECT [NULLABLE_FIELD')
b = I(BAD, '<init>', ['J'], 'V', ['x']); b.putf('this', BAD, 'w', null('[I')); b.ret_(); add('badNullField', b, 'REJECT [NULLABLE_FIELD')
b = I(BAD, 'helper', [], 'I'); b.getf('t', 'this', BAD, 'w', '[I'); b.aload('r', 't', c(0)); b.ret_(ld('r')); add('badHelper', b, "ACCEPT reads=['this']")
b = I(BAD, '<init>', ['Z'], 'V', ['x']); b.call('p.Bad#helper()I', [ld('this')], dispatch='exact', dst='h', ret='I'); b.newarr('u', '[I', c(1)); b.putf('this', BAD, 'w', ld('u')); b.ret_(); add('badLeak', b, 'REJECT [NULLABLE_FIELD')
b = I(BAD, '<init>', ['B'], 'V', ['x']); b.newarr('u', '[I', c(1)); b.putf('this', BAD, 'w', ld('u')); b.call('p.Bad#helper()I', [ld('this')], dispatch='exact', dst='h', ret='I'); b.ret_(); add('goodLateCall', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = I(BOX, '<init>', ['I', 'Z'], 'V', ['x', 'f']); b.local('tt', 'I'); b.call('p.Box#<init>(II)V', [ld('this'), ld('x'), c(1)]); b.ret_(); add('boxChain', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = S('make', ['I'], tBox, ['n']); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.ret_(ld('t')); add('make', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = S('makeStore', [tCell, 'I'], 'V', ['c', 'n']); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.ret_(); add('makeStore', b, "ACCEPT reads=[] writes=['c']")
b = S('makeTwice', [tCell, tCell, 'I'], 'V', ['c', 'd', 'n']); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.putf('d', CELL, 'b', ld('t')); b.ret_(); add('makeTwice', b, 'REJECT [ALIAS_STORE')
b = S('makeThenWrite', [tCell, 'I'], 'V', ['c', 'n']); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(9)); b.ret_(); add('makeThenWrite', b, "ACCEPT reads=[] writes=['c']")
b = I(CELL, '<init>', ['I'], 'V', ['k']); b.putf('this', CELL, 'k', ld('k')); b.new('t', BOX); b.call('p.Box#<init>(II)V', [ld('t'), ld('k'), c(2)]); b.putf('this', CELL, 'b', ld('t')); b.newarr2('mm', '[[I', c(2), c(2)); b.putf('this', CELL, 'm', ld('mm')); b.ret_()
add('cellInit', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = I(WRAP, '<init>', ['I'], 'V', ['n']); b.new('t', PT); b.call('p.Pt#<init>(II)V', [ld('t'), ld('n'), c(1)]); b.putf('this', WRAP, 'pt', ld('t')); b.putf('this', WRAP, 'n', ld('n')); b.ret_(); add('wrapInit', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = I(PT, '<init>', ['I', 'I'], 'V', ['x', 'y']); b.putf('this', PT, 'x', ld('x')); b.putf('this', PT, 'y', ld('y')); b.ret_(); add('ptInit', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = S('wrapUse', ['I'], 'I', ['n']); b.new('t', WRAP); b.call('p.Wrap#<init>(I)V', [ld('t'), ld('n')]); b.getf('p', 't', WRAP, 'pt', tPt); b.getf('r', 'p', PT, 'y', 'I'); b.ret_(ld('r')); add('wrapUse', b, 'ACCEPT reads=[] writes=[] ret=value')

# --- the receiver of a value-class constructor (docs/ownership.md section 4, "The receiver of a value class"; round 2 of M4-T3a)
# Pt has the final fields x and y; Wrap has `pt`; a constructor can let `this` out before it has written its fields and write them
# afterwards (the review's finding), write a final field of another instance, or write one twice (assembler only).
def PC(ps, pn, name, expect, fn):
    b = I(PT, '<init>', ps, 'V', pn); fn(b); b.ret_(); add(name, b, expect)
def wx(b, v=None): b.putf('this', PT, 'x', ld('x') if v is None else v)
def wy(b, v=None): b.putf('this', PT, 'y', c(1) if v is None else v)
def lk(b): b.putf('w', WRAP, 'pt', ld('this'))
def sp(b): b.call('p.G#setPt(Lp/Wrap;Lp/Pt;)V', [ld('w'), ld('this')])
def rp(b, dst='q'): b.call('p.G#retPt(Lp/Pt;)Lp/Pt;', [ld('this')], dst=dst, ret=tPt)
def _g(b, *fs):
    for f in fs: f(b)
PC(['I', tWrap], ['x', 'w'], 'ptLeakFirst', 'REJECT [NULLABLE_FIELD', lambda b: _g(b, lk, wx, wy))
PC(['I', tWrap, 'I'], ['x', 'w', 'z'], 'ptLeakMid', 'REJECT [NULLABLE_FIELD', lambda b: _g(b, wx, lk, wy))
PC(['I', tWrap, 'J'], ['x', 'w', 'z'], 'ptLeakLast', "ACCEPT reads=[] writes=['w'] ret=fresh", lambda b: _g(b, wx, wy, lk))
PC(['I', tWrap, 'Z'], ['x', 'w', 'z'], 'ptLeakCopyLocal', "ACCEPT reads=[] writes=['w'] ret=fresh", lambda b: (_g(b, wx, wy), b.local('q', tPt), b.assign('q', ld('this'), tPt), b.putf('w', WRAP, 'pt', ld('q'))))
PC(['I', tWrap, 'B'], ['x', 'w', 'z'], 'ptLeakCopyLocalEarly', 'REJECT [NULLABLE_FIELD', lambda b: (b.local('q', tPt), b.assign('q', ld('this'), tPt), wx(b), b.putf('w', WRAP, 'pt', ld('q')), wy(b)))
PC(['I', tWrap, 'S'], ['x', 'w', 'z'], 'ptLeakId', 'REJECT [NULLABLE_FIELD', lambda b: (rp(b), wx(b), wy(b), b.putf('w', WRAP, 'pt', ld('q'))))
PC(['I', tWrap, 'C'], ['x', 'w', 'z'], 'ptLeakSet', 'REJECT [NULLABLE_FIELD', lambda b: _g(b, sp, wx, wy))
PC(['I', tWrap, '[I'], ['x', 'w', 'z'], 'ptLeakSetLast', "ACCEPT reads=[] writes=['w'] ret=fresh", lambda b: _g(b, wx, wy, sp))
PC(['I', 'I', 'I'], ['x', 'y', 'z'], 'ptPassThenWrite', 'REJECT [NULLABLE_FIELD', lambda b: (wx(b), rp(b), wy(b)))
PC(['I', 'I', 'I', 'I'], ['x', 'y', 'z', 'u'], 'ptPassLast', 'ACCEPT reads=[] writes=[] ret=fresh', lambda b: (wx(b), wy(b), rp(b)))
PC(['I', tWrap, tWrap], ['x', 'w', 'v'], 'ptBranchLeak', 'REJECT [NULLABLE_FIELD', lambda b: (wx(b), b.if_(cmp_('icmpgt', ld('x'), c(0)), lambda: lk(b), None), wy(b)))
def _loop(b):
    wx(b)
    def body(lid):
        wy(b); lk(b)
        b.if_(cmp_('icmpgt', ld('x'), c(3)), lambda: b.brk(lid), None)
    b.loop(body)
PC(['I', tWrap, '[[I'], ['x', 'w', 'z'], 'ptLoopLeak', 'REJECT [NULLABLE_FIELD', _loop)
PC(['I'], ['x'], 'ptChainStore', 'REJECT [NULLABLE_FIELD', lambda b: (b.call('p.Pt#<init>(II)V', [ld('this'), ld('x'), c(0)]), wy(b, c(5))))
PC([tWrap], ['w'], 'ptChainThenLeak', "ACCEPT reads=[] writes=['w'] ret=fresh", lambda b: (b.call('p.Pt#<init>(II)V', [ld('this'), c(0), c(0)]), lk(b)))
PC([tWrap, 'I'], ['w', 'x'], 'ptLeakThenChain', 'REJECT [NULLABLE_FIELD', lambda b: (lk(b), b.call('p.Pt#<init>(II)V', [ld('this'), c(0), c(0)])))   # a document the verifier would refuse: a second initialization
PC(['J'], ['x'], 'ptChain', 'ACCEPT reads=[] writes=[] ret=fresh', lambda b: b.call('p.Pt#<init>(II)V', [ld('this'), c(0), c(0)]))
PC([tPt], ['o'], 'ptOther', 'REJECT [NULLABLE_FIELD', lambda b: (b.putf('o', PT, 'x', c(7)), b.putf('this', PT, 'x', c(0)), wy(b, c(0))))
def _othernew(b):
    b.new('o', PT); b.call('p.Pt#<init>(II)V', [ld('o'), c(1), c(2)]); b.putf('o', PT, 'x', c(3)); b.putf('this', PT, 'x', c(0)); wy(b, c(0))
PC(['Z'], ['f'], 'ptOtherNew', 'REJECT [NULLABLE_FIELD', _othernew)
b = S('setPtX', [tPt], 'V', ['p']); b.putf('p', PT, 'x', c(1)); b.ret_(); add('setPtX', b, 'REJECT [NULLABLE_FIELD')
b = I(PT, 'setX', ['I'], 'V', ['v']); b.putf('this', PT, 'x', ld('v')); b.ret_(); add('ptSetX', b, 'REJECT [NULLABLE_FIELD')
# value classes of value classes: the fields of a value class that are not scalars are in DA, and the receiver may not leave before they are
b = I(SEG, '<init>', [tPt, tPt], 'V', ['a', 'b']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.ret_(); add('segInit', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = I(SEG, '<init>', [tPt, tPt, tHold], 'V', ['a', 'b', 'h']); b.putf('this', SEG, 'a', ld('a')); b.putf('h', HOLD, 's', ld('this')); b.putf('this', SEG, 'b', ld('b')); b.ret_(); add('segLeakEarly', b, 'REJECT [NULLABLE_FIELD')
b = I(SEG, '<init>', [tPt, tPt, tHold, 'J'], 'V', ['a', 'b', 'h', 'z']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.putf('h', HOLD, 's', ld('this')); b.ret_(); add('segLeakLate', b, "ACCEPT reads=[] writes=['h'] ret=fresh")
b = I(SEG, '<init>', [tPt, tHold], 'V', ['a', 'h']); b.putf('this', SEG, 'a', ld('a')); b.putf('h', HOLD, 's', ld('this')); b.ret_(); add('segLeakB', b, 'REJECT [NULLABLE_FIELD')
b = I(SEG, '<init>', [tPt], 'V', ['a']); b.putf('this', SEG, 'a', ld('a')); b.getf('t', 'this', SEG, 'a', tPt); b.putf('t', PT, 'x', c(5)); b.putf('this', SEG, 'b', ld('a')); b.ret_(); add('segInner', b, 'REJECT [NULLABLE_FIELD')

# --- calls
b = S('fillArr', ['[I', 'I'], 'V', ['a', 'v']); b.astore('a', c(0), ld('v')); b.ret_(); add('fillArr', b, "ACCEPT reads=['a'] writes=['a']")
b = S('callFill', ['[I'], 'V', ['a']); b.call('p.G#fillArr([II)V', [ld('a'), c(1)]); b.ret_(); add('callFill', b, "ACCEPT reads=['a'] writes=['a']")
b = S('copy', ['[I', '[I'], 'V', ['a', 'b']); b.aload('v', 'b', c(0)); b.astore('a', c(0), ld('v')); b.ret_(); add('copy', b, "ACCEPT reads=['a', 'b'] writes=['a']")
b = S('callCopySame', ['[I'], 'V', ['a']); b.call('p.G#copy([I[I)V', [ld('a'), ld('a')]); b.ret_(); add('callCopySame', b, 'REJECT [ALIAS_ARGS')
b = S('callCopyTwo', ['[I', '[I'], 'V', ['a', 'b']); b.call('p.G#copy([I[I)V', [ld('a'), ld('b')]); b.ret_(); add('callCopyTwo', b, "ACCEPT reads=['a', 'b'] writes=['a']")
b = S('sumTwo', ['[I', '[I'], 'I', ['a', 'b']); b.aload('x', 'a', c(0)); b.aload('y', 'b', c(0)); b.assign('r', bi('iadd', ld('x'), ld('y'))); b.ret_(ld('r')); add('sumTwo', b, "ACCEPT reads=['a', 'b'] writes=[]")
b = S('callSumSame', ['[I'], 'I', ['a']); b.call('p.G#sumTwo([I[I)I', [ld('a'), ld('a')], dst='r', ret='I'); b.ret_(ld('r')); add('callSumSame', b, "ACCEPT reads=['a'] writes=[]")
b = S('swapRows', ['[[I'], 'V', ['m']); b.aload('r0', 'm', c(0), '[I'); b.aload('r1', 'm', c(1), '[I'); b.call('p.G#copy([I[I)V', [ld('r0'), ld('r1')]); b.ret_(); add('copyRows', b, "ACCEPT reads=['m'] writes=['m']")
b = S('sameRow', ['[[I'], 'V', ['m']); b.aload('r0', 'm', c(0), '[I'); b.aload('r1', 'm', c(0), '[I'); b.call('p.G#copy([I[I)V', [ld('r0'), ld('r1')]); b.ret_(); add('sameRow', b, 'REJECT [ALIAS_ARGS')
b = S('sameRowVar', ['[[I', 'I', 'I'], 'V', ['m', 'i', 'j']); b.aload('r0', 'm', ld('i'), '[I'); b.aload('r1', 'm', ld('j'), '[I'); b.call('p.G#copy([I[I)V', [ld('r0'), ld('r1')]); b.ret_(); add('sameRowVar', b, 'REJECT [ALIAS_ARGS')
b = S('freshAndParam', ['[I'], 'V', ['a']); b.newarr('t', '[I', c(3)); b.call('p.G#copy([I[I)V', [ld('t'), ld('a')]); b.ret_(); add('freshAndParam', b, "ACCEPT reads=['a'] writes=[]")
b = S('freshTwice', [], 'V'); b.newarr('t', '[I', c(3)); b.call('p.G#copy([I[I)V', [ld('t'), ld('t')]); b.ret_(); add('freshTwice', b, 'REJECT [ALIAS_ARGS')
b = S('writeX', [tBox, '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.aload('v', 'a', c(0)); b.ret_(); add('writeX', b, "ACCEPT reads=['a'] writes=['b']")
b = S('writeBoth', [tBox, '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.astore('a', c(0), c(2)); b.ret_(); add('writeBoth', b, "ACCEPT reads=['a'] writes=['b', 'a']")
b = S('readBoth', [tBox, '[I'], 'I', ['b', 'a']); b.getf('x', 'b', BOX, 'x', 'I'); b.aload('v', 'a', c(0)); b.assign('r', bi('iadd', ld('x'), ld('v'))); b.ret_(ld('r')); add('readBoth', b, "ACCEPT reads=['b', 'a'] writes=[]")
def interior(name, callee, desc, dst=None):
    b = S(name, [tBox], 'V' if dst is None else 'I', ['b']); b.getf('t', 'b', BOX, 'w', '[I')
    b.call('p.G#%s%s' % (callee, desc), [ld('b'), ld('t')], dst=dst, ret='I' if dst else None)
    if dst: b.ret_(ld(dst))
    else: b.ret_()
    return b
add('interiorWriteX', interior('interiorWriteX', 'writeX', '(Lp/Box;[I)V'), "ACCEPT reads=['b'] writes=['b']")
add('interiorWriteBoth', interior('interiorWriteBoth', 'writeBoth', '(Lp/Box;[I)V'), 'REJECT [ALIAS_ARGS')
add('interiorReadBoth', interior('interiorReadBoth', 'readBoth', '(Lp/Box;[I)I', 'r'), "ACCEPT reads=['b'] writes=[]")
b = S('resetRow', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(2)); b.astore('m', c(0), ld('t')); b.ret_()
# aastore of a row: written with the row store form
b = S('resetRow', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(2)); b.nn('m'); b.idx('m', c(0)); b.emit({'k': 'store', 'place': elem('m', c(0)), 'value': ld('t')}); b.ret_(); add('resetRow', b, "ACCEPT reads=['m'] writes=['m']")
b = S('callKills', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), '[I'); b.call('p.G#resetRow([[I)V', [ld('m')]); b.astore('t', c(0), c(1)); b.ret_(); add('callKills', b, 'REJECT [AMBIGUOUS_PATH')
b = S('setLeaf', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), '[I'); b.astore('t', c(0), c(7)); b.ret_(); add('setLeaf', b, "ACCEPT reads=['m'] writes=['m']")
b = S('callKeeps', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), '[I'); b.call('p.G#setLeaf([[I)V', [ld('m')]); b.astore('t', c(0), c(1)); b.ret_(); add('callKeeps', b, "ACCEPT reads=['m'] writes=['m']")
b = S('mk', ['I'], '[I', ['n']); b.newarr('t', '[I', ld('n')); b.ret_(ld('t')); add('mk', b, 'ACCEPT reads=[] writes=[] ret=fresh')
b = S('useMk', ['[[I', 'I'], 'V', ['m', 'n']); b.call('p.G#mk(I)[I', [ld('n')], dst='t', ret='[I'); b.nn('m'); b.idx('m', c(0)); b.emit({'k': 'store', 'place': elem('m', c(0)), 'value': ld('t')}); b.astore('t', c(0), c(1)); b.ret_(); add('useMk', b, "ACCEPT reads=['m'] writes=['m']")
b = S('wrapCopy', ['[I', '[I'], 'V', ['x', 'y']); b.call('p.G#copy([I[I)V', [ld('x'), ld('y')]); b.ret_(); add('wrapCopy', b, "ACCEPT reads=['x', 'y'] writes=['x']")
b = S('callWrapSame', ['[I'], 'V', ['a']); b.call('p.G#wrapCopy([I[I)V', [ld('a'), ld('a')]); b.ret_(); add('callWrapSame', b, 'REJECT [ALIAS_ARGS')
b = S('evenPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n'])
b.if_(cmp_('icmple', ld('n'), c(0)), lambda: b.ret_(), None)
b.assign('m1', bi('isub', ld('n'), c(1)))
b.call('p.G#oddPair([I[II)V', [ld('a'), ld('b'), ld('m1')]); b.ret_(); add('evenPair', b, "ACCEPT reads=['a', 'b'] writes=['a']")
b = S('oddPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n'])
b.if_(cmp_('icmple', ld('n'), c(0)), lambda: b.ret_(), None)
b.aload('v', 'b', c(0)); b.astore('a', c(0), ld('v'))
b.assign('m1', bi('isub', ld('n'), c(1)))
b.call('p.G#evenPair([I[II)V', [ld('a'), ld('b'), ld('m1')]); b.ret_(); add('oddPair', b, "ACCEPT reads=['a', 'b'] writes=['a']")
b = S('callEvenSame', ['[I'], 'V', ['a']); b.call('p.G#evenPair([I[II)V', [ld('a'), ld('a'), c(3)]); b.ret_(); add('callEvenSame', b, 'REJECT [ALIAS_ARGS')
b = S('fillRec', ['[I', 'I'], 'V', ['a', 'i'])
b.nn('a'); b.assign('n', alen('a'))
b.if_(cmp_('icmpge', ld('i'), ld('n')), lambda: b.ret_(), None)
b.astore('a', ld('i'), ld('i'))
b.assign('j', bi('iadd', ld('i'), c(1)))
b.call('p.G#fillRec([II)V', [ld('a'), ld('j')]); b.ret_(); add('fillRec', b, "ACCEPT reads=['a'] writes=['a']")
b = S('callOnNull', ['[I'], 'V', ['a']); b.local('t', '[I'); b.assign('t', null('[I'), '[I'); b.call('p.G#fillArr([II)V', [ld('t'), c(1)]); b.ret_(); add('callOnNull', b, 'REJECT [NULL_ELEMENTS')

# --- dispatch
b = I(SQ, 'area', [], 'I'); b.getf('s', 'this', SQ, 's', 'I'); b.assign('r', bi('imul', ld('s'), ld('s'))); b.ret_(ld('r')); add('area', b, "ACCEPT reads=['this'] writes=[]")
b = S('viaCha', [tSq], 'I', ['q']); b.call('p.Sq#area()I', [ld('q')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add('viaCha', b, "ACCEPT reads=['q'] writes=[] ret=value cw")
b = S('viaExact', [tSq], 'I', ['q']); b.call('p.Sq#area()I', [ld('q')], dispatch='exact', dst='r', ret='I'); b.ret_(ld('r')); add('viaExact', b, "ACCEPT reads=['q'] writes=[] ret=value callees")
b = S('viaChaTwice', [tSq], 'I', ['q']); b.call('p.G#viaCha(Lp/Sq;)I', [ld('q')], dst='r', ret='I'); b.ret_(ld('r')); add('viaChaTwice', b, "ACCEPT reads=['q'] writes=[] ret=value cw")

# --- types
b = S('useBase', [tBase], 'I', ['b']); b.getf('r', 'b', BASE, 'v', 'I'); b.ret_(ld('r')); add('useBase', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Base;')
b = S('useBoxed', [tBoxed], 'I', ['b']); b.ret_(c(0)); add('useBoxed', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Boxed;')
b = S('useNode', [tNode], 'I', ['b']); b.ret_(c(0)); add('useNode', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Node;')
b = S('flowMix', [tBox, tCell], 'V', ['a', 'c']); b.local('q', tBox); b.assign('q', ld('c'), tBox); b.ret_(); add('flowMix', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Box;')
b = S('newLocalBase', [], 'I'); b.new('t', BASE); b.ret_(c(0)); add('newLocalBase', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Base;')

# --- nullness of a field in a method that is not a constructor, and a null test
b = S('maybeNullField', [tBox, 'I'], 'V', ['b', 'c']); b.local('t', '[I'); b.assign('t', null('[I'), '[I'); b.if_(cmp_('icmpgt', ld('c'), c(0)), lambda: b.newarr('t', '[I', c(1)), None); b.putf('b', BOX, 'w', ld('t')); b.ret_(); add('maybeNullField', b, 'REJECT [NULLABLE_FIELD')
b = S('isNull', [tBox], 'I', ['a']); b.if_(nullcmp('isnull', 'a'), lambda: b.ret_(c(1)), lambda: b.ret_(c(0))); add('isNull', b, 'ACCEPT reads=[] writes=[] ret=value')
b = S('nullBranchStore', [tBox, 'I'], 'V', ['b', 'c']); b.if_(nullcmp('isnull', 'b'), lambda: b.ret_(), None); b.putf('b', BOX, 'x', ld('c')); b.ret_(); add('nullBranchStore', b, "ACCEPT reads=[] writes=['b']")

# --- throw
b = S('thrower', ['I'], 'I', ['n']); b.if_(cmp_('icmplt', ld('n'), c(0)), lambda: b.throw('java.lang.IllegalArgumentException'), None); b.ret_(ld('n')); add('thrower', b, 'ACCEPT reads=[] writes=[] ret=value')

# --- leaf classes (M4-T16c; docs/ownership.md section 3): a class of kind `class` that no record extends, with super Object, is a type, and
# every method whose activation names one lists closed_world. `cw` in the expectation asserts the word, `!cw` that it is absent.
b = S('useDerived', [tDerived], 'I', ['d']); b.getf('r', 'd', DERIVED, 'd', 'I'); b.ret_(ld('r')); add('useDerived', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Derived;')
b = S('useMid', [tMid], 'I', ['m']); b.getf('r', 'm', MID, 'v', 'I'); b.ret_(ld('r')); add('useMid', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Mid;')
b = S('useTail', [tTail], 'I', ['t']); b.getf('r', 't', TAIL, 't', 'I'); b.ret_(ld('r')); add('useTail', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Tail;')
b = S('useAbs', [tAbs], 'I', ['a']); b.getf('r', 'a', ABS, 'v', 'I'); b.ret_(ld('r')); add('useAbs', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Abs;')
b = S('useLBoxed', [tLBoxed], 'I', ['b']); b.ret_(c(0)); add('useLBoxed', b, 'REJECT [UNSUPPORTED_TYPE:Lp/LBoxed;')
b = S('useLNode', [tLNode], 'I', ['n']); b.ret_(c(0)); add('useLNode', b, 'REJECT [UNSUPPORTED_TYPE:Lp/LNode;')
b = S('newMid', [], 'I'); b.new('t', MID); b.ret_(c(0)); add('newMid', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Mid;')
# an owned leaf class: reads, writes, constructor, instance method, dispatch
b = S('useCtr', [tCtr], 'I', ['c']); b.getf('r', 'c', CTR, 'n', 'I'); b.ret_(ld('r')); add('useCtr', b, "ACCEPT reads=['c'] writes=[] ret=value cw")
b = S('setCtr', [tCtr, 'I'], 'V', ['c', 'v']); b.putf('c', CTR, 'n', ld('v')); b.ret_(); add('setCtr', b, "ACCEPT reads=[] writes=['c'] ret=void cw")
b = I(CTR, '<init>', ['I'], 'V', ['n']); b.putf('this', CTR, 'n', ld('n')); b.newarr('t', '[I', c(2)); b.putf('this', CTR, 'w', ld('t')); b.ret_(); add('ctrInit', b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
b = I(CTR, '<init>', ['I', 'Z'], 'V', ['n', 'f']); b.putf('this', CTR, 'n', ld('n')); b.ret_(); add('ctrInitNoW', b, 'REJECT [NULLABLE_FIELD')
b = I(CTR, 'next', [], 'I'); b.getf('v', 'this', CTR, 'n', 'I'); b.assign('r', bi('iadd', ld('v'), c(1))); b.putf('this', CTR, 'n', ld('r')); b.ret_(ld('r')); add('ctrNext', b, "ACCEPT reads=['this'] writes=['this'] ret=value cw")
b = I(CTR, 'getW', [], '[I'); b.getf('t', 'this', CTR, 'w', '[I'); b.ret_(ld('t')); add('ctrGetW', b, 'REJECT [ALIAS_RETURN')
b = S('tickCha', [tCtr], 'I', ['c']); b.call('p.Ctr#next()I', [ld('c')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add('tickCha', b, "ACCEPT reads=['c'] writes=['c'] ret=value cw")
b = S('tickExact', [tCtr], 'I', ['c']); b.call('p.Ctr#next()I', [ld('c')], dispatch='exact', dst='r', ret='I'); b.ret_(ld('r')); add('tickExact', b, "ACCEPT reads=['c'] writes=['c'] ret=value cw")
b = S('makeCtr', ['I'], tCtr, ['n']); b.new('t', CTR); b.call('p.Ctr#<init>(I)V', [ld('t'), ld('n')]); b.ret_(ld('t')); add('makeCtr', b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
# the footprint: two leaf objects that are one
b = S('copyCtr', [tCtr, tCtr], 'V', ['a', 'b']); b.getf('x', 'b', CTR, 'n', 'I'); b.putf('a', CTR, 'n', ld('x')); b.ret_(); add('copyCtr', b, "ACCEPT reads=['b'] writes=['a'] ret=void cw")
b = S('callCopyCtrSame', [tCtr], 'V', ['a']); b.call('p.G#copyCtr(Lp/Ctr;Lp/Ctr;)V', [ld('a'), ld('a')]); b.ret_(); add('callCopyCtrSame', b, 'REJECT [ALIAS_ARGS')
b = S('callCopyCtrTwo', [tCtr, tCtr], 'V', ['a', 'b']); b.call('p.G#copyCtr(Lp/Ctr;Lp/Ctr;)V', [ld('a'), ld('b')]); b.ret_(); add('callCopyCtrTwo', b, "ACCEPT reads=['b'] writes=['a'] ret=void cw")
b = S('storeTwoCtr', [tCtr, tCtr], 'V', ['a', 'b']); b.putf('a', CTR, 'n', c(1)); b.putf('b', CTR, 'n', c(2)); b.ret_(); add('storeTwoCtr', b, "ACCEPT reads=[] writes=['a', 'b'] ret=void cw")
# a final class that names a leaf class through a field: the word is listed though the method never touches the field
b = S('frameK', [tFrame], 'I', ['f']); b.getf('r', 'f', FRAME, 'k', 'I'); b.ret_(ld('r')); add('frameK', b, "ACCEPT reads=['f'] writes=[] ret=value cw")
b = S('outerZ', [tOuter], 'I', ['o']); b.getf('r', 'o', OUTER, 'z', 'I'); b.ret_(ld('r')); add('outerZ', b, "ACCEPT reads=['o'] writes=[] ret=value cw")
b = S('storeCtr', [tFrame, 'I'], 'V', ['f', 'n']); b.new('t', CTR); b.call('p.Ctr#<init>(I)V', [ld('t'), ld('n')]); b.putf('f', FRAME, 'c', ld('t')); b.ret_(); add('storeCtr', b, "ACCEPT reads=[] writes=['f'] ret=void cw")
b = S('storeCtrTwice', [tFrame, tFrame, 'I'], 'V', ['f', 'g', 'n']); b.new('t', CTR); b.call('p.Ctr#<init>(I)V', [ld('t'), ld('n')]); b.putf('f', FRAME, 'c', ld('t')); b.putf('g', FRAME, 'c', ld('t')); b.ret_(); add('storeCtrTwice', b, 'REJECT [ALIAS_STORE')
b = S('storeParamCtr', [tFrame, tCtr], 'V', ['f', 'c']); b.putf('f', FRAME, 'c', ld('c')); b.ret_(); add('storeParamCtr', b, 'REJECT [ALIAS_STORE')
b = S('retCtrField', [tFrame], tCtr, ['f']); b.getf('t', 'f', FRAME, 'c', tCtr); b.ret_(ld('t')); add('retCtrField', b, 'REJECT [ALIAS_RETURN')
b = S('setFieldCtr', [tFrame, 'I'], 'V', ['f', 'v']); b.getf('t', 'f', FRAME, 'c', tCtr); b.putf('t', CTR, 'n', ld('v')); b.ret_(); add('setFieldCtr', b, "ACCEPT reads=['f'] writes=['f'] ret=void cw")
# the activation names a leaf class through a callee, directly or not; or through a local alone
b = S('ctrSumNew', ['I'], 'I', ['n']); b.new('t', CTR); b.call('p.Ctr#<init>(I)V', [ld('t'), ld('n')]); b.getf('r', 't', CTR, 'n', 'I'); b.ret_(ld('r')); add('ctrSumNew', b, 'ACCEPT reads=[] writes=[] ret=value cw')
b = S('callsInside', ['I'], 'I', ['n']); b.call('p.G#ctrSumNew(I)I', [ld('n')], dst='r', ret='I'); b.ret_(ld('r')); add('callsInside', b, 'ACCEPT reads=[] writes=[] ret=value cw')
b = S('callsInsideDeep', ['I'], 'I', ['n']); b.call('p.G#callsInside(I)I', [ld('n')], dst='r', ret='I'); b.ret_(ld('r')); add('callsInsideDeep', b, 'ACCEPT reads=[] writes=[] ret=value cw')
b = S('localNull', ['I'], 'I', ['n']); b.local('t', tCtr); b.assign('t', null(tCtr), tCtr); b.ret_(ld('n')); add('localNull', b, 'ACCEPT reads=[] writes=[] ret=value cw')
b = S('scalarOnly', ['I'], 'I', ['n']); b.ret_(ld('n')); add('scalarOnly', b, 'ACCEPT reads=[] writes=[] ret=value !cw')
b = S('finalOnly', [tBox, 'I'], 'V', ['b', 'v']); b.putf('b', BOX, 'x', ld('v')); b.ret_(); add('finalOnly', b, "ACCEPT reads=[] writes=['b'] ret=void !cw")
# a class that has an analysed subclass that overrides nothing: the call is `cha` with one target, and the checker refuses the class
b = I(ACC, 'next', [], 'I'); b.getf('v', 'this', ACC, 'n', 'I'); b.ret_(ld('v')); add('accNext', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Acc;')
b = S('tickAcc', [tAcc], 'I', ['c']); b.call('p.Acc#next()I', [ld('c')], dispatch='cha', dst='r', ret='I'); b.ret_(ld('r')); add('tickAcc', b, 'REJECT [UNSUPPORTED_TYPE:Lp/Acc;')
# a leaf class whose fields are final scalars is a value class
b = I(LPT, '<init>', ['I', 'I'], 'V', ['x', 'y']); b.putf('this', LPT, 'x', ld('x')); b.putf('this', LPT, 'y', ld('y')); b.ret_(); add('lptInit', b, 'ACCEPT reads=[] writes=[] ret=fresh cw')
b = S('sumLPt', [tLPt], 'I', ['p']); b.getf('a', 'p', LPT, 'x', 'I'); b.getf('c2', 'p', LPT, 'y', 'I'); b.assign('r', bi('iadd', ld('a'), ld('c2'))); b.ret_(ld('r')); add('sumLPt', b, "ACCEPT reads=['p'] writes=[] ret=value cw")
b = S('retLPt', [tLPt], tLPt, ['p']); b.ret_(ld('p')); add('retLPt', b, 'ACCEPT reads=[] writes=[] ret=value cw')
b = S('setLPt', [tLWrap, tLPt], 'V', ['w', 'p']); b.putf('w', LWRAP, 'pt', ld('p')); b.ret_(); add('setLPt', b, "ACCEPT reads=[] writes=['w'] ret=void cw")
b = S('setLPtTwice', [tLWrap, tLWrap, tLPt], 'V', ['w', 'v', 'p']); b.putf('w', LWRAP, 'pt', ld('p')); b.putf('v', LWRAP, 'pt', ld('p')); b.ret_(); add('setLPtTwice', b, "ACCEPT reads=[] writes=['w', 'v'] ret=void cw")
b = S('setLPtX', [tLPt], 'V', ['p']); b.putf('p', LPT, 'x', c(1)); b.ret_(); add('setLPtX', b, 'REJECT [NULLABLE_FIELD')
b = I(LPT, '<init>', ['I', tLWrap], 'V', ['x', 'w']); b.putf('w', LWRAP, 'pt', ld('this')); b.putf('this', LPT, 'x', ld('x')); b.putf('this', LPT, 'y', c(1)); b.ret_(); add('lptLeakFirst', b, 'REJECT [NULLABLE_FIELD')
b = I(LPT, '<init>', ['I', tLWrap, 'J'], 'V', ['x', 'w', 'z']); b.putf('this', LPT, 'x', ld('x')); b.putf('this', LPT, 'y', c(1)); b.putf('w', LWRAP, 'pt', ld('this')); b.ret_(); add('lptLeakLast', b, "ACCEPT reads=[] writes=['w'] ret=fresh cw")

def build():
    methods = [m for m, _ in M.values()]
    return doc(methods, CLASSES), {m['id']: e for m, e in M.values()}
if __name__ == '__main__':
    import json
    d, exp = build()
    print(len(d['methods']), 'methods')
