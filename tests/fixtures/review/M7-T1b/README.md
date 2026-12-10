# Review fixtures: M7-T1b (`achates licenses jar` and the fifteen readings of the pinned jars)

**The property.** `achates licenses jar` says a released jar is clear only if `docs/promise/licenses.md` section 2 takes it, read with the "Terms" for a class file in a jar: every class file covered by a license file at the jar's root, anywhere below its `META-INF/`, or in its own directory or the nearest one above that has one (rule 1); each covering file a listed license by the matcher (rule 2); no text of rule 3 in its places (a README, `COPYRIGHT` or `NOTICE` at the root, below `META-INF/` or between the root and the class files; the package metadata, and in a jar its `META-INF/MANIFEST.MF` and each `pom.xml` under `META-INF/maven/`; the files that state licenses by path) naming a license that does not cover the class files, where in a jar a text is about the jar (rule 3); all the covering licenses together (rule 4). The command may be narrower than the words (refuse what they take), never looser. A text passes only through a reviewed reading of its exact bytes (decision "M4-T8e"), and each reading says what the words say of its text.

**Where the readings are checked.** The reviewer's reading of the fifteen texts is in `tests/fixtures/review/M4-T8e/tools/readings8e.py` (`JAR_READINGS`), beside the eight of SV-Benchmarks, so that the pin of the product's table (`ReviewedReadings`) stays one: a changed or added reading is red there until a reviewer reads it. It reads the texts from this set's `texts/jars/`.

## How the set runs

`run.sh [<repo root>]`:
1. `tools/jars.py write` writes each case of `CASES` as a jar (Python's `zipfile`; no committed binary). A class file is the bytes `CAFEBABE 00000034` (the command reads four). The seven pinned jars are written from their entry lists (`texts/jars/<jar>.entries`) with their rule-3 texts and license files verbatim and every other file empty, which is all the command reads.
2. `bin/achates licenses jar` runs once over all the jars (one JVM).
3. `tools/jars.py judge` prints a line per case: `ok`; `FAIL` (the command says clear where the words refuse, or refuses for another reason than the case names, or says clear with other licenses, class count or texts read); `narrower` (the words take the jar and the command refuses it, allowed). The command must exit 1 (some jars are refused).

About 4 CPU s alone (round 1: 4.1 user + 0.3 sys; round 2: 4.1 + 0.3). Needs `java`, `python3` and the CLI's install. What it reads: `reads` (`cli`, and the SV-Benchmarks texts of the M4-T8e set).

## The cases

| Group | Cases | What they ask |
|---|---|---|
| P the pinned jars | p1 to p7 | the seven jars of `realworld/libs.toml` (their layouts and texts): clear, Apache-2.0 or MIT, with the class count and the texts read; p8 to p10: a text changed by a space, by its line ends, by its `<licenses>` name: refused |
| E the entry's list | e1 to e10 | a pom whose `<licenses>` names the GPL; joda's pom in an MIT jar; a manifest whose `Bundle-License` names the GPL; codec's manifest in an MIT jar; a NOTICE naming the GPL; joda's NOTICE in an MIT jar; `org/bouncycastle/LICENSE.class` as the only license file and beside a root MIT; a `LICENSE.class` that holds the MIT text (clear); a shaded GPL text below `META-INF/licenses/`, `META-INF/license/` and beside the shaded classes: refused |
| M below `META-INF/` | m0 to m7 | a license file below `META-ıNF/` or `META-İNF/` (U+0131, U+0130) or `meta-inf/`, as the only one (rule 1) or as the one whose license excuses joda's NOTICE (rule 3): refused; m0 the control below `META-INF/`; m6 a GPL text below `meta-inf/` (refused); m7 below `META-ıNF/` (the words take it) |
| D the package metadata | d1 to d8 | a `pom.xml`, `build.gradle` or `build.gradle.kts` at the jar's root, a `pom.xml` or `MANIFEST.MF` beside the class files, a `pom.xml` below `META-INF/` but not under `META-INF/maven/`, each naming the GPL; `POM.XML` under `META-INF/maven/` and `meta-inf/manifest.mf`: refused |
| N round 2, the repairs | n1 to n14 | F2's: a license file or joda's NOTICE below `Meta-Inf/` (mixed ASCII case): refused (rule 1); controls (taken): an empty directory entry `meta-inf/`, `META‐INF/` (U+2010 hyphen), `p/META-INF/` (not the jar's). F3's: `settings.gradle` at the root, `p/Build.Gradle.KTS`, a `pom.xml` between the root and the class files, a `MANIFEST.MF` deep below `META-INF/`, `NOTICE.gradle`, each naming the GPL (refused, unclear); joda's pom at the root and codec's manifest beside the classes of an MIT jar (refused, contradiction by their readings); controls (taken): `docs/pom.xml`, `META-INF/MANİFEST.MF` (U+0130) |
| B by-path files | b1 to b7 | `REUSE.toml`, `.reuse/dep5`, `debian/copyright` and a class file's `.license` in rule 3's places: refused (unclear in a jar); b7 a `REUSE.toml` outside them (taken) |
| T prose, by place | t1 to t12 | a README, NOTICE or COPYRIGHT naming the GPL at the root, beside the class files, between, below `META-INF/`: refused; outside the places (taken); a class file named `Readme.class` (refused); SV-Benchmarks' root README (case 1's statement) in a jar, below `META-INF/` and at the root: refused (case 1 is not in a jar); its `java/README.md` (SPDX Apache-2.0) in an Apache jar (clear) and an MIT jar (refused); lets-plot's manifest in an Apache jar (clear) |
| R rules 1, 2, 4, entries | r1 to r16 | a class file covered by nothing; a versioned class file; a notice named `LICENSE-notice.md`; `COPYING` beside the classes; Apache-2.0 beside shaded classes only, with joda's NOTICE (refused); two root license files with joda's NOTICE (clear, `MIT AND Apache-2.0`); no class file; a `.class` that is no class file; two entries of one name; `./`, `//`, `/`, `\` and `..` names: refused |

## Round 1 (2026-10-24, on the branch at `5290ba513`)

61 ok, 1 narrower (m7), 11 FAIL: m1 to m5 (F2: `JarLicenses.inMetaInf` compares with `String.equalsIgnoreCase`, which folds U+0131 and U+0130 onto `I`; `java.util.zip` and `JarFile` fold ASCII only, and the words name `META-INF/`), d1 to d6 (F3: the package metadata outside `META-INF/MANIFEST.MF` and `META-INF/maven/**/pom.xml` is not read, though the adapter reads `pom.xml`, `MANIFEST.MF` and `*.gradle(.kts)` on the way to the files of a tree). The readings: 14 of 15 as the reviewer reads them; joda's NOTICE lacks line 4 (F1; review/M4-T8e). `docs/reviews/M7-T1b.md`, "Round 1".

## Round 2 (2026-10-24, on the branch at `ce66e284b`)

86 ok, 1 narrower (m7, now refused at rule 1), 0 FAIL; the floor is 87 (group N added). F2 and F3 closed: m1 to m6 and d1 to d8 refused for the reasons their cases name. 2.0 s wall, 4.1 user + 0.3 sys CPU s.

## Files

| File | What it is |
|---|---|
| `tools/jars.py` | the cases, the jar writer and the judge |
| `texts/jars/` | the reviewer's extraction of the seven fetched jars (each checked against its pinned SHA-256): the fifteen texts of rule 3, the four license files, and each jar's entry list (`<jar>.entries`: `d`, `c` for a class file, `f`); `texts/jars/README.md` says where they come from and their licenses |
| `run.sh` | runs the set |
| `reads` | what the set reads |
