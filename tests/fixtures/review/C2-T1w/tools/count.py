#!/usr/bin/env python3
# count.py <Funs.lean> [v]: the reviewer's own count of every `mutual` block of a written model, by docs/ownership.md section 7,
# "Mutual-block bound" (decision "C2-T1za"'s five measures): n, R, J, N, Q, P, A and the exact comparison (Fraction, no
# rounding). N_f counts each step once and every token of the function's text: its expressions, its binding patterns
# (`_` too) and its signature (each parameter's name and type, the result type; not the function's own name). a_f is the
# number of parameters as written, w_f the number of top-level components of the result (1 when it is no product).
# One line a block, named by its first function; with `v`, one more line a function (s, b, N_f, references, a, w). The
# checker's FIXPOINT_BLOCK detail and its verdict are compared with these numbers by run.sh. It reads a model's text
# only; no product code.
import re, sys
from fractions import Fraction
JM, NM, QM, PM, AM = 16384, 16384, 8388608, 1048576, 131072
SEG = r"(?:«[^»]+»|[A-Za-z_][A-Za-z_0-9']*)"
TOK = re.compile(r"-?\d+(?:#\d+)?|" + SEG + r"(?:\." + SEG + r")*|\|\||&&|==|!=")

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
    out, cur, fn = [], None, None
    for line in text.split('\n'):
        s = uncomment(line).strip()
        if s == 'mutual': cur = []; continue
        if s == 'end' and cur is not None: out.append(cur); cur = None; continue
        if cur is None: continue
        if s.startswith('def '):
            name = TOK.match(s[4:]).group(0); fn = [name, [], s[4 + len(name):]]; cur.append(fn); continue
        if not s or s in ('else', 'partial_fixpoint'): continue
        fn[1].append(s)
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
        if not sig.endswith(tail): raise SystemExit("count: a signature does not end in `:= do`: " + sig[:120])
        sig = sig[:-len(tail)].rstrip()
    parts = top_split(sig, ':')          # every parameter's colon is inside its brackets
    if len(parts) != 2: raise SystemExit("count: a signature without one result type: " + sig[:120])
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
        elif depth == 0 and not c.isspace(): raise SystemExit("count: a parameter outside brackets: " + sig[:120])
    # the result's components: those of the product the result type is applied to, or of the type itself
    groups = [g for g in top_split(result, ' ') if g]
    inner = groups[-1].strip()
    if inner.startswith('(') and inner.endswith(')') and len(top_split(inner, ' ')) == 1: inner = inner[1:-1]
    elif len(groups) > 1: inner = groups[-1]
    else: inner = result
    w = len(top_split(inner, '×'))
    return len(TOK.findall(sig)), a, w

def measure(block):
    names = {f[0] for f in block}
    R = N = Q = P = A = 0; per = []
    for name, lines, sig in block:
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
    n = len(block); J = n * R
    score = Fraction(J, JM) + Fraction(N, NM) + Fraction(Q, QM) + Fraction(P, PM) + Fraction(A, AM)
    return n, R, J, N, Q, P, A, score, per

if __name__ == '__main__':
    text = open(sys.argv[1], encoding='utf-8').read()
    for b in blocks(text):
        n, R, J, N, Q, P, A, score, per = measure(b)
        rel = 'within' if score <= 1 else 'above'
        print("%s n=%d R=%d J=%d N=%d Q=%d P=%d A=%d score=%.6f %s maxsteps=%d" % (b[0][0], n, R, J, N, Q, P, A, float(score), rel, max(p[1] for p in per)))
        if len(sys.argv) > 2:
            for p in per: print("   %s s=%d b=%d N_f=%d refs=%d a=%d w=%d" % p)
