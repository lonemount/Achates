# depth.py <Ir.lean>: an estimate of each definition's term nesting, counting one level for each
# enclosing bracket and, inside a list literal, one level for each element before (List.cons chain).
# Prints the deepest definitions, and the doc's deepest path with named definitions expanded.
import re, sys
text = open(sys.argv[1]).read()
defs = {}
for m in re.finditer(r'^def (\S+) : .*?:=\n?(.*?)(?=^def |\Z)', text, re.S | re.M):
    defs[m.group(1)] = m.group(2)
name_re = re.compile(r'«[^»]*»')
memo = {}
def depth(name, stack=()):
    if name in memo: return memo[name]
    body = defs[name]
    best = 0; st = []  # stack of [kind, position]
    i = 0; cur = 0
    def level():
        return sum(1 + (p if k == '[' else 0) for k, p in st)
    while i < len(body):
        c = body[i]
        if c == '"':
            j = body.index('"', i + 1)
            while body[j - 1] == '\\': j = body.index('"', j + 1)
            i = j + 1; continue
        if c in '([{':
            st.append([c, 0])
        elif c in ')]}':
            if st: st.pop()
        elif c == ',':
            if st: st[-1][1] += 1
        elif c == '«':
            j = body.index('»', i)
            ref = body[i:j + 1]
            if ref in defs and ref != name:
                best = max(best, level() + depth(ref, stack + (name,)))
            i = j + 1; continue
        best = max(best, level())
        i += 1
    memo[name] = best
    return best
for n in defs: depth(n)
recs = sorted(((memo[n], n) for n in defs if n.startswith('«#method') and 'part' not in n), reverse=True)
print('records:', len(recs), 'deepest:', recs[:5])
for n in defs:
    if 'part' in n or n == 'doc': print(n, memo[n])
