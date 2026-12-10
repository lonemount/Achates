#!/usr/bin/env python3
# Reviewer fixture (M3-T16b): writes cases.tsv, hand-picked lines of the M3 types on which the Java codec and the bridge
# must agree (verdict and canonical text; the verdicts themselves are not written here: pins.tsv holds the ones the text
# decides). Every type of up to three dimensions over the six primitive types, as the one parameter, the return and the
# one written parameter, against every token of a list of values of every kind and edge; then pairs of parameters.
import os
V = '{"v":"achates-value/0.1"'
cases = []
def c(dir, sig, post, line): cases.append((dir, sig, post, line))
BASES = "ZBSCIJ"
TYPES = [d * "[" + b for d in range(4) for b in BASES]
TOKENS = ["0", "1", "-1", "127", "128", "-128", "-129", "255", "256", "32767", "32768", "-32768", "-32769", "65535", "65536",
          "2147483647", "2147483648", "-2147483648", "-2147483649", "9223372036854775807", "99999999999999999999",
          "-0", "1.0", "1e1", "01", "+1", '"0"', '"1"', '"-1"', '"9223372036854775807"', '"9223372036854775808"',
          '"-9223372036854775808"', '"-9223372036854775809"', '"-0"', '"01"', '""', '"x"', '"a"', "true", "false", "null",
          "[]", "[null]", "[1]", "[-1]", '["1"]', "[true]", "[1.5]", "[128]", "[65536]", "[[]]", "[[1]]", "[[null]]", "[null,[1]]",
          "[[[]]]", "[[[1]]]", "[[[null]]]", "[[[[1]]]]", "[[1],[2,3],[]]", "[[true],[false]]", '[["1"],[]]', "{}", '{"a":1}',
          "[ 1 ]", "[ [ 1 ] ]", "[null,null]", "[[],[]]", "[1,null]", "[65535,0]", "[-128,127]", "[-32768,32767]",
          "[2147483647,-2147483648]", '["9223372036854775807","-9223372036854775808"]']
for t in TYPES:
    for tok in TOKENS:
        c("in", "(%s)V" % t, "", V + ',"args":[' + tok + ']}')
        c("out", "()%s" % t, "", V + ',"ok":' + tok + ',"post":[]}')
        c("out", "(%s)V" % t, t, V + ',"ok":null,"post":[' + tok + ']}')
        c("out", "(%s)I" % t, t, V + ',"ok":1,"post":[' + tok + ']}')
# pairs: each parameter of two takes each token of a shorter list
SHORT = ["0", "128", "-1", "65536", '"1"', "1", "true", "null", "[]", "[null]", "[1]", "[[1]]", "[128]", "[65536]", '["1"]', "1.5", "01"]
PAIRS = ["B", "C", "I", "J", "Z", "[I", "[C", "[[I"]
for a in PAIRS:
    for b in PAIRS:
        for x in SHORT:
            for y in SHORT:
                c("in", "(%s%s)V" % (a, b), "", V + ',"args":[' + x + ',' + y + ']}')
        c("out", "(%s%s)V" % (a, b), a + b, V + ',"ok":null,"post":[' + SHORT[0] + ',' + SHORT[0] + ']}')
        c("out", "(%s%s)V" % (a, b), a + b, V + ',"ok":null,"post":[[1],[1]]}')
        c("out", "(%s%s)V" % (a, b), a + b, V + ',"ok":null,"post":[null,null]}')
        c("out", "(%s%s)V" % (a, b), a, V + ',"ok":null,"post":[null,null]}')
# every descriptor string of one or two characters, and some longer, as the parameters and as post
import string
CH = "ZBSCIJVFDL[;)(i "
for x in CH:
    c("in", "(%s)V" % x, "", V + ',"args":[1]}')
    c("out", "()%s" % x, "", V + ',"ok":1,"post":[]}')
    c("out", "()V", x, V + ',"ok":null,"post":[1]}')
    for y in CH:
        c("in", "(%s%s)V" % (x, y), "", V + ',"args":[1,1]}')
        c("out", "()%s%s" % (x, y), "", V + ',"ok":1,"post":[]}')
        c("out", "()V", x + y, V + ',"ok":null,"post":[1,1]}')
for d in [28, 29, 30, 31, 32, 33, 40]:
    sig = "(" + "[" * d + "I)V"
    for inner in ["7", "", "null", "[7]", "[]", "2147483648", "1.5"]:
        for extra in [-1, 0, 1, 2]:
            dd = max(0, d + extra)
            c("in", sig, "", V + ',"args":[' + "[" * dd + inner + "]" * dd + ']}')
            c("out", "()" + "[" * d + "I", "", V + ',"ok":' + "[" * dd + inner + "]" * dd + ',"post":[]}')
            c("out", "()V", "[" * d + "I", V + ',"ok":null,"post":[' + "[" * dd + inner + "]" * dd + ']}')
        c("in", sig, "", V + ',"args":[' + "[" * (d - 1) + "null" + "]" * (d - 1) + ']}')
        c("in", sig, "", V + ',"args":[null]}')
def enc(line):
    if "\t" in line or any(ord(ch) < 0x20 or ord(ch) == 0x7f for ch in line):
        return "hex:" + line.encode("utf-8").hex()
    return line
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "cases.tsv")
with open(out, "w", encoding="utf-8") as f:
    f.write("# Reviewer fixture (M3-T16b): hand-picked agreement cases of the M3 types for Diff.java and Diff.lean, written by cases.py.\n")
    f.write("# dir <TAB> sig <TAB> post <TAB> line\n")
    for d, s, p, l in cases:
        f.write(f"{d}\t{s}\t{p}\t{enc(l)}\n")
print(len(cases), "cases")
