#!/usr/bin/env python3
# Reviewer check for M12-F1 (docs/reviews/M12-F1.md): the `rule:` tokens of the forty `Tv*` fixtures' `covers:` lines.
# docs/fixture-format.md 3.3: "`rule:<name>` is a token from the rule list of `docs/ownership.md`", and "an `ownership-rule` accept names the
# rule it exercises ...; a reject names the rule its reason code breaks". The coverage rule counts each token as `rule:<name>@accept` or
# `@reject` by the part's verdict (docs/testing.md section 9), so a token must name a rule of the table, and:
#   (a) the name is a token of docs/ownership.md section 6's rule table (read from the document at run time);
#   (b) in a REJECT part, the rule's reject codes name one of the part's reason codes: the codes of the table's "Rejects (code)" column
#       and of the rule's paragraphs in section 6 ("or the rule whose refusal gives the code by its paragraph", 3.3); a rule with none is
#       reported as unchecked;
#   (c) for a token of the fixture's ACCEPT parts, for each compiler of its header, a judged method of those parts shows the shape of the
#       rule's "Accepts" column (per fixture, as M8-F1's set and the older fixtures' practice: a file part's token is inherited by every
#       method part), read from its goldens, for the rules whose shape is a fact of the IR or the manifest:
#         type-classes      "Arrays, value classes and owned classes ... as the type of a parameter, `this`, a result, a local or a field":
#                           a parameter (not a default-argument marker), result or local of an array or class type;
#         call-sites        "Arguments that may overlap ...; arguments of a value class; a fresh array and a parameter in one call":
#                           a `call` with a reference argument (a parameter of the target's descriptor or a receiver), as M8-F1's set;
#         dispatch          "A call resolved exactly, or by class-hierarchy analysis": a `call` with `dispatch` exact or cha;
#         statics           "a scalar or table read of an extracted constant": a `static` place;
#         params-borrowed   "A parameter's arrays and objects, `this` included, ... read and written in place": a reference parameter in the
#                           manifest's `reads` or `writes`;
#         fresh-allocations "A fresh array or object": a `new`, `newarray` or `multianewarray`;
#         nonnull-params    "An unflagged parameter under nonnull(p); M tested ...; null/M at a flagged parameter boundary": a reference parameter;
#         null-elements     "A fresh array of every dimension; one-path M tested/refined, or null/M at a nullable boundary": a
#                           `multianewarray`, a `nullcmp` or a nullable parameter.
#       Other rules are checked by (a) only.
# The judged methods of a part are the ids of its compiler's evidence result (tests/fixtures/expected/evidence), matched to the part's
# selector by docs/fixture-format.md section 4 (the file part alone, with no method part, has them all).
# Usage: covers.py [<repo root>]. Exit 0 when every subject's token passes and every control is recognised.
import json, os, re, sys

ROOT = sys.argv[1] if len(sys.argv) > 1 else '.'
JAVA = ['TvArrays', 'TvCalls', 'TvConstants', 'TvDivTwice', 'TvEffectOrder', 'TvIntEdges', 'TvJdk', 'TvLongEdges', 'TvLoops',
        'TvNearAliasPair', 'TvNearAmbiguousPath', 'TvNearArgsSame', 'TvNearDispatch', 'TvNearExternal', 'TvNearHandler', 'TvNearKeepPart',
        'TvNearNullRows', 'TvNearReturnParam', 'TvNearStaticWrite', 'TvObjects', 'TvOutlined', 'TvRecursion', 'TvSwitch', 'TvTypesParams']
KOTLIN = ['TvArrays', 'TvCalls', 'TvConstants', 'TvDivTwice', 'TvEffectOrder', 'TvIntEdges', 'TvKtDefault', 'TvKtNullable', 'TvKtUnsigned',
          'TvKtWhen', 'TvLongEdges', 'TvLoops', 'TvObjects', 'TvRecursion', 'TvSwitch', 'TvTypesParams']
SUBJECTS = [f'java/spec/{s}.java' for s in JAVA] + [f'kotlin/spec/{s}.kt' for s in KOTLIN]
# Controls: older fixtures whose every token passes (a) to (c); the check must pass them (else it would fail anything). Between them they
# exercise each shape of (c), under javac, ecj and kotlinc, and (b) for five rules.
CONTROLS = ['java/ownership/OwnDispatchLeaf.java', 'java/ownership/OwnArgsFreshAndParam.java', 'java/ownership/OwnClinitTable.java',
            'java/ownership/OwnParamWriteArray.java', 'java/ownership/OwnMaybeNullUse.java', 'kotlin/ownership/OwnMaybeNullUse.kt',
            'kotlin/ownership/OwnKtDataClassCopy.kt', 'java/ownership/OwnArgsSameRow.java', 'java/ownership/OwnExternalUnknown.java',
            'java/ownership/OwnAmbigParamTernary.java', 'java/ownership/OwnDispatchOverride.java', 'java/ownership/OwnReturnField.java']
# Plants: a control's every `covers:` line replaced by one token the texts do not give it; the check must fail each (else it would pass
# anything). One per kind of finding of round 1: a name outside the table, a reject code of another rule, an accept shape the goldens lack.
PLANTS = [('java/ownership/OwnParamWriteArray.java', 'rule:merge-points'),
          ('java/ownership/OwnExternalUnknown.java', 'rule:call-sites'),
          ('java/spec/Arith.java', 'rule:type-classes'),
          ('java/spec/Arith.java', 'rule:statics'),
          ('java/ownership/OwnParamWriteArray.java', 'rule:dispatch')]
SHAPED = ('type-classes', 'call-sites', 'dispatch', 'statics', 'params-borrowed', 'fresh-allocations', 'nonnull-params', 'null-elements')


def rule_table():
    """rule -> the codes of its row's "Rejects (code)" column and of its paragraphs in section 6 (`**`rule`...**` to the next one)."""
    lines = open(os.path.join(ROOT, 'docs/ownership.md'), encoding='utf-8').read().split('\n')
    start = lines.index('## 6. The rules')
    table, cur = {}, None
    for line in lines[start + 1:]:
        if line.startswith('#'):
            break
        m = re.match(r'\| `([a-z][a-z0-9-]*)` \|', line)
        if m:
            table[m.group(1)] = set(re.findall(r'`([A-Z][A-Z0-9_]{3,})(?::[^`]*)?`', line.split('|')[3]))
            continue
        m = re.match(r'\*\*`([a-z][a-z0-9-]*)`', line)
        if m:
            cur = m.group(1)
        elif line.startswith('**'):
            cur = None
        if cur in table:
            table[cur] |= set(re.findall(r'`([A-Z][A-Z0-9_]{3,})(?::[^`]*)?`', line))
    if len(table) < 10:
        raise SystemExit(f'FAIL: read only {len(table)} rules from docs/ownership.md section 6')
    return table


def parts(rel):
    file_part, method_parts, cur = {}, [], None
    for n, line in enumerate(open(os.path.join(ROOT, 'tests/fixtures', rel), encoding='utf-8')):
        line = line.rstrip('\n')
        if n == 0:
            continue
        if not line.startswith('//'):
            break
        m = re.match(r'// ([a-z]+): (.*)$', line)
        if not m:
            continue
        key, val = m.group(1), m.group(2).strip()
        if key == 'method':
            cur = {'method': val, 'line': n + 1}
            method_parts.append(cur)
        else:
            (cur if cur is not None else file_part)[key] = (val, n + 1)
    merged = []
    for p in method_parts or [{}]:
        q = {k: v for k, v in file_part.items()}
        q.update({k: v for k, v in p.items() if k not in ('method', 'line')})
        q['selector'] = p.get('method')
        merged.append(q)
    compilers = [c.strip() for c in file_part['compilers'][0].split(',')]
    return compilers, merged


def load(kind, comp, rel):
    stem = rel.rsplit('.', 1)[0]
    ext = {'ir': 'ir.json', 'manifest': 'manifest.json', 'evidence': 'evidence.json'}[kind]
    return json.load(open(os.path.join(ROOT, 'tests/fixtures/expected', kind, comp, f'{stem}.{ext}'), encoding='utf-8'))


def primary(rel, ids):
    pkg = rel.split('/')[-2]
    stem = rel.rsplit('/', 1)[1].rsplit('.', 1)[0]
    for c in (f'{pkg}.{stem}', f'{pkg}.{stem}Kt'):
        if any(i.startswith(c + '#') for i in ids):
            return c
    return f'{pkg}.{stem}'


def name_match(pattern, name):
    for w in ('-*', '$*'):
        if pattern.endswith(w):
            pre = pattern[:-2]
            return name.startswith(pre + w[0])
    return pattern == name


def select(sel, ids, prim):
    if sel is None:
        return list(ids)
    if '#' in sel:
        cls, rest = sel.split('#', 1)
        cls = prim.rsplit('.', 1)[0] + '.' + cls
    else:
        cls, rest = prim, sel
    name, desc = (rest.split('(', 1)[0], '(' + rest.split('(', 1)[1]) if '(' in rest else (rest, None)
    out = []
    for i in ids:
        c, r = i.split('#', 1)
        n, d = r.split('(', 1)[0], '(' + r.split('(', 1)[1]
        if c == cls and name_match(name, n) and (desc is None or desc == d):
            out.append(i)
    return out


def walk(x):
    if isinstance(x, dict):
        yield x
        for v in x.values():
            yield from walk(v)
    elif isinstance(x, list):
        for v in x:
            yield from walk(v)


def desc_params(target):
    ps = re.match(r'.*#[^(]*\((.*)\)', target).group(1)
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


def ref(t):
    return t[:1] in ('[', 'L')


def shows(rule, m, man):
    """The first fact of the method's IR `m` (and manifest entry `man`) that shows the rule's accept, or None."""
    if rule == 'type-classes':
        for p in m.get('params', []):
            if ref(p['type']) and p.get('kind') != 'marker':
                return f"parameter {p['name']}: {p['type']}"
        if ref(m.get('ret', {}).get('type', '')):
            return f"result {m['ret']['type']}"
        for l in m.get('locals', []):
            if ref(l['type']):
                return f"local {l['name']}: {l['type']}"
        return None
    nodes = list(walk(m.get('body', []))) + list(walk(m.get('outlines', [])))
    if rule == 'call-sites':
        for o in nodes:
            if o.get('k') == 'call':
                ps = desc_params(o['target'])
                if len(o['args']) > len(ps) or any(ref(p) for p in ps):
                    return f"call {o['target']}"
        return None
    if rule == 'dispatch':
        for o in nodes:
            if o.get('k') == 'call' and o.get('dispatch') in ('exact', 'cha'):
                return f"call {o['target']} ({o['dispatch']})"
        return None
    if rule == 'statics':
        for o in nodes:
            if o.get('k') == 'static':
                return f"static {o.get('class')}.{o.get('name')}"
        return None
    if rule == 'fresh-allocations':
        for o in nodes:
            if o.get('k') in ('new', 'newarray', 'multianewarray'):
                return o['k'] + ' ' + str(o.get('class') or o.get('type'))
        return None
    refs = [p['name'] for p in m.get('params', []) if ref(p['type']) and p.get('kind') != 'marker']
    if rule == 'params-borrowed':
        hit = [p for p in refs if p in (man.get('reads') or []) + (man.get('writes') or [])]
        return f"parameter {hit[0]} read or written" if hit else None
    if rule == 'nonnull-params':
        return f"reference parameter {refs[0]}" if refs else None
    if rule == 'null-elements':
        for o in nodes:
            if o.get('k') in ('multianewarray', 'nullcmp'):
                return o['k']
        nul = [p['name'] for p in m.get('params', []) if p.get('nullable')]
        return f"nullable parameter {nul[0]}" if nul else None
    raise ValueError(rule)


def check(rel, table, plant=None):
    """Lines `(ok, text)`: (a) and (b) for each `rule:` token of each part; (c) for each token of the fixture's ACCEPT parts and compiler.
    `plant` replaces the value of every part's `covers:` (a part without one gets it at line 0)."""
    out = []
    compilers, ps = parts(rel)
    if plant is not None:
        ps = [dict(p, covers=(plant, p.get('covers', (None, 0))[1])) for p in ps]
    accepts = {}  # rule -> (covers line, [selectors of the ACCEPT parts that carry it])
    for p in ps:
        if 'covers' not in p:
            continue
        cov_line = p['covers'][1]
        toks = [t.strip() for t in p['covers'][0].split(',')]
        verdict = p['verdict'][0]
        reasons = {r.strip().split(':', 1)[0] for r in p['reason'][0].split(',')} if 'reason' in p else set()
        where = f"{rel}:{cov_line}" + (f" [{p['selector']}]" if p['selector'] else '')
        for t in toks:
            if not t.startswith('rule:'):
                continue
            rule = t[5:]
            if rule not in table:
                text = f"{rel}:{cov_line} {t}: no such rule in docs/ownership.md section 6's table ({', '.join(sorted(table))})"
                if (False, text) not in out:  # once per line, not once per method part that inherits it
                    out.append((False, text))
                continue
            if verdict == 'REJECT':
                codes = table[rule]
                if not codes:
                    out.append((True, f"{where} {t}: unchecked (the table's Rejects column names no code)"))
                elif reasons & codes:
                    out.append((True, f"{where} {t}: reject {', '.join(sorted(reasons & codes))} is the rule's"))
                else:
                    out.append((False, f"{where} {t}: the part rejects with {', '.join(sorted(reasons))}; the rule's rejects are "
                                       f"{', '.join(sorted(codes))}"))
                continue
            line, sels = accepts.setdefault(rule, (cov_line, []))
            sels.append(p['selector'])
    for rule, (line, sels) in accepts.items():
        t = f'rule:{rule}'
        if rule not in SHAPED:
            out.append((True, f"{rel}:{line} {t}: a rule of the table (no shape check)"))
            continue
        for comp in compilers:
            ev = [x['id'] for x in load('evidence', comp, rel)['methods']]
            ir = {x['id']: x for x in load('ir', comp, rel)['methods']}
            man = {x['id']: x for x in load('manifest', comp, rel)['methods']}
            prim = primary(rel, ev)
            judged = []
            for sel in sels:
                got = select(sel, ev, prim)
                if sel and len(got) != 1:
                    out.append((False, f"{rel}:{line} {t} [{comp}]: selector {sel} matches {len(got)} judged methods"))
                judged += got
            hit = None
            for i in judged:
                s = shows(rule, ir.get(i, {}), man.get(i, {}))
                if s:
                    hit = f"{i}: {s}"
                    break
            out.append((bool(hit), f"{rel}:{line} {t} [{comp}]: " + (hit or
                        f"none of the {len(judged)} judged method(s) of its ACCEPT parts shows the rule's accept "
                        f"(docs/ownership.md, the rule table)")))
    return out


def main():
    table = rule_table()
    fail = 0
    for rel in CONTROLS:
        res = check(rel, table)
        if not res:
            print(f'FAIL control {rel}: no rule: token checked'); fail += 1
        for ok, text in res:
            print(('ok   control ' if ok else 'FAIL control ') + text)
            fail += not ok
    for rel, token in PLANTS:
        bad = [text for ok, text in check(rel, table, plant=token) if not ok]
        print((f'ok   plant {rel} {token}: caught: ' + bad[0]) if bad else f'FAIL plant {rel} {token}: not caught')
        fail += not bad
    for rel in SUBJECTS:
        for ok, text in check(rel, table):
            print(('ok   ' if ok else 'FAIL ') + text)
            fail += not ok
    print(f'{"FAIL" if fail else "ok"}: {fail} failing')
    return 1 if fail else 0


if __name__ == '__main__':
    sys.exit(main())
