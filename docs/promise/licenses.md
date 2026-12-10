# licenses

**Version 3** (M4-T8c, architect, 2026-10-06; revised in round 2 the same day, after the two reviews): rule 3 reads a README, `COPYRIGHT` or `NOTICE` file statement by statement, and of the statements that name another license lets through only the two cases it names; it also reads the files that state licenses by path and the statements that withhold permission; decision "M4-T8c". It is a `DRAFT` until `docs/promise/APPROVED.lock` holds this file's hash, and the promise from then on. Until then v1, which the person approved on 2026-10-04 and which v2 left unchanged, is the promise. `docs/notes/promise-v3-summary.md` gives each change, old and new. v1: M3-T9a, revised by M3-T9c after the two reviews, by M3-T9d after their second round, and by M3-T9e after their third (architect, 2026-10-03).

This file decides which third-party code Achates may copy into its repository or evaluate as a corpus (PLAN §9.3, §11.6, §11.8). It covers:
- **Public programs** copied as fixtures under `tests/fixtures/public/<set>/` (from M4; `tests/fixtures/CATALOG.md` section 7; the M4-T8 adapter).
- **The real-world libraries of M7** (`realworld/libs.toml`).
- **What is committed from those libraries:** shrunk failures promoted to `tests/fixtures/{java,kotlin}/promoted/real/`, and any IR or Lean model of a library's code that is committed.

It does not cover:
- the tool's own build and test dependencies, which D0 pins (`versions.toml`, `gradle/libs.versions.toml`). Some of them are under licenses that are not on the list below (ECJ and JUnit 5 are EPL-2.0), and that does not break this file;
- programs written by the generator (`achates gen`), and the project's own fixtures.

## 1. The allowlist

| SPDX identifier | License |
|---|---|
| `MIT` | MIT License |
| `BSD-2-Clause` | BSD 2-Clause "Simplified" License |
| `BSD-3-Clause` | BSD 3-Clause "New" or "Revised" License |
| `Apache-2.0` | Apache License 2.0 |
| `ISC` | ISC License |
| `CC0-1.0` | Creative Commons Zero v1.0 Universal |
| `Unlicense` | The Unlicense |

Everything else is skipped. That includes:
- other licenses (GPL, LGPL, EPL, MPL, BSD-4-Clause and the rest);
- variants of a listed license that are not on the list (`MIT-0`, `0BSD`);
- a license with an exception (SPDX `WITH`);
- code with no license at all.

## 2. When a license is clear

**Terms.**
- A *license file* is a file named `LICENSE`, `LICENCE`, `COPYING` or `UNLICENSE`, in any case, with or without an extension (`.txt`, `.md`) and with or without a suffix after a hyphen or a dot (`LICENSE-MIT`, `LICENSE-APACHE`, `LICENSE.jzlib.txt`). The name decides, not the content: a file so named that holds a notice or a template (`LICENSE-notice.md`, `LICENSE.header`) is a license file, its text matches no entry, and rule 2 skips the code it covers.
- The license files that *cover* a file are those in the file's own directory. If that directory has none, they are those in the nearest ancestor directory that has one, up to the root of the upstream tree.
- *A class file in a jar* (an M7 library evaluated from its released jar). A jar keeps its own license files beside its class directories, at its root or in `META-INF/`, not above them. A jar that bundles (shades) another project's classes may keep that project's license file further down: below `META-INF/` (`META-INF/licenses/<dep>/LICENSE`, `META-INF/license/LICENSE.<dep>.txt`), or in a class directory, beside the bundled classes. So the license files that cover a class file in a jar are:
  - those at the jar's root, and those anywhere below its `META-INF/`;
  - and those that the general rule finds inside the jar: in the class file's own directory, or else in the nearest ancestor directory in the jar that has one.
  
  No others. A class file that none of them covers is covered by nothing, and rule 1 skips the jar. Each file applies to every class file it covers, together with the others (rule 4). So a jar with an MIT `META-INF/LICENSE` and a GPL text in `META-INF/licenses/foo/LICENSE`, or beside its shaded classes, is skipped.
- *Upstream* is the upstream tree at the pinned commit or release, and, for a library evaluated from its released jar, that jar.

A program or a library is taken only if all of these hold:
1. **It has a license file.** Every file to be copied, or for a library every class file to be evaluated, is covered by at least one license file upstream.
2. **The file's text is a listed license.** The text of each covering license file matches the entry of a listed identifier in the SPDX License List, under the SPDX License List Matching Guidelines:
   - whitespace, line breaks, punctuation variants, capitalisation, bullets and numbering are not compared;
   - neither is the text that the entry's template marks as replaceable (the copyright notice, the names of the holders) or as omittable, nor a title line before the license's text, such as "The MIT License (MIT)";
   - an Apache-2.0 file without its appendix ("How to apply the Apache License to your work") matches, and so does a file that holds the text of one listed license more than once, once for each holder.
   
   The version of the list is the one that `versions.toml` pins (M4-T8 pins it, with a decision entry, before anything is copied). The rule is applied mechanically: by the adapter of M4-T8 for public programs, and by the same matcher for the libraries of M7 (its task 1). Where the matcher does not decide, the code is unclear.
3. **Nothing contradicts it.** None of these may name a license other than one that a covering license file states (*such a license*), except where the paragraphs below the list allow it in a README, `COPYRIGHT` or `NOTICE` file or in a file that states licenses by path:
   - the header of a file to be copied;
   - a README, `COPYRIGHT` or `NOTICE` file (in any case, with or without an extension) at the root of the upstream tree, or in a directory between the root and the files; in a jar, at its root, anywhere below its `META-INF/`, or in a directory of the jar between the root and the class files;
   - a file that states licenses by path (the forms of REUSE and of Debian): `.reuse/dep5`, `debian/copyright` and `REUSE.toml` at the root of the upstream tree, a `REUSE.toml` in a directory between the root and the files, and the `<name>.license` file of a file to be copied; in a jar, these files in the places of the item above, and the `<name>.license` file of a class file;
   - the package metadata (a `pom.xml`'s `<licenses>`, a Gradle or Maven publication's license, a `MANIFEST.MF`'s `Bundle-License`), and in a jar its `META-INF/MANIFEST.MF` and each `pom.xml` under its `META-INF/maven/`.

   Here, as in rule 1, the files are the files to be copied, and for a library the class files to be evaluated.

   **What names such a license.** A text names a license by its identifier, its name, its URL or its text (the matcher of rule 2 decides a text). Two kinds of statement also count, wherever this rule reads, as naming a license that no covering license file states:
   - a statement that the files, or some of them, may not be copied, modified or redistributed, or only with a permission that no covering license file gives ("proprietary", "confidential", "not for redistribution", "used with permission"). "All rights reserved" in a copyright notice is not one, and neither is the notice of a license that a covering license file states ("you may not use this file except in compliance with the License");
   - a statement that their license is unknown or not given.

   **The header and the package metadata** contradict wherever they name such a license.

   **A file that states licenses by path** contradicts where an entry for a file to be copied, or for a directory that holds it, gives such a license. In `.reuse/dep5` and `debian/copyright` such an entry is every `Files` paragraph whose patterns match the file or name such a directory, not only the last; in a `REUSE.toml`, every annotation whose paths do; a `<name>.license` file is an entry for its file. An identifier `LicenseRef-<x>` in such an entry stands for the text that upstream gives it in `LICENSES/LicenseRef-<x>.txt` at the root (REUSE's place). A text that names no license and says only that the license is given in a license file of the directory concerned adds nothing, and rules 1 and 2 decide (SV-Benchmarks' `LicenseRef-in-text-file`: "The license can be found in a file named License.txt (or similar) in the respective directory."); any other text, or none, makes the code unclear. Where it cannot be told whether an entry is for a file to be copied, the code is unclear.

   **A README, `COPYRIGHT` or `NOTICE` file** is read statement by statement.
   - *A statement* is a sentence, a line that is not part of one (a line "License: GPL-2.0", an `SPDX-License-Identifier` line, a badge, a link), or a row of a table. It is read with the headings, list labels and table cells above it or beside it, and it names what they name, except that a heading that names only a topic, or the whole tree or project, adds nothing ("Collection of Verification Tasks", "Repository Description", "License").
   - *What a statement gives a license to:*
     - files or directories that it names by name or by path. A path is resolved against the directory of the file that holds the statement and against the root, and it names what either resolution holds upstream. A file or directory name names every file or directory of that name upstream;
     - the directory of the file that holds it, where the statement has no subject, or none but a plain word for the files or the code ("the programs", "all programs", "everything", "the code", "this software"), or where it points to that place ("here", "this directory", "these programs", "this set", "below"). At the root that directory is the whole tree, and "this project" or "this repository" names the whole tree wherever it stands;
     - in a jar, the jar, wherever the file is in it, unless the statement names a part of the jar by a path of the jar;
     - a part named in any other way (by an origin, a language, a contributor, a property, a project that it bundles, a package or module, or a path that upstream does not hold): its bounds cannot be told from upstream.
   - A statement that names such a license **does not contradict in two cases only:**
     1. *A share of the tree, at its root.* The file is at the root of an upstream tree, not in a jar. The statement names a license, and is not one of the two kinds of statement above. It gives the license to a share of the programs or files that a word of quantity alone bounds ("most", "many", "some", "several", "a few", "other", "portions of"), and it names nothing else that bounds the share: no file, path, directory, set, origin, language, contributor, property or bundled project, and no word that points to a place, to the files, or to the tree or project ("here", "below", "this", "these": "this directory", "these programs", "this repository", "this project", "this software"). "Most of the programs are under an open-source license such as Apache 2.0 or GPL", in SV-Benchmarks' root README under the headings "Repository Description" and "License", is one.
     2. *Parts named by paths that hold none of the files.* Every part that it gives such a license to is named by a path that upstream holds (in a jar, a path of the jar), and none of those paths holds a file to be copied: "The programs in `c/` are under the GPL", where `c/` is a directory of upstream that holds none of the files.
   - **Every other statement** that names such a license keeps the code out. It contradicts where it gives that license to the files, to a directory that holds them, to the whole tree or project or to the jar, or to a share of one of these (a part that a word of quantity alone bounds). So "Some of the programs in this directory are under the GPL", "Some of the programs in this repository are under the GPL" and "Portions of this project are under the GPL" contradict, and so do "The programs are under the GPL", "Most of the programs are under the GPL" and "License: GPL-2.0" in a README of a directory that holds the files. Otherwise the code is unclear: where the statement gives the license to a part whose bounds cannot be told ("The programs taken from NASA are under the GPL", "The Java programs are under the GPL"), or where it cannot be told what it gives a license to.
4. **Several licenses.** Upstream may state more than one:
   - Two license files that cover the same file and name different licenses apply together (`A AND B`), unless upstream states a choice (`A OR B`) in the license files themselves or in one of the places of rule 3. A README, `COPYRIGHT` or `NOTICE` file or a file that states licenses by path states a choice only where it gives it to the files, to a directory that holds them, to the whole tree or project or to the jar.
   - When upstream offers a choice (SPDX `A OR B`), the code is taken if one of the choices is listed, and `SOURCE.md` names the one taken.
   - When several apply at once (`A AND B`), the code is taken only if every one of them is listed.
5. **Public domain.** A public-domain statement counts only as the text of `CC0-1.0` or `Unlicense`.
6. **Dependencies of an M7 library.** Evaluating a library loads its runtime dependencies, though nothing of them is copied: Achates reads them, and the runs load them. The rules of this section apply to each dependency that the evaluation reads or loads, as to the library itself. A library with a dependency whose license is not listed, or is not clear, is skipped. For example, an MIT library with an LGPL dependency is skipped. The JDK and the Kotlin standard library are the platform, not dependencies in this sense.

Anything else is unclear. Unclear code is skipped (PLAN §11.8): no judgment call, and no asking upstream to get around a rule.

## 3. What is kept with a copy

In `tests/fixtures/public/<set>/<OrigClass>/` (`tests/fixtures/CATALOG.md` section 7), and beside anything committed from an M7 library:
- **The license files** that cover the copied files, exactly as upstream has them. For `Apache-2.0`, also the upstream `NOTICE` file if there is one. And the `<name>.license` file of a copied file (rule 3), beside the copy and named after it.
- **`SOURCE.md`**, with:
  - the upstream URL;
  - the commit or release;
  - the path of each copied file, and the upstream path of each license file and `NOTICE` file kept;
  - the SPDX identifier;
  - what was adapted;
  - **what rule 3 read:** the upstream path of each README, `COPYRIGHT`, `NOTICE` or metadata file and each file that states licenses by path that rule 3 read for the copied files; and each statement or entry in them that names such a license or a `LicenseRef-<x>`, as upstream has it (with the headings, labels or cells it is read with), its line, and the case of rule 3 that let it through: *a share of the tree, at its root*; *parts named by paths that hold none of the files*, with the paths; or *a `LicenseRef-<x>` that adds nothing*, with its text.
- **Notices in an adapted file.** An adapted file says at its top that it was changed from the upstream file. It keeps every copyright and license notice it had upstream.

`realworld/libs.toml` records the SPDX identifier of each library and the URL of its license file at the pinned version (M7).

**The check.** From M4 the gate checks every directory `tests/fixtures/public/<set>/<OrigClass>/`: it must hold a license file and a `SOURCE.md` whose SPDX identifier is on the list of section 1, and whose record of what rule 3 read names only the cases of rule 3 that let a statement or entry through, each with what that case requires as far as the record shows it (`plan/M4.md`, task 8). No check of the gate reads upstream: the adapter reads the texts of rule 3 (rule 2's paragraph), and its tests and its reviewer's stand-in trees run in the gate (`plan/M4-tasks.md`, M4-T8d). From M7 it checks the same of everything committed from a library.

## 4. Skipped code

A skipped program is logged with its name, its set, the reason and the file that decided it, under "Skipped public programs" in `tests/fixtures/CATALOG.md` section 7. A skipped M7 library is logged in `docs/m7_corpus.md`.
