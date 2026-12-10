#!/usr/bin/env python3
"""Candidate forms of a generated Funs.lean (M4-T11a, docs/notes/lean-size-probe.md).

Usage: forms.py FORM < Funs.lean > Funs.form.lean
FORM is a '+'-separated list of transforms, applied left to right:

  comments   drop the trailing '-- line N' comments
  root       drop '_root_.' (the upper bound of "fewer repeated _root_. paths": right for a package with no class named
             like a runtime namespace, which the probe's generated programs are)
  binds      explicit binds in place of 'do': 'E >>= fun x =>' and the lets of a term, no 'do' keyword
  retok      '.ok' written '_root_.JResult.ok' (no dot-identifier to resolve against the expected type)
  deadlets   drop each pure 'let x := e' whose x is named nowhere later in its definition, until none is left
  consts     each literal 'N#32' / '(-N#64)' is a constant '«#k32_N»' of the module (one closed term for every use)
  bif        'bif c then a else b' (cond on the Bool) in place of 'if c then a else b' (ite on 'c = true')
  typed      the type of the bound variable written in 'let x := e' and 'let x ← e' when e is a runtime operation or a call of a
             function of the file with a result that is not a tuple (the types are read from lean/AchatesExec and from the file's own defs)
  partialdef DIAGNOSTIC ONLY, not a form that could be taken: 'partial def' in place of 'def ... partial_fixpoint' (with an Inhabited instance
             for JResult), to see what the monotonicity proofs and the kernel's check of D2's fixpoints cost
  noreuse    'set_option compiler.reuse false' after the two options of Funs (no reset/reuse code in the C)
  noclosed   'set_option compiler.extract_closed false' (no closed-term cells in the C)

A transform is a function of the whole text. It reads the emitter's layout (docs/naming.md, "Generated code"): one item a line,
a block is the run of lines at one indentation, 'else' at the indentation of its 'if'.
"""
import re
import sys

LINE_COMMENT = re.compile(r"  -- line \d+$")


def comments(text):
    return "\n".join(LINE_COMMENT.sub("", l) for l in text.split("\n"))


def root(text):
    return text.replace("_root_.", "")


def retok(text):
    return re.sub(r"(?<![\w.])\.ok\b", "_root_.JResult.ok", text)


def _indent(l):
    return len(l) - len(l.lstrip(" "))


def _is_code(l):
    s = l.strip()
    return s != "" and not s.startswith("--")


def _split_comment(l):
    m = LINE_COMMENT.search(l)
    return (l[: m.start()], m.group(0)) if m else (l, "")


BIND = re.compile(r"^(\s*)let (.+?) ← (.*)$")
DO_HEAD = re.compile(r"^(.*(?::=|=>)) do$")


def _binder(b):
    """The binder of 'let b ← e' as the argument of a lambda."""
    if " : " in b and not b.startswith("("):
        name, ty = b.split(" : ", 1)
        return "(" + name + " : " + ty + ")"
    return b


def binds(text):
    lines = text.split("\n")
    code = [i for i, l in enumerate(lines) if _is_code(l)]
    nxt = {}
    for a, b in zip(code, code[1:]):
        nxt[a] = b
    out = []
    for i, l in enumerate(lines):
        if not _is_code(l):
            out.append(l)
            continue
        body, comment = _split_comment(l)
        ind = _indent(l)
        s = body.strip()
        # inside a def: indented lines. Column 0 lines are heads ('def', 'partial_fixpoint', 'mutual', 'end', 'set_option', 'import')
        if ind == 0:
            m = DO_HEAD.match(body)
            out.append((m.group(1) + comment) if m else l)
            continue
        m = DO_HEAD.match(body)
        if m:                                    # 'let jp : T := fun (x : U) => do'
            out.append(m.group(1) + comment)
            continue
        mb = BIND.match(body)
        if mb:
            binder, expr = _binder(mb.group(2)), mb.group(3)
            out.append(" " * ind + expr + " >>= fun " + binder + " =>" + comment)
            continue
        if s.startswith(("let ", "if ", "else")):
            out.append(l)
            continue
        j = nxt.get(i)
        is_tail = j is None or _indent(lines[j]) < ind
        if is_tail:
            out.append(l)                         # '.ok e', a call or a jump that ends the block
        else:
            out.append(" " * ind + s + " >>= fun _ =>" + comment)
    return "\n".join(out)


TOKEN = re.compile(r"«[^»]*»|[A-Za-z_][A-Za-z0-9_']*")
PURE_LET = re.compile(r"^(\s*)let («[^»]*»|[A-Za-z_][A-Za-z0-9_']*)(?: : [^:=]*)? := ")


def deadlets(text):
    lines = text.split("\n")
    # definitions: from a column-0 'def' to the next column-0 line that is not a def's own body
    changed = True
    while changed:
        changed = False
        keep = [True] * len(lines)
        # the span of each definition
        starts = [i for i, l in enumerate(lines) if l.startswith("def ")]
        for k, st in enumerate(starts):
            en = len(lines)
            for j in range(st + 1, len(lines)):
                if lines[j] and not lines[j].startswith(" "):
                    en = j
                    break
            # names used at or after each line, scanning backwards
            used = set()
            for i in range(en - 1, st, -1):
                l = _split_comment(lines[i])[0]
                m = PURE_LET.match(l)
                if m and m.group(2) not in used and not l.rstrip().endswith("=>"):
                    keep[i] = False
                    changed = True
                    # the right-hand side of a dropped let uses nothing
                    continue
                for t in TOKEN.findall(l):
                    used.add(t)
        lines = [l for l, k in zip(lines, keep) if k]
    return "\n".join(lines)


LITERAL = re.compile(r"\(-(\d+)#(32|64)\)|(?<![\w#])(\d+)#(32|64)")


def consts(text):
    names = {}

    def sub(m):
        if m.group(1) is not None:
            n, w, neg = m.group(1), m.group(2), True
        else:
            n, w, neg = m.group(3), m.group(4), False
        name = "«#k" + w + "_" + ("n" if neg else "") + n + "»"
        names[name] = ("(-" + n + "#" + w + ")" if neg else n + "#" + w, "_root_.JInt" if w == "32" else "_root_.JLong")
        return name

    # the literal in a type or in a definition head would be wrong; the emitter writes none there
    body = LITERAL.sub(sub, text)
    defs = "".join("def " + k + " : " + t + " := " + v + "\n" for k, (v, t) in sorted(names.items()))
    marker = "set_option maxRecDepth 16384\n"
    return body.replace(marker, marker + "\n" + defs, 1)


def bif(text):
    out = []
    for l in text.split("\n"):
        m = re.match(r"^(\s*)(else )?if (.*) then(  -- line \d+)?$", l)
        out.append((m.group(1) + (m.group(2) or "") + "bif " + m.group(3) + " then" + (m.group(4) or "")) if m else l)
    return "\n".join(out)


def _runtime_types():
    """Operation name -> result type (without JResult), for the operations with no implicit argument, from lean/AchatesExec/Java."""
    import glob
    import os
    here = os.path.dirname(os.path.abspath(__file__))
    ops = {}
    for f in glob.glob(os.path.join(here, "../../../lean/AchatesExec/Java/*.lean")):
        for l in open(f):
            m = re.match(r"^sealed def (\w+)\b(.*?) :=", l)
            if not m or "{" in m.group(2):
                continue
            head = m.group(2)
            depth = 0
            cut = None
            for i, c in enumerate(head):
                if c in "([":
                    depth += 1
                elif c in ")]":
                    depth -= 1
                elif c == ":" and depth == 0:
                    cut = i
            if cut is None:
                continue
            ret = head[cut + 1:].strip()
            ret = re.sub(r"^JResult ", "", ret)
            if re.search(r"[α]|rest|\bUnit\b", ret):
                continue
            ops[m.group(1)] = ret
    return ops


def _qualify(ty):
    return re.sub(r"\b(J[A-Z][A-Za-z]*|Bool)\b", r"_root_.\1", ty)


def typed(text):
    ops = _runtime_types()
    funs = {}
    for l in text.split("\n"):
        m = re.match(r"^def (\S+) .* : _root_\.JResult (.+?) :=( do)?$", l)
        if m and not m.group(2).startswith("("):
            funs[m.group(1)] = m.group(2)
    out = []
    for l in text.split("\n"):
        m = re.match(r"^(\s*)let («[^»]*»|[A-Za-z_][A-Za-z0-9_']*) (:=|←) (?:_root_\.)?(Java\.)?(\S+)(.*)$", l)
        ty = None
        if m:
            callee = m.group(5)
            if m.group(4):
                ty = ops.get(callee)
                if ty is not None:
                    ty = _qualify(ty)
            elif m.group(3) == "←":
                ty = funs.get(callee)
        if ty:
            out.append(m.group(1) + "let " + m.group(2) + " : " + ty + " " + m.group(3) + " " + (("_root_." if "_root_." in l.split(m.group(3), 1)[1][:8] else "")) + ((m.group(4) or "")) + m.group(5) + m.group(6))
        else:
            out.append(l)
    return "\n".join(out)


def _option(text, option):
    marker = "set_option maxRecDepth 16384\n"
    if marker not in text:
        raise SystemExit("forms.py: Funs.lean has no maxRecDepth line")
    return text.replace(marker, marker + option + "\n", 1)


def partialdef(text):
    lines = text.split("\n")
    out = []
    marked = set()
    for i, l in enumerate(lines):
        if l == "partial_fixpoint":
            j = len(out) - 1
            while j >= 0 and not out[j].startswith("def "):
                j -= 1
            marked.add(j)
            continue
        out.append(l)
        # indexes shift only by the dropped lines, which come after the def they belong to: marks are on `out`
    out = [("partial " + l) if i in marked else l for i, l in enumerate(out)]
    text = "\n".join(out)
    marker = "set_option maxRecDepth 16384\n"
    inst = "\ninstance {α : Type} : Inhabited (_root_.JResult α) := ⟨_root_.JResult.div⟩\n"
    return text.replace(marker, marker + inst, 1)


TRANSFORMS = {
    "partialdef": partialdef,
    "typed": typed,
    "deadlets": deadlets,
    "consts": consts,
    "bif": bif,
    "noreuse": lambda t: _option(t, "set_option compiler.reuse false"),
    "noclosed": lambda t: _option(t, "set_option compiler.extract_closed false"),
    "comments": comments,
    "root": root,
    "retok": retok,
    "binds": binds,
}


def apply(form, text):
    if form in ("", "base"):
        return text
    for name in form.split("+"):
        if name not in TRANSFORMS:
            raise SystemExit("forms.py: no form " + name + " (" + ", ".join(sorted(TRANSFORMS)) + ")")
        text = TRANSFORMS[name](text)
    return text


if __name__ == "__main__":
    if len(sys.argv) != 2:
        raise SystemExit(__doc__)
    sys.stdout.write(apply(sys.argv[1], sys.stdin.read()))
