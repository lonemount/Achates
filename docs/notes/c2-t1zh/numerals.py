# numerals.py <Ir.lean>...: bare numerals (outside strings) in method records, in the doc's classes
# field, and in constant definitions (their nodes included).
import re, sys
def count(s):
    s = re.sub(r'"(?:[^"\\]|\\.)*"', '""', s)
    s = re.sub(r'«[^»]*»', 'N', s)
    return len(re.findall(r'(?<![\w.])\d+(?![\w.])', s))
for path in sys.argv[1:]:
    t = open(path).read()
    defs = dict((m.group(1), m.group(2)) for m in re.finditer(r'^def (\S+) : [^\n]*?:=\n?(.*?)(?=^def |\Z)', t, re.S | re.M))
    rec = sum(count(v) for k, v in defs.items() if k.startswith('«#method') and 'part' not in k)
    con = sum(count(v) for k, v in defs.items() if k.startswith('«#constant'))
    m = re.search(r'^  classes := ([^\n]*)$', defs.get('doc', ''), re.M)
    cls = count(m.group(1)) if m else -1
    print(path.split('/c2t1zh/')[1], 'records', rec, 'classes', cls, 'constants', con)
