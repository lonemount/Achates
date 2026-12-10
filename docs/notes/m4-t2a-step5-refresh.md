# M4-T2a pre-activation evidence refresh

2026-10-07, builder-trusted; baseline c327de5b (round-4 approval).
The person requested the nine stale evidence files named in
docs/notes/m4-t2a-round4.md and round 4 of the review before step 5.
This prerequisite is separate from step 5's add-only activation commit.

## Named refresh and inspected diff

Ran in the foreground, 1.272 s wall / 2.329 s CPU:

    bin/achates evidence --update \
      tests/fixtures/review/M3-T1c/Refusals.asm \
      tests/fixtures/java/spec/UnsupClassLiteral.java \
      tests/fixtures/review/M3-T1a/Refusals.java \
      tests/fixtures/review/M1-S1/Mixed.java \
      tests/fixtures/review/M1-T1a/Refuse.java \
      tests/fixtures/kotlin/spec/UnsupClassLiteral.kt \
      tests/fixtures/kotlin/spec/UnsupTryCatch.kt

82 methods judged, 82 pass, zero pending/fail, 19 differential results read.
Exactly nine results changed, in 14 methods. Read every changed result,
and compared parsed old/new files: every other field and method is
unchanged. Headers, verdicts, reasons, kinds and order are preserved.
No fixture, manifest, IR or Lean golden changed.

| Result (relative to tests/fixtures/expected/evidence) | Methods refreshed |
|---|---|
| assembler/review/M3-T1c/Refusals.evidence.json | acmp: shared-versus-copied, 1 activation |
| ecj/java/spec/UnsupClassLiteral.evidence.json | classHash, classHashLong: shared-versus-copied, 2 activations each |
| ecj/review/M3-T1a/Refusals.evidence.json | ident: shared-versus-copied, 1 activation |
| javac/java/spec/UnsupClassLiteral.evidence.json | classHash, classHashLong: shared-versus-copied, 2 activations each |
| javac/review/M1-S1/Mixed.evidence.json | inst: instance differential |
| javac/review/M1-T1a/Refuse.evidence.json | inst: instance differential |
| javac/review/M3-T1a/Refusals.evidence.json | ident: shared-versus-copied, 1 activation |
| kotlinc/kotlin/spec/UnsupClassLiteral.evidence.json | classHash, classHashLong: shared-versus-copied, 2 activations each |
| kotlinc/kotlin/spec/UnsupTryCatch.evidence.json | safeDiv, safeRem, safeLongDiv: shared-versus-copied, 1 activation each |

The two differentials pass without detail; the twelve witness results
pass with the witness id, activations and differing shared/copied results.
Implements existing fixture-format sections 6.2 and 12.1, PLAN 9.4.
No promise or assumption change.

## Unchanged independent judge

tests/fixtures/review/M3-T6/run.sh passes, 17.510 s wall / 23.393 s CPU.
The result reader confirms 992 files / 7,665 methods, all pass, no missing
pairs, eight plants reported, zero failures. All 100 javac/ECJ attribution
lines, witness-memo checks and result-rule probes pass. This runs the
reviewer's judge; the reviewer confirms the refresh in the activation
review. No review fixture or reader changed.

Explicit foreground make t0 passes, 12.7/60 s; all steps ok. Ignored logs:
build/m4-t2a-s5-refresh.log, build/m4-t2a-s5-m3t6.log and
build/m4-t2a-s5-refresh-t0.log. T1/T2 timings are recorded here in the
allowed notes path for triage to transfer to docs/runs/M4.md.

## Step-5 main check

git merge-tree --write-tree HEAD main exits 0 with no conflict;
git merge-base --is-ancestor main HEAD exits 0 (main is b976acc4).
Round 4 already merged this main at 6f788112; no new main commit exists.
All named pipeline and F-task prerequisites are merged (T1b came with
M4-T1a). Activation, Done/waiting edits, gate and affected deep follow
this separately committed refresh.
