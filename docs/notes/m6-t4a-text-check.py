#!/usr/bin/env python3
# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)
"""Check textual fidelity and executable patch syntax, not product behavior."""
from copy import deepcopy
from pathlib import Path
import json
import re
import subprocess
import textwrap

spec = Path("docs/ir-spec.md").read_text()
plan = Path("plan/M6-tasks.md").read_text()
base = subprocess.check_output(
    ["git", "show", "1ac0f4e6:docs/ir-spec.md"], text=True
)
count = 0


def check(condition, message):
    global count
    if not condition:
        raise AssertionError(message)
    count += 1


def section(document, heading):
    return document.split(heading + "\n", 1)[1].split("\n## ", 1)[0]


for heading in (
    "## 10. Validator rules", "## 10a. Validator rules of M2",
    "## 10b. Validator rules of M3", "## 10c. Validator rules of M4",
    "## 10d. Validator rules for M5 JDK calls",
):
    check(section(spec, heading) == section(base, heading), heading + " changed")
old_marker = r"<!-- example(?:-m3|-m4)?: valid/([a-z0-9-]+) -->\n```json\n(.*?)\n```\n"
check(re.findall(old_marker, spec, re.S) == re.findall(old_marker, base, re.S),
      "an existing executable example changed")

rule = "the marked records are exactly the nodes of the closed trees of the document."
check(spec.count(rule) == 1, "record rule is not stated exactly once")
keys = ("candidate", "tree", "(c)", "(d)", "(e)", "closed, root, node, variant")
for key in keys:
    def right(document):
        matches = [line for line in document.splitlines()
                   if line.startswith("| " + key + " |") or line.lstrip().startswith("| " + key + " |")]
        check(len(matches) == 1, "ambiguous canonical table row " + key)
        return matches[0].split(" | ")[-1].removesuffix(" |")
    check(right(spec) == right(plan), "right column drift: " + key)

for number in range(1, 7):
    approved = re.search(r"\*\*V" + str(number) + r"\.\*\* (.+)", plan).group(1)
    line = next(line for line in spec.splitlines()
                if line.startswith("| `V-SEAL-" + str(number) + "` (V"))
    check(line.split(" | ")[1] == approved, "V" + str(number) + " not word for word")
for number in range(1, 13):
    prefix = "| D" + str(number) + " |"
    approved = next(line.strip() for line in plan.splitlines() if line.strip().startswith(prefix))
    actual = next(line for line in spec.splitlines() if line.startswith(prefix))
    check(actual == approved, "D" + str(number) + " table drift")

examples = dict(re.findall(
    r"<!-- example-m6: valid/([a-z0-9-]+) -->\n```json\n(.*?)\n```", spec, re.S
))
check(set(examples) == {"m6-tree", "m6-unmarked-cycle"}, "new example set")
examples = {key: json.loads(value) for key, value in examples.items()}
patches = re.findall(
    r"`(m6-[a-z-]+): (set|delete|insert) (/[^ `]*)(?: ([^`]*))?`",
    section(spec, "## 10f. Validator rules for closed class trees (M6)"),
)
for example, operation, pointer, payload in patches:
    document = deepcopy(examples[example])
    tokens = [token.replace("~1", "/").replace("~0", "~")
              for token in pointer.split("/")[1:]]
    parent = document
    for token in tokens[:-1]:
        parent = parent[int(token)] if isinstance(parent, list) else parent[token]
    key = int(tokens[-1]) if isinstance(parent, list) else tokens[-1]
    if operation == "set":
        parent[key] = json.loads(payload)
    elif operation == "delete":
        del parent[key]
    else:
        check(isinstance(parent, list), "insert target not an array")
        parent.insert(key, json.loads(payload))
    check(document != examples[example], "no-op patch")

# Compile exactly the four displayed Lean snippets, wrapped as functions.
# The equalities below check null/tag behavior, distinct empty variants and
# the round trip, rather than just whether the syntax parses.
names = Path("docs/naming.md").read_text().split(
    "### Closed class trees (M6, KS2 and KS3)\n", 1
)[1].split("### The entry and the registry", 1)[0]
blocks = re.findall(r"```lean\n(.*?)\n```", names, re.S)
check(len(blocks) == 4, "representation snippets")
out = "import AchatesExec\n\n" + blocks[0] + "\n\n"
for signature, block, result in (
    ("def injectA (a : Option r.A.«#T») : Option r.S.«#T» :=", blocks[1], "s"),
    ("def testA (s : Option r.S.«#T») : JInt :=", blocks[2], None),
    ("def projectA (s : Option r.S.«#T») : Option r.A.«#T» :=", blocks[3], "x"),
):
    out += signature + "\n" + textwrap.indent(block, "  ") + "\n"
    if result:
        out += "  " + result + "\n"
    out += "\n"
out += '''example (a : Option r.A.«#T») : projectA (injectA a) = a := by
  cases a <;> rfl
example : testA none = 0#32 := rfl
example : testA (some (r.S.«#T».«#v0» {})) = 1#32 := rfl
example : testA (some (r.S.«#T».«#v1» {})) = 0#32 := rfl
example : projectA (some (r.S.«#T».«#v1» {})) = none := rfl
example : r.S.«#T».«#v0» {} ≠ r.S.«#T».«#v1» {} := by
  intro h
  cases h
example : (JExn.sub "kotlin.NoWhenBranchMatchedException" JExn.runtimeException).cls =
    "kotlin.NoWhenBranchMatchedException" := rfl
'''
destination = Path("build/m6-t4a-text/Representation.lean")
destination.parent.mkdir(parents=True, exist_ok=True)
destination.write_text(out)
check(subprocess.run(
    ["lake", "env", "lean", "../" + str(destination)], cwd="lean"
).returncode == 0, "representation Lean check")
print(f"PASS {count} text checks; {len(patches)} executable M6 patches; 7 Lean equalities")
