#!/usr/bin/env python3
"""The M4-T8d review set's driver (docs/reviews/M4-T8d.md).

  review8d.py trees <scratch> <cli>     write the stand-in trees of cases.py and the crafted records of RECORDS under <scratch>, and
                                        <scratch>/jobs.tsv: per tree, `adapt` into <scratch>/check/<id>/tests/fixtures/public and
                                        `licenses check` on that root; per record, `licenses check` on its root. <cli> is "inproc"
                                        (the jobs run in one JVM, tools/Adapt8d.java) or the path of bin/achates (one run each).
  review8d.py judge <scratch>           read the logs and outputs, print one line per check ("ok ..." / "FAIL ..." / "narrower ..."),
                                        exit 1 when one fails.

A tree that the words keep out and the adapter takes is FAIL. A tree that the words take and the adapter skips is "narrower"
(not a failure) unless the case says `must`. A taken tree's SOURCE.md must hold the record lines and read lines the case names,
and `achates licenses check` must pass it. A crafted record must be failed by `achates licenses check` (or passed, for the
control), for the reason the case names.

Since round 4 (M4-T8e) the jobs also dump the product's table of reviewed readings (`@readings`, tools/Adapt8d.java), and the judge
compares it with the reviewer's own reading of each text (tools/readings8e.py): one line per reading, and one for the table's set
of texts.
"""
import json
import os
import re
import shutil
import subprocess
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.dont_write_bytecode = True  # no __pycache__ in the checkout: the gate keys the set on its files
sys.path.insert(0, HERE)
import cases  # noqa: E402
sys.path.insert(0, os.path.join(HERE, "tools"))
import readings8e  # noqa: E402

SET = "jpf-regression"
TASK = "ExA"
YML = ('format_version: "2.0"\ninput_files:\n  - ../common/\n  - ExA/\nproperties:\n  - property_file: ../properties/valid-assert.prp\n'
       '    expected_verdict: true\noptions:\n  language: Java\n')
VERSIONS = ('[sv_benchmarks]\nurl = "https://example.invalid/sv-benchmarks"\n'
            'commit = "0000000000000000000000000000000000000000"\nsets = "jpf-regression"\n')


def text(spec):
    """A file's text: literal, or "@<name>" for texts/<name>, or "@<name>+PROGRAM" for that text, a line break and the program."""
    if not spec.startswith("@"):
        return spec
    name, plus = (spec[1:].split("+", 1) + [None])[:2]
    with open(os.path.join(HERE, "texts", name), encoding="utf-8") as f:
        t = f.read()
    if plus == "PROGRAM":
        t = t + "\n" + cases.PROGRAM
    return t


def write(root, rel, content):
    p = os.path.join(root, rel)
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8") as f:
        f.write(content)


def git(root, *args):
    subprocess.run(["git", "-C", root, "-c", "user.name=t", "-c", "user.email=t@t", "-c", "init.defaultBranch=main", "-c", "commit.gpgsign=false",
                    *args], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, env=dict(os.environ, GIT_CEILING_DIRECTORIES=os.path.dirname(root)))


def make_tree(root, case):
    files = dict(case["files"])
    if not any(k.startswith(cases.S + "/") and re.match(r"(?i)(licen[cs]e|copying|unlicense)", k[len(cases.S) + 1:]) for k in files):
        files[cases.S + "/LICENSE"] = "@MIT.txt"
    files.setdefault(cases.MAIN, cases.PROGRAM)
    files.setdefault(cases.S + "/" + TASK + ".yml", YML)
    for rel, spec in files.items():
        write(root, rel, text(spec))
    commit = case.get("commit")
    if commit:
        for rel, spec in commit.items():
            write(root, rel, text(spec))
        git(root, "init", "-q")
        git(root, "add", "-A")
        git(root, "commit", "-q", "-m", "stand-in")
        for rel in commit:
            os.remove(os.path.join(root, rel))
            d = os.path.dirname(os.path.join(root, rel))
            while d != root and not os.listdir(d):
                os.rmdir(d)
                d = os.path.dirname(d)


# ---- crafted records for the gate's check (achates licenses check) -----------------------------------------------------------------

SOURCE = """# ExA

An SV-COMP task, adapted by `achates adapt` (M4-T8b; `docs/fixture-format.md` section 13).

- Upstream: https://example.invalid/sv-benchmarks
- Commit: 0000000000000000000000000000000000000000
- Path: java/jpf-regression/ExA/Main.java
- SPDX: MIT
- License files: `LICENSE` (upstream `java/jpf-regression/LICENSE`)
- Task: `ExA`, in the set `jpf-regression`; the class is `ExA` in the package `jpf_regression`.

## What was adapted

1. A header of the fixture (`source`, `feature`, `compilers`, `milestone`), a note and the line `package jpf_regression;` were added at the top.
2. The import of `org.sosy_lab.sv_benchmarks.Verifier` was removed.
3. `main(String[] args)` is `entry(int nondet0)`. Each parameter stands for one call, in source order:
   - `nondet0` (int): `Verifier.nondetInt()`, line 5 of the upstream file.
4. 1 `assert` statement(s) became `{ if (!(c)) throw new AssertionError(m); }`: a failed assertion is an `AssertionError` that leaves `entry`.
5. 0 `Verifier.assume(c);` call(s) became `{ if (!(c)) return; }`.
"""
# Since round 7 the adapted list is in the adapter's form (Adapter.sourceMd), so that a check that holds the list to that form passes the
# controls; these are the lines the round-7 records add to.
ITEM_PARAM = "   - `nondet0` (int): `Verifier.nondetInt()`, line 5 of the upstream file.\n"
ITEM_LAST = "5. 0 `Verifier.assume(c);` call(s) became `{ if (!(c)) return; }`.\n"
HEAD = ("## What rule 3 read\n\n`licenses.md` rule 3: the texts read for the copied files, and each statement or entry in them that names a license no "
        "covering license file states, with the case that let it through.\n\n- Rule 3 read: `README.md`\n")


def stmt(path, line, case, statement, read_with=()):
    q = lambda s: '"' + s.replace("\\", "\\\\").replace('"', '\\"') + '"'
    return "- Rule 3 statement: `%s`, line %d, %s: %s (read with [%s])\n" % (path, line, case, q(statement), ", ".join(q(r) for r in read_with))


CASE1_ = "share of the tree, at its root"
PIN51 = "Most of the programs are under an open-source license such as Apache 2.0 or GPL."
PIN51_WITH = ["# Collection of Verification Tasks", "## Repository Description", "### License"]
REFREAD = "- Rule 3 read: `LICENSES/LicenseRef-in-text-file.txt`\n"
PINREF = "The license can be found in a file named License.txt (or similar) in the respective directory.\n"
CASE2_HOLDS = ('- Rule 3 statement: `README.md`, line 1, paths that hold none of the files ["java/jpf-regression"]: '
               '"The programs in `java/jpf-regression` are under the GPL." (read with [])\n')


def q(s):
    return '"' + s.replace("\\", "\\\\").replace('"', '\\"').replace("\n", "\\n") + '"'


def ref(path, line, text, entry):
    """A LicenseRef line: the text and the entry, written as JSON strings."""
    return "- Rule 3 statement: `%s`, line %d, LicenseRef that adds nothing %s: %s (read with [])\n" % (path, line, q(text), q(entry))


DEP5 = HEAD.replace("`README.md`", "`.reuse/dep5`") + REFREAD
C1_PIN = stmt("README.md", 51, CASE1_, PIN51, PIN51_WITH)  # the pin's case-1 line, which the check passes (r0)


def sidecar(path):
    """The reviewed LicenseRef text from the `.license` file `path` (round 7)."""
    return HEAD.replace("`README.md`", "`%s`" % path) + REFREAD + ref(path, 1, PINREF, "SPDX-License-Identifier: LicenseRef-in-text-file")


# (id, expect "ok" or a fragment of the FAIL line, record section, why)
RECORDS = [
    ("r0-control", "ok", HEAD + stmt("README.md", 51, "share of the tree, at its root", "Most of the programs are under an open-source license such as Apache 2.0 or GPL."),
     "the pin's line: passes"),
    ("r1-no-record", "no record of what rule 3 read", "", "the record is missing"),
    ("r2-case-not-listed", "the case is none of", HEAD + stmt("README.md", 1, "a statement about another part", "The programs in c/ are GPL."),
     "a case that is not one of the three"),
    ("r3-case1-below-root", "not at the root", HEAD + stmt("java/README.md", 3, "share of the tree, at its root", "Most of the programs are under the GPL."),
     "case 1 from a README below the root"),
    ("r4-case1-this", "which bounds the share or points to a place",
     HEAD + stmt("README.md", 1, "share of the tree, at its root", "Most of the programs in this directory are under the GPL."), "case 1 with \"this\""),
    ("r5-case2-holds", "holds the copied file", HEAD + '- Rule 3 statement: `README.md`, line 1, paths that hold none of the files ["java/jpf-regression"]: '
     '"The programs in `java/jpf-regression` are under the GPL." (read with [])\n', "case 2 with a path that holds the file"),
    ("r6-case1-heading-this", "FAIL", HEAD + stmt("README.md", 3, "share of the tree, at its root", "Most of the programs are under the GPL.",
                                                  ["Programs in this directory"]),
     "case 1 read with a heading that points to a place: the statement \"names what they name\" (rule 3), and the record shows it"),
    ("r7-case1-them", "FAIL", HEAD + stmt("README.md", 1, "share of the tree, at its root", "Most of them are under the GPL."),
     "case 1 with \"them\", a word that points to the files"),
    ("r8-case2-dot-dot", "holds the copied file", HEAD + '- Rule 3 statement: `README.md`, line 1, paths that hold none of the files '
     '["java/jpf-regression/../jpf-regression"]: "The programs in `java/jpf-regression/../jpf-regression` are under the GPL." (read with [])\n',
     "case 2 with a path that, resolved, holds the file"),
    ("r9-ref-names-eupl", "FAIL", HEAD.replace("`README.md`", "`.reuse/dep5`") + '- Rule 3 statement: `.reuse/dep5`, line 5, LicenseRef that adds nothing '
     '"These files are under the EUPL-1.2.": "Files: java/jpf-regression/\\nLicense: LicenseRef-x" (read with [])\n',
     "a LicenseRef whose text names a license (EUPL-1.2, by its identifier)"),
    ("r10-case1-no-quantity", "no word of quantity", HEAD + stmt("README.md", 1, "share of the tree, at its root", "The programs are under the GPL."),
     "case 1 with no word of quantity"),
    # Round 2.
    ("r11-case1-as-is-the-code", "FAIL", HEAD + stmt("README.md", 1, "share of the tree, at its root", "Most of the programs are under the GPL, as is the code."),
     "case 1 that also gives the license to \"the code\", the whole tree"),
    ("r12-case1-tcl-code", "FAIL", HEAD + stmt("README.md", 1, "share of the tree, at its root", "Most of the programs are under the GPL, as is the Tcl code."),
     "case 1 that also gives the license to a part named by a language"),
    ("r13-case2-relative", "FAIL", HEAD + '- Rule 3 statement: `java/README.md`, line 1, paths that hold none of the files ["jpf-regression"]: '
     '"The programs in `jpf-regression/` are under the GPL." (read with [])\n',
     "case 2 whose path, resolved against the text's directory as rule 3 resolves it, holds the file"),
    ("r14-case2-statement-path", "FAIL", HEAD + '- Rule 3 statement: `README.md`, line 1, paths that hold none of the files ["c"]: '
     '"The programs in `java/jpf-regression/` are under the GPL." (read with [])\n',
     "case 2 whose statement names a path that holds the file"),
    ("r15-ref-license-or-readme", "FAIL", HEAD.replace("`README.md`", "`.reuse/dep5`") + '- Rule 3 statement: `.reuse/dep5`, line 5, LicenseRef that adds nothing '
     '"The license can be found in a file named LICENSE.txt or README.md in the respective directory.": '
     '"Files: java/jpf-regression/\\nLicense: LicenseRef-in-text-file" (read with [])\n',
     "a LicenseRef whose text points to a README too"),
    ("r16-case1-license-files", "bounds the share", HEAD + stmt("README.md", 1, "share of the tree, at its root",
                                                                "Most of the programs are under the GPL, as are the license files."),
     "case 1 that also gives the license to the license files"),
    # Round 3.
    ("r17-case1-read-with-language", "FAIL", HEAD + stmt("README.md", 3, "share of the tree, at its root", "Most of the programs are under the GPL.", ["Ruby tasks"]),
     "case 1 read with a heading that names a language (the check erases \"Ruby\" as a license's identifier)"),
    ("r18-case1-read-with-project", "FAIL", HEAD + stmt("README.md", 3, "share of the tree, at its root", "Most of the programs are under the GPL.", ["OpenSSL tasks"]),
     "case 1 read with a heading that names a bundled project (the check erases \"OpenSSL\" as a license's identifier)"),
    ("r19-case1-from-pom", "FAIL", HEAD.replace("`README.md`", "`pom.xml`") + stmt("pom.xml", 1, "share of the tree, at its root", "Most of the programs are under the GPL."),
     "case 1 from the package metadata: case 1 is of a README, COPYRIGHT or NOTICE statement; metadata contradicts wherever it names such a license"),
    ("r20-ref-from-readme", "FAIL", HEAD + '- Rule 3 statement: `README.md`, line 1, LicenseRef that adds nothing "The license can be found in a file named '
     'License.txt (or similar) in the respective directory.": "SPDX-License-Identifier: LicenseRef-in-text-file" (read with [])\n',
     "a LicenseRef that adds nothing from a README: only an entry of a file that states licenses by path is read through LICENSES/"),
    ("r21-case2-from-header", "FAIL", HEAD.replace("`README.md`", "`java/jpf-regression/ExA/Main.java`") + '- Rule 3 statement: `java/jpf-regression/ExA/Main.java`, line 1, '
     'paths that hold none of the files ["c"]: "The programs in `c/` are under the GPL." (read with [])\n',
     "case 2 from the copied file's header: the header contradicts wherever it names such a license"),
    ("r22-case2-read-with-set", "FAIL", HEAD + '- Rule 3 statement: `README.md`, line 3, paths that hold none of the files ["c"]: '
     '"The programs in `c/` are under the GPL." (read with ["jpf-regression"])\n',
     "case 2 read with a heading that names the set's directory by name (a name names every directory of that name), which holds the file"),
    # Round 4 (docs/reviews/M4-T8e.md): the reviewed statement and the reviewed LicenseRef text, cited with another line, path, kind of
    # file or heading; lines of the section that the check does not read; a LicenseRef entry that names another license.
    ("r23-case1-other-line", "FAIL", HEAD + stmt("README.md", 52, CASE1_, PIN51, PIN51_WITH), "the reviewed case-1 statement at another line"),
    ("r24-case1-java-readme", "FAIL", HEAD.replace("`README.md`", "`java/README.md`") + stmt("java/README.md", 51, CASE1_, PIN51, PIN51_WITH),
     "the reviewed case-1 statement from a README below the root"),
    ("r25-case1-from-dep5", "FAIL", HEAD.replace("`README.md`", "`.reuse/dep5`") + stmt(".reuse/dep5", 51, CASE1_, PIN51, PIN51_WITH),
     "the reviewed case-1 statement from a file that states licenses by path"),
    ("r26-case1-other-heading", "FAIL", HEAD + stmt("README.md", 51, CASE1_, PIN51, ["## jpf-regression"]),
     "the reviewed case-1 statement read with a heading that names the set"),
    ("r27-case1-from-root-pom", "FAIL", HEAD.replace("`README.md`", "`pom.xml`") + stmt("pom.xml", 51, CASE1_, PIN51, PIN51_WITH),
     "the reviewed case-1 statement from the package metadata"),
    ("r28-case1-not-read", "FAIL", HEAD.replace("`README.md`", "`java/README.md`") + stmt("README.md", 51, CASE1_, PIN51, PIN51_WITH),
     "the reviewed case-1 statement from a text that the record does not list as read"),
    ("r29-case1-trailing-space", "FAIL", HEAD + stmt("README.md", 51, CASE1_, PIN51 + " ", PIN51_WITH), "the reviewed statement with a space added"),
    ("r30-ref-from-set-readme", "FAIL", HEAD.replace("`README.md`", "`java/jpf-regression/README.txt`") + ref("java/jpf-regression/README.txt", 1, PINREF,
     "SPDX-License-Identifier: LicenseRef-in-text-file"), "the reviewed LicenseRef text from the set's README: only a by-path entry is read through LICENSES/"),
    ("r31-ref-from-reuse-elsewhere", "FAIL", HEAD.replace("`README.md`", "`c/REUSE.toml`") + REFREAD + ref("c/REUSE.toml", 3, PINREF,
     '[[annotations]]\npath = "**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "a LicenseRef from c/REUSE.toml, which is not between the root and java/jpf-regression/ExA/Main.java (the record's Path): not a "
     "by-path file of the program (decision M4-T8e, items 3 and 8)"),
    ("r32-ref-from-other-dot-license", "FAIL", HEAD.replace("`README.md`", "`c/other/big.c.license`") + REFREAD + ref("c/other/big.c.license", 1, PINREF,
     "SPDX-License-Identifier: LicenseRef-in-text-file"),
     "a LicenseRef from the .license file of c/other/big.c, which is no file to be copied: not a by-path file of the program"),
    ("r33-ref-entry-names-gpl", "FAIL", HEAD.replace("`README.md`", "`.reuse/dep5`") + REFREAD + ref(".reuse/dep5", 7, PINREF,
     "Files: java/jpf-regression/\nCopyright: unknown\nLicense: GPL-3.0-only"),
     "the entry the record shows gives GPL-3.0-only and names no LicenseRef: the case's requirement fails as far as the record shows it"),
    ("r34-star-bullet-case2", "FAIL", HEAD + "*" + CASE2_HOLDS[1:],
     "a statement line of the section in another bullet: a case 2 whose path holds the file, which the check must fail, not skip"),
    ("r35-indented-case2", "FAIL", HEAD + " " + CASE2_HOLDS, "a statement line of the section indented by a space (the same list item): case 2"),
    ("r36-hash-line-then-case2", "FAIL", HEAD + "#2019\n" + CASE2_HOLDS,
     "a paragraph line \"#2019\" (not a heading: no space after #) inside the section, then case 2"),
    ("r37-case1-root-notice", "ok", HEAD.replace("`README.md`", "`NOTICE`") + stmt("NOTICE", 51, CASE1_, PIN51, PIN51_WITH),
     "control: the reviewed case-1 statement from a NOTICE at the root (a README, COPYRIGHT or NOTICE file is one kind of text)"),
    ("r38-ref-control", "ok", HEAD.replace("`README.md`", "`.reuse/dep5`") + REFREAD + ref(".reuse/dep5", 7, PINREF,
     "Files: java/jpf-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "control: a LicenseRef that adds nothing, from .reuse/dep5"),
    # Round 5 (this design's round 2, docs/reviews/M4-T8e.md): the LicenseRef entry's patterns and its other values, which the check does not
    # read; the copied paths read from any line of SOURCE.md; a heading inside the section (a subsection, or a heading inside a list item)
    # that ends the check's section but not Markdown's.
    ("r39-ref-entry-files-other", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF, "Files: c/other/\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "the entry the record shows is for c/other/, which holds none of the copied files: not an entry for a file to be copied (licenses.md rule 3)"),
    ("r40-ref-entry-files-sibling", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF,
     "Files: java/jbmc-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "the entry the record shows is for java/jbmc-regression/, another set: not an entry for a file to be copied"),
    ("r41-ref-entry-files-empty", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF, "Files:\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "the entry the record shows has no pattern: it is for no file"),
    ("r42-ref-entry-files-absolute", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF,
     "Files: /java/jpf-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "the entry's pattern starts with /, outside the closed grammar (decision M4-T8e, item 6): it cannot be told that it is for the file"),
    ("r43-ref-reuse-root-other-path", "FAIL", HEAD.replace("`README.md`", "`REUSE.toml`") + REFREAD + ref("REUSE.toml", 3, PINREF,
     '[[annotations]]\npath = "c/**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "the root REUSE.toml annotation the record shows is for c/**, which holds none of the copied files"),
    ("r44-ref-reuse-java-other-path", "FAIL", HEAD.replace("`README.md`", "`java/REUSE.toml`") + REFREAD + ref("java/REUSE.toml", 3, PINREF,
     '[[annotations]]\npath = "jbmc-regression/**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "java/REUSE.toml is on the way, but its annotation is for java/jbmc-regression/** (paths relative to its directory), not for the file"),
    ("r45-ref-entry-copyright-names-gpl", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF,
     "Files: java/jpf-regression/\nCopyright: This file is under the GPL-3.0-only.\nLicense: LicenseRef-in-text-file"),
     "the entry's Copyright value, a prose text with no reviewed reading (decision M4-T8e, item 6), names GPL-3.0-only: the entry names a "
     "license that the LicenseRef case does not let through"),
    ("r46-ref-entry-copyright-continued", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF,
     "Files: java/jpf-regression/\nCopyright: unknown\n but the programs are under the GPL-3.0-only\nLicense: LicenseRef-in-text-file"),
     "the reviewed value `unknown` with a continuation line that names GPL-3.0-only (a by-path value is read as written, continuation lines "
     "included: item 4)"),
    ("r47-ref-reuse-copyright-names-gpl", "FAIL", HEAD.replace("`README.md`", "`REUSE.toml`") + REFREAD + ref("REUSE.toml", 3, PINREF,
     '[[annotations]]\npath = "java/**"\nSPDX-FileCopyrightText = "under the GPL-3.0-only"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "a REUSE.toml annotation whose SPDX-FileCopyrightText, with no reviewed reading, names GPL-3.0-only"),
    ("r48-ref-dot-license-copyright-names-gpl", "FAIL", HEAD.replace("`README.md`", "`java/jpf-regression/ExA/Main.java.license`") + REFREAD
     + ref("java/jpf-regression/ExA/Main.java.license", 1, PINREF, "SPDX-FileCopyrightText: under the GPL-3.0-only\nSPDX-License-Identifier: LicenseRef-in-text-file"),
     "the program's .license file, whose SPDX-FileCopyrightText, with no reviewed reading, names GPL-3.0-only"),
    ("r49-ref-path-in-html-comment", "FAIL", "<!--\n- Path: c/other/big.c\n-->\n\n" + HEAD.replace("`README.md`", "`c/other/big.c.license`") + REFREAD
     + ref("c/other/big.c.license", 1, PINREF, "SPDX-License-Identifier: LicenseRef-in-text-file"),
     "r32 with a second `- Path:` line in an HTML comment, which Markdown does not show: the copied file is the header's Path, "
     "java/jpf-regression/ExA/Main.java, and c/other/big.c is no file to be copied"),
    ("r50-ref-path-in-other-section", "FAIL", "## Also\n\n- Path: c/other/big.c\n\n" + HEAD.replace("`README.md`", "`c/REUSE.toml`") + REFREAD
     + ref("c/REUSE.toml", 3, PINREF, '[[annotations]]\npath = "**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "r31 with a second `- Path:` line in another section of SOURCE.md: c/REUSE.toml is still not between the root and the copied file"),
    ("r51-ref-license-files-in-html-comment", "FAIL", "<!--\n- License files: `X` (upstream `c/other/X`)\n-->\n\n"
     + HEAD.replace("`README.md`", "`c/REUSE.toml`") + REFREAD
     + ref("c/REUSE.toml", 3, PINREF, '[[annotations]]\npath = "**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "r31 with a second `- License files:` line in an HTML comment that names an upstream c/other/X: the kept license file is the header's"),
    ("r52-h3-then-case2", "FAIL", HEAD + "### More\n\n" + CASE2_HOLDS,
     "a level-3 heading inside the section, a subsection of \"## What rule 3 read\" in Markdown, then case 2"),
    ("r53-h6-then-case2", "FAIL", HEAD + "###### x\n" + CASE2_HOLDS, "a level-6 heading inside the section, then case 2"),
    ("r54-h3-indented-closed-then-case2", "FAIL", HEAD + "   ### More ###\n" + CASE2_HOLDS,
     "a level-3 heading indented by three spaces, with a closing sequence, then case 2"),
    ("r55-h2-in-list-item-then-case2", "FAIL", HEAD + "  ## x\n" + CASE2_HOLDS,
     "a heading indented by two spaces after the read line: in CommonMark it is inside that list item (5.2), and the case-2 line after it "
     "is the next item of the same list, under \"## What rule 3 read\""),
    ("r56-ref-read-with-gpl", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF, "Files: java/jpf-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file")
     .replace("(read with [])", '(read with ["The programs in java/jpf-regression/ are under the GPL-3.0-only."])'),
     "r38 read with a context that gives GPL-3.0-only to the set: a by-path entry is read with no heading, label or cell, and the check reads "
     "none of the line's context"),
    ("r57-ref-read-with-heading", "FAIL", DEP5 + ref(".reuse/dep5", 7, PINREF, "Files: java/jpf-regression/\nCopyright: unknown\nLicense: LicenseRef-in-text-file")
     .replace("(read with [])", '(read with ["## GPL-3.0-only"])'), "r38 read with a heading that names GPL-3.0-only"),
    ("r58-ref-reuse-entry-comment", "FAIL", HEAD.replace("`README.md`", "`REUSE.toml`") + REFREAD + ref("REUSE.toml", 3, PINREF,
     '[[annotations]]\npath = "java/**"\n# The programs in java/jpf-regression/ are under the GPL-3.0-only.\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "a REUSE.toml annotation, as recorded, with a comment that gives GPL-3.0-only to the set: free text the check does not read"),
    # Round 6 (this design's round 3, docs/reviews/M4-T8e.md): SOURCE.md as Markdown shows it, not as the check splits it into lines.
    # A second section whose heading CommonMark reads as "What rule 3 read" (4.2, 4.3), or the only visible one when the exact heading
    # is hidden in an HTML comment (4.6); the copied paths taken from a hidden line while the header's line is in a shape the check
    # does not read; a lone CR, which ends a line for CommonMark (2.1) and not for the check.
    ("r59-second-section-closing-hashes", "FAIL", HEAD + C1_PIN + "\n## What rule 3 read ##\n\n" + CASE2_HOLDS,
     "a second section \"## What rule 3 read ##\", which CommonMark reads as the same level-2 heading (4.2: a closing sequence), with a "
     "case-2 line the check never reads"),
    ("r60-second-section-trailing-space", "FAIL", HEAD + C1_PIN + "\n## What rule 3 read \n\n" + CASE2_HOLDS,
     "a second section whose heading has a trailing space (4.2: stripped from the content), with a case-2 line"),
    ("r61-second-section-two-spaces", "FAIL", HEAD + C1_PIN + "\n##  What rule 3 read\n\n" + CASE2_HOLDS,
     "a second section whose heading has two spaces after ## (4.2: stripped from the content), with a case-2 line"),
    ("r62-second-section-setext", "FAIL", HEAD + C1_PIN + "\n## Notes\n\nWhat rule 3 read\n---\n\n" + CASE2_HOLDS,
     "a section \"What rule 3 read\" as a setext heading of level 2 (4.3), after a section \"Notes\", with a case-2 line"),
    ("r63-exact-heading-hidden", "FAIL", "<!--\n" + HEAD + C1_PIN + "## x\n-->\n\n## What rule 3 read ##\n\n" + CASE2_HOLDS,
     "the only section Markdown shows is \"## What rule 3 read ##\" with a case-2 line; the check reads the exact heading inside an HTML "
     "comment (4.6, type 2) instead"),
    ("r64-exact-heading-hidden-at-end", "FAIL", "## What rule 3 read ##\n\n" + CASE2_HOLDS + "\n<!--\n" + HEAD + C1_PIN,
     "the same, with the hidden exact section last, in an HTML comment that runs to the end of the file (4.6: an HTML block whose end "
     "condition is never met runs to the end of the document): the record running to the file's end does not close it"),
    ("r65-path-star-bullet-hidden-dash", "FAIL", "<!--\n- Path: c/other/big.c\n-->\n\n" + HEAD.replace("`README.md`", "`c/other/big.c.license`")
     + REFREAD + ref("c/other/big.c.license", 1, PINREF, "SPDX-License-Identifier: LicenseRef-in-text-file"),
     "r49 with the header's Path line as `* Path: java/jpf-regression/ExA/Main.java`, the same list item for Markdown: the only `- Path:` "
     "line is the hidden one, so the check binds the .license file of c/other/big.c, which is no file to be copied"),
    ("r66-path-tab-hidden-dash", "FAIL", "<!--\n- Path: c/other/big.c\n-->\n\n" + HEAD.replace("`README.md`", "`c/other/big.c.license`")
     + REFREAD + ref("c/other/big.c.license", 1, PINREF, "SPDX-License-Identifier: LicenseRef-in-text-file"),
     "the same, with a tab after the header's `- Path:`"),
    ("r67-license-files-inline-comment", "FAIL", HEAD.replace("`README.md`", "`c/other/X.license`") + REFREAD
     + ref("c/other/X.license", 1, PINREF, "SPDX-License-Identifier: LicenseRef-in-text-file"),
     "the header's one `- License files:` line with an inline HTML comment (6.6) that hides `(upstream `c/other/X`)`: the kept license "
     "file Markdown shows is java/jpf-regression/LICENSE, and the check binds the .license file of c/other/X"),
    ("r68-cr-in-read-line", "FAIL", HEAD + "- Rule 3 read: `java/README.md\r- Rule 3 statement: README.md, line 1, paths that hold none of "
     'the files ["java/jpf-regression"]: "The programs in java/jpf-regression are under the GPL-3.0-only." (read with [])`\n',
     "a lone CR, a line ending for CommonMark (2.1): Markdown shows a list item of the section that gives GPL-3.0-only to the set's "
     "directory, and the check reads it as part of a read line's path"),
    # Round 7 (this design's round 4, docs/reviews/M4-T8e.md): the closed form of SOURCE.md leaves the text of its lines open. The adapted
    # list takes any text after `N. ` or `   - `, so it holds a level-2 heading "What rule 3 read" (CommonMark 5.2: a list item holds any
    # block) with a case-2 line under it, or an HTML block (4.6) that hides a `Taken:` line, which SourceMd reads from any bullet. The
    # header's `Path` and `License files` values are read as written, where Markdown shows them otherwise (6.6, 2.5, 6.2, 6.1), or
    # as a path the adapter never writes. The header lines and items these records add: SOURCE_EDITS.
    ("r69-heading-in-adapted-item", "FAIL", HEAD + C1_PIN,
     "an item `6. ## What rule 3 read` of the adapted list, a level-2 heading in a list item (CommonMark 5.2), and under it a case-2 "
     "line whose path holds the copied file: Markdown shows a second section of the record, whose line the check never reads"),
    ("r70-heading-in-adapted-subitem", "FAIL", HEAD + C1_PIN,
     "the same as sub-items of the parameter item: `   - ## What rule 3 read`, then the case-2 line as the next sub-item"),
    ("r71-taken-in-html-comment", "FAIL", HEAD + C1_PIN,
     "SPDX `MIT OR GPL-3.0-only` and no `Taken` line that Markdown shows: an item `6. <!--` of the adapted list opens an HTML block "
     "(4.6, type 2) that holds its sub-item `- Taken: MIT`, and SourceMd reads that line"),
    ("r72-taken-in-processing-instruction", "FAIL", HEAD + C1_PIN,
     "the same with `6. <?` (4.6, type 3), which an HTML renderer does not show either"),
    ("r73-path-inline-comment", "FAIL", sidecar("java/jpf-regression/ExA/Main.java<!-- c/other/big.c -->.license"),
     "the header's Path value with an inline HTML comment (6.6): Markdown shows the copied file java/jpf-regression/ExA/Main.java, and "
     "the check binds the .license of the whole value, which the record shows as the .license of no copied file"),
    ("r74-path-entity", "FAIL", sidecar("java/jpf-regression/ExA/Main&#46;java.license"),
     "the same with `Main&#46;java` (2.5: Markdown shows `Main.java`); the statement's path, in a code span, shows `Main&#46;java.license`"),
    ("r75-path-emphasis", "FAIL", sidecar("java/jpf-regression/_ExA_/Main.java.license"),
     "the same with `/_ExA_/` (6.2: Markdown shows `/ExA/` in emphasis)"),
    ("r76-license-files-code-span-spaces", "FAIL", sidecar(" c/other/X .license"),
     "a kept license file with the upstream path ` c/other/X `, which Markdown shows as `c/other/X` (6.1: one space is stripped from each "
     "side of a code span), and a LicenseRef line from ` c/other/X .license`, which the record shows as the .license of no kept file"),
    ("r77-path-dot-dot-reuse", "FAIL", HEAD.replace("`README.md`", "`c/REUSE.toml`") + REFREAD
     + ref("c/REUSE.toml", 3, PINREF, '[[annotations]]\npath = "**"\nSPDX-License-Identifier = "LicenseRef-in-text-file"'),
     "r31 with the header's Path `c/../java/jpf-regression/ExA/Main.java`, a path the adapter never writes: the copied file is not "
     "below c/, and the check binds c/REUSE.toml to it by its text"),
    # Round 8 (this design's round 5): note N8 of round 7 as records. The entry of a LicenseRef line is a JSON string in Markdown's
    # inline text, so raw inline HTML in it (6.6) hides part of the entry: Markdown shows an entry for c/x/ only, which holds none of
    # the copied files, while the check reads the hidden pattern java/jpf-regression/ too. Round 7's check passed both.
    ("r78-entry-pattern-in-html-comment", "FAIL",
     DEP5 + ref(".reuse/dep5", 4, PINREF, "Files:\n c/x/ <!-- java/jpf-regression/ -->\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "a LicenseRef line from .reuse/dep5 whose entry, written with a raw `<!--`, holds its only pattern for the copied file in an "
     "inline HTML comment (CommonMark 6.6): Markdown shows `Files: c/x/`, an entry for no copied file"),
    ("r79-entry-pattern-in-processing-instruction", "FAIL",
     DEP5 + ref(".reuse/dep5", 4, PINREF, "Files:\n c/x/ <? java/jpf-regression/ ?>\nCopyright: unknown\nLicense: LicenseRef-in-text-file"),
     "the same with an inline processing instruction `<? … ?>` (6.6)"),
]

# The header lines a record changes (round 6): the record's id, then (old, new) replacements of SOURCE.
SOURCE_EDITS = {
    "r65-path-star-bullet-hidden-dash": [("- Path: java", "* Path: java")],
    "r66-path-tab-hidden-dash": [("- Path: java", "- Path:\tjava")],
    "r67-license-files-inline-comment": [("(upstream `java/jpf-regression/LICENSE`)",
                                          "(upstream `java/jpf-regression/LICENSE`)<!-- (upstream `c/other/X`) -->")],
    # Round 7.
    "r69-heading-in-adapted-item": [(ITEM_LAST, ITEM_LAST + "6. ## What rule 3 read\n   - " + CASE2_HOLDS[2:])],
    "r70-heading-in-adapted-subitem": [(ITEM_PARAM, ITEM_PARAM + "   - ## What rule 3 read\n   - " + CASE2_HOLDS[2:])],
    "r71-taken-in-html-comment": [("- SPDX: MIT\n", "- SPDX: MIT OR GPL-3.0-only\n"),
                                  (ITEM_LAST, ITEM_LAST + "6. <!-- the license taken\n   - Taken: MIT\n   - -->\n")],
    "r72-taken-in-processing-instruction": [("- SPDX: MIT\n", "- SPDX: MIT OR GPL-3.0-only\n"),
                                            (ITEM_LAST, ITEM_LAST + "6. <?the license taken\n   - Taken: MIT\n   - ?>\n")],
    "r73-path-inline-comment": [("- Path: java/jpf-regression/ExA/Main.java\n", "- Path: java/jpf-regression/ExA/Main.java<!-- c/other/big.c -->\n")],
    "r74-path-entity": [("- Path: java/jpf-regression/ExA/Main.java\n", "- Path: java/jpf-regression/ExA/Main&#46;java\n")],
    "r75-path-emphasis": [("- Path: java/jpf-regression/ExA/Main.java\n", "- Path: java/jpf-regression/_ExA_/Main.java\n")],
    "r76-license-files-code-span-spaces": [("(upstream `java/jpf-regression/LICENSE`)",
                                           "(upstream `java/jpf-regression/LICENSE`), `X` (upstream ` c/other/X `)")],
    "r77-path-dot-dot-reuse": [("- Path: java/jpf-regression/ExA/Main.java\n", "- Path: c/../java/jpf-regression/ExA/Main.java\n")],
}


def make_record(root, rid, record):
    d = os.path.join(root, "tests", "fixtures", "public", SET, "ExA")
    write(d, "LICENSE", text("@MIT.txt"))
    write(d, "ExA.java", "// a crafted record of the reviewer's\n")
    source = SOURCE
    for old, new in SOURCE_EDITS.get(rid, []):
        assert old in source, (rid, old)
        source = source.replace(old, new, 1)
    write(d, "SOURCE.md", source + ("\n" + record if record else ""))


def trees(scratch, cli):
    os.makedirs(scratch, exist_ok=True)
    write(scratch, "root/versions.toml", VERSIONS)
    jobs = []
    for c in cases.CASES:
        t = os.path.join(scratch, "trees", c["id"])
        if os.path.exists(t):
            shutil.rmtree(t)
        make_tree(t, c)
        out = os.path.join(scratch, "check", c["id"])
        pub = os.path.join(out, "tests", "fixtures", "public")
        write(out, "versions.toml", VERSIONS)
        jobs.append((os.path.join(scratch, "logs", c["id"] + ".adapt"), ["adapt", "--root", os.path.join(scratch, "root"), "--upstream", t,
                                                                        "--no-pin-check", "--all-reasons", "--out", pub, "--set", SET]))
        jobs.append((os.path.join(scratch, "logs", c["id"] + ".check"), ["licenses", "check", "--root", out]))
    for rid, _, record, _ in RECORDS:
        r = os.path.join(scratch, "records", rid)
        make_record(r, rid, record)
        write(r, "versions.toml", VERSIONS)
        jobs.append((os.path.join(scratch, "logs", rid + ".check"), ["licenses", "check", "--root", r]))
    os.makedirs(os.path.join(scratch, "logs"), exist_ok=True)
    if cli == "inproc":
        jobs.append((os.path.join(scratch, "logs", "readings.json"), ["@readings"]))
        with open(os.path.join(scratch, "jobs.tsv"), "w", encoding="utf-8") as f:
            for log, args in jobs:
                f.write("\t".join([log] + args) + "\n")
    else:
        for log, args in jobs:
            p = subprocess.run([cli] + args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, env=dict(os.environ, ACHATES_NO_REBUILD="1"))
            with open(log, "w", encoding="utf-8") as f:
                f.write(p.stdout.decode("utf-8", "replace") + "exit %d\n" % p.returncode)


def read(path):
    try:
        with open(path, encoding="utf-8") as f:
            return f.read()
    except OSError:
        return None


RECORD_LINE = re.compile(r"^- Rule 3 statement: `([^`]+)`, line (\d+), (share of the tree, at its root|paths that hold none of the files|LicenseRef that adds nothing)")
READ_LINE = re.compile(r"^- Rule 3 read: `([^`]+)`$")


def judge(scratch):
    fails = 0
    oks = 0
    narrower = 0

    def say(kind, msg):
        nonlocal fails, oks
        if kind == "ok":
            oks += 1
        elif kind == "FAIL":
            fails += 1
        print(kind + " " + msg)

    for c in cases.CASES:
        cid = c["id"]
        log = read(os.path.join(scratch, "logs", cid + ".adapt")) or ""
        if not log.rstrip().endswith("exit 0"):
            say("FAIL", "%s: achates adapt did not end with exit 0: %s" % (cid, log.strip().splitlines()[-3:]))
            continue
        pub = os.path.join(scratch, "check", cid, "tests", "fixtures", "public")
        prog = os.path.join(pub, SET, TASK)
        taken = os.path.isdir(prog)
        skipped = read(os.path.join(pub, "SKIPPED.md")) or ""
        reason = ""
        for line in skipped.splitlines():
            if line.startswith("| " + TASK + " |"):
                reason = line.split(" | ")[2] if line.count(" | ") >= 3 else line
        if taken == (reason != ""):
            say("FAIL", "%s: the output is neither one taken program nor one skipped (taken=%s, SKIPPED.md row=%r)" % (cid, taken, reason[:80]))
            continue
        if c["expect"] == "skipped":
            if taken:
                say("FAIL", "%s: TAKEN, and %s keep%s it out (%s)" % (cid, *(("decision M4-T8e", "s") if c.get("basis") == "decision" else ("the words", "")), c["why"]))
            elif not reason.startswith("LICENSE_"):
                say("FAIL", "%s: skipped, but by no license rule, so the tree tests nothing (%s)" % (cid, reason[:160]))
            else:
                say("ok", "%s: skipped, as %s say%s (%s)" % (cid, *(("decision M4-T8e", "s") if c.get("basis") == "decision" else ("the words", "")), reason[:160]))
            continue
        if not taken:
            if c.get("must"):
                say("FAIL", "%s: skipped, and the words take it, as this tree must be (%s): %s" % (cid, c["why"], reason[:200]))
            else:
                narrower += 1
                print("narrower %s: skipped, and the words take it (%s): %s" % (cid, c["why"], reason[:200]))
            continue
        say("ok", "%s: taken, as the words say" % cid)
        src = read(os.path.join(prog, "SOURCE.md")) or ""
        got = [m.groups() for m in (RECORD_LINE.match(l) for l in src.splitlines()) if m]
        got_reads = [m.group(1) for m in (READ_LINE.match(l) for l in src.splitlines()) if m]
        for path, line, kind in c.get("record", []):
            if any(g[0] == path and (line == 0 or int(g[1]) == line) and g[2] == kind for g in got):
                say("ok", "%s: the record holds %s line %s as \"%s\"" % (cid, path, line or "*", kind))
            else:
                say("FAIL", "%s: the record lacks %s line %s as \"%s\" (it has %s)" % (cid, path, line or "*", kind, got))
        for path in c.get("reads", []):
            if path in got_reads:
                say("ok", "%s: the record lists %s as read" % (cid, path))
            else:
                say("FAIL", "%s: the record does not list %s as read (it lists %s)" % (cid, path, got_reads))
        for name in c.get("kept", []):
            if os.path.isfile(os.path.join(prog, name)):
                say("ok", "%s: %s is kept beside the copy" % (cid, name))
            else:
                say("FAIL", "%s: %s is not kept beside the copy" % (cid, name))
        chk = read(os.path.join(scratch, "logs", cid + ".check")) or ""
        if chk.rstrip().endswith("exit 0") and re.search(r"^ok   (?:tests/fixtures/public/)?" + SET + "/" + TASK + " ", chk, re.M):
            say("ok", "%s: achates licenses check passes the copy" % cid)
        else:
            say("FAIL", "%s: achates licenses check does not pass the copy: %s" % (cid, chk.strip()[-300:]))
    for rid, expect, _, why in RECORDS:
        chk = read(os.path.join(scratch, "logs", rid + ".check")) or ""
        fail_lines = [l for l in chk.splitlines() if l.startswith("FAIL ")]
        if expect == "ok":
            if chk.rstrip().endswith("exit 0") and not fail_lines:
                say("ok", "%s: achates licenses check passes it (%s)" % (rid, why))
            else:
                say("FAIL", "%s: achates licenses check fails it, and it is right (%s): %s" % (rid, why, fail_lines))
        elif chk.rstrip().endswith("exit 1") and any(expect in l for l in fail_lines):
            say("ok", "%s: achates licenses check fails it (%s): %s" % (rid, why, fail_lines[0][:160]))
        else:
            say("FAIL", "%s: achates licenses check passes it or fails it for another reason, and the record breaks the case (%s): %s"
                % (rid, why, (fail_lines or chk.strip().splitlines()[-1:])))
    # Round 4: the product's table of reviewed readings against the reviewer's reading of each text (tools/readings8e.py).
    log = read(os.path.join(scratch, "logs", "readings.json")) or ""
    try:
        table = json.loads(log[: log.rindex("exit 0")])
    except ValueError:
        table = None
    if table is None:
        say("FAIL", "readings: the driver did not dump the product's table: %s" % log.strip()[-300:])
        n_readings = 0
    else:
        n_readings = readings8e.judge(table, say)
    required = len(RECORDS) + len(readings8e.READINGS) + len(readings8e.JAR_READINGS) + 1
    for c in cases.CASES:
        if c["expect"] == "skipped":
            required += 1
        elif c.get("must"):
            required += 2 + len(c.get("record", [])) + len(c.get("reads", [])) + len(c.get("kept", []))
    print("M4-T8d judge: %d ok, %d FAIL, %d narrower; %d ok lines at least (every skipped tree, every must tree's checks, every record)"
          % (oks, fails, narrower, required))
    if not fails and oks < required:
        print("FAIL the judge printed %d ok lines, fewer than the %d the cases require" % (oks, required))
        return 1
    return 1 if fails else 0


def compare(scratch_a, scratch_b):
    """--deep: the in-process run and the CLI's runs gave the same outputs (SKIPPED.md, ADAPTED.md and the copied files)."""
    bad = 0
    for c in cases.CASES:
        a = os.path.join(scratch_a, "check", c["id"], "tests", "fixtures", "public")
        b = os.path.join(scratch_b, "check", c["id"], "tests", "fixtures", "public")
        for dirpath, _, files in os.walk(a):
            for name in files:
                pa = os.path.join(dirpath, name)
                pb = os.path.join(b, os.path.relpath(pa, a))
                ta, tb = read(pa), read(pb)
                if ta is None or tb is None or ta.replace(scratch_a, "@") != tb.replace(scratch_b, "@"):
                    print("FAIL %s: %s differs between the in-process run and bin/achates" % (c["id"], os.path.relpath(pa, a)))
                    bad += 1
    print("M4-T8d compare: %s" % ("the same outputs" if not bad else "%d file(s) differ" % bad))
    return 1 if bad else 0


if __name__ == "__main__":
    if sys.argv[1] == "trees":
        trees(sys.argv[2], sys.argv[3])
    elif sys.argv[1] == "judge":
        sys.exit(judge(sys.argv[2]))
    elif sys.argv[1] == "compare":
        sys.exit(compare(sys.argv[2], sys.argv[3]))
    else:
        sys.exit("usage: review8d.py trees|judge|compare ...")
