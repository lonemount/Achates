#!/usr/bin/env python3
"""C2-T1s review: a reader of the text of the IR's Lean-term writer, written from decision "C2-T1r", item 1 (a).

  check.py doc <dir> <name> pin|cut    <name>.Ir.lean against <name>.want (tools/Docs.java wrote both)
  check.py levels <dir>                the files of `Docs levels` against the cut that the decision states
  check.py controls <dir> <name>       the reader itself: five wrong forms of <name>.Ir.lean (one literal as before the change,
                                       two parts in the other order, one named twice, one left out, one entry replaced) must
                                       each fail `doc`
  check.py flat <dir> <name> <out>     <name>.Ir.lean with `example : <the field> = <the list as one literal> := rfl` for each of
                                       the document's three lists, for the kernel
  check.py eval <dir> <name> <out>     <name>.Ir.lean with an `#eval` that compares the methods' ids, the classes' names and the
                                       constants' field names, in order, with the .want lists (sizes the kernel's `rfl` is not
                                       for; run.sh does not run it: 65,537 methods take 190 CPU seconds and 7.9 GB)
  check.py part-names <file> <out> rfl|eval
                                       a file of `Docs levels` of kind methods as a Lean module: entry `e<i>` is the refused record
                                       of id "<i>", and the list the writer wrote is compared with the literal (rfl) or by ids (eval)

The reader knows three forms of a list and nothing else: a literal `[x, y]`, `(_root_.List.flatten [<names>])`, and a name whose
definition is one of the three. A list or a list of names longer than 256 entries, a name without a definition, one used twice,
one never used, one used before its definition and a part of another type are each a failure.
"""
import hashlib
import re
import sys

LIMIT = 256
TYPES = {
    "methods": "_root_.Sem.Ir.MethodRecord", "classes": "_root_.Sem.Ir.Class", "constants": "_root_.Sem.Ir.Constant",
    "fields": "_root_.Sem.Ir.Field", "body": "_root_.Sem.Ir.Stmt", "locals": "_root_.Sem.Ir.Local",
    "outlines": "_root_.Sem.Ir.Outline",
}
KINDS = {
    "statements": "_root_.Sem.Ir.Stmt", "cases": "(_root_.List _root_.String × _root_.List _root_.Sem.Ir.Stmt)",
    "outlines": "_root_.Sem.Ir.Outline", "locals": "_root_.Sem.Ir.Local", "fields": "_root_.Sem.Ir.Field",
    "classes": "_root_.Sem.Ir.Class", "methods": "_root_.Sem.Ir.MethodRecord", "constants": "_root_.Sem.Ir.Constant",
}
DEF = re.compile(r"def («[^»]*») : ([^\n]*) :=\n  ([^\n]*)\n?\Z")
PART = re.compile(r"«#[a-z]+[0-9a-zA-Z]*part[0-9]+»\Z")
OPEN, CLOSE = "[({", "])}"


class Bad(Exception):
    pass


def span(text, at):
    """The end of the term that starts at `at`: a name, or a bracketed term with its strings."""
    if text[at] == "«":
        return text.index("»", at) + 1
    if text[at] not in OPEN:
        raise Bad(f"no term at {text[at:at + 40]!r}")
    depth, i = 0, at
    while i < len(text):
        c = text[i]
        if c == '"':
            i += 1
            while text[i] != '"':
                i += 2 if text[i] == "\\" else 1
        elif c in OPEN:
            depth += 1
        elif c in CLOSE:
            depth -= 1
            if depth == 0:
                return i + 1
        i += 1
    raise Bad("an unbalanced term")


def entries(text):
    """The entries of the literal `[...]`, each as its text."""
    if not (text.startswith("[") and span(text, 0) == len(text)):
        raise Bad(f"not one literal: {text[:60]!r}")
    out, depth, start, i = [], 0, 1, 1
    while i < len(text) - 1:
        c = text[i]
        if c == '"':
            i += 1
            while text[i] != '"':
                i += 2 if text[i] == "\\" else 1
        elif c in OPEN:
            depth += 1
        elif c in CLOSE:
            depth -= 1
        elif c == "," and depth == 0:
            out.append(text[start:i].strip())
            start = i + 1
        i += 1
    last = text[start:len(text) - 1].strip()
    if last or out:
        out.append(last)
    return out


def every_literal(text):
    """The count of entries of every `[...]` of a text, nested ones too, without splitting it."""
    counts, stack, i = [], [], 0
    while i < len(text):
        c = text[i]
        if c == '"':
            i += 1
            while text[i] != '"':
                i += 2 if text[i] == "\\" else 1
        elif c in OPEN:
            stack.append([c, 0, i])
        elif c in CLOSE:
            kind, commas, at = stack.pop()
            if kind == "[":
                counts.append(0 if text[at + 1:i].strip() == "" else commas + 1)
        elif c == "," and stack:
            stack[-1][1] += 1
        i += 1
    return counts


class Text:
    def __init__(self, text):
        self.defs, self.order, self.used = {}, {}, {}
        self.blocks = text.split("\n\n")
        for index, block in enumerate(self.blocks):
            m = DEF.match(block)
            if m:
                if m.group(1) in self.defs:
                    raise Bad(f"{m.group(1)} is defined twice")
                self.defs[m.group(1)] = (m.group(2), m.group(3))
                self.order[m.group(1)] = index
        for block in self.blocks:
            for n in every_literal(block):
                if n > LIMIT:
                    raise Bad(f"a literal of {n} entries in the block {block[:70]!r}")

    def expand(self, term, element, user, depth=0):
        """The entries of a list term, in order. `user` is the block that holds the term."""
        if depth > 8:
            raise Bad("more than 8 levels of names")
        if term.startswith("«"):
            if term not in self.defs:
                raise Bad(f"{term} has no definition")
            if self.order[term] >= user:
                raise Bad(f"{term} is used before its definition")
            self.used[term] = self.used.get(term, 0) + 1
            if self.used[term] > 1:
                raise Bad(f"{term} is named twice")
            kind, body = self.defs[term]
            if kind != "_root_.List " + element:
                raise Bad(f"{term} has the type {kind}")
            return self.expand(body, element, self.order[term], depth + 1)
        if term.startswith("(_root_.List.flatten "):
            if not term.endswith(")"):
                raise Bad("an unclosed flatten")
            names = entries(term[len("(_root_.List.flatten "):-1])
            if not names or len(names) > LIMIT:
                raise Bad(f"a list of {len(names)} part names")
            out = []
            for name in names:
                if not name.startswith("«"):
                    raise Bad(f"a list under flatten holds {name[:40]!r}, not a name")
                out += self.expand(name, element, user, depth + 1)
            return out
        got = entries(term)
        if len(got) > LIMIT:
            raise Bad(f"a literal of {len(got)} entries")
        return got

    def field(self, record, name):
        """The term after `<name> := ` in a record's text."""
        at = record.find(name + " := ")
        if at < 0:
            raise Bad(f"no {name} in {record[:60]!r}")
        at += len(name) + 4
        return record[at:span(record, at)]


def quoted(text):
    return [m.group(1) for m in re.finditer(r'"((?:[^"\\]|\\.)*)"', text)]


def read_want(path):
    want = {}
    for line in open(path, encoding="utf-8").read().splitlines():
        name, key = line.split("\t", 1)
        want.setdefault(name, [])
        if key != "-":
            want[name].append(key)
    return want


def load(directory, name):
    text = open(f"{directory}/{name}.Ir.lean", encoding="utf-8").read()
    t = Text(text)
    doc = next((i for i, b in enumerate(t.blocks) if b.startswith("def doc : ")), None)
    if doc is None:
        raise Bad("no doc block")
    lines = t.blocks[doc].split("\n")
    if (len(lines) != 5 or lines[0] != "def doc : _root_.Sem.Ir.Doc := {" or lines[4] != "}"
            or not lines[1].startswith("  methods := ") or not lines[2].startswith("  classes := ")
            or not lines[3].startswith("  constants := ")):
        raise Bad("the doc block is not its five lines")
    roots = {"methods": lines[1][13:], "classes": lines[2][13:], "constants": lines[3][15:]}
    return text, t, doc, roots


def lists(t, doc, roots, want):
    """Every list the document names, expanded: (list, its entries as text, its keys)."""
    out = {}
    methods = t.expand(roots["methods"], TYPES["methods"], doc)
    for i, name in enumerate(methods):
        if name != f"«#method{i}»":
            raise Bad(f"methods[{i}] is {name[:40]}")
        if name not in t.defs or t.defs[name][0] != TYPES["methods"] or t.order[name] >= doc:
            raise Bad(f"{name} is no method record defined before doc")
    out["methods"] = (methods, [quoted(t.defs[name][1])[0] for name in methods])
    classes = t.expand(roots["classes"], TYPES["classes"], doc)
    out["classes"] = (classes, [quoted(c)[0] for c in classes])
    constants = t.expand(roots["constants"], TYPES["constants"], doc)
    for name in constants:
        if not re.match(r"«#constant[0-9a-f]{64}»\Z", name) or name not in t.defs or t.defs[name][0] != TYPES["constants"]:
            raise Bad(f"constants holds {name[:40]}, not a constant's definition")
    out["constants"] = (constants, [quoted(t.defs[name][1])[1] for name in constants])
    record = t.defs["«#method0»"][1] if "«#method0»" in t.defs else ""
    block = t.order.get("«#method0»", 0)
    if "fields" in want:
        root = next(c for c in classes if quoted(c)[0] == "p.Root")
        home = doc
        for name, (_, body) in t.defs.items():
            if root in body:
                home = t.order[name]
        fields = t.expand(t.field(root, "fields"), TYPES["fields"], home)
        out["fields"] = (fields, [quoted(f)[0] for f in fields])
    if "body" in want:
        body = t.expand(t.field(record, "body"), TYPES["body"], block)
        out["body"] = (body, ["return" if s == "(.ret none)" else quoted(s)[-1] for s in body])
    if "locals" in want:
        local = t.expand(t.field(record, "locals"), TYPES["locals"], block)
        out["locals"] = (local, [quoted(x)[0] for x in local])
    if "outlines" in want:
        outlines = t.expand(t.field(record, "outlines"), TYPES["outlines"], block)
        out["outlines"] = (outlines, [re.match(r"\{ id := (\d+),", o).group(1) for o in outlines])
    return out


def check_doc(directory, name, group):
    text, t, doc, roots = load(directory, name)
    want = read_want(f"{directory}/{name}.want")
    got = lists(t, doc, roots, want)
    for key in want:
        if got[key][1] != want[key]:
            first = next((i for i, (a, b) in enumerate(zip(got[key][1], want[key])) if a != b), min(len(got[key][1]), len(want[key])))
            raise Bad(f"{key}: {len(got[key][1])} entries for {len(want[key])}, the first difference at {first}")
    # A leaf list of classes holds at most 256 nodes: a class and the fields written inside it.
    for part, (kind, body) in t.defs.items():
        if kind == "_root_.List " + TYPES["classes"] and body.startswith("["):
            nodes = sum(1 + (len(entries(t.field(c, "fields"))) if t.field(c, "fields").startswith("[") else 0) for c in entries(body))
            if nodes > LIMIT:
                raise Bad(f"{part} holds {nodes} nodes")
    nodes = sum(1 + (len(entries(t.field(c, "fields"))) if t.field(c, "fields").startswith("[") else 0)
                for c in (entries(roots["classes"]) if roots["classes"].startswith("[") else []))
    if nodes > LIMIT:
        raise Bad(f"the inline list of classes holds {nodes} nodes")
    for part in t.defs:
        if PART.match(part) and t.used.get(part, 0) != 1 and not part.startswith("«#cases"):
            # A part under a record's own definition is reached through that record: count its uses in the text.
            if len(re.findall(re.escape(part), text)) != 2:
                raise Bad(f"{part} is named {len(re.findall(re.escape(part), text)) - 1} times")
    listed = set(got["methods"][0]) | set(got["constants"][0])
    for part in t.defs:
        if re.match(r"«#(method\d+|constant[0-9a-f]{64})»\Z", part) and part not in listed:
            raise Bad(f"{part} is in no list")
    above = [key for key in ("methods", "classes", "constants") if not roots[key].startswith("[")]
    new = [p for p in t.defs if p.startswith("«#methodsmethodspart") or p.startswith("«#constantsconstantspart")]
    flattens = [b for _, b in t.defs.values() if b.startswith("(_root_.List.flatten ")]
    if group == "pin" and (new or flattens):
        raise Bad("a document within the bound has a part of methods or constants, or a named list of part names")
    if group == "cut" and not (new or flattens):
        raise Bad("a document above the bound has no new part")
    sizes = ", ".join(f"{key} {len(got[key][1])}" for key in got)
    return f"{name}: {sizes}; {len(t.defs)} definitions, {len(flattens)} named lists of part names, above the bound: {' '.join(above) or 'none'}"


def check_controls(directory, name):
    import os
    import tempfile
    text = open(f"{directory}/{name}.Ir.lean", encoding="utf-8").read()
    line = re.search(r"\n  methods := \(_root_\.List\.flatten \[([^\]]*)\]\)\n", text)
    if not line or line.group(1).count(",") < 2:
        raise Bad("the control document's methods are not three parts or more")
    parts = [x.strip() for x in line.group(1).split(",")]
    first = re.search(r"\ndef " + re.escape(parts[0]) + r" : [^\n]* :=\n  \[([^\n]*)\]\n", text)
    entries_ = first.group(1).split(", ")
    flat = []
    for part in parts:
        flat += re.search(r"\ndef " + re.escape(part) + r" : [^\n]* :=\n  \[([^\n]*)\]\n", text).group(1).split(", ")
    root = lambda xs: text.replace(line.group(0), "\n  methods := (_root_.List.flatten [" + ", ".join(xs) + "])\n")
    wrong = {
        "one literal": text.replace(line.group(0), "\n  methods := [" + ", ".join(flat) + "]\n"),
        "two parts in the other order": root([parts[1], parts[0]] + parts[2:]),
        "a part named twice": root([parts[0]] + parts),
        "a part left out": root(parts[1:]),
        "an entry replaced": text.replace(first.group(0), first.group(0).replace(entries_[0] + ", " + entries_[1], entries_[1] + ", " + entries_[1], 1)),
    }
    with tempfile.TemporaryDirectory(dir=directory) as tmp:
        shutil_copy = open(f"{directory}/{name}.want", encoding="utf-8").read()
        for label, changed in wrong.items():
            if changed == text:
                raise Bad(f"the control `{label}` changes nothing")
            open(f"{tmp}/{name}.Ir.lean", "w", encoding="utf-8").write(changed)
            open(f"{tmp}/{name}.want", "w", encoding="utf-8").write(shutil_copy)
            try:
                check_doc(tmp, name, "cut")
            except Bad:
                continue
            raise Bad(f"the reader passes the control `{label}`")
    return f"controls: the reader fails each of {len(wrong)} wrong forms of {name}"


def old_records(kind, nodes, count):
    """The text of RecordWriter.records before the change, for `count` entries `e<i>` of `nodes` nodes each."""
    terms = [f"e{i}" for i in range(count)]
    if nodes * count <= LIMIT:
        return [], "[" + ", ".join(terms) + "]"
    parts, start, size = [], 0, 0
    for i in range(count):
        if size + nodes > LIMIT:
            parts.append(terms[start:i])
            start, size = i, 0
        size += nodes
    parts.append(terms[start:])
    names = [f"«#{kind}KEYpart{i}»" for i in range(len(parts))]
    defs = [f"\ndef {n} : _root_.List {KINDS[kind]} :=\n  [{', '.join(p)}]\n" for n, p in zip(names, parts)]
    return defs, names[0] if len(names) == 1 else "(_root_.List.flatten [" + ", ".join(names) + "])"


def check_levels(directory):
    import os
    done = 0
    for file in sorted(os.listdir(directory)):
        kind, nodes, count = file[:-5].split("-")
        nodes, count = int(nodes), int(count)
        text = open(f"{directory}/{file}", encoding="utf-8").read()
        body, _, root = text.rpartition("\nroot := ")
        root = root.rstrip("\n")
        try:
            t = Text(body.lstrip("\n"))
            got = t.expand(root, KINDS[kind], len(t.blocks))
            if got != [f"e{i}" for i in range(count)]:
                raise Bad(f"{len(got)} entries for {count}, or another order")
            for part, (_, part_body) in t.defs.items():
                if t.used.get(part, 0) != 1:
                    raise Bad(f"{part} is named {t.used.get(part, 0)} times")
                if part_body.startswith("[") and len(entries(part_body)) * nodes > LIMIT:
                    raise Bad(f"{part} holds {len(entries(part_body)) * nodes} nodes")
            defs, old_root = old_records(kind, nodes, count)
            leaves = len(defs)
            if leaves <= LIMIT:
                if text != "".join(defs) + "\nroot := " + old_root + "\n":
                    raise Bad("a list whose part names are within the bound is not written as before")
            else:
                if not text.startswith("".join(defs) + "\ndef "):
                    raise Bad("the parts of the list itself are not the ones written before")
                # The decision's levels: each list of names is cut the same way until one of at most 256 is left.
                levels, n = 0, leaves
                while n > LIMIT:
                    n, levels = -(-n // LIMIT), levels + 1
                named = len([b for _, b in t.defs.values() if b.startswith("(_root_.List.flatten ")])
                expect, m = 0, leaves
                while m > LIMIT:
                    m = -(-m // LIMIT)
                    expect += m
                if named != expect or len(entries(root[len("(_root_.List.flatten "):-1])) != n:
                    raise Bad(f"{named} named lists of part names for {expect}, or the last list is not of {n} names")
        except Bad as e:
            print(f"FAIL levels {file}: {e}")
            return 1
        done += 1
    print(f"levels: {done} lists, every kind, each cut as decided and joined in order")
    return 0


def lean_string(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'


def write_probe(directory, name, out, mode):
    text, t, doc, roots = load(directory, name)
    want = read_want(f"{directory}/{name}.want")
    got = lists(t, doc, roots, want)
    if not text.endswith("\nend Ir\n"):
        raise Bad("the text does not end with `end Ir`")
    lines = []
    if mode == "flat":
        for key in ("methods", "classes", "constants"):
            lines.append(f"example : doc.{key} = [{', '.join(got[key][0])}] := rfl")
        nested = {"body": "(match «#method0» with | .lifted m => m.body | _ => [])",
                  "locals": "(match «#method0» with | .lifted m => m.locals | _ => [])",
                  "outlines": "(match «#method0» with | .lifted m => m.outlines | _ => [])",
                  "fields": "(doc.classes.getLast?.map (·.fields)).getD []"}
        for key, term in nested.items():
            if key in got and len(got[key][0]) <= 1000:
                lines.append(f"example : {term} = [{', '.join(got[key][0])}] := rfl")
        lines.append(f'#eval s!"flat ok {name} {{doc.methods.length}} {{doc.classes.length}} {{doc.constants.length}}"')
    else:
        # The expected lists are read from the .want file when the module runs: a literal of that size is no Lean term
        # the elaborator takes.
        import os
        path = lean_string(os.path.abspath(f"{directory}/{name}.want"))
        lines.append("def «got methods» : _root_.List _root_.String :=\n"
                     "  doc.methods.map fun | .refused id _ => id | .lifted m => m.id")
        lines.append("def «got classes» : _root_.List _root_.String := doc.classes.map (·.name)")
        lines.append("def «got constants» : _root_.List _root_.String :=\n"
                     "  doc.constants.map fun | .scalar _ n _ _ => n | .array _ n _ _ _ => n")
        lines.append("#eval show _root_.IO _root_.Unit from do\n"
                     f"  let want ← _root_.IO.FS.lines {path}\n"
                     "  let pick (key : _root_.String) : _root_.List _root_.String := want.toList.filterMap fun line =>\n"
                     "    match line.splitOn \"\\t\" with\n"
                     "    | [k, v] => if k == key && v != \"-\" then some v else none\n"
                     "    | _ => none\n"
                     "  unless «got methods» == pick \"methods\" do throw (.userError \"methods differ\")\n"
                     "  unless «got classes» == pick \"classes\" do throw (.userError \"classes differ\")\n"
                     "  unless «got constants» == pick \"constants\" do throw (.userError \"constants differ\")\n"
                     f"  _root_.IO.println s!\"eval ok {name} {{«got methods».length}} {{«got classes».length}} {{«got constants».length}}\"")
    open(out, "w", encoding="utf-8").write(text[:-len("\nend Ir\n")] + "\n" + "\n\n".join(lines) + "\n\nend Ir\n")


def write_part_names(file, out, mode):
    text = open(file, encoding="utf-8").read()
    kind, _, count = file.rsplit("/", 1)[-1][:-5].split("-")
    if kind != "methods":
        raise Bad("only a list of kind methods becomes a module")
    count = int(count)
    body, _, root = text.rpartition("\nroot := ")
    lines = ["import AchatesExec.Sem", "", "set_option maxRecDepth 16384", "", "namespace Lv"]
    lines += [f'def e{i} : _root_.Sem.Ir.MethodRecord := (.refused "{i}" [])' for i in range(count)]
    lines.append(body)
    lines.append(f"def root : _root_.List _root_.Sem.Ir.MethodRecord :=\n  {root.rstrip()}\n")
    if mode == "rfl":
        lines.append(f"example : root = [{', '.join(f'e{i}' for i in range(count))}] := rfl\n")
        lines.append(f'#eval s!"part names ok {count} {{root.length}}"')
    else:
        lines.append("#eval show _root_.IO _root_.Unit from do\n"
                     "  let ids := root.map fun | .refused id _ => id | .lifted m => m.id\n"
                     f"  unless ids == (_root_.List.range {count}).map toString do throw (.userError \"the list differs\")\n"
                     f"  _root_.IO.println s!\"part names ok {count} {{ids.length}}\"")
    lines.append("\nend Lv")
    open(out, "w", encoding="utf-8").write("\n".join(lines) + "\n")


def main():
    try:
        if sys.argv[1] == "part-names":
            write_part_names(sys.argv[2], sys.argv[3], sys.argv[4])
            return 0
        if sys.argv[1] == "doc":
            print("ok " + check_doc(sys.argv[2], sys.argv[3], sys.argv[4]))
        elif sys.argv[1] == "controls":
            print("ok " + check_controls(sys.argv[2], sys.argv[3]))
        elif sys.argv[1] == "levels":
            return check_levels(sys.argv[2])
        elif sys.argv[1] in ("flat", "eval"):
            write_probe(sys.argv[2], sys.argv[3], sys.argv[4], sys.argv[1])
        else:
            raise Bad(f"unknown command {sys.argv[1]}")
    except Bad as e:
        print(f"FAIL {sys.argv[1]} {sys.argv[3] if len(sys.argv) > 3 else ''}: {e}")
        return 1
    return 0


if __name__ == "__main__":
    sys.setrecursionlimit(100000)
    sys.exit(main())
