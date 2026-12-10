#!/usr/bin/env python3
"""Reviewer tool (M12-T9, the build's review): changes one stored word of an .olean of the pinned toolchain
(v4.34.1, 64-bit little-endian), found from the root by lean.h's layout. Usage:
  patch.py <in.olean> <out.olean> <kind> <constant name | *>     (* : the first constant that the kind applies to)
Prints the file offset and the old and new value. Exit 1 when the object is not found."""
import struct, sys

src, dst, kind, const = sys.argv[1:5]
b = bytearray(open(src, 'rb').read())
base, root = struct.unpack_from('<QQ', b, 80)
u64 = lambda off: struct.unpack_from('<Q', b, off)[0]
def put64(off, v): struct.pack_into('<Q', b, off, v & (2**64 - 1))
off = lambda p: p - base
tag = lambda p: b[off(p) + 7]
nfields = lambda p: b[off(p) + 6]
field = lambda p, i: u64(off(p) + 8 + 8 * i)
scalars = lambda p: off(p) + 8 + 8 * nfields(p)
def string(p):
    o = off(p); size = u64(o + 8)
    return b[o + 32:o + 32 + size - 1].decode()
def name(p):
    if p == 1: return ''
    parent = name(field(p, 0))
    part = string(field(p, 1)) if tag(p) == 1 else str(field(p, 1) >> 1)
    return (parent + '.' if parent else '') + part
def array(p):
    o = off(p)
    return [u64(o + 24 + 8 * i) for i in range(u64(o + 8))]
class Skip(Exception): pass
def constants():
    for c in array(field(root, 2)):
        val = field(c, 0); cv = field(val, 0)
        if const in ('*', name(field(cv, 0))): yield c, val, cv, name(field(cv, 0))
EXPR_CHILDREN = {5: [0, 1], 6: [1, 2], 7: [1, 2], 8: [1, 2, 3], 10: [1], 11: [2]}
def first(e, want, seen=None):
    seen = set() if seen is None else seen
    if e in seen: return None
    seen.add(e)
    if tag(e) == want: return e
    for i in EXPR_CHILDREN.get(tag(e), []):
        r = first(field(e, i), want, seen)
        if r: return r
    return None
def skip(why): raise Skip(why)
def apply(c, val, cv, cname):
    nm, ty = field(cv, 0), field(cv, 2)
    value = field(val, 1) if tag(c) in (1, 2, 3) else None
    def change(o, new, width=8):
        old = u64(o) if width == 8 else b[o]
        if width == 8: put64(o, new(old))
        else: b[o] = new(old) & 255
        print(f'{kind} {cname}: offset {o}: {old} -> {u64(o) if width == 8 else b[o]}')
    if kind == 'name-hash': change(scalars(nm), lambda v: v ^ 1)
    elif kind == 'str-length': change(off(field(nm, 1)) + 24, lambda v: v + 1)
    elif kind == 'str-term':
        s = off(field(nm, 1)); change(s + 32 + u64(s + 8) - 1, lambda v: 0x41, 1)
    elif kind == 'expr-data': change(scalars(ty), lambda v: v ^ (1 << 43))
    elif kind == 'value-data': change(scalars(value), lambda v: v ^ (1 << 43))
    elif kind == 'level-data':
        s = first(ty, 3) or skip('no sort in the type')
        lv = field(s, 0); lv % 2 == 0 or skip('the level is a scalar')
        change(scalars(lv), lambda v: v ^ 1)
    elif kind in ('nat-alloc', 'nat-limbs'):
        lit = first(value, 9) or skip('no literal in the value')
        n = field(field(lit, 0), 0); (n % 2 == 0 and tag(n) == 250) or skip('the literal is no bignum')
        if kind == 'nat-alloc':
            o = off(n) + 8; old = struct.unpack_from('<I', b, o)[0]; struct.pack_into('<I', b, o, old + 1)
            print(f'{kind} {cname}: offset {o}: {old} -> {old + 1}')
        else: change(off(n) + 16, lambda v: v + 8)
    elif kind == 'bvar-big':
        v = first(value, 0) or first(ty, 0) or skip('no bound variable')
        change(off(v) + 8, lambda _: 2 * (2 ** 20) + 1)
    elif kind == 'binder':
        l = first(value, 6) or first(ty, 7) or skip('no binder')
        change(scalars(l) + 8, lambda _: 4, 1)
    elif kind == 'rc': change(off(nm), lambda v: v | 1)
    elif kind == 'tag': change(off(nm) + 7, lambda _: 244, 1)
    elif kind == 'forward': change(off(nm) + 8, lambda _: root)
    elif kind == 'safety': change(scalars(val), lambda _: 3, 1)
    elif kind == 'root-fields': change(off(root) + 6, lambda _: 6, 1)
    else: sys.exit(f'patch.py: unknown kind {kind}')
why = f'no constant {const}'
for found in constants():
    try:
        apply(*found); break
    except Skip as e: why = str(e)
else: sys.exit(f'patch.py: {why}')
open(dst, 'wb').write(b)
