# M6-T1c: merge step (3), stopped at the golden scope

Builder-trusted, 2026-10-21, lane L2: cores 9,11, Q2/1, 7 GiB.
Starting branch clean at `f7b28aee5894b797bfdc28bac9e1f488a62d9832`;
main `de463bcd174b57b754e58e406f19bc61cff7ce86`. The records below are in
`m6-t1c-data/merge-t3b-step3-scope-stop/`.

## Prerequisites and source resolutions

Reviewer option (a) is committed at `b7ed1e9c8`, with its completion
record `f7b28aee5`. Triage pre-step (2) is omitted by the operator's order.
The first `git merge-tree --write-tree --name-only HEAD main` exits 1,
tree `c821a28e46536f1c23605e94eadf2e994f977273`, and names exactly
`Lifter.java`, `Structurer.java` and the KRejects manifest. All three fit
builder-trusted's allowlist. `git merge main` starts and has those same
three conflicts. No extra owner conflict was found.

Read PLAN 3, 4, 6, 7 and 8; the task and lane rules in plan/M6-tasks.md;
the existing metadata/API and lane-T notes; IR 2.7/V-CST-1, L38.3,
L38.4, L40, 6a and 13.7; ownership KN4 and KD1/KD4. The source conflicts
are settled by those texts:

- The historical M1 overload keeps the constants supplied by its caller
  in the validated document. Its original overload supplies an empty
  list. M1 still refuses static reads. Replacing this list with the
  world's automatically extracted records would silently discard a
  supplied unused record, against V-CST-1 and ConstantsDocumentTest.
- Diagnostics keep main's `doc.classes()` and `constantsFor(doc, m)`.
  That iterative collector selects the same full field triples as the
  branch's `ExtractedConstants.readKeys`: assignment static loads,
  branches, switches, loops, blocks and outlines, then the document's
  constants filtered in their existing order. Both sides' per-method
  constants requirement is retained. The branch's shared extraction
  collector remains.
- The structurer's three-argument complete-document overload is common
  to both sides. Its comment combines the complete-document description
  with 2.7's exact correspondence between constants and reads.

The automatic merge retains the companions, restricted loader and marker
handling, and the metadata flags in signatures/class records. No other
source file was hand-edited. `candidate-resolution.diff.gz` preserves the
exact five-file candidate against Git's automatic tree, including the
generated goldens discussed below. These source resolutions have no
unsettled interpretation of the texts.

## Required tests and the one-fixture generation

All commands ran in the foreground, one at a time.

| Command | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | PASS, exit 0; every module test task passed | 248.536 |
| `bin/achates fixtures build --out build/m6-t1c-merge-t3b-step3/fixtures --no-cache tests/fixtures/review/M4/KRejects.kt` | PASS, exit 0; 12 classes, 10 judged methods | 2.826 |
| `bin/achates fixtures golden --built build/m6-t1c-merge-t3b-step3/fixtures --no-cache --update tests/fixtures/review/M4/KRejects.kt` | PASS, exit 0; 1 IR, 1 manifest, 5 modules; 3 files changed | 1.018 |
| `./gradlew -q :frontend:lift:test :frontend:structure:test :frontend:own:test :frontend:emit:test :frontend:kotlin:test` | PASS, exit 0 | 55.354 |

The root command's 21 fast-report modules contain 3,571 tests, zero
failures/errors/skips (`root-reports.json`). The five scoped modules'
fast and gate report sets contain 1,767 tests, zero failures/errors/skips:
lift 802+27, structure 315+1, own 473, emit 130+4, kotlin 10+5
(`module-reports.json`; these counts include up-to-date task reports).
No MutationNativeTraceTest stop occurred.

The generated manifest agrees with all ten fixture-header parts:
KRPt constructor NULLABLE_FIELD; KRHold constructor ACCEPT;
KRLate constructor NULLABLE_FIELD; tickOpen UNRESOLVED_DISPATCH;
useOpen/useSealed/anon UNSUPPORTED_TYPE; copyDefault ACCEPT;
elvis AMBIGUOUS_PATH; swap UNKNOWN_EXTERNAL. See header-comparison.json.
No fixture/header disagreement was found and no fixture was edited.

## The scope conflict

The merged fixture retains this branch's accepted KRHold constructor
header. Against main this adds two physical source lines. Consequently
the merged lifter generates these additional updates:

- `tests/fixtures/expected/ir/kotlinc/review/M4/KRejects.ir.json`:
  exactly 83 JSON `line` values change, every one +2. All other parsed
  values, including code, flags, descriptors, classes and marker
  declarations, are identical to Git's automatically merged golden.
- `tests/fixtures/expected/lean/kotlinc/review/M4/KRejects/Funs.lean`:
  exactly the corresponding line-number comments change, every one +2,
  including reason comments. Replacing each old `line N` with
  `line N+2` yields the new file byte for byte.

The manifest also has the corresponding +2 reason locations and the
canonical IR digest `69a5a5bd3d23038c43819fe57b30b39964ef1552eeaf11780d51eeef18cbed9f`.
The generated-goldens.diff.gz and generated-line-shift.json contain the
complete comparison (diffs are byte-preserving gzip). Five other KRejects goldens are unchanged.

The brief authorizes resolution of the manifest and says **"every other
file exactly as git merges it"**. The two additional goldens belong to
builder-trusted (triage also owns goldens), but this explicit scope
restriction prevents retaining their generated updates. Retaining the
automatic bytes would leave stale source locations and an IR/manifest
digest mismatch. Neither changing a fixture to preserve its line numbers
nor loosening the golden comparison is permitted.

Asked explicitly whether to include these two generated line-number
updates; no answer received during this session. The branch therefore
stops before a merge commit. Next: authorize those two additional golden
updates, retry merge step (3), then the planned triage (4) and reviewer
(5). The task stays in progress; round-1 approval remains recorded.

## Candidate T0 and restored branch

The candidate's standalone `make t0` reached its 180 s wall limit in
progressing Gradle tests, exit 2; no test failure was reported. Table:

```text
content hash of the checkout                 ok                  1.8
gradle test (excluding deep, gate)           OVER LIMIT        176.3    176.3
lake build AchatesExec                       ok                  0.1    177.5
total FAILED, wall-clock limit wall=180.3 limit=180 C=255.5 f=1.04 judged=243.8 Q=2/1 S=120.0 tier=t0 host-load=4.81
```

Command W180.994 s; host load start/end 9.26/4.81. The Gradle worker was
progressing and launching children during the run. Full output and
timing: candidate-t0.log/json. This is a failed candidate T0, with no
native-trace stop, and is not used to justify a commit.

Saved all resolutions, generated deltas, headers, report counts and
command logs. The candidate differs from Git's automatic tree only at
the two source files and three KRejects goldens (candidate-paths.txt).
Restored the two post-merge generated working-file changes to their
automatic index bytes, then `git merge --abort` restored the clean
starting branch. No merge, source, fixture or golden change is retained.
No budget, cap, comparison, input count, probe or hook changes.

The restored branch's required foreground root command, T0 retry and
ordinary hook are recorded below before the stopped-record commit.
Gate, affected deep, dry run, activation and a new review request remain
for their planned stages/lane T.

## Stopped-record validation after abort

Required foreground root command on the restored branch: **PASS, exit 0,
W183.982 s**. Every module test task passed; the 21 fast-report module
sets contain 3480 tests, zero failures/errors/skips. No native-trace stop.
Logs, timing and reports: record-root.log/json and record-root-reports.json.
The foreground T0 retry and ordinary hook decide this record commit.

Foreground **T0 retry PASS, exit 0, total ok** on the restored branch:
command W7.302 s; tier W6.7/180 s, C7.8 CPU s, f1.00, judged7.8/S120,
Q2/1. Every row passed, no limit end or native-trace stop. Full output
and timing: record-t0.log/json. The ordinary hook still runs its own T0
and decides the stopped-record commit; no hook bypass is used.
