#!/usr/bin/env python3
"""The twenty-ninth note's F40 sweep (architect, 2026-10-16): every pipe whose reader can exit before its input ends,
in the shell the gate, K and the acceptance run, with the pipefail state each runs under.

A reader that can exit before its input ends: grep with -q/--quiet/--silent, -m/--max-count, -l/-L/--files-with(out)-match(es);
head; sed with a q or Q command; awk with exit; a while/read loop (it may break); cmp/diff with -s/-q/--brief; true, false, ':'.
(GNU grep with its output to /dev/null drains its input: measured, not a member. grep -c, tail, sort, wc, cut, tr, tee, base64,
sha256sum and cat read to the end.)

Files: f2's (mutation/*.sh, the shell strings in mutation/*.java), and main's that the gate, K's listing or the acceptance run
(scripts/*.sh, bin/achates, Makefile, every tests/fixtures/review/*/run.sh and every *.sh beneath tests/fixtures/review/*/
other than M5-mutdeep-f2's, which the gate does not run). Prints one TSV row per member:
  file  line  reader  pipefail  function  text
pipefail: 'set' when the file sets pipefail before the line, sources scripts/gate.sh, or is sourced by it (SOURCED); 'no' otherwise.
  python3 docs/notes/m5-mutdeep-f2-n29/f40-scan.py            (from the checkout)
"""
import glob, os, re, sys

READER = re.compile(r"""^\s*(?:!\s*)?(?:\S*/)?(?:
    (?P<grep>grep|egrep|fgrep)\b(?P<gargs>[^|;&)]*)
  | (?P<head>head)\b
  | (?P<sed>sed)\b(?P<sargs>[^|;&)]*)
  | (?P<awk>awk)\b(?P<aargs>.*)
  | (?P<loop>while\b|read\b)
  | (?P<cmp>cmp|diff)\b(?P<cargs>[^|;&)]*)
  | (?P<noread>true|false|:)(?:\s|$|;|\))
)""", re.X)


def early(segment):
    m = READER.match(segment)
    if not m:
        return None
    if m.group("grep"):
        a = m.group("gargs")
        if re.search(r"(^|\s)-[A-Za-z]*[qlLm]|--quiet|--silent|--max-count|--files-with", a):
            return "grep " + " ".join(re.findall(r"(?:^|\s)(-[A-Za-z]*[qlLm][A-Za-z0-9]*|--\S+)", a)).strip()
        return None
    if m.group("head"):
        return "head"
    if m.group("sed"):
        a = m.group("sargs")
        if re.search(r"(^|[;{}'\"\s0-9/$])[qQ](\s|;|'|\"|}|$|[0-9])", a):
            return "sed q"
        return None
    if m.group("awk"):
        return "awk exit" if re.search(r"\bexit\b", m.group("aargs")) else None
    if m.group("loop"):
        return "while/read"
    if m.group("cmp"):
        a = m.group("cargs")
        if m.group(0).lstrip().split()[0].endswith("cmp") or re.search(r"(^|\s)-[A-Za-z]*[qs]|--brief|--quiet", a):
            return m.group(0).lstrip().split()[0].split("/")[-1] + " (stops at a difference)"
        return None
    if m.group("noread"):
        return "no read"
    return None


def pipes(text):
    """Split a logical line at single '|' outside quotes, $(..) depth kept, '||' and '|&' kept apart."""
    out, cur, q, i = [], "", None, 0
    while i < len(text):
        c = text[i]
        if q:
            cur += c
            if c == "\\" and q == '"' and i + 1 < len(text):
                cur += text[i + 1]; i += 2; continue
            if c == q:
                q = None
        elif c in "'\"":
            q = c; cur += c
        elif c == "#" and (not cur or cur[-1] in " \t;"):
            break
        elif c == "|" and text[i:i + 2] == "||":
            cur += "||"; i += 2; continue
        elif c == "|":
            out.append(cur); cur = ""
            if text[i:i + 2] == "|&":
                i += 1
        else:
            cur += c
        i += 1
    out.append(cur)
    return out


def logical_lines(path):
    lines = open(path, encoding="utf-8", errors="replace").read().split("\n")
    i = 0
    while i < len(lines):
        start, text = i + 1, lines[i]
        while (text.rstrip().endswith("\\") or text.rstrip().endswith("|") and not text.rstrip().endswith("||")) and i + 1 < len(lines):
            text = text.rstrip().rstrip("\\") + " " + lines[i + 1].strip(); i += 1
        yield start, text
        i += 1


def scan(path, inherited=False):
    rows, pf, func = [], inherited, ""
    for n, text in logical_lines(path):
        s = text.strip()
        if re.search(r"(^|[;&|]\s*)set -[a-z]*o pipefail\b", s):
            pf = True
        if re.match(r"^(\.|source)\s+\S*scripts/gate\.sh", s):
            pf = True
        if re.search(r"\bset \+o pipefail\b|\bset \+[a-z]*o pipefail\b", s):
            pf = False
        m = re.match(r"^([A-Za-z_][A-Za-z0-9_]*)\s*\(\)\s*\{", s)
        if m:
            func = m.group(1)
        if s.startswith("#"):
            continue
        segs = pipes(text)
        for seg in segs[1:]:
            r = early(seg)
            if r:
                rows.append((path, n, r, "set" if pf else "no", func, s[:200]))
    return rows


# Sourced by scripts/gate.sh after its `set -uo pipefail` (:31; :37, :57, :61, :63, review-reads.sh:277, :2433, :2435), so by
# mutation/gate-listing.sh too: they run under the gate's pipefail.
SOURCED = {"scripts/gate-budget.sh", "scripts/gradle-env.sh", "scripts/memo.sh", "scripts/review-reads.sh", "scripts/review-loaded.sh",
           "scripts/gate-budget-test.sh", "scripts/gate-table-test.sh"}


def main():
    files = sorted(glob.glob("mutation/*.sh")) + ["bin/achates", "Makefile"] + sorted(glob.glob("scripts/*.sh"))
    for d in sorted(glob.glob("tests/fixtures/review/*/")):
        if d.rstrip("/").endswith("M5-mutdeep-f2"):
            continue
        files += sorted(p for p in glob.glob(d + "**/*.sh", recursive=True))
    for f in files:
        if os.path.isfile(f):
            for row in scan(f, f in SOURCED):
                print("\t".join(str(x) for x in row))
    # the shell strings f2's Java starts
    for f in sorted(glob.glob("mutation/*.java")):
        for n, line in enumerate(open(f, encoding="utf-8"), 1):
            for lit in re.findall(r'"((?:[^"\\]|\\.)*)"', line):
                if "|" in lit.replace("||", "") and re.search(r'"(?:/usr/bin/|/bin/)?(?:ba)?sh"\s*,\s*"-c"', line):
                    for seg in pipes(lit)[1:]:
                        r = early(seg)
                        if r:
                            print("\t".join([f, str(n), r, "java-string", "", lit[:200]]))


main()
