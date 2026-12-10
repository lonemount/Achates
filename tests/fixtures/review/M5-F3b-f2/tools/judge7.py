"""The judge of review/M5-F3b-f2 (a helper program, no marker), not product code.

    python3 judge7.py paths <catalog.toml> <Plant7 paths output>
        Reads the catalog by its own reading of the schema (an entry is a [[mutant]] block; `id`, `kind` and `component` are
        `key = "value"` lines) and checks that --one-per-path takes, in catalog order, the first entry of every (kind, component)
        pair the catalog has, and nothing else.
    python3 judge7.py standin <expected/standin.tsv> <stdout> <stderr> <exit> <want exit> [<id>...]
        Checks a --check-planting run on the stand-in checkout: one stdout line per entry run, in catalog order, with the status the
        table gives and a cause that matches its pattern; one stderr line naming each entry's planting path, (kind, component), before
        it runs; the exit code. With ids, exactly those entries run (the --one-per-path run).
Prints ok/FAIL lines; exits 1 when one fails.
"""
import re
import sys

fails = 0
# The planting step a line names, by the entry's kind (the plan's amendment names `apply/compile/dump` for a java-patch).
STEPS = {"java-patch": "apply/compile/dump", "ir-rewrite": "rewrite/diff:smoke", "lean-rewrite": "rewrite/diff:smoke",
         "replace-def": "apply/build/suite:smoke"}


def check(what, ok, detail=""):
    global fails
    print(("ok   " if ok else "FAIL ") + what + ("" if ok or not detail else ": " + detail))
    if not ok:
        fails += 1


def catalog(path):
    entries, cur = [], None
    for line in open(path, encoding="utf-8").read().split("\n"):
        if line == "[[mutant]]":
            cur = {}
            entries.append(cur)
            continue
        m = re.match(r'^(id|kind|component) = "(.*)"\s*$', line)
        if cur is not None and m:
            cur[m.group(1)] = m.group(2)
    return entries


def paths(cat, out):
    entries = catalog(cat)
    want, seen = [], set()
    for e in entries:
        key = (e["kind"], e["component"])
        if key not in seen:
            seen.add(key)
            want.append("%s %s %s" % (e["kind"], e["component"], e["id"]))
    got = [l for l in open(out, encoding="utf-8").read().split("\n") if l]
    check("--one-per-path takes the first entry of each of the catalog's %d (kind, component) pairs, in catalog order (%d entries)"
          % (len(want), len(entries)), got == want, "got %s, want %s" % (got, want))
    print("\n".join("     " + w for w in want))


def standin(table, out, err, code, want_code, ids):
    rows = {}
    order = []
    for line in open(table, encoding="utf-8"):
        if line.startswith("#") or not line.strip():
            continue
        cols = line.rstrip("\n").split("\t")
        id, kind, component, status, cause = cols[:5]
        rows[id] = (kind, component, status, cause, cols[5] if len(cols) > 5 else "-")
        order.append(id)
    run = ids if ids else order
    lines = [l for l in open(out, encoding="utf-8").read().split("\n") if l.startswith("planting ")]
    named = [l for l in open(err, encoding="utf-8").read().split("\n") if l.startswith("planting ")]
    check("exit %s (want %s)" % (code, want_code), code == want_code)
    got_ids = [l.split()[1] for l in lines]
    check("the entries run are %s" % ("the --one-per-path selection" if ids else "every entry, in catalog order"), got_ids == run, "got %s" % got_ids)
    check("each entry's planting path is named before it runs", named == ["planting %s (%s, %s)" % (i, rows[i][0], rows[i][1]) for i in run], "got %s" % named)
    for l in lines:
        # F2 (decision "M5-F3b-f2, F1", item 4): the id, the planting step, the verdict's status and the evidence, on every line
        m = re.match(r"^planting (\S+)\s+(FAILED|ok|not applicable): step=(\S+) status=([a-z ]+): (.*) \(\d+\.\d s\)$", l)
        if not m:
            check("a well-formed line (id, step, status, evidence): " + l, False)
            continue
        id, status, step, verdict, detail = m.groups()
        if id not in rows:
            check("a known entry: " + l, False)
            continue
        kind, want_status, cause, want_verdict = rows[id][0], rows[id][2], rows[id][3], rows[id][4]
        steps = STEPS[kind]
        verdicts = {"ok": ("caught", "survived"), "not applicable": ("not applicable",)}.get(status)
        verdict_ok = verdict in verdicts if verdicts else verdict not in ("caught", "survived", "not applicable") and (want_verdict == "-" or verdict == want_verdict)
        ok = status == want_status and step == steps and verdict_ok and (cause == "-" or re.search(cause, detail) is not None)
        check("%s: %s, step %s%s%s" % (id, want_status, steps, "" if want_verdict == "-" else ", status " + want_verdict,
                                       "" if cause == "-" else ", the cause names /" + cause + "/"), ok,
              "got: %s: step=%s status=%s: %s" % (status, step, verdict, detail))


if sys.argv[1] == "paths":
    paths(sys.argv[2], sys.argv[3])
else:
    standin(sys.argv[2], sys.argv[3], sys.argv[4], int(sys.argv[5]), int(sys.argv[6]), sys.argv[7:])
sys.exit(1 if fails else 0)
