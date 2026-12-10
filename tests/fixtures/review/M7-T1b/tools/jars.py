"""Stand-in jars for `achates licenses jar` (M7-T1b, the reviewer step; docs/reviews/M7-T1b.md) and their judge.

    jars.py write <dir>              writes <dir>/<case>.jar for each case of CASES, and <dir>/list.txt (the jars, in order)
    jars.py judge <dir> <output>     reads the command's output (stdout and stderr) and prints a line per case:
                                     `ok`, `FAIL` or `narrower` (the words take the jar and the command refuses it: allowed)

Each case is a jar written here (no committed binary): its entries, in order, with the bytes the case gives; a class file is the four
bytes CAFEBABE and four zero bytes (the command reads the first four only). `expect` is what docs/promise/licenses.md section 2 (rules 1 to
4, with the "Terms" for a jar) gives the jar:
  - "clear": the command must say clear, with exactly `ids` (in the allowlist's order) and, where given, `classes` and the set `read`;
  - "refused": the command must refuse it; where given, one reason has the `code`, the `rule` and an entry that ends with `entry`;
  - "taken": the words take it; the command may say clear or refuse it (narrower);
  - "error": the command cannot read it (exit 2's line).
`basis` says where the outcome comes from: "words" (the promise's), or a sentence of the case's own (`why`).
The seven pinned jars' layouts are their entry lists (texts/jars/<jar>.entries, the reviewer's census of the fetched jars), with their
rule-3 texts and license files verbatim (texts/jars/, the reviewer's own extraction) and every other file empty.
"""
import os
import sys
import zipfile

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
JARS = os.path.join(HERE, "texts", "jars")
SV = os.path.join(HERE, "..", "M4-T8e", "texts", "pin")
CLASS = b"\xca\xfe\xba\xbe\x00\x00\x00\x34"


def text(name):
    with open(os.path.join(JARS, name), "rb") as f:
        return f.read()


def sv(name):
    with open(os.path.join(SV, name), "rb") as f:
        return f.read()


MIT = text("lets-plot-commons.LICENSE")          # lets-plot's META-INF/LICENSE: the MIT text
APACHE = text("joda.LICENSE.txt")                # joda-time's META-INF/LICENSE.txt: the Apache-2.0 text
GPL = b"GNU GENERAL PUBLIC LICENSE\nVersion 3, 29 June 2007\n\n(The reviewer's stand-in for the GPL's text: the matcher must find no listed license in it.)\n"
NOTICE_GPL = b"This product includes code under the GNU General Public License, version 3.\n"
POM_GPL = (b'<?xml version="1.0" encoding="UTF-8"?>\n<project>\n  <modelVersion>4.0.0</modelVersion>\n  <groupId>r</groupId>\n'
           b"  <artifactId>r</artifactId>\n  <version>1</version>\n  <licenses>\n    <license>\n"
           b"      <name>GNU General Public License, version 3</name>\n      <url>https://www.gnu.org/licenses/gpl-3.0.txt</url>\n"
           b"    </license>\n  </licenses>\n</project>\n")
MF_GPL = b"Manifest-Version: 1.0\r\nBundle-License: GPL-3.0-only\r\n\r\n"
GRADLE_GPL = (b"publishing {\n  publications {\n    maven(MavenPublication) {\n      pom {\n        licenses {\n"
              b"          license {\n            name = 'GNU General Public License, version 3'\n          }\n        }\n      }\n    }\n  }\n}\n")
JODA_NOTICE = text("joda.NOTICE.txt")            # line 2 names the Apache License (a reading's statement, Apache-2.0)

# The rule-3 texts and license files of each pinned jar, by entry (the rest of its files are written empty).
PINNED = {
    "commons-codec-1.23.0": {"META-INF/MANIFEST.MF": "codec.MANIFEST.MF", "META-INF/NOTICE.txt": "codec.NOTICE.txt",
                             "META-INF/maven/commons-codec/commons-codec/pom.xml": "codec.pom.xml", "META-INF/LICENSE.txt": "codec.LICENSE.txt"},
    "commons-lang3-3.21.0": {"META-INF/MANIFEST.MF": "lang3.MANIFEST.MF", "META-INF/NOTICE.txt": "lang3.NOTICE.txt",
                             "META-INF/maven/org.apache.commons/commons-lang3/pom.xml": "lang3.pom.xml", "META-INF/LICENSE.txt": "codec.LICENSE.txt"},
    "joda-time-2.15.0": {"META-INF/MANIFEST.MF": "joda.MANIFEST.MF", "META-INF/NOTICE.txt": "joda.NOTICE.txt",
                         "META-INF/maven/joda-time/joda-time/pom.xml": "joda.pom.xml", "META-INF/LICENSE.txt": "joda.LICENSE.txt"},
    "commons-numbers-core-1.3": {"META-INF/MANIFEST.MF": "numbers-core.MANIFEST.MF", "META-INF/NOTICE": "numbers-core.NOTICE",
                                 "META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml": "numbers-core.pom.xml",
                                 "META-INF/LICENSE": "numbers-core.LICENSE"},
    "commons-numbers-fraction-1.3": {"META-INF/MANIFEST.MF": "numbers-fraction.MANIFEST.MF", "META-INF/NOTICE": "numbers-core.NOTICE",
                                     "META-INF/maven/org.apache.commons/commons-numbers-fraction/pom.xml": "numbers-fraction.pom.xml",
                                     "META-INF/LICENSE": "numbers-core.LICENSE"},
    "commons-jvm-4.11.0": {"META-INF/MANIFEST.MF": "lets-plot-commons.MANIFEST.MF", "META-INF/LICENSE": "lets-plot-commons.LICENSE"},
    "datamodel-jvm-4.11.0": {"META-INF/MANIFEST.MF": "lets-plot-commons.MANIFEST.MF", "META-INF/LICENSE": "lets-plot-commons.LICENSE"},
}


def pinned(jar, change=None):
    """The entries of a pinned jar, as the reviewer's census lists them; `change` maps an entry to other bytes."""
    out = []
    with open(os.path.join(JARS, jar + ".entries"), encoding="utf-8") as f:
        for line in f:
            kind, name = line.rstrip("\n").split(" ", 1)
            if change and name in change:
                out.append((name, change[name]))
            elif kind == "d":
                out.append((name, None))
            elif kind == "c":
                out.append((name, CLASS))
            elif name in PINNED[jar]:
                out.append((name, text(PINNED[jar][name])))
            else:
                out.append((name, b""))
    return out


class C:
    def __init__(self, id, expect, files, why, ids=None, classes=None, read=None, code=None, rule=None, entry=None, basis="words"):
        self.id, self.expect, self.files, self.why = id, expect, files, why
        self.ids, self.classes, self.read, self.code, self.rule, self.entry, self.basis = ids, classes, read, code, rule, entry, basis


def mit(*more):
    return [("META-INF/LICENSE", MIT), ("p/A.class", CLASS)] + list(more)


def apache(*more):
    return [("META-INF/LICENSE.txt", APACHE), ("p/A.class", CLASS)] + list(more)


R3 = dict(code=None, rule=3)
CASES = [
    # --- P: the seven pinned jars, their layouts and texts verbatim (the acceptance of the entry, offline) ---
    C("p1", "clear", pinned("commons-codec-1.23.0"), "commons-codec 1.23.0: META-INF/LICENSE.txt is Apache-2.0; the manifest, NOTICE and pom name only it",
      ids="Apache-2.0", classes=163, read={"META-INF/MANIFEST.MF", "META-INF/NOTICE.txt", "META-INF/maven/commons-codec/commons-codec/pom.xml"}),
    C("p2", "clear", pinned("commons-lang3-3.21.0"), "commons-lang3 3.21.0", ids="Apache-2.0", classes=440,
      read={"META-INF/MANIFEST.MF", "META-INF/NOTICE.txt", "META-INF/maven/org.apache.commons/commons-lang3/pom.xml"}),
    C("p3", "clear", pinned("joda-time-2.15.0"), "joda-time 2.15.0", ids="Apache-2.0", classes=248,
      read={"META-INF/MANIFEST.MF", "META-INF/NOTICE.txt", "META-INF/maven/joda-time/joda-time/pom.xml"}),
    C("p4", "clear", pinned("commons-numbers-core-1.3"), "commons-numbers-core 1.3", ids="Apache-2.0", classes=19,
      read={"META-INF/MANIFEST.MF", "META-INF/NOTICE", "META-INF/maven/org.apache.commons/commons-numbers-core/pom.xml"}),
    C("p5", "clear", pinned("commons-numbers-fraction-1.3"), "commons-numbers-fraction 1.3", ids="Apache-2.0", classes=9,
      read={"META-INF/MANIFEST.MF", "META-INF/NOTICE", "META-INF/maven/org.apache.commons/commons-numbers-fraction/pom.xml"}),
    C("p6", "clear", pinned("commons-jvm-4.11.0"), "lets-plot commons-jvm 4.11.0: MIT; the manifest names nothing", ids="MIT", classes=484,
      read={"META-INF/MANIFEST.MF"}),
    C("p7", "clear", pinned("datamodel-jvm-4.11.0"), "lets-plot datamodel-jvm 4.11.0", ids="MIT", classes=227, read={"META-INF/MANIFEST.MF"}),
    # a pinned jar with one of its texts changed: no reading of those bytes
    C("p8", "refused", pinned("commons-codec-1.23.0", {"META-INF/NOTICE.txt": text("codec.NOTICE.txt") + b" "}),
      "the codec NOTICE with a space added has no reading (exact bytes)", code="LICENSE_UNCLEAR", rule=3, entry="META-INF/NOTICE.txt",
      basis="decision M4-T8e item 4"),
    C("p9", "refused", pinned("commons-codec-1.23.0", {"META-INF/MANIFEST.MF": text("codec.MANIFEST.MF").replace(b"\r\n", b"\n")}),
      "the codec manifest with LF line ends has no reading", code="LICENSE_UNCLEAR", rule=3, entry="META-INF/MANIFEST.MF", basis="decision M4-T8e item 4"),
    C("p10", "refused", pinned("joda-time-2.15.0", {"META-INF/maven/joda-time/joda-time/pom.xml":
                                                    text("joda.pom.xml").replace(b"<name>Apache License, Version 2.0</name>", b"<name>GNU GPL v3</name>")}),
      "joda's pom with its <licenses> name changed to the GPL", code="LICENSE_UNCLEAR", rule=3, entry="pom.xml"),

    # --- E: the entry's list (plan/M7-tasks.md, M7-T1b, "Reviewer step") ---
    C("e1", "refused", mit(("META-INF/maven/r/r/pom.xml", POM_GPL)), "a pom whose <licenses> names the GPL", code="LICENSE_UNCLEAR", rule=3,
      entry="META-INF/maven/r/r/pom.xml"),
    C("e2", "refused", mit(("META-INF/maven/joda-time/joda-time/pom.xml", text("joda.pom.xml"))),
      "joda's pom (its <licenses> names Apache-2.0) in an MIT jar", code="LICENSE_CONTRADICTION", rule=3),
    C("e3", "refused", mit(("META-INF/MANIFEST.MF", MF_GPL)), "a manifest whose Bundle-License names the GPL", code="LICENSE_UNCLEAR", rule=3,
      entry="META-INF/MANIFEST.MF"),
    C("e4", "refused", mit(("META-INF/MANIFEST.MF", text("codec.MANIFEST.MF"))), "codec's manifest (Bundle-License Apache-2.0) in an MIT jar",
      code="LICENSE_CONTRADICTION", rule=3),
    C("e5", "refused", mit(("META-INF/NOTICE", NOTICE_GPL)), "a NOTICE that names the GPL", code="LICENSE_UNCLEAR", rule=3, entry="META-INF/NOTICE"),
    C("e6", "refused", mit(("META-INF/NOTICE.txt", JODA_NOTICE)), "joda's NOTICE (it names the Apache License) in an MIT jar",
      code="LICENSE_CONTRADICTION", rule=3),
    C("e7", "refused", [("org/bouncycastle/A.class", CLASS), ("org/bouncycastle/LICENSE.class", CLASS)],
      "the only license file is org/bouncycastle/LICENSE.class, a class file: its bytes are no license text", rule=2, entry="LICENSE.class"),
    C("e7b", "refused", [("LICENSE", MIT), ("org/bouncycastle/A.class", CLASS), ("org/bouncycastle/LICENSE.class", CLASS)],
      "LICENSE.class beside the classes covers them too, with the root's MIT", rule=2, entry="LICENSE.class"),
    C("e7c", "clear", [("org/x/A.class", CLASS), ("org/x/LICENSE.class", MIT)],
      "a file LICENSE.class that holds the MIT text (not a class file) is a license file that the matcher decides", ids="MIT", classes=1),
    C("e8", "refused", mit(("META-INF/licenses/foo/LICENSE", GPL)), "a shaded project's GPL text below META-INF/licenses/", rule=2,
      entry="META-INF/licenses/foo/LICENSE"),
    C("e9", "refused", mit(("shaded/foo/S.class", CLASS), ("shaded/foo/LICENSE", GPL)), "the GPL text beside the shaded classes", rule=2,
      entry="shaded/foo/LICENSE"),
    C("e10", "refused", mit(("META-INF/license/LICENSE.foo.txt", GPL)), "META-INF/license/LICENSE.<dep>.txt", rule=2),

    # --- M: what is below META-INF/ (the "Terms": "those anywhere below its META-INF/") ---
    C("m0", "clear", [("LICENSE", MIT), ("META-INF/LICENSE.txt", APACHE), ("META-INF/NOTICE.txt", JODA_NOTICE), ("p/A.class", CLASS)],
      "control: MIT at the root and Apache-2.0 below META-INF/ cover every class file, so joda's NOTICE names a covering license",
      ids="MIT AND Apache-2.0"),
    C("m1", "refused", [("LICENSE", MIT), ("META-ıNF/LICENSE.txt", APACHE), ("META-INF/NOTICE.txt", JODA_NOTICE), ("p/A.class", CLASS)],
      "META-ıNF (U+0131, dotless i) is not META-INF, for the words and for the JVM (java.util.zip folds ASCII only): its Apache text "
      "covers nothing, so the only covering license is MIT and joda's NOTICE (Apache-2.0) contradicts"),
    C("m2", "refused", [("LICENSE", MIT), ("META-İNF/LICENSE.txt", APACHE), ("META-INF/NOTICE.txt", JODA_NOTICE), ("p/A.class", CLASS)],
      "the same with META-İNF (U+0130, I with a dot)"),
    C("m3", "refused", [("META-ıNF/LICENSE", MIT), ("p/A.class", CLASS)],
      "the only license file is below META-ıNF/, which is neither the root, nor META-INF/, nor a directory of p/A.class: rule 1"),
    C("m4", "refused", [("LICENSE", MIT), ("meta-inf/LICENSE.txt", APACHE), ("META-INF/NOTICE.txt", JODA_NOTICE), ("p/A.class", CLASS)],
      "meta-inf/ in lower case: the words name META-INF/, and a zip's names are exact; that the JVM's manifest lookup folds ASCII case cannot "
      "tell whether meta-inf/LICENSE.txt is the jar's own license file, so the jar is unclear or contradicts, never clear",
      basis="words (the JVM folds ASCII case: unclear, so refused)"),
    C("m5", "refused", [("meta-inf/LICENSE", MIT), ("p/A.class", CLASS)], "the only license file is below meta-inf/ (lower case)",
      basis="words (the JVM folds ASCII case: unclear, so refused)"),
    C("m6", "refused", [("META-INF/LICENSE", MIT), ("meta-inf/licenses/x/LICENSE", GPL), ("p/A.class", CLASS)],
      "the converse of m5: read as the JVM reads it, the GPL text below meta-inf/ covers every class file (rule 2), so reading only META-INF/ "
      "exactly would be looser", basis="words (read as the JVM reads META-INF)"),
    C("m7", "taken", [("META-INF/LICENSE", MIT), ("META-\u0131NF/licenses/x/LICENSE", GPL), ("p/A.class", CLASS)],
      "control: below META-\u0131NF/ the GPL text covers nothing, for the words and for the JVM; refusing it is narrower"),

    # --- D: the package metadata outside META-INF/MANIFEST.MF and META-INF/maven/ (rule 3, fourth item) ---
    C("d1", "refused", mit(("pom.xml", POM_GPL)), "a pom.xml at the jar's root whose <licenses> names the GPL: package metadata (\"a pom.xml's "
      "<licenses>\") on the way from the root to the class files, which the adapter reads in a tree"),
    C("d2", "refused", mit(("build.gradle", GRADLE_GPL)), "a build.gradle at the root with a Maven publication's license, the GPL (\"a Gradle or "
      "Maven publication's license\")"),
    C("d3", "refused", mit(("build.gradle.kts", GRADLE_GPL)), "the same as build.gradle.kts"),
    C("d4", "refused", mit(("p/pom.xml", POM_GPL)), "a pom.xml in the class files' directory"),
    C("d5", "refused", mit(("p/MANIFEST.MF", MF_GPL)), "a MANIFEST.MF in the class files' directory whose Bundle-License names the GPL (\"a "
      "MANIFEST.MF's Bundle-License\")"),
    C("d6", "refused", mit(("META-INF/pom.xml", POM_GPL)), "a pom.xml below META-INF/ but not under META-INF/maven/"),
    C("d7", "refused", mit(("META-INF/maven/r/r/POM.XML", POM_GPL)), "a pom under META-INF/maven/ in upper case (read in any case)"),
    C("d8", "refused", mit(("meta-inf/manifest.mf", MF_GPL)), "meta-inf/manifest.mf: the JVM's manifest when META-INF/MANIFEST.MF is absent"),

    # --- N: round 2, the repairs (F2: META-INF in another case refused, compared exactly; F3: the package metadata by the adapter's names) ---
    C("n1", "refused", [("Meta-Inf/LICENSE", MIT), ("p/A.class", CLASS)], "the only license file is below Meta-Inf/ (mixed ASCII case): rule 1",
      rule=1, entry="Meta-Inf/LICENSE", basis="words (the JVM folds ASCII case: unclear, so refused)"),
    C("n2", "refused", mit(("Meta-Inf/NOTICE.txt", JODA_NOTICE)), "joda's NOTICE below Meta-Inf/ in an MIT jar: read as the words, no place of "
      "rule 3 (clear); read as the JVM, META-INF/ (a contradiction): only a refusal is never looser", rule=1, entry="Meta-Inf/NOTICE.txt",
      basis="words (the JVM folds ASCII case: unclear, so refused)"),
    C("n3", "taken", mit(("meta-inf/", None)), "control: an empty directory entry meta-inf/ holds nothing to read, either way"),
    C("n4", "taken", mit(("META‐INF/LICENSE", GPL)), "control: META‐INF/ (U+2010 hyphen) is META-INF for no reader; its GPL text covers "
      "nothing"),
    C("n5", "taken", mit(("p/META-INF/LICENSE", GPL), ("q/B.class", CLASS), ("q/LICENSE", MIT)), "control: p/META-INF/ is not the jar's META-INF/; "
      "its GPL text is in a directory that holds no class file"),
    C("n6", "refused", mit(("settings.gradle", GRADLE_GPL)), "a settings.gradle at the root (the adapter's name *.gradle)", code="LICENSE_UNCLEAR",
      rule=3, entry="settings.gradle"),
    C("n7", "refused", mit(("p/Build.Gradle.KTS", GRADLE_GPL)), "a Build.Gradle.KTS beside the class files (ASCII case)", code="LICENSE_UNCLEAR",
      rule=3, entry="p/Build.Gradle.KTS"),
    C("n8", "refused", [("META-INF/LICENSE", MIT), ("a/b/C.class", CLASS), ("a/pom.xml", POM_GPL)], "a pom.xml between the root and the class files",
      code="LICENSE_UNCLEAR", rule=3, entry="a/pom.xml"),
    C("n9", "refused", mit(("META-INF/x/y/MANIFEST.MF", MF_GPL)), "a MANIFEST.MF deep below META-INF/", code="LICENSE_UNCLEAR", rule=3,
      entry="META-INF/x/y/MANIFEST.MF"),
    C("n10", "refused", mit(("pom.xml", text("joda.pom.xml"))), "joda's pom at the root of an MIT jar: its reading, by its bytes, names Apache-2.0",
      code="LICENSE_CONTRADICTION", rule=3, entry="pom.xml"),
    C("n11", "refused", mit(("p/MANIFEST.MF", text("codec.MANIFEST.MF"))), "codec's manifest beside the class files of an MIT jar (Bundle-License "
      "Apache-2.0, by its reading)", code="LICENSE_CONTRADICTION", rule=3, entry="p/MANIFEST.MF"),
    C("n12", "refused", mit(("NOTICE.gradle", NOTICE_GPL)), "NOTICE.gradle at the root, a NOTICE and a Gradle file by name, naming the GPL",
      code="LICENSE_UNCLEAR", rule=3, entry="NOTICE.gradle"),
    C("n13", "taken", mit(("docs/pom.xml", POM_GPL)), "control: docs/ holds no class file and is not above one, so its pom is not on the way "
      "from the root to the class files"),
    C("n14", "taken", mit(("META-INF/MANİFEST.MF", MF_GPL)), "control: MANİFEST.MF (U+0130) is a manifest for no reader (the JVM and "
      "the adapter fold ASCII case only)"),

    # --- B: files that state licenses by path, in rule 3's places (in a jar: unclear, docs/licenses.md 4.1) ---
    C("b1", "refused", mit(("META-INF/REUSE.toml", b'version = 1\n')), "REUSE.toml below META-INF/", code="LICENSE_UNCLEAR", rule=3),
    C("b2", "refused", mit((".reuse/dep5", b"Format: x\n")), ".reuse/dep5 at the root", code="LICENSE_UNCLEAR", rule=3),
    C("b3", "refused", mit(("p/A.class.license", b"SPDX-License-Identifier: GPL-3.0-only\n")), "the <name>.license of a class file",
      code="LICENSE_UNCLEAR", rule=3),
    C("b4", "refused", mit(("debian/copyright", b"Format: x\n")), "debian/copyright at the root", code="LICENSE_UNCLEAR", rule=3),
    C("b5", "refused", mit(("p/REUSE.toml", b'version = 1\n')), "REUSE.toml in the class files' directory", code="LICENSE_UNCLEAR", rule=3),
    C("b6", "refused", mit(("META-INF/x/.reuse/dep5", b"Format: x\n")), ".reuse/dep5 anywhere below META-INF/", code="LICENSE_UNCLEAR", rule=3),
    C("b7", "taken", mit(("docs/REUSE.toml", b'version = 1\n')), "control: docs/ holds no class file and is not above one: not a place of rule 3"),

    # --- T: README, COPYRIGHT and NOTICE files, by place ---
    C("t1", "refused", mit(("README", NOTICE_GPL)), "a README at the root naming the GPL", code="LICENSE_UNCLEAR", rule=3),
    C("t2", "refused", mit(("p/NOTICE", NOTICE_GPL)), "a NOTICE beside the class files", code="LICENSE_UNCLEAR", rule=3),
    C("t3", "refused", [("META-INF/LICENSE", MIT), ("a/b/C.class", CLASS), ("a/NOTICE.md", NOTICE_GPL)], "a NOTICE between the root and the class files",
      code="LICENSE_UNCLEAR", rule=3),
    C("t4", "refused", mit(("META-INF/deep/x/README.md", NOTICE_GPL)), "a README anywhere below META-INF/", code="LICENSE_UNCLEAR", rule=3),
    C("t5", "taken", mit(("docs/NOTICE", NOTICE_GPL)), "control: docs/ is not a place of rule 3 in a jar"),
    C("t6", "refused", mit(("Copyright.txt", NOTICE_GPL)), "a COPYRIGHT file in mixed case at the root", code="LICENSE_UNCLEAR", rule=3),
    C("t7", "refused", mit(("p/Readme.class", CLASS)), "a class file named like a README is a README file in a place of rule 3 (\"with or without an "
      "extension\"), and its bytes have no reading", code="LICENSE_UNCLEAR", rule=3),
    C("t8", "refused", apache(("META-INF/README.md", sv("README.md"))), "SV-Benchmarks' root README (line 51: \"Most of the programs ... Apache 2.0 or "
      "GPL\") below META-INF/: case 1 is not in a jar, so a share of the jar under the GPL contradicts", code="LICENSE_CONTRADICTION", rule=3),
    C("t9", "refused", apache(("README.md", sv("README.md"))), "the same README at the jar's root: \"The file is at the root of an upstream tree, not "
      "in a jar\"", code="LICENSE_CONTRADICTION", rule=3),
    C("t10", "clear", apache(("README.md", sv("java-README.md"))), "SV-Benchmarks' java/README.md (its SPDX line names Apache-2.0) in an Apache jar",
      ids="Apache-2.0"),
    C("t11", "refused", mit(("README.md", sv("java-README.md"))), "the same in an MIT jar", code="LICENSE_CONTRADICTION", rule=3),
    C("t12", "clear", apache(("META-INF/MANIFEST.MF", text("lets-plot-commons.MANIFEST.MF"))), "lets-plot's manifest (names nothing) in an Apache jar",
      ids="Apache-2.0"),

    # --- R: rules 1, 2 and 4, and the entries ---
    C("r1", "refused", [("p/A.class", CLASS), ("q/B.class", CLASS), ("q/LICENSE", MIT)], "p/A.class: no license file at the root, below META-INF/, in "
      "p/ or above it", code="LICENSE_MISSING", rule=1, entry="p/A.class"),
    C("r2", "refused", [("A.class", CLASS)], "a class file and no license file", code="LICENSE_MISSING", rule=1),
    C("r3", "clear", [("LICENSE", MIT), ("META-INF/versions/9/p/A.class", CLASS)], "a versioned class file under the root's MIT", ids="MIT", classes=1),
    C("r4", "refused", mit(("META-INF/LICENSE-notice.md", b"See the NOTICE file.\n")), "a license file that holds a notice: rule 2", rule=2),
    C("r5", "refused", [("LICENSE", MIT), ("p/A.class", CLASS), ("p/COPYING", GPL)], "COPYING (the GPL) beside the class files", rule=2, entry="p/COPYING"),
    C("r6", "refused", [("LICENSE", MIT), ("shaded/LICENSE", APACHE), ("shaded/S.class", CLASS), ("p/A.class", CLASS), ("META-INF/NOTICE.txt", JODA_NOTICE)],
      "Apache-2.0 covers only the shaded classes; joda's NOTICE is about the jar", code="LICENSE_CONTRADICTION", rule=3),
    C("r7", "clear", [("LICENSE", MIT), ("LICENSE-APACHE", APACHE), ("p/A.class", CLASS), ("META-INF/NOTICE.txt", JODA_NOTICE)],
      "two root license files: both apply (rule 4), and the NOTICE names one of them", ids="MIT AND Apache-2.0"),
    C("r8", "refused", [("META-INF/LICENSE", MIT), ("META-INF/MANIFEST.MF", text("lets-plot-commons.MANIFEST.MF"))], "no class file"),
    C("r9", "refused", [("META-INF/LICENSE", MIT), ("p/A.class", b"not a class\n")], "the only .class entry is not a class file"),
    C("r10", "refused", [("META-INF/LICENSE", MIT), ("p/A.class", CLASS), ("META-INF/LICENSE", GPL)], "two entries META-INF/LICENSE (MIT, then the GPL)",
      rule=1),
    C("r11", "refused", [("META-INF/LICENSE", MIT), ("p/A.class", CLASS), ("p/A.class", CLASS)], "two entries p/A.class", rule=1),
    C("r12", "refused", mit(("./q/B.class", CLASS)), "an entry ./q/B.class", rule=1),
    C("r13", "refused", mit(("q//B.class", CLASS)), "an entry q//B.class", rule=1),
    C("r14", "refused", mit(("/q/B.class", CLASS)), "an entry /q/B.class", rule=1),
    C("r15", "refused", mit(("q\\B.class", CLASS)), "an entry q\\B.class", rule=1),
    C("r16", "refused", mit(("p/../META-INF/LICENSE.gpl", GPL)), "an entry p/../META-INF/LICENSE.gpl (the GPL)", rule=1),
]


def write(out):
    os.makedirs(out, exist_ok=True)
    import warnings
    warnings.simplefilter("ignore")    # zipfile warns on a duplicate name: r10 and r11 want one
    names = []
    for c in CASES:
        path = os.path.join(out, c.id + ".jar")
        with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as z:
            for name, data in c.files:
                info = zipfile.ZipInfo(name, (2026, 10, 24, 0, 0, 0))
                if data is None:
                    info.external_attr = 0o40755 << 16
                    z.writestr(info, b"")
                else:
                    info.compress_type = zipfile.ZIP_DEFLATED
                    z.writestr(info, data)
        names.append(path)
    with open(os.path.join(out, "list.txt"), "w") as f:
        f.write("\n".join(names) + "\n")


def judge(out, output):
    lines = {}
    with open(output, encoding="utf-8", errors="replace") as f:
        for line in f:
            line = line.rstrip("\n")
            for c in CASES:
                p = os.path.join(out, c.id + ".jar")
                if line.startswith(p + ": ") or line.startswith("achates licenses: cannot read " + p + ": "):
                    lines.setdefault(c.id, []).append(line[line.index(p) + len(p) + 2:] if line.startswith(p) else "error: " + line)
    fails = 0
    for c in CASES:
        got = lines.get(c.id, [])
        clear = [g for g in got if g.startswith("clear: ")]
        refused = [g[len("refused: "):] for g in got if g.startswith("refused: ")]
        error = [g for g in got if g.startswith("error: ")]
        verdict, said = "FAIL", "; ".join(got)[:600] or "no line"
        if c.expect == "clear":
            if len(clear) == 1 and not refused and not error:
                ids, _, rest = clear[0][len("clear: "):].partition(" (")
                bad = []
                if ids != c.ids:
                    bad.append("licenses %r, the words give %r" % (ids, c.ids))
                if c.classes is not None and not rest.startswith("%d class files;" % c.classes):
                    bad.append("not %d class files" % c.classes)
                if c.read is not None:
                    r = rest.split("rule 3 read: ", 1)[-1].rstrip(")")
                    r = set() if r == "nothing" else set(r.split(", "))
                    if r != c.read:
                        bad.append("rule 3 read %s, the reviewer's census %s" % (sorted(r), sorted(c.read)))
                verdict = "ok" if not bad else "FAIL"
                said = clear[0] if not bad else "; ".join(bad) + " (" + clear[0][:300] + ")"
        elif c.expect in ("refused", "taken"):
            if refused and not clear and not error:
                def fits(r):
                    head, _, rest = r.partition(": ")
                    code, _, rule = head.partition(" (rule ")
                    entry = rest.split(": ", 1)[0] if ": " in rest else ""
                    return ((c.code is None or code == c.code) and (c.rule is None or rule == "%d)" % c.rule)
                            and (c.entry is None or entry.endswith(c.entry)))
                if c.expect == "taken":
                    verdict = "narrower"
                elif any(fits(r) for r in refused):
                    verdict = "ok"
                else:
                    said = "refused, but no reason is %s (rule %s) at %s: %s" % (c.code or "any code", c.rule or "any", c.entry or "any entry", said)
            elif c.expect == "taken" and len(clear) == 1:
                verdict = "ok"
        elif c.expect == "error" and error:
            verdict = "ok"
        fails += verdict == "FAIL"
        print("%s %s (%s; %s): %s -- %s" % (verdict, c.id, c.expect, c.basis, c.why, said))
    return fails


if __name__ == "__main__":
    if sys.argv[1] == "write":
        write(sys.argv[2])
    elif sys.argv[1] == "judge":
        sys.exit(1 if judge(sys.argv[2], sys.argv[3]) else 0)
    else:
        sys.exit("usage: jars.py write <dir> | judge <dir> <output>")
