#!/usr/bin/env python3
"""A helper of run.sh (not a fixture). Check 2: the route tests take each baseline from their own test classpath, and no Gradle test
archives or names a revision of the repository's history. Usage:
  sources.py <root> <pins.tsv> [--walk]
Exit 0 when all hold. Reads the pins' readers and ToolImageRoutesTest.java (a fixed list: the gate portion, R9); with --walk (run.sh
--deep) also every .java under <module>/src/test/java of the Gradle modules (frontend/*, generator). Comments are removed, string
literals kept."""
import glob
import os
import re
import sys

LIT = re.compile(r'"((?:[^"\\\n]|\\.)*)"')
TOOL = "frontend/cli/src/test/java/achates/cli/ToolImageRoutesTest.java"


def code(text):
    """The text without // and /* */ comments; string and char literals are kept as they are (a comment marker inside one is not one)."""
    out, i, n = [], 0, len(text)
    while i < n:
        c = text[i]
        if c == '"' or c == "'":
            j = i + 1
            while j < n and text[j] != c:
                j += 2 if text[j] == "\\" else 1
            out.append(text[i:j + 1]); i = j + 1
        elif text.startswith("//", i):
            j = text.find("\n", i); i = n if j < 0 else j
        elif text.startswith("/*", i):
            j = text.find("*/", i + 2); out.append("\n" * text.count("\n", i, n if j < 0 else j)); i = n if j < 0 else j + 2
        else:
            out.append(c); i += 1
    return "".join(out)


def pins(path):
    with open(path, encoding="utf-8") as f:
        return [l.rstrip("\n").split("\t") for l in f if l.strip() and not l.startswith("#")]


def statements(src):
    """(line, statement text) for each ';'-ended piece of the code: an argument list split over lines is one statement."""
    line, start, out, buf = 1, 1, [], []
    for ch in src:
        buf.append(ch)
        if ch == "\n":
            line += 1
        if ch in ";{}":
            s = "".join(buf)
            if s.strip():
                out.append((start + s[:len(s) - len(s.lstrip())].count("\n"), s))
            buf, start = [], line
    s = "".join(buf)
    if s.strip():
        out.append((start + s[:len(s) - len(s.lstrip())].count("\n"), s))
    return out


def main(root, pins_file, walk):
    bad = 0
    ps = pins(pins_file)
    revs = [p[1] for p in ps]

    def fail(msg):
        nonlocal bad
        bad += 1
        print(f"   FAIL {msg}")

    def revlit(s):
        return len(s) >= 7 and re.fullmatch(r"[0-9a-f]+", s) and any(r.startswith(s) for r in revs)

    # (a) each reader resolves its baseline against its own package, to the pinned resource of its own module
    for resource, rev, _gz, _tar, _n, _paths, reader in ps:
        try:
            src = code(open(os.path.join(root, reader), encoding="utf-8").read())
        except OSError as e:
            fail(f"{reader}: {e}"); continue
        m = re.search(r"^\s*package\s+([\w.]+)\s*;", src, re.M)
        module = reader.split("/src/test/java/")[0]
        loads = [re.sub(r"\s+", "", a) for a in re.findall(r"getResourceAsStream\(\s*((?:\"[^\"]*\"\s*\+?\s*)+)\)", src)]
        names = [l.strip('"') for l in loads]
        want = f"baselines/{os.path.basename(resource)}"
        got = [f"{module}/src/test/resources/{m.group(1).replace('.', '/')}/{n}" if m else n for n in names]
        if names != [want] or got != [resource]:
            fail(f"{reader}: getResourceAsStream arguments {loads} resolve to {got}; pinned one, \"{want}\" = {resource}")
        else:
            print(f"   ok: {reader} loads {resource} from its test classpath")
    # (b) the three route tests start no git and name no pinned revision as a literal
    before = bad
    for f in sorted({p[6] for p in ps} | {TOOL}):
        try:
            src = code(open(os.path.join(root, f), encoding="utf-8").read())
        except OSError as e:
            fail(f"{f}: {e}"); continue
        lits = LIT.findall(src)
        hits = [l for l in lits if l in ("git", "/usr/bin/git", "/bin/git") or revlit(l)]
        if hits:
            fail(f"{f}: literals {hits}: a route test runs git or names a pinned revision")
    tool = code(open(os.path.join(root, TOOL), encoding="utf-8").read()) if os.path.isfile(os.path.join(root, TOOL)) else ""
    if not re.search(r"\bImageRoutesTest\.setup\(\)", tool):
        fail(f"{TOOL}: does not call ImageRoutesTest.setup() (the pinned CLI baseline's setup)")
    elif bad == before:
        print(f"   ok: route tests run no git and name no pinned revision; ToolImageRoutesTest reuses ImageRoutesTest.setup()")
    # (c) every Gradle test source: no git command that archives, and no pinned revision as a literal
    if not walk:
        return bad
    files = sorted(glob.glob(os.path.join(root, "frontend/*/src/test/java/**/*.java"), recursive=True)
                   + glob.glob(os.path.join(root, "generator/src/test/java/**/*.java"), recursive=True))
    hits = 0
    for p in files:
        rel = os.path.relpath(p, root)
        src = code(open(p, encoding="utf-8", errors="replace").read())
        for line, s in statements(src):
            lits = LIT.findall(s)
            if any(l in ("git", "/usr/bin/git", "/bin/git") or l.endswith("/git") for l in lits) and "archive" in lits:
                fail(f"{rel}:{line}: a git archive command in a test (the history-free copy of `--prove-t0-key` has no commit to archive)"); hits += 1
            for l in lits:
                if revlit(l):
                    fail(f"{rel}:{line}: literal {l!r} names a pinned baseline revision"); hits += 1
    if not hits:
        print(f"   ok: {len(files)} test sources: no git archive, no pinned revision")
    return bad


if __name__ == "__main__":
    sys.exit(1 if main(sys.argv[1], sys.argv[2], "--walk" in sys.argv[3:]) else 0)
