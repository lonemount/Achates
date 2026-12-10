#!/usr/bin/env python3
"""The verdict of one run of the validation check on a witness, and the judge of a planted check's verdicts (review/C2-T2c).

  verdicts.py line <witness> <exit> <stdout file> <stderr file>     print `<witness> TAB <exit> TAB <what>`
  verdicts.py judge <expected/verdicts.tsv> <who> <got.tsv>         exit 0 when <who>'s lines are the expected ones

<what> is read from the check's own lines (lean/AchatesProof/TvCheck: `refused<TAB>method<TAB>rule<TAB>detail` on standard error, the
summary `tv-check: <n> accepted, <v> validated, <u> uncovered` last on standard output):
  - a refusal: the rule of the first `refused` line, and what the detail names where the rule alone does not say which check spoke:
    `statement.term [<i>, ...]` (the arguments of the built `Sem.tv` term that differ: 2 the id, 3 the interpretation, 4 the function,
    5 `writes`, 6 the words), `kernel <declaration>`, `axioms.standard <axiom>` (the digits of a certificate axiom `ax_<n>_<m>` as
    `*`), `ir.term <constant>`;
  - no refusal: the summary line.
The exit is kept beside it, so a refusal that ends with exit 0 reads `0 TAB <rule>` and an exit 1 without a refusal line is named.

expected/verdicts.tsv: `control TAB <witness> TAB <exit> TAB <what>` for the unplanted check on every witness, and
`<id> TAB <witness> TAB <exit> TAB <what>` only where the check planted with the entry's patch must not answer as the control does.
The judge asks, for <who> (`control` or an entry's id), every witness of the control's list exactly once in <got.tsv>, each with the
line the file gives for <who>, else the control's: a planted check that answers otherwise on any witness fails, whichever way.
"""
import re
import sys


def what(out, err, code):
    refused = [x.split("\t") for x in err.split("\n") if x.startswith("refused\t")]
    if refused:
        row = refused[0]
        rule, detail = (row[2] if len(row) > 2 else "?"), (row[3] if len(row) > 3 else "")
        if rule == "statement.term":
            m = re.search(r"\(arguments (\[[0-9, ]*\])\)", detail)
            return rule + " " + (m.group(1) if m else "?")
        if rule == "kernel":
            return rule + " " + detail.split(":")[0]
        if rule == "axioms.standard":
            return rule + " " + re.sub(r"ax_\d+_\d+$", "ax_*", detail.rsplit(" ", 1)[-1])
        if rule == "ir.term":
            return rule + " " + detail.split(" ")[0]
        return rule
    lines = [x for x in out.split("\n") if x.strip()]
    if code != "0":
        return f"(exit {code} and no refusal line: {(lines or ['no output'])[-1][:80]})"
    return lines[-1] if lines else "(no output)"


def table(path):
    rows = {}
    for line in open(path, encoding="utf-8"):
        line = line.rstrip("\n")
        if line and not line.startswith("#"):
            cells = line.split("\t")
            if len(cells) != 4:
                sys.exit(f"verdicts.py: {path}: not four cells: {line[:120]}")
            if (cells[0], cells[1]) in rows:
                sys.exit(f"verdicts.py: {path}: {cells[0]} {cells[1]} twice")
            rows[(cells[0], cells[1])] = (cells[2], cells[3])
    return rows


def judge(expected, who, got):
    exp = table(expected)
    control = [w for (k, w) in exp if k == "control"]
    for (k, w) in exp:
        if w not in control:
            sys.exit(f"verdicts.py: {expected}: {k} names the witness {w}, which the control does not")
    seen, fails = {}, 0
    for line in open(got, encoding="utf-8"):
        cells = line.rstrip("\n").split("\t")
        if len(cells) == 3 and cells[0] not in seen:
            seen[cells[0]] = (cells[1], cells[2])
        else:
            print(f"FAIL {who}: a line that is no witness's verdict, or a second one: {line.strip()[:160]}")
            fails += 1
    moved = 0
    for w in control:
        want = exp.get((who, w), exp[("control", w)])
        if (who, w) in exp and who != "control":
            moved += 1
        have = seen.get(w)
        if have != want:
            print(f"FAIL {who}: {w}: expected `{want[0]} {want[1]}`, the check gives `{' '.join(have) if have else 'no verdict'}`"
                  + ("" if who == "control" or (who, w) in exp else " (the control's verdict: the plant must not move it)"))
            fails += 1
    for w in seen:
        if w not in control:
            print(f"FAIL {who}: a verdict of {w}, which is no witness of the control's list")
            fails += 1
    if not fails:
        print(f"ok   {who}: {len(control)} witnesses" + ("" if who == "control" else f", {moved} moved by the plant as its entry's bug says, {len(control) - moved} as the control"))
    return 1 if fails else 0


if __name__ == "__main__":
    if sys.argv[1] == "line":
        name, code, out, err = sys.argv[2:6]
        print(f"{name}\t{code}\t{what(open(out, encoding='utf-8', errors='replace').read(), open(err, encoding='utf-8', errors='replace').read(), code)}")
    elif sys.argv[1] == "judge":
        sys.exit(judge(*sys.argv[2:5]))
    else:
        sys.exit(2)
