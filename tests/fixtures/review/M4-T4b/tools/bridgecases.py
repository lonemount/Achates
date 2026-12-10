#!/usr/bin/env python3
"""M4-T4b review, round 1: the Lean bridge's object reader and writer (lean/AchatesExec/Bridge/Json.lean: readVal of Ty.obj, the
canonical writer, the depth bound) against the reviewer's reading of docs/value-format.md sections 2, 5 and 9 for objects
(review/M4-T15a's tools/codec2.py, written from the text at M4-T15a), on random class tables and lines of that tool's generator.

    tools/bridgecases.py <seed> <tables> <cases per table> <out.lean> <expected.txt> [<other reading>]

writes a Lean file that prints (table 0 is fixed: ten probes aimed at the other readings below) `case <id> OK <canonical line>` or `case <id> ERR <id>` for each case, through Bridge.decodeInput and
encodeInput (an input line) or decodeOutcome and encodeOutcome (an output line) over explicit schemas (Ty.obj: the emitter's form; a class
of the table that holds itself is unfolded to the 32 levels a line can reach, and a case whose schemas unfold to more than 20,000 nodes is
left out), and the reading's verdict of each case. A signature the reading refuses (`unsupported-type`) is left out: the schemas of
generated code are the checker's types, and the refusal of a schema is not the reader's. The other readings, for the power check:
`missingFirst` (an object's missing field before its unknown member), `lineOrder` (an object written with its members in the line's
order), `depth33` (one level more than section 9 allows). Not product code.
"""
import os, random, sys

sys.dont_write_bytecode = True
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'M4-T15a', 'tools'))
import codec2  # noqa: E402

LEVELS = 33


def alt(name):
    if name == 'depth33':
        codec2.MAX_DEPTH = 33
    elif name in ('missingFirst', 'lineOrder'):
        read0 = codec2.read_value
        def read_value(node, t, table):
            if isinstance(t, tuple) and t[0] == 'obj' and node[0] == 'obj':
                names = [f for f, _ in table.fields(t[1])]
                have = dict(node[1])
                if name == 'missingFirst':
                    for f in names:
                        if f not in have:
                            raise codec2.VErr('missing-member')
                if name == 'lineOrder':
                    for k, _ in node[1]:
                        if k not in names:
                            raise codec2.VErr('unknown-member')
                    for f in names:
                        if f not in have:
                            raise codec2.VErr('missing-member')
                    ft = dict(table.fields(t[1]))
                    return ('obj', [(k, read_value(v, ft[k], table)) for k, v in node[1]])
            return read0(node, t, table)
        codec2.read_value = read_value
    elif name:
        raise SystemExit('bridgecases: no reading ' + name)


def main(argv):
    seed, ntables, per, out_lean, out_exp = int(argv[0]), int(argv[1]), int(argv[2]), argv[3], argv[4]
    alt(argv[5] if len(argv) > 5 else '')
    r = random.Random(seed)
    lstr = lambda s: '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'
    ident = lambda name: 's_' + ''.join(c if c.isalnum() else '_%02x' % ord(c) for c in name)
    lean = ['import AchatesExec', 'open Bridge', '',
            'def input (ts : List Ty) (line : String) : String :=',
            '  match decodeInput ts line with', '  | .ok vs => "OK " ++ encodeInput vs', '  | .error e => "ERR " ++ e.id.id', '',
            'def output (ret : Option Ty) (post : List Ty) (line : String) : String :=',
            '  match decodeOutcome ret post line with', '  | .ok o => "OK " ++ encodeOutcome o', '  | .error e => "ERR " ++ e.id.id', '']
    exp = []
    stats = {'cases': 0, 'unsupported': 0, 'large': 0}
    # table 0 is fixed: probes aimed at each other reading (an object with an unknown member and a missing field; members out of order;
    # a chain of objects at the depth bound and one level past it, in args and in ok), then the random tables
    V = '{"v":"achates-value/0.1"'
    chain = lambda n: 'null' if n == 0 else '{"next":%s}' % chain(n - 1)
    fixed = codec2.Table([{'name': 'p.P', 'kind': 'final', 'fields': [{'name': 'x', 'type': 'I'}, {'name': 'y', 'type': 'I'}]},
                          {'name': 'p.N', 'kind': 'final', 'fields': [{'name': 'next', 'type': 'Lp/N;'}]}])
    probes = [('in', 'Lp/P;', 'V', '', V + ',"args":[{"zz":1}]}'), ('in', 'Lp/P;', 'V', '', V + ',"args":[{"y":2,"zz":1}]}'),
              ('in', 'Lp/P;', 'V', '', V + ',"args":[{"y":2,"x":1}]}'), ('out', 'Lp/P;', 'V', 'Lp/P;', V + ',"ok":null,"post":[{"y":-1,"x":0}]}'),
              ('in', 'Lp/N;', 'V', '', V + ',"args":[%s]}' % chain(30)), ('in', 'Lp/N;', 'V', '', V + ',"args":[%s]}' % chain(31)),
              ('out', '', 'Lp/N;', '', V + ',"ok":%s,"post":[]}' % chain(31)), ('out', '', 'Lp/N;', '', V + ',"ok":%s,"post":[]}' % chain(32)),
              ('out', 'Lp/N;', 'V', 'Lp/N;', V + ',"ok":null,"post":[%s]}' % chain(30)), ('out', 'Lp/N;', 'V', 'Lp/N;', V + ',"ok":null,"post":[%s]}' % chain(31))]
    for ti in range(ntables + 1):
        table = fixed if ti == 0 else codec2.Table(codec2.gen_table(r))
        pre = 't%d_' % ti
        sizes = {}
        def tsize(t, k):
            if isinstance(t, tuple) and t[0] == 'obj':
                if k == 0:
                    return 1
                if (t[1], k) not in sizes:
                    sizes[(t[1], k)] = min(10 ** 9, 1 + sum(tsize(ft, k - 1) for _, ft in table.fields(t[1])))
                return sizes[(t[1], k)]
            return 1 + tsize(t[1], k) if isinstance(t, tuple) else 1
        def term(t, k):
            if isinstance(t, tuple) and t[0] == 'obj':
                return pre + ident(t[1]) + '_' + str(k)
            if isinstance(t, tuple):
                return '(.arr ' + term(t[1], k) + ')'
            return {'Z': '.bool', 'B': '.byte', 'S': '.short', 'C': '.char', 'I': '.int', 'J': '.long'}[t]
        for k in range(LEVELS + 1):
            for name in sorted(table.ok):
                fs = '' if k == 0 else ', '.join('(%s, %s)' % (lstr(f), term(ft, k - 1)) for f, ft in table.fields(name))
                lean.append('def %s%s_%d : Ty := .obj %s [%s]' % (pre, ident(name), k, lstr(name), fs))
        calls = []
        for ci in range(len(probes) if ti == 0 else per):
            direction, params, ret, post, line = probes[ci] if ti == 0 else codec2.gen_case(r, table)
            want = codec2.judge(table, direction, params, ret, post, line)
            try:
                ps, pos = codec2.parse_types(params, table), codec2.parse_types(post, table)
                rs = [] if ret == 'V' else codec2.parse_types(ret, table)
            except codec2.VErr:
                stats['unsupported'] += 1
                continue
            if ret != 'V' and len(rs) != 1:
                stats['unsupported'] += 1
                continue
            if any(tsize(t, LEVELS - 1) > 20000 for t in ps + rs + pos):
                stats['large'] += 1
                continue
            tl = lambda ts: '[' + ', '.join(term(t, LEVELS - 1) for t in ts) + ']'
            if direction == 'in':
                call = 'input %s %s' % (tl(ps), lstr(line))
            else:
                call = 'output %s %s %s' % ('none' if ret == 'V' else '(some %s)' % term(rs[0], LEVELS - 1), tl(pos), lstr(line))
            cid = '%d.%d' % (ti, ci)
            calls.append('  IO.println ("case %s " ++ %s)' % (cid, call))
            exp.append('case %s %s' % (cid, want))
            stats['cases'] += 1
        for i in range(0, len(calls), 40):
            lean.append('#eval show IO Unit from do')
            lean.extend(calls[i:i + 40])
    open(out_lean, 'w').write('\n'.join(lean) + '\n')
    open(out_exp, 'w').write('\n'.join(exp) + '\n')
    print('cases %(cases)d, left out: unsupported %(unsupported)d, large %(large)d' % stats)


if __name__ == '__main__':
    main(sys.argv[1:])
