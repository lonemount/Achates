#!/usr/bin/env python3
# Reviewer fixture (M1-T4b): writes known-diff.tsv, the lines on which the Java codec and the bridge give
# different ids by design, the lines on which they differed by a bug of the codec until M2-T10, now pinned
# as agreements (each with the verdict of each side), and the lines of B, S, C and array signatures whose
# verdict is written from the format's text (both sides must give exactly it). The escapes are built from pieces so that no
# editor or transport decodes a surrogate pair into the character it spells.
import os
V = '{"v":"achates-value/0.1"'
BS = "\\"
def u(h): return BS + "u" + h             # the six characters \uXXXX
E = chr(0x1F600)                          # a raw U+1F600
PAIR = u("d83d") + u("de00")              # its escaped surrogate pair
PAIR1 = u("d83d") + u("de01")             # U+1F601's
FW = "００３１"           # fullwidth 0031: not hex digits in JSON (they were digits to Character.digit)
seg = "a" + ".a" * 2499
rows = [
 "# Reviewer fixture (M1-T4b): lines on which the two readers give different ids by design (both refuse), and the",
 "# lines on which they differed by a bug of the Java codec until M2-T10, pinned as agreements.",
 "# dir <TAB> sig <TAB> post <TAB> line <TAB> Lean verdict <TAB> Java verdict. Written by known_diff.py.",
 "# A Lean `Char` cannot be a surrogate, so every \\uD800-\\uDFFF escape is read as U+FFFD (decision M1-T4b item 6).",
 "# Two different surrogate escapes as two member names: equal here, different in Java.",
 ("in","(I)I","", V + ',"' + u("d800") + '":1,"' + u("d801") + '":2,"args":[1]}', "ERR duplicate-member", "ERR unknown-member"),
 ("in","(I)I","", V + ',"' + PAIR + '":1,"' + PAIR1 + '":2,"args":[1]}', "ERR duplicate-member", "ERR unknown-member"),
 ("in","(I)I","", V + ',"' + u("fffd") + '":1,"' + u("d800") + '":2,"args":[1]}', "ERR duplicate-member", "ERR unknown-member"),
 ("in","(I)I","", V + ',"' + u("d800") + '":1,"' + u("dc00") + '":2,"args":[1]}', "ERR duplicate-member", "ERR unknown-member"),
 "# The reverse, not in the decision's text: a raw character and its surrogate-pair escape are one name in Java",
 "# (the pair decodes to the character) and two names here (two U+FFFD against one scalar).",
 ("in","(I)I","", V + ',"' + E + '":1,"' + PAIR + '":2,"args":[1]}', "ERR unknown-member", "ERR duplicate-member"),
 ("in","(I)I","", V + ',"' + PAIR + '":1,"' + E + '":2,"args":[1]}', "ERR unknown-member", "ERR duplicate-member"),
 ("out","()I","", V + ',"' + E + '":1,"' + PAIR + '":2,"ok":1,"post":[]}', "ERR unknown-member", "ERR duplicate-member"),
 "# The Java codec's \\u digits took any Unicode digit (`Character.digit`): found by this review, fixed by M2-T10.",
 "# RFC 8259 HEXDIG is ASCII, and both readers now refuse a fullwidth digit (alone or beside ASCII ones), a digit of",
 "# another script, and the characters just outside each ASCII hex range; ASCII digits of either case still read.",
 "# Agreements, pinned so that a reader that takes them again is seen.",
 ("in","(J)J","", V + ',"args":["' + BS + "u" + FW + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(I)I","", V + ',"args":[' + BS + "u" + FW + ']}', "ERR syntax", "ERR syntax"),
 ("out","()I","", V + ',"thr' + BS + "u００６f" + 'w":"X"}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u003１" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u٠٠٣١" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00/1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00:1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00@1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00G1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00`1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u00g1" + '"]}', "ERR syntax", "ERR syntax"),
 ("in","(J)J","", V + ',"args":["' + BS + "u0031" + '"]}', 'OK ' + V + ',"args":["1"]}', 'OK ' + V + ',"args":["1"]}'),
 ("in","(J)J","", V + ',"args":["' + BS + "u003F" + '"]}', "ERR number-format", "ERR number-format"),
 ("in","(J)J","", V + ',"args":["' + BS + "u003f" + '"]}', "ERR number-format", "ERR number-format"),
 "# In every position a surrogate escape can reach a value, both refuse.",
 ("in","(J)J","", V + ',"args":["' + u("d800") + '"]}', "ERR number-format", "ERR number-format"),
 ("out","()I","", V + ',"throw":"' + u("d800") + '"}', "ERR bad-class-name", "ERR bad-class-name"),
 ("out","()I","", V + ',"throw":"a' + PAIR + '"}', "ERR bad-class-name", "ERR bad-class-name"),
 ("out","()I","", V + ',"fail":"' + u("d800") + '"}', "ERR bad-fail-code", "ERR bad-fail-code"),
 ("in","(I)I","", '{"v":"achates-value/0.1' + u("d800") + '","args":[1]}', "ERR version", "ERR version"),
 ("in","(I)I","", V + ',"' + u("d800") + '":1,"args":[1]}', "ERR unknown-member", "ERR unknown-member"),
 ("in","(I)I","", V + ',"args' + u("d800") + '":[1]}', "ERR unknown-member", "ERR unknown-member"),
 ("in","(I)I","", V + ',"' + u("d800") + '":1,"' + u("d800") + '":2,"args":[1]}', "ERR duplicate-member", "ERR duplicate-member"),
 ("in","(I)I","", V + ',"' + u("fffd") + '":1,"' + u("fffd") + '":2,"args":[1]}', "ERR duplicate-member", "ERR duplicate-member"),
 ("in","(I)I","", V + ',"' + E + '":1,"' + E + '":2,"args":[1]}', "ERR duplicate-member", "ERR duplicate-member"),
 "# The Java codec's class-name test was a regular expression with a repeated group, and `java.util.regex` recursed",
 "# once per segment: a name of 2,500 segments overflowed the stack (`CRASH java.lang.StackOverflowError`): found by",
 "# this review, fixed by M2-T10 (one linear pass). The format has no length rule: both accept the name, and both",
 "# refuse it with a dot added at either end or doubled inside. Checked on both sides since M2-T10.",
 ("out","()I","", V + ',"throw":"' + seg + '"}', 'OK ' + V + ',"throw":"' + seg + '"}', 'OK ' + V + ',"throw":"' + seg + '"}'),
 ("out","()V","", V + ',"throw":"' + seg + '"}', 'OK ' + V + ',"throw":"' + seg + '"}', 'OK ' + V + ',"throw":"' + seg + '"}'),
 ("out","()I","", V + ',"throw":"' + seg + '."}', "ERR bad-class-name", "ERR bad-class-name"),
 ("out","()I","", V + ',"throw":".' + seg + '"}', "ERR bad-class-name", "ERR bad-class-name"),
 ("out","()I","", V + ',"throw":"' + seg + '..a"}', "ERR bad-class-name", "ERR bad-class-name"),
 ("out","()I","", V + ',"throw":"' + seg + '.1"}', "ERR bad-class-name", "ERR bad-class-name"),
]
# ---- Since M3-T16a the Java codec reads `B`, `S`, `C` and arrays (docs/value-format.md section 2, decision "M3-T16a"), and
# since M3-T16b so does the bridge (decision "M3-T16b"). Between the two tasks the bridge's column was `ERR unsupported-type`
# for every line below; now both columns are the verdict sections 2 to 6 and 9 give the line, written here from the text,
# not from either codec, so that a reader that takes one of them otherwise is seen: `B`, `S`, `C` are read as `I` is, in
# their range (section 3); an array is a JSON array or `null`, and `1` is neither (section 4: `type-mismatch`); `ok:null` is
# the null array for an array return and `type-mismatch` for a scalar one (section 4); `args` of the wrong length is
# `arity`; the values are checked left to right, `ok` before `post` (section 9); a `post` descriptor neither codec reads
# (`x`) is `unsupported-type`, before any line. (The M3-T16b review's set, tests/fixtures/review/M3-T16b/, pins many more.)
rows.append("# Since M3-T16a (decision \"M3-T16a\") and M3-T16b (decision \"M3-T16b\"): signatures of B, S, C and arrays, read by both.")
rows.append("# Both verdicts are written from docs/value-format.md sections 2-6 and 9, not from either codec.")
U = "ERR unsupported-type"
def both(dir, sig, post, line, verdict): rows.append((dir, sig, post, line, verdict, verdict))
for sig in ["(B)I", "(S)I", "(C)I", "([I)I", "(I)B", "(I)C", "(I)S", "(I)[I"]:
    param_arr = sig.startswith("([")          # the one parameter is an int[]
    ret_arr = sig.endswith(")[I")             # the return is an int[]
    both("in", sig, "", V + ',"args":[1]}', "ERR type-mismatch" if param_arr else 'OK ' + V + ',"args":[1]}')
    both("in", sig, "", V + ',"args":[]}', "ERR arity")
    both("out", sig, "", V + ',"ok":1,"post":[]}', "ERR type-mismatch" if ret_arr else 'OK ' + V + ',"ok":1,"post":[]}')
    both("out", sig, "", V + ',"ok":null,"post":[]}', 'OK ' + V + ',"ok":null,"post":[]}' if ret_arr else "ERR type-mismatch")
    both("out", sig, "", V + ',"throw":"X"}', 'OK ' + V + ',"throw":"X"}')
    for post in ["B", "I"]:
        both("out", sig, post, V + ',"ok":1,"post":[1]}', "ERR type-mismatch" if ret_arr else 'OK ' + V + ',"ok":1,"post":[1]}')
    both("out", sig, "x", V + ',"timeout":true}', U)
rows.append("# A `post` of type B beside a signature of the M1 types (`ok:1` against `J` or `V` is `type-mismatch`, found before `post`).")
for sig in ["()I", "(I)I", "(IJ)I", "(IJZ)J", "()V", "(IJ)V"]:
    ret = sig[sig.index(")") + 1:]
    both("out", sig, "B", V + ',"ok":1,"post":[1]}', 'OK ' + V + ',"ok":1,"post":[1]}' if ret == "I" else "ERR type-mismatch")
out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "known-diff.tsv")
with open(out, "w", encoding="utf-8") as f:
    for r in rows:
        f.write(r + "\n" if isinstance(r, str) else "\t".join(r) + "\n")
print("written", sum(1 for r in rows if not isinstance(r, str)), "lines")
