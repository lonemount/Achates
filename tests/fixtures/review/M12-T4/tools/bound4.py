#!/usr/bin/env python3
"""M12-T4 review: the validation's bound, read on a package's Funs.lean (C2-T1n; added at C2-T1x).

usage: bound4.py <Funs.lean> [v]      (goldens4.py loads this file and calls component_methods)

The rule, from the texts and from no product code (the constants below are the decision's, not read from the emitter):
  - docs/naming.md, "The IR semantics": "A method one of whose functions is in a block above the validation's bound has
    the construct kind `call.component`, which the covered set does not hold (decision "C2-T1v"). A block is above the
    validation's bound when its five measures exceed `TvEmitter`'s J_TV, N_TV, Q_TV, P_TV and A_TV by the form of the
    bound of "Recursion and the order of definitions", when one of its functions has more parameters, or more
    components of its result, than `TvEmitter`'s WIDTH_TV, or when one of its methods has more parameters than
    `TvEmitter`'s CALL_WIDTH_TV or its methods more parameters in all than `TvEmitter`'s CALL_PARAMS_TV (decision
    "C2-T1ze")."
  - decision "C2-T1ze", item 2 (docs/decisions.md): J_TV = J_MAX, N_TV = 2,048, Q_TV = Q_MAX, P_TV = P_MAX and
    A_TV = 16,384, "in integers `512 J + 4,096 N + Q + 8 P + 512 A <= 8,388,608`"; `WIDTH_TV` = 48 ("no function of the
    block has more than 48 parameters or more than 48 components of its result (the a_f and w_f of decision "C2-T1za",
    item 1, as the checker counts them)"); `CALL_WIDTH_TV` = 16 ("no method of the block has more than 16 parameters");
    `CALL_PARAMS_TV` = 128 ("the methods of the block have at most 128 parameters in all"); "A method of the block is a
    function of it that is a method's own model, not a loop's or a join's."
  - the unit and the five measures: docs/ownership.md section 7, "Mutual-block bound" (a block of at least two
    functions, the emitter's `mutual` command; decision "C2-T1v", item 2: "A function that is no block (a `def`, or a
    single `def ... partial_fixpoint`) is not judged here"). n functions, R occurrences of their names in the block's
    bodies, J = nR; s_f the body steps of f (conditional heads and terminals too; signatures, comments, `else` and
    `partial_fixpoint` are no steps), b_f those steps but the pure `let ... := ...` bindings whose text holds no `←`;
    N_f each step once and every token of the function's expressions, binding patterns (`_` too) and signature (each
    parameter's name and type, the result type; a qualified or quoted name, a literal and a logical operator one token
    each; keywords and punctuation none); a_f the parameters as written, w_f the top-level components of the result (1
    for no product); N = sum N_f, Q = sum s_f^2, P = sum b_f N_f, A = sum a_f max(a_f, w_f).
The count is the one this reviewer wrote for C2-T1w's set (tests/fixtures/review/C2-T1w/tools/count.py, which that set
compares with every detail the checker prints); copied here so that this set reads no other set's file.

Which method a function belongs to is the comment the model's writer puts over each definition (docs/naming.md, "The
shape of a method"; goldens4.py's funs_def reads the same line): `-- <id> (<compiler>)` over a method's own function,
`-- <id> <part> <n>` over a loop's, an outline's or a join's.
"""
import re, sys

J_TV, N_TV, Q_TV, P_TV, A_TV = 16384, 2048, 8388608, 1048576, 16384
WIDTH_TV, CALL_WIDTH_TV, CALL_PARAMS_TV = 48, 16, 128
FACE = 8388608          # 512 J + 4,096 N + Q + 8 P + 512 A <= 8,388,608, the decision's integers
WEIGHTS = (FACE // J_TV, FACE // N_TV, FACE // Q_TV, FACE // P_TV, FACE // A_TV)
assert WEIGHTS == (512, 4096, 1, 8, 512)

SEG = r"(?:«[^»]+»|[A-Za-z_][A-Za-z_0-9']*)"
TOK = re.compile(r"-?\d+(?:#\d+)?|" + SEG + r"(?:\." + SEG + r")*|\|\||&&|==|!=")
OWNER = re.compile(r"^-- (.*) (\((?:javac|ecj|kotlinc|assembler)\)|[a-z]+ \d+)$")

class BoundError(Exception):
    pass

def uncomment(s):
    q = st = False; i = 0
    while i < len(s):
        c = s[i]
        if st:
            if c == '\\': i += 1
            elif c == '"': st = False
        elif q:
            if c == '»': q = False
        elif c == '«': q = True
        elif c == '"': st = True
        elif s.startswith('--', i): return s[:i]
        i += 1
    return s

def split_binding(s):
    q = False
    for i, c in enumerate(s):
        if c == '«': q = True
        elif c == '»': q = False
        elif not q and c == '←': return i, 1
        elif not q and s.startswith(':=', i): return i, 2
    return -1, 0

def blocks(text):
    """The `mutual ... end` commands of a model's text: a list of blocks, each a list of functions
    [name, step lines, signature text, owner id or None, own (the method's own model)]."""
    out, cur, fn, last = [], None, None, None
    for line in text.split('\n'):
        s = uncomment(line).strip()
        if cur is not None and not s and line.startswith('-- '):
            last = line; continue
        if s == 'mutual': cur = []; last = None; continue
        if s == 'end' and cur is not None: out.append(cur); cur = None; continue
        if cur is None: continue
        if s.startswith('def '):
            name = TOK.match(s[4:]).group(0)
            m = OWNER.match(last) if last is not None else None
            fn = [name, [], s[4 + len(name):], m.group(1) if m else None, bool(m) and m.group(2).startswith('(')]
            cur.append(fn); last = None; continue
        if not s or s in ('else', 'partial_fixpoint'): continue
        fn[1].append(s)
    if cur is not None: raise BoundError("a `mutual` without its `end`")
    return out

def top_split(s, sep):
    """s cut at each `sep` outside every bracket and quoted name"""
    out, depth, q, start = [], 0, False, 0
    for i, c in enumerate(s):
        if q: q = c != '»'
        elif c == '«': q = True
        elif c in '([{': depth += 1
        elif c in ')]}': depth -= 1
        elif depth == 0 and s.startswith(sep, i): out.append(s[start:i]); start = i + len(sep)
    out.append(s[start:])
    return out

def signature(sig):
    """(tokens, a_f, w_f) of a definition's text after its name: `(p : T) ... : R := do`"""
    sig = sig.strip()
    for tail in ('do', ':='):
        if not sig.endswith(tail): raise BoundError("a signature does not end in `:= do`: " + sig[:120])
        sig = sig[:-len(tail)].rstrip()
    parts = top_split(sig, ':')          # every parameter's colon is inside its brackets
    if len(parts) != 2: raise BoundError("a signature without one result type: " + sig[:120])
    binders, result = parts[0].strip(), parts[1].strip()
    a, depth, q, start = 0, 0, False, 0
    for i, c in enumerate(binders):
        if q: q = c != '»'
        elif c == '«': q = True
        elif c in '([{':
            if depth == 0: start = i + 1
            depth += 1
        elif c in ')]}':
            depth -= 1
            if depth == 0: a += len(TOK.findall(top_split(binders[start:i], ':')[0]))
        elif depth == 0 and not c.isspace(): raise BoundError("a parameter outside brackets: " + sig[:120])
    # the result's components: those of the product the result type is applied to, or of the type itself
    groups = [g for g in top_split(result, ' ') if g]
    inner = groups[-1].strip()
    if inner.startswith('(') and inner.endswith(')') and len(top_split(inner, ' ')) == 1: inner = inner[1:-1]
    elif len(groups) > 1: inner = groups[-1]
    else: inner = result
    w = len(top_split(inner, '×'))
    return len(TOK.findall(sig)), a, w

def measure(block):
    """(n, R, J, N, Q, P, A, per function (name, s_f, b_f, N_f, references, a_f, w_f)) of one block"""
    names = {f[0] for f in block}
    R = N = Q = P = A = 0; per = []
    for name, lines, sig, _owner, _own in block:
        s_f = len(lines); b = refs = 0
        nodes, a, w = signature(sig)
        for s in lines:
            refs += sum(1 for t in TOK.findall(s) if t in names)
            pure = False
            if s.startswith('let '):
                i, k = split_binding(s)
                if i >= 0:
                    pure = k == 2 and '←' not in s
                    nodes += len(TOK.findall(s[4:i]))      # the binding pattern
                    s = s[i + k:].strip()
            if not pure: b += 1
            s = re.sub(r'^(?:else )?if\s+', '', s); s = re.sub(r'\s+then$', '', s); s = re.sub(r'^\.ok\s+', '', s)
            nodes += len(TOK.findall(s))
        nf = nodes + s_f
        R += refs; N += nf; Q += s_f * s_f; P += b * nf; A += a * max(a, w); per.append((name, s_f, b, nf, refs, a, w))
    n = len(block)
    return n, R, n * R, N, Q, P, A, per

def above(block):
    """The reasons for which the block is above the validation's bound, in the sentence's order; none when it is within."""
    n, R, J, N, Q, P, A, per = measure(block)
    why = []
    total = sum(x * y for x, y in zip(WEIGHTS, (J, N, Q, P, A)))
    if total > FACE:
        why.append(f"five measures: 512*{J} + 4096*{N} + {Q} + 8*{P} + 512*{A} = {total} > {FACE}")
    for name, _s, _b, _nf, _refs, a, w in per:
        if a > WIDTH_TV: why.append(f"{name}: {a} parameters > WIDTH_TV {WIDTH_TV}")
        if w > WIDTH_TV: why.append(f"{name}: {w} result components > WIDTH_TV {WIDTH_TV}")
    own = [(f[0], p[5]) for f, p in zip(block, per) if f[4]]
    for name, a in own:
        if a > CALL_WIDTH_TV: why.append(f"method {name}: {a} parameters > CALL_WIDTH_TV {CALL_WIDTH_TV}")
    if sum(a for _, a in own) > CALL_PARAMS_TV:
        why.append(f"the block's {len(own)} methods: {sum(a for _, a in own)} parameters in all > CALL_PARAMS_TV {CALL_PARAMS_TV}")
    return why

def component_methods(funs_text):
    """{method id: the first reason} for every method one of whose functions is in a block above the validation's bound,
    and the number of blocks read. A function of a block with no owner comment is an error: its method cannot be told."""
    out, bs = {}, blocks(funs_text)
    for b in bs:
        if len(b) < 2: raise BoundError(f"a `mutual` command of {len(b)} function(s) at {b[0][0] if b else '?'}")
        for f in b:
            if f[3] is None: raise BoundError(f"no `-- <id> ...` comment over the block function {f[0]}")
        why = above(b)
        if why:
            for f in b: out.setdefault(f[3], why[0])
    return out, len(bs)

if __name__ == '__main__':
    for b in blocks(open(sys.argv[1], encoding='utf-8').read()):
        n, R, J, N, Q, P, A, per = measure(b)
        total = sum(x * y for x, y in zip(WEIGHTS, (J, N, Q, P, A)))
        why = above(b)
        print(f"{b[0][0]} n={n} R={R} J={J} N={N} Q={Q} P={P} A={A} sum={total} of {FACE} "
              f"methods={sum(1 for f in b if f[4])} {'above: ' + '; '.join(why) if why else 'within'}")
        if len(sys.argv) > 2:
            for f, p in zip(b, per):
                print("   %s s=%d b=%d N_f=%d refs=%d a=%d w=%d" % p, "method" if f[4] else "part", "of", f[3])
