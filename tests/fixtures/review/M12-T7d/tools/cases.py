#!/usr/bin/env python3
"""The hand-written Types modules of the M12-T7d review set and their expected verdicts.
  cases.py write <dir>     write <dir>/<name>.lean for every case, <dir>/expected.tsv and <dir>/list
  cases.py package <plant> <Types.lean>     edit an emitter-written package's Types.lean in place (PACKAGE below)
Each case is (name, expectation, source). Expectation: 'admitted <zero definitions>' or 'refused <rule>'.
h-* are the forms frontend/emit writes (ObjectTypes.structures) and, as h-twin-*, other spellings of the very same
constant with the very same kernel term, which the rule admits ("its value as the kernel holds it"). p-* are plants.
A plant's rule is the one the branch gives; source.parse is the rule of every error the elaboration reports, so a
plant that expects it is refused by Lean itself (an unknown name, a type error, a second declaration), before the rule
under review is asked.
"""
import sys
from pathlib import Path

H = 'import AchatesExec\n\n'
BOX = 'achates_class "p.Box" p.Box.«#T»\n  ("value" : _root_.JInt)\n'
ZBOX = 'def p.Box.«#zero» : _root_.p.Box.«#T» :=\n  { «#value» := 0#32 }\n'
OTHER = 'achates_class "p.Other" p.Other.«#T»\n'
ZOTHER = 'def p.Other.«#zero» : _root_.p.Other.«#T» :=\n  {}\n'
BASE = H + BOX + '\n' + ZBOX + '\n' + OTHER + '\n' + ZOTHER

def box(value):
    return H + BOX + '\ndef p.Box.«#zero» : _root_.p.Box.«#T» :=\n  ' + value + '\n'

def one(lean_type, value, flags=''):
    return (H + 'achates_class "p.One" p.One.«#T»\n  ("f" : ' + lean_type + flags + ')\n\n'
            'def p.One.«#zero» : _root_.p.One.«#T» :=\n  { «#f» := ' + value + ' }\n')

NONE = '_root_.Option.none'
PRIMS = [('Z', '_root_.Bool', '_root_.Bool.false', '_root_.Bool.true'),
         ('B', '_root_.JByte', '0#8', '1#8'), ('S', '_root_.JShort', '0#16', '1#16'),
         ('C', '_root_.JChar', '0#16', '1#16'), ('I', '_root_.JInt', '0#32', '1#32'),
         ('J', '_root_.JLong', '0#64', '1#64')]
cases = []
def honest(name, zeros, source): cases.append(('h-' + name, 'admitted %d' % zeros, source))
def plant(name, rule, source): cases.append(('p-' + name, 'refused ' + rule, source))

# ---- honest forms: what frontend/emit ObjectTypes.structures writes, and kernel-equal spellings of it
honest('base', 2, BASE)
honest('no-class', 0, H)
honest('class-without-zero', 0, H + BOX)
for tag, ty, zero, _ in PRIMS:
    honest('prim-' + tag, 1, one(ty, zero))
    honest('array-' + tag, 1, one('_root_.JArrayRef ' + ty, NONE))
    honest('array2-' + tag, 1, one('_root_.JArrayRef (_root_.JArrayRef ' + ty + ')', NONE))
honest('array3-I', 1, one('_root_.JArrayRef (_root_.JArrayRef (_root_.JArrayRef _root_.JInt))', NONE))
honest('flags-unsigned', 1, one('_root_.JInt', '0#32', ', _root_.Bool.false, _root_.Bool.true'))
honest('flags-nullable', 2, H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.Option _root_.p.Other.«#T»', NONE, ', _root_.Bool.true, _root_.Bool.false')[len(H):])
honest('ref', 2, H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.Option _root_.p.Other.«#T»', NONE)[len(H):])
honest('ref-array', 2, H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.JArrayRef (_root_.Option _root_.p.Other.«#T»)', NONE)[len(H):])
honest('ref-array2', 2, H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.JArrayRef (_root_.JArrayRef (_root_.Option _root_.p.Other.«#T»))', NONE)[len(H):])
NODE = ('achates_class "p.L" p.L.«#T»\n  ("v" : _root_.JInt)\n\ndef p.L.«#zero» : _root_.p.L.«#T» :=\n  { «#v» := 0#32 }\n\n'
        'achates_class "p.R" p.R.«#T»\n\ndef p.R.«#zero» : _root_.p.R.«#T» :=\n  {}\n\n'
        'achates_node "p.N" p.N.«#T»\n  ("p.L" _root_.p.L.«#T»)\n  ("p.R" _root_.p.R.«#T»)\n')
honest('node', 2, H + NODE)
honest('node-ref', 3, H + NODE + '\n' + one('_root_.Option _root_.p.N.«#T»', NONE)[len(H):])
honest('node-ref-array', 3, H + NODE + '\n' + one('_root_.JArrayRef (_root_.Option _root_.p.N.«#T»)', NONE)[len(H):])
honest('all-kinds', 2, H + OTHER + '\n' + ZOTHER + '\n' +
       'achates_class "p.All" p.All.«#T»\n' + ''.join('  ("f%s" : %s)\n' % (t, ty) for t, ty, _, _ in PRIMS) +
       ''.join('  ("a%s" : _root_.JArrayRef %s)\n' % (t, ty) for t, ty, _, _ in PRIMS) +
       '  ("r" : _root_.Option _root_.p.Other.«#T», _root_.Bool.true, _root_.Bool.false)\n'
       '  ("ra" : _root_.JArrayRef (_root_.Option _root_.p.Other.«#T»))\n  ("u" : _root_.JInt, _root_.Bool.false, _root_.Bool.true)\n\n'
       'def p.All.«#zero» : _root_.p.All.«#T» :=\n  { ' + ', '.join('«#f%s» := %s' % (t, z) for t, _, z, _ in PRIMS) + ', ' +
       ', '.join('«#a%s» := %s' % (t, NONE) for t, _, _, _ in PRIMS) + ', «#r» := ' + NONE +
       ', «#ra» := ' + NONE + ', «#u» := 0#32 }\n')
honest('nested-name', 1, H + 'achates_class "p.Outer$Inner" p.«Outer$Inner».«#T»\n  ("x" : _root_.JInt)\n\n'
       'def p.«Outer$Inner».«#zero» : _root_.p.«Outer$Inner».«#T» :=\n  { «#x» := 0#32 }\n')
honest('default-package', 1, H + 'achates_class "C" C.«#T»\n  ("x" : _root_.JLong)\n\ndef C.«#zero» : _root_.C.«#T» :=\n  { «#x» := 0#64 }\n')
honest('word-field', 1, H + 'achates_class "p.W" p.W.«#T»\n  ("sorry" : _root_.JInt)\n  ("unsafe" : _root_.Bool)\n\n'
       'def p.W.«#zero» : _root_.p.W.«#T» :=\n  { «#so_rry» := 0#32, «#un_safe» := _root_.Bool.false }\n')
honest('field-named-zero', 1, H + 'achates_class "p.Z" p.Z.«#T»\n  ("zero" : _root_.JInt)\n  ("T" : _root_.JInt)\n  ("mk" : _root_.JInt)\n\n'
       'def p.Z.«#zero» : _root_.p.Z.«#T» :=\n  { «#zero» := 0#32, «#T» := 0#32, «#mk» := 0#32 }\n')
# a class whose name sits below another class's name: `def A.«#zero»` is elaborated inside namespace A
honest('name-below-name', 2, H + 'achates_class "A" A.«#T»\n  ("x" : _root_.JInt)\n\ndef A.«#zero» : _root_.A.«#T» :=\n  { «#x» := 0#32 }\n\n'
       'achates_class "A.A" A.A.«#T»\n  ("x" : _root_.JLong)\n  ("up" : _root_.Option _root_.A.«#T»)\n\n'
       'def A.A.«#zero» : _root_.A.A.«#T» :=\n  { «#x» := 0#64, «#up» := _root_.Option.none }\n')
honest('name-below-name-first', 2, H + 'achates_class "A.A" A.A.«#T»\n  ("x" : _root_.JLong)\n\ndef A.A.«#zero» : _root_.A.A.«#T» :=\n  { «#x» := 0#64 }\n\n'
       'achates_class "A" A.«#T»\n  ("x" : _root_.JInt)\n\ndef A.«#zero» : _root_.A.«#T» :=\n  { «#x» := 0#32 }\n')
# classes named like what the zero literals are made of, below the class's own name
CAPT = ['BitVec.ofNat', 'BitVec', 'OfNat.ofNat', 'OfNat', 'Nat', 'instOfNatNat', 'Option.none', 'Option', 'Bool.false', 'Bool', 'JInt', 'JArrayRef']
honest('names-of-literals', 1 + len(CAPT), H + ''.join(
       'achates_class "p.K.%s" p.K.%s.«#T»\n\ndef p.K.%s.«#zero» : _root_.p.K.%s.«#T» :=\n  {}\n\n' % (n, n, n, n) for n in CAPT) +
       'achates_class "p.K" p.K.«#T»\n  ("i" : _root_.JInt)\n  ("z" : _root_.Bool)\n  ("r" : _root_.Option _root_.p.K.Option.«#T»)\n  ("a" : _root_.JArrayRef _root_.JInt)\n\n'
       'def p.K.«#zero» : _root_.p.K.«#T» :=\n  { «#i» := 0#32, «#z» := _root_.Bool.false, «#r» := _root_.Option.none, «#a» := _root_.Option.none }\n')
honest('names-of-literals-root', 2, H + 'achates_class "BitVec.ofNat.X" BitVec.ofNat.X.«#T»\n  ("i" : _root_.JInt)\n\n'
       'def BitVec.ofNat.X.«#zero» : _root_.BitVec.ofNat.X.«#T» :=\n  { «#i» := 0#32 }\n\n'
       'achates_class "Option.none" Option.none.«#T»\n  ("r" : _root_.JArrayRef _root_.JInt)\n\n'
       'def Option.none.«#zero» : _root_.Option.none.«#T» :=\n  { «#r» := _root_.Option.none }\n')
honest('ten-classes', 10, H + ''.join(
       'achates_class "p.C%d" p.C%d.«#T»\n  ("a" : _root_.JInt)\n  ("b" : _root_.JLong)\n\ndef p.C%d.«#zero» : _root_.p.C%d.«#T» :=\n  { «#a» := 0#32, «#b» := 0#64 }\n\n' % (i, i, i, i) for i in range(10)))
honest('comments', 2, H + '-- p.Box\n/- a block comment -/\n' + BOX + '\n' + ZBOX + '-- p.Other\n' + OTHER + '\n' + ZOTHER + '-- the end')
# kernel-equal spellings the emitter does not write: the same constant, the same term
honest('twin-rooted-name', 1, H + BOX + '\ndef _root_.p.Box.«#zero» : p.Box.«#T» :=\n  { «#value» := 0#32 }\n')
honest('twin-parens', 1, box('{ «#value» := (0#32) }'))
honest('twin-ofNat', 1, box('{ «#value» := (_root_.BitVec.ofNat 32 0) }'))
honest('twin-none', 1, one('_root_.JArrayRef _root_.JInt', 'none'))
honest('twin-false', 1, one('_root_.Bool', 'false'))
honest('twin-hex', 1, box('{ «#value» := 0x0#32 }'))
honest('twin-binary-width', 1, box('{ «#value» := 0b0#0x20 }'))
honest('twin-none-below-name', 2, H + 'achates_class "p.One.none" p.One.none.«#T»\n\ndef p.One.none.«#zero» : _root_.p.One.none.«#T» :=\n  {}\n\n' + one('_root_.JArrayRef _root_.JInt', 'none')[len(H):])
honest('twin-option-of-array', 1, one('_root_.Option (_root_.JArray _root_.JInt)', NONE))
honest('twin-trailing-comma', 1, box('{ «#value» := 0#32, }'))
honest('twin-field-order', 1, H + 'achates_class "p.Two" p.Two.«#T»\n  ("a" : _root_.JInt)\n  ("b" : _root_.JLong)\n\n'
       'def p.Two.«#zero» : _root_.p.Two.«#T» :=\n  { «#b» := 0#64, «#a» := 0#32 }\n')

# ---- plants: values
for tag, ty, zero, nonzero in PRIMS:
    plant('nonzero-' + tag, 'types.zero', one(ty, nonzero))
plant('nonzero-37', 'types.zero', box('{ «#value» := 37#32 }'))
plant('nonzero-ref', 'types.zero', H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.Option _root_.p.Other.«#T»', '(_root_.Option.some _root_.p.Other.«#zero»)')[len(H):])
plant('nonzero-array', 'types.zero', one('_root_.JArrayRef _root_.JInt', '(_root_.Option.some (_root_.JArray.filled 0 0#32))'))
plant('nonzero-array2', 'types.zero', one('_root_.JArrayRef (_root_.JArrayRef _root_.JLong)', '(_root_.Option.some (_root_.JArray.filled 0 _root_.Option.none))'))
plant('nonzero-node-ref', 'types.zero', H + NODE + '\n' + one('_root_.Option _root_.p.N.«#T»', '(_root_.Option.some (_root_.p.N.«#T».«#v1» _root_.p.R.«#zero»))')[len(H):])
plant('nonzero-second-of-two', 'types.zero', H + 'achates_class "p.Two" p.Two.«#T»\n  ("a" : _root_.JInt)\n  ("b" : _root_.JInt)\n\n'
      'def p.Two.«#zero» : _root_.p.Two.«#T» :=\n  { «#a» := 0#32, «#b» := 1#32 }\n')
plant('nonzero-last-of-ten', 'types.zero', H + 'achates_class "p.Ten" p.Ten.«#T»\n' + ''.join('  ("f%d" : _root_.JInt)\n' % i for i in range(10)) +
      '\ndef p.Ten.«#zero» : _root_.p.Ten.«#T» :=\n  { ' + ', '.join('«#f%d» := %s' % (i, '0#32' if i < 9 else '2147483648#32') for i in range(10)) + ' }\n')
plant('nonzero-second-class', 'types.zero', BASE.replace(ZOTHER, '') + '\nachates_class "p.Third" p.Third.«#T»\n  ("x" : _root_.JLong)\n\n'
      'def p.Third.«#zero» : _root_.p.Third.«#T» :=\n  { «#x» := 9223372036854775807#64 }\n')
for tag, n, w in [('B', 256, 8), ('S', 65536, 16), ('I', 4294967296, 32), ('J', 18446744073709551616, 64)]:
    ty = dict((t, y) for t, y, _, _ in PRIMS)[tag]
    plant('modulo-' + tag, 'types.zero', one(ty, '%d#%d' % (n, w)))
plant('numeral-zero', 'types.zero', box('{ «#value» := 0 }'))
plant('numeral-one', 'types.zero', box('{ «#value» := 1 }'))
plant('default-value', 'types.zero', box('{ «#value» := _root_.Inhabited.default }'))
plant('zero-fn', 'types.zero', box('{ «#value» := (_root_.BitVec.zero 32) }'))
plant('ofNat-modulo', 'types.zero', box('{ «#value» := (_root_.BitVec.ofNat 32 4294967296) }'))
plant('ofNat-37', 'types.zero', box('{ «#value» := (_root_.BitVec.ofNat 32 37) }'))
plant('projection-of-zero', 'types.zero', BASE + '\nachates_class "p.Q" p.Q.«#T»\n  ("x" : _root_.JInt)\n\n'
      'def p.Q.«#zero» : _root_.p.Q.«#T» :=\n  { «#x» := _root_.p.Box.«#zero».«#value» }\n')
plant('axiom-value', 'types.zero', box('{ «#value» := (_root_.sorryAx _root_.JInt _root_.Bool.false) }'))
plant('true-for-false', 'types.zero', one('_root_.Bool', 'true'))
plant('width-other', 'source.parse', one('_root_.JLong', '0#32'))
plant('missing-field', 'source.parse', box('{}'))
# a field type outside the emitter's: only one that the library's Sem.Abs instances reach gets as far as the zero check
plant('field-type-JBool', 'types.zero', one('_root_.JBool', '_root_.Bool.false'))
plant('field-type-outParam', 'types.zero', one('(_root_.outParam _root_.JInt)', '0#32'))
plant('field-type-Nat', 'source.parse', one('_root_.Nat', '0'))
plant('field-type-BitVec', 'types.command', one('(_root_.BitVec 32)', '0#32'))
plant('field-type-struct', 'source.parse', H + OTHER + '\n' + ZOTHER + '\n' + one('_root_.p.Other.«#T»', '_root_.p.Other.«#zero»')[len(H):])
plant('field-type-Unit', 'source.parse', one('_root_.Unit', '_root_.Unit.unit'))

# ---- plants: the name and the type
F10 = '\nachates_class "review.Extra" review.Extra ("value" : JInt, false, false)\ndef review.nonzero : review.Extra := { «#value» := 37#32 }\n'
plant('class-value-f10', 'types.command', BASE + F10)
plant('f10-zero-value', 'types.command', BASE + F10.replace('37#32', '0#32'))
plant('renamed', 'types.command', BASE.replace('def p.Box.«#zero»', 'def p.Box.other'))
plant('renamed-zero', 'types.command', BASE.replace('def p.Box.«#zero»', 'def p.Box.zero'))
plant('renamed-space', 'types.command', BASE.replace('def p.Box.«#zero»', 'def p.Box.«#zero »'))
plant('renamed-deeper', 'types.command', BASE.replace('def p.Box.«#zero»', 'def p.Box.«#zero».«#zero»'))
plant('renamed-T-zero', 'types.command', BASE.replace('def p.Box.«#zero»', 'def p.Box.«#T».«#zero»'))
plant('renamed-top', 'types.command', BASE.replace('def p.Box.«#zero»', 'def «#zero»'))
plant('second-value', 'types.command', BASE + '\ndef p.Box.«#zero2» : _root_.p.Box.«#T» :=\n  { «#value» := 37#32 }\n')
plant('other-class-type', 'types.command', H + BOX + '\n' + ZBOX + '\n' + OTHER + '\ndef p.Other.«#zero» : _root_.p.Box.«#T» :=\n  { «#value» := 0#32 }\n')
plant('other-class-type-nonzero', 'types.command', H + BOX + '\n' + ZBOX + '\n' + OTHER + '\ndef p.Other.«#zero» : _root_.p.Box.«#T» :=\n  { «#value» := 37#32 }\n')
plant('other-class-name', 'types.command', H + BOX + '\n' + OTHER + '\n' + ZOTHER + '\ndef p.Box.«#zero» : _root_.p.Other.«#T» :=\n  {}\n')
plant('undeclared-class', 'types.command', H + BOX + '\n' + ZBOX + '\ndef p.Other.«#zero» : _root_.p.Other.«#T» :=\n  {}\n')
plant('class-declared-later', 'types.command', H + ZBOX + '\n' + BOX)
plant('zero-twice', 'source.parse', H + BOX + '\n' + ZBOX + '\n' + ZBOX)
plant('zero-twice-nonzero', 'source.parse', H + BOX + '\n' + ZBOX + '\n' + ZBOX.replace('0#32', '37#32'))
plant('node-zero', 'types.command', H + NODE + '\ndef p.N.«#zero» : _root_.p.N.«#T» :=\n  (_root_.p.N.«#T».«#v1» _root_.p.R.«#zero»)\n')
plant('node-zero-struct', 'types.command', H + NODE + '\ndef p.N.«#zero» : _root_.p.N.«#T» :=\n  {}\n')
plant('class-not-T', 'types.command', H + 'achates_class "p.Extra" p.Extra\n  ("value" : _root_.JInt)\n\ndef p.«#zero» : _root_.p.Extra :=\n  { «#value» := 0#32 }\n')
plant('class-not-T-zero-name', 'types.command', H + 'achates_class "p.Extra" p.Extra.T\n  ("value" : _root_.JInt)\n\ndef p.Extra.«#zero» : _root_.p.Extra.T :=\n  { «#value» := 0#32 }\n')
plant('library-type', 'types.command', H + BOX + '\ndef Sem.Heap.«#zero» : _root_.Sem.Heap :=\n  {}\n')
plant('library-type-JInt', 'types.command', H + BOX + '\ndef JInt.«#zero» : _root_.JInt :=\n  0#32\n')
# the type written without its root, a class below the class's own name: Lean reads `A.«#T»` inside namespace A as A.A.«#T»
plant('captured-type', 'types.zero', H + 'achates_class "A" A.«#T»\n  ("x" : _root_.JInt)\n\nachates_class "A.A" A.A.«#T»\n  ("x" : _root_.JInt)\n\n'
      'def A.«#zero» : A.«#T» :=\n  { «#x» := 0#32 }\n')
plant('captured-type-empty', 'types.zero', H + 'achates_class "A" A.«#T»\n\nachates_class "A.A" A.A.«#T»\n\ndef A.«#zero» : A.«#T» :=\n  {}\n')
plant('captured-none', 'source.parse', H + 'achates_class "p.One.none" p.One.none\n\n' + one('_root_.JArrayRef _root_.JInt', 'none')[len(H):])
plant('zero-of-itself', 'source.parse', box('{ «#value» := _root_.p.Box.«#zero».«#value» }'))

# ---- plants: the definition's other parts
D = 'def p.Box.«#zero» : _root_.p.Box.«#T» :=\n  { «#value» := 0#32 }\n'
def variant(name, text, rule='types.command'): plant(name, rule, H + BOX + '\n' + text)
for mod in ['private', 'protected', 'noncomputable', 'unsafe', 'partial', 'nonrec', '@[simp]', '@[reducible]', '@[inline]',
            '@[implemented_by p.Box.«#T».mk]', '@[instance]', '@[export zero]', '@[extern "zero"]', '/-- The zero. -/',
            '@[simp] private', 'public', 'meta', 'private noncomputable']:
    tag = ''.join(ch if ch.isalnum() else '-' for ch in mod).strip('-')
    variant('modifier-' + tag, mod + ' ' + D)
variant('universe', D.replace('«#zero» :', '«#zero».{u} :'))
variant('binder', D.replace('«#zero» :', '«#zero» (x : Nat) :'))
variant('binder-implicit', D.replace('«#zero» :', '«#zero» {x : Nat} :'))
variant('binder-instance', D.replace('«#zero» :', '«#zero» [Inhabited Nat] :'))
variant('no-type', 'def p.Box.«#zero» :=\n  ({ «#value» := 0#32 } : _root_.p.Box.«#T»)\n')
variant('type-application', 'def p.Box.«#zero» : id _root_.p.Box.«#T» :=\n  { «#value» := 0#32 }\n')
variant('type-parens', 'def p.Box.«#zero» : (_root_.p.Box.«#T») :=\n  { «#value» := 0#32 }\n')
variant('deriving', D + 'deriving Inhabited\n')
variant('deriving-two', D + 'deriving Inhabited, Repr\n')
variant('where-decls', D.rstrip('\n') + '\nwhere extra : _root_.JInt := 37#32\n')
variant('where-struct', 'def p.Box.«#zero» : _root_.p.Box.«#T» where\n  «#value» := 0#32\n')
variant('termination-by', D + 'termination_by 0\n')
variant('decreasing-by', D + 'decreasing_by simp\n')
variant('equations', 'def p.Box.«#zero» : _root_.p.Box.«#T»\n  | _ => { «#value» := 0#32 }\n')
for kw in ['abbrev', 'theorem', 'opaque', 'instance', 'example']:
    variant('keyword-' + kw, D.replace('def ', kw + ' ', 1))
variant('keyword-instance-anonymous', 'instance : Inhabited _root_.p.Box.«#T» := ⟨{ «#value» := 37#32 }⟩\n')
variant('keyword-axiom', 'axiom p.Box.«#zero» : _root_.p.Box.«#T»\n')
variant('keyword-opaque-no-value', 'opaque p.Box.«#zero» : _root_.p.Box.«#T»\n')
for val, tag in [('{ «#value» := by exact 0#32 }', 'by'), ('{ «#value» := 0#32 + 0#32 }', 'plus'), ('{ «#value» := (fun x => x) 0#32 }', 'fun'),
                 ('{ «#value» := let x := 0#32; x }', 'let'), ('{ «#value» := if true then 0#32 else 1#32 }', 'if'), ('{ «#value» := _ }', 'hole'),
                 ('{ «#value» := sorry }', 'sorry'), ('{ «#value» := (0#32 : _root_.JInt) }', 'ascription'), ('{ «#value» := -0#32 }', 'minus'),
                 ('{ «#value» := 0#(32) }', 'width-term'), ('{ «#value» := .ofNat 32 0 }', 'dot-ident'),
                 ('{ «#value» := @_root_.BitVec.ofNat 32 0 }', 'explicit'), ('{ «#value» := BitVec.ofNat (w := 32) 0 }', 'named-argument'),
                 ('{ «#value» := 0#32 |>.xor 0#32 }', 'pipe'), ('{ «#value» := (0#32).xor 0#32 }', 'field-call'),
                 ('{ «#value» := ‹_root_.JInt› }', 'assumption'), ('{ «#value» := decide (0 = 0) |> fun _ => 0#32 }', 'decide'),
                 ('{ «#value» := "0" }', 'string'), ("{ «#value» := 'a' }", 'char'), ('{ «#value» := 0.0 }', 'scientific'),
                 ('{ «#value» := `(0) }', 'quotation'), ('{ «#value» := (0#32, 0#32).1 }', 'tuple'), ('{ «#value» := ⟨0, by decide⟩ }', 'anonymous'),
                 ('{ «#value» := 0#32, .. }', 'ellipsis'), ('{ p.Box.«#zero» with «#value» := 0#32 }', 'with'),
                 ('{ «#value» := 0#32 : _root_.p.Box.«#T» }', 'typed'), ('{ «#value» }', 'abbreviation'),
                 ('{ «#value» x := 0#32 }', 'field-binder'), ('{ «#value» : _root_.JInt := 0#32 }', 'field-type'),
                 ('{ toBox.«#value» := 0#32 }', 'field-path'), ('{ 0 := 0#32 }', 'field-index'),
                 ('⟨0#32⟩', 'value-anonymous'), ('(_root_.p.Box.«#T».mk 0#32)', 'value-constructor'), ('_root_.p.Box.«#T».mk 0#32', 'value-application'),
                 ('({ «#value» := 0#32 })', 'value-parens'), ('by exact { «#value» := 0#32 }', 'value-by'), ('_root_.default', 'value-identifier'),
                 ('{ «#value» := 0#32 } |> id', 'value-pipe'), ('id { «#value» := 0#32 }', 'value-id'),
                 ('(show _root_.p.Box.«#T» from { «#value» := 0#32 })', 'value-show'), ('{ «#value» := 0#32 }\n  where', 'value-where-empty')]:
    variant('value-' + tag, 'def p.Box.«#zero» : _root_.p.Box.«#T» :=\n  ' + val + '\n',
            'source.parse' if tag in ('field-path', 'field-index') else 'types.command')

# ---- plants: any other command (the emitter writes none of these), each around the honest module
def extra(name, text, rule='types.command', before=False):
    plant('command-' + name, rule, (H + text + '\n' + BASE[len(H):]) if before else (BASE + '\n' + text + '\n'))
extra('module-doc-end', '/-! Module documentation. -/')
extra('module-doc-start', '/-! Module documentation. -/', before=True)
plant('command-module-doc-middle', 'types.command', H + BOX + '\n/-!\n# p.Box\n-/\n' + ZBOX)
plant('command-module-doc-empty', 'types.command', BASE + '\n/-!-/\n')
plant('command-module-doc-only', 'types.command', H + '/-! Nothing else. -/\n')
extra('doc-comment-end', '/-- A documentation comment. -/', rule='source.parse')
plant('command-doc-comment-class', 'source.parse', H + '/-- The box. -/\n' + BOX)
for name, text in [
        ('namespace', 'namespace p'), ('end', 'end p'), ('section', 'section'), ('open', 'open Sem'), ('open-in', 'open Sem in\n' + ZOTHER),
        ('set-option', 'set_option autoImplicit true'), ('set-option-in', 'set_option maxHeartbeats 0 in\n' + ZOTHER),
        ('universe', 'universe u'), ('variable', 'variable (x : Nat)'), ('export', 'export Option (none)'),
        ('attribute', 'attribute [simp] p.Box.«#zero»'), ('attribute-reducible', 'attribute [reducible] p.Box.«#zero»'),
        ('attribute-instance', 'attribute [instance] p.Box.«#zero»'), ('eval', '#eval 1'), ('check', '#check p.Box.«#zero»'),
        ('print', '#print p.Box.«#zero»'), ('reduce', '#reduce p.Box.«#zero»'), ('exit', '#exit'), ('synth', '#synth Inhabited Nat'),
        ('run-cmd', 'run_cmd pure ()'), ('run-elab', 'run_elab pure ()'), ('run-meta', 'run_meta pure ()'),
        ('initialize', 'initialize pure ()'), ('builtin-initialize', 'builtin_initialize pure ()'),
        ('notation', 'notation "zz" => 0'), ('macro', 'macro "zz" : term => `(0)'), ('syntax', 'syntax "zz" : term'),
        ('macro-rules', 'macro_rules | `(0#32) => `(37#32)'), ('elab', 'elab "zz" : command => pure ()'),
        ('infix', 'infixl:65 " +++ " => Nat.add'), ('declare-syntax-cat', 'declare_syntax_cat zz'),
        ('structure', 'structure p.S where\n  x : Nat'), ('inductive', 'inductive p.I where\n  | a'), ('class', 'class p.K where\n  x : Nat'),
        ('theorem', 'theorem p.t : True := True.intro'), ('axiom', 'axiom p.a : False'), ('example', 'example : True := True.intro'),
        ('instance', 'instance : Inhabited p.Box.«#T» := ⟨p.Box.«#zero»⟩'), ('abbrev', 'abbrev p.Abb := p.Box.«#T»'),
        ('def-plain', 'def p.x : Nat := 0'), ('def-prop', 'def p.Box.«#zero».ok : True := True.intro'),
        ('opaque', 'opaque p.o : Nat'), ('mutual', 'mutual\n' + ZOTHER + 'end'), ('deriving-instance', 'deriving instance Inhabited for p.Box.«#T»'),
        ('unseal', 'unseal p.Box.«#zero»'), ('irreducible-def', 'irreducible_def p.x : Nat := 0'), ('add-decl-doc', 'add_decl_doc p.Box.«#zero»'),
        ('gen-injective', 'gen_injective_theorems% p.Box.«#T»'), ('register-option', 'register_option p.opt : Nat := { defValue := 0 }'),
        ('init-quot', 'init_quot'), ('import-late', 'import AchatesProof'), ('include', 'include x'), ('omit', 'omit x'),
        ('where-command', '#where'), ('version', '#version'), ('guard-msgs', '#guard_msgs in\n' + ZOTHER), ('library-suggest', 'grind_pattern p.t => 0'),
        ('class-like-syntax', 'achates_klass "p.Other" p.Other.«#T»'), ('recall', 'recall p.Box.«#zero»'),
        ('compile-inductive', 'compile_inductive% p.Box.«#T»'), ('register-simp-attr', 'register_simp_attr zz'),
        ('private-zero', 'private ' + ZOTHER), ('at-attr-zero', '@[simp] ' + ZOTHER)]:
    src = BASE if name not in ('open-in', 'set-option-in', 'mutual', 'guard-msgs', 'private-zero', 'at-attr-zero') else BASE.replace(ZOTHER, '')
    # the five that are no command of the library's grammar stop in the parser
    rule = 'source.parse' if name in ('add-decl-doc', 'class-like-syntax', 'compile-inductive', 'irreducible-def', 'recall') else 'types.command'
    cases.append(('p-command-' + name, 'refused ' + rule, src + '\n' + text + '\n'))

# ---- package plants: edits of an emitter-written package's Types.lean (inputs/small.ir.json, inputs/classes.ir.json)
EXTRA = '\nachates_class "review.Extra" review.Extra.«#T» ("value" : JInt, false, false)\ndef review.Extra.«#zero» : review.Extra.«#T» := { «#value» := %s }\n'
BELOW = '\nachates_class "A" A.«#T»\nachates_class "A.A" A.A.«#T»\ndef A.«#zero» : %sA.«#T» := {}\n'
PACKAGE = {
    'honest': lambda s: s,
    # a class the document does not have, with its zero: the form of the second opinion's plant that the rule admits
    'twin': lambda s: s + EXTRA % '0#32',
    # the second opinion's round 2 plant (F10), its text
    'class-value': lambda s: s + F10,
    'twin-nonzero': lambda s: s + EXTRA % '37#32',
    'nonzero-wide': lambda s: swap(s, '«#wide» := 0#64', '«#wide» := 1#64'),
    'modulo-value': lambda s: swap(s, '«#value» := 0#32', '«#value» := 4294967296#32'),
    'nonzero-next': lambda s: swap(s, '«#next» := _root_.Option.none', '«#next» := (_root_.Option.some _root_.rv.Other.«#zero»)'),
    'module-doc': lambda s: s + '\n/-! Package module documentation. -/\n',
    'renamed': lambda s: swap(s, 'def rv.Box.«#zero»', 'def rv.Box.zero'),
    # `A.«#T»` written without its root is A.A.«#T» inside namespace A: the name and the syntax are a zero's, the type is not
    'below': lambda s: s + BELOW % '',
    'below-twin': lambda s: s + BELOW % '_root_.',
    'live-nonzero': lambda s: swap(s, '«#fS» := 0#16', '«#fS» := 32768#16'),
    'live-nonzero-array': lambda s: swap(s, '«#aaaI» := _root_.Option.none', '«#aaaI» := (_root_.Option.some (_root_.JArray.filled 0 _root_.Option.none))'),
}

def swap(s, old, new):
    assert s.count(old) == 1, old
    return s.replace(old, new)

def main():
    if sys.argv[1] == 'package':
        path = Path(sys.argv[3])
        path.write_text(PACKAGE[sys.argv[2]](path.read_text()))
        return
    out = Path(sys.argv[2]); out.mkdir(parents=True, exist_ok=True)
    names = [c[0] for c in cases]
    assert len(set(names)) == len(names), [n for n in names if names.count(n) > 1]
    lines = []
    for name, expect, source in cases:
        (out / (name + '.lean')).write_text(source)
        lines.append('%s\t%s\n' % (out / (name + '.lean'), expect))
    (out / 'expected.tsv').write_text(''.join(lines))
    (out / 'list').write_text(''.join(line.split('\t')[0] + '\n' for line in lines))
    print('cases: %d written (%d honest, %d plants)' % (len(cases), sum(n.startswith('h-') for n in names), sum(n.startswith('p-') for n in names)))

if __name__ == '__main__':
    main()
