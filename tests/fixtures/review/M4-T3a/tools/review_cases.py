"""The IR of the reviewer's fixtures of tests/fixtures/review/M4-T3a, written with the author's builder (docs/notes/ownership-m4/irdsl.py).

One document per fixture file (the files share the package `review` and the class names Pt, Wrap, Box, Cell, as fixtures may:
each file is compiled alone). Every statement mirrors the source of the fixture, in the forms of docs/ir-spec.md L30 to L35
(the checks before a heap read, a store and an instance call as L23, L24, L32 and L34 write them). The method ids are the
fixture ids of docs/fixture-format.md section 8, so that the judge can match them with the header parts."""
from irdsl import *

tPt, tWrap, tBox, tCell = cdesc('review.Pt'), cdesc('review.Wrap'), cdesc('review.Box'), cdesc('review.Cell')
PT, WRAP, BOX, CELL = 'review.Pt', 'review.Wrap', 'review.Box', 'review.Cell'

def value_classes():
    return [klass(PT, 'final', [('x', 'I', True)]), klass(WRAP, 'final', [('pt', tPt, False), ('n', 'I', False)])]
def owned_classes():
    return [klass(BOX, 'final', [('x', 'I', False), ('w', '[I', False)]), klass(CELL, 'final', [('b', tBox, False), ('k', 'I', False)])]

def S(cls, name, params, ret, pnames): return MB(cls, name, params, ret, static=True, pnames=pnames)
def I(cls, name, params, ret, pnames): return MB(cls, name, params, ret, static=False, pnames=pnames)

def value_ctor_leak():
    """ValueCtorLeak.java"""
    G = 'review.ValueCtorLeak'; ms = []
    b = S(G, 'id', [tPt], tPt, ['p']); b.ret_(ld('p')); ms.append(b.done())
    b = S(G, 'setPt', [tWrap, tPt], 'V', ['w', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w) { w.pt = this; this.x = v; }
    b = I(PT, '<init>', ['I', tWrap], 'V', ['v', 'w']); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'x', ld('v')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, int z) { Pt q = ValueCtorLeak.id(this); this.x = v; w.pt = q; }
    b = I(PT, '<init>', ['I', tWrap, 'I'], 'V', ['v', 'w', 'z']); b.call(G + '#id(Lreview/Pt;)Lreview/Pt;', [ld('this')], dst='q', ret=tPt); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('q')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, int[] z) { ValueCtorLeak.setPt(w, this); this.x = v; }
    b = I(PT, '<init>', ['I', tWrap, '[I'], 'V', ['v', 'w', 'z']); b.call(G + '#setPt(Lreview/Wrap;Lreview/Pt;)V', [ld('w'), ld('this')]); b.putf('this', PT, 'x', ld('v')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, long z) { this.x = v; w.pt = this; }
    b = I(PT, '<init>', ['I', tWrap, 'J'], 'V', ['v', 'w', 'z']); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.ret_(); ms.append(b.done())
    # static int readBack(Wrap w, int v) { Pt q = new Pt(v, w); return w.pt.x; }
    b = S(G, 'readBack', [tWrap, 'I'], 'I', ['w', 'v']); b.new('q', PT); b.call(PT + '#<init>(ILreview/Wrap;)V', [ld('q'), ld('v'), ld('w')]); b.getf('t', 'w', WRAP, 'pt', tPt); b.getf('r', 't', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # static int readAfter(Wrap w, int v) { Pt q = new Pt(v, w, 0L); return w.pt.x + q.x; }
    b = S(G, 'readAfter', [tWrap, 'I'], 'I', ['w', 'v']); b.new('q', PT); b.call(PT + '#<init>(ILreview/Wrap;J)V', [ld('q'), ld('v'), ld('w'), c(0, 'J')]); b.getf('t', 'w', WRAP, 'pt', tPt); b.getf('r', 't', PT, 'x', 'I'); b.getf('s', 'q', PT, 'x', 'I'); b.assign('u', bi('iadd', ld('r'), ld('s'))); b.ret_(ld('u')); ms.append(b.done())
    return doc(ms, value_classes())

def value_init_leak():
    """ValueInitLeak.kt: class Pt(w: Wrap) { init { w.pt = this }; @JvmField val x: Int = 5 }"""
    ms = []
    b = I(PT, '<init>', [tWrap], 'V', ['w']); b.nn('w'); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'x', c(5)); b.ret_(); ms.append(b.done())
    return doc(ms, value_classes())

def value_ctor_other():
    """ValueCtorOther.asm"""
    G = 'review.ValueCtorOther'; ms = []
    # Pt(int v) { this.x = v; }
    b = I(PT, '<init>', ['I'], 'V', ['v']); b.putf('this', PT, 'x', ld('v')); b.ret_(); ms.append(b.done())
    # Pt(Pt o) { o.x = 7; this.x = 0; }   -- a final field of another instance, written in a constructor of its class
    b = I(PT, '<init>', [tPt], 'V', ['o']); b.putf('o', PT, 'x', c(7)); b.putf('this', PT, 'x', c(0)); b.ret_(); ms.append(b.done())
    # Pt(Wrap w) { this.x = 1; w.pt = this; this.x = 2; }   -- a final field written twice, around a leak
    b = I(PT, '<init>', [tWrap], 'V', ['w']); b.putf('this', PT, 'x', c(1)); b.putf('w', WRAP, 'pt', ld('this')); b.putf('this', PT, 'x', c(2)); b.ret_(); ms.append(b.done())
    # static int g(Wrap w, Pt p) { w.pt = p; new Pt(p); return w.pt.x; }
    b = S(G, 'g', [tWrap, tPt], 'I', ['w', 'p']); b.putf('w', WRAP, 'pt', ld('p')); b.new('t', PT); b.call(PT + '#<init>(Lreview/Pt;)V', [ld('t'), ld('p')]); b.getf('q', 'w', WRAP, 'pt', tPt); b.getf('r', 'q', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # static int h(Wrap w) { new Pt(w); return w.pt.x; }
    b = S(G, 'h', [tWrap], 'I', ['w']); b.new('t', PT); b.call(PT + '#<init>(Lreview/Wrap;)V', [ld('t'), ld('w')]); b.getf('q', 'w', WRAP, 'pt', tPt); b.getf('r', 'q', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # static int shared(Wrap w, Pt p) { return w.pt.x + p.x; }   -- reads only: the sharing of a value is harmless
    b = S(G, 'shared', [tWrap, tPt], 'I', ['w', 'p']); b.getf('q', 'w', WRAP, 'pt', tPt); b.getf('r', 'q', PT, 'x', 'I'); b.getf('s', 'p', PT, 'x', 'I'); b.assign('u', bi('iadd', ld('r'), ld('s'))); b.ret_(ld('u')); ms.append(b.done())
    return doc(ms, value_classes())

def write_back_index():
    """WriteBackIndex.java"""
    G = 'review.WriteBackIndex'; ms = []
    # static int fill9(int[] a) { a[0] = 9; return 1; }
    b = S(G, 'fill9', ['[I'], 'I', ['a']); b.astore('a', c(0), c(9)); b.ret_(c(1)); ms.append(b.done())
    # static void viaIndexLocal(int[][] m, int x) { int[] t = m[x & 1]; x = fill9(t); }
    b = S(G, 'viaIndexLocal', ['[[I', 'I'], 'V', ['m', 'x']); b.aload('t', 'm', bi('iand', ld('x'), c(1)), '[I'); b.call(G + '#fill9([I)I', [ld('t')], dst='x', ret='I'); b.ret_(); ms.append(b.done())
    # static void twoLevels(int[][][] z, int i, int j) { int[] t = z[i][j]; i = fill9(t); j = i; }
    b = S(G, 'twoLevels', ['[[[I', 'I', 'I'], 'V', ['z', 'i', 'j']); b.aload('r', 'z', ld('i'), '[[I'); b.aload('t', 'r', ld('j'), '[I'); b.call(G + '#fill9([I)I', [ld('t')], dst='i', ret='I'); b.assign('j', ld('i')); b.ret_(); ms.append(b.done())
    # static void moveThenCall(int[][] m, int x) { int[] t = new int[2]; m[x & 1] = t; x = fill9(t); }
    b = S(G, 'moveThenCall', ['[[I', 'I'], 'V', ['m', 'x']); b.newarr('t', '[I', c(2)); b.nn('m'); b.idx('m', bi('iand', ld('x'), c(1))); b.emit({'k': 'store', 'place': elem('m', bi('iand', ld('x'), c(1))), 'value': ld('t')}); b.call(G + '#fill9([I)I', [ld('t')], dst='x', ret='I'); b.ret_(); ms.append(b.done())
    # static int usedAfter(int[][] m, int x) { int[] t = m[x & 1]; x = fill9(t); t[1] = 2; return x; }
    b = S(G, 'usedAfter', ['[[I', 'I'], 'I', ['m', 'x']); b.aload('t', 'm', bi('iand', ld('x'), c(1)), '[I'); b.call(G + '#fill9([I)I', [ld('t')], dst='x', ret='I'); b.astore('t', c(1), c(2)); b.ret_(ld('x')); ms.append(b.done())
    # static void resetRow(int[][] m) { m[0] = new int[2]; }
    b = S(G, 'resetRow', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(2)); b.nn('m'); b.idx('m', c(0)); b.emit({'k': 'store', 'place': elem('m', c(0)), 'value': ld('t')}); b.ret_(); ms.append(b.done())
    # static void callKills(int[][] m) { int[] t = m[0]; resetRow(m); t[0] = 1; }
    b = S(G, 'callKills', ['[[I'], 'V', ['m']); b.aload('t', 'm', c(0), '[I'); b.call(G + '#resetRow([[I)V', [ld('m')]); b.astore('t', c(0), c(1)); b.ret_(); ms.append(b.done())
    return doc(ms, [])

def ctor_fields():
    """CtorFields.java"""
    G = 'review.CtorFields'; ms = []
    # int helper() { return this.w.length; }
    b = I(BOX, 'helper', [], 'I', []); b.getf('t', 'this', BOX, 'w', '[I'); b.nn('t'); b.assign('r', alen('t')); b.ret_(ld('r')); ms.append(b.done())
    # Box(int x, int n) { this.x = x; this.w = new int[n]; }
    b = I(BOX, '<init>', ['I', 'I'], 'V', ['x', 'n']); b.putf('this', BOX, 'x', ld('x')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # Box(int n) { int[] t = this.w; this.x = t.length; this.w = new int[n]; }
    b = I(BOX, '<init>', ['I'], 'V', ['n']); b.getf('t', 'this', BOX, 'w', '[I'); b.nn('t'); b.assign('l', alen('t')); b.putf('this', BOX, 'x', ld('l')); b.newarr('u', '[I', ld('n')); b.putf('this', BOX, 'w', ld('u')); b.ret_(); ms.append(b.done())
    # Box(long n) { this.x = (int) n; }
    b = I(BOX, '<init>', ['J'], 'V', ['n']); b.assign('v', {'k': 'conv', 'op': 'l2i', 'arg': ld('n')}); b.putf('this', BOX, 'x', ld('v')); b.ret_(); ms.append(b.done())
    # Box(boolean f) { int h = this.helper(); this.w = new int[1]; }
    b = I(BOX, '<init>', ['Z'], 'V', ['f']); b.call(BOX + '#helper()I', [ld('this')], dispatch='exact', dst='h', ret='I', recv_nn=False); b.newarr('u', '[I', c(1)); b.putf('this', BOX, 'w', ld('u')); b.ret_(); ms.append(b.done())
    # Box(byte f) { this.w = new int[1]; int h = this.helper(); }
    b = I(BOX, '<init>', ['B'], 'V', ['f']); b.newarr('u', '[I', c(1)); b.putf('this', BOX, 'w', ld('u')); b.call(BOX + '#helper()I', [ld('this')], dispatch='exact', dst='h', ret='I', recv_nn=False); b.ret_(); ms.append(b.done())
    # Box(char c, int n) { if (c != 0) { this.w = new int[n]; } }
    b = I(BOX, '<init>', ['C', 'I'], 'V', ['c', 'n'])
    def arm(): b.newarr('u', '[I', ld('n')); b.putf('this', BOX, 'w', ld('u'))
    b.if_(cmp_('icmpne', ld('c'), c(0)), arm, None); b.ret_(); ms.append(b.done())
    # static void set(Box b, int c) { int[] t = null; if (c > 0) t = new int[1]; b.w = t; }
    b = S(G, 'set', [tBox, 'I'], 'V', ['b', 'c']); b.local('t', '[I'); b.assign('t', null('[I'), '[I'); b.if_(cmp_('icmpgt', ld('c'), c(0)), lambda: b.newarr('t', '[I', c(1)), None); b.putf('b', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    return doc(ms, owned_classes())

def ctor_receiver():
    """CtorReceiver.java"""
    G = 'review.CtorReceiver'; ms = []
    # Box(int x, int n) { this.x = x; this.w = new int[n]; }
    b = I(BOX, '<init>', ['I', 'I'], 'V', ['x', 'n']); b.putf('this', BOX, 'x', ld('x')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # Box(int n) { this(n, n); this.x = 2; }
    b = I(BOX, '<init>', ['I'], 'V', ['n']); b.call(BOX + '#<init>(II)V', [ld('this'), ld('n'), ld('n')]); b.putf('this', BOX, 'x', c(2)); b.ret_(); ms.append(b.done())
    # Box(Cell c, int n) { c.b = this; this.w = new int[n]; }
    b = I(BOX, '<init>', [tCell, 'I'], 'V', ['c', 'n']); b.putf('c', CELL, 'b', ld('this')); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # static int useAfter(int n) { Box t = new Box(n, n); t.x = 1; return t.w.length + t.x; }
    b = S(G, 'useAfter', ['I'], 'I', ['n']); b.new('t', BOX); b.call(BOX + '#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.putf('t', BOX, 'x', c(1)); b.getf('u', 't', BOX, 'w', '[I'); b.nn('u'); b.assign('l', alen('u')); b.getf('v', 't', BOX, 'x', 'I'); b.assign('r', bi('iadd', ld('l'), ld('v'))); b.ret_(ld('r')); ms.append(b.done())
    # static void moveAfter(Cell c, int n) { Box t = new Box(n, n); c.b = t; t.x = 2; }
    b = S(G, 'moveAfter', [tCell, 'I'], 'V', ['c', 'n']); b.new('t', BOX); b.call(BOX + '#<init>(II)V', [ld('t'), ld('n'), ld('n')]); b.putf('c', CELL, 'b', ld('t')); b.putf('t', BOX, 'x', c(2)); b.ret_(); ms.append(b.done())
    # static int chainThenWrite(int n) { Box t = new Box(n); return t.x; }
    b = S(G, 'chainThenWrite', ['I'], 'I', ['n']); b.new('t', BOX); b.call(BOX + '#<init>(I)V', [ld('t'), ld('n')]); b.getf('v', 't', BOX, 'x', 'I'); b.ret_(ld('v')); ms.append(b.done())
    # static void leakStore(Cell c, int n) { new Box(c, n); }
    b = S(G, 'leakStore', [tCell, 'I'], 'V', ['c', 'n']); b.new('t', BOX); b.call(BOX + '#<init>(Lreview/Cell;I)V', [ld('t'), ld('c'), ld('n')]); b.ret_(); ms.append(b.done())
    return doc(ms, owned_classes())

def store_reads():
    """StoreReads.java"""
    G = 'review.StoreReads'; ms = []
    # static void setLen(int[] a, int[] b) { a[0] = b.length; }
    b = S(G, 'setLen', ['[I', '[I'], 'V', ['a', 'b']); b.nn('b'); b.astore('a', c(0), alen('b')); b.ret_(); ms.append(b.done())
    # static void setLenIdx(int[] a, int[] b, int v) { a[b.length & 1] = v; }
    b = S(G, 'setLenIdx', ['[I', '[I', 'I'], 'V', ['a', 'b', 'v']); b.nn('b'); b.astore('a', bi('iand', alen('b'), c(1)), ld('v')); b.ret_(); ms.append(b.done())
    # static void callSame(int[] a) { setLen(a, a); }
    b = S(G, 'callSame', ['[I'], 'V', ['a']); b.call(G + '#setLen([I[I)V', [ld('a'), ld('a')]); b.ret_(); ms.append(b.done())
    # static void callTwo(int[] a, int[] b) { setLenIdx(a, b, 3); }
    b = S(G, 'callTwo', ['[I', '[I'], 'V', ['a', 'b']); b.call(G + '#setLenIdx([I[II)V', [ld('a'), ld('b'), c(3)]); b.ret_(); ms.append(b.done())
    return doc(ms, [])

def calls():
    """Calls.java"""
    G = 'review.Calls'; ms = []
    b = S(G, 'writeX', [tBox, '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.aload('v', 'a', c(0)); b.ret_(); ms.append(b.done())
    b = S(G, 'writeBoth', [tBox, '[I'], 'V', ['b', 'a']); b.putf('b', BOX, 'x', c(1)); b.astore('a', c(0), c(2)); b.ret_(); ms.append(b.done())
    for name, callee in (('interiorWriteX', 'writeX'), ('interiorWriteBoth', 'writeBoth')):
        b = S(G, name, [tBox], 'V', ['b']); b.getf('t', 'b', BOX, 'w', '[I'); b.call(G + '#%s(Lreview/Box;[I)V' % callee, [ld('b'), ld('t')]); b.ret_(); ms.append(b.done())
    b = S(G, 'evenPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n'])
    b.if_(cmp_('icmple', ld('n'), c(0)), lambda: b.ret_(), None); b.assign('m1', bi('isub', ld('n'), c(1)))
    b.call(G + '#oddPair([I[II)V', [ld('a'), ld('b'), ld('m1')]); b.ret_(); ms.append(b.done())
    b = S(G, 'oddPair', ['[I', '[I', 'I'], 'V', ['a', 'b', 'n'])
    b.if_(cmp_('icmple', ld('n'), c(0)), lambda: b.ret_(), None); b.aload('v', 'b', c(0)); b.astore('a', c(0), bi('iadd', ld('v'), c(1))); b.assign('m1', bi('isub', ld('n'), c(1)))
    b.call(G + '#evenPair([I[II)V', [ld('a'), ld('b'), ld('m1')]); b.ret_(); ms.append(b.done())
    b = S(G, 'callEvenSame', ['[I'], 'V', ['a']); b.call(G + '#evenPair([I[II)V', [ld('a'), ld('a'), c(3)]); b.ret_(); ms.append(b.done())
    b = S(G, 'fillRec', ['[I', 'I'], 'V', ['a', 'i'])
    b.nn('a'); b.assign('n', alen('a')); b.if_(cmp_('icmpge', ld('i'), ld('n')), lambda: b.ret_(), None)
    b.astore('a', ld('i'), ld('i')); b.assign('j', bi('iadd', ld('i'), c(1))); b.call(G + '#fillRec([II)V', [ld('a'), ld('j')]); b.ret_(); ms.append(b.done())
    for name, nxt, writes in (('tri1', 'tri2', True), ('tri2', 'tri3', False), ('tri3', 'tri1', False)):
        b = S(G, name, ['[I', '[I', 'I'], 'V', ['a', 'b', 'n'])
        b.if_(cmp_('icmple', ld('n'), c(0)), lambda: b.ret_(), None)
        if writes: b.aload('v', 'b', c(0)); b.astore('a', c(0), bi('iadd', ld('v'), c(1)))
        b.assign('m1', bi('isub', ld('n'), c(1))); b.call(G + '#%s([I[II)V' % nxt, [ld('a'), ld('b'), ld('m1')]); b.ret_(); ms.append(b.done())
    for k in (1, 2, 3):
        b = S(G, 'callTri%dSame' % k, ['[I'], 'V', ['a']); b.call(G + '#tri%d([I[II)V' % k, [ld('a'), ld('a'), c(3)]); b.ret_(); ms.append(b.done())
    return doc(ms, owned_classes())

def paths():
    """Paths.java"""
    G = 'review.Paths'; ms = []
    b = S(G, 'moveThenWrite', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(4)); b.nn('m'); b.idx('m', c(0)); b.emit({'k': 'store', 'place': elem('m', c(0)), 'value': ld('t')}); b.astore('t', c(0), c(1)); b.ret_(); ms.append(b.done())
    b = S(G, 'retRow', ['[[I'], '[I', ['m']); b.aload('t', 'm', c(0), '[I'); b.ret_(ld('t')); ms.append(b.done())
    b = S(G, 'moveTwice', ['[[I'], 'V', ['m']); b.newarr('t', '[I', c(4))
    for i in (0, 1): b.nn('m'); b.idx('m', c(i)); b.emit({'k': 'store', 'place': elem('m', c(i)), 'value': ld('t')})
    b.ret_(); ms.append(b.done())
    b = S(G, 'may', ['[I', 'Z'], 'I', ['a', 'c']); b.local('t', '[I')
    b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: b.assign('t', ld('a'), '[I'), lambda: b.assign('t', null('[I'), '[I'))
    b.aload('r', 't', c(0)); b.ret_(ld('r')); ms.append(b.done())
    b = S(G, 'lenRow', ['[[I', '[[I'], 'V', ['m', 'n']); b.aload('t', 'm', c(0), '[I'); b.nn('t'); b.aload('u', 'n', bi('iand', alen('t'), c(1)), '[I'); b.astore('u', c(0), c(1)); b.ret_(); ms.append(b.done())
    return doc(ms, [])

# ---------------------------------------------------------------- round 2 (the receiver of a value class: rules 4 and 5, the flag L; this(...) after a store)
tSeg, tHold, tLate = cdesc('review.Seg'), cdesc('review.Hold'), cdesc('review.Late')
SEG, HOLD, LATE = 'review.Seg', 'review.Hold', 'review.Late'
def pt2(): return klass(PT, 'final', [('x', 'I', True), ('y', 'I', True)])
def seg(): return klass(SEG, 'final', [('a', tPt, True), ('b', tPt, True)])
def wrap(): return klass(WRAP, 'final', [('pt', tPt, False), ('n', 'I', False)])

def value_leave_routes():
    """ValueLeaveRoutes.java"""
    G = 'review.ValueLeaveRoutes'; ms = []
    SEGINIT = SEG + '#<init>(Lreview/Pt;Lreview/Pt;)V'
    def new_seg(b, dst='s'): b.new(dst, SEG); b.call(SEGINIT, [ld(dst), ld('this'), ld('this')])
    def wx(b, v): b.putf('this', PT, 'x', v)
    def wy(b, v): b.putf('this', PT, 'y', v)
    def lk(b, base='w', val='this'): b.putf(base, WRAP, 'pt', ld(val))
    # static int segLeak(Hold h, int v) { new Pt(h, v); return h.s.a.x; }
    b = S(G, 'segLeak', [tHold, 'I'], 'I', ['h', 'v']); b.new('t', PT); b.call(PT + '#<init>(Lreview/Hold;I)V', [ld('t'), ld('h'), ld('v')]); b.getf('s', 'h', HOLD, 's', tSeg); b.getf('a', 's', SEG, 'a', tPt); b.getf('r', 'a', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # static int segAfter(Hold h, int v) { new Pt(h, (long) v); return h.s.a.x + h.s.b.y; }
    b = S(G, 'segAfter', [tHold, 'I'], 'I', ['h', 'v']); b.new('t', PT); b.assign('l', {'k': 'conv', 'op': 'i2l', 'arg': ld('v')}, 'J'); b.call(PT + '#<init>(Lreview/Hold;J)V', [ld('t'), ld('h'), ld('l')])
    b.getf('s', 'h', HOLD, 's', tSeg); b.getf('a', 's', SEG, 'a', tPt); b.getf('r', 'a', PT, 'x', 'I'); b.getf('s2', 'h', HOLD, 's', tSeg); b.getf('bb', 's2', SEG, 'b', tPt); b.getf('q', 'bb', PT, 'y', 'I'); b.assign('u', bi('iadd', ld('r'), ld('q'))); b.ret_(ld('u')); ms.append(b.done())
    # static int holderLeak(Hold h, int v) { new Pt(h, (short) v); return h.w.pt.x; }
    for name, dt, cv in (('holderLeak', 'S', 'i2s'), ('holderAfter', 'B', 'i2b')):
        b = S(G, name, [tHold, 'I'], 'I', ['h', 'v']); b.new('t', PT); b.assign('n', {'k': 'conv', 'op': cv, 'arg': ld('v')}); b.call(PT + '#<init>(Lreview/Hold;%s)V' % dt, [ld('t'), ld('h'), ld('n')])
        b.getf('w', 'h', HOLD, 'w', tWrap); b.getf('p', 'w', WRAP, 'pt', tPt); b.getf('r', 'p', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # static int peekLate(Wrap w, int v) { new Pt(w, v, (short) 0); return w.n; }
    b = S(G, 'peekLate', [tWrap, 'I'], 'I', ['w', 'v']); b.new('t', PT); b.call(PT + '#<init>(Lreview/Wrap;IS)V', [ld('t'), ld('w'), ld('v'), c(0)]); b.getf('r', 'w', WRAP, 'n', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # int peek() { return this.x; }
    b = I(PT, 'peek', [], 'I', []); b.getf('r', 'this', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # Pt(Hold h, int v) { Seg s = new Seg(this, this); this.x = v; this.y = 1; h.s = s; }
    b = I(PT, '<init>', [tHold, 'I'], 'V', ['h', 'v']); new_seg(b); wx(b, ld('v')); wy(b, c(1)); b.putf('h', HOLD, 's', ld('s')); b.ret_(); ms.append(b.done())
    # Pt(Hold h, long v) { this.x = (int) v; this.y = 1; Seg s = new Seg(this, this); h.s = s; }
    b = I(PT, '<init>', [tHold, 'J'], 'V', ['h', 'v']); b.assign('k', {'k': 'conv', 'op': 'l2i', 'arg': ld('v')}); wx(b, ld('k')); wy(b, c(1)); new_seg(b); b.putf('h', HOLD, 's', ld('s')); b.ret_(); ms.append(b.done())
    # Pt(Hold h, short v) { Wrap t = new Wrap(); t.pt = this; this.x = v; this.y = 1; h.w = t; }
    b = I(PT, '<init>', [tHold, 'S'], 'V', ['h', 'v']); b.new('t', WRAP); b.call(WRAP + '#<init>()V', [ld('t')]); lk(b, 't'); wx(b, ld('v')); wy(b, c(1)); b.putf('h', HOLD, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # Pt(Hold h, byte v) { Wrap t = new Wrap(); this.x = v; this.y = 1; t.pt = this; h.w = t; }
    b = I(PT, '<init>', [tHold, 'B'], 'V', ['h', 'v']); b.new('t', WRAP); b.call(WRAP + '#<init>()V', [ld('t')]); wx(b, ld('v')); wy(b, c(1)); lk(b, 't'); b.putf('h', HOLD, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, boolean c) { if (c) { this.x = 2; this.y = 0; w.pt = this; } else { this.x = 1; this.y = 0; } }
    b = I(PT, '<init>', [tWrap, 'Z'], 'V', ['w', 'c']); b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: (wx(b, c(2)), wy(b, c(0)), lk(b)), lambda: (wx(b, c(1)), wy(b, c(0)))); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, char c) { if (c != 0) { this.x = 2; w.pt = this; } else { this.x = 1; } this.y = 0; }
    b = I(PT, '<init>', [tWrap, 'C'], 'V', ['w', 'c']); b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: (wx(b, c(2)), lk(b)), lambda: wx(b, c(1))); wy(b, c(0)); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, int v, short z) { this.x = v; this.y = v; int k = this.peek(); w.n = k; }
    b = I(PT, '<init>', [tWrap, 'I', 'S'], 'V', ['w', 'v', 'z']); wx(b, ld('v')); wy(b, ld('v')); b.call(PT + '#peek()I', [ld('this')], dispatch='exact', dst='k', ret='I', recv_nn=False); b.putf('w', WRAP, 'n', ld('k')); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, int v, byte z) { this.x = v; int k = this.peek(); this.y = k; }
    b = I(PT, '<init>', [tWrap, 'I', 'B'], 'V', ['w', 'v', 'z']); wx(b, ld('v')); b.call(PT + '#peek()I', [ld('this')], dispatch='exact', dst='k', ret='I', recv_nn=False); wy(b, ld('k')); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, int v, char z) { Pt q = this; w.pt = q; this.x = v; this.y = 0; }
    b = I(PT, '<init>', [tWrap, 'I', 'C'], 'V', ['w', 'v', 'z']); b.local('q', tPt); b.assign('q', ld('this'), tPt); lk(b, 'w', 'q'); wx(b, ld('v')); wy(b, c(0)); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, int v, int n) { this.x = v; this.y = 0; for (int i = 0; i < n; i++) { w.pt = this; } }
    b = I(PT, '<init>', [tWrap, 'I', 'I'], 'V', ['w', 'v', 'n']); wx(b, ld('v')); wy(b, c(0)); b.assign('i', c(0))
    def body(lid):
        b.if_(cmp_('icmpge', ld('i'), ld('n')), lambda: b.brk(lid), None); lk(b); b.assign('i', bi('iadd', ld('i'), c(1)))
    b.loop(body); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, long v, int z) { this((int) v, (short) 0); w.pt = this; }
    b = I(PT, '<init>', [tWrap, 'J', 'I'], 'V', ['w', 'v', 'z']); b.assign('k', {'k': 'conv', 'op': 'l2i', 'arg': ld('v')}); b.call(PT + '#<init>(IS)V', [ld('this'), ld('k'), c(0)]); lk(b); b.ret_(); ms.append(b.done())
    # Pt(int v, short z) { this.x = v; this.y = v; }
    b = I(PT, '<init>', ['I', 'S'], 'V', ['v', 'z']); wx(b, ld('v')); wy(b, ld('v')); b.ret_(); ms.append(b.done())
    # Pt(Wrap w, int v) { this(v, (short) 0); }
    b = I(PT, '<init>', [tWrap, 'I'], 'V', ['w', 'v']); b.call(PT + '#<init>(IS)V', [ld('this'), ld('v'), c(0)]); b.ret_(); ms.append(b.done())
    # Seg(Pt a, Pt b) { this.a = a; this.b = b; }
    b = I(SEG, '<init>', [tPt, tPt], 'V', ['a', 'b']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.ret_(); ms.append(b.done())
    # Wrap() { this.pt = new Pt(0, (short) 0); }   (a callee of two constructors)   Hold() { }   (the default builder only; not judged, never called)
    b = I(WRAP, '<init>', [], 'V', []); b.new('p', PT); b.call(PT + '#<init>(IS)V', [ld('p'), c(0), c(0)]); b.putf('this', WRAP, 'pt', ld('p')); b.ret_(); ms.append(b.done())
    b = I(HOLD, '<init>', [], 'V', []); b.ret_(); ms.append(b.done())
    return doc(ms, [pt2(), seg(), wrap(), klass(HOLD, 'final', [('s', tSeg, False), ('w', tWrap, False)])])

def value_final_writes():
    """ValueFinalWrites.asm"""
    G = 'review.ValueFinalWrites'; ms = []
    def caller(name, desc, extra, field):
        b = S(G, name, [tWrap, 'I'], 'I', ['w', 'v']); b.new('t', PT); b.call(PT + '#<init>(%s)V' % desc, [ld('t'), ld('v'), ld('w')] + extra); b.getf('p', 'w', WRAP, 'pt', tPt); b.getf('r', 'p', PT, field, 'I'); b.ret_(ld('r')); ms.append(b.done())
    caller('chainLeak', 'ILreview/Wrap;', [], 'y')
    caller('chainOk', 'ILreview/Wrap;B', [c(0)], 'x')
    caller('freshShared', 'ILreview/Wrap;S', [c(0)], 'x')
    caller('loopWrite', 'ILreview/Wrap;C', [c(0)], 'y')
    # static int otherSeg(Hold h, Seg s, Pt p) { h.s = s; new Seg(p, s); return h.s.a.x; }
    b = S(G, 'otherSeg', [tHold, tSeg, tPt], 'I', ['h', 's', 'p']); b.putf('h', HOLD, 's', ld('s')); b.new('t', SEG); b.call(SEG + '#<init>(Lreview/Pt;Lreview/Seg;)V', [ld('t'), ld('p'), ld('s')])
    b.getf('q', 'h', HOLD, 's', tSeg); b.getf('a', 'q', SEG, 'a', tPt); b.getf('r', 'a', PT, 'x', 'I'); b.ret_(ld('r')); ms.append(b.done())
    # Pt(int v) { this.x = v; }
    b = I(PT, '<init>', ['I'], 'V', ['v']); b.putf('this', PT, 'x', ld('v')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, byte z) { this.x = v; w.pt = this; }
    b = I(PT, '<init>', ['I', tWrap, 'B'], 'V', ['v', 'w', 'z']); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w) { this(v, w, (byte) 0); this.y = 5; }
    b = I(PT, '<init>', ['I', tWrap], 'V', ['v', 'w']); b.call(PT + '#<init>(ILreview/Wrap;B)V', [ld('this'), ld('v'), ld('w'), c(0)]); b.putf('this', PT, 'y', c(5)); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, short z) { Pt t = new Pt(0); w.pt = t; t.x = v; this.x = 0; }
    b = I(PT, '<init>', ['I', tWrap, 'S'], 'V', ['v', 'w', 'z']); b.new('t', PT); b.call(PT + '#<init>(I)V', [ld('t'), c(0)]); b.putf('w', WRAP, 'pt', ld('t')); b.putf('t', PT, 'x', ld('v')); b.putf('this', PT, 'x', c(0)); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, char z) { this.x = v; int i = 0; do { this.y = i; w.pt = this; i++; } while (i < 2); }
    b = I(PT, '<init>', ['I', tWrap, 'C'], 'V', ['v', 'w', 'z']); b.putf('this', PT, 'x', ld('v')); b.assign('i', c(0))
    def body(lid):
        b.putf('this', PT, 'y', ld('i')); b.putf('w', WRAP, 'pt', ld('this')); b.assign('i', bi('iadd', ld('i'), c(1)))
        b.if_(cmp_('icmpge', ld('i'), c(2)), lambda: b.brk(lid), None)
    b.loop(body); b.ret_(); ms.append(b.done())
    # Seg(Pt a, Pt b) { this.a = a; this.b = b; }
    b = I(SEG, '<init>', [tPt, tPt], 'V', ['a', 'b']); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('b')); b.ret_(); ms.append(b.done())
    # Seg(Pt a, Seg o) { o.a = a; this.a = a; this.b = a; }
    b = I(SEG, '<init>', [tPt, tSeg], 'V', ['a', 'o']); b.putf('o', SEG, 'a', ld('a')); b.putf('this', SEG, 'a', ld('a')); b.putf('this', SEG, 'b', ld('a')); b.ret_(); ms.append(b.done())
    return doc(ms, [pt2(), seg(), wrap(), klass(HOLD, 'final', [('s', tSeg, False), ('n', 'I', False)])])

def ctor_chain_before():
    """CtorChainBefore.asm"""
    G = 'review.CtorChainBefore'; ms = []
    # static int boxBefore(int n) { Box b = new Box((long) n); return b.x + b.w.length; }
    b = S(G, 'boxBefore', ['I'], 'I', ['n']); b.new('t', BOX); b.assign('l', {'k': 'conv', 'op': 'i2l', 'arg': ld('n')}, 'J'); b.call(BOX + '#<init>(J)V', [ld('t'), ld('l')])
    b.getf('x', 't', BOX, 'x', 'I'); b.getf('w', 't', BOX, 'w', '[I'); b.nn('w'); b.assign('r', bi('iadd', ld('x'), alen('w'))); b.ret_(ld('r')); ms.append(b.done())
    # static int ptBefore(Wrap w, int v) { Pt q = new Pt((long) v, w); return w.pt.y + q.y; }
    b = S(G, 'ptBefore', [tWrap, 'I'], 'I', ['w', 'v']); b.new('q', PT); b.assign('l', {'k': 'conv', 'op': 'i2l', 'arg': ld('v')}, 'J'); b.call(PT + '#<init>(JLreview/Wrap;)V', [ld('q'), ld('l'), ld('w')])
    b.getf('p', 'w', WRAP, 'pt', tPt); b.getf('r', 'p', PT, 'y', 'I'); b.getf('s', 'q', PT, 'y', 'I'); b.assign('u', bi('iadd', ld('r'), ld('s'))); b.ret_(ld('u')); ms.append(b.done())
    # Box(int n) { this.w = new int[n]; }
    b = I(BOX, '<init>', ['I'], 'V', ['n']); b.newarr('t', '[I', ld('n')); b.putf('this', BOX, 'w', ld('t')); b.ret_(); ms.append(b.done())
    # Box(long n) { this.x = 7; this((int) n); }
    b = I(BOX, '<init>', ['J'], 'V', ['n']); b.putf('this', BOX, 'x', c(7)); b.assign('k', {'k': 'conv', 'op': 'l2i', 'arg': ld('n')}); b.call(BOX + '#<init>(I)V', [ld('this'), ld('k')]); b.ret_(); ms.append(b.done())
    # Pt(int v, Wrap w, byte z) { this.x = v; w.pt = this; }
    b = I(PT, '<init>', ['I', tWrap, 'B'], 'V', ['v', 'w', 'z']); b.putf('this', PT, 'x', ld('v')); b.putf('w', WRAP, 'pt', ld('this')); b.ret_(); ms.append(b.done())
    # Pt(long v, Wrap w) { this.y = 9; this((int) v, w, (byte) 0); }
    b = I(PT, '<init>', ['J', tWrap], 'V', ['v', 'w']); b.putf('this', PT, 'y', c(9)); b.assign('k', {'k': 'conv', 'op': 'l2i', 'arg': ld('v')}); b.call(PT + '#<init>(ILreview/Wrap;B)V', [ld('this'), ld('k'), ld('w'), c(0)]); b.ret_(); ms.append(b.done())
    return doc(ms, [klass(BOX, 'final', [('x', 'I', False), ('w', '[I', False)]), pt2(), wrap()])

def value_init_order():
    """ValueInitOrder.kt"""
    ms = []
    # class Pt(@JvmField val x: Int)
    b = I(PT, '<init>', ['I'], 'V', ['x']); b.putf('this', PT, 'x', ld('x')); b.ret_(); ms.append(b.done())
    # constructor(w: Wrap) : this(1) { w.pt = this }
    b = I(PT, '<init>', [tWrap], 'V', ['w']); b.nn('w'); b.call(PT + '#<init>(I)V', [ld('this'), c(1)]); b.putf('w', WRAP, 'pt', ld('this')); b.ret_(); ms.append(b.done())
    # class Late(w: Wrap) { @JvmField val x: Int = 5; init { w.late = this } }
    b = I(LATE, '<init>', [tWrap], 'V', ['w']); b.nn('w'); b.putf('this', LATE, 'x', c(5)); b.putf('w', WRAP, 'late', ld('this')); b.ret_(); ms.append(b.done())
    return doc(ms, [klass(PT, 'final', [('x', 'I', True)]), klass(LATE, 'final', [('x', 'I', True)]), klass(WRAP, 'final', [('pt', tPt, False), ('late', tLate, False)])])

# ---------------------------------------------------------------- M6-T1e reviewer step (no fixture file: the IR alone, so no golden moves)
def null_uses():
    """Paths#may saw the planted fault nomaybenull until M6-T1a's text, whose check.nonnull refines its maybe-null local (docs/ownership.md
    section 4, the two null refinements). Here a maybe-null local stays where KN4 still refuses it, the value of a row store (NULL_ELEMENTS,
    and the write of the slot) and an unflagged return (NULL_ELEMENTS), beside a tested one that KN4 admits and the heap runs."""
    G = 'review.NullUses'; ms = []
    b = S(G, 'mayStore', ['[[I', '[I', 'Z'], 'V', ['m', 'a', 'c']); b.local('t', '[I')
    b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: b.assign('t', ld('a'), '[I'), lambda: b.assign('t', null('[I'), '[I'))
    b.nn('m'); b.idx('m', c(0)); b.emit({'k': 'store', 'place': elem('m', c(0)), 'value': ld('t')}); b.ret_(); ms.append(b.done())
    b = S(G, 'mayRet', ['Z'], '[I', ['c']); b.local('t', '[I'); b.assign('t', null('[I'), '[I')
    b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: b.newarr('t', '[I', c(1)))
    b.ret_(ld('t')); ms.append(b.done())
    b = S(G, 'mayTested', ['[I', 'Z'], 'I', ['a', 'c']); b.local('t', '[I')
    b.if_(cmp_('icmpne', ld('c'), c(0)), lambda: b.assign('t', ld('a'), '[I'), lambda: b.assign('t', null('[I'), '[I'))
    b.if_(nullcmp('isnull', 't'), lambda: b.ret_(c(-1)))
    b.aload('r', 't', c(0)); b.ret_(ld('r')); ms.append(b.done())
    return doc(ms, [])

FIXTURES = {
    'Calls': calls,
    'Paths': paths,
    'ValueCtorLeak': value_ctor_leak,
    'ValueInitLeak': value_init_leak,
    'ValueCtorOther': value_ctor_other,
    'WriteBackIndex': write_back_index,
    'CtorReceiver': ctor_receiver,
    'CtorFields': ctor_fields,
    'StoreReads': store_reads,
    'ValueLeaveRoutes': value_leave_routes,
    'ValueFinalWrites': value_final_writes,
    'CtorChainBefore': ctor_chain_before,
    'ValueInitOrder': value_init_order,
    'NullUses': null_uses,
}
