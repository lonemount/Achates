#!/usr/bin/env python3
"""A scratch root for review/M6-G4-r's check 3: M6-G3's stop kind meeting a document fixture (docs/fixture-format.md sections 3, 14
and 15; the M6-G4 note's section 11: the two kinds share no header field).

    probes.py lint <repo root> <scratch root>     four `.ir` files under java/document: three that put M6-G3's `stop` or `entry` on a
                                                  document and must be refused at their line, and a control that lints
    probes.py normalize < output                  the error lines, sorted, as `<file>:<line>: <rule>`
"""
import json
import os
import re
import shutil
import sys


def scratch(repo, root):
    os.makedirs(os.path.join(root, "lean"), exist_ok=True)
    shutil.copy(os.path.join(repo, "versions.toml"), os.path.join(root, "versions.toml"))
    shutil.copy(os.path.join(repo, "lean", "lean-toolchain"), os.path.join(root, "lean", "lean-toolchain"))
    with open(os.path.join(root, "STATUS.md"), "w") as f:
        f.write("# STATUS\n\n**Milestone:** M6\n")


def document(cls):
    m = {"id": "%s#f()I" % cls, "compiler": "javac", "params": [], "ret": {"type": "I", "nullable": False, "unsigned": False},
         "locals": [{"name": "t", "type": "I"}],
         "body": [{"k": "assign", "local": "t", "value": {"k": "const", "type": "I", "value": "1"}, "line": 1},
                  {"k": "return", "line": 2, "value": {"k": "load", "place": {"k": "local", "name": "t"}}}]}
    return json.dumps({"schema": "achates-ir/0.1", "methods": [m]}, indent=1) + "\n"


def write(root, name, extra, parts):
    head = "// achates-fixture\n// source: ir-document\n// feature: %s\n// compilers: document\n// milestone: M6\n" % name
    p = os.path.join(root, "tests", "fixtures", "java", "document", name + ".ir")
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8", newline="") as f:
        f.write(head + extra + parts + document("document." + name))


def lint(repo, root):
    scratch(repo, root)
    part = "// method: f\n// verdict: ACCEPT\n"
    write(root, "Ok", "", part)                                                              # control: lints
    write(root, "StopDoc", "// stop: document.StopDoc CF1\n// entry: document.StopDoc#f()I\n", "")  # line 6: stop-extension
    write(root, "StopParts", "// stop: document.StopParts CF2\n// entry: document.StopParts#f()I\n", part)  # 6, and 8: stop-method
    write(root, "EntryDoc", "// entry: document.EntryDoc#f()I\n", part)                     # line 6: entry-without-stop


def normalize():
    out = set()
    for line in sys.stdin:
        m = re.match(r"^(\S+?):(\d+): ([a-z][a-z-]*): ", line)
        if m:
            out.add("%s:%s: %s" % (m.group(1), m.group(2), m.group(3)))
    for line in sorted(out):
        print(line)


if __name__ == "__main__":
    if sys.argv[1] == "lint":
        lint(sys.argv[2], sys.argv[3])
    elif sys.argv[1] == "normalize":
        normalize()
    else:
        sys.exit("probes.py: lint <repo> <root> | normalize")
