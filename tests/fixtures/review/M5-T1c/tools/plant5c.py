#!/usr/bin/env python3
"""M5-T1c review: planted errors in the product's Consts.lean and Funs.lean, for the power of checks 3 and 4.

    tools/plant5c.py <package dir> <plant>     rewrites the module in place; exit 2 when the plant matches nothing

The semantic plants change what one read of the `edges` document gives (its methods without parameters read one scalar of c6.Hπ each,
so every input of the JVM's lines meets it): `widen` (the char read at its maximum widened as a short: 65535 -> -1), `bytemin` (the
byte minimum written -127), `bool` (the boolean true written false), `intmax` (the int maximum written with a minus). The structural
plants are what tools/consts5c.py must name: `order` (two definitions of Consts swapped), `child` (an array node's child reference moved
to another node), `upper` (a name in upper-case hex), `native` (`by native_decide`), `nowiden` (a byte read without `Java.ofByte`),
`node` (Funs reads an array node instead of its field), `leaf` (a leaf element of a node changed). Not product code.
"""
import re, sys


def h(s): return s.encode('utf-8').hex()


def edge(k, desc): return '«#constants».f_%s_%s_%s' % (h('c6.Hπ'), h('é%d' % k), h(desc))


def main(argv):
    pkg, plant = argv[0], argv[1]
    consts_f, funs_f = pkg + '/Consts.lean', pkg + '/Funs.lean'
    consts = open(consts_f, encoding='utf-8').read()
    funs = open(funs_f, encoding='utf-8').read()
    c2, f2 = consts, funs
    def scalar(k, desc, old, new):
        line = 'def %s : ' % edge(k, desc)
        i = consts.find(line)
        if i < 0: return consts
        j = consts.index('\n', i)
        return consts[:i] + consts[i:j].replace(':= ' + old, ':= ' + new) + consts[j:]
    if plant == 'widen': f2 = funs.replace('_root_.Java.ofChar _root_.' + edge(8, 'C'), '_root_.Java.ofShort _root_.' + edge(8, 'C'), 1)
    elif plant == 'bytemin': c2 = scalar(3, 'B', '(-128#8)', '(-127#8)')
    elif plant == 'bool': c2 = scalar(2, 'Z', '_root_.Bool.true', '_root_.Bool.false')
    elif plant == 'intmax': c2 = scalar(10, 'I', '2147483647#32', '(-2147483647#32)')
    elif plant == 'order':
        defs = re.split(r'(?=\ndef )', consts)
        if len(defs) > 3: defs[1], defs[2] = defs[2], defs[1]
        c2 = ''.join(defs)
    elif plant == 'child':
        m = re.search(r'(_root_\.Option\.some _root_\.«#constants»\.f_[0-9a-f_]+_a)([0-9]+)(\], by decide⟩)', consts)
        if m: c2 = consts[:m.start(2)] + str(int(m.group(2)) + 1) + consts[m.end(2):]
    elif plant == 'upper':
        m = re.search(r'\ndef «#constants»\.f_([0-9a-f]*[a-f][0-9a-f]*)_', consts)
        if m: c2 = consts[:m.start(1)] + m.group(1).upper() + consts[m.end(1):]
    elif plant == 'native': c2 = consts.replace('by decide⟩', 'by native_decide⟩', 1)
    elif plant == 'nowiden': f2 = funs.replace('_root_.Java.ofByte _root_.«#constants»', '_root_.«#constants»', 1)
    elif plant == 'node':
        m = re.search(r':= _root_\.«#constants»\.f_[0-9a-f]+_[0-9a-f]+_5b[0-9a-f]*', funs)
        if m: f2 = funs[:m.end()] + '_a0' + funs[m.end():]
    elif plant == 'leaf':
        m = re.search(r'⟨\[\(?-?([0-9]+)#', consts)
        if m: c2 = consts[:m.start(1)] + str(int(m.group(1)) + 1) + consts[m.end(1):]
    else: raise SystemExit('plant5c: no plant ' + plant)
    if c2 == consts and f2 == funs:
        print('plant %s matched nothing' % plant); sys.exit(2)
    open(consts_f, 'w', encoding='utf-8').write(c2)
    open(funs_f, 'w', encoding='utf-8').write(f2)
    print('plant %s: %s changed' % (plant, 'Consts.lean' if c2 != consts else 'Funs.lean'))


if __name__ == '__main__':
    main(sys.argv[1:])
