status: reviewed, round 5, quick check (promise package v1 as revised by M3-T9f: `soundness.md` 6 quotes PLAN §13's trusted line as `946b110` wrote it and describes both of its sentences; nothing else in the package changed; the reviewer neither approves nor rejects)

# Promise package v1, round 5: the reviewer's quick check of M3-T9f

**Reviewer**, 2026-10-03, on branch `M3-T9f` at `848b650` (from `main` at `946b110`), as the promise-package section of `agents/reviewer.md` and the M3-T9f section of `plan/M3-tasks.md` say. The scope is the one the task gives: confirm only that the package quotes and describes PLAN §13 as of `946b110`, and that nothing else changed. No new findings were looked for, no fixture is filed, `make gate` was not run (decision "M3-T9f", item 10; the merge gate decides). Not read: `docs/reviews/promise-v1-second*.md`, as the task says.

Read: `git show 946b110 -- PLAN.md` (§6's layout, §10.4, §11.2, §13), `git diff 946b110...M3-T9f -- docs/promise/ docs/notes/promise-v1-summary.md docs/notes/promise-v1-revision.md`, the current `soundness.md` section 6 in full, the branch's `plan/M3-tasks.md` and `docs/decisions.md` hunks, and `git show 7b5e665` (the one commit `main` gained after `946b110`).

## 1. The property, unchanged

Take any method whose manifest says `ACCEPTED` and any execution of it that satisfies the manifest's `assumes` list A together with the standing conditions of `assumptions.md` section 3. On every such execution the three bullets of PLAN §13 are true of the JVM's activation and the generated Lean function, or a mistake lies in the trusted base that `soundness.md` 6 names. M3-T9f changes where PLAN names two parts of that base, and nothing in the claim.

## 2. The quote

**Confirmed.** The blockquote in `soundness.md` 6 is PLAN §13's "Trusted:" line as `946b110` wrote it, both sentences, byte for byte (a `diff` of the two lines, the `> ` stripped, is empty). PLAN.md is unchanged from `946b110` to the branch head and from `946b110` to `main`'s head: the one later commit on `main`, `7b5e665`, touches three governance files (`ops/agent`, `agents/builder-trusted.md`, `.claude/agents/builder-trusted.md`) and no PLAN or promise text. The lead-in says "as written since the person's governance change (`946b110`)", which is what it is. The claim's quote in section 2 is untouched, as `946b110` did not touch the claim.

## 3. The description

**Confirmed**, sentence by sentence against the two sentences of PLAN's line:
- **Section 6's lead.** "PLAN's list" is defined as the first sentence, for section 6 only; PLAN §11 builds its parts as trusted code; `frontend/ir` "is built so from the governance change", with 6.1 for its earlier code. "Three more things" are trusted in the same sense, and PLAN's second sentence names them "apart from its list". That is how `946b110`'s line reads: the first sentence lists, the second names three parts and says how they are built.
- **6.1.** Two rows after the emitter, in PLAN's order: `frontend/ir` (the records, the JSON reader and writer, the validator), trusted for the IR each stage hands to the next through it; `jackson-core`, the pinned 2.x under the reader, trusted for reading the text as `IrWriter` wrote it, with the old 6.4 row's account of what it does. The sentence on libraries now says PLAN's list names two (ASM, `jackson-core`) and this file the third (`kotlin-metadata-jvm`), which matches the first sentence's "with Jackson's streaming parser (`jackson-core`) under the reader". The paragraph "How `frontend/ir` is built" is the old 6.4 paragraph moved whole; the only changed words are the tense (became, applied, merged), the citation of `946b110`, and "as the rest of PLAN's list is". Its history (M0 to M3-T1b built as untrusted code, no review judged it as trusted code) and M3-R2 (all of it, after M3-T1a merges and after the change, before M3 closes) are word for word.
- **6.4.** The title is PLAN's second sentence's words. Three rows, the command line, Lean's elaborator and Lean's core library; the diff shows them as unchanged context. The reasons are the two that PLAN's sentence gives (untrusted code with no review; Lean's), and the two reasons that explained why `frontend/ir` and `jackson-core` were not in PLAN's list are gone, since both are in it. The paragraph on what checks them names `frontend/ir` and `jackson-core` of 6.1 with the three, and its bullets are unchanged context in the diff, so "these five" and "all five" still name the same five parts and the same checks.

## 4. Nothing else changed

**Confirmed.**
- `git diff 946b110...M3-T9f -- docs/promise/` touches `soundness.md` only, in two places: the line at the top, which adds "by M3-T9f for PLAN §13 as the person's governance change (`946b110`) wrote it", and section 6. `assumptions.md`, `same-behavior.md`, `licenses.md` and `proof-templates.md` are unchanged; the one mention of §13 outside `soundness.md` (`assumptions.md` section 3) is about the claim and is unchanged. The trusted base has the same parts, each trusted in the same sense, each built and checked as before.
- `docs/notes/promise-v1-revision.md`: every hunk in sections 1 to 5 adds, to a sentence that said PLAN is not edited or that P1 to P6 are proposals, that this was so at its round and where the edit was made (`d61b4fe`, `946b110`), with a pointer to the new section 6. None rewrites what a round did. Section 6's table of changes matches the `soundness.md` diff hunk for hunk.
- `docs/notes/promise-v1-summary.md`: the lead, "How to read" (section 6 of the note, the round-5 files, the next round named M3-T9g, the diff command for M3-T9f), a "(M3-T9f)" bullet under "When to approve", item 23 (the two sentences of PLAN's line, the same parts), question 2, a new section 5 for M3-T9f, and the renumbering of the old sections 5 to 7. Each describes the `soundness.md` change as the diff shows it.
- The diff's other files are `plan/M3-tasks.md`, `docs/decisions.md` and `STATUS.md`, which the task names; the plan's pointers for M3-R2, M3-S3 and M3-S4 move from 6.4 to 6.1 with the paragraph they cite. `make check-promise` warns (lock absent) and exits 0.

## 5. Observations, not findings

Two things for the operator, neither a change the package needs:
- The revision note's section 6 says the `jackson-core` row carries 6.4's "what it does" word for word. The row shortens it a little ("the text into tokens for the reader", since the row's "trusted for" already names the text of an IR document and the reader). Same meaning.
- Section 6 of the revision note, decision "M3-T9f" item 8 and STATUS "Needs a human" list three descriptive governance lines as unchanged by `946b110`. `main` has since fixed them in `7b5e665`. True at the branch's base; history after the merge. No promise text depends on them.

## 6. For the person

The package quotes PLAN §13's trusted line as `946b110` wrote it and describes both of its sentences, and nothing else in the package changed. From the reviewer's side nothing stands between the package and M3-S3.
