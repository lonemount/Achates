# M6-T2a: builder-trusted merge step (b)

2026-10-20, lane S1, CPUs 12–15. Starting branch head `c78340f94`
(the architect's committed step (a)); main `4cf7bbbab` (`Merge M6-T2d`).
Decision `M6-T2a-wording`, items 5 and 7, and the person's step-(b) brief
govern this continuation. No gate is run in this step.

## Preconditions and merge

The starting tree was clean. `git merge-tree --write-tree --name-only HEAD
main` exited 1 and named only `docs/ir-spec.md` and `docs/ownership.md` as
conflicts, with no plan file. `git merge --no-commit main` reproduced those
two conflicts. No conflict requires a new design choice or a resolution
outside builder-trusted's paths. The merge imports main's existing code,
fixtures and goldens without hand edits.

The seven resolved hunks, numbered in their original file order:

| File / hunk | Resolution and why both meanings survive |
|---|---|
| IR 1, introductory amendments | Main's default-argument amendment followed by the branch's unsigned amendment, both verbatim. They describe separate extensions. |
| IR 2, section 1's flag paragraph | Keep main's paragraph verbatim and insert the branch's exact `Section 10g describes` sentence before the unchanged null-parameter sentence. The reviewer's text round 2, N12, explicitly directs the second merge's owner to keep task 1's sentence and this text's pointer. Both texts give V-FLAG-1 the same ownership; main supplies the now-merged metadata source and document-wide compiler restriction. |
| IR 3, section 2.6's two parsing bullets | Main's first bullet, including CF1–CF6, and the branch's second bullet, including the module descriptor's flag/version interpretation at any path. The first bullet was unchanged on this branch; the second's filename correction is this branch's approved rule. |
| IR 4, section 2.6's index/reader boundary | Keep the branch's entire CP1–CP4, One reading, Held, P2k and class-path-case text. At its end use main's CF1–CF4/CF5–CF6 reader heading verbatim, replacing the older CF1–CF4 heading. The index rules are independent of main's added class-file checks. Item 5's later wording is deliberately not folded into this merge. |
| IR 5, section 2.6's field paragraph | Keep the branch paragraph verbatim: its KN5/V-FLAG-1 reference assigns both flags to task 1's metadata rule, now section 6a in the merged document. Both sides restrict flags to instance-field records; no flag slot is added or removed. |
| IR 6, validator-section insertion | Keep main's complete 10e (default markers) and 10f (closed trees), then the branch's complete 10g (unsigned boundaries/calls), all verbatim. The numbering already separates these amendments. |
| Ownership 1, introductory amendments | Main's nullable amendment followed by the branch's unsigned amendment, both verbatim. Their rules and implementation tasks are independent. |

Other overlapping files auto-merged: `STATUS.md`, `docs/decisions.md`,
`docs/naming.md` and `plan/M7.md`. The plan files receive no manual edit.
Rule 5's STATUS reconciliation is a separate commit after this merge.

The first whole staged whitespace check also read all historical files
imported from main and reported their existing whitespace. They are left
as main committed them; checks of this step's own resolved documents are
scoped against main.

## Specification reading for item 5

Read [JVMS 21 5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5)
and [5.4.1](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.4.1).
Derivation checks the representation, declared name and superclass/interface
constraints; linking includes verification, which can load more classes.
Parsing a jar entry therefore does not establish the JVM's derivation or
verification result. Item 5 requires the pinned JVM's result as a render
guard. It supplies the exact sentences; this session makes no new rule.

Main's listing at the merge has `roots=20 methods=104 classes=24`, with
`invokedynamic=0 reflective-loaders=0`. Item 5's two placeholders take
104 and 24 from that line, rather than the saved step-0 measurement.

## Validation and continuation

The first required foreground command completed with exit 0:

```sh
./gradlew -q -Pachates.t0=true test :frontend:cli:installDist
```

No MutationNativeTraceTest stop occurred in it. The document merge was
also checked against main for whitespace; sections 10e and 10f equal
main's and section 10g equals the starting branch's byte for byte. Only
the two resolved docs and this note differ from git's automatic merge.
The normal merge-commit hook enforces `make t0`.

Separate STATUS reconciliation, item 5's own commit and the final scoped
module / fixture build / golden checks follow. Results are appended as
they complete.

## Rule 5: separate STATUS reconciliation

Merge commit `96a122c98` succeeded through its ordinary `make t0` hook.
Read `git diff main -- STATUS.md` in full (74 added lines). The union
driver restored 42 nonblank historical lines from the merge base that
main had removed or moved: the C1 gate header, an old in-progress
follow-up, the old plan/host Done records, resolved C1/M5 Findings and
obsolete operator/person questions. Those insertions are removed, with
main's own existing lines retained. Branch-specific task, review and
finding records stay. The validator numbering and the two promise-v4
carry requests are explicitly marked closed by main's merged texts.

The own sub-bullet under the task records the continuation. The required
foreground Gradle command is run again after this STATUS edit before
the separate reconciliation commit; its normal hook still decides.

The post-STATUS foreground Gradle command completed with exit 0 and
no known native-trace stop. `git show --format= c0818b2e --
plan/M6-tasks.md STATUS.md | git apply --check` exits 0 on the reconciled
tree. Both M6 plan files and all tracked expected files equal main.

## Item 5: its own commit

The reconciliation commit is `322dedee9` (normal T0 PASS: W11.1 s,
judged CPU 8.0/240 s). `3f3ff6228` then changes only `docs/ir-spec.md`
and the builder's `kotlin-unsigned.md` measurement marker. Each new
sentence was copied from decision item 5 programmatically; 104 and 24
were copied from main's listing. Only the four prescribed paragraphs of
the IR text change. The rest from `the jar has 994 root classes` onward
keeps its exact bytes, including its original lower-case `the`.
The old eleven-root/94-method/20-class result is marked as round 2's
saved measurement, beside the listing's current numbers.

That commit's normal T0 passes: W83.4/180 s, raw CPU229.0 s,
f1.69, judged CPU134.9/240 s, Q4/1. Every row is ok; no retry, limit end,
known native-trace stop or hook bypass. Its full hook output is
`m6-t2a-merge-data/item5-commit.log`.

## Final scoped checks on the wording commit

All commands run in the foreground, on lane S1, as untimed acceptance
checks, without a gate or affected deep:

| Command | Result | Shell wall / user / sys seconds |
|---|---|---|
| `./gradlew -q -Pachates.t0=true :frontend:ir:test :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:emit:test` | PASS; IR 177, lift 612, structure 313, own 428, emit 126 tests; zero failures/errors | 1.523 / 1.037 / 0.090 |
| `bin/achates fixtures build --out build/fixtures` | PASS; 1,932 built, 1,852 compile memo entries, zero compiles/errors/deferred parts/skipped compilers; 89 waiting parts | 2.058 / 5.948 / 0.877 |
| `bin/achates fixtures golden` | PASS; 1,932/1,932 IR, 1,932/1,932 manifests, 9,988/9,988 Lean modules; zero missing/failures | 2.767 / 8.750 / 0.728 |
| `bash tests/fixtures/review/M6-T2a/run.sh .` | PASS, whole unchanged set; all pins and text checks equal, metadata facts explicitly skipped because no metadata jar is installed | 30.306 / 41.855 / 1.951 |

The acceptance set's eleven-root reach output is its historical step-0
pin, not the listing's current root definition. Neither its inputs nor
its expected result was edited. Both measurements keep their attribution.

Full outputs are in `m6-t2a-merge-data/` (fixture build compressed).
`audit.log` verifies the exact new sentences, the unchanged suffix,
implementation/expected files and both M6 plan files equal to main, and
`c0818b2e` applying with `git apply --check`. **No golden differs from
main and no golden is updated:** the complete comparison above covers
every active IR, manifest and Lean golden; the tree comparison also
covers every tracked expected file. Thus there is no differing golden
to name or justify from the text.

The existing review file and every earlier review/round record retain
their words. This completes builder-trusted's step (b), not the remaining
architect step (c), reviewer's limited round (d) or operator step (e).
The own sub-bullet remains under Tasks in progress for that handoff.
No new review request or gate supersedes that ordering.

The final STATUS edit requires the foreground Gradle command once more
before the record commit; its result follows. The normal hook decides
that commit as usual. No push.

Final post-STATUS foreground Gradle command: **PASS, exit 0**, shell
W0.746 s / user1.015 s / sys0.076 s, no native-trace stop. Full output:
`m6-t2a-merge-data/final-gradle.log`. The record commit follows through
the ordinary hook.
