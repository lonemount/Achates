"""The reviewer's reading of each text of rule 3 that the pin needs (M4-T8e, the reviewer step, part 2; docs/reviews/M4-T8e.md).

Decision "M4-T8e", item 4: a reading holds, for each statement of its text that names a license (by identifier, name, URL or text)
or is one of the two kinds, its line, its words, the headings, labels or cells it is read with, the identifiers it names, what it
gives the license to, whether it is one of the two kinds and whether it states a choice; for a LicenseRef text, whether it adds
nothing; and where the text was read. A statement that a reading does not list names nothing. This file is the reviewer's own
reading of the eight texts, made from the texts under texts/pin/ (SV-Benchmarks at the pin) and the words of
docs/promise/licenses.md (v3), rule 3; summary 8.5 of docs/notes/promise-v3-summary.md agrees with it where it says.

`judge(table)` compares it with the product's table (`achates.license.ReviewedReadings.all()`, dumped by tools/Adapt8d.java):
the same texts (by SHA-256 of the exact bytes, computed here from texts/pin and not taken from the product), of the same kind, from
the same place; each text's hash is that of the product's copy; and the same statements. Statements are compared by line, by
identifiers (as a set), target, the two flags and the context exactly, and by words after the comment markers and the white space
are taken out (where a statement's words start and end around a comment marker is the table's format, not a reading). Any change
of the table turns a line red until the reviewer reads the change (decision "M4-T8e", item 10).

The format is the product's (its field names and its names for the targets). A license that a statement names with no identifier
on the allowlist is written as the product writes it ("GPL").

M7-T1b (the reviewer step, round 1; docs/reviews/M7-T1b.md): JAR_READINGS is the reviewer's reading of the fifteen texts of rule 3 that
the seven jars of realworld/libs.toml hold (docs/notes/m7-t1-libraries.md section 4), made from the reviewer's own extraction of the
fetched jars (tests/fixtures/review/M7-T1b/texts/jars/, each jar checked against its pinned SHA-256) and the same words. A reading
there is "read" at the jar's URL, with the commit "jar SHA-256 <the jar's>", at the entry's path, line 1.
"""
import hashlib
import os
import re

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
UPSTREAM = "https://gitlab.com/sosy-lab/benchmarking/sv-benchmarks"
COMMIT = "4722a2aeea224f89669edb1d4eba8a9bb8324f4c"
MAIN = "java/jpf-regression/ExSymExe1_false/Main.java"


def pin(name):
    with open(os.path.join(HERE, "texts", "pin", name), encoding="utf-8", newline="") as f:
        return f.read()


def texts():
    """The eight texts, exact, from texts/pin: the header comments are spans of header.txt (lines 1 to 24 of a Main.java of the
    set; every one of the 104 has these comments, and line 26 `// package gov.nasa.jpf.symbc;`), from the opening delimiter to the
    closing one; the by-path value is dep5's `Copyright` of the paragraph for java/jpf-regression/ (line 166) as written."""
    h = pin("header.txt")
    e1 = h.index("*/") + 2
    s2 = h.index("/*", e1)
    e2 = h.index("*/", s2) + 2
    dep5 = pin("dep5").split("\n")
    assert dep5[165] == "Copyright: unknown", dep5[165]
    return {"root": pin("README.md"), "java": pin("java-README.md"), "set": pin("jpf-regression-README.txt"), "origin": h[:e1],
            "nasa": h[s2:e2], "package": "// package gov.nasa.jpf.symbc;", "ref": pin("LicenseRef-in-text-file.txt"),
            "copyright": dep5[165][len("Copyright: "):]}


def S(line, words, ids, target, context=()):
    return dict(line=line, words=words, identifiers=ids, target=target, context=list(context), restricted=False, choice=False)


SPDX = "SPDX-License-Identifier: Apache-2.0"
LINE51 = "Most of the programs are under an open-source license such as Apache 2.0 or GPL."

# (key, kind, upstream path, line where the text starts, statements, adds nothing)
READINGS = [
    ("root", "PROSE", "README.md", 1, [
        # In the HTML comment at the top, under no heading: a line with no subject, so the README's directory, the whole tree.
        S(7, SPDX, ["Apache-2.0"], "PLACE"),
        # Case 1: the GPL to a share that "most" alone bounds, read with a title and two topic headings (summary 8.5). Lines 49 and
        # 50 name no license ("different licenses", "a file `LICENSE*.txt`"); line 28's "unknown architecture" is no license's.
        S(51, LINE51, ["Apache-2.0", "GPL"], "SHARE", ["# Collection of Verification Tasks", "## Repository Description", "### License"]),
    ], False),
    # Line 7 as the root's, for java/. Line 23 ("Program files must have a copyright header") and line 95 ("system calls are not
    # allowed") name no license and withhold no permission to copy, modify or redistribute.
    ("java", "PROSE", "java/README.md", 1, [S(7, SPDX, ["Apache-2.0"], "PLACE")], False),
    # Where the programs come from; no license.
    ("set", "PROSE", "java/jpf-regression/README.txt", 1, [], False),
    # Where the benchmark comes from (a repository URL, a branch, a directory, a date); no license.
    ("origin", "HEADER", MAIN, 1, [], False),
    # The Apache notice. "All rights reserved" in the copyright notice is not one of the two kinds, and neither is the notice of a
    # license that a covering file states (rule 3). Every sentence after the first names the Apache License by the name the first
    # gives it, "the License"; the header contradicts wherever it names such a license, so each is a statement of the reading.
    ("nasa", "HEADER", MAIN, 8, [
        S(6, "Symbolic Pathfinder (jpf-symbc) is licensed under the Apache License, Version 2.0 (the \"License\"); you may not use this "
             "file except in compliance with the License.", ["Apache-2.0"], "PLACE"),
        S(8, "You may obtain a copy of the License at http://www.apache.org/licenses/LICENSE-2.0.", ["Apache-2.0"], "PLACE"),
        S(12, "Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an "
              "\"AS IS\" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.", ["Apache-2.0"], "PLACE"),
        S(15, "See the License for the specific language governing permissions and limitations under the License.", ["Apache-2.0"], "PLACE"),
    ], False),
    # The package line, commented out; no license.
    ("package", "HEADER", MAIN, 26, [], False),
    # The words' own example of a text that adds nothing (rule 3).
    ("ref", "LICENSE_REF", "LICENSES/LicenseRef-in-text-file.txt", 1, [], True),
    # The holder is unknown, not the license; no license, no withholding.
    ("copyright", "BY_PATH_VALUE", ".reuse/dep5", 166, [], False),
]


# M7-T1b: the jars the fifteen texts were read in (realworld/libs.toml's url and sha256 of each).
JARS = os.path.join(os.path.dirname(HERE), "M7-T1b", "texts", "jars")
JAR = {
    "codec": ("https://repo1.maven.org/maven2/commons-codec/commons-codec/1.23.0/commons-codec-1.23.0.jar",
              "47504a3ce71d73a1b0af07675546b8d8c5af87f82ef12b6381f9eb3c17dd5a5b"),
    "lang3": ("https://repo1.maven.org/maven2/org/apache/commons/commons-lang3/3.21.0/commons-lang3-3.21.0.jar",
              "a2af247ec4db6eb8947e18e23e0433e4871a7c5d0a40e1f92e46ede54ae1defe"),
    "joda": ("https://repo1.maven.org/maven2/joda-time/joda-time/2.15.0/joda-time-2.15.0.jar",
             "6bbe1302e5bec0f03eb7e7442334b475bb225361a5498369d6a0a9a472630c33"),
    "numbers-core": ("https://repo1.maven.org/maven2/org/apache/commons/commons-numbers-core/1.3/commons-numbers-core-1.3.jar",
                     "b0044350c733ed8604be101170edbae434950e3d2d21864ad228948a9daaaec8"),
    "numbers-fraction": ("https://repo1.maven.org/maven2/org/apache/commons/commons-numbers-fraction/1.3/commons-numbers-fraction-1.3.jar",
                         "4be42795295b617a9ef74690e9ebff72ecdd03329e503496b4752f0179eba7c0"),
    "lets-plot-commons": ("https://repo1.maven.org/maven2/org/jetbrains/lets-plot/commons-jvm/4.11.0/commons-jvm-4.11.0.jar",
                          "3dc58dcc46a73b3814f9eca496b8affaf3104afc945c4bb3c32e49d1a0c35847"),
}
APACHE_URL = "Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt"


def pom_header(url):
    """The Apache notice in the comment that opens a Commons pom.xml (lines 3 to 16). Its first two sentences (lines 3 to 5) name no license:
    "contributor license agreements" are the ASF's agreements with its contributors, not a license of the files by identifier, name, URL or
    text, and the NOTICE file is pointed to for copyright ownership; the table lists them as one statement with no identifier, which is
    the same as not listing them (it passes wherever it is applied), and the reviewer reads it so. Every sentence after them names the
    Apache License by its name, its URL or "the License" (as the NASA notice above): each a statement. "you may not use this file except
    in compliance with the License" is the notice of a license that a covering file states, not a withholding (rule 3)."""
    return [
        S(3, "Licensed to the Apache Software Foundation (ASF) under one or more contributor license agreements. See the NOTICE file "
             "distributed with this work for additional information regarding copyright ownership.", [], "PLACE"),
        S(6, "The ASF licenses this file to You under the Apache License, Version 2.0 (the \"License\"); you may not use this file except in "
             "compliance with the License.", ["Apache-2.0"], "PLACE"),
        S(8, "You may obtain a copy of the License at " + url, ["Apache-2.0"], "PLACE"),
        S(12, "Unless required by applicable law or agreed to in writing, software distributed under the License is distributed on an "
              "\"AS IS\" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.", ["Apache-2.0"], "PLACE"),
        S(15, "See the License for the specific language governing permissions and limitations under the License.", ["Apache-2.0"], "PLACE"),
    ]


JODA_HEADING = "= NOTICE file corresponding to section 4d of the Apache License Version 2.0 ="
# (key, kind, file under JARS, jar, entry path, statements). Read: every line of the NOTICE files; every attribute of the manifests, with
# their continuation lines joined; every element, attribute value and comment of the poms (the comments and the project metadata in full,
# the build sections by a search for license words, names and URLs, every hit read in place).
JAR_READINGS = [
    # Bundle-License names Apache-2.0 by its URL. Include-Resource names the license *files* by path (META-INF/LICENSE.txt=LICENSE.txt),
    # not a license; the description, the vendor, the doc URL and the package lists name none.
    ("codec-manifest", "METADATA", "codec.MANIFEST.MF", "codec", "META-INF/MANIFEST.MF", [S(18, APACHE_URL, ["Apache-2.0"], "PLACE")]),
    # A copyright notice and "This product includes software developed at The Apache Software Foundation (https://www.apache.org/)":
    # the foundation's URL is no license's.
    ("codec-notice", "PROSE", "codec.NOTICE.txt", "codec", "META-INF/NOTICE.txt", []),
    # The header; no <licenses> (the parent's is not in the jar). resourceExcludes (line 143) names files; the RAT excludes name paths.
    ("codec-pom", "METADATA", "codec.pom.xml", "codec", "META-INF/maven/commons-codec/commons-codec/pom.xml",
     pom_header("https://www.apache.org/licenses/LICENSE-2.0")),
    ("lang3-manifest", "METADATA", "lang3.MANIFEST.MF", "lang3", "META-INF/MANIFEST.MF", [S(22, APACHE_URL, ["Apache-2.0"], "PLACE")]),
    ("lang3-notice", "PROSE", "lang3.NOTICE.txt", "lang3", "META-INF/NOTICE.txt", []),
    ("lang3-pom", "METADATA", "lang3.pom.xml", "lang3", "META-INF/maven/org.apache.commons/commons-lang3/pom.xml",
     pom_header("https://www.apache.org/licenses/LICENSE-2.0")),
    # "Bundle-License: Apache 2.0": the name.
    ("joda-manifest", "METADATA", "joda.MANIFEST.MF", "joda", "META-INF/MANIFEST.MF", [S(4, "Bundle-License: Apache 2.0", ["Apache-2.0"], "PLACE")]),
    # Line 2, framed by lines of "=" as the file's heading, names the Apache License by its name. The sentence below it (lines 4 and 5)
    # is read with that heading and names what it names (rule 3: "It is read with the headings ... above it ..., and it names what they
    # name"); the heading names a license, not only a topic, so it adds Apache-2.0 to the sentence.
    ("joda-notice", "PROSE", "joda.NOTICE.txt", "joda", "META-INF/NOTICE.txt", [
        S(2, JODA_HEADING, ["Apache-2.0"], "PLACE"),
        S(4, "This product includes software developed by Joda.org (https://www.joda.org/).", ["Apache-2.0"], "PLACE", [JODA_HEADING])]),
    # <licenses>: the name and the URL of the one license, each read with its element labels; <distribution>repo</distribution> names
    # none. No header comment. Line 408 <include>LICENSE.txt</include> names a file; line 833 <report>licenses</report> a site report.
    ("joda-pom", "METADATA", "joda.pom.xml", "joda", "META-INF/maven/joda-time/joda-time/pom.xml", [
        S(19, "<name>Apache License, Version 2.0</name>", ["Apache-2.0"], "PLACE", ["<licenses>", "<license>"]),
        S(20, "<url>https://www.apache.org/licenses/LICENSE-2.0.txt</url>", ["Apache-2.0"], "PLACE", ["<licenses>", "<license>"])]),
    ("numbers-core-manifest", "METADATA", "numbers-core.MANIFEST.MF", "numbers-core", "META-INF/MANIFEST.MF",
     [S(18, APACHE_URL, ["Apache-2.0"], "PLACE")]),
    # The same bytes in -fraction's jar; read at core's.
    ("numbers-notice", "PROSE", "numbers-core.NOTICE", "numbers-core", "META-INF/NOTICE", []),
    ("numbers-core-pom", "METADATA", "numbers-core.pom.xml", "numbers-core", "META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml",
     pom_header("http://www.apache.org/licenses/LICENSE-2.0")),
    ("numbers-fraction-manifest", "METADATA", "numbers-fraction.MANIFEST.MF", "numbers-fraction", "META-INF/MANIFEST.MF",
     [S(18, APACHE_URL, ["Apache-2.0"], "PLACE")]),
    ("numbers-fraction-pom", "METADATA", "numbers-fraction.pom.xml", "numbers-fraction",
     "META-INF/maven/org.apache.commons/commons-numbers-fraction/pom.xml", pom_header("http://www.apache.org/licenses/LICENSE-2.0")),
    # "Manifest-Version: 1.0" and two empty lines (the same bytes in datamodel's jar).
    ("lets-plot-manifest", "METADATA", "lets-plot-commons.MANIFEST.MF", "lets-plot-commons", "META-INF/MANIFEST.MF", []),
]


def jar_text(name):
    with open(os.path.join(JARS, name), "rb") as f:
        return f.read()


def plain(words):
    """Words without comment markers and with white space collapsed: where a statement starts around a marker is the table's format."""
    w = re.sub(r"(?m)^\s*(?:/\*+|//|\*+(?!/))", " ", words)
    w = re.sub(r"(?m)\*/\s*$", " ", w)
    return " ".join(w.split())


def judge(table, say):
    """Compare the product's table with READINGS; `say(kind, message)` prints a check line. Returns the number of checks."""
    want = {}
    t = texts()
    for key, kind, path, line, stmts, adds in READINGS:
        h = hashlib.sha256(t[key].encode("utf-8")).hexdigest()
        want[(h, kind)] = (key, path, line, stmts, adds, UPSTREAM, COMMIT)
    for key, kind, name, jar, path, stmts in JAR_READINGS:
        h = hashlib.sha256(jar_text(name)).hexdigest()
        want[(h, kind)] = (key, path, 1, stmts, False, JAR[jar][0], "jar SHA-256 " + JAR[jar][1])
    got = {}
    for r in table:
        got[(r.get("hash"), r.get("kind"))] = r
    checks = 0
    for (h, kind), (key, path, line, stmts, adds, upstream, commit) in want.items():
        checks += 1
        r = got.get((h, kind))
        if r is None:
            say("FAIL", "reading %s: the table has no %s reading for SHA-256 %s" % (key, kind, h))
            continue
        bad = []
        if r.get("@sha256") != h:
            bad.append("its copy's SHA-256 is %s" % r.get("@sha256"))
        for field, value in (("upstream", upstream), ("commit", commit), ("path", path), ("sourceLine", line), ("addsNothing", adds)):
            if r.get(field) != value:
                bad.append("%s %r, the reviewer reads %r" % (field, r.get(field), value))
        mine = {s["line"]: s for s in stmts}
        theirs = {s.get("line"): s for s in r.get("statements", [])}
        for ln in sorted(set(mine) | set(theirs)):
            a, b = mine.get(ln), theirs.get(ln)
            if b is None:
                bad.append("no statement at line %d (%s): \"%s\"" % (ln, ", ".join(a["identifiers"]), a["words"][:90]))
            elif a is None:
                bad.append("a statement at line %d that the reviewer reads as naming nothing: \"%s\"" % (ln, plain(b.get("words", ""))[:90]))
            else:
                for field in ("target", "restricted", "choice", "context"):
                    if b.get(field) != a[field]:
                        bad.append("line %d: %s %r, the reviewer reads %r" % (ln, field, b.get(field), a[field]))
                if sorted(b.get("identifiers", [])) != sorted(a["identifiers"]):
                    bad.append("line %d: identifiers %r, the reviewer reads %r" % (ln, b.get("identifiers"), a["identifiers"]))
                if plain(b.get("words", "")) != plain(a["words"]):
                    bad.append("line %d: words \"%s\", the reviewer reads \"%s\"" % (ln, plain(b.get("words", "")), a["words"]))
        if bad:
            say("FAIL", "reading %s (%s, %s): %s" % (key, kind, path, "; ".join(bad)))
        else:
            say("ok", "reading %s (%s, %s): %d statement(s), as the reviewer reads the text" % (key, kind, path, len(stmts)))
    checks += 1
    extra = [k for k in got if k not in want]
    if extra:
        say("FAIL", "readings: the table has %d reading(s) the reviewer has not read: %s" % (len(extra), extra))
    else:
        say("ok", "readings: the table has the %d texts the reviewer read, and no other" % len(want))
    return checks
