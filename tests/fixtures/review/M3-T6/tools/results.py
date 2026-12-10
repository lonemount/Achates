#!/usr/bin/env python3
"""REVIEW M3-T6 (reviewer; not product code): the evidence results under tests/fixtures/expected/evidence against the fixture headers,
the manifest goldens and the harness's own list.

Reads docs/fixture-format.md sections 3.2, 4, 6.1, 6.2, 8 and 12.1 and docs/notes/evidence.md again; the header parsing and the
resolution of parts to ids are the M3-T3c review's (tests/fixtures/review/M3-T3c/tools/headers.py, imported), written from the text
with no product code. For each result file <compiler>/<stem>.evidence.json:

  - the schema, the fixture key and the compiler are the file's path;
  - the fixture's manifest golden exists, and each method's `manifest` and `reasons` are that entry's status and reasons (CODE or
    CODE:detail, in the manifest's order, every repeat kept: docs/notes/evidence.md "The reasons are stored as the manifest has them");
  - the methods are exactly the ids this reading judges for the header (section 4), in the order of the parts and of the class file
    (the harness's entry order, with --list; the manifest's order is the document's, which for kotlinc is sorted);
  - each method's `verdict` is its part's, and the part does not contradict the entry (3.2, headers.compare);
  - each method's evidence kinds are its part's `evidence` set, which is the set 6.1 derives from the codes (ACCEPT: diff+monitor);
  - no check is `fail` or `pending` (12.1 as M4-T6 revised it: every kind passes or fails; before M4-T6, `pending` was allowed for
    static-write, shared-vs-copied and diff+monitor of an instance method);
  - diff+monitor and none carry no detail (nothing of the profile, the rows or the machine in the file); a monitor detail names the witness;
  - with --list: the fixture is active and built under the compiler, the ids equal the harness's entries, and every active, built
    (fixture, compiler) pair has a result file (nothing missing, nothing stale).
  Read again for M4's forms (M4-T2a step-4 prerequisite, 2026-10-07): the kinds 6.2 derives leave `none` out beside any other kind
  (section 3: `none` is never combined), and a pending check may say why it is pending in the one text PENDING_DETAIL pins for its
  kind, nothing else (12.1: nothing of the profile, the seed, the rows or the machine). With --plant, the derivation is tried on
  literal reason sets and eight more plants of these two rules (a mixed part's header, the pending texts) must each be reported.
  Read again for M6-G4 (reviewer step on the review sets, 2026-10-20): fixture-format.md section 15 and 12.1, a document fixture
  (java/document/<Name>.ir; the list's `extension` ir, `compilers` [document]) runs no evidence kind and has no result file. It is read
  from the list by its kind: no result is asked of it, a file at document/<stem>.evidence.json fails as stale, and with --plant two
  plants of that rule (a file at the path; the fixture listed under javac) must be reported (--min-documents: the floor).
  Read again for M5-T1d-d3 (reviewer step, 2026-10-10): 6.1 gives MUTABLE_STATIC `static-write` or `static-read`, and the part's set
  must equal the set derived with one of them (the choice rule under 6.1's table; every other code has one kind). A `static-read`
  check that passes names the read SR1 took (6.2: "SR1 (a)" or "SR1 (b)", the byte offset and the triple), and a ninth plant (that
  detail taken away) must be reported.
  Read again for M6-G3 (reviewer's step on the sets, 2026-10-20; docs/notes/m6-g3.md, section 8): a stop fixture (a part of the
  listing with `stop`, docs/fixture-format.md 14) has no evidence result (SF6), so with --list its pairs need none, and a result file at
  its path is a failure (stale). run.sh plants both in a copy of the results (one ordinary result moved to a stop fixture's path).

    results.py <repo root> <evidence dir> <manifest dir> [--list <fixtures list --json file>] [--min-files N] [--min-methods N] [--plant]

--plant changes copies of real files in memory (a status flipped to fail, a method dropped, a reason changed, the manifest status
flipped, a kind swapped, a verdict flipped, a detail added to a diff+monitor check, a status set to pending) and requires each to be
reported. Exit 1 on any failure.
"""
import json
import os
import re
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "M3-T3c", "tools"))
import headers  # noqa: E402  (the M3-T3c review's reading of the headers)

TABLE = {  # docs/fixture-format.md 6.1 (MUTABLE_STATIC: the first of its two kinds; CHOICE has both)
    "ALIAS_STORE": "monitor", "ALIAS_RETURN": "monitor", "ALIAS_ARGS": "monitor",
    "MUTABLE_STATIC": "static-write", "STATIC_ARRAY_WRITE": "static-write", "IDENTITY": "shared-vs-copied",
    "FLOAT": "none", "INVOKEDYNAMIC": "none", "UNSUPPORTED_INSN": "none", "IRREDUCIBLE_CFG": "none", "EXCEPTION_HANDLER": "none",
    "NULL_ELEMENTS": "none", "MONITOR": "none", "UNSUPPORTED_TYPE": "none", "UNKNOWN_EXTERNAL": "none", "CLINIT_SIDE_EFFECT": "none",
    "UNRESOLVED_DISPATCH": "none", "AMBIGUOUS_PATH": "none", "NULLABLE_FIELD": "none",
    "VERIFIER_CHOICE": "none",  # 6.1's row since M5-T1-f1 (step 0a): a cautious rule, evidence none
    "OBJECT_METHOD": "none",  # 6.1's row since M6-T3a-f2: a cautious rule, evidence none
    "CTOR_EARLY_STORE": "none",  # 6.1's row since M12-T10a: a cautious rule, evidence none
    "FIXPOINT_BLOCK": "none",  # 6.1's row since C2-T1w: a cautious rule, evidence none
}
# 6.1 since M5-T1d-d3: "`static-write` or `static-read`" for MUTABLE_STATIC alone; the part's set is derived with one or the other.
CHOICE = {"MUTABLE_STATIC": ("static-write", "static-read")}
# 6.2: what a passing static-read check says, the read SR1 took: its clause, its byte offset and its triple, nothing of the machine.
STATIC_READ_PASS = re.compile(r"SR1 \((a|b)\): getstatic @[0-9]+ \S")   # a field name may hold a space (JVMS 4.2.2)


def judged_of(src, text, ids):
    """(ordered list of (id, part, part index), error): the ids the header judges, as headers.py's main resolves them."""
    parts, err = headers.header(text)
    if err:
        return None, "header: " + err
    primary, pkg = headers.primary_class(src, text)
    if primary is None:
        return None, "no primary class"
    parts = headers.merged(parts)
    out = []
    seen = set()
    if len(parts) == 1:
        for mid in headers.implicit(ids, primary, pkg, parts[0]):
            out.append((mid, parts[0], 0))
    else:
        for k, p in enumerate(parts[1:], start=1):
            for mid in headers.resolve(p["selector"], ids, primary, pkg):
                if mid in seen:
                    return None, "%s selected by two parts" % mid
                seen.add(mid)
                out.append((mid, p, k))
    return out, None


def derived_kinds(part):
    """6.2: the sets of kinds 6.1 gives for the codes, each `none` if every code is `none`; section 3: `none` is never combined with
    another kind, so a `none` code beside a sharing, static or identity code adds nothing (`UNSUPPORTED_INSN:ldc, IDENTITY`:
    shared-vs-copied). One set for each kind a code of CHOICE can take (MUTABLE_STATIC: static-write, static-read), in that order,
    without repeats; one set when no code has a choice. An unknown code gives "?", which no part can declare."""
    if part.get("verdict") == "ACCEPT":
        return [["diff+monitor"]]
    codes = [w.strip().partition(":")[0] for w in part.get("reason", "").split(",") if w.strip()]
    out = []
    for k in range(2):
        kinds = {CHOICE[c][k] if c in CHOICE else TABLE.get(c, "?") for c in codes}
        if kinds != {"none"}:
            kinds.discard("none")
        if sorted(kinds) not in out:
            out.append(sorted(kinds))
    return out


# What a pending check may say: why it is pending, which is a fact of the tool and the method, not of a run (12.1: nothing that depends
# on the profile, the seed, a count of rows or the machine). The texts are the ones tools/attribution.txt pins for `--verbose` on
# Instance and Pending; a pending check with any other detail fails, and a passing diff+monitor or none carries no detail at all.
PENDING_DETAIL = {
    "diff+monitor": "an instance method: the differential compares static methods (M4)",
    "static-write": "checked by M4-T6",
    "shared-vs-copied": "checked by M4-T6",
}


def judged_detail(c):
    """The check as its detail is judged: a pending check's pinned text (PENDING_DETAIL) says why it is pending and counts as no detail;
    any other detail stays and is judged."""
    if c.get("status") == "pending" and "detail" in c and c["detail"] == PENDING_DETAIL.get(c.get("kind")):
        return {k: v for k, v in c.items() if k != "detail"}
    return c


def check_file(root, rel, data, by_id, class_order, src, text, listing_fx, static_of):
    """The problems of one result (already parsed) against the header, the manifest and the harness's entries; class_order is the
    harness's list of ids in class-file order (empty without a listing: the order is not judged then)."""
    problems = []
    compiler, stem = rel.split("/", 1)
    stem = stem[: -len(".evidence.json")]
    if data.get("schema") != "achates-evidence/0.1":
        problems.append("schema %r" % data.get("schema"))
    if data.get("compiler") != compiler:
        problems.append("compiler %r under %s/" % (data.get("compiler"), compiler))
    key = src[len("tests/fixtures/"):]
    if data.get("fixture") != key:
        problems.append("fixture %r for the source %s" % (data.get("fixture"), key))
    judged, err = judged_of(src, text, list(by_id))
    if err:
        return problems + [err]
    want_ids = [j[0] for j in judged]
    got_ids = [m.get("id") for m in data.get("methods", [])]
    if sorted(got_ids) != sorted(want_ids):
        problems.append("the methods %s are not the ids the header judges %s" % (sorted(set(got_ids) - set(want_ids)), sorted(set(want_ids) - set(got_ids))))
    elif class_order:
        # the order of the parts, then the class file's (the harness's entries are in it; the manifest's order is the document's, which
        # for kotlinc is not the class file's)
        rank = {mid: (k, class_order.index(mid) if mid in class_order else -1) for mid, _, k in judged}
        if got_ids != sorted(got_ids, key=lambda m: rank[m]):
            problems.append("the methods are not in the order of the parts and of the class file: %s" % got_ids)
    part_of = {j[0]: j[1] for j in judged}
    for m in data.get("methods", []):
        mid = m.get("id")
        entry = by_id.get(mid)
        p = part_of.get(mid)
        if entry is None or p is None:
            continue
        status = "ACCEPTED" if entry["status"] == "ACCEPTED" else "REJECTED" if entry["status"] == "REJECTED" else "NONE"
        if m.get("manifest") != status:
            problems.append("%s: manifest %r, the golden says %s" % (mid, m.get("manifest"), entry["status"]))
        reasons = [r["code"] + (":" + r["detail"] if r.get("detail") else "") for r in entry.get("reasons", [])]
        if m.get("reasons") != reasons:
            problems.append("%s: reasons %s, the golden has %s" % (mid, m.get("reasons"), reasons))
        if m.get("verdict") != p.get("verdict"):
            problems.append("%s: verdict %r, the header's part (line %d) says %s" % (mid, m.get("verdict"), p["line"], p.get("verdict")))
        for c in headers.compare(p, entry):
            problems.append("%s: the header contradicts the manifest: %s" % (mid, c))
        kinds = [c.get("kind") for c in m.get("evidence", [])]
        declared = sorted(k.strip() for k in p.get("evidence", "").split(",") if k.strip())
        if kinds != declared:
            problems.append("%s: evidence kinds %s, the part declares %s" % (mid, kinds, declared))
        if declared not in derived_kinds(p):
            problems.append("%s: the part's kinds %s are not what 6.1 derives from its codes %s" % (mid, declared, " or ".join(map(str, derived_kinds(p)))))
        # each check with a pending check's pinned text taken out (judged_detail): what is left of a detail is judged below
        for c in map(judged_detail, m.get("evidence", [])):
            kind, st = c.get("kind"), c.get("status")
            if st != "pass":
                problems.append("%s: %s has status %r in a committed result (12.1: every kind passes or fails, none is pending)" % (mid, kind, st))
            if kind in ("diff+monitor", "none") and "detail" in c:
                problems.append("%s: %s carries a detail (%r): nothing of the run may be in the file" % (mid, kind, c["detail"]))
            if kind == "monitor" and st == "pass" and not c.get("detail", "").startswith("witness "):
                problems.append("%s: a passing monitor check without its witness in the detail: %r" % (mid, c.get("detail")))
            if kind == "static-read" and st == "pass" and not STATIC_READ_PASS.match(c.get("detail", "")):
                problems.append("%s: a passing static-read check without the read SR1 took in the detail: %r" % (mid, c.get("detail")))
            if st == "pending" and "detail" in c and kind not in ("diff+monitor", "none"):
                problems.append("%s: %s is pending with the detail %r: a pending check says only why (%r), nothing of the run"
                                % (mid, kind, c["detail"], PENDING_DETAIL.get(kind)))
    if listing_fx is not None:
        if not listing_fx["active"]:
            problems.append("the harness lists the fixture as not active, but it has a result")
        if not listing_fx["built"].get(compiler):
            problems.append("the harness has not built the fixture under %s, but it has a result there" % compiler)
        theirs = []
        for p in listing_fx["parts"]:
            if p["active"]:
                theirs += [e["id"] for e in p["entries"].get(compiler, [])]
        if sorted(theirs) != sorted(want_ids):
            problems.append("the ids judged here %s are not the harness's %s" % (sorted(set(want_ids) - set(theirs)), sorted(set(theirs) - set(want_ids))))
    return problems


def plants(data):
    """Eight copies of a real result, each with one change; (name, copy)."""
    out = []
    m0 = data["methods"][0]

    def copy():
        return json.loads(json.dumps(data))

    d = copy(); d["methods"][0]["evidence"][0]["status"] = "fail"; out.append(("a check flipped to fail", d))
    d = copy(); del d["methods"][0]; out.append(("a method dropped", d))
    d = copy(); d["methods"][0]["reasons"] = (m0["reasons"] + ["FLOAT:dadd"]) if m0["reasons"] else ["FLOAT"]; out.append(("a reason changed", d))
    d = copy(); d["methods"][0]["manifest"] = "REJECTED" if m0["manifest"] == "ACCEPTED" else "ACCEPTED"; out.append(("the manifest status flipped", d))
    d = copy(); d["methods"][0]["evidence"][0]["kind"] = "none" if m0["evidence"][0]["kind"] != "none" else "diff+monitor"; out.append(("a kind swapped", d))
    d = copy(); d["methods"][0]["verdict"] = "REJECT" if m0["verdict"] == "ACCEPT" else "ACCEPT"; out.append(("the verdict flipped", d))
    d = copy(); d["methods"][0]["evidence"][0]["detail"] = "1200 rows"; out.append(("a row count added to a check", d))
    d = copy(); d["methods"][0]["evidence"][0]["status"] = "pending"; out.append(("a check set to pending", d))
    return out


# The derivation of 6.2 on literal parts: (verdict, reason, the sets of kinds). The fourth and fifth are the step-2 headers of
# UnsupClassLiteral and kotlin UnsupTryCatch; the sixth is 6.2's own example. The last five are M5-T1d-d3's choice rule: MUTABLE_STATIC
# alone, beside a `none` code, beside STATIC_ARRAY_WRITE (static-write, or static-read and static-write), beside IDENTITY; and
# STATIC_ARRAY_WRITE alone, which has no choice.
DERIVATIONS = [
    ("ACCEPT", "", [["diff+monitor"]]),
    ("REJECT", "FLOAT:dadd", [["none"]]),
    ("REJECT", "EXCEPTION_HANDLER, UNKNOWN_EXTERNAL:java/lang/Object.hashCode()I", [["none"]]),
    ("REJECT", "UNSUPPORTED_INSN:ldc, IDENTITY", [["shared-vs-copied"]]),
    ("REJECT", "EXCEPTION_HANDLER, IDENTITY", [["shared-vs-copied"]]),
    ("REJECT", "MUTABLE_STATIC, ALIAS_STORE", [["monitor", "static-write"], ["monitor", "static-read"]]),
    ("REJECT", "UNKNOWN_EXTERNAL, ALIAS_RETURN, FLOAT, IDENTITY", [["monitor", "shared-vs-copied"]]),
    ("REJECT", "NOT_A_CODE", [["?"]]),
    ("REJECT", "FLOAT, NOT_A_CODE", [["?"]]),
    ("REJECT", "MUTABLE_STATIC", [["static-write"], ["static-read"]]),
    ("REJECT", "MUTABLE_STATIC, UNKNOWN_EXTERNAL:review/A.f()V", [["static-write"], ["static-read"]]),
    ("REJECT", "STATIC_ARRAY_WRITE, MUTABLE_STATIC", [["static-write"], ["static-read", "static-write"]]),
    ("REJECT", "MUTABLE_STATIC, IDENTITY", [["shared-vs-copied", "static-write"], ["shared-vs-copied", "static-read"]]),
    ("REJECT", "STATIC_ARRAY_WRITE", [["static-write"]]),
]


def with_evidence(text, part, value):
    """The source with the `evidence` line that the part reads (its own, else the file's, before the first `method`) set to value."""
    lines = text.split("\n")
    end = 1
    while end < len(lines) and lines[end].startswith("//"):
        end += 1
    methods = [i for i in range(1, end) if lines[i].startswith("// method:")]
    start = part["line"]   # 1-based line of the part's start: its `method` line, or 1 for the file
    own_end = min([i for i in methods if i >= start] + [end])
    first_method = methods[0] if methods else end
    for lo, hi in ((start, own_end), (1, first_method)):
        for i in range(lo, hi):
            if lines[i].startswith("// evidence:"):
                lines[i] = "// evidence: " + value
                return "\n".join(lines)
    return None


def reading_plants(first, mixed):
    """The plants of the two rules read again for M4: (name, reported?, what was reported). Each plant is judged against its control
    (the same file and method without the change): it is reported when a problem that the control lacks carries the expected words.
    first is the first result (a static method's check is made into the shapes of M4); mixed is (the file's arguments, a method id, its
    part) for a judged part whose codes mix `none` with another kind, or None."""
    out = []

    def judge(name, args, mid, want, control, planted):
        cargs, pargs = list(args), list(args)
        for a, (i, v) in ((cargs, control), (pargs, planted)):
            for k, x in zip(i, v):
                a[k] = x
        before = set(check_file(*cargs))
        new = [q for q in check_file(*pargs) if q not in before and q.startswith(mid + ": ") and want in q]
        out.append((name, bool(new), new[0] if new else "nothing new with %r" % want))

    if mixed is None:
        out.append(("a part that mixes none with another kind", False, "no result has one (UnsupClassLiteral's headers have since step 2)"))
    else:
        args, mid, part = mixed
        root, rel, data, by_id, class_order, src, text, fx, static_of = args
        kinds = sorted({k.strip() for k in part.get("evidence", "").split(",") if k.strip()} - {"none"})   # the header's, not this reading's
        # a kind the part does not have (M4-T2a step-5 fourth sweep: on the activation the first mixed part is OwnMutableStaticCounter's,
        # whose kind is static-write already, so adding static-write changed nothing and the plant could not be reported)
        more = next(k for k in ("static-write", "shared-vs-copied", "monitor") if k not in kinds)
        for name, declared in (("none declared beside %s" % ",".join(kinds), ["none"] + kinds), ("none alone declared", ["none"]),
                               ("%s declared beside %s" % (more, ",".join(kinds)), sorted(set(kinds) | {more}))):
            d = json.loads(json.dumps(data))
            for m in d["methods"]:
                if m["id"] == mid:
                    m["evidence"] = [{"kind": k, "status": "pass" if k == "none" else "pending"} for k in sorted(declared)]
            t = with_evidence(text, part, ", ".join(declared))
            if t is None:
                out.append((name, False, "no evidence line for the part of %s" % mid)); continue
            judge("%s in %s (%s)" % (name, rel, mid), args, mid, "are not what 6.1 derives", ((), ()), ((2, 6), (d, t)))

    args = first
    root, rel, data, by_id, class_order, src, text, fx, static_of = args
    mid = data["methods"][0]["id"]
    inst = dict(static_of); inst[mid] = False
    stat = dict(static_of); stat[mid] = True

    def shaped(check):
        d = json.loads(json.dumps(data)); d["methods"][0]["evidence"][0] = check; return d

    dm, sw = PENDING_DETAIL["diff+monitor"], PENDING_DETAIL["shared-vs-copied"]
    pend_inst = shaped({"kind": "diff+monitor", "status": "pending", "detail": dm})
    for name, want, control, planted in (
        ("a row count after the pinned text of an instance method's pending differential", "carries a detail",
         (pend_inst, inst), (shaped({"kind": "diff+monitor", "status": "pending", "detail": dm + ", 1200 rows"}), inst)),
        ("the pinned text on a passing differential", "carries a detail",
         (shaped({"kind": "diff+monitor", "status": "pass"}), stat), (shaped({"kind": "diff+monitor", "status": "pass", "detail": dm}), stat)),
        ("a static method's pending differential with the pinned text", "pending",
         (shaped({"kind": "diff+monitor", "status": "pass"}), stat), (pend_inst, stat)),
        ("a seed after the pinned text of a pending shared-vs-copied", "is pending with the detail",
         (shaped({"kind": "shared-vs-copied", "status": "pending", "detail": sw}), stat),
         (shaped({"kind": "shared-vs-copied", "status": "pending", "detail": sw + " (seed 20260930)"}), stat)),
        ("the differential's pinned text on a pending shared-vs-copied", "is pending with the detail",
         (shaped({"kind": "shared-vs-copied", "status": "pending", "detail": sw}), stat),
         (shaped({"kind": "shared-vs-copied", "status": "pending", "detail": dm}), stat)),
        ("a passing static-read without the read SR1 took", "without the read SR1 took",
         (shaped({"kind": "static-read", "status": "pass", "detail": "SR1 (b): getstatic @14 a/B.c:I; writer a/B#set()V putstatic @1 a/B.c:I; SR2: no putstatic"}), stat),
         (shaped({"kind": "static-read", "status": "pass", "detail": "SR2: no putstatic"}), stat))):
        judge("%s in %s (%s)" % (name, rel, mid), args, mid, want, ((2, 8), control), ((2, 8), planted))
    return out


def is_document(f):
    """docs/fixture-format.md section 15 (M6-G4), read from the listing: a document fixture is an `.ir` whose one unit kind is
    `document`; no other extension takes `document` and `.ir` takes nothing else (sections 1 and 5)."""
    return f["extension"] == "ir" or "document" in f["compilers"]


def document_rows(fixtures, files):
    """(count, problems) for the document fixtures of a listing against the result files present (paths under the evidence dir).
    Section 14 and 12.1 (M6-G4): a document fixture runs no evidence kind and has no result file; a file at its result path,
    document/<stem>.evidence.json, is stale. Its listing names `.ir`, `compilers` [document] and is built under `document` alone."""
    count, problems = 0, []
    for f in fixtures:
        if not is_document(f):
            continue
        key = f["key"]
        if f["extension"] != "ir" or f["compilers"] != ["document"] or set(f["built"]) - {"document"} \
                or not key.startswith("java/document/") or not key.endswith(".ir"):
            problems.append("the listing gives %s extension %s, compilers %s, built %s: section 15 has only java/document/<Name>.ir under document"
                            % (key, f["extension"], f["compilers"], sorted(f["built"])))
            continue
        if not f["active"] or not f["built"].get("document"):
            problems.append("the document fixture %s is not active and built under document" % key)
            continue
        count += 1
        rel = "document/%s.evidence.json" % key[: -len(".ir")]
        if rel in files:
            problems.append("a result file %s for the document fixture %s (section 15: none; a file at its path is stale)" % (rel, key))
    return count, problems


def main():
    args = sys.argv[1:]
    if len(args) < 3:
        print("usage: results.py <root> <evidence dir> <manifest dir> [--list F] [--min-files N] [--min-methods N] [--min-documents N] [--plant]",
              file=sys.stderr)
        sys.exit(2)
    root, edir, mdir = args[0], args[1], args[2]
    listing, min_files, min_methods, min_documents, plant = None, 0, 0, 0, False
    i = 3
    while i < len(args):
        if args[i] == "--list":
            listing = json.load(open(args[i + 1], encoding="utf-8")); i += 2
        elif args[i] == "--min-files":
            min_files = int(args[i + 1]); i += 2
        elif args[i] == "--min-methods":
            min_methods = int(args[i + 1]); i += 2
        elif args[i] == "--min-documents":
            min_documents = int(args[i + 1]); i += 2
        elif args[i] == "--plant":
            plant = True; i += 1
        else:
            print("results.py: unknown argument %s" % args[i], file=sys.stderr); sys.exit(2)
    by_key = {}
    stops = set()   # M6-G3: the stop fixtures, by the listing's `stop` field alone (docs/fixture-format.md 14; SF1's one answer)
    if listing:
        for f in listing["fixtures"]:
            by_key[f["key"]] = f
            if any("stop" in p for p in f["parts"]):
                stops.add(f["key"])
    files = []
    for dp, _, fs in os.walk(edir):
        for f in fs:
            if f.endswith(".evidence.json"):
                files.append(os.path.relpath(os.path.join(dp, f), edir))
    fails = methods = 0
    kinds = {}
    statuses = {}
    seen_pairs = set()
    first_data = None
    mixed = None   # the first judged part whose codes mix `none` with another kind (reading_plants)
    for rel in sorted(files):
        compiler, stem = rel.split("/", 1)
        stem = stem[: -len(".evidence.json")]
        if compiler == "document" or os.path.isfile(os.path.join(root, "tests/fixtures/%s.ir" % stem)):
            # section 15 (M6-G4): a document fixture has no result file, whatever the listing says (document_rows below reads it too)
            fails += 1; print("FAIL %s: a result file for a document fixture (fixture-format.md section 15: none; a file at its path is stale)" % rel); continue
        srcs = [p for p in ("tests/fixtures/%s.%s" % (stem, e) for e in ("java", "kt", "asm")) if os.path.isfile(os.path.join(root, p))]
        if len(srcs) != 1:
            fails += 1; print("FAIL %s: %d fixture sources for the result (wanted one)" % (rel, len(srcs))); continue
        src = srcs[0]
        if src[len("tests/fixtures/"):] in stops:   # SF6: a stop fixture has no evidence result; a file at its path is stale
            fails += 1; print("FAIL %s: a result for the stop fixture %s: stale (a stop fixture has no evidence result)" % (rel, src)); continue
        mpath = os.path.join(mdir, compiler, stem + ".manifest.json")
        if not os.path.isfile(mpath):
            fails += 1; print("FAIL %s: no manifest golden %s/%s.manifest.json" % (rel, compiler, stem)); continue
        try:
            data = json.load(open(os.path.join(edir, rel), encoding="utf-8"))
        except ValueError as e:
            fails += 1; print("FAIL %s: not JSON: %s" % (rel, e)); continue
        manifest = json.load(open(mpath, encoding="utf-8"))
        by_id = {e["id"]: e for e in manifest["methods"]}
        text = open(os.path.join(root, src), encoding="utf-8").read()
        key = src[len("tests/fixtures/"):]
        fx = by_key.get(key) if listing else None
        static_of = {}
        class_order = []
        if fx:
            for p in fx["parts"]:
                for e in p["entries"].get(compiler, []):
                    static_of[e["id"]] = e["static"]
                    class_order.append(e["id"])
        if listing and fx is None:
            fails += 1; print("FAIL %s: the harness does not list the fixture" % rel); continue
        problems = check_file(root, rel, data, by_id, class_order, src, text, fx, static_of)
        for m in data.get("methods", []):
            methods += 1
            for c in m.get("evidence", []):
                kinds[c.get("kind")] = kinds.get(c.get("kind"), 0) + 1
                statuses[c.get("status")] = statuses.get(c.get("status"), 0) + 1
        seen_pairs.add((key, compiler))
        if first_data is None and data.get("methods"):
            first_data = (rel, data, by_id, class_order, src, text, fx, static_of)
        if plant and mixed is None:
            for mid, p, _ in judged_of(src, text, list(by_id))[0] or []:
                codes = {TABLE.get(w.strip().partition(":")[0], "?") for w in p.get("reason", "").split(",") if w.strip()}
                if "none" in codes and len(codes) > 1 and any(m.get("id") == mid for m in data.get("methods", [])):
                    mixed = ((root, rel, data, by_id, class_order, src, text, fx, static_of), mid, p)
                    break
        if problems:
            fails += 1
            print("FAIL %s: %s" % (rel, problems[0]))
            for q in problems[1:6]:
                print("     " + q)
    missing = stop_pairs = 0
    documents, doc_line = 0, None
    if listing:
        for f in listing["fixtures"]:
            if not f["active"] or is_document(f):   # a document fixture: document_rows
                continue
            if f["key"] in stops:   # SF6: no result wanted (a file there is failed above)
                stop_pairs += sum(1 for built in f["built"].values() if built)
                continue
            for c, built in f["built"].items():
                if built and (f["key"], c) not in seen_pairs:
                    missing += 1
                    print("FAIL no result for the active, built fixture %s under %s" % (f["key"], c))
        fails += missing
        documents, problems = document_rows(listing["fixtures"], set(files))
        for p in problems:
            fails += 1; print("FAIL " + p)
        doc_line = "document fixtures: %d listed (extension ir, compilers document), active and built, %d with a result file or another listing" % (documents, len(problems))
        if plant:
            # the rule's power: a result file planted at the first document fixture's path, and its listing under a compiler
            docs = [f for f in listing["fixtures"] if is_document(f) and f["active"]]
            seen = 0
            if docs:
                d = docs[0]
                at = "document/%s.evidence.json" % d["key"][: -len(".ir")]
                as_javac = dict(d, compilers=["javac"], built={"javac": True})
                for name, fixtures, present, want in (("a result file at %s" % at, [d], {at}, "a result file"),
                                                      ("%s listed under javac" % d["key"], [as_javac], set(), "section 15 has only")):
                    got = document_rows(fixtures, present)[1]
                    if got and want in got[0]:
                        seen += 1; print("ok   planted '%s': reported (%s)" % (name, got[0][:120]))
                    else:
                        fails += 1; print("FAIL planted '%s': not reported (%s)" % (name, got))
            doc_line += "; %d of 2 plants reported" % seen
            if seen != 2:
                fails += 1
    planted = 0
    if plant and first_data:
        rel, data, by_id, class_order, src, text, fx, static_of = first_data
        for name, d in plants(data):
            got = check_file(root, rel, d, by_id, class_order, src, text, fx, static_of)
            if got:
                planted += 1; print("ok   planted '%s' in %s: reported (%s)" % (name, rel, got[0][:100]))
            else:
                fails += 1; print("FAIL planted '%s' in %s: not reported" % (name, rel))
    if plant:
        derived = 0
        for verdict, reason, want in DERIVATIONS:
            got = derived_kinds({"verdict": verdict, "reason": reason})
            if got == want:
                derived += 1
            else:
                fails += 1; print("FAIL 6.2 derives %s from %s %r, this reading %s" % (want, verdict, reason, got))
        read = reading_plants((root,) + first_data, mixed) if first_data else [("a first result", False, "none to plant in")]
        for name, reported, what in read:
            if reported:
                print("ok   planted '%s': reported (%s)" % (name, what[:140]))
            else:
                fails += 1; print("FAIL planted '%s': not reported (%s)" % (name, what))
        print("readings for M4's forms: %d of %d derivations as 6.2 has them, %d of %d plants reported"
              % (derived, len(DERIVATIONS), sum(1 for r in read if r[1]), len(read)))
        if len(read) != 9:
            fails += 1; print("FAIL %d plants of M4's forms and M5-T1d-d3's detail, wanted 9" % len(read))
    if doc_line:
        print(doc_line)
    print("results: %d files, %d methods, kinds %s, statuses %s, %d (fixture, compiler) pairs without a result, %d stop pair(s) with none wanted, %d plants reported, %d failures"
          % (len(files), methods, json.dumps(kinds, sort_keys=True), json.dumps(statuses, sort_keys=True), missing, stop_pairs, planted, fails))
    if len(files) < min_files:
        fails += 1; print("FAIL fewer than %d result files" % min_files)
    if methods < min_methods:
        fails += 1; print("FAIL fewer than %d methods" % min_methods)
    if documents < min_documents:
        fails += 1; print("FAIL fewer than %d document fixtures in the listing" % min_documents)
    sys.exit(1 if fails else 0)


if __name__ == "__main__":
    main()
