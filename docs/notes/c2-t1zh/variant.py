# variant.py <Ir.lean in> <Ir.lean out> <kind>: diagnostic rewrites of the doc definition only.
#   flat:      methods as one literal list of every record name (no List.flatten)
#   noconst:   constants := []
#   noclasses: classes := []
#   onepart:   methods := List.flatten [part0] (the first 256 records only)
import re, sys
src, dst, kind = sys.argv[1:4]
t = open(src).read()
parts = sorted(re.findall(r'^def («#methodsmethodspart\d+») : [^\n]*:=\n  \[([^\n]*)\]', t, re.M))
assert parts, 'no parts'
line = re.search(r'^  methods := \(_root_\.List\.flatten \[[^\n]*\]\)$', t, re.M)
if kind == 'flat':
    names = ', '.join(body for _, body in parts)
    t = t[:line.start()] + f'  methods := [{names}]' + t[line.end():]
elif kind == 'onepart':
    t = t[:line.start()] + f'  methods := (_root_.List.flatten [{parts[0][0]}])' + t[line.end():]
elif kind == 'oneconst':
    m = re.search(r'^  constants := \[(«[^»]*»)[^\n]*$', t, re.M)
    t = t[:m.start()] + f'  constants := [{m.group(1)}]' + t[m.end():]
elif kind in ('noconst', 'noclasses'):
    field = 'constants' if kind == 'noconst' else 'classes'
    m = re.search(rf'^  {field} := [^\n]*$', t, re.M)
    t = t[:m.start()] + f'  {field} := []' + t[m.end():]
open(dst, 'w').write(t)
print(kind, 'parts', [p for p, _ in parts])
