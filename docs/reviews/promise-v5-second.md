status: approved

M7-P1 second opinion, round 1, 2026-10-24. Reviewer, lane S2 (cores 16–19). Compared v4 at `main` (`90d0a0fc1`) with the v5 draft at `6c4b6e462`; the promise files at that head are the architect's `c5d9c8544` draft. The architect's required handoff line is committed in `21295cb53` and present at the starting head; the starting tree was clean.

Property: every case and claim of v4 must survive in v5 with the same meaning and scope, with no new claim and no deletion of a sentence carrying a case or claim. The layout must also retain M6-G4's R1 interpretation and put `evidence-assumptions.md` under the promise checker’s glob.

Reading boundary: no branch note or review file was opened, including the draft summary and the first review. The initial search for M7-P1 in STATUS inadvertently displayed a truncated first-review status entry (including its F1 and part of F2); this exposure prevents claiming a fully blind reading. The comparisons, quotations and scenarios below come from the promise texts and the task's cited plan, not that entry.

## F1 — The core page makes implicit conditions part of the manifest's list and omits one from its enumeration

**v4 sentences.** `assumptions.md` section 3, line 239: “Three conditions are part of every A without being listed, because they are about the JVM and the code it runs rather than about one method:”. Its run-conditions paragraph, line 301, also includes “the condition that `soundness.md` section 5, item 2 states on the classes of the pinned Kotlin standard library's packages, for a method whose IR document a run of Achates with that library on its class path wrote.” The following sentence is: “Like the standing conditions, it is part of A without being listed.”

**v5 sentence.** `soundness.md` line 17, “The conditions”: “A is what the manifest lists (`assumptions.md` section 4): its words (`nonnull`, `unshared`, `disjoint`, `in_range`, `clinit_ok`, `extracted_constants`, `closed_world`, `no_stack_overflow`, `no_oom`; `assumptions.md` section 2) and the three standing conditions of `assumptions.md` section 3 (*The JVM and the classes*; *Code that Achates did not read*; *No other virtual machine error*).” The v4 sentences quoted above remain unchanged in v5's `assumptions.md`.

**Difference and concrete scenarios.** A reader checking an ordinary accepted method's manifest will not find the standing conditions listed: v4 expressly says that they are implicit. The new assertion says that they are listed. Further, its enumeration of A stops at the words and three standing conditions, although v4 explicitly adds the Kotlin-package condition.

For the latter distinction, take an accepted `static int inc(int x) { return x + 1; }` whose document was extracted with the pinned Kotlin library on the class path. Before calling `inc(5)`, let program code define an otherwise unused class in a package of that library, from bytes supplied by no element of the extraction class path, with all the other conditions satisfied. V4 `soundness.md` section 5, item 2 puts that execution outside A “whatever the class does, and whether the activation runs its code or not.” The unused class need not be a platform class on which this activation depends, nor change the behaviour of any method that it calls. The core page's purported enumeration therefore omits a condition that decides this case. This is a conflicting summary, not a finding that the preserved detailed sections have lost the exclusion: line 7's precedence rule and the retained 3.1 still supply the full reading, but cannot make the new assertion about what a manifest lists true.

**Repair.** Replace the enumeration with: “A comprises the conditions expressed by the manifest's words, the three standing conditions of `assumptions.md` section 3, and, where applicable, the Kotlin-package condition of section 5, item 2 below. The latter conditions are part of A without being listed.” Keep the links to the vocabulary and manifest-emission rule, without describing implicit conditions as emitted entries. No new `assumes` word or checker change is needed.

**Owner:** architect, M7-P1 draft repair; second opinion checks the repaired core against v4.

## F2 — The moved evidence table does not carry the required R1 wording

**v4 text.** `soundness.md` section 7, line 262, the “Heap-shape monitor and verdict evidence (checks 3 and 4)” row: “On every differential run and every fixture (from M3)”. The same row says: “An ACCEPT's evidence is its differential run under the monitor”.

**v5 text.** `evidence-assumptions.md` section 1, line 22 has the same two passages, still with unqualified “every fixture”. `soundness.md` section 7, line 274 says the moved text is “unchanged but for its references”.

**Difference and concrete scenario.** There is no wording difference here; that is the unmet acceptance requirement. `plan/M7.md`, “Carried from M6”, line 155 explicitly specifies R1's reading: verdict evidence “on every differential run and every fixture” names verdict fixtures with class files. `plan/M7-tasks.md`, M7-P1, requires that wording to be kept in v5. A document-only checker fixture with an IR document and no class files has no JVM method to run under the monitor. Reading the relocated row as applying to that fixture promises evidence it cannot supply. R1's qualification distinguishes that scenario without weakening the promise for verdict fixtures with class files.

**Repair.** Qualify the row's fixture phrase as “every verdict fixture with class files”, preserving the differential-run clause and the ACCEPT/REJECT evidence rules. Record R1 as a wording clarification in both the moved-section notice and the new file's introduction; after that repair, “unchanged but for its references” alone would be inaccurate.

**Owner:** architect, M7-P1 draft repair; the two reviews check the clarification, and the person retains approval of the package.

## Comparison that did not produce a finding

- Compared all five v4 Markdown files with the six v5 files. Of 702 nonempty v4 lines, 661 occur verbatim somewhere in v5; inspected the other 41 and the added text. This count is a relocation aid, not a semantic proof. The four moved sections retain their operative text with reference changes. The image-check paragraph split was also checked exactly after the explicit reference and forwarding substitutions. No missing operative body sentence was found. The old introductory contents list is replaced by navigation; version/approval history is updated as draft metadata. `licenses.md` and `proof-templates.md` are byte-identical to v4.
- Checked the relocated launch conditions, both ways of admitting an execution on another JVM, the distinction between a pinned image and an image writable by a user, the Kotlin-package exclusion and hidden-lambda exception, nullable arguments, whole-footprint borrowing, the distinction between a divergent execution and a stopped run, and the timeout comparison table. Apart from F1's conflicting core description, their cases remain present. The changed numbered references lead to the moved sections, and the old section numbers retain forwards. The moved divergence argument's “first two bullets” is still read as the return and throw bullets of the claim; an explicit `soundness.md` section 2 citation would make that reference clearer.
- No new manifest vocabulary word, changed golden or product-code change is part of this draft. These are text-review scenarios, not runtime defects; no executable fixture or `achates evidence` run was added.
- Read `scripts/check-promise.sh`: its `for f in docs/promise/*.md` loop includes `evidence-assumptions.md`. Running it returned 1 and explicitly reported that new file as absent from the lock, plus the three changed files. That is the expected draft state, not a finding or a reason to edit the lock. Log: `build/promise-v5-second/check-promise.log`.
- No gate for this docs-only task, as `plan/M7-tasks.md` specifies. The required root Gradle warm-up and commit validation are recorded under the second-opinion line in STATUS.


## Round 2

**Verdict: approved. Open findings: none.** F1 and F2 are closed by the repairs below. This approves the layout-only equivalence review; the person still approves the promise package and its lock.

**Checkpoint and scope.** Reviewed on `d71f6c89d` (2026-10-24, reviewer, lane S2 cores 16–19, nothing timed). Before any edit, the tree was clean and the architect's line “M7-P1 architect, round 1's repairs; round 2 of both reviews next” was committed in `9e73b790f`. This file's first line was actually `status: rejected`, not the task's reported `status: requested (round 2)`; the explicit round-2 instruction supplies the request. V4 is `main` at `6dde5aeae`: its promise tree is byte-identical to `90d0a0fc1`'s (tree `5a9a3591c9e274242faedf8721a4a82bda0b312a`). V5 is the current draft, identical to the repair commit's promise files. Inspected every repaired line in `git diff ebc1ec671..d71f6c89d -- docs/promise/`: two in `assumptions.md`, five in `evidence-assumptions.md`, six in `soundness.md`.

**Property.** Every v4 case and claim must retain its meaning and scope in v5; layout and reference repairs may neither add a claim nor remove an operative condition. The evidence row must retain the required M6-G4 R1 reading of v4's “every fixture”. V4 alone is the semantic baseline, with that interpretation required by `plan/M7.md`, “Carried from M6”, and `plan/M7-tasks.md`, M7-P1.

**Reading boundary.** No branch note or other review file was opened, including `docs/notes/promise-v5-summary.md` and `docs/reviews/promise-v5.md`. The required initial STATUS and plan searches did expose summaries of the other review and its verdict; therefore this is not claimed as a fully blind reading. The checks below use the promise texts, this review's own round 1, and the cited specifications, not those summaries.

### F1 — closed

The repaired core (`soundness.md`, “The conditions”, line 16) says the three standing conditions are “part of every A without being listed”, then includes the Kotlin-package condition of section 5, item 2, qualified by extraction with the pinned library on the class path. This matches v4 `assumptions.md` section 3, its opening and *Run conditions* paragraph, and v4 `soundness.md` section 5, item 2. The manifest vocabulary and section 4's emission rules have not changed.

Rechecked both round-1 scenarios: an ordinary manifest need not contain standing-condition entries; `inc(5)` extracted with the pinned library is outside A if the JVM has defined an otherwise unused class in one of its packages from bytes supplied by no extraction-class-path element. The repair preserves that exclusion even when the activation never runs the class's code. The detailed clause still supplies its library-generated hidden-lambda exception and distinguishes definition from use of changed bytes. No further repair is needed.

### F2 — closed

The moved table (`evidence-assumptions.md` section 1, line 22) now reads “On every differential run and every verdict fixture with class files, whose verdict is about code that the JVM runs (from M3)”. A document-only IR fixture no longer promises an unavailable JVM witness; a verdict fixture with class files retains the evidence rules. The differential-run clause and the ACCEPT/REJECT evidence sentences are unchanged. This is the R1 interpretation required by the task, also stated in decision “M6-G4-r1”. Both the new file's version paragraph and the forward at `soundness.md` section 7 explicitly identify this wording clarification. No further repair is needed.

### Every other repaired sentence

| Repaired location | V4 source and check |
|---|---|
| `soundness.md` core's precedence rule, line 7 | V4 sections 1–8 and their definitions remain authoritative for both omissions and conflicting shorthand. In particular, the core's quoted non-null claim cannot override v4 3.1's nullable-parameter reading. The repair adds no case to the claim. |
| Core exclusions, line 24 | “time, and memory” is restored from v4 section 4 and `same-behavior.md` section 4. Equal results with different running times or memory use remain within the same comparison. |
| Core externals, line 26 | “in `AchatesExec`” restores v4 section 5's exact location for Kotlin models. A model somebody supplies elsewhere does not become a promised external. |
| Core trusted base, line 28 | The section 6 reference and pinned `kotlin-metadata-jvm` qualification match v4 6.1's reader row and its paragraph “A library that a part reads its input through is trusted with that part.” A metadata-library error is still in the trusted base; this adds no trusted component. |
| `evidence-assumptions.md` contents, line 8 | V4 `assumptions.md` section 5 is “How the tests meet the words”; its body says run conditions cannot be chosen. The repaired contents no longer assert that construction establishes every run condition. An execution that overflows the stack remains a mismatch to investigate, outside A. |
| Evidence introduction's references, line 12 | “all in section 3 of this file” now identifies the relocated controlled launch, evidence options and two image checks unambiguously. Those checks are still v4 `assumptions.md` section 5's, distinct from the tool's own check moved to section 5 of the new file. |
| Evidence divergence argument, line 43 | “the first two bullets of the claim (`soundness.md` section 2)” identifies the return and throw bullets that v4 section 7 meant. Neither the finite-unfolding argument nor its continuity obligation changes; no timeout becomes evidence of divergence. This also closes round 1's reference observation. |
| `assumptions.md`, lines 246 and 248 | Both formerly bare “section 5, item 2” references now name `soundness.md`. That is v4's Kotlin-package condition, already explicitly named in each surrounding discussion. The content comparison still relaxes only JDK classes, and the Kotlin-package condition still remains a condition under the second way. |

No new finding arose from these scenarios. `same-behavior.md`, `licenses.md` and `proof-templates.md` are unchanged by the repairs; the latter two are also byte-identical to v4. No new `assumes` word, golden, executable fixture or product change is part of this review. These are text-equivalence checks, so no `achates evidence` run is applicable. No gate for this docs-only review; the approval and merge gate remain with the person's workflow. Required Gradle warm-up and t0 validation are recorded under this round's STATUS line.
