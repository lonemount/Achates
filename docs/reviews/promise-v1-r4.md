status: reviewed, round 4, quick check (promise package v1 as revised by M3-T9e: N7 and N8 are closed by the text; the reviewer neither approves nor rejects)

# Promise package v1, round 4: the reviewer's quick check of M3-T9e

**Reviewer**, 2026-10-03, on branch `M3-T9e` at `f2ce4cc`, as the promise-package section of `agents/reviewer.md` and the M3-T9e amendment of `plan/M3-tasks.md` say. The scope is the one the task gives: confirm only that N7 and N8 of `docs/reviews/promise-v1-r3.md` are closed by the text of the package. No new findings were looked for, no fixture is filed, `make gate` was not run (decision "M3-T9e", item 10; the merge gate decides). Not read: `docs/reviews/promise-v1-second*.md`, as the task says.

Read: `git diff 153b58b..f2ce4cc -- docs/promise/` (M3-T9e's revision; `soundness.md`, `licenses.md`, `assumptions.md`, `same-behavior.md`; PLAN.md unchanged), `docs/notes/promise-v1-revision.md` section 5 (lead, 5.1, 5.4), the current `soundness.md` 6, 6.1, 6.4 and `licenses.md` 2 and 3, PLAN §13 "Trusted:", and the files the new sentences cite: `gradle/libs.versions.toml`, `versions.toml`, `frontend/ir/.../JsonTree.java`, `frontend/ir/src/test/.../GoldenDocumentsTest.java`.

## 1. The property, unchanged

Take any method whose manifest says `ACCEPTED` and any execution of it that satisfies the manifest's `assumes` list A together with the standing conditions of `assumptions.md` section 3. On every such execution the three bullets of PLAN §13 are true of the JVM's activation and the generated Lean function, or a mistake lies in the trusted base that `soundness.md` 6 names. N7 was a gap in that list; N8 a gap in `licenses.md`'s covering rule. Neither was a wrong sentence of the claim.

## 2. N7: the JSON library under `frontend/ir`'s reader

**Closed by the text.** `soundness.md` 6.4's table has a row "Jackson's streaming parser | `jackson-core`, the pinned 2.x (`gradle/libs.versions.toml`)", which says what it does (splits the document's text into tokens for the reader, so every name, number and string the emitter sees went through it; `IrWriter` does not use it) and how it is held: a pinned library, as ASM is, trusted for reading the text as `IrWriter` wrote it. Section 6 and 6.4 count five parts, and the bullet list under the table says why `jackson-core` is not in PLAN §13 as written. The M6 half is closed too: 6.1's row for the Kotlin metadata reader says "through the pinned `kotlin-metadata-jvm` library (`versions.toml`)", and a sentence under 6.1's table states the rule that a library a part reads its input through is trusted with that part, naming ASM, `kotlin-metadata-jvm` and `jackson-core`.

Checked against the repository: `gradle/libs.versions.toml` pins `jackson` at 2.22.3 and `jackson-core` on it; `versions.toml` pins `metadata_jvm` at 2.4.20 (`kotlin-metadata-jvm`); `frontend/ir/.../JsonTree.java` is the one file of `frontend/ir` that imports `com.fasterxml.jackson.core`. The new sentence in 6.4's list of checks, that `frontend/ir`'s own tests read every golden IR back through the parser and write it again to the same bytes, is what `GoldenDocumentsTest` asserts (`IrWriter.text(IrReader.read(bytes))` equal to the file's text). The lock will cover the row, which is what N7 asked for.

PLAN §13's "Trusted:" line is unchanged on this branch; revision note 5.4 revises P1 to name `jackson-core` beside ASM and leaves it a proposal for the person, as round 3 said it could be. `soundness.md` quotes §13 as written and names the library itself, so the promise does not depend on P1.

## 3. N8: license files below `META-INF/` in a jar

**Closed by the text.** `licenses.md` 2, "A class file in a jar": the covering files are those at the jar's root and anywhere below its `META-INF/`, together with those the general rule finds inside the jar (the class file's own directory, or the nearest ancestor with one); no others. The same paragraph says each file applies to every class file it covers, together with the others (rule 4), and states round 3's scenario and its outcome: a jar with an MIT `META-INF/LICENSE` and a GPL text in `META-INF/licenses/foo/LICENSE` is skipped. Rule 4's text is unchanged (`A AND B`; taken only if every one is listed), so the outcome follows from the rules and not only from the example. Rule 3 reads a README, `COPYRIGHT` or `NOTICE` file anywhere below `META-INF/` too, which closes the rule-3 half of the finding.

One more phrase makes the closure complete for Netty's layout: a license file's suffix may follow "a hyphen or a dot" (`LICENSE.jzlib.txt`), so `META-INF/license/LICENSE.<dep>.txt` is a license file without depending on how `.<dep>.txt` is read as an extension. The change makes more files license files, never fewer: the conservative side.

## 4. Nothing else

The task asked for no new findings and none are recorded. The other hunks of the diff (`clinit_ok`'s summary, section 6's sentence on the models, the `frontend/ir` history and M3-R2 in 6.4, `assumptions.md`, `same-behavior.md`) belong to the second opinion's findings and were read only as far as they touch the two rows above; none of them changes a sentence that N7 or N8 depended on.

## 5. For the person

N7 and N8 are closed by the text of `soundness.md` and `licenses.md` on this branch. From the reviewer's side nothing stands between the package and M3-S3; P1 remains the one optional PLAN edit, and the merge gate decides the rest.
