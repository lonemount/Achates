#!/usr/bin/env python3
"""judge.py <work dir of the probe driver> <probes5's directory> <expected/repair.tsv> [--write]

M12-S4 review (not product code). Reads the probes' table (review/M5-F3a's tools/probes5.py: one row per change of a variant
against the control) of three variants of `ir-reader-switch-key-sign-dropped` on tools/S4Switch.java:

  ir-reader-switch-key-sign-dropped   the entry's patch, mutation/patches/<id>.patch;
  less-reader                         that patch less its part of IrReader.java (absent when the patch has no other part);
  repair                              repair/ir-reader-switch-key-sign-dropped.patch, the reviewer's proposal.

The entry (mutation/catalog.toml): "When the reader reads the `keys` of a case of a `switch`, it drops a leading `-` from each
key string before it converts it, so the key `-3` is read as 3; the keys of a switch with no negative key are read as before";
`caught_by`: "the model takes the wrong arm for a negative selector". Decision "M5-F3b-guards", item 3: a planted component's
own exception is no catch because "the runner cannot tell the bug's effect from a patch that does more than its bug", and a
reason-coded failure is one because "there the component decides, with a reason the texts define". So, of the entry's patch
and of the proposal alike:

  A  no row is an error and no row is the planted validator's: the plant refuses no document that the texts accept
     (S4Switch's five methods are valid Java; the control lifts, validates, reads and emits them);
  B  the model of `one` and of `wide` changes (a `lean` row of Funs.lean for each): the dropped sign reaches a model;
  C  `min` and `pos` have no row (-2147483648 keeps its bits; no negative key);
  D  the patch less its reader's part changes nothing: every row of `less-reader` is a fault (what the patch does beside the
     entry's bug).
The proposal's rows are pinned (expected/repair.tsv); --write writes them. Exit 0 when nothing fails.
"""
import os
import sys

sys.dont_write_bytecode = True

ENTRY = "ir-reader-switch-key-sign-dropped"
fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def ok(msg):
    print("ok   " + msg)


def short(row):
    return "\t".join(x if len(x) <= 230 else x[:230] + "..." for x in row)


def judge(name, what, rows):
    """A, B and C on the rows of one variant"""
    bad = [r for r in rows if r[3].startswith("error:") or r[0] in ("validate", "error")]
    if bad:
        fail(f"{what}: {len(bad)} row(s) are a refusal of a document the control takes (A); first: {short(bad[0])}")
    else:
        ok(f"{what}: no row is an error or the planted validator's (A)")
    for m in ("one", "wide"):
        hit = [r for r in rows if r[0] == "lean" and r[2] == "Funs.lean:review.S4Switch." + m]
        if hit:
            ok(f"{what}: the model of S4Switch.{m} changes (B): {hit[0][3][:160]}")
        else:
            fail(f"{what}: the model of S4Switch.{m} does not change (B): the dropped sign reaches no model of it")
    still = [r for r in rows if any(("S4Switch." + m) in r[2] or ("S4Switch#" + m + "(") in r[2] for m in ("min", "pos"))]
    if still:
        fail(f"{what}: {len(still)} row(s) of S4Switch.min or S4Switch.pos (C); first: {short(still[0])}")
    else:
        ok(f"{what}: S4Switch.min and S4Switch.pos have no row (C)")


def main():
    work, tools, pinned = sys.argv[1:4]
    write = sys.argv[4:] == ["--write"]
    sys.path.insert(0, tools)
    import probes5
    table = [r for r in probes5.table(work) if r[1] != "control"]
    control = [r for r in probes5.table(work) if r[1] == "control" and r[0] in ("error", "validate")]
    if control:
        fail(f"the control refuses the probes: {short(control[0])}")
    by = {}
    for r in table:
        by.setdefault(r[1], []).append(r)
    for v in (ENTRY, "repair"):
        if not os.path.isdir(os.path.join(work, v)):
            fail(f"the variant {v} was not planted")
    judge(ENTRY, "the entry's patch", by.get(ENTRY, []))
    if os.path.isdir(os.path.join(work, "less-reader")):
        rest = by.get("less-reader", [])
        if rest:
            fail(f"the entry's patch less its reader's part still changes {len(rest)} row(s) (D): the patch does more than the "
                 f"entry's bug; first: {short(rest[0])}")
            same = sorted(r[0:1] + r[2:] for r in rest) == sorted(r[0:1] + r[2:] for r in by.get(ENTRY, []) if r[0] != "reread-rest")
            if same:
                print("     (they are the rows of the whole patch, one for one: on these probes the reader's part decides nothing "
                      "that the pipeline shows)")
        else:
            ok("the entry's patch less its reader's part changes nothing (D)")
    else:
        ok("the entry's patch changes IrReader.java alone (D)")
    judge("repair", "the proposal (repair/)", by.get("repair", []))
    got = "".join("\t".join(r) + "\n" for r in sorted(by.get("repair", [])))
    if write:
        open(pinned, "w", encoding="utf-8").write(got)
        print("wrote " + pinned)
    elif got != open(pinned, encoding="utf-8").read():
        fail("the proposal's rows are not expected/repair.tsv")
    else:
        ok(f"the proposal's {len(by.get('repair', []))} rows are expected/repair.tsv")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
