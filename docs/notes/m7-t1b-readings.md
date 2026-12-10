# M7-T1b — the fifteen readings and `achates licenses jar`: what was read

Builder, 2026-10-24, lane S1, branch `M7-T1b` from `6dde5aeae` (`Merge M7-T1`). The entry: `plan/M7-tasks.md`, M7-T1b. The texts and their hashes: `docs/notes/m7-t1-libraries.md` section 4. The code: `frontend/license` (`ReviewedReadings`, `JarLicenses`), `frontend/cli` (`LicensesCommand.Jar`); the method: `docs/licenses.md` section 4.1.

## 1. How the texts were taken

The seven jars were fetched with `curl` from the URLs of `realworld/libs.toml` into `realworld/jars/` (never committed; `.gitignore` has it) and each `sha256sum -c` against its pin: all seven `OK`. The fifteen texts were taken with `unzip -p JAR ENTRY` (`build/m7-t1b/extract.sh`, not committed) and each hash and size agree with section 4 of the note; the NOTICE of commons-numbers-fraction and the manifest of lets-plot datamodel are the same bytes as core's and commons'. The copies under `frontend/license/src/main/resources/readings/` are those bytes (a manifest keeps its CR LF).

## 2. What each text names

Searched by joining a manifest's continuation lines (a name split at column 72 would hide from a line search) and looking for `licen[cs]`, `apache.org`, `gpl`, `bsd`, `spdx`, `copyright`, `proprietar`, `confidential`, `permission`, `redistrib`, `rights`, `public domain`, `unknown`, `creative commons`, `mozilla`, `eclipse`, `cc0`, `unlicense`, then the words `lgpl agpl gnu mpl epl cddl zlib artistic isc mit ofl wtfpl cc-by sspl bsd warrant liab terms conditions trademark patent sublicen royalt commercial`, over all fifteen. Every hit was read in place.

| # | Text | Statements recorded (line: names) |
|---:|---|---|
| 1 | codec `MANIFEST.MF` | 18: `Bundle-License: https://www.apache.org/licenses/LICENSE-2.0.txt` (Apache-2.0) |
| 2 | codec `NOTICE.txt` | none: "Copyright 2002-2026 The Apache Software Foundation. This product includes software developed at The Apache Software Foundation" |
| 3 | codec `pom.xml` | the Apache header comment, lines 3 to 16, as five statements (3: the contributor license agreements sentence, names no license; 6, 8, 12, 15: Apache-2.0 by name, URL or "the License"); no `<licenses>` |
| 4 | lang3 `MANIFEST.MF` | 22: `Bundle-License` (Apache-2.0, the URL) |
| 5 | lang3 `NOTICE.txt` | none |
| 6 | lang3 `pom.xml` | the same five statements (continuation lines indented by one space); no `<licenses>` |
| 7 | joda `MANIFEST.MF` | 4: `Bundle-License: Apache 2.0` (Apache-2.0, by name) |
| 8 | joda `NOTICE.txt` | 2: "NOTICE file corresponding to section 4d of the Apache License Version 2.0" (Apache-2.0); "This product includes software developed by Joda.org" names no license |
| 9 | joda `pom.xml` | `<licenses>`: 19 `<name>Apache License, Version 2.0</name>`, 20 `<url>https://www.apache.org/licenses/LICENSE-2.0.txt</url>` (Apache-2.0); no header comment |
| 10 | numbers-core `MANIFEST.MF` | 18: `Bundle-License` (Apache-2.0, the URL) |
| 11 | numbers `NOTICE` (core and fraction) | none |
| 12 | numbers-core `pom.xml` | the Apache header comment, five statements (continuation lines indented by three spaces; the URL is `http://`); no `<licenses>` |
| 13 | numbers-fraction `MANIFEST.MF` | 18: `Bundle-License` (Apache-2.0) |
| 14 | numbers-fraction `pom.xml` | as 12 |
| 15 | lets-plot `MANIFEST.MF` (commons, datamodel) | none: the 25 bytes `Manifest-Version: 1.0`, CR LF, CR LF |

**Read and found to name no license** (not recorded: an unlisted statement names nothing, `docs/licenses.md` section 4):
- manifests of codec and lang3: `Include-Resource: …META-INF/LICENSE.txt=LICENSE.txt,META-INF/NOTICE.txt=NOTICE.txt` (names the license *files*, as paths); numbers: `Include-Resource: META-INF/LICENSE=LICENSE,META-INF/NOTICE=NOTICE`; every `Bundle-DocURL`, vendor and description attribute (lang3's description has two URLs, a workflow and an article about Lang 3.0); `Tool`, `Created-By`, `Require-Capability`, `Export-Package`, `Import-Package`;
- codec pom line 143 `<resourceExcludes>NOTICE.txt,LICENSE.txt,…</resourceExcludes>` and joda pom line 408 `<include>LICENSE.txt</include>` (file names), line 833 `<report>licenses</report>` (a report of the site build), lines 770 and 772 (`Eclipse m2e` settings, a tool);
- the poms' `<parent>`: the parent's `<licenses>` (Apache-2.0 for the Commons parents) is inherited, not in the jar, and not read by rule 3 (it reads what the jar holds);
- "you may not use this file except in compliance with the License", in the second statement of each pom header: the notice of the covering license, not a withholding (promise rule 3, "What names such a license"); the reading gives it Apache-2.0 and no `restricted` flag. "All rights reserved" is in none of the fifteen texts.

## 3. Choices in `JarLicenses` that the entry leaves open

- **Module descriptors are class files here.** The census counts `module-info.class` apart (`docs/ir-spec.md` 2.6); the command counts every `CAFEBABE` entry at a `.class` path, so the class counts it prints are the note's plus one for the five Commons jars (163, 440, 19, 9 and joda's 248, which has none). A descriptor can only make a jar harder to clear.
- **By-path files in a jar are unclear** (section 4.1 of `docs/licenses.md`). The entry says to apply them "as `achates adapt` applies them to a tree"; the grammars of `frontend/adapter` (`ByPath`, `ReadLicenses`) read an `Upstream` tree and `frontend/license` cannot depend on the adapter, so moving them was a larger change than this task's size. A jar with such a file is refused with the file named; none of the seven has one. Recorded in `STATUS.md` for the architect.
- **A statement is checked against the licenses that cover every class file.** A text is about the jar wherever it is (promise rule 3), so a statement naming Apache-2.0 contradicts when a license file beside the shaded classes is the only Apache-2.0 one (`JarLicensesTest`, `st3.jar`).
- **Case.** `META-INF` is compared exactly, as the words name it. A zip's names are exact, the JVM folds ASCII case for its manifest and Java's `equalsIgnoreCase` folds more (`META-ıNF`, `META-İNF`), so a jar with an entry whose first directory equals `META-INF` ignoring case but is not `META-INF` is refused (`LICENSE_UNCLEAR`, rule 1): never looser than either reading (review round 1, F2). The package metadata names (`pom.xml`, `manifest.mf`, `*.gradle`, `*.gradle.kts`) are matched in ASCII case, as the adapter does; `REUSE.toml`, `dep5` and `copyright` exactly.
- **Package metadata in a jar.** Rule 3's fourth item adds the jar's `META-INF/MANIFEST.MF` and each `pom.xml` under `META-INF/maven/` to the package metadata; it does not take the rest away. In a jar every file whose name the adapter's `METADATA` pattern matches, at a place of rule 3 (the root, anywhere below `META-INF/`, a directory between the root and the class files), is metadata and goes through a reading by its kind and bytes; the fifteen readings include the seven jars' own, and any other has none, so it is `LICENSE_UNCLEAR` (review round 1, F3).
- **Entries that cannot be placed** (a name with `.`, `..`, an empty part, a leading `/`, a backslash) and two entries of one name are refused, so no name can put a text in a place it is not in. Names are printed with control characters escaped.

## 4. The acceptance run

`bin/achates licenses jar realworld/jars/*.jar`: exit 0; all seven jars `clear` (Apache-2.0 for codec, lang3, joda-time, numbers-core and numbers-fraction; MIT for the two lets-plot jars); the output is in `docs/runs/M7.md`.
