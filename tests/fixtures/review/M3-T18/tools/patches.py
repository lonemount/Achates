#!/usr/bin/env python3
"""The reviewer's check of M3-T18, gate part (no JVM): each `java-patch` entry of mutation/catalog.toml has a patch that, by its text,
plants the entry's bug in the entry's component and nothing else (decision "M3-mutkinds", items 1, 5; plan/M3-tasks.md M3-T18 step 3).

Usage: patches.py <repo root> <set dir>          exit 0 when every check passes; each failure is one line `FAIL ...`

 1. Entries and patches: every java-patch entry has mutation/patches/<id>.patch; every file there has an entry.
 2. Shape (decision item 1, 5): a patch is a unified diff of existing .java files under frontend/<component>/src/main/java/ only, with no
    added, deleted, renamed, re-moded or binary file.
 3. It applies strictly: `git apply --check -p1` on a copy of the files it touches, outside any repository, no fuzz. A patch that does not
    is `stale` (decision item 4): a builder refreshes it.
 4. The changed lines (the + and - lines, headers left out) hash to expected/changed-lines.sha256, and their counts per file are those of
    expected/patches.tsv. A refresh that moves only the context passes; one whose changed lines differ fails until the reviewer has checked
    it against the entry again and re-pinned (decision item 5, "a refreshed patch whose changed lines differ"). A java-patch entry with no
    pin fails: its patch has not been reviewed. The pins are this set's and those of the later reviews of java-patch entries, each in
    its own set's expected/ (PIN_SETS: review/M4-F4 pins the 13 entries of M4-F4, and its tools/patches4.py reads their bugs by text;
    review/M5-F3a pins the 21 of M5-F3a, and its tools/patches5.py reads theirs; review/M5-F3b pins those of the 65 of M5-F3b that its
    review approved, and its tools/probes6.py reads their bugs on probes through each planted variant; review/M6-F6 pins those of M6-F6's
    nine patches that its review approved, and its run.sh plants each and reads it against its entry; review/M6-F6b pins the four lift
    patches of M6-F6b, and its run.sh plants each and reads it against its entry, its --deep the dumps).
 5. The bug by text:
    - lift-drop-check-index: deletes exactly the two `out.add(new Ir.CheckIndex(...))` statements of the lifter, the one before the heap read
      of L23 (followed by the fresh temporary) and the one before the `store` of L24, adds nothing, changes no other line;
    - lift-drop-check-index-store: deletes exactly the one before the `store` (L24) and nothing else, the same line as the other patch's second;
    - own-off-alias-store-params-borrowed and own-off-alias-store-fresh-allocations: the same file (MethodAnalysis.java), the same deletions
      (none) and the same added lines except one, the condition of the store that each accepts, and the two conditions are complements over
      the two facts they read (the path's root is a parameter; the path is a slot a fresh array was moved into). Together they accept every
      row store (into a slot of an array) the product rejects with ALIAS_STORE, and no store under both (the deep part shows it on the
      fixtures and on tools/Attribution.java). The accepting branch writes the slot, `write(ba.path().plus(PathStep.index(index)), line)`, as
      the product's move does since M4-T1d (`write(q, line)` since M5-T1b, W holds shapes); a store into a field is outside both entries.
      Since M5-T1b a root is a parameter, an allocation or the read-only S(F) of a constant; a store of a reference rooted at S(F) is the
      rule statics' ALIAS_STORE, which neither condition may accept (unless the slot is a moved one): the complement is over the root's
      kind (`parameter()`, `allocation()`, `frozen()`) and the moved slot.
      Since M6-T1e (KN4 (a′), the universal write: docs/ownership.md section 5, "Order and reasons") the product writes the slot before it
      judges the value, `State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);`, also for a value it refuses;
      so the accepting branch is one line, `if (<condition>) return out;`, just before the refusal's `rep("ALIAS_STORE", line);` in
      storeElem, and it returns that written state (the state of the product's move but the rebinding: the slot is written and its covered
      paths end, as the old branch's write did). Read on a patched copy of the file: the line stands in storeElem, `out` is assigned
      there once, by that write, before it; storeField has no accepting line; move() and storeField's conditional move (KN4's maybeMove)
      record the slot in movedSlots. The value's path is `p` (it was `pt`).
      Since M6-T4b-f1 (TJ2, docs/notes/m6-t4b-f1.md section 4; its merge with M6-T1e, f76607823) move() is one statement,
      `return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);`: the move's transfer is rewriteMove(), which TJ2 surrounds.
      So move() records its slot either on its own lines (the form before) or, in that form, through rewriteMove(): rewriteMove's first
      parameter is `Path slot`, it is called once in the file, there, and it records the slot at its top level, before its return (on
      every call of move(), with move()'s slot, before tj2 reads anything). In either form no line of the patched file names movedSlots
      but the patch's own added ones: nothing of the product reads, clears or fills it.
"""
import hashlib
import os
import re
import subprocess
import sys
import tempfile
import shutil

fails = 0
# The review sets beside this one whose expected/changed-lines.sha256 and expected/patches.tsv pin java-patch entries (check 4).
PIN_SETS = ("M4-F4", "M5-F3a", "M5-F3b", "M6-F6", "M6-F6b")


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def catalog_entries(path):
    """The [[mutant]] tables of the catalog as dicts (string values only; a triple-quoted value is read whole)."""
    entries, cur, lines = [], None, open(path, encoding="utf-8").read().split("\n")
    i = 0
    while i < len(lines):
        line = lines[i].strip()
        if line == "[[mutant]]":
            cur = {}
            entries.append(cur)
        elif cur is not None and "=" in line and not line.startswith("#"):
            key, _, value = line.partition("=")
            key, value = key.strip(), value.strip()
            if value.startswith('"""'):
                buf = [value[3:]]
                while not buf[-1].rstrip().endswith('"""'):
                    i += 1
                    buf.append(lines[i])
                value = "\n".join(buf)
                value = value[: value.rfind('"""')]
            elif value.startswith('"'):
                value = value[1 : value.rfind('"')]
            cur[key] = value
        i += 1
    return entries


HEADER = re.compile(r"^diff --git a/(\S+) b/(\S+)$")
HUNK = re.compile(r"^@@ -(\d+)(?:,(\d+))? \+(\d+)(?:,(\d+))? @@")


def parse_patch(text):
    """The files of a unified diff: [(path, [hunk]), ...] with a hunk = list of (tag, line), tag in ' ', '+', '-'; raises on a forbidden header."""
    files, cur, hunk = [], None, None
    for raw in text.split("\n"):
        m = HEADER.match(raw)
        if m:
            if m.group(1) != m.group(2):
                raise ValueError("a rename: " + raw)
            cur = (m.group(1), [])
            files.append(cur)
            hunk = None
            continue
        if cur is None:
            if raw.strip():
                raise ValueError("text before the first header: " + raw)
            continue
        if raw.startswith(("new file", "deleted file", "rename ", "similarity ", "old mode", "new mode", "Binary files", "GIT binary")):
            raise ValueError("a forbidden header: " + raw)
        if raw.startswith("index ") or raw.startswith("--- ") or raw.startswith("+++ "):
            if raw.startswith("--- ") and raw != "--- a/" + cur[0]:
                raise ValueError("the --- path is not the file's: " + raw)
            if raw.startswith("+++ ") and raw != "+++ b/" + cur[0]:
                raise ValueError("the +++ path is not the file's: " + raw)
            continue
        if HUNK.match(raw):
            hunk = []
            cur[1].append(hunk)
            continue
        if hunk is None:
            if raw.strip():
                raise ValueError("a line outside a hunk: " + raw)
            continue
        if raw == "" :
            continue
        if raw[0] not in " +-\\":
            raise ValueError("a line that is not of a hunk: " + raw)
        if raw[0] != "\\":
            hunk.append((raw[0], raw[1:]))
    return files


def changed_lines(text):
    out = []
    for raw in text.split("\n"):
        if raw.startswith(("+++ ", "--- ")):
            continue
        if raw.startswith(("+", "-")):
            out.append(raw)
    return out


def complement(c1, c2):
    """Two Java conditions over the root's kind and `movedSlots.contains(p)` split the stores of the two rules between them.

    Since M5-T1b a root is a parameter P(k), an allocation A(s) or the read-only root S(F) of an extracted constant
    (`p.root().parameter()`, `p.root().allocation()`, `p.root().frozen()`: exactly one holds; the value's path was `pt` before
    M6-T1e). A store of a reference rooted at S(F) is ALIAS_STORE by the rule statics, which neither entry switches off: neither
    condition may accept it unless the slot is a moved one (M). On every other valuation exactly one of the two accepts, as the two conditions over P and M did before M5.
    """
    def py(c):
        c = c.replace("p.root().parameter()", " P ").replace("p.root().allocation()", " A ").replace("p.root().frozen()", " F ")
        c = c.replace("movedSlots.contains(p)", " M ")
        c = c.replace("&&", " and ").replace("||", " or ").replace("!", " not ")
        if re.search(r"[^ ()PAFMandort]", c):
            raise ValueError("a condition that reads more than the root's kind and the moved slot: " + c)
        return c
    p1, p2 = py(c1), py(c2)
    for kind in ("P", "A", "F"):
        for M in (False, True):
            env = {"P": kind == "P", "A": kind == "A", "F": kind == "F", "M": M}
            v1, v2 = eval(p1, env), eval(p2, env)  # noqa: S307 (the four tokens, checked above)
            if kind == "F" and not M:
                if v1 or v2:
                    return False
            elif v1 == v2:
                return False
    return True


def method_body(lines, signature):
    """The lines of the method whose declaration line starts with `signature` (stripped), to its closing brace by brace count; None if absent."""
    for i, l in enumerate(lines):
        if l.strip().startswith(signature):
            depth, out = 0, []
            for m in lines[i:]:
                out.append(m)
                depth += m.count("{") - m.count("}")
                if depth == 0 and len(out) > 1:
                    return out
            return None
    return None


WRITTEN = "State out = slot == null ? st : write(st, new CallAccess(slot, List.of()), line);"
MOVE_TJ2 = "return tj2(rewriteMove(slot, moved, a, st, indexOk), st, slot, moved);"


def move_records(lines, move):
    """move() records its slot in movedSlots: on its own lines, or (since M6-T4b-f1's TJ2) through rewriteMove(), see the docstring."""
    if any(l.strip() == "movedSlots.add(slot);" for l in move):
        return []
    if [l.strip() for l in move[1:-1] if l.strip()] != [MOVE_TJ2]:
        return ["move() does not record its slot in movedSlots"]
    rw = method_body(lines, "private State rewriteMove(Path slot,")
    if rw is None:
        return ["move() is TJ2's form, and rewriteMove(Path slot, ...) is not in the patched file"]
    problems = []
    calls = [l.strip() for l in lines if re.search(r"\brewriteMove\(", l) and not l.strip().startswith("private State rewriteMove(")]
    if calls != [MOVE_TJ2]:
        problems.append(f"rewriteMove() is called {len(calls)} time(s) in the patched file, not once, in move(): {calls}")
    depth, top, returned = 0, False, False
    for k, l in enumerate(rw):
        if k > 0 and depth == 1:
            if l.strip().startswith("return"):
                returned = True
            if l.strip() == "movedSlots.add(slot);" and not returned:
                top = True
        depth += l.count("{") - l.count("}")
    if not top:
        problems.append("move() is TJ2's form, and rewriteMove() does not record its slot in movedSlots at its top level before its return")
    return problems


def accepting_branch(root, patch, files, branch):
    """Since M6-T1e: the accepting line `branch` (the one the patch adds) of an own-off-alias-store patch, read on a patched copy of
    MethodAnalysis.java (see the docstring)."""
    problems = []
    tmp = tempfile.mkdtemp(prefix="m3-t18-own-")
    try:
        path = files[0][0]
        os.makedirs(os.path.dirname(os.path.join(tmp, path)), exist_ok=True)
        shutil.copyfile(os.path.join(root, path), os.path.join(tmp, path))
        env = dict(os.environ, GIT_CEILING_DIRECTORIES=os.path.dirname(tmp))
        r = subprocess.run(["git", "-C", tmp, "apply", "-p1", patch], env=env, capture_output=True, text=True)
        if r.returncode != 0:
            return ["the patch does not apply, so its accepting branch cannot be read"]
        lines = open(os.path.join(tmp, path), encoding="utf-8").read().split("\n")
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    elem = method_body(lines, "private State storeElem(")
    field = method_body(lines, "private State storeField(")
    move = method_body(lines, "private State move(")
    if elem is None or field is None or move is None:
        return ["storeElem, storeField or move() is not in the patched file"]
    hits = [k for k, l in enumerate(elem) if l.strip() == branch]
    if len(hits) != 1:
        problems.append(f"{len(hits)} accepting line(s) in storeElem, not one")
    else:
        k = hits[0]
        if k + 1 >= len(elem) or elem[k + 1].strip() != 'rep("ALIAS_STORE", line);':
            problems.append("the accepting line is not just before storeElem's `rep(\"ALIAS_STORE\", line);`")
        outs = [j for j, l in enumerate(elem[:k]) if re.search(r"\bout\s*=[^=]", l)]
        if [elem[j].strip() for j in outs] != [WRITTEN]:
            problems.append(f"`out` before the accepting line is not the universal write alone: {[elem[j].strip() for j in outs]}")
    if sum(l.strip() == branch for l in lines) != 1 or any(l.strip() == branch for l in field):
        problems.append("the accepting line stands outside storeElem (or twice): a store into a field is outside both entries")
    problems.extend(move_records(lines, move))
    named = [l.strip() for l in lines if "movedSlots" in l]
    added = [l[1:].strip() for l in open(patch, encoding="utf-8").read().split("\n") if l.startswith("+") and not l.startswith("+++") and "movedSlots" in l]
    if named != added:
        problems.append(f"the patched file names movedSlots on other lines than the patch's added ones: {named}")
    mm =[j for j, l in enumerate(field) if "out.maybeMove(" in l]
    if not mm or not any(l.strip() == "movedSlots.add(slot);" for l in field[: mm[0]]):
        problems.append("storeField's conditional move (maybeMove) is not preceded by `movedSlots.add(slot);`")
    return problems


def main():
    root, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    entries = [e for e in catalog_entries(os.path.join(root, "mutation/catalog.toml")) if e.get("kind") == "java-patch"]
    patches_dir = os.path.join(root, "mutation/patches")
    ids = [e["id"] for e in entries]
    # 1. entries and patches
    for e in entries:
        if not os.path.isfile(os.path.join(patches_dir, e["id"] + ".patch")):
            fail("no patch for the java-patch entry " + e["id"])
    for name in sorted(os.listdir(patches_dir)):
        if name.endswith(".patch") and name[:-6] not in ids:
            fail("a patch with no java-patch entry: " + name)
    # pins
    pins = {}
    counts = {}
    for d in [setdir] + [os.path.join(os.path.dirname(setdir), s) for s in PIN_SETS]:
        for line in open(os.path.join(d, "expected/changed-lines.sha256"), encoding="utf-8"):
            line = line.strip()
            if line and not line.startswith("#"):
                sha, _, pid = line.partition("  ")
                if pid.strip() in pins:
                    fail(f"{pid.strip()}: pinned twice ({os.path.basename(d)})")
                pins[pid.strip()] = sha
        for line in open(os.path.join(d, "expected/patches.tsv"), encoding="utf-8"):
            line = line.rstrip("\n")
            if line and not line.startswith("#"):
                pid, component, path, added, deleted = line.split("\t")
                counts.setdefault(pid, {})[path] = (component, int(added), int(deleted))
    parsed = {}
    for e in entries:
        pid, component = e["id"], e.get("component", "")
        p = os.path.join(patches_dir, pid + ".patch")
        if not os.path.isfile(p):
            continue
        text = open(p, encoding="utf-8").read()
        # 2. shape
        try:
            files = parse_patch(text)
        except ValueError as ex:
            fail(f"{pid}: {ex}")
            continue
        if not files:
            fail(f"{pid}: the patch has no file")
            continue
        prefix = f"frontend/{component}/src/main/java/"
        for path, hunks in files:
            if not path.startswith(prefix) or not path.endswith(".java"):
                fail(f"{pid}: touches {path}, outside {prefix}*.java")
            if not os.path.isfile(os.path.join(root, path)):
                fail(f"{pid}: {path} is not a file of the checkout")
            if not hunks:
                fail(f"{pid}: {path} has no hunk")
        parsed[pid] = files
        # 3. strict apply, outside any repository
        tmp = tempfile.mkdtemp(prefix="m3-t18-apply-")
        try:
            for path, _ in files:
                src = os.path.join(root, path)
                if os.path.isfile(src):
                    os.makedirs(os.path.dirname(os.path.join(tmp, path)), exist_ok=True)
                    shutil.copyfile(src, os.path.join(tmp, path))
            env = dict(os.environ, GIT_CEILING_DIRECTORIES=os.path.dirname(tmp))
            r = subprocess.run(["git", "-C", tmp, "apply", "--check", "-p1", p], env=env, capture_output=True, text=True)
            if r.returncode != 0:
                fail(f"{pid}: stale, the patch does not apply to the tree: " + (r.stderr.strip().splitlines() or ["?"])[0])
        finally:
            shutil.rmtree(tmp, ignore_errors=True)
        # 4. the changed lines and their counts
        sha = hashlib.sha256(("\n".join(changed_lines(text)) + "\n").encode("utf-8")).hexdigest()
        if pid not in pins:
            fail(f"{pid}: no pin in the expected/changed-lines.sha256 of this set or of {', '.join(PIN_SETS)}: the patch has not been reviewed")
        elif pins[pid] != sha:
            fail(f"{pid}: the changed lines differ from the reviewed ones ({sha[:12]} vs {pins[pid][:12]}): the reviewer checks it against the entry again")
        got = {path: (component, sum(1 for h in hunks for t, _ in h if t == "+"), sum(1 for h in hunks for t, _ in h if t == "-")) for path, hunks in files}
        if counts.get(pid) != got:
            fail(f"{pid}: files and counts {got} are not the pinned {counts.get(pid)}")
    # 5. the bug by text
    def deletions(files):
        return [(path, i, l) for path, hunks in files for i, h in enumerate(hunks) for t, l in h if t == "-"]

    def additions(files):
        return [l for path, hunks in files for h in hunks for t, l in h if t == "+"]

    def follower(hunk, k):
        """The first context line after the k-th line of the hunk."""
        for t, l in hunk[k + 1 :]:
            if t == " ":
                return l.strip()
        return ""

    CHECK = "out.add(new Ir.CheckIndex(a.place(), index.expr, line()));"
    for pid, want in (("lift-drop-check-index", ("read", "write")), ("lift-drop-check-index-store", ("write",))):
        files = parsed.get(pid)
        if files is None:
            continue
        if additions(files):
            fail(f"{pid}: adds lines; the bug deletes the check.index and nothing else")
        dels = deletions(files)
        if [l.strip() for _, _, l in dels] != [CHECK] * len(want):
            fail(f"{pid}: deletes {len(dels)} line(s), {[l.strip() for _, _, l in dels]}; the bug deletes {len(want)} CheckIndex statement(s)")
            continue
        roles = []
        for path, hunks in files:
            for h in hunks:
                for k, (t, l) in enumerate(h):
                    if t == "-":
                        f = follower(h, k)
                        roles.append("read" if f.startswith("String temporary = names.fresh(") else "write" if f.startswith("out.add(new Ir.Store(") else "?:" + f)
        if tuple(roles) != want:
            fail(f"{pid}: the deleted statements stand before {roles}; the bug names {list(want)} (L23 read: the fresh temporary follows; L24 write: the store follows)")
        if len({path for path, _, _ in dels}) != 1 or not dels[0][0].endswith("/Translator.java"):
            fail(f"{pid}: the deletions are not all in the lifter's Translator.java")
    if "lift-drop-check-index" in parsed and "lift-drop-check-index-store" in parsed:
        full, store = parsed["lift-drop-check-index"], parsed["lift-drop-check-index-store"]
        if not (len(full[0][1]) == 2 and len(store[0][1]) == 1 and [l for l in store[0][1][0]] == [l for l in full[0][1][1]]):
            fail("lift-drop-check-index-store: its hunk is not the second hunk of lift-drop-check-index (the store's)")
    pb, fa = parsed.get("own-off-alias-store-params-borrowed"), parsed.get("own-off-alias-store-fresh-allocations")
    if pb is not None and fa is not None:
        if [p for p, _ in pb] != [p for p, _ in fa] or not pb[0][0].endswith("/MethodAnalysis.java") or len(pb) != 1:
            fail("own patches: not the same single file MethodAnalysis.java")
        if deletions(pb) or deletions(fa):
            fail("own patches: delete lines; the rules are switched off by an accepting branch, nothing of the product is removed")
        a1, a2 = additions(pb), additions(fa)
        diff = [(x, y) for x, y in zip(a1, a2) if x != y]
        if len(a1) != len(a2) or len(diff) != 1:
            fail(f"own patches: the added lines differ in {len(diff)} place(s), not in the one condition")
        else:
            c1, c2 = diff[0][0].strip(), diff[0][1].strip()
            m1, m2 = re.fullmatch(r"if \((.*)\) return out;", c1), re.fullmatch(r"if \((.*)\) return out;", c2)
            if not (m1 and m2):
                fail(f"own patches: the differing lines are not accepting branches `if (<condition>) return out;`: {c1!r} {c2!r}")
            else:
                try:
                    if not complement(m1.group(1), m2.group(1)):
                        fail(f"own patches: the two conditions do not split the two rules' stores (or one accepts a store rooted at S(F)): {c1} / {c2}")
                    pbc = m1.group(1).replace(" ", "")
                    if not (pbc.startswith("p.root().parameter()") and "!movedSlots.contains(p)" in pbc):
                        fail("own-off-alias-store-params-borrowed: the accepting condition is not `rooted at a parameter and not a moved slot`: " + c1)
                except ValueError as ex:
                    fail("own patches: " + str(ex))
        for pid, files in (("own-off-alias-store-params-borrowed", pb), ("own-off-alias-store-fresh-allocations", fa)):
            adds = [l.strip() for l in additions(files)]
            if adds.count("movedSlots.add(slot);") != 2 or "private final Set<Path> movedSlots = new LinkedHashSet<>();" not in adds:
                fail(f"{pid}: the added lines do not declare movedSlots and record the slot at the move and at storeField's conditional move")
            if any("rep(" in l for l in adds):
                fail(f"{pid}: adds a report; a rule switched off reports nothing")
            branch = [l for l in adds if re.fullmatch(r"if \((.*)\) return out;", l)]
            if len(branch) != 1:
                fail(f"{pid}: {len(branch)} added accepting line(s), not one")
                continue
            for problem in accepting_branch(root, os.path.join(patches_dir, pid + ".patch"), files, branch[0]):
                fail(f"{pid}: {problem}")
    print(f"patches: {len(entries)} java-patch entries, {len(parsed)} patches parsed, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
