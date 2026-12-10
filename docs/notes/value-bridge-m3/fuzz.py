#!/usr/bin/env python3
"""M3-T16b: a seeded generator of adversarial lines for the two readers of docs/value-format.md (the Java codec and
the Lean bridge), over the M3 types: `Z`, `B`, `S`, `C`, `I`, `J` and arrays of them up to three dimensions, input
and output lines, every outcome kind, `post` of written arrays.

    python3 fuzz.py <n> <seed> <out.tsv>

One case per line in the case format of tests/fixtures/review/M1-T4b (`dir TAB sig TAB post TAB line`, the line raw or
`hex:<utf-8 hex>` when it holds a control character). A fifth of the cases are canonical lines, the rest are mutations
(delete, insert, replace, swap, truncate, duplicate a slice, a token from a list of hard cases) of canonical lines
or respellings of them (random whitespace, members shuffled, ASCII characters of strings written as `\\u00xx`).
The alphabets are ASCII and no `\\u` escape can spell a surrogate: the two readers differ by design on surrogates
(decision M1-T4b item 6, tests/fixtures/review/M1-T4b/known-diff.tsv), and that is not what is looked for here.
"""
import random, re, sys

DESC = "ZBSCIJ"
RANGES = {"B": (-128, 127), "S": (-32768, 32767), "C": (0, 65535), "I": (-2**31, 2**31 - 1), "J": (-2**63, 2**63 - 1)}
EDGES = [0, 1, -1, 2, -2, 7, 10, 100, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769, 65535, 65536, -65536,
         2**31 - 1, 2**31, -2**31, -2**31 - 1, 2**32, 2**53 - 1, 2**53, 2**53 + 1, 2**63 - 1, 2**63, -2**63, -2**63 - 1]
INSERT = '{}[]",:\\ -+.eE0123456789tfnu xX\t\r/'
TOKENS = ['-0', '01', '00', '1e3', '1.0', '1.', '.5', '-', '+1', '0x1', '1_0', '"x"', 'null', 'true', 'false', 'tru',
          '"-0"', '"01"', '""', '" 1"', '"1 "', '"+1"', ' ', '\t', '\r', '\\u0031', '\\/', '\\n', '\\"', '\\x', '\\u00',
          '"post":[]', ',"post":[]', ',"post":[1]', '"ok":', ',"ok":null', ',"throw":"X"', ',"timeout":true',
          ',"div":true', ',"fail":"crash"', ',"v":"achates-value/0.1"', ',"args":[]', '2147483648', '-2147483649',
          '"9223372036854775808"', '"-9223372036854775809"', '99999999999999999999', '[', ']', '{', '}', ',', ':', '"',
          '[]', '{}', '[[', ']]', '[null]', '[[null]]', 'null,null', '[1,null]', '[[],[]]', '[[1],[2,3]]', '128', '-129',
          '255', '256', '65535', '65536', '-32769', '32768', '1.5', '1E2', '-1', '"1"', '[true]', '[1.0]', '[-0]', '[01]']


def rtype(r):
    d = 0 if r.random() < 0.6 else r.choice([1, 1, 1, 2, 2, 3])
    return "[" * d + r.choice(DESC)


def scalar(r, t):
    if t == "Z":
        return r.random() < 0.5
    lo, hi = RANGES[t]
    if r.random() < 0.5:
        e = [x for x in EDGES if lo <= x <= hi]
        return r.choice(e)
    return r.randint(lo, hi) if r.random() < 0.5 else r.randint(lo, hi) >> r.randint(0, 40)


def spell(t, v):
    if isinstance(v, list):
        return "[" + ",".join(spell(t[1:], x) for x in v) + "]"
    if v is None:
        return "null"
    if t == "Z":
        return "true" if v else "false"
    if t == "J":
        return '"%d"' % v
    return "%d" % v


def value(r, t):
    """A value of the type t: a scalar, or a list (or None, the null array) of values of the element type."""
    if t[0] == "[":
        if r.random() < 0.12:
            return None
        n = r.choice([0, 0, 1, 1, 2, 3, 4, 7])
        return [value(r, t[1:]) for _ in range(n)]
    return scalar(r, t)


def canonical(r):
    np_ = r.randint(0, 4)
    params = [rtype(r) for _ in range(np_)]
    ret = "V" if r.random() < 0.25 else rtype(r)
    sig = "(" + "".join(params) + ")" + ret
    if r.random() < 0.45:
        args = [spell(t, value(r, t)) for t in params]
        return ("in", sig, "", '{"v":"achates-value/0.1","args":[' + ",".join(args) + ']}')
    arrays = [t for t in params if t[0] == "["]
    written = [t for t in arrays if r.random() < 0.5]
    post = "".join(written)
    k = r.random()
    if k < 0.6:
        okv = "null" if ret == "V" else spell(ret, value(r, ret))
        return ("out", sig, post, '{"v":"achates-value/0.1","ok":' + okv + ',"post":[' +
                ",".join(spell(t, value(r, t)) for t in written) + ']}')
    if k < 0.75:
        return ("out", sig, post, '{"v":"achates-value/0.1","throw":"%s"}' % r.choice(
            ["java.lang.ArrayIndexOutOfBoundsException", "java.lang.NullPointerException", "p.A$B", "java.lang.NegativeArraySizeException"]))
    if k < 0.85:
        return ("out", sig, post, '{"v":"achates-value/0.1","timeout":true}')
    if k < 0.93:
        return ("out", sig, post, '{"v":"achates-value/0.1","div":true}')
    return ("out", sig, post, '{"v":"achates-value/0.1","fail":"%s"}' % r.choice(["crash", "stack-overflow", "out-of-memory", "boom"]))


def respell(r, line):
    """Valid text, other spelling: whitespace, \\u00xx for ASCII string characters."""
    out = []
    instr = False
    for ch in line:
        if ch == '"':
            instr = not instr
        if instr and ch not in '"\\' and ch.isalnum() and r.random() < 0.15:
            out.append("\\u%04x" % ord(ch) if r.random() < 0.5 else "\\u%04X" % ord(ch))
        else:
            out.append(ch)
        if not instr and ch in "{[:,]}" and r.random() < 0.2:
            out.append(r.choice([" ", "\t", "  ", "\r"]))
    return "".join(out)


def mutate(r, line):
    for _ in range(r.randint(1, 3)):
        k = r.randint(0, 7)
        if not line:
            line = r.choice(TOKENS)
            continue
        i = r.randrange(len(line) + 1)
        if k == 0 and line:
            j = min(len(line), i + r.randint(1, 4)); line = line[:i] + line[j:]
        elif k == 1:
            line = line[:i] + r.choice(INSERT) + line[i:]
        elif k == 2 and line:
            i = min(i, len(line) - 1); line = line[:i] + r.choice(INSERT) + line[i + 1:]
        elif k == 3 and len(line) > 1:
            i = min(i, len(line) - 2); line = line[:i] + line[i + 1] + line[i] + line[i + 2:]
        elif k == 4:
            line = line[:i]
        elif k == 5 and line:
            j = min(len(line), i + r.randint(1, 8)); line = line[:j] + line[i:j] + line[j:]
        else:
            line = line[:i] + r.choice(TOKENS) + line[i:]
    return line


VALUE_TOKENS = ['null', '[]', '[null]', '[[]]', '[null,null]', 'true', 'false', '0', '-1', '1', '127', '128', '-128', '-129',
                '255', '256', '32767', '32768', '65535', '65536', '-32768', '-32769', '2147483647', '2147483648',
                '-2147483648', '-2147483649', '"1"', '"0"', '"-1"', '"9223372036854775807"', '"9223372036854775808"',
                '"-9223372036854775808"', '"-9223372036854775809"', '1.0', '1e1', '-0', '01', '[1]', '[[1]]', '[1,2]',
                '[-129]', '[128]', '[65536]', '[-1]', '[true]', '[null,1]', '[[null]]', '[["1"]]', '{}', '""', '"x"',
                '"-0"', '"00"', '"+1"', '[1.5]', '[[],[1],null]']
VALUE_RE = re.compile(r'-?\d+(?:\.\d+)?(?:[eE][-+]?\d+)?|"-?\d+"|true|false|null|\[\]')


def mutate_value(r, line):
    """Replace one value token (outside the version string) by another value, so that the line stays well formed."""
    for _ in range(r.randint(1, 2)):
        ms = [m for m in VALUE_RE.finditer(line) if m.start() > 26]
        if not ms:
            break
        m = r.choice(ms)
        line = line[:m.start()] + r.choice(VALUE_TOKENS) + line[m.end():]
    return line


def field(line):
    if all(0x20 <= ord(c) < 0x7f for c in line):
        return line
    return "hex:" + line.encode("utf-8").hex()


def main():
    n, seed, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    r = random.Random(seed)
    with open(out, "w") as f:
        for _ in range(n):
            d, sig, post, line = canonical(r)
            k = r.random()
            if k < 0.15:
                pass
            elif k < 0.3:
                line = respell(r, line)
                if r.random() < 0.25:
                    line = mutate(r, line)
            elif k < 0.65:
                line = mutate_value(r, line)
                if r.random() < 0.15:
                    line = respell(r, line)
            else:
                line = mutate(r, line)
            # sometimes a wrong signature: a different type list than the line was made for
            if r.random() < 0.05:
                sig = "(" + "".join(rtype(r) for _ in range(r.randint(0, 3))) + ")" + ("V" if r.random() < 0.3 else rtype(r))
            f.write("%s\t%s\t%s\t%s\n" % (d, sig, post, field(line)))


main()
