#!/usr/bin/env python3
"""Reproduce the M6-T4a path/header inventory; no product or fixture writes."""
from pathlib import Path
import json
import base64
import re
import subprocess
import sys

PATTERNS = {
    "hierarchy/nest": r"\bsealed\b|\bpermits\b|PermittedSubclasses|PERMITTEDSUBCLASSES|visitPermittedSubclass|NestHost|NestMembers|visitNest|ACC_ABSTRACT",
    "test/cast": r"\binstanceof\b|\bcheckcast\b|\bINSTANCEOF\b|\bCHECKCAST\b|\b(?:is|as)\s+[A-Z_]|\bas\?\s+|\(\s*[A-Z][A-Za-z0-9_.$]*(?:\[\])*\s*\)",
    "dispatch": r"\b(?:UNRESOLVED_DISPATCH|invokeinterface|INVOKEINTERFACE|INVOKEVIRTUAL)\b|dispatch.{0,8}cha|rule:dispatch",
    "library/default arm": r"NoWhenBranchMatchedException|KotlinNothingValueException|UninitializedPropertyAccessException|KotlinNullPointerException|ReadAfterEOFException|typeSwitch|\bwhen\s*\(",
    "exception-record regression": r"ExnShapes|ThrowAppExn",
}
# Enumerate every tracked repository file. Explicit paths plus --text ensure
# that no suffix, ignore rule or binary-file heuristic filters the search.
tracked = sorted(p for p in subprocess.check_output(
    ["git", "ls-files", "-z"], text=True
).split("\0") if p)
population = [p for p in tracked if p.startswith(("tests/fixtures/", "conformance/"))]
written = [p for p in population if not p.startswith("tests/fixtures/expected/")]
written_set = set(written)
hits = {}
raw = []
for category, pattern in PATTERNS.items():
    # Bound argv length only; every tracked file is searched in every category.
    for start in range(0, len(tracked), 200):
        result = subprocess.run(
            ["rg", "--text", "--json", "-n", "--", pattern, *tracked[start:start + 200]],
            capture_output=True, text=True,
        )
        if result.returncode not in (0, 1):
            raise RuntimeError(result.stderr)
        for line in result.stdout.split("\n"):
            if not line:
                continue
            obj = json.loads(line)
            if obj["type"] == "match":
                data = obj["data"]
                path = data["path"]["text"]
                number = data["line_number"]
                line_text = data["lines"].get("text")
                if line_text is None:
                    line_text = base64.b64decode(data["lines"]["bytes"]).decode("utf-8", errors="replace")
                if path in written_set:
                    hits.setdefault(path, {}).setdefault(category, []).append(number)
                raw.append(f'{category}\t{path}:{number}\t{line_text.rstrip()}')

# The structured golden reading is separate from the unfiltered search above.
goldens = sorted(
    p for p in population
    if p.startswith("tests/fixtures/expected/ir/") and p.endswith(".ir.json")
)
by_stem = {}
for path in written:
    if path.startswith("tests/fixtures/"):
        key = str(Path(path).relative_to("tests/fixtures").with_suffix(""))
        by_stem.setdefault(key, []).append(path)

unmapped = []
for path in goldens:
    content = Path(path).read_text()
    if re.search(
        r'"dispatch"\s*:\s*"cha"|"detail"\s*:\s*"(?:instanceof|checkcast)"|"class"\s*:\s*"kotlin\.',
        content,
    ):
        key = str(Path(path).relative_to("tests/fixtures/expected/ir"))
        key = key.split("/", 1)[1].removesuffix(".ir.json")
        matches = by_stem.get(key, [])
        if not matches:
            unmapped.append(path)
        for source in matches:
            hits.setdefault(source, {})["emitted form"] = [1]
            raw.append(f"emitted form\t{source}\t{path}")
for path in sorted(
    p for p in tracked
    if p.startswith("tests/fixtures/review/M6-T4a/") and "/expected/" not in p
):
    hits.setdefault(path, {})["approved set"] = [1]

selectors = 0
rows = []
for path, categories in sorted(hits.items()):
    methods = re.findall(
        r"^\s*(?://|#|;)\s*method:\s*(.+?)\s*$", Path(path).read_text(errors="replace"), re.M
    )
    selectors += len(methods)
    parts = (
        "; ".join("`" + m.replace("|", "&#124;") + "`" for m in methods)
        if methods else "whole-file/probe (no `method:` selector)"
    )
    why = "; ".join(
        category + ": " + ",".join(map(str, numbers))
        for category, numbers in sorted(categories.items())
    )
    rows.append(f"| `{path}` | {parts} | {why} |")

if sys.argv[1:] == ["--hits"]:
    print("\n".join(sorted(raw)))
    sys.exit(0)
if sys.argv[1:]:
    raise SystemExit("usage: m6-t4a-inventory.py [--hits]")

# The prose is retained in the note; the population, counts and rows come only
# from the searches above. Keeping prose here would duplicate that note.
note = Path("docs/notes/m6-t4a-fixtures.md").read_text()
header = note.split("| Written file | Header selectors to reread |", 1)[0]
header = re.sub(r"\*\*\d+ tracked repository files\*\*",
                f"**{len(tracked)} tracked repository files**", header)
header = re.sub(r"\*\*\d+ fixture/conformance files\*\*",
                f"**{len(population)} fixture/conformance files**", header)
header = re.sub(r"\*\*\d+ tracked IR goldens\*\*",
                f"**{len(goldens)} tracked IR goldens**", header)
header = re.sub(r"\*\*\d+ paths and \d+ explicit `method:` selector occurrences\*\*",
                f"**{len(rows)} paths and {selectors} explicit `method:` selector occurrences**", header)
tail = note.split("## Expected-form paths without an exact source stem\n\n", 1)[1]
tail = tail.split("\n\nThe reviewer set", 1)[1]
unmapped_text = ("\n".join("- `" + p + "`" for p in unmapped)
                 if unmapped else "None. Every selected emitted-form path mapped to a written source.")
print(header + "| Written file | Header selectors to reread | Search category and source lines |\n"
      + "|---|---|---|\n" + "\n".join(rows)
      + "\n## Expected-form paths without an exact source stem\n\n"
      + unmapped_text + "\n\nThe reviewer set" + tail, end="")
