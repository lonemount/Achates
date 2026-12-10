#!/usr/bin/env python3
"""judge.py: the judges of run.sh (C2-T1n review). Each prints one line, `ok ...` (exit 0) or `FAIL ...` (exit 1).

  static <repo root>                 the library's text: no option, heartbeat call, trusted evaluation or size-chosen name in
                                     lean/AchatesProof/Tv/*.lean, and every auxiliary lemma of a module that is not a test
                                     added under commitIfNoEx with Elab.async off
  header <Tv.lean>                   the emitted module sets one option, maxRecDepth 16384, and nothing else
  handles <Tv.lean>                  no handle of a `achates_tv_<kind>_leaf` or `_join` line is installed twice (F1)
  bound <Tv.lean> covered|size <n>   a document at a bound of decision "C2-T1zf": n theorems; or n records `document.size`,
                                     no theorem and no command of the library
  records <Tv.lean> <ids> in|past    the cycle faces: in, every id covered with its theorem; past, every member of a block
                                     `call.component` and uncovered, every caller uncovered without that kind, no theorem
  kinds <kinds.out> <Tv.lean>        the declarations of a built `Tv` module (tools/kinds.lean) are of the kinds decision
                                     "C2-T1m", item 1 (b) admits
  axioms <log> <closes> <fails>      a planted package's build log, with `#print axioms` after its theorems: each name of
                                     <closes> (comma separated) has the standard axioms, each of <fails> has not
A tool of run.sh, not a fixture."""
import pathlib, re, sys

STANDARD = {"propext", "Classical.choice", "Quot.sound"}


def out(ok, text):
    print(("ok " if ok else "FAIL ") + text)
    sys.exit(0 if ok else 1)


def records(text):
    """[(id, kinds, covered, theorem name or None)] of an emitted Tv.lean"""
    rows = []
    lines = text.split("\n")
    for i, line in enumerate(lines):
        m = re.fullmatch(r'-- tv-method: "(.*)"', line)
        if not m:
            continue
        kinds = lines[i + 1][len("-- tv-kinds: "):].split(",") if lines[i + 1].startswith("-- tv-kinds: ") else None
        covered = {"-- tv-covered: yes": True, "-- tv-covered: no": False}.get(lines[i + 2])
        t = re.match(r"theorem (\S+) : ", lines[i + 3]) if i + 3 < len(lines) else None
        rows.append((m[1].replace('\\"', '"').replace("\\\\", "\\"), kinds, covered, t[1] if t else None))
    return rows


def strip_comments(text):
    text = re.sub(r"/-.*?-/", "", text, flags=re.S)
    return re.sub(r"--.*", "", text)


def static(root):
    tv = pathlib.Path(root) / "lean/AchatesProof/Tv"
    files = sorted(tv.glob("*.lean"))
    if len(files) < 100:
        out(False, f"static: {len(files)} modules under lean/AchatesProof/Tv")
    # the options the library holds on main: autoImplicit and linters (Step.lean, Tests.lean); no other is admitted
    banned = (r"\bset_option\s+(?!autoImplicit\b|linter\.)\S+|withHeartbeats|withCurrHeartbeats|IO\.getNumHeartbeats|IO\.addHeartbeats"
              r"|max(?:Heartbeats|RecDepth)\.set|native_decide|ofReduceBool|reduceBool|implemented_by|skipKernelTC|\bkeyByteLimit\b")
    bad = []
    for f in files:
        body = strip_comments(f.read_text())
        for m in re.finditer(banned, body):
            bad.append(f"{f.name}: {m[0]}")
        if f.name.endswith("Tests.lean"):
            continue
        for m in re.finditer(r"mkAuxLemma", body):
            before = body[max(0, m.start() - 160):m.start()]
            if not ("commitIfNoEx" in before and "Elab.async.set" in before):
                bad.append(f"{f.name}: an auxiliary lemma added outside commitIfNoEx with Elab.async off")
    out(not bad, f"static: {len(files)} modules of lean/AchatesProof/Tv: no option, heartbeat call, trusted evaluation or keyByteLimit; "
        f"every auxiliary lemma of the library added under commitIfNoEx with Elab.async off" if not bad else "static: " + "; ".join(bad[:6]))


def header(path):
    text = pathlib.Path(path).read_text()
    options = re.findall(r"^[ \t]*set_option .*$", text, flags=re.M)
    extra = [l for l in text.split("\n") if re.match(r"\s*(open|attribute|macro|syntax|elab|axiom|unsafe|instance|initialize|run_cmd|#eval)\b", l)]
    ok = options == ["set_option maxRecDepth 16384"] and not extra
    out(ok, f"header: {pathlib.Path(path).parent.name}/Tv.lean sets maxRecDepth 16384 and no other option" if ok
        else f"header: options {options}, other lines {extra[:3]}")


def handles(path):
    seen, twice = set(), []
    for line in pathlib.Path(path).read_text().split("\n"):
        m = re.match(r'achates_tv_([a-z_]+)_(leaf|join) ("(?:[^"\\]|\\.)*")', line)
        if not m:
            continue
        key = (m[1], m[3])
        if key in seen:
            twice.append(m[3])
        seen.add(key)
    out(not twice and bool(seen), f"handles: {len(seen)} handles, each installed once" if not twice
        else f"handles (F1): {len(twice)} installed twice with different owners: {twice[0]}")


def bound(path, what, n):
    text = pathlib.Path(path).read_text()
    rows = records(text)
    commands = len(re.findall(r"^achates_tv", text, flags=re.M))
    theorems = len(re.findall(r"^theorem ", text, flags=re.M))
    if what == "covered":
        ok = theorems == n and sum(1 for r in rows if r[2] and r[3]) == n and not any("document.size" in r[1] for r in rows) and commands > 0
        out(ok, f"bound: {n} theorems, no record `document.size` ({len(rows)} records)" if ok
            else f"bound: expected {n} theorems, found {theorems}; {sum(1 for r in rows if 'document.size' in r[1])} records `document.size`")
    ok = len(rows) == n and theorems == 0 and commands == 0 and all(r[2] is False and "document.size" in r[1] for r in rows)
    out(ok, f"bound: {n} records `document.size`, uncovered, no theorem and no command of the library" if ok
        else f"bound: {len(rows)} records, {theorems} theorems, {commands} commands, {sum(1 for r in rows if 'document.size' in r[1])} `document.size`")


def faces(path, ids, side):
    text = pathlib.Path(path).read_text()
    rows = {r[0]: r for r in records(text)}
    want = [l for l in pathlib.Path(ids).read_text().split("\n") if l]
    bad = []
    for i in want:
        r = rows.get(i)
        caller = "#caller(" in i
        if r is None:
            bad.append(f"{i}: no record")
        elif side == "in":
            if not (r[2] and r[3]) or "call.component" in r[1]:
                bad.append(f"{i}: within the bound, and not covered")
        elif r[2] is not False or r[3] or ("call.component" in r[1]) == caller:
            bad.append(f"{i}: one past, and {'covered' if r[2] else 'uncovered'}, kinds {'with' if 'call.component' in r[1] else 'without'} call.component")
    if side == "past" and re.search(r"^(achates_tv|theorem )", text, flags=re.M):
        bad.append("a theorem or a command of the library in a document with no covered method")
    if len(rows) != len(want):
        bad.append(f"{len(rows)} records for {len(want)} ids")
    members = sum(1 for i in want if "#caller(" not in i)
    out(not bad, (f"faces in: {len(want)} methods covered, each with its theorem" if side == "in" else
                  f"faces past: {members} methods of blocks `call.component`, {len(want) - members} callers uncovered by the coverage rule, no theorem")
        if not bad else f"faces {side}: " + "; ".join(bad[:4]))


def kinds(listing, path):
    written = {t.replace("«", "").replace("»", "") for t in re.findall(r"^theorem (\S+) : ", pathlib.Path(path).read_text(), flags=re.M)}
    count = {"lemma": 0, "data": 0, "matcher": 0}
    ranged, bad = set(), []
    for line in pathlib.Path(listing).read_text().split("\n"):
        if not line:
            continue
        kind, has, name = line.split("\t")
        plain = name.replace("«", "").replace("»", "")
        last = plain.rsplit(".", 1)[-1]
        if has == "range":
            ranged.add(plain)
            if kind != "theorem":
                bad.append(f"{kind} with a range: {name}")
            continue
        if kind == "def":
            if re.fullmatch(r"_tv_data_\d+", last):
                count["data"] += 1
            elif re.search(r"\.match_\d+", plain):
                count["matcher"] += 1
            else:
                bad.append(f"a definition that is no `_tv_data_<n>`: {name}")
        elif kind == "theorem":
            own = not (plain.startswith("_private.") or plain.startswith("Sem."))
            if own and re.fullmatch(r"eq_def|eq_unfold|eq_\d+", last) and not any(plain.startswith(w + ".") for w in written):
                bad.append(f"an equation of a function of the package realized by the validation (decision \"C2-T1zd\"): {name}")
            count["lemma"] += 1
        else:
            bad.append(f"{kind}: {name}")
    if ranged != written:
        bad.append(f"declarations with a range {sorted(ranged - written)[:3]}, theorems written without one {sorted(written - ranged)[:3]}")
    out(not bad, f"kinds: {len(written)} theorems with a range, each `<fn>.tv` as written; {count['lemma']} lemmas and {count['data']} "
        f"`_tv_data` definitions without one ({count['matcher']} of Lean's matcher definitions); no axiom, no other kind, no equation of a model realized"
        if not bad else f"kinds: {len(bad)}: " + "; ".join(bad[:4]))


def axioms(log, closes, fails):
    text = pathlib.Path(log).read_text()
    got = {}
    for m in re.finditer(r"'([^']+)' depends on axioms: \[([^\]]*)\]", text.replace("\n", " ")):
        got[m[1].replace("«", "").replace("»", "")] = {a.strip() for a in m[2].split(",")}
    for m in re.finditer(r"'([^']+)' does not depend on any axioms", text):
        got[m[1].replace("«", "").replace("»", "")] = set()
    bad = []
    for n in filter(None, closes.split(",")):
        if n not in got or not got[n] <= STANDARD:
            bad.append(f"{n} does not close with the standard axioms ({sorted(got.get(n, ['no line']))})")
    for n in filter(None, fails.split(",")):
        if n in got and got[n] <= STANDARD:
            bad.append(f"{n} closes, and its statement is false of the document")
    out(not bad, f"axioms: {closes or 'none'} close with the standard axioms; {fails or 'none'} do not" if not bad else "axioms: " + "; ".join(bad))


if __name__ == "__main__":
    what, args = sys.argv[1], sys.argv[2:]
    {"static": static, "header": header, "handles": handles, "kinds": kinds, "axioms": axioms,
     "bound": lambda p, w, n: bound(p, w, int(n)), "records": faces}[what](*args)
