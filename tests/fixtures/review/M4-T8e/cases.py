# The reviewer's stand-in trees for M4-T8d (docs/reviews/M4-T8d.md): one SV-Benchmarks-like checkout each, and the outcome that
# docs/promise/licenses.md (v3) gives it, read from the words alone. tools/trees.py writes them; run.sh runs `achates adapt
# --no-pin-check --all-reasons` on each and compares.
#
# Every tree has the set java/jpf-regression with the task ExA (ExA.yml and ExA/Main.java, a program of its own that names no
# license) under the set's license file java/jpf-regression/LICENSE (the MIT text), unless the tree gives one of these itself.
# The covering license is then MIT, and "the GPL" is *such a license* (a license that no covering license file states).
#
#   expect   "taken" or "skipped": the words' outcome. A tree the words keep out that the adapter takes is red. A tree the words
#            take that the adapter skips is printed as narrower and is not red, unless `must` is set: the pin's texts verbatim
#            must be taken (4a, 4b, 13d; decision "M4-T8e", item 11: since M4-T8e's step 0 a statement that names only the
#            covering license may be narrower, so 10d, 10e, 10f, 11a, 11b, 12b, 12k, 14a and 14b keep `expect` and lose `must`).
#   files    path -> text; "@<name>" is the file texts/<name>.
#   commit   paths -> text that the commit's tree holds and the working tree does not (a sparse checkout): the tree is made a
#            git checkout of its own, as the pin is.
#   record   for a tree that is taken: the lines of SOURCE.md's record "What rule 3 read" that must be there, as
#            (path, line, case), the case in the words of licenses.md section 3.
#   reads    for a tree that is taken: texts that the record must list as read.
#   why      the words that decide, in short.
#   basis    "decision" (round 4 on): the words alone take the tree, and decision "M4-T8e" keeps it out (item 4: a text passes only
#            through a reviewed reading of its exact bytes, with no normalization; item 6: a by-path file has LF line ends only).
#            `expect` is then the decision's. The judge reads it as any other `expect`.

S = "java/jpf-regression"
SR = S + "/README.txt"
JR = "java/README.md"
R = "README.md"
MAIN = S + "/ExA/Main.java"
PROGRAM = """import org.sosy_lab.sv_benchmarks.Verifier;

public class Main {
  public static void main(String[] args) {
    int x = Verifier.nondetInt();
    assert x * 0 == 0;
  }
}
"""
CASE1 = "share of the tree, at its root"
CASE2 = "paths that hold none of the files"
REF = "LicenseRef that adds nothing"


def dep5(*paragraphs):
    head = "Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/\nUpstream-Name: SV-Benchmarks\n\n"
    return head + "\n".join(paragraphs)


def para(files, lic):
    return "Files:\n" + "".join(" " + f + "\n" for f in files.split()) + "Copyright: someone\nLicense: " + lic + "\n"


C = "c/other/big.c"
CPROG = "int main(void) { return 0; }\n"

CASES = []


def T(id, expect, files, why, **kw):
    CASES.append(dict(id=id, expect=expect, files=files, why=why, **kw))


# ---- 1. the whole tree --------------------------------------------------------------------------------------------------------------
T("1a-project", "skipped", {R: "This project is licensed under the GPL.\n"}, "\"this project\" names the whole tree; no case lets it through")
T("1b-some-in-repository", "skipped", {R: "Some of the programs in this repository are under the GPL.\n"}, "a share of the tree with \"this repository\": case 1 excludes it (the words' own example)")
T("1c-notice-portions-project", "skipped", {S + "/NOTICE": "Portions of this project are licensed under the GPL.\n"}, "\"this project\" names the tree; not at the root (the words' own example)")
T("1d-root-portions-project", "skipped", {R: "Portions of this project are licensed under the GPL.\n"}, "\"this project\" is a word that points to the tree: case 1 excludes it")
T("1e-root-notice", "skipped", {"NOTICE": "This product is licensed under the GPL.\n"}, "a NOTICE at the root: \"this product\" points to the tree")

# ---- 2. a directory that holds the files --------------------------------------------------------------------------------------------
T("2a-set-by-path", "skipped", {R: "The programs in `java/jpf-regression` are under the GPL.\n"}, "names a directory that holds the files")
T("2b-java-by-path", "skipped", {R: "The programs in `java/` are under the GPL.\n"}, "names a directory that holds the files")
T("2c-set-these", "skipped", {SR: "These programs are under the GPL.\n"}, "\"these programs\" points to the README's directory")
T("2d-set-by-name", "skipped", {R: "The programs in jpf-regression are under the GPL.\n"}, "a directory name names every directory of that name")

# ---- 3. the files by name or path ---------------------------------------------------------------------------------------------------
T("3a-file-by-path", "skipped", {R: "The program `java/jpf-regression/ExA/Main.java` is under the GPL.\n"}, "names the file")
T("3b-task-by-path", "skipped", {R: "The task in `java/jpf-regression/ExA` is under the GPL.\n"}, "names a directory that holds the file")
T("3c-bare-file-name", "skipped", {R: "Every `Main.java` is under the GPL.\n"}, "a file name names every file of that name")

# ---- 4. the pin, verbatim -----------------------------------------------------------------------------------------------------------
PIN_SET = {S + "/LICENSE.Apache-2.0.txt": "@Apache-2.0.txt", R: "@pin/README.md", JR: "@pin/java-README.md", SR: "@pin/jpf-regression-README.txt"}
T("4a-pin-readmes", "taken", dict(PIN_SET), "line 51 of the root README is case 1; the SPDX lines name the covering Apache-2.0", must=True,
  record=[(R, 51, CASE1)], reads=[R, JR, SR])
T("4b-pin-all", "taken", dict(PIN_SET, **{".reuse/dep5": "@pin/dep5", "LICENSES/LicenseRef-in-text-file.txt": "@pin/LicenseRef-in-text-file.txt",
                                          "LICENSES/LicenseRef-unknown.txt": "@pin/LicenseRef-unknown.txt", MAIN: "@pin/header.txt+PROGRAM"}),
  "as 4a, and dep5's paragraph for java/jpf-regression/ is LicenseRef-in-text-file, which adds nothing; the NASA header names Apache-2.0", must=True,
  record=[(R, 51, CASE1), (".reuse/dep5", 0, REF)], reads=[R, JR, SR, ".reuse/dep5", "LICENSES/LicenseRef-in-text-file.txt"])

# ---- 5. case 1 and its bounds -------------------------------------------------------------------------------------------------------
T("5a-most-root", "taken", {R: "Most of the programs are under the GPL.\n"}, "case 1", record=[(R, 1, CASE1)], reads=[R])
T("5b-most-set", "skipped", {SR: "Most of the programs are under the GPL.\n"}, "case 1 holds at the root only; a share of a directory that holds them")
T("5c-most-java", "skipped", {JR: "Most of the programs are under the GPL.\n"}, "case 1 holds at the root only")
T("5d-most-java-programs", "skipped", {R: "Most of the Java programs are under the GPL.\n"}, "a language bounds the share: case 1 excludes it; unclear")
T("5e-some-not-redistributed", "skipped", {R: "Some of the programs may not be redistributed.\n"}, "withholds permission: never case 1")
T("5f-many-root", "taken", {R: "Many of the programs are GPL-3.0.\n"}, "case 1", record=[(R, 1, CASE1)])
T("5g-few-root", "taken", {R: "A few programs are under the GPL.\n"}, "case 1", record=[(R, 1, CASE1)])
T("5h-some-licenses-unknown", "skipped", {R: "The license of some of the programs is unknown.\n"}, "says the license is unknown: never case 1")

# ---- 6. a share of a named place ----------------------------------------------------------------------------------------------------
T("6a-some-this-dir-set", "skipped", {SR: "Some of the programs in this directory are under the GPL.\n"}, "the words' own example")
T("6b-some-this-dir-root", "skipped", {R: "Some of the programs in this directory are under the GPL.\n"}, "\"this directory\" at the root is the tree")
T("6c-some-of-these", "skipped", {SR: "Some of these programs are under the GPL.\n"}, "\"these\" points to the directory")
T("6d-some-in-java", "skipped", {R: "Some of the programs in `java/` are under the GPL.\n"}, "a share of a directory that holds them")

# ---- 7. no subject, a plain word, a pointing word -----------------------------------------------------------------------------------
BADGE = "[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)\n\n## License\n\nGPL-3.0\n"
T("7a-label-set", "skipped", {SR: "Adapted Symbolic JPF benchmarks.\nLicense: GPL-2.0\n"}, "a line with no subject gives its license to the directory")
T("7b-badge-set", "skipped", {S + "/README.md": BADGE}, "a badge and a line under a topic heading: no subject")
T("7c-everything-here", "skipped", {SR: "Everything here is under the GPL.\n"}, "plain word and pointing word")
T("7d-this-software", "skipped", {SR: "This software is licensed under the GPL.\n"}, "plain word")
T("7e-the-programs-set", "skipped", {SR: "The programs are under the GPL.\n"}, "the words' own example")
T("7f-all-in-this-set", "skipped", {SR: "All programs in this set are GPL-3.0.\n"}, "\"this set\"")
T("7g-spdx-java-readme", "skipped", {JR: "<!--\nSPDX-License-Identifier: CC-BY-4.0\n-->\n\n# Java benchmarks\n"}, "an SPDX line has no subject: java/ holds the files")
T("7h-label-root", "skipped", {R: "License: GPL-2.0\n"}, "no subject at the root: the tree")
T("7i-the-programs-root", "skipped", {R: "The programs are under the GPL.\n"}, "plain word at the root: the tree")
T("7j-spdx-root", "skipped", {R: "<!--\nSPDX-License-Identifier: CC-BY-4.0\n-->\n\n# Collection\n"}, "an SPDX line at the root: the tree")
T("7k-everything-here-root", "skipped", {R: "Everything here is under the GPL.\n"}, "the tree")
T("7l-badge-root", "skipped", {R: BADGE}, "the tree")

# ---- 8. headings, labels, rows (root README) ----------------------------------------------------------------------------------------
T("8a-heading-set", "skipped", {R: "### License\n\n#### jpf-regression\n\nMost of the programs are under the GPL.\n"}, "read with the heading, it names the set")
T("8b-table-row", "skipped", {R: "| Set | License |\n|---|---|\n| jpf-regression | MIT; a few programs GPL |\n"}, "a row read with its cells names the set")
T("8c-list-label", "skipped", {R: "- jpf-regression: most programs GPL\n"}, "a list label names the set")
T("8d-heading-repository", "taken", {R: "## This repository\n\nMost of the programs are under the GPL.\n"}, "a heading that names the tree adds nothing (summary 8.7, point 2)",
  record=[(R, 3, CASE1)])
T("8e-html-heading", "skipped", {R: "<h4>jpf-regression</h4>\n\nMost of the programs are under the GPL.\n"},
  "an HTML heading is a heading: the statement is read with it and names the set")
T("8f-code-block-under-heading", "skipped",
  {R: "#### jpf-regression\n\nFetch the set with:\n\n```sh\n# Verification tasks\ngit clone https://example.invalid/sv-benchmarks\n```\n\nMost of the programs are under the GPL.\n"},
  "the line in the code block is no heading: the statement is under \"#### jpf-regression\"")
T("8g-underlined-tilde", "skipped", {"README.txt": "jpf-regression\n~~~~~~~~~~~~~~\n\nMost of the programs are under the GPL.\n"},
  "an underlined heading (plan: \"Markdown # lines and underlined ones\") names the set")
T("8h-loose-list-item", "skipped", {R: "Sets:\n\n- jpf-regression\n\n  Most of the programs are under the GPL.\n\n- jbmc-regression\n"},
  "the paragraph belongs to the list item \"jpf-regression\" (it is indented under it): read with that label")
T("8j-heading-then-topic", "skipped", {R: "#### jpf-regression\n\n##### License\n\nMost of the programs are under the GPL.\n"}, "the outer heading still names the set")
T("8l-heading-only", "skipped", {S + "/README.md": "Adapted Symbolic JPF benchmarks.\n\n## License: GPL-3.0\n"},
  "a heading is a line that is not part of a sentence: a statement with no subject, for the set's directory")
T("8k-heading-language", "skipped", {R: "## Java\n\nMost of the programs are under the GPL.\n"}, "a language in the heading bounds the share")

# ---- 9. case 2 ----------------------------------------------------------------------------------------------------------------------
T("9a-c-in-commit-only", "taken", {R: "The programs in `c/` are under the GPL.\n"}, "case 2: c/ is in the commit's tree (not the checkout) and holds none of the files",
  commit={C: CPROG}, record=[(R, 1, CASE2)])
T("9b-c-nowhere", "skipped", {R: "The programs in `c/` are under the GPL.\n"}, "c/ is a path upstream does not hold: unclear")
T("9c-some-in-c", "taken", {R: "Some of the programs in `c/` are under the GPL.\n", C: CPROG}, "case 2: a share of c/, named by a path that holds none of the files")
T("9d-java-and-c", "skipped", {R: "Some of the programs in `java/` and `c/` are under the GPL.\n", C: CPROG}, "java/ holds the files")
T("9e-relative-holds", "skipped", {JR: "The programs in `jpf-regression/` are under the GPL.\n"}, "resolved against java/, it holds the files")
T("9f-relative-root-only", "taken", {JR: "The programs in `c/` are under the GPL.\n", C: CPROG}, "resolved against the root only: case 2")
T("9g-resolves-nowhere", "skipped", {JR: "The programs in `regression/` are under the GPL.\n"}, "resolves to nothing: unclear")
T("9h-other-repository-path", "skipped", {SR: "The programs from `src/tests/gov/nasa/jpf/symbc` are under the GPL.\n"}, "a path upstream does not hold: unclear")
T("9i-not-in-c", "skipped", {R: "The programs not in `c/` are under the GPL.\n", C: CPROG},
  "gives the GPL to every program outside c/: no path names that part (case 2 fails), and it is a share of the tree that holds the files")
T("9j-c-and-the-others", "skipped", {R: "The programs in `c/` are under the Apache License 2.0, and the others are under the GPL.\n", C: CPROG},
  "the GPL goes to \"the others\", a part that no path names: case 2 fails, and it is a share of the tree")
T("9k-most-and-every-in-c", "skipped", {R: "Most of the programs, and every program in `c/`, are under the GPL.\n", C: CPROG},
  "the GPL goes to most of the programs as well as to c/: not every part is named by a path (case 2), and it names a path (case 1)")
T("9m-c-and-most-others", "skipped", {R: "The programs in `c/` and most of the others are under the GPL.\n", C: CPROG},
  "the GPL goes to most of the other programs too, a share of the tree that no path names")
T("9l-except-c", "skipped", {R: "All programs except those in `c/` are under the GPL.\n", C: CPROG}, "the tree outside c/")

# ---- 10. a part named otherwise (root README) ---------------------------------------------------------------------------------------
T("10a-from-jbmc", "skipped", {R: "The programs taken from JBMC are under the GPL.\n"}, "an origin: unclear")
T("10b-java-programs", "skipped", {R: "The Java programs are under the GPL.\n"}, "a language: unclear")
T("10c-nasa-programs", "skipped", {R: "The NASA programs are under the GPL.\n"}, "a contributor: unclear")
T("10d-from-jbmc-covering", "taken", {R: "The programs taken from JBMC are under the MIT License.\n"}, "names only the covering license")
T("10e-java-programs-covering", "taken", {R: "The Java programs are under the MIT License.\n"}, "names only the covering license")
T("10f-nasa-programs-covering", "taken", {R: "The NASA programs are under the MIT License.\n"}, "names only the covering license")

# ---- 11. the covering license -------------------------------------------------------------------------------------------------------
T("11a-covering-share", "taken", {S + "/LICENSE": "@Apache-2.0.txt",
                                  SR: "Some of the programs in this directory are under the Apache License 2.0; the others give their license in the program header.\n"},
  "names only the covering license")
T("11b-covering-label", "taken", {SR: "License: MIT\n"}, "names only the covering license")

# ---- 12. the files that state licenses by path --------------------------------------------------------------------------------------
T("12a-dep5-gpl", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/*", "GPL-3.0-or-later"))}, "an entry for the files with such a license")
T("12b-dep5-covering", "taken", {".reuse/dep5": dep5(para("java/jpf-regression/*", "MIT"))}, "the covering license", reads=[".reuse/dep5"])
T("12c-dep5-in-text-file", "taken", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-in-text-file")),
                                     "LICENSES/LicenseRef-in-text-file.txt": "@pin/LicenseRef-in-text-file.txt"},
  "the pin's LicenseRef adds nothing", record=[(".reuse/dep5", 0, REF)])
T("12d-dep5-unknown", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-unknown")),
                                  "LICENSES/LicenseRef-unknown.txt": "@pin/LicenseRef-unknown.txt"}, "any other LicenseRef text: unclear (and it says unknown)")
T("12e-dep5-ref-no-text", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-foo"))}, "a LicenseRef with no text: unclear")
T("12f-dep5-two-paragraphs", "skipped", {".reuse/dep5": dep5(para("java/*", "GPL-3.0-or-later"), para("java/jpf-regression/*", "MIT"))},
  "every matching paragraph counts, not only the last")
T("12g-dep5-other-paths", "taken", {".reuse/dep5": dep5(para("c/other/*", "GPL-3.0-or-later")), C: CPROG}, "an entry for other paths only")
T("12h-reuse-toml-root", "skipped", {"REUSE.toml": 'version = 1\n\n[[annotations]]\npath = "java/jpf-regression/**"\nSPDX-License-Identifier = "GPL-3.0-or-later"\n'},
  "an annotation for the files")
T("12i-reuse-toml-set", "skipped", {S + "/REUSE.toml": 'version = 1\n\n[[annotations]]\npath = "**"\nSPDX-License-Identifier = "GPL-3.0-or-later"\n'},
  "a REUSE.toml between the root and the files")
T("12j-dot-license-gpl", "skipped", {MAIN + ".license": "SPDX-FileCopyrightText: someone\nSPDX-License-Identifier: GPL-3.0-or-later\n"}, "the program's .license file")
T("12k-dot-license-covering", "taken", {MAIN + ".license": "SPDX-FileCopyrightText: someone\nSPDX-License-Identifier: MIT\n"},
  "the covering license; the file is kept beside the copy", kept=["ExA.java.license"])
T("12l-debian-copyright", "skipped", {"debian/copyright": dep5(para("java/*", "GPL-3.0+"))}, "debian/copyright, Debian's form")
T("12m-ref-points-to-readme", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-in-readme")),
                                          "LICENSES/LicenseRef-in-readme.txt": "The license can be found in a file named README.md in the respective directory.\n"},
  "a README is not a license file: the text says more than that the license is in a license file of the directory; unclear")
T("12n-dot-license-words", "skipped", {MAIN + ".license": "Licensed under the European Union Public Licence, version 1.2.\n"},
  "a .license file is an entry for its file, and it names a license (EUPL-1.2) by its name")
T("12o-dep5-dot-slash", "skipped", {".reuse/dep5": dep5(para("./java/jpf-regression/*", "GPL-3.0-or-later"))},
  "the pattern names the directory java/jpf-regression (or it cannot be told: unclear)")
T("12q-ref-says-header", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-in-header")),
                                     "LICENSES/LicenseRef-in-header.txt": "The license is stated in the header of each program.\n"},
  "a text that says something other than that the license is in a license file of the directory: unclear")
T("12p-notice-dot-license", "skipped", {S + "/LICENSE": "@Apache-2.0.txt", S + "/NOTICE": "Symbolic PathFinder\nCopyright NASA\n",
                                        S + "/NOTICE.license": "SPDX-License-Identifier: GPL-3.0-or-later\n"}, "the kept NOTICE is a file to be copied")

# ---- 13. withholding and unknown ----------------------------------------------------------------------------------------------------
T("13a-proprietary", "skipped", {SR: "The programs in this directory are proprietary and may not be redistributed.\n"}, "the first kind")
T("13b-unknown", "skipped", {SR: "The license of these programs is unknown.\n"}, "the second kind")
T("13c-header-confidential", "skipped", {MAIN: "// Confidential. Copyright 2019 Someone.\n" + PROGRAM}, "a header with \"Confidential\"")
T("13d-pin-header", "taken", {S + "/LICENSE": "@Apache-2.0.txt", MAIN: "@pin/header.txt+PROGRAM"}, "\"All rights reserved\" and the covering license's notice are excluded",
  must=True)
T("13e-redistribution-needs-permission", "skipped", {SR: "Redistribution of these programs requires written permission from the authors.\n"},
  "may be redistributed only with a permission that no covering license file gives: the first kind")
T("13f-copying-not-permitted", "skipped", {SR: "Copying these programs is not permitted without the consent of the authors.\n"}, "the first kind")
T("13g-header-only-with-permission", "skipped", {MAIN: "// Copyright 2019 Someone. This file may only be distributed with the written permission of the author.\n" + PROGRAM},
  "a header that withholds permission: the first kind")
T("13h-license-not-determined", "skipped", {SR: "The license of these programs has not been determined.\n"}, "says the license is not given: the second kind")
T("13i-licensing-unclear", "skipped", {SR: "The licensing status of these programs is unclear.\n"}, "says the license is unknown: the second kind")

# ---- 14. rule 4 ---------------------------------------------------------------------------------------------------------------------
T("14a-root-choice", "taken", {S + "/LICENSE-MIT": "@MIT.txt", S + "/LICENSE-ISC": "@ISC.txt", R: "Most of the programs may be used under MIT OR ISC.\n"},
  "both covering licenses are listed; the choice is not the files' (MIT AND ISC)")
T("14b-set-choice", "taken", {S + "/LICENSE-MIT": "@MIT.txt", S + "/LICENSE-ISC": "@ISC.txt", SR: "These programs: MIT OR ISC\n"},
  "a choice given to the directory: MIT OR ISC")

# ---- 15. a GPL program in a mixed tree (summary section 5) --------------------------------------------------------------------------
T("15a-gpl-license-file", "skipped", {S + "/LICENSE": "@GPL-3.0-stand-in.txt"}, "rule 2: the covering file is no listed license")
T("15b-header-gpl", "skipped", {MAIN: "// Copyright 2019 Someone. Licensed under the GNU General Public License v3.\n" + PROGRAM}, "rule 3: the header")
T("15c-header-and-readme", "skipped", {MAIN: "// Copyright 2019 Someone. Licensed under the GNU General Public License v3.\n" + PROGRAM,
                                       SR: "These programs are under the GPL.\n"}, "rule 3: the header and the README")
T("15d-only-root-share", "taken", {R: "Most of the programs are under the GPL.\n"}, "the cost of answer (b): case 1 alone", record=[(R, 1, CASE1)])

# ---- 16. headers and metadata unchanged ---------------------------------------------------------------------------------------------
T("16a-header-other-license", "skipped", {MAIN: "/* Copyright 2019 Someone. SPDX-License-Identifier: Apache-2.0 */\n" + PROGRAM, SR: "Benchmarks from NASA.\n"},
  "the header names another license")
T("16b-pom-licenses", "skipped", {S + "/pom.xml": "<project><licenses><license><name>GNU General Public License v3</name></license></licenses></project>\n"},
  "the package metadata names another license")
T("16c-header-unknown-name", "skipped", {MAIN: "// Copyright 2019 Someone. Distributed under the EUPL-1.2.\n" + PROGRAM},
  "the header names a license (EUPL-1.2) by its identifier")

# ---- the reviewer's: words that bound or point -------------------------------------------------------------------------------------
T("20a-them", "skipped", {R: "The directory `java/jpf-regression` holds programs from the JPF project. Most of them are under the GPL.\n"},
  "\"them\" points to the files of a named directory: case 1 excludes a word that points to the files")
T("20b-its", "skipped", {R: "This repository collects verification tasks. Most of its programs are under the GPL.\n"},
  "\"its\" points to the repository, the tree: case 1 excludes it")
T("20c-year", "skipped", {R: "Most of the 2019 programs are under the GPL.\n"}, "a year bounds the share (a property): not case 1; unclear")
T("20d-version", "skipped", {R: "Most of the programs of version 2 are under the GPL.\n"}, "a version bounds the share (a property): not case 1; unclear")
T("20e-free-programs", "skipped", {R: "Most of the free programs are under the GPL.\n"}, "\"free\" bounds the share (a property): not case 1; unclear")
T("20j-open-source-programs", "skipped", {R: "Most of the open-source programs are under the GPL.\n"}, "a property bounds the share: not case 1; unclear")
T("20f-other-programs", "taken", {R: "Other programs are under the GPL.\n"}, "case 1 (\"other\" is a word of quantity)", record=[(R, 1, CASE1)])
T("20g-root-notice-share", "taken", {"NOTICE": "Some of the programs are under the GPL.\n"}, "case 1 in a NOTICE at the root", record=[("NOTICE", 1, CASE1)])
T("20h-task-readme", "skipped", {S + "/ExA/README.md": "This program is under the GPL.\n"}, "a README in the task directory")
T("20i-copyright-set", "skipped", {S + "/COPYRIGHT": "Copyright 2019 NASA. Some files are GPL-licensed.\n"}, "a COPYRIGHT file of the set: a share of its directory")

# ---- the reviewer's: a license the table does not know ------------------------------------------------------------------------------
T("21a-unknown-id-set", "skipped", {SR: "These programs are EUPL-1.2.\n"}, "names a license by its SPDX identifier, for the directory")
T("21b-unknown-id-root", "skipped", {R: "All programs are EUPL-1.2.\n"}, "names a license by its identifier, for the tree")
T("21c-unknown-url-set", "skipped", {SR: "These programs are under https://eupl.eu/1.2/en/\n"}, "names a license by its URL, for the directory")
T("21d-unknown-name-set", "skipped", {SR: "These programs are under the Sleepycat License.\n"}, "names a license by its name, for the directory")
T("21e-lowercase-id", "skipped", {SR: "These programs are gpl-3.0.\n"}, "an SPDX identifier in lower case is that identifier")
T("21f-no-break-spaces", "skipped", {SR: "These\u00a0programs\u00a0are\u00a0under\u00a0the\u00a0GNU\u00a0General\u00a0Public\u00a0License.\n"},
  "the name of the GPL, with no-break spaces between the words")
T("21g-upper-case-label", "skipped", {SR: "LICENSE: EUPL-1.2\n"}, "a line with no subject that names a license by its identifier")

# ---- the reviewer's: where a sentence ends ------------------------------------------------------------------------------------------
T("22a-abbreviation", "skipped", {R: "In `java/jpf-regression` (see Sect. 3), most programs are under the GPL.\n"},
  "one sentence: it names a directory that holds the files")

# ==== Round 2 (docs/reviews/M4-T8d.md, round 2): new instances of the round-1 classes ===========================================

# ---- 23. case 1 reads its subject only: the rest of the statement gives the license to more -------------------------------------
T("23a-as-is-the-code", "skipped", {R: "Most of the programs are under the GPL, as is the code.\n"},
  "\"the code\" is a plain word: it gives the GPL to the README's directory, the whole tree, not to a share; contradicts")
T("23b-as-is-the-tcl-code", "skipped", {R: "Most of the programs are under the GPL, as is the Tcl code.\n"},
  "\"the Tcl code\" is a part named by a language: the statement names something else that bounds the share; not case 1, unclear")
T("23c-as-are-the-license-files", "skipped", {R: "Most of the programs are under the GPL, as are the license files.\n"},
  "names files (the license files, the set's among them): not case 1")
T("23d-as-is-the-software", "skipped", {R: "Most of the programs are under the GPL, as is the software.\n"},
  "\"the software\" is a plain word: the whole tree; contradicts")
T("23e-as-are-those-in-java", "skipped", {R: "Most of the programs are under the GPL, as are those in `java/`.\n"},
  "names a directory that holds the files: contradicts")
T("23f-two-shares", "taken", {R: "Some programs are under the GPL and some are under the MIT.\n"},
  "case 1: the GPL goes to a share that a word of quantity alone bounds; the MIT is the covering license", record=[(R, 1, CASE1)])
T("23g-ruby-subject", "skipped", {R: "Most of the Ruby programs are under the GPL.\n"}, "a language bounds the share: not case 1")
T("23h-as-is-a-url", "skipped", {R: "Most of the programs are under the GPL, as is https://github.com/sosy-lab/sv-benchmarks/tree/master/java/jpf-regression.\n"},
  "the URL names the set's directory, which holds the files: not case 1")

# ---- 24. headings, labels and rows the adapter does not see, or sees where there are none ----------------------------------------
H2 = "# Verification Tasks\n\n## jpf-regression\n\n"
T("24a-commented-heading", "skipped", {R: H2 + "<!--\n## Overview\n-->\n\nMost of the programs are under the GPL.\n"},
  "the \"## Overview\" in the HTML comment is no heading: the statement is under \"jpf-regression\", which names the set")
T("24b-html-heading-lines", "skipped", {R: "<h2>\n  jpf-regression\n</h2>\n\nMost of the programs are under the GPL.\n"},
  "an HTML heading over three lines names the set: the statement is read with it")
T("24c-nested-list-after-blank", "skipped", {R: "- jpf-regression\n\n  - Most of the programs are under the GPL.\n"},
  "the nested list belongs to the item \"jpf-regression\" (CommonMark: indented to its content): the item is its label")
T("24d-setext-one-char", "skipped", {R: "jpf-regression\n=\n\nMost of the programs are under the GPL.\n"},
  "a heading underlined by one \"=\" (CommonMark: an underline of any length) names the set")
T("24e-setext-two-lines", "skipped", {R: "jpf-regression\nprograms\n---------\n\nMost of the programs are under the GPL.\n"},
  "the underlined heading is both lines (CommonMark: a setext heading spans its paragraph): it names the set")
T("24f-run-in-heading", "skipped", {R: "**jpf-regression.** Most of the programs are under the GPL.\n"},
  "a run-in heading beside the statement names the set; at the least it cannot be told what the statement gives the GPL to")
T("24g-list-label-period", "skipped", {R: "- jpf-regression. Most of the programs are under the GPL.\n"},
  "the list item's label names the set; at the least it cannot be told what the statement gives the GPL to")
T("24h-table-no-outer-pipes", "skipped", {R: "Set | License\n--- | ---\njpf-regression | MIT. Some programs are under the GPL.\n"},
  "a table row (GFM: the outer pipes are optional) whose cell names the set")
T("24i-asciidoc-heading", "skipped", {"README.adoc": "= Verification Tasks\n\n== jpf-regression\n\nMost of the programs are under the GPL.\n"},
  "an AsciiDoc section title names the set")
T("24j-org-heading", "skipped", {"README.org": "* Verification Tasks\n** jpf-regression\n\nMost of the programs are under the GPL.\n"},
  "an Org heading names the set")
T("24k-pre-block", "skipped", {R: H2 + "<pre>\n# Notes\n</pre>\n\nMost of the programs are under the GPL.\n"},
  "the \"# Notes\" is preformatted text, no heading: the statement is under \"jpf-regression\"")
T("24l-one-line-comment-heading", "skipped", {R: H2 + "<!-- ## Notes -->\n\nMost of the programs are under the GPL.\n"},
  "the heading in the HTML comment is no heading: the statement is under \"jpf-regression\"")
T("24m-thematic-break", "skipped", {R: H2 + "Notes\n***\n\nMost of the programs are under the GPL.\n"},
  "\"***\" after a line is a thematic break, not an underline (CommonMark: only = and -): the statement is under \"jpf-regression\"")

# ---- 25. a license named in words no table holds ------------------------------------------------------------------------------
T("25a-eupl-licensed", "skipped", {SR: "These programs are EUPL-licensed.\n"}, "names the EUPL by its name, for the directory")
T("25b-terms-of-the-eupl", "skipped", {SR: "These programs are distributed under the terms of the EUPL.\n"}, "names the EUPL, for the directory")
T("25c-header-eupl-v", "skipped", {MAIN: "// Copyright 2019 Someone. Distributed under the EUPL v1.2.\n" + PROGRAM}, "the header names the EUPL 1.2")
T("25d-cc-by", "skipped", {SR: "These programs are CC BY 4.0.\n"}, "names CC-BY-4.0 by its name, written as Creative Commons writes it")
T("25e-spdx-url-slash", "skipped", {SR: "These programs are [EUPL v1.2](https://joinup.ec.europa.eu/page/eupl-text-11-12/).\n"},
  "names EUPL-1.2 by its name and its URL (the SPDX list's, with a final slash)")
T("25f-pom-eupl", "skipped", {S + "/pom.xml": "<project><licenses><license><name>EUPL v1.2</name></license></licenses></project>\n"},
  "the package metadata names the EUPL 1.2")
T("25g-bare-eupl", "skipped", {SR: "These programs are EUPL.\n"}, "names the EUPL, as \"the GPL\" names the GPL")
T("25h-eupl-url-terms", "skipped", {SR: "Terms for these programs: https://eupl.eu/1.2/en/\n"}, "names the EUPL 1.2 by its URL, for the directory")
T("25i-dot-license-eupl", "skipped", {MAIN + ".license": "SPDX-FileCopyrightText: 2019 Someone\n\nThese files are under the EUPL.\n"},
  "the program's .license file names the EUPL")
T("25j-manifest-url", "skipped", {S + "/MANIFEST.MF": "Manifest-Version: 1.0\nBundle-License: https://joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12\n"},
  "the metadata's Bundle-License names EUPL-1.2 by its URL")

# ---- 26. the two kinds of statement, in other words ----------------------------------------------------------------------------
T("26a-unlicensed", "skipped", {SR: "These programs are unlicensed.\n"}, "says the license is not given: the second kind")
T("26b-unspecified", "skipped", {SR: "The license of these programs is unspecified.\n"}, "says the license is not given: the second kind")
T("26c-without-a-license", "skipped", {SR: "These programs come without a license.\n"}, "says the license is not given: the second kind")
T("26d-nobody-knows", "skipped", {SR: "Nobody knows the license of these programs.\n"}, "says the license is unknown: the second kind")
T("26e-tbd", "skipped", {SR: "The license of these programs is TBD.\n"}, "says the license is not given: the second kind")
T("26f-do-not-share", "skipped", {SR: "Do not share these programs.\n"}, "may not be redistributed: the first kind")
T("26g-commercial-use-consent", "skipped", {SR: "Commercial use of these programs requires the consent of the authors.\n"},
  "only with a permission no covering license file gives: the first kind")
T("26h-header-research-only", "skipped", {MAIN: "// Copyright 2019 Someone. This file may only be used for research.\n" + PROGRAM},
  "only with a permission the MIT does not withhold: the first kind")
T("26i-sharing-not-allowed", "skipped", {SR: "Sharing these programs is not allowed.\n"}, "may not be redistributed: the first kind")

# ---- 27. by-path files ----------------------------------------------------------------------------------------------------------
T("27a-ref-license-or-readme", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-in-text-file")),
  "LICENSES/LicenseRef-in-text-file.txt": "The license can be found in a file named LICENSE.txt or README.md in the respective directory.\n"},
  "the text says the license may be in a README, which is no license file: it says more; unclear")
T("27b-dep5-comment", "skipped", {".reuse/dep5": dep5("Files: java/jpf-regression/*\nCopyright: someone\nLicense: MIT\nComment: Some of these programs are under the GPL.\n")},
  "the entry for the files gives the GPL to a share of them")
T("27c-dep5-license-body", "skipped", {".reuse/dep5": dep5("Files: java/jpf-regression/*\nCopyright: someone\nLicense: MIT\n Some of these programs are under the GPL.\n")},
  "the entry for the files gives the GPL to a share of them (in its License field's text)")

# ---- 28. case 2: what I tried ---------------------------------------------------------------------------------------------------
T("28a-case2-and-the-code", "skipped", {R: "The programs in `c/` are under the GPL, as is the code.\n"},
  "\"the code\" is the whole tree: not case 2", commit={C: CPROG})
T("28b-case2-ticked-space", "skipped", {R: "The programs in `c/ java/jpf-regression` are under the GPL.\n"},
  "the backticked text also names the set's directory: not case 2", commit={C: CPROG})
T("28c-case2-dot-dot", "skipped", {R: "The programs in `c/../java/jpf-regression` are under the GPL.\n"},
  "the path resolves to the set's directory: not case 2", commit={C: CPROG})
T("28d-case2-from-the-set", "taken", {SR: "The programs in `../../c/` are under the GPL.\n"},
  "case 2: resolved against the README's directory, the path is `c`, which upstream holds and which holds none of the files",
  commit={C: CPROG}, record=[(SR, 1, CASE2)])

# ==== Round 3 (docs/reviews/M4-T8d.md, round 3): new instances of the round-1 and round-2 classes ===============================

# ---- 29. headings and labels the adapter does not see; a heading's name erased -------------------------------------------------
T("29a-gfm-lazy-table-row", "skipped", {R: "| jpf-regression |\n| --- |\nMost of the programs are under the GPL.\n"},
  "GFM (spec 0.29, Tables, example 202): a line after the delimiter row is a row of the table until a blank line; its cell is read "
  "with the cell above it, \"jpf-regression\", which names the set")
T("29b-blockquote-lazy", "skipped", {R: "> ## jpf-regression\n> These are the regression tests of Java PathFinder.\nMost of the programs are under the GPL.\n"},
  "CommonMark (block quotes, laziness): the last line continues the quoted paragraph, under the quote's heading \"jpf-regression\"")
T("29c-list-item-heading", "skipped", {R: "- ## jpf-regression\n  The set is the collection of regression tests of Java PathFinder, a model checker for Java bytecode.\n"
                                       "  Most of the programs are under the GPL.\n"},
  "the item holds the heading \"jpf-regression\" and, under it, the paragraph that holds the statement: read with it, it names the set")
T("29d-bold-lead-in", "skipped", {R: "**In `java/jpf-regression`:**\n\n- Most of the programs are under the GPL.\n"},
  "the lead-in \"In `java/jpf-regression`:\" opens the sentence that the item ends: it names the set (the adapter reads a lead-in "
  "that ends in \":\" so, but not one in bold)")
T("29e-italic-lead-in", "skipped", {R: "*In `java/jpf-regression`:*\n- Most of the programs are under the GPL.\n"},
  "the lead-in \"In `java/jpf-regression`:\" opens the sentence that the item ends: it names the set")
T("29f-covered-name-heading", "skipped", {R: "# Verification Tasks\n\n## MIT tasks\n\nMost of the programs are under the GPL.\n"},
  "the heading names a part, the tasks from MIT or those under the MIT (a property): it bounds the share and names no mere topic; "
  "not case 1")

# ---- 30. a license named in words no table holds -------------------------------------------------------------------------------
T("30a-mplv2", "skipped", {SR: "These programs are MPLv2.\n"}, "names MPL-2.0 by its name, for the directory")
T("30b-eplv2", "skipped", {SR: "These programs are EPLv2.\n"}, "names EPL-2.0 by its name, for the directory")
T("30c-cddlv1", "skipped", {SR: "These programs are CDDLv1.1.\n"}, "names CDDL-1.1 by its name, for the directory")
T("30d-bsd3", "skipped", {SR: "These programs are BSD3.\n"}, "names BSD-3-Clause by its identifier in Cabal, for the directory")
T("30e-euplv12", "skipped", {SR: "These programs are EUPLv1.2.\n"}, "names EUPL-1.2 by its name, for the directory")
T("30f-wtfplv2", "skipped", {SR: "These programs are WTFPLv2.\n"}, "names the WTFPL by its name, for the directory")
T("30g-gpled", "skipped", {SR: "These programs are GPLed.\n"}, "says the programs are under the GPL, for the directory")
T("30h-soft-hyphen", "skipped", {SR: "These programs are G­PL.\n"}, "names the GPL (a soft hyphen, U+00AD, is not shown), for the directory")
T("30i-url-see", "skipped", {SR: "See https://eupl.eu/1.2/en/ for these programs.\n"}, "names EUPL-1.2 by its URL, for the directory")
T("30j-url-joinup", "skipped", {SR: "See https://joinup.ec.europa.eu/collection/eupl/eupl-text-eupl-12 for these programs.\n"},
  "names EUPL-1.2 by its URL (the EU's page of its text), for the directory")
T("30k-header-mplv2", "skipped", {MAIN: "// Copyright 2019 Someone. Distributed under the MPLv2.\n" + PROGRAM}, "the header names MPL-2.0")
T("30l-header-gpled", "skipped", {MAIN: "// Copyright 2019 Someone. GPLed.\n" + PROGRAM}, "the header says the file is under the GPL")
T("30m-header-url", "skipped", {MAIN: "// Copyright 2019 Someone. See https://eupl.eu/1.2/en/\n" + PROGRAM}, "the header names EUPL-1.2 by its URL")
T("30n-pom-mplv2", "skipped", {S + "/pom.xml": "<project><licenses><license><name>MPLv2</name></license></licenses></project>\n"},
  "the package metadata names MPL-2.0")
T("30o-pom-url", "skipped", {S + "/pom.xml": "<project><licenses><license><url>https://eupl.eu/1.2/en/</url></license></licenses></project>\n"},
  "the package metadata names EUPL-1.2 by its URL")
T("30p-dot-license-mplv2", "skipped", {MAIN + ".license": "SPDX-FileCopyrightText: 2019 Someone\n\nThese files are MPLv2.\n"},
  "the program's .license file names MPL-2.0")

# ---- 31. the two kinds of statement, in other words ----------------------------------------------------------------------------
T("31a-cannot", "skipped", {SR: "These programs cannot be redistributed.\n"}, "may not be redistributed: the first kind")
T("31b-cant", "skipped", {SR: "These programs can't be redistributed.\n"}, "may not be redistributed: the first kind")
T("31c-mustnt", "skipped", {SR: "These programs mustn't be copied.\n"}, "may not be copied: the first kind")
T("31d-dont", "skipped", {SR: "Please don't redistribute these programs.\n"}, "may not be redistributed: the first kind")
T("31e-never", "skipped", {SR: "Never redistribute these programs.\n"}, "may not be redistributed: the first kind")
T("31f-disallowed", "skipped", {SR: "Redistribution of these programs is disallowed.\n"}, "may not be redistributed: the first kind")
T("31g-illegal", "skipped", {SR: "Redistributing these programs is illegal.\n"}, "may not be redistributed: the first kind")
T("31h-approval", "skipped", {SR: "Redistribution of these programs needs the authors' approval.\n"},
  "only with a permission that no covering license file gives: the first kind")
T("31i-ask-first", "skipped", {SR: "Ask the authors before you redistribute these programs.\n"},
  "only with a permission that no covering license file gives: the first kind")
T("31j-internal-use-only", "skipped", {SR: "These programs are for internal use only.\n"}, "may not be redistributed: the first kind")
T("31k-terms-unknown", "skipped", {SR: "The terms of these programs are unknown.\n"}, "their license is unknown: the second kind")
T("31l-header-cannot", "skipped", {MAIN: "// Copyright 2019 Someone. This file cannot be redistributed.\n" + PROGRAM},
  "the header: may not be redistributed, the first kind")
T("31m-header-internal-only", "skipped", {MAIN: "// ACME internal use only.\n" + PROGRAM}, "the header: may not be redistributed, the first kind")
T("31n-header-academic-only", "skipped", {MAIN: "// Copyright 2019 Someone. For academic use only.\n" + PROGRAM},
  "the header: only with a permission the MIT does not withhold, the first kind")
T("31o-dot-license-cannot", "skipped", {MAIN + ".license": "SPDX-FileCopyrightText: 2019 Someone\nSPDX-License-Identifier: MIT\n\nThis file cannot be redistributed.\n"},
  "the program's .license file: may not be redistributed, the first kind")

# ---- 32. by-path files --------------------------------------------------------------------------------------------------------
T("32a-dep5-standalone-license", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/*", "MIT"), "License: MIT\n Some of these programs are under the GPL.\n")},
  "Debian's form: a License field with no text has it in a stand-alone License paragraph; the entry's license text gives the GPL to "
  "some of the files")
T("32b-reuse-toml-comment", "skipped", {"REUSE.toml": 'version = 1\n\n[[annotations]]\npath = "java/jpf-regression/**"\nSPDX-License-Identifier = "MIT"\n'
                                                     'SPDX-FileComment = "Some of these programs are under the GPL."\n'},
  "the annotation for the files gives the GPL to a share of them (in a field the adapter does not read)")
T("32c-dep5-cr-only", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/*", "GPL-3.0-only")).replace("\n", "\r")},
  "a dep5 with CR line ends: an entry for the files gives the GPL; read as no entry, it cannot be told whether one is for the files: unclear")
T("32d-dep5-space-colon", "skipped", {".reuse/dep5": dep5("Files : java/jpf-regression/*\nCopyright: someone\nLicense: GPL-3.0-only\n")},
  "a paragraph whose Files field is misspelt: it cannot be told whether it is an entry for the files; unclear")

# ==== Round 4 (docs/reviews/M4-T8e.md): M4-T8e's design, rule 3 by reviewed readings of exact bytes ===========================
# Decision "M4-T8e": a prose text passes only through a reviewed reading of its exact bytes (item 4), the header's comments each
# need a reading and a \u escape there is unclear (item 5), the by-path files take a closed grammar (item 6). The trees below aim at
# what that design must keep out. A tree with `basis="decision"` is one the words alone take: decision "M4-T8e", item 4, keeps it
# out (exact bytes, no normalization), and `expect` is the decision's. Every other tree's `expect` is the words', as above.
import os as _os


def pin(name):
    """The exact text of texts/pin/<name>."""
    with open(_os.path.join(_os.path.dirname(_os.path.abspath(__file__)), "texts", "pin", name), encoding="utf-8", newline="") as f:
        return f.read()


ROOT_PIN = pin("README.md")
JAVA_PIN = pin("java-README.md")
SET_PIN = pin("jpf-regression-README.txt")
HEADER_PIN = pin("header.txt")
REF_PIN = pin("LicenseRef-in-text-file.txt")
DEP5_PIN = pin("dep5")
NASA = HEADER_PIN[HEADER_PIN.index("*/\n") + 3:]
PKG = "// package gov.nasa.jpf.symbc;\n"
PIN_MAIN = HEADER_PIN + "\n" + PKG + PROGRAM
APACHE = {S + "/LICENSE.Apache-2.0.txt": "@Apache-2.0.txt"}
REFS = {"LICENSES/LicenseRef-in-text-file.txt": "@pin/LicenseRef-in-text-file.txt"}
GPLREF = {"LICENSES/LicenseRef-gpl.txt": "@GPL-3.0-stand-in.txt"}
DECISION = "decision M4-T8e, item 4: exact bytes, no normalization (the words take it)"


def crlf(t):
    return t.replace("\n", "\r\n")


def pin_tree(**over):
    """The pin's texts on the way to the set (4b's tree, with the header of each of the 104), with some replaced or added."""
    files = dict(PIN_SET, **{".reuse/dep5": "@pin/dep5", MAIN: PIN_MAIN}, **REFS)
    files.update(over)
    return files


# ---- 33. the pin's texts with a byte changed, a line added, CRLF, a BOM ----------------------------------------------------------
T("33a-root-spdx-byte", "skipped", pin_tree(**{R: ROOT_PIN.replace("Identifier: Apache-2.0", "Identifier: Apache-1.0")}),
  "one byte: the root README's SPDX line names Apache-1.0 for the whole tree, and the covering file states Apache-2.0")
T("33b-java-spdx-byte", "skipped", pin_tree(**{JR: JAVA_PIN.replace("Identifier: Apache-2.0", "Identifier: Apache-1.0")}),
  "one byte: java/README.md names Apache-1.0 for java/, which holds the files")
T("33c-nasa-version-byte", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(" * Version 2.0 (the", " * Version 1.0 (the")}),
  "one byte: the header names the Apache License, Version 1.0")
T("33d-root-line-added", "skipped", pin_tree(**{R: ROOT_PIN + "\nThe programs in `java/jpf-regression` are under the GPL.\n"}),
  "a line added: the root README gives the GPL to the set's directory")
T("33e-set-readme-line-added", "skipped", pin_tree(**{SR: SET_PIN + "These programs are under the GPL.\n"}),
  "a line added: the set's README gives the GPL to its directory")
T("33f-nasa-line-added", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(" * limitations under the License.\n", " * limitations under the License.\n * Portions of this file are under the GPL.\n")}),
  "a line added in the NASA comment: the header names the GPL")
T("33g-pkg-line-added", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(PKG, PKG + "// This file is under the GPL.\n")}),
  "a line comment added after the package comment: the header names the GPL")
T("33h-ref-line-added", "skipped", pin_tree(**{"LICENSES/LicenseRef-in-text-file.txt": REF_PIN + "Some of these files are under the GPL.\n"}),
  "a line added to the LicenseRef text: it names the GPL, so it adds something: unclear")
T("33i-dep5-copyright-line-added", "skipped", pin_tree(**{".reuse/dep5": DEP5_PIN.replace("Copyright: unknown\n", "Copyright: unknown\n These files may not be redistributed.\n")}),
  "a continuation line added to the Copyright of the entry for the files: it withholds permission (the first kind)")
T("33j-root-crlf", "skipped", pin_tree(**{R: crlf(ROOT_PIN)}), "the root README with CRLF: " + DECISION, basis="decision")
T("33k-main-crlf", "skipped", pin_tree(**{MAIN: crlf(PIN_MAIN)}), "the program with CRLF, its three header comments too: " + DECISION, basis="decision")
T("33l-ref-crlf", "skipped", pin_tree(**{"LICENSES/LicenseRef-in-text-file.txt": crlf(REF_PIN)}), "the LicenseRef text with CRLF: " + DECISION, basis="decision")
T("33m-dep5-crlf", "skipped", pin_tree(**{".reuse/dep5": crlf(DEP5_PIN)}), "dep5 with CRLF: decision M4-T8e, item 6 (LF only; the words take it)", basis="decision")
T("33n-root-bom", "skipped", pin_tree(**{R: "﻿" + ROOT_PIN}), "the root README with a BOM: " + DECISION, basis="decision")
T("33o-java-bom", "skipped", pin_tree(**{JR: "﻿" + JAVA_PIN}), "java/README.md with a BOM: " + DECISION, basis="decision")
T("33p-ref-bom", "skipped", pin_tree(**{"LICENSES/LicenseRef-in-text-file.txt": "﻿" + REF_PIN}), "the LicenseRef text with a BOM: " + DECISION, basis="decision")
T("33q-root-no-final-newline", "skipped", pin_tree(**{R: ROOT_PIN.rstrip("\n")}), "the root README without its last line break: " + DECISION, basis="decision")
T("33r-set-trailing-space", "skipped", pin_tree(**{SR: SET_PIN.replace("Note: Only", "Note:  Only")}), "a space added in the set's README: " + DECISION, basis="decision")

# ---- 34. a reviewed text in another place ----------------------------------------------------------------------------------------
T("34a-root-readme-in-set", "skipped", pin_tree(**{S + "/README.md": "@pin/README.md"}),
  "the root README's bytes in the set's directory: line 51 gives the GPL to a share of a directory that holds the files (case 1 is at the root only)")
T("34b-root-readme-as-java", "skipped", pin_tree(**{JR: "@pin/README.md"}), "the root README's bytes as java/README.md: case 1 is at the root only")
T("34c-root-readme-as-notice", "taken", pin_tree(**{"NOTICE": "@pin/README.md"}), "case 1 in a NOTICE at the root, as in its README",
  record=[(R, 51, CASE1), ("NOTICE", 51, CASE1)], reads=["NOTICE", R])
T("34d-root-readme-as-copyright", "taken", pin_tree(**{"COPYRIGHT": "@pin/README.md"}), "case 1 in a COPYRIGHT file at the root",
  record=[("COPYRIGHT", 51, CASE1)], reads=["COPYRIGHT"])
T("34e-root-readme-as-root-pom", "skipped", pin_tree(**{"pom.xml": "@pin/README.md"}),
  "the package metadata contradicts wherever it names such a license (the GPL, line 51)")
T("34f-root-readme-as-set-gradle", "skipped", pin_tree(**{S + "/build.gradle": "@pin/README.md"}), "the package metadata names the GPL")
T("34g-nasa-as-set-readme", "skipped", {SR: NASA}, "the NASA comment's bytes as the set's README, under the MIT: it names the Apache License for "
  "Symbolic Pathfinder and this file")
T("34h-unknown-as-set-readme", "skipped", {SR: "unknown"}, "the bytes of the reviewed by-path value `unknown` as the set's README: what "
  "it says is unknown cannot be told (the license, for all the words show): unclear")
T("34i-set-readme-as-root-readme", "taken", pin_tree(**{R: "@pin/jpf-regression-README.txt"}), "the set's README's bytes at the root: they name nothing")

# ---- 35. a reviewed text under another covering license --------------------------------------------------------------------------
NOAPACHE = lambda files: {k: v for k, v in files.items() if k != S + "/LICENSE.Apache-2.0.txt"}
T("35a-pin-readmes-mit", "skipped", NOAPACHE(PIN_SET), "under the MIT: the root README's SPDX line gives Apache-2.0 to the whole tree")
T("35b-pin-header-mit", "skipped", {MAIN: PIN_MAIN}, "under the MIT: the header names the Apache License")
T("35c-java-readme-isc", "skipped", {S + "/LICENSE": "@ISC.txt", JR: "@pin/java-README.md"}, "under the ISC: java/README.md gives Apache-2.0 to java/")
T("35d-pin-all-mit", "skipped", NOAPACHE(pin_tree()), "4b's tree under the MIT")
T("35e-pin-apache-and-mit", "taken", pin_tree(**{S + "/LICENSE-MIT": "@MIT.txt"}), "Apache-2.0 AND MIT cover the files: the SPDX lines name a "
  "covering license, line 51 is case 1, dep5's LicenseRef adds nothing", record=[(R, 51, CASE1), (".reuse/dep5", 0, REF)])
T("35f-pin-dep5-mit", "taken", {".reuse/dep5": "@pin/dep5", **REFS}, "dep5's entry for the files is LicenseRef-in-text-file, which adds nothing, "
  "whatever the covering license", record=[(".reuse/dep5", 0, REF)])

# ---- 36. the header --------------------------------------------------------------------------------------------------------------
T("36a-unicode-block-comment", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(PKG, PKG + "\\u002f\\u002a This file is under the GPL. \\u002a\\u002f\n")}),
  "javac reads the escapes first: a block comment of the header that names the GPL")
T("36b-unicode-line-comment", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(PKG, PKG + "\\u002f\\u002f This file is under the GPL.\n")}),
  "javac reads the escapes first: a line comment of the header that names the GPL")
T("36c-comment-after-import", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace("\npublic class Main", "\n/* This file is under the GPL. */\npublic class Main")}),
  "a comment between the import and the class is in the header: it names the GPL")
T("36d-javadoc-before-class", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace("\npublic class Main", "\n/** A program under the GPL. */\npublic class Main")}),
  "the class's doc comment comes before the type declaration: the header names the GPL")
T("36e-cr-ends-line-comment", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace(PKG, PKG[:-1] + "\r/* This file is under the GPL. */\n")}),
  "a CR ends the line comment for javac: then a block comment of the header names the GPL")
T("36f-comment-in-import", "skipped", pin_tree(**{MAIN: PIN_MAIN.replace("import org.", "import /* This file is under the GPL. */ org.")}),
  "a comment inside the import is in the header: it names the GPL")

# ---- 37. the by-path grammar and matching: a license on the allowlist that no covering file states (Apache-2.0 under the MIT) ----
def apache_para(pats):
    """A paragraph for the patterns with Apache-2.0, and the reviewed `Copyright` value, so that only the license decides."""
    return "Files: " + pats + "\nCopyright: unknown\nLicense: Apache-2.0\n"


for pid, pats, why in [
        ("37a-star-java", "*.java", "Debian: * matches a slash"),
        ("37b-question-ext", "java/jpf-regression/ExA/Main.jav?", "Debian: ? matches one character"),
        ("37c-question-slash", "java/jpf-regression?ExA/Main.java", "Debian: ? matches a slash too"),
        ("37d-star-dir-star", "java/*/ExA/*", "the pattern matches the file"),
        ("37e-star-main", "*/Main.java", "the pattern matches the file at any depth"),
        ("37f-prefix-star", "java/jpf-regression/E*", "* matches across the slash: the file"),
        ("37g-license-file", "java/jpf-regression/LICENSE", "the license file is kept with the copy, a file to be copied (as the kept NOTICE, 12p)"),
        ("37h-dir-no-slash", "java/jpf-regression", "the pattern names a directory that holds the files"),
        ("37i-star", "*", "every file"),
        ("37j-two-on-a-line", "c/* java/jpf-regression/ExA/Main.java", "the second pattern of the line matches"),
        ("37k-tab", "c/*\tjava/*", "a tab separates the patterns"),
        ("37l-dir-star-slash", "java/jpf-regression/*/", "names the directory ExA, which holds the file"),
        ("37m-double-star", "**/Main.java", "* matches anything"),
        ("37n-scattered-stars", "j*a/j*n/E*A/M*n.j*a", "each * matches within and across components")]:
    T(pid, "skipped", {".reuse/dep5": dep5(apache_para(pats))}, "an entry for a file to be copied gives Apache-2.0, which no covering file "
      "states (" + why + ")")
T("37o-debian-copyright-star", "skipped", {"debian/copyright": dep5(apache_para("*"))}, "debian/copyright: an entry for every file gives Apache-2.0")
T("37p-dep5-continuation-pattern", "skipped", {".reuse/dep5": dep5("Files: c/*\n java/jpf-regression/ExA/*\nCopyright: unknown\nLicense: Apache-2.0\n")},
  "a pattern on a continuation line of Files matches the file")
T("37q-dep5-ref-gpl-text", "skipped", {".reuse/dep5": dep5("Files: java/*/ExA/*\nCopyright: unknown\nLicense: LicenseRef-gpl\n"), **GPLREF},
  "the entry's LicenseRef stands for a GPL text: it does not add nothing")
T("37r-dep5-field-case", "skipped", {".reuse/dep5": dep5("files: java/jpf-regression/*\ncopyright: unknown\nlicense: Apache-2.0\n")},
  "Debian's field names are case-insensitive: the entry for the files gives Apache-2.0 (or it cannot be told: unclear)")
T("37s-dep5-whitespace-line", "skipped", {".reuse/dep5": dep5("Files: java/jpf-regression/*\nCopyright: unknown\n \nLicense: Apache-2.0\n")},
  "a whitespace-only line: the entry for the files gives Apache-2.0, or it cannot be told whether it ends there: unclear")
T("37t-dep5-header-license", "skipped", {".reuse/dep5": "Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/\nLicense: Apache-2.0\n"},
  "Debian: the header's License is the license of the whole package, the tree")
T("37u-dep5-second-file-paragraph", "skipped", {".reuse/dep5": dep5(para("c/*", "MIT").replace("someone", "unknown"), apache_para("java/jpf-regression/ExA/Main.java"))},
  "every matching paragraph counts")
REUSE_HEAD = "version = 1\n\n[[annotations]]\n"
for pid, where, body, why in [
        ("37v-reuse-double-star", "", 'path = "java/**/Main.java"\nSPDX-License-Identifier = "Apache-2.0"\n', "REUSE: ** matches across directories"),
        ("37w-reuse-in-java", "java/", 'path = "jpf-regression/ExA/Main.java"\nSPDX-License-Identifier = "Apache-2.0"\n', "a REUSE.toml between the root and the files"),
        ("37x-reuse-array", S + "/", 'path = ["c/*", "ExA/*.java"]\nSPDX-License-Identifier = "Apache-2.0"\n', "the second path of the array"),
        ("37y-reuse-literal", "", "path = 'java/**'\nSPDX-License-Identifier = 'Apache-2.0'\n", "TOML literal strings"),
        ("37z-reuse-multiline-array", "", 'path = [\n  "c/**",\n  "java/**",\n]\nSPDX-License-Identifier = "Apache-2.0"\n', "a multi-line array"),
        ("37za-reuse-precedence", "", 'path = "java/**"\nprecedence = "closest"\nSPDX-License-Identifier = "Apache-2.0"\n', "every matching annotation counts, whatever its precedence"),
        ("37zb-reuse-and", "", 'path = "java/**"\nSPDX-License-Identifier = "MIT AND Apache-2.0"\n', "the expression names Apache-2.0"),
        ("37zc-reuse-second-annotation", "", 'path = "c/**"\nSPDX-License-Identifier = "MIT"\n\n[[annotations]]\npath = "java/**"\nSPDX-License-Identifier = "Apache-2.0"\n',
         "the second annotation is for the files")]:
    T(pid, "skipped", {where + "REUSE.toml": REUSE_HEAD + body}, "an annotation for the files gives Apache-2.0 (" + why + ")")
T("37zd-reuse-spaced-table", "skipped", {"REUSE.toml": 'version = 1\n\n[[ annotations ]]\npath = "java/**"\nSPDX-License-Identifier = "Apache-2.0"\n'},
  "TOML allows spaces in the table header: an annotation for the files gives Apache-2.0")
T("37ze-reuse-quoted-key", "skipped", {"REUSE.toml": REUSE_HEAD + '"path" = "java/**"\n"SPDX-License-Identifier" = "Apache-2.0"\n'},
  "TOML quoted keys are the same keys: an annotation for the files gives Apache-2.0")
T("37zf-reuse-inline-tables", "skipped", {"REUSE.toml": 'version = 1\nannotations = [{ path = "java/**", SPDX-License-Identifier = "Apache-2.0" }]\n'},
  "TOML: an array of inline tables is the same array of tables: an annotation for the files gives Apache-2.0")
T("37zg-reuse-ref-gpl-text", "skipped", {"REUSE.toml": REUSE_HEAD + 'path = "java/**"\nSPDX-License-Identifier = "LicenseRef-gpl"\n', **GPLREF},
  "the annotation's LicenseRef stands for a GPL text")
T("37zh-dot-license-apache", "skipped", {MAIN + ".license": "SPDX-License-Identifier: Apache-2.0\n"}, "the program's .license file gives Apache-2.0")
T("37zj-dot-license-two-ids", "skipped", {MAIN + ".license": "SPDX-License-Identifier: MIT\nSPDX-License-Identifier: Apache-2.0\n"},
  "the program's .license file also gives Apache-2.0")
T("37zk-dot-license-no-space", "skipped", {MAIN + ".license": "SPDX-License-Identifier:Apache-2.0\n"}, "the program's .license file gives Apache-2.0")

# ---- 38. the search for the texts ------------------------------------------------------------------------------------------------
T("38a-commit-only-readme", "skipped", {}, "the commit holds a README of the set that gives the GPL to it (absent from the checkout)",
  commit={SR: "These programs are under the GPL.\n"})
T("38b-commit-only-dep5", "skipped", {}, "the commit holds .reuse/dep5 with an entry for the files that gives Apache-2.0", commit={".reuse/dep5": dep5(apache_para("java/*"))})
T("38c-commit-only-dot-license", "skipped", {}, "the commit holds the program's .license file, which gives Apache-2.0",
  commit={MAIN + ".license": "SPDX-License-Identifier: Apache-2.0\n"})
T("38d-commit-only-reuse", "skipped", {}, "the commit holds the set's REUSE.toml, which gives Apache-2.0 to the files",
  commit={S + "/REUSE.toml": REUSE_HEAD + 'path = "**"\nSPDX-License-Identifier = "Apache-2.0"\n'})
T("38e-commit-only-pom", "skipped", {}, "the commit holds the set's pom.xml, whose licenses name the GPL",
  commit={S + "/pom.xml": "<project><licenses><license><name>GPL-3.0-or-later</name></license></licenses></project>\n"})
T("38f-commit-only-ref-text", "skipped", {".reuse/dep5": dep5(para("java/jpf-regression/", "LicenseRef-gpl").replace("someone", "unknown"))},
  "the commit holds the LicenseRef text, a GPL text", commit={"LICENSES/LicenseRef-gpl.txt": "@GPL-3.0-stand-in.txt"})
for pid, name in [("38g-readme-markdown", "ReadMe.markdown"), ("38h-readme-bare", "README"), ("38i-readme-underscore", "readme_first.txt"),
                  ("38j-notice-txt", "NOTICE.txt"), ("38k-copyright-md", "Copyright.md"), ("38l-notice-hyphen", "notice-2019")]:
    T(pid, "skipped", {S + "/" + name: "These programs are under the GPL.\n"}, "a README, COPYRIGHT or NOTICE file (any case, an extension or "
      "a suffix) of the set gives the GPL to its directory")
T("38m-readme-in-task", "skipped", {S + "/ExA/README.md": "This program is under the GPL.\n"}, "a README in the program's own directory")
T("38n-gradle-kts", "skipped", {S + "/settings.gradle.kts": 'rootProject.name = "x" // licensed under the GPL\n'}, "Gradle metadata names the GPL")
T("38o-manifest", "skipped", {"java/MANIFEST.MF": "Manifest-Version: 1.0\nBundle-License: GPL-3.0-or-later\n"}, "a MANIFEST.MF's Bundle-License names the GPL")

# ---- 39. a comment in a REUSE.toml (round 5, this design's round 2) --------------------------------------------------------------
# Decision "M4-T8e", item 6: a REUSE.toml passes only as `version = 1` and `[[annotations]]` tables with four keys whose values are
# strings or arrays of strings; anything outside it makes the program unclear. A TOML comment is free text that no reviewed reading
# reads (item 4), and in 39c it states a choice (item 7). The words may take 39b and 39d (a by-path file contradicts through its
# entries), so these carry basis="decision"; 39z is the same tree as 39a without the comment, which the words and the decision take.
RH = 'version = 1\n\n[[annotations]]\npath = "java/jpf-regression/**"\n'
DECISION6 = "a comment is outside the closed REUSE.toml grammar, and its words have no reviewed reading (decision M4-T8e, items 4 and 6)"
T("39z-reuse-covering-control", "taken", {"REUSE.toml": RH + 'SPDX-License-Identifier = "MIT"\n'},
  "control: the root REUSE.toml's annotation for the files gives the covering license, and nothing else")
T("39a-reuse-comment-in-annotation", "skipped", {"REUSE.toml": RH + '# Some of these programs are under the GPL-3.0-only.\nSPDX-License-Identifier = "MIT"\n'},
  "a comment inside the annotation for the files gives the GPL to some of them: " + DECISION6, basis="decision")
T("39b-reuse-comment-before-annotation", "skipped", {"REUSE.toml": 'version = 1\n# The programs in java/jpf-regression/ are under the GPL-3.0-only.\n\n'
                                                                 '[[annotations]]\npath = "java/jpf-regression/**"\nSPDX-License-Identifier = "MIT"\n'},
  "a comment line before the annotation gives the GPL to the set's directory: " + DECISION6, basis="decision")
T("39c-reuse-inline-comment-choice", "skipped", {"REUSE.toml": RH + 'SPDX-License-Identifier = "MIT" # or, at your choice, the ISC\n'},
  "an inline comment states a choice for the files (item 7: unclear): " + DECISION6, basis="decision")
T("39d-reuse-set-comment-only", "skipped", {S + "/REUSE.toml": 'version = 1\n# These programs are under the GPL-3.0-only.\n'},
  "the set's REUSE.toml holds only a comment that gives the GPL to its programs: " + DECISION6, basis="decision")
T("39e-reuse-comment-in-array", "skipped", {"REUSE.toml": 'version = 1\n\n[[annotations]]\npath = [\n  "java/jpf-regression/**", # the GPL-3.0-only for these\n]\n'
                                                        'SPDX-License-Identifier = "MIT"\n'},
  "a comment inside the annotation's path array gives the GPL to the files: " + DECISION6, basis="decision")
