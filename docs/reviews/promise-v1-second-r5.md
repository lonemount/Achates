status: findings for the person (neither approved nor rejected; PLAN §11.7)

# Promise package v1: second opinion, round 5, quick check (M3-T9f)

**Role:** promise-second-opinion, with the reviewer prompt (`agents/models.toml`). 2026-10-03, branch `M3-T9f` at `1cc9ce8`. As `plan/M3-tasks.md` (M3-T9f) says, this quick check asks two things. Does the package quote and describe PLAN §13 as `946b110` wrote it? Did nothing else change? It looks for no new findings, files no fixture, and runs no gate.

**Read:**
- `git show 946b110 -- PLAN.md`, and the commit's file list;
- `git diff 946b110...M3-T9f -- docs/promise/ docs/notes/promise-v1-summary.md`, and the branch's file list (`git diff --stat`);
- `soundness.md` section 6 in full, and the lines outside it that a grep for "PLAN's list", "6.4", "§13", "five" and "trusted base" finds in `docs/promise/`;
- section 6 of `docs/notes/promise-v1-revision.md`, and the note's headings;
- decision "M3-T9f"; the M3-T9f section of `plan/M3-tasks.md`;
- for the facts that the text states: `git log` of `frontend/ir` before and after `946b110`, with each commit's `Role`; `agents/paths.toml` and `ops/lib.sh`'s `REVIEW_RE` on the branch; `7b5e665` on `main` (its file list, and `ops/agent`'s `REVIEW_REQUEST` before and after it).

**Not read:** `docs/reviews/promise-v1.md` and `promise-v1-r*.md`; sections 1 to 5 of the revision note and their diff; the rest of the `plan/M3-tasks.md` diff.

**What this check saw of the first review:**
- `STATUS.md`, which every session reads first: the "Promise package" line and the line for the reviewer's quick check. Both give its result for round 5, and the second names its two observations. I checked each point below myself, from the sources above.
- One line, line 29, of `promise-v1-r4.md`, the reviewer's round-4 file. A grep for references to the summary's renumbered sections matched it, and my filter meant to exclude that file did not. The line is about round 4's diff and plays no part here.

## Summary

Both confirmed. No findings.

| Question | Answer |
|---|---|
| The quote | **Byte for byte.** `soundness.md` 6 quotes PLAN §13's trusted line, both sentences, as `946b110` wrote it. PLAN has not changed since, on the branch or on `main` |
| The first sentence described | **Yes.** In section 6, *PLAN's list* is the first sentence. 6.1 has `frontend/ir` and `jackson-core` as rows, in PLAN's order. The libraries sentence follows PLAN. `frontend/ir`'s history and M3-R2 moved to 6.1, changed only in tense |
| The second sentence described | **Yes.** 6.4's title is PLAN's words. Its three parts are PLAN's three, built as PLAN says |
| Nothing else changed | **Yes.** In the package, only the top line and section 6 of `soundness.md` changed. The trusted base has the same parts, each trusted for the same thing and built and checked the same way. The summary's hunks follow the package and say "not edited" for their round |

## One by one

1. **PLAN as of `946b110`.**
   - `946b110` (`Role: human`; its parent is `a1ef685`, "Merge M3-T1a") changes four places in PLAN: §6's layout (`ir/` `[trusted]`), §10.4 (`ir` among the trusted components), §11.2 (the IR's records, reader, writer and validator, and `frontend/{ir,…}`, go to the trusted builder; "IR plumbing" leaves the untrusted builder), and §13's trusted line. §13's claim is not touched.
   - `git diff 946b110 M3-T9f -- PLAN.md` and `git diff 946b110 main -- PLAN.md docs/promise/` are both empty. `main`'s one later commit, `7b5e665`, changes three governance files only.
2. **The quote.**
   - The line `**Trusted:** …` from `git show 946b110:PLAN.md`, and the quoted line from `git show M3-T9f:docs/promise/soundness.md` without its `> `, are identical (`cmp`; both sha256 `d900d04b…de2f5`). `main`'s line is the same.
   - The quote has both sentences, PLAN's pointer to `soundness.md` 6.4 included. The words that introduce it, "as written since the person's governance change (`946b110`)", are true: PLAN has not changed since.
   - Section 2's quote of the claim is unchanged, and still matches PLAN lines 659 to 662 at `946b110`.
3. **The first sentence, described.**
   - *Section 6's lead.* "PLAN's line has two sentences; in this section, *PLAN's list* is the first." That is right: the first ends at "where it is used.", and the second starts at "**On the path, …**". Then: PLAN §11 builds this list as trusted code, and `frontend/ir` from the change. PLAN §11.2 at `946b110` agrees, and so do the files that decide: `agents/paths.toml` gives `frontend/ir/**` to `builder-trusted` and denies it to `builder`, and `REVIEW_RE` matches `frontend/(ir|…)/`.
   - *6.1's table.* It gains two rows, after the emitter. The table's order is now PLAN's: ASM, the lifter, the structurer, the checker, the Kotlin reader, the emitter, `frontend/ir`, `jackson-core`, `AchatesExec` and the models, reflection, the kernel, `bv_decide`.
     - The `frontend/ir` row names what PLAN names (records, reader, writer, validator). It is trusted for what the old 6.4 row said it does.
     - The `jackson-core` row is "under `frontend/ir`'s reader", PLAN's "under the reader". It is trusted for what the old 6.4 row said in its "How it is built" column.
   - *The libraries.* "PLAN's list names two: ASM for the lifter, and `jackson-core` for the IR's reader. This file names the third: `kotlin-metadata-jvm`." PLAN's first sentence names ASM and `jackson-core`. It names no other library, and only "the Kotlin metadata reader", not its library. Right.
   - *"How `frontend/ir` is built"*, now in 6.1. Against the old 6.4 paragraph, the changes are:
     - "becomes", "applies" and "merges" are now "became", "applied" and "merged";
     - "`946b110`, which also wrote PLAN's line above" is added;
     - "as PLAN's list is" is now "as the rest of PLAN's list is", since `frontend/ir` is in that list now.

     The history and M3-R2's sentence are word for word. The facts hold:
     - `git log 946b110 -- frontend/ir` lists eight commits, M0 (`c1e3657`) to M3-T1b (`b0c4eea`, `131502a`). Each has `Role: builder`.
     - No commit after `946b110` touches `frontend/ir`, on the branch or on `main`.
     - The change came right after M3-T1a merged: its parent is the merge.
4. **The second sentence, described.**
   - 6.4's title, "On the path, and built as untrusted code or Lean's", is PLAN's words.
   - Its three rows are PLAN's three parts: "the CLI" is the command line, `frontend/cli`. The rows are unchanged.
   - "How it is built" is untrusted code for the command line and Lean's for the other two, as PLAN says. PLAN §11.2 at `946b110` still gives the CLI to the untrusted builder.
   - The package calls the three trusted in section 6's sense, because a mistake in one can make the claim false. It says that PLAN names them "apart from its list". PLAN does not call them trusted, and the package says nothing to the contrary. The meaning is unchanged: before, five parts were trusted in this sense and not in PLAN's list. Now two of them are in PLAN's list, and three are in its second sentence.
   - The old reasons for `frontend/ir` and `jackson-core` (not yet in PLAN; Jackson listed among the CLI's libraries) are gone, and they no longer apply.
5. **Nothing else changed in the package.**
   - The package diff touches `soundness.md` only. Its hunks are at line 5 (the line that names the revisions) and between lines 172 and 243, all in section 6. 6.2, 6.3 and 6.5 are untouched. `assumptions.md`, `same-behavior.md`, `licenses.md` and `proof-templates.md` are unchanged.
   - *The same parts.* Before: ten rows in 6.1 and five in 6.4. Now: twelve and three. `kotlin-metadata-jvm` is named with its reader, as before. No part is added or removed. Each part is trusted for the same thing, is built the same way, and is checked by the same unchanged checks.
   - *6.4's checks.* Only the paragraph's opening words and "the rest of PLAN's list" changed. "All five" and "these five" are still right: 6.4's three, plus the two that the paragraph now names from 6.1.
   - *References outside section 6.*
     - Section 8, "a bug of the trusted base (section 6, with 6.4)", still holds.
     - "PLAN's list" in sections 2 and 3 is the claim's list of assumptions, and section 6 scopes its own definition to itself. Decision "M3-T9f", item 2, says so.
     - The one mention of §13 in the other three files (`assumptions.md` section 3) is about the claim.
6. **The summary.** I checked each hunk against the package and against `946b110`.
   - The lead, "How to read" (the diff commands, the round-5 files, the next round as M3-T9g), and the new (M3-T9f) bullet of "When to approve" are right. So are item 23, question 2 and the new section 5.
   - Item 23 now starts from "PLAN §13's trusted line": its first sentence has `frontend/ir` and `jackson-core`, and its second has three parts. "The four" becomes "these parts". No decision changes.
   - The old sections 5 and 6 now say "not edited by M3-T9e" and "not edited by M3-T9d". Each adds that P1, in M3-T9e's wording, and P6 were made in `946b110`. That wording matches `946b110`'s commit message and decision "M3-T9f". I did not open revision note 5.4 to compare the words.
   - The sections after the new 5 are renumbered. No file under `plan/`, `docs/notes/`, `docs/promise/`, `STATUS.md`, `PLAN.md` or `RUNBOOK.md` points to the summary's sections 5 to 8 by number.
7. **Section 6 of the revision note** matches the diff, row by row, with one exception, observation 1 below.

## Observations, not findings

None changes a meaning, and none needs a round.
1. *The `jackson-core` row.* Section 6 of the note and decision "M3-T9f", item 3, say that the row gives 6.4's "what it does" "word for word". It does not. "Splits the text of an IR document into tokens for `frontend/ir`'s reader" is now "It splits the text into tokens for the reader". The row's "Where" column and first sentence say which text and which reader, so the meaning is the same. (`STATUS.md` shows that the reviewer noted this too.)
2. *Three governance lines.* Section 6 of the note, decision "M3-T9f", item 8, and "Needs a human" in `STATUS.md` say that `ops/agent`'s `REVIEW_REQUEST` and the "Your paths" line of both `builder-trusted` prompts still lack `ir`. That is true of `946b110`, which this branch starts from. On `main`, `7b5e665` has since added it: `REVIEW_REQUEST` now reads `frontend/{ir,lift,structure,own,emit,kotlin}`. After the merge, these sentences describe a state that is past. None is promise text. (`STATUS.md` shows that the reviewer noted this too.)
3. *The summary's (M3-T9e) bullet in "When to approve".* It now reads "`soundness.md` says that `frontend/ir` is trusted code from your governance change, which the operator applies right after M3-T1a merges". `soundness.md` now says "applied" and "merged". The bullet is marked as M3-T9e's, and the (M3-T9f) bullet right after it gives the current state.
4. *The note's list of the summary's edits* leaves out three small hunks: the "Items marked" line (it adds M3-T9e, which was missing, and M3-T9f), and the two "PLAN: not edited by" lines in the old sections 5 and 6. Decision "M3-T9f", item 6, names the latter two. None changes meaning.

## Not checked

- The hunks of the revision note in sections 1 to 5: outside this check's reading, as the task says.
- The rest of the `plan/M3-tasks.md` diff, and `STATUS.md`'s, beyond the M3-T9f section and the lines quoted above.

## Fixtures

None filed, as the task asks. No gate was run, as the task asks (decision "M3-T9f", item 10). This step changes only `docs/reviews/` and `STATUS.md`. The hook runs `make t0`.
