#!/usr/bin/env python3
"""A second reading of docs/ownership.md section 6.1 (M4-T3b): the index of fixture parts and evidence for every rule.

Usage: index3b.py <repo root> <listing.json> [--plant] [--table FILE]

The listing is `achates fixtures list --json` over the gate's build (build/fixtures). Everything else is read here from the
text alone: the table of 6.1 and its prose, the rule list of section 6 (and its table's reject codes), every cited fixture's
header (docs/fixture-format.md sections 2 to 4, parsed by this file, not by the tool), the active state (3.1: the milestone and
the waiting entries of STATUS.md), the class files of the build (section 4's implicit entry and selectors, by a class-file
reader of this file), the saved results of 12.1, and plan/coverage.toml's rule: requirements. Each check prints `ok   <what>`
or `FAIL <what>`; the last line is `<n> checks, <f> FAIL`. With --plant it also plants one error at a time into a copy of the
table text (in memory) and requires each to be reported, then prints `<k> of <n> planted tables reported`.
"""
import json
import os
import re
import struct
import subprocess
import sys

ROOT = None
LISTING = None
FAILS = []
OKS = []
ACCEPTS = []
NOTES = []
RESULT_PLANT = None  # (path, compiler, saved result) -> the result as read, for the plants of check 8


def ok(msg):
    OKS.append(msg)


def fail(msg):
    FAILS.append(msg)


# ---------------------------------------------------------------- the text of docs/ownership.md

def section(text, start_re, end_re):
    lines = text.split("\n")
    out, on = [], False
    for ln in lines:
        if not on and re.match(start_re, ln):
            on = True
            out.append(ln)
            continue
        if on and re.match(end_re, ln):
            break
        if on:
            out.append(ln)
    return "\n".join(out)


def rule_names(own):
    """The rules of section 6, in order: the paragraphs that start with **`name`.**"""
    s6 = section(own, r"^## 6\. The rules", r"^### 6\.1 |^## 7\.")
    return re.findall(r"^\*\*`([a-z][a-z0-9-]*)`\.\*\*", s6, re.M)


def rule_reject_codes(own):
    """The codes in the "Rejects (code)" column of section 6's table, per token."""
    s6 = section(own, r"^## 6\. The rules", r"^### 6\.1 |^## 7\.")
    codes = {}
    for ln in s6.split("\n"):
        m = re.match(r"^\| `([a-z][a-z0-9-]*)` \|", ln)
        if not m:
            continue
        cells = [c.strip() for c in ln.strip().strip("|").split(" | ")]
        if len(cells) < 4:
            continue
        codes[m.group(1)] = set(re.findall(r"`([A-Z][A-Z0-9_]*)`", cells[2]))
    return codes


# The codes each rule's prose adds to its table row (section 6): monitors' EXCEPTION_HANDLER "beside it" for a synchronized
# block's exception table; exceptions' lifter codes, which its row writes as "(the lifter's)" with no code.
PROSE_CODES = {
    "monitors": {"EXCEPTION_HANDLER"},
    "exceptions": {"UNSUPPORTED_INSN", "UNSUPPORTED_TYPE", "EXCEPTION_HANDLER"},
}
# Codes that may stand beside a rule's own, each with the sentence that gives it: a statics reject that reads the static it
# writes has `UNSUPPORTED_INSN:getstatic` (section 6, statics: "`getstatic` is `UNSUPPORTED_INSN:getstatic` until M5"); an
# exceptions reject's `new` is followed by the constructor call of the class that is not modeled, `UNKNOWN_EXTERNAL` with the
# constructor's id (docs/ir-spec.md L35). A part needs one code of its rule besides them. From M5 (M5-T1d's dry run) the read of a
# static is L38's: section 10's row for the constants gives "`UNSUPPORTED_TYPE`, `MUTABLE_STATIC`, `CLINIT_SIDE_EFFECT`,
# `UNSUPPORTED_INSN:getstatic` as L38 decides", and says "`CLINIT_SIDE_EFFECT` is the existing cautious extraction refusal passed through
# from L38". CLINIT_SIDE_EFFECT stood here from M5-T1d's dry run for the Kotlin OwnStaticArrayWrite* (the object's `<clinit>`
# constructs its INSTANCE) beside their STATIC_ARRAY_WRITE; since M5-T2-f1's J6 (L38's flow at step 3 only) they are
# CLINIT_SIDE_EFFECT alone, with no evidence, and 6.1's scope paragraph says they "witness no rule of section 6" and are not claimed.
# No cited statics part has it now, so it is out like a descriptor's UNSUPPORTED_TYPE or FLOAT and the walk's NULL_ELEMENTS at a
# read (L38's too, none cited): a part that gains one is reported (check 7), as the twins were before the row moved.
COMPANIONS = {
    "statics": {"UNSUPPORTED_INSN:getstatic"},
    "exceptions": {"UNKNOWN_EXTERNAL"},
}
# Section 6, exceptions: UNSUPPORTED_INSN only as athrow (a value that is not fresh) or new (a platform class not predefined).
EXN_INSN = {"athrow", "new"}
# docs/fixture-format.md 6.1: the checks of PLAN 9.2 that show each sharing code.
SHARING_CHECKS = {"ALIAS_STORE": {1, 2}, "ALIAS_RETURN": {3, 1}, "ALIAS_ARGS": {5}}


def parse_table(text):
    """The rows of 6.1's table: (rule, verdict, java refs, kotlin refs, evidence, line text). A ref is (path, link, selectors)."""
    s61 = section(text, r"^### 6\.1 ", r"^## 7\.")
    rows, errors = [], []
    header_seen = False
    for ln in s61.split("\n"):
        if not ln.startswith("|"):
            continue
        cells = [c.strip() for c in ln.strip()[1:-1].split(" | ")]
        if not header_seen:
            header_seen = True
            if cells != ["Rule (`rule:` token)", "Verdict", "Java fixture parts", "Kotlin fixture parts", "Declared evidence"]:
                errors.append("table header %r" % (cells,))
            continue
        if set(ln.replace("|", "").strip()) <= set("-"):
            continue
        if len(cells) != 5:
            errors.append("row with %d cells: %s" % (len(cells), ln[:80]))
            continue
        m = re.fullmatch(r"`([a-z][a-z0-9-]*)`", cells[0])
        v = re.fullmatch(r"`(ACCEPT|REJECT)`", cells[1])
        e = re.fullmatch(r"`([a-z+-]+)`", cells[4])
        if not (m and v and e):
            errors.append("row cells: %s" % ln[:120])
            continue
        refs = []
        for col in (cells[2], cells[3]):
            if col == "—":
                refs.append([])
                continue
            out = []
            for part in col.split("; "):
                pm = re.fullmatch(r"\[([^\]]+)\]\(([^)]+)\)(?: :: (.+))?", part)
                if not pm:
                    errors.append("ref %r in row %s %s" % (part, m.group(1), v.group(1)))
                    continue
                sels = None
                if pm.group(3):
                    sels = []
                    for s in pm.group(3).split(", "):
                        sm = re.fullmatch(r"`([^`]+)`", s)
                        if not sm:
                            errors.append("selector %r in row %s %s" % (s, m.group(1), v.group(1)))
                        else:
                            sels.append(sm.group(1))
                out.append((pm.group(1), pm.group(2), sels))
            refs.append(out)
        rows.append((m.group(1), v.group(1), refs[0], refs[1], e.group(1), ln))
    return rows, errors, s61


# ---------------------------------------------------------------- headers, by docs/fixture-format.md sections 2 to 4

KEYS = {"source", "feature", "compilers", "milestone", "verdict", "reason", "evidence", "witness", "covers", "bound", "method"}


def parse_header(path):
    with open(path, encoding="utf-8") as fh:
        lines = fh.read().split("\n")
    if not lines or lines[0] != "// achates-fixture":
        return None, "no marker on line 1"
    filepart, methods, cur = {}, [], None
    for i, ln in enumerate(lines[1:], start=2):
        if not ln.startswith("//"):
            break
        if ln == "//":
            continue
        m = re.fullmatch(r"// ([a-z]+): (.*)", ln)
        if not m or m.group(1) not in KEYS:
            return None, "line %d not a field: %r" % (i, ln)
        k, val = m.group(1), m.group(2).strip()
        if k == "method":
            cur = {"selector": val, "line": i}
            methods.append(cur)
            continue
        tgt = filepart if cur is None else cur
        if k in tgt:
            return None, "key %s twice in one part (line %d)" % (k, i)
        tgt[k] = val
    def merged(mp):
        d = dict(filepart)
        for k, v in mp.items():
            if k not in ("selector", "line"):
                d[k] = v
        d["selector"] = mp.get("selector")
        d["line"] = mp.get("line", 1)
        return d
    parts = [merged(mp) for mp in methods] if methods else [merged({})]
    return {"file": filepart, "parts": parts, "implicit": not methods}, None


def split_list(v):
    return [x.strip() for x in v.split(",")] if v else []


ROAD = None


def road():
    """PLAN section 14's road, the numbers of its tokens in order (docs/fixture-format.md 3.1). It is written once, in the tool
    (frontend/fixture's Milestone), and read through the one helper the shell and Python sets share (review/C2-S1-r/tools/road.sh,
    which also holds it against the format's sentence): no copy of the list is kept here (C2-S1-r)."""
    global ROAD
    if ROAD is None:
        sh = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "C2-S1-r", "tools", "road.sh")
        r = subprocess.run(["bash", sh, ROOT], capture_output=True, text=True)
        if r.returncode != 0 or not r.stdout.split():
            raise SystemExit("index3b: the road of milestone tokens cannot be read (%s): %s" % (sh, r.stderr.strip()))
        ROAD = [int(x) for x in r.stdout.split()]
    return ROAD


def ms_pos(v):
    """The position of the token M<n> on the road, or None when v is not a token on it (as achates.fixture.Milestone.parse
    refuses it). Tokens are ordered by this position, never by their number: M12 is before M10."""
    m = re.fullmatch(r"M(0|[1-9][0-9]{0,5})", v or "")
    n = int(m.group(1)) if m else None
    return road().index(n) if n in road() else None


# ---------------------------------------------------------------- STATUS.md: milestone and waiting (3.1)

def status_state(root):
    text = open(os.path.join(root, "STATUS.md"), encoding="utf-8").read()
    m = re.search(r"^\*\*Milestone:\*\* M([0-9]+)", text, re.M)
    cur = int(m.group(1))
    if ms_pos("M" + m.group(1)) is None:
        raise SystemExit("index3b: STATUS.md's milestone M%s is not a token on PLAN section 14's road" % m.group(1))
    sect, comment, entries, done = None, False, [], set()
    for ln in text.split("\n"):
        if ln.startswith("## "):
            sect, comment = ln.rstrip(), False
            continue
        inc = comment
        if comment:
            if "-->" in ln:
                comment = False
        elif re.match(r"^[ \t]*<!--", ln):
            inc = True
            if "-->" not in ln:
                comment = True
        if inc or not ln.startswith("- "):
            continue
        if sect == "## Waiting fixtures":
            b = ln.split("`")
            if len(b) >= 3:
                ids = b[2].split(" · ")[1].split(", ") if " · " in b[2] else []
                entries.append((b[1], [i.strip() for i in ids]))
        elif sect == "## Done this milestone":
            dm = re.match(r"- (M[0-9]+-[A-Za-z0-9]+) · ", ln)
            if dm:
                done.add(dm.group(1))
    return cur, entries, done


def waits(relpath, cur, entries, done):
    """The ids a fixture (repo-relative path) waits for."""
    out = []
    for p, ids in entries:
        if relpath == p or (p.endswith("/") and relpath.startswith(p)):
            for i in ids:
                n = ms_pos(i.split("-")[0])   # a task of a milestone before the current one on the road is done
                if i not in done and not (n is not None and n < ms_pos("M%d" % cur)):
                    out.append(i)
    return out


# ---------------------------------------------------------------- class files (JVMS 4.1, 4.4, 4.6)

def read_class(path):
    with open(path, "rb") as fh:
        b = fh.read()
    if b[:4] != b"\xca\xfe\xba\xbe":
        raise ValueError("not a class file: " + path)
    n = struct.unpack(">H", b[8:10])[0]
    cp, i, k = [None] * n, 10, 1
    while k < n:
        tag = b[i]
        if tag == 1:
            ln = struct.unpack(">H", b[i + 1:i + 3])[0]
            cp[k] = ("utf8", b[i + 3:i + 3 + ln].replace(b"\xc0\x80", b"\x00").decode("utf-8", "surrogatepass"))  # modified UTF-8 (4.4.7)
            i += 3 + ln
        elif tag in (3, 4):
            i += 5
        elif tag in (5, 6):
            i += 9
            k += 1
        elif tag in (7, 8, 16, 19, 20):
            cp[k] = ("ref", struct.unpack(">H", b[i + 1:i + 3])[0])
            i += 3
        elif tag in (9, 10, 11, 12, 17, 18):
            i += 5
        elif tag == 15:
            i += 4
        else:
            raise ValueError("constant tag %d in %s" % (tag, path))
        k += 1
    this_idx = struct.unpack(">H", b[i + 2:i + 4])[0]
    this_name = cp[cp[this_idx][1]][1]
    i += 6
    ni = struct.unpack(">H", b[i:i + 2])[0]
    i += 2 + 2 * ni

    def skip_members(i, keep):
        cnt = struct.unpack(">H", b[i:i + 2])[0]
        i += 2
        out = []
        for _ in range(cnt):
            acc, nm, ds, na = struct.unpack(">HHHH", b[i:i + 8])
            i += 8
            for _ in range(na):
                al = struct.unpack(">I", b[i + 2:i + 6])[0]
                i += 6 + al
            if keep:
                out.append((acc, cp[nm][1], cp[ds][1]))
        return i, out
    i, _ = skip_members(i, False)
    i, methods = skip_members(i, True)
    return this_name, methods


def classes_of(build_dir):
    out = {}
    for d, _, fs in os.walk(build_dir):
        for f in fs:
            if f.endswith(".class"):
                name, methods = read_class(os.path.join(d, f))
                out[name.replace("/", ".")] = methods
    return out


ACC_STATIC, ACC_BRIDGE, ACC_SYNTHETIC = 0x0008, 0x0040, 0x1000


def resolve(sel, primary, pkg, classes, witness_names):
    """docs/fixture-format.md section 4: the methods (ids) a part's selector names; None for the implicit entry's."""
    if sel is None:
        out = []
        for acc, n, d in classes.get(primary, []):
            if n in ("<init>", "<clinit>") or acc & (ACC_BRIDGE | ACC_SYNTHETIC):
                continue
            if (primary, n) in witness_names:
                continue
            if n == "gen" and d == "(I)L%s;" % primary.replace(".", "/") and acc & ACC_STATIC:
                continue
            out.append("%s#%s%s" % (primary, n, d))
        return sorted(out)
    cls = primary
    if "#" in sel:
        c, sel = sel.split("#", 1)
        cls = c if "." in c else (pkg + "." + c if pkg else c)
    m = re.fullmatch(r"([^(]+)(\(.*)?", sel)
    name, desc = m.group(1), m.group(2)
    hits = []
    for acc, n, d in classes.get(cls, []):
        if name.endswith("-*") or name.endswith("$*"):
            pre = name[:-2]
            sep = name[-2]
            if not (n.startswith(pre + sep) or n == pre):
                continue
        elif n != name:
            continue
        if desc is not None and d != desc:
            continue
        hits.append("%s#%s%s" % (cls, n, d))
    return sorted(hits)


# ---------------------------------------------------------------- reasons by docs/fixture-format.md 3.2

def reasons_match(header, manifest):
    hdr = split_list(header)
    want_codes = {h.split(":", 1)[0] for h in hdr}
    got = [(r.split(":", 1)[0], r.split(":", 1)[1] if ":" in r else "") for r in manifest]
    if {c for c, _ in got} != want_codes:
        return False
    for code in want_codes:
        details = [h.split(":", 1)[1] for h in hdr if h.startswith(code + ":")]
        if not details:
            continue
        have = {d for c, d in got if c == code}
        if not set(details) <= have or have - set(details):
            return False
    return True


# ---------------------------------------------------------------- the checks

def judge(own_text, rows, errors, s61, quiet=False):
    """Returns the list of failures for one table text (the real one, or a planted copy)."""
    global FAILS, OKS, ACCEPTS
    FAILS, OKS, ACCEPTS = [], [], []
    root = ROOT
    rules = rule_names(own_text)
    table_codes = rule_reject_codes(own_text)
    cur, entries, done = status_state(root)

    for e in errors:
        fail("6.1 table syntax: " + e)
    # 1. The rows: every rule of section 6, an ACCEPT and a REJECT row each, but monitors and statics (REJECT only), in order.
    want = []
    for r in rules:
        if r not in ("monitors", "statics"):
            want.append((r, "ACCEPT"))
        want.append((r, "REJECT"))
    got = [(r[0], r[1]) for r in rows]
    if len(rules) == 17 and got == want:
        ok("1. the table has a row per verdict for each of the 17 rules of section 6 (%d rows; monitors and statics REJECT only)" % len(rows))
    else:
        fail("1. rows %s do not equal the rules of section 6 by verdict %s" % (got, want))
    # The evidence of a row is the one 6.2 derives: diff+monitor for ACCEPT; for REJECT the kinds of the rule's codes (6.1).
    for (rule, verdict, jr, kr, ev, _) in rows:
        if verdict == "ACCEPT" and ev != "diff+monitor":
            fail("1. %s ACCEPT row declares %s, not diff+monitor (fixture-format 6.2)" % (rule, ev))

    listing = {f["key"]: f for f in LISTING["fixtures"]}
    seen_paths, seen_parts, seen_results = set(), set(), set()
    cited = {}  # (rule, verdict, lang) -> number of cited parts
    by_file = {}  # key -> {selector -> [rows]}
    for (rule, verdict, jrefs, krefs, ev, line) in rows:
        for lang, refs in (("java", jrefs), ("kotlin", krefs)):
            if lang == "kotlin" and rule == "records":
                if refs:
                    fail("2. records cites Kotlin parts, but the rule is Java-only (coverage.toml [M4.kotlin])")
                continue
            if not refs:
                fail("2. %s %s cites no %s part" % (rule, verdict, lang))
            for (path, link, sels) in refs:
                tag = "%s %s %s" % (rule, verdict, path)
                ext = ".java" if lang == "java" else ".kt"
                if not (path.startswith(lang + "/") and path.endswith(ext)):
                    fail("2. %s: a %s cell path that is not %s/...%s" % (tag, lang, lang, ext))
                if link != "../tests/fixtures/" + path:
                    fail("2. %s: link %s is not ../tests/fixtures/%s" % (tag, link, path))
                full = os.path.join(root, "tests/fixtures", path)
                if not os.path.isfile(full):
                    fail("2. %s: no such file" % tag)
                    continue
                seen_paths.add(path)
                hdr, err = parse_header(full)
                if err:
                    fail("3. %s: header: %s" % (tag, err))
                    continue
                fp = hdr["file"]
                comps = split_list(fp.get("compilers"))
                want_c = {"javac", "ecj"} if lang == "java" else {"kotlinc"}
                if set(comps) != want_c:
                    fail("3. %s: compilers %s, but the text says %s parts are checked under %s" % (tag, comps, lang, sorted(want_c)))
                lf = listing.get(path)
                if lf is None:
                    fail("3. %s: not in the fixture listing" % tag)
                    continue
                # Which parts the reference cites.
                if sels is None:
                    parts = hdr["parts"]
                else:
                    parts = []
                    for s in sels:
                        hit = [p for p in hdr["parts"] if p["selector"] == s]
                        if len(hit) != 1:
                            fail("4. %s :: %s: %d header parts have that selector" % (tag, s, len(hit)))
                        parts += hit
                        if s in by_file.setdefault(path, {}):
                            pass
                        by_file[path].setdefault(s, []).append((rule, verdict))
                pkg = lf.get("package") or ""
                wait = waits("tests/fixtures/" + path, cur, entries, done)
                for p in parts:
                    sel = p["selector"]
                    pid = "%s::%s" % (path, sel or "(implicit)")
                    seen_parts.add(pid)
                    ptag = "%s %s %s" % (rule, verdict, pid)
                    n, cur_pos = ms_pos(p.get("milestone")), ms_pos("M%d" % cur)   # 3.1: at or before the current one on the road
                    if n is None or n > cur_pos or wait:
                        fail("5. %s: not active (milestone %s, current M%d, waits for %s)" % (ptag, p.get("milestone"), cur, wait))
                    if p.get("verdict") != verdict:
                        fail("6. %s: header verdict %s" % (ptag, p.get("verdict")))
                    evs = split_list(p.get("evidence"))
                    if evs != [ev]:
                        fail("6. %s: header evidence %s, row %s" % (ptag, evs, ev))
                    covers = split_list(p.get("covers"))
                    if "rule:" + rule not in covers:
                        fail("6. %s: covers %s lacks rule:%s" % (ptag, covers, rule))
                    reasons = split_list(p.get("reason"))
                    codes = {r.split(":", 1)[0] for r in reasons}
                    if verdict == "REJECT":
                        allowed = table_codes.get(rule, set()) | PROSE_CODES.get(rule, set())
                        comp_ok = COMPANIONS.get(rule, set())
                        own_codes = {r.split(":", 1)[0] for r in reasons if r not in comp_ok and r.split(":", 1)[0] not in comp_ok}
                        if not own_codes or not own_codes <= allowed:
                            fail("7. %s: reason %s is not among the codes section 6 gives %s rejects %s" % (ptag, reasons, rule, sorted(allowed)))
                        if rule == "monitors" and "MONITOR" not in codes:
                            fail("7. %s: a monitors reject without MONITOR" % ptag)
                        if rule == "exceptions":
                            for r in reasons:
                                if r.startswith("UNSUPPORTED_INSN:") and r.split(":", 1)[1] not in EXN_INSN:
                                    fail("7. %s: %s is not one of section 6's throws" % (ptag, r))
                    elif reasons:
                        fail("7. %s: an ACCEPT part with reason %s" % (ptag, reasons))
                    # The tool's listing must read the header as this file does.
                    lp = [q for q in lf["parts"] if q.get("selector") == sel or (sel is None and hdr["implicit"])]
                    if len(lp) != 1:
                        fail("3. %s: %d listed parts for the selector" % (ptag, len(lp)))
                        continue
                    lp = lp[0]
                    if (lp["verdict"], lp["evidence"], lp["covers"], lp["reasons"], lp["milestone"], lp["active"]) != \
                            (p.get("verdict"), evs, covers, reasons, p.get("milestone"), not wait and n is not None and n <= cur_pos):
                        fail("3. %s: the listing reads the part as %s" % (ptag, {k: lp[k] for k in ("verdict", "evidence", "covers", "reasons", "milestone", "active")}))
                    witness_names = set()
                    for q in hdr["parts"]:
                        for w in split_list(q.get("witness")):
                            w = w.split("=", 1)[-1]
                            c, mname = w.split("#", 1)
                            witness_names.add((c if "." in c else pkg + "." + c, mname))
                    # 8. The judged methods under each compiler, and their saved results.
                    for comp in comps:
                        bdir = os.path.join(root, "build/fixtures", comp, os.path.splitext(path)[0])
                        if not os.path.isdir(bdir):
                            fail("8. %s [%s]: no build output %s" % (ptag, comp, bdir))
                            continue
                        classes = classes_of(bdir)
                        stem = os.path.splitext(os.path.basename(path))[0]
                        primary = pkg + "." + stem
                        if lang == "kotlin" and primary not in classes:
                            primary = primary + "Kt"
                        mine = resolve(sel, primary, pkg, classes, witness_names)
                        theirs = sorted(e["id"] for e in lp.get("entries", {}).get(comp, []))
                        if not mine or (sel is not None and len(mine) != 1) or mine != theirs:
                            fail("8. %s [%s]: the selector names %s here, %s in the listing" % (ptag, comp, mine, theirs))
                        evf = os.path.join(root, "tests/fixtures/expected/evidence", comp, os.path.splitext(path)[0] + ".evidence.json")
                        if not os.path.isfile(evf):
                            fail("8. %s [%s]: no saved result %s" % (ptag, comp, evf))
                            continue
                        res = json.load(open(evf, encoding="utf-8"))
                        if RESULT_PLANT is not None:
                            res = RESULT_PLANT(path, comp, res)
                        if (res.get("schema"), res.get("fixture"), res.get("compiler")) != ("achates-evidence/0.1", path, comp):
                            fail("8. %s [%s]: result head %s" % (ptag, comp, (res.get("schema"), res.get("fixture"), res.get("compiler"))))
                        byid = {}
                        for mm in res.get("methods", []):
                            byid.setdefault(mm["id"], []).append(mm)
                        for mid in mine:
                            seen_results.add((path, comp, mid))
                            got_m = byid.get(mid, [])
                            if len(got_m) != 1:
                                fail("8. %s [%s] %s: %d saved results" % (ptag, comp, mid, len(got_m)))
                                continue
                            r = got_m[0]
                            if r.get("verdict") != verdict or r.get("manifest") != verdict + "ED":
                                fail("8. %s [%s] %s: saved verdict %s, manifest %s" % (ptag, comp, mid, r.get("verdict"), r.get("manifest")))
                            if verdict == "ACCEPT" and r.get("reasons"):
                                fail("8. %s [%s] %s: accepted with reasons %s" % (ptag, comp, mid, r.get("reasons")))
                            if verdict == "REJECT" and not reasons_match(p.get("reason"), r.get("reasons", [])):
                                fail("8. %s [%s] %s: manifest reasons %s against header %s (3.2)" % (ptag, comp, mid, r.get("reasons"), p.get("reason")))
                            if rule == "exceptions" and verdict == "REJECT":
                                for rr in r.get("reasons", []):
                                    if rr.startswith("UNKNOWN_EXTERNAL") and not re.search(r"#<init>\(.*\)V$", rr):
                                        fail("7. %s [%s] %s: %s is not the thrown class's constructor (L35)" % (ptag, comp, mid, rr))
                            if rule == "callee-models" and verdict == "REJECT":
                                status = {mm["id"]: mm.get("manifest") for mm in res.get("methods", [])}
                                for rr in r.get("reasons", []):
                                    callee = rr.split(":", 1)[1] if rr.startswith("UNKNOWN_EXTERNAL:") else None
                                    if callee is None or status.get(callee) != "REJECTED":
                                        fail("7. %s [%s] %s: %s does not name a callee the checker rejected in this fixture (section 6, callee-models)" % (ptag, comp, mid, rr))
                            if verdict == "ACCEPT":
                                ACCEPTS.append((rule, path, comp, mid))
                            kinds = [x.get("kind") for x in r.get("evidence", [])]
                            if kinds != evs:
                                fail("8. %s [%s] %s: saved kinds %s, header %s" % (ptag, comp, mid, kinds, evs))
                            for x in r.get("evidence", []):
                                if x.get("status") != "pass":
                                    fail("8. %s [%s] %s: %s %s" % (ptag, comp, mid, x.get("kind"), x.get("status")))
                                det = x.get("detail", "")
                                if x.get("kind") in ("monitor", "static-write", "shared-vs-copied"):
                                    acts = [int(a) for a in re.findall(r"(\d+) activation", det)]
                                    if not acts or min(acts) < 1:
                                        fail("8. %s [%s] %s: %s with no activation: %r" % (ptag, comp, mid, x.get("kind"), det))
                                if x.get("kind") == "shared-vs-copied" and "results differ" not in det:
                                    fail("8. %s [%s] %s: shared-vs-copied without differing results: %r" % (ptag, comp, mid, det))
                                if x.get("kind") == "static-write" and "static value changed" not in det:
                                    fail("8. %s [%s] %s: static-write without a changed static: %r" % (ptag, comp, mid, det))
                                if x.get("kind") == "monitor":
                                    cm = re.search(r"checks \[([0-9, ]*)\]", det)
                                    fired = {int(c) for c in cm.group(1).replace(" ", "").split(",") if c} if cm else set()
                                    for code in codes:
                                        if code in SHARING_CHECKS and not (fired & SHARING_CHECKS[code]):
                                            fail("8. %s [%s] %s: %s shown by checks %s, none of %s (fixture-format 6.1)" % (ptag, comp, mid, code, sorted(fired), sorted(SHARING_CHECKS[code])))
                    cited[(rule, verdict, lang)] = cited.get((rule, verdict, lang), 0) + 1
    ok("2-8. %d paths, %d parts, %d compiler-method results read" % (len(seen_paths), len(seen_parts), len(seen_results)))

    # 9. plan/coverage.toml: every rule: requirement of [M3], [M3.kotlin], [M4], [M4.kotlin] has a cited part in that table's language.
    cov = open(os.path.join(root, "plan/coverage.toml"), encoding="utf-8").read()
    tables = re.split(r"^\[([A-Za-z0-9.]+)\]\s*$", cov, flags=re.M)
    reqs = []
    for name, body in zip(tables[1::2], tables[2::2]):
        if name not in ("M3", "M3.kotlin", "M4", "M4.kotlin"):
            continue
        lang = "kotlin" if name.endswith(".kotlin") else "java"
        for rr, vv in re.findall(r'"rule:([a-z-]+)@(accept|reject)"', body):
            reqs.append((name, rr, vv.upper(), lang))
            if not cited.get((rr, vv.upper(), lang)):
                fail("9. coverage.toml [%s] asks rule:%s@%s; the index cites no %s part for it" % (name, rr, vv, lang))
    for (rr, vv, lang), nparts in sorted(cited.items()):
        tname = "M4.kotlin" if lang == "kotlin" else "M4"
        if not any(r[1] == rr and r[2] == vv and r[3] == lang for r in reqs):
            fail("9. the index cites %s %s %s parts that no coverage table asks for" % (rr, vv, lang))
    if rows:
        ok("9. %d rule: requirements of coverage.toml's M3/M4 tables, each with a cited part in its language" % len(reqs))

    # 10. The prose of 6.1.
    def part_of(path, sel):
        h, _ = parse_header(os.path.join(root, "tests/fixtures", path))
        return [p for p in h["parts"] if p["selector"] == sel]
    # Since M6-T1e (F1 repaired, docs/ownership.md 6.1): the mixed-file example is OwnCalleeRow (clear a REJECT of null-elements alone,
    # wrap and wrapTwice REJECT parts of callee-models), OwnMaybeNullEscape's sameGroup an ACCEPT, and the prose's accepted parts
    # (OwnMaybeNullUse may, testedFirst; OwnCalleeRejected f and its callers g, h, by sections 4 and 5.1) ACCEPT parts with ACCEPTED results.
    def accepted_results(path, sels):
        bad = []
        for comp in (("kotlinc",) if path.startswith("kotlin/") else ("javac", "ecj")):
            rp = os.path.join(root, "tests/fixtures/expected/evidence", comp, path.rsplit(".", 1)[0] + ".evidence.json")
            res = json.load(open(rp, encoding="utf-8")) if os.path.isfile(rp) else {"methods": []}
            if RESULT_PLANT is not None:
                res = RESULT_PLANT(path, comp, res)
            for sel in sels:
                ms = [m for m in res["methods"] if m["id"].split("#", 1)[-1].split("(", 1)[0] == sel]
                if len(ms) != 1 or ms[0].get("manifest") != "ACCEPTED":
                    bad.append("%s %s" % (comp, sel))
        return bad
    for lang, ext in (("java", "java"), ("kotlin", "kt")):
        clear = part_of("%s/ownership/OwnCalleeRow.%s" % (lang, ext), "clear")
        ww = part_of("%s/ownership/OwnCalleeRow.%s" % (lang, ext), "wrap") + part_of("%s/ownership/OwnCalleeRow.%s" % (lang, ext), "wrapTwice")
        if not (len(clear) == 1 and clear[0].get("verdict") == "REJECT" and "rule:null-elements" in split_list(clear[0].get("covers"))
                and "rule:callee-models" not in split_list(clear[0].get("covers"))
                and len(ww) == 2 and all(p.get("verdict") == "REJECT" and "rule:callee-models" in split_list(p.get("covers")) for p in ww)):
            fail("10. %s OwnCalleeRow: clear is not a REJECT of null-elements alone, or wrap and wrapTwice are not REJECT parts of callee-models" % lang)
        sg = part_of("%s/ownership/OwnMaybeNullEscape.%s" % (lang, ext), "sameGroup")
        if not (len(sg) == 1 and sg[0].get("verdict") == "ACCEPT"):
            fail("10. %s OwnMaybeNullEscape: sameGroup is not an ACCEPT part" % lang)
        for path, sels in (("%s/ownership/OwnMaybeNullUse.%s" % (lang, ext), ("may", "testedFirst")),
                           ("%s/ownership/OwnCalleeRejected.%s" % (lang, ext), ("f", "g", "h"))):
            parts = [q for sel in sels for q in part_of(path, sel)]
            bad = accepted_results(path, sels)
            if len(parts) != len(sels) or any(q.get("verdict") != "ACCEPT" for q in parts) or bad:
                fail("10. %s: the prose's accepted parts %s are not ACCEPT parts with ACCEPTED saved results %s" % (path, list(sels), bad))
        a = part_of("%s/ownership/OwnArgsSelf.%s" % (lang, ext), "add")
        if not (len(a) == 1 and a[0].get("verdict") == "ACCEPT"):
            fail("10. %s OwnArgsSelf: add is not an ACCEPT part" % lang)
    for comp, p in (("javac", "java/ownership/OwnFreshMoveField"), ("ecj", "java/ownership/OwnFreshMoveField"), ("kotlinc", "kotlin/ownership/OwnFreshMoveField")):
        if not os.path.isfile(os.path.join(root, "tests/fixtures/expected/evidence", comp, p + ".evidence.json")):
            fail("10. the example result %s/%s.evidence.json is missing" % (comp, p))
    if "no `OwnMultiFull.kt` is claimed" in s61 and "kotlin/ownership/OwnMultiFull.kt" in s61.split("| Rule (", 1)[-1]:
        fail("10. the text says no OwnMultiFull.kt is claimed, and the table cites one")
    # M5-T2-f1 (J6): the scope paragraph's two sentences on statics, read like OwnMultiFull's. The table is what the sentences are
    # about, so the twins are looked for in it (a cell path, not the prose that names them).
    table = s61.split("| Rule (", 1)[-1]
    twins = ("kotlin/ownership/OwnStaticArrayWrite.kt", "kotlin/ownership/OwnStaticArrayWriteNested.kt")
    if "no `OwnStaticArrayWrite.kt` or `OwnStaticArrayWriteNested.kt` is claimed" in s61:
        for t in twins:
            if "[%s](" % t in table:
                fail("10. the text says no %s is claimed, and the table cites it" % t.rsplit("/", 1)[1])
    if "Kotlin's `statics` row cites the two `MUTABLE_STATIC` parts" in s61:
        # "parts" as the table's column heading uses it: a reference (a file, or a file with selectors). Two references, and every
        # header part each one cites has `reason: MUTABLE_STATIC` alone.
        krefs = [refs for (rule, verdict, _, refs, _, _) in rows if (rule, verdict) == ("statics", "REJECT")]
        cited_k = []
        for (path, _, sels) in (krefs[0] if krefs else []):
            h, err = parse_header(os.path.join(root, "tests/fixtures", path))
            cited_k.append((path, [] if err else [split_list(p.get("reason")) for p in h["parts"] if sels is None or p["selector"] in sels]))
        if len(krefs) != 1 or len(cited_k) != 2 or any(not rs or any(r != ["MUTABLE_STATIC"] for r in rs) for _, rs in cited_k):
            fail("10. the text says Kotlin's statics row cites the two MUTABLE_STATIC parts; it cites %s" % cited_k)
    ffm = open(os.path.join(root, "docs/fixture-format.md"), encoding="utf-8").read()
    for anchor in re.findall(r"\(fixture-format\.md#([a-z0-9-]+)\)", s61):
        heads = [re.sub(r"[^a-z0-9 -]", "", h.lower()).replace(" ", "-") for h in re.findall(r"^#+ (.*)$", ffm, re.M)]
        if anchor not in heads:
            fail("10. the link fixture-format.md#%s has no heading" % anchor)
    # 12. The leaf entries of plan/M4-tasks.md, M4-F9 (ownership/), each cited in both languages: the text says the index
    # includes the M4 leaf forms.
    leaf = ["OwnDispatchFinalMethod", "OwnTypeNonFinal", "OwnDispatchLeaf", "OwnTypeLeafValue", "OwnTypeLeafField",
            "OwnTypeLeafCtor", "OwnTypeLeafExtended"]
    citedp = {p for r in rows for refs in (r[2], r[3]) for p, _, _ in refs}
    missing = [e for e in leaf for lang, ext in (("java", "java"), ("kotlin", "kt")) if "%s/ownership/%s.%s" % (lang, e, ext) not in citedp]
    if missing:
        fail("12. M4-F9 leaf entries not cited: %s" % missing)
    elif rows:
        ok("12. the seven M4-F9 leaf entries are cited in Java and Kotlin")
    import constructs
    bad, notes, n = constructs.check(root, ACCEPTS)
    for b in bad:
        fail("11. " + b)
    if not bad:
        ok("11. each of the %d cited ACCEPT references (row, file, compiler) has a method whose IR golden shows its rule's construct; %d cited methods that show none (helpers, callees) are notes" % (n, len(notes)))
    NOTES[:] = notes
    if not quiet:
        ok("10. the prose of 6.1: OwnCalleeRow clear/wrap/wrapTwice, OwnMaybeNullEscape sameGroup, the accepted OwnMaybeNullUse may/testedFirst "
           "and OwnCalleeRejected f/g/h, OwnArgsSelf add, the example result paths, the fixture-format anchor, the statics twins not claimed "
           "and Kotlin's two MUTABLE_STATIC parts")
    return list(FAILS)


def main():
    global ROOT, LISTING
    args = [a for a in sys.argv[1:] if not a.startswith("--")]
    ROOT, lst = args[0], args[1]
    LISTING = json.load(open(lst, encoding="utf-8"))
    own_path = os.path.join(ROOT, "docs/ownership.md")
    for a in sys.argv[1:]:
        if a.startswith("--table="):
            own_path = a.split("=", 1)[1]
    own = open(own_path, encoding="utf-8").read()
    rows, errors, s61 = parse_table(own)
    fails = judge(own, rows, errors, s61)
    oks = sorted(OKS, key=lambda o: int(re.match(r"([0-9]+)", o).group(1)))
    for o in oks:
        print("ok   " + o)
    for f in fails:
        print("FAIL " + f)
    if "--notes" in sys.argv:
        for n in NOTES:
            print("note " + n)
    print("index: %d rows, %d checks, %d FAIL" % (len(rows), len(oks) + len(fails), len(fails)))
    if "--power" in sys.argv:
        import constructs
        files = {}
        for rule, path, comp, mid in ACCEPTS:
            files.setdefault((rule, path, comp), []).append(mid)
        weak = 0
        for pred, fn in constructs.PRED.items():
            rej = tot = 0
            for (rule, path, comp), mids in files.items():
                if rule == pred:
                    continue
                tot += 1
                doc = constructs._doc(ROOT, "ir", comp, path)
                man = constructs._doc(ROOT, "manifest", comp, path)
                if not any(fn(m, doc, man) for m in doc["methods"] if m["id"] in mids and "body" in m):
                    rej += 1
            print("power %-18s rejects %3d of %3d other rules' ACCEPT references" % (pred, rej, tot))
            weak += rej < 10
        print("predicate power: %d of %d predicates reject fewer than 10 other references" % (weak, len(constructs.PRED)))
        if weak:
            return 1
    if "--plant" in sys.argv:
        plants = plant_tables(own)
        hit = 0
        for name, text in plants:
            r2, e2, s2 = parse_table(text)
            f2 = judge(text, r2, e2, s2, quiet=True)
            new = [f for f in f2 if f not in fails]
            if new:
                hit += 1
            else:
                print("MISSED plant: " + name)
        print("%d of %d planted tables reported" % (hit, len(plants)))
        global RESULT_PLANT
        rhit, rplants = 0, result_plants()
        for name, fn in rplants:
            RESULT_PLANT = fn
            f2 = judge(own, rows, errors, s61, quiet=True)
            RESULT_PLANT = None
            if [f for f in f2 if f not in fails and (f[:2] in ("7.", "8.") or f.startswith("10. "))]:
                rhit += 1
            else:
                print("MISSED result plant: " + name)
        print("%d of %d planted results reported" % (rhit, len(rplants)))
        if hit != len(plants) or rhit != len(rplants):
            return 1
    return 1 if fails else 0


def result_plants():
    """One error at a time in a saved result as the checks read it (the files are not touched)."""
    import copy

    def on(path, comp, mid, edit):
        def fn(p, c, res):
            if (p, c) != (path, comp):
                return res
            res = copy.deepcopy(res)
            for i, m in enumerate(list(res["methods"])):
                if m["id"] == mid or (mid is None and i == 0):
                    edit(res, m)
            return res
        return fn

    def status(res, m):
        m["evidence"][0]["status"] = "fail"

    def drop(res, m):
        res["methods"].remove(m)

    def checks(res, m):
        m["evidence"][0]["detail"] = m["evidence"][0]["detail"].replace("checks [5]", "checks [1]")

    def manifest(res, m):
        m["manifest"] = "REJECTED"

    def reasons(res, m):
        m["reasons"] = m["reasons"] + ["NULL_ELEMENTS"]

    def acts(res, m):
        m["evidence"][0]["detail"] = m["evidence"][0]["detail"].replace("1 activation(s)", "0 activation(s)")

    def kinds(res, m):
        m["evidence"] = [{"kind": "none", "status": "pass"}]

    def head(res, m):
        res["fixture"] = "java/ownership/Other.java"

    def prose(res, m):
        for x in res["methods"]:
            if x["id"].split("#", 1)[-1].startswith("h("):
                x["manifest"] = "REJECTED"

    def callee(res, m):
        for x in res["methods"]:
            if x["id"].endswith("#clear([[I)V"):
                x["manifest"] = "ACCEPTED"

    return [
        ("a failing kind", on("java/ownership/OwnMultiFull.java", "ecj", "ownership.OwnMultiFull#full(II)[[I", status)),
        ("a method missing", on("kotlin/ownership/OwnArgsSelf.kt", "kotlinc", "ownership.OwnArgsSelfKt#doubleIt(Lownership/OwnArgsSelf;I)V", drop)),
        ("ALIAS_ARGS shown by another check", on("java/ownership/OwnArgsSelf.java", "javac", "ownership.OwnArgsSelf#twice(I)V", checks)),
        ("an accepted method rejected", on("java/ownership/OwnFreshMoveField.java", "javac", "ownership.OwnFreshMoveField#make(I)Lownership/Box;", manifest)),
        ("a reject with another code", on("kotlin/ownership/OwnAmbigIfJoin.kt", "kotlinc", None, reasons)),
        ("a witness with no activation", on("java/ownership/OwnIdentityEq.java", "ecj", "ownership.OwnIdentityEq#same([I[I)Z", acts)),
        ("other kinds", on("kotlin/ownership/OwnMutableStaticStore.kt", "kotlinc", "ownership.OwnMutableStaticStore#store([I)V", kinds)),
        ("another fixture's result", on("java/ownership/OwnReturnParam.java", "javac", None, head)),
        ("a callee-models callee accepted", on("java/ownership/OwnCalleeRow.java", "ecj", "ownership.OwnCalleeRow#wrap([[I)V", callee)),
        # since M6-T1e: one of the parts the prose of 6.1 says are accepted (check 10), saved as rejected
        ("a prose-accepted part rejected", on("kotlin/ownership/OwnCalleeRejected.kt", "kotlinc", None, prose)),
    ]


def plant_tables(own):
    """One error at a time in a copy of the text: each must give a FAIL the real text does not."""
    out = []
    def sub(name, old, new, count=1):
        if old not in own:
            out.append((name + " (anchor missing)", own))
            return
        out.append((name, own.replace(old, new, count)))
    # A row's verdict, evidence, rule; a path; a selector; a dropped selector; a cell swapped; a dropped row.
    sub("verdict flipped", "| `identity` | `ACCEPT` |", "| `identity` | `REJECT` |")
    sub("evidence changed", "[kotlin/ownership/OwnIdentityObjectHash.kt](../tests/fixtures/kotlin/ownership/OwnIdentityObjectHash.kt) | `shared-vs-copied` |",
        "[kotlin/ownership/OwnIdentityObjectHash.kt](../tests/fixtures/kotlin/ownership/OwnIdentityObjectHash.kt) | `none` |")
    sub("missing file", "[java/ownership/OwnMultiFull.java](../tests/fixtures/java/ownership/OwnMultiFull.java)",
        "[java/ownership/OwnMultiFul.java](../tests/fixtures/java/ownership/OwnMultiFul.java)")
    sub("bad link", "[java/ownership/OwnReturnParam.java](../tests/fixtures/java/ownership/OwnReturnParam.java)",
        "[java/ownership/OwnReturnParam.java](../tests/fixtures/java/ownership/OwnReturnField.java)")
    sub("mixed file without selectors", "[java/ownership/OwnCalleeRow.java](../tests/fixtures/java/ownership/OwnCalleeRow.java) :: `wrap`, `wrapTwice`",
        "[java/ownership/OwnCalleeRow.java](../tests/fixtures/java/ownership/OwnCalleeRow.java)")
    sub("accepted part cited as a reject", "[kotlin/ownership/OwnArgsSelf.kt](../tests/fixtures/kotlin/ownership/OwnArgsSelf.kt) :: `twice`",
        "[kotlin/ownership/OwnArgsSelf.kt](../tests/fixtures/kotlin/ownership/OwnArgsSelf.kt) :: `add`, `twice`")
    sub("selector without its class prefix", "`OwnArgsSelfKt#doubleIt`", "`doubleIt`")
    sub("rule renamed", "| `statics` | `REJECT` |", "| `static` | `REJECT` |")
    sub("Kotlin file in the Java cell", "| [java/ownership/OwnMonitorBlock.java](../tests/fixtures/java/ownership/OwnMonitorBlock.java);",
        "| [kotlin/ownership/OwnMonitorBlock.kt](../tests/fixtures/kotlin/ownership/OwnMonitorBlock.kt);")
    sub("part of another rule", "[java/ownership/OwnStaleIndexInc.java](../tests/fixtures/java/ownership/OwnStaleIndexInc.java) | [kotlin",
        "[java/ownership/OwnStaleIndexInc.java](../tests/fixtures/java/ownership/OwnStaleIndexInc.java); [java/ownership/OwnAmbigTernary.java](../tests/fixtures/java/ownership/OwnAmbigTernary.java) | [kotlin")
    sub("rejected cycle caller cited as accepted", "[java/ownership/OwnSummaryMutualWrite.java](../tests/fixtures/java/ownership/OwnSummaryMutualWrite.java) :: `evenPair`, `oddPair`",
        "[java/ownership/OwnSummaryMutualWrite.java](../tests/fixtures/java/ownership/OwnSummaryMutualWrite.java) :: `evenPair`, `callEvenSame`")
    lines = own.split("\n")
    drop = [i for i, l in enumerate(lines) if l.startswith("| `records` | `ACCEPT` |")]
    out.append(("records ACCEPT row dropped", "\n".join(l for i, l in enumerate(lines) if i not in drop)))
    drop = [i for i, l in enumerate(lines) if l.startswith("| `dispatch` | `REJECT` |")]
    out.append(("dispatch REJECT row dropped", "\n".join(l for i, l in enumerate(lines) if i not in drop)))
    sub("Kotlin cell emptied", "| [kotlin/ownership/OwnIdentityNullTest.kt](../tests/fixtures/kotlin/ownership/OwnIdentityNullTest.kt) |", "| — |")
    # M5-T2-f1: a twin that J6 took out of the statics row, cited again against the scope paragraph (checks 6, 7 and 10).
    sub("a statics twin re-cited (M5-T2-f1, J6)", "[kotlin/ownership/OwnMutableStaticStore.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticStore.kt) |",
        "[kotlin/ownership/OwnMutableStaticStore.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticStore.kt); [kotlin/ownership/OwnStaticArrayWrite.kt](../tests/fixtures/kotlin/ownership/OwnStaticArrayWrite.kt) |")
    # M5-T2-f1: one of the two MUTABLE_STATIC references dropped from the Kotlin cell; check 9 is still met by the other, so only
    # check 10's reading of the sentence reports it.
    sub("a MUTABLE_STATIC reference dropped from the Kotlin statics cell (M5-T2-f1)",
        "[kotlin/ownership/OwnMutableStaticCounter.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticCounter.kt); [kotlin/ownership/OwnMutableStaticStore.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticStore.kt) |",
        "[kotlin/ownership/OwnMutableStaticCounter.kt](../tests/fixtures/kotlin/ownership/OwnMutableStaticCounter.kt) |")
    # Plants that pass checks 1 to 6 and are caught by the checks after them.
    sub("a part with the token and another rule's code (check 7)",
        "[java/ownership/OwnDispatchOverride.java](../tests/fixtures/java/ownership/OwnDispatchOverride.java) | [kotlin",
        "[java/ownership/OwnDispatchOverride.java](../tests/fixtures/java/ownership/OwnDispatchOverride.java); [java/ownership/OwnDispatchCha.java](../tests/fixtures/java/ownership/OwnDispatchCha.java) | [kotlin")
    sub("a reference whose methods show no construct of the rule (check 11)",
        "[java/ownership/OwnTypeLeafField.java](../tests/fixtures/java/ownership/OwnTypeLeafField.java); [java/ownership/OwnTypeLeafCtor.java]",
        "[java/ownership/OwnTypeLeafField.java](../tests/fixtures/java/ownership/OwnTypeLeafField.java) :: `frameK`, `outerZ`; [java/ownership/OwnTypeLeafCtor.java]")
    sub("a leaf entry left out (check 12)",
        "; [java/ownership/OwnTypeLeafExtended.java](../tests/fixtures/java/ownership/OwnTypeLeafExtended.java)", "")
    return out


if __name__ == "__main__":
    sys.exit(main())
