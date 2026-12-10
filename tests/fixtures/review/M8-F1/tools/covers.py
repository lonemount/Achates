#!/usr/bin/env python3
# Reviewer check for M8-F1 (docs/reviews/M8-F1.md): a `rule:` token in a fixture's `covers:` line counts toward the coverage table's
# `rule:<name>@accept` (docs/fixture-format.md 3.3), so an ACCEPT part that carries it must show the shape that docs/ownership.md's
# rule table lists under "Accepts" for that rule. Read from the part's goldens (IR and manifest), per compiler of its header:
#   rule:exceptions   "A `throw` of a fresh exception of a modeled class": a `throw` statement in the IR;
#   rule:summaries    "A method that calls itself, and methods that call each other": a cycle among the IR's `call` targets
#                     (the callees of docs/ownership.md section 8);
#   rule:call-sites   "Arguments that may overlap ...; arguments of a value class; a fresh array and a parameter in one call":
#                     a `call` with a reference argument (an array or class parameter of the target's descriptor, or a receiver).
# Usage: covers.py [<repo root>]. Exit 0 when every subject passes and every control is recognised.
import json, os, re, sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else '.'
STEMS = ['AlgoBinSearch', 'AlgoChecksumLen', 'AlgoEarlyReturn', 'AlgoGcdEdge', 'AlgoLoopCalls', 'AlgoMinValue',
         'AlgoNestedLoops', 'AlgoPopNegative', 'AlgoPrecondition', 'AlgoWrapSum']
SUBJECTS = [f'java/tricky/{s}.java' for s in STEMS] + [f'kotlin/tricky/{s}.kt' for s in STEMS]
# Controls: parts that do exercise each rule; the check must find the shape in them (else it would pass anything vacuously).
CONTROLS = {'rule:exceptions': 'java/ownership/OwnExnThrowFresh.java', 'rule:summaries': 'java/tricky/RecursionArray.java',
            'rule:call-sites': 'java/spec/CallVoid.java'}

def walk(x):
    if isinstance(x, dict):
        yield x
        for v in x.values():
            yield from walk(v)
    elif isinstance(x, list):
        for v in x:
            yield from walk(v)

def header(rel):
    fields = {}
    for line in open(os.path.join(ROOT, 'tests/fixtures', rel), encoding='utf-8'):
        if line.startswith('package') or line.startswith('import'):
            break
        m = re.match(r'// ([a-z-]+): (.*)', line)
        if m and m.group(1) not in fields:
            fields[m.group(1)] = m.group(2).strip()
    return fields

def goldens(rel, compiler):
    stem = rel.rsplit('.', 1)[0]
    ir = json.load(open(os.path.join(ROOT, 'tests/fixtures/expected/ir', compiler, stem + '.ir.json'), encoding='utf-8'))
    man = json.load(open(os.path.join(ROOT, 'tests/fixtures/expected/manifest', compiler, stem + '.manifest.json'), encoding='utf-8'))
    return ir, man

def ref_params(desc):
    ps = re.match(r'.*#[^(]*\((.*)\)', desc).group(1)
    out, i = [], 0
    while i < len(ps):
        j = i
        while ps[j] == '[':
            j += 1
        if ps[j] == 'L':
            j = ps.index(';', j)
        out.append(ps[i:j + 1])
        i = j + 1
    return out

def shows(token, ir, man):
    if token == 'rule:exceptions':
        return [f"{m['id']}" for m in ir['methods'] for o in walk(m) if o.get('k') == 'throw']
    if token == 'rule:summaries':
        g = {m['id']: [o['target'] for o in walk(m) if o.get('k') == 'call'] for m in ir['methods']}
        hits = []
        for start in g:
            seen, todo = set(), list(g[start])
            while todo:
                n = todo.pop()
                if n == start:
                    hits.append(start)
                    break
                if n in seen or n not in g:
                    continue
                seen.add(n)
                todo.extend(g[n])
        return hits
    if token == 'rule:call-sites':
        hits = []
        for m in ir['methods']:
            for o in walk(m):
                if o.get('k') != 'call':
                    continue
                ps = ref_params(o['target'])
                if len(o['args']) > len(ps) or any(p[0] in '[L' for p in ps):
                    hits.append(f"{m['id']} -> {o['target']}")
        return hits
    raise ValueError(token)

fail = 0
for token, rel in CONTROLS.items():
    h = header(rel)
    if token not in [t.strip() for t in h['covers'].split(',')]:
        print(f'FAIL control {rel}: its covers line lacks {token}'); fail += 1; continue
    for c in [x.strip() for x in h['compilers'].split(',')]:
        hits = shows(token, *goldens(rel, c))
        print(('ok  ' if hits else 'FAIL') + f' control {rel} [{c}] {token}: ' + (hits[0] if hits else 'shape not found'))
        fail += not hits
for rel in SUBJECTS:
    h = header(rel)
    if h.get('verdict') != 'ACCEPT':
        continue
    toks = [t.strip() for t in h['covers'].split(',')]
    for c in [x.strip() for x in h['compilers'].split(',')]:
        ir, man = goldens(rel, c)
        for token in [t for t in toks if t in ('rule:exceptions', 'rule:summaries', 'rule:call-sites')]:
            hits = shows(token, ir, man)
            print(('ok  ' if hits else 'FAIL') + f' {rel} [{c}] {token}: ' + (hits[0] if hits else
                  'no part of it shows the rule\'s accept (docs/ownership.md, the rule table)'))
            fail += not hits
print(f'{"FAIL" if fail else "ok"}: {fail} failing')
sys.exit(1 if fail else 0)
