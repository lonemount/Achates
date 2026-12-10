# M6-T4b-f1: merge continuation (2026-10-20)

## First preflight, before the split merge

Builder-trusted, lane S2 (cores 16–19). Starting HEAD:
`67862a4f9fc3f5001e1a23700b54b48c677612d8` (round 1 approved, gate recorded).
Main: `325f3d9a22975e99be4a2dfc7334d87d1770e5f0`.

## Required first check

`git log --first-parent main --oneline --grep='Merge M6-T1e'` found
`325f3d9a2 Merge M6-T1e`. The prerequisite is met.
Read the saved task and review state, the design note (in particular sections 4,
7 and 10), step 1 and 2b notes, and the plan's “M6-T4b-f1 · designed”, step 1.
Round 1's O17 remains open for the merge's limited round: `call` now admits
maybe-null arguments into `refs`, so `callBot` must use TJ4(b) only at `Ref`
operands. TJ4(a) also applies at the admitted `M` arguments, `State.read`'s held
slot, and `move`'s held-slot rewrites, as section 10 says. No implementation was
attempted before the merge preflight passed.

## Conflict census and stop

`git merge-tree --write-tree --name-only HEAD main` exited 1, trial tree
`e789df9c160a77b45fa9b049f2e80409ad6960f8`.
[Full output](m6-t4b-f1-merge/preflight.txt).

Three conflicts are within `builder-trusted`'s paths:

- `docs/ownership.md`
- `frontend/own/src/main/java/achates/own/MethodAnalysis.java`
- `frontend/own/src/main/java/achates/own/State.java`

Nine conflicts are outside that role's allowlist in `agents/paths.toml`:

| Path | Role that owns the path |
| --- | --- |
| `mutation/patches/own-off-alias-return-fresh-moved.patch` | builder |
| `mutation/patches/own-off-alias-return-params-borrowed.patch` | builder |
| `mutation/patches/own-off-alias-store-fresh-allocations.patch` | builder |
| `mutation/patches/own-off-alias-store-params-borrowed.patch` | builder |
| `mutation/patches/own-statics-store-into-owned-tree-allowed.patch` | builder |
| `mutation/patches/own-summary-drop-callee-writes.patch` | builder |
| `mutation/patches/own-summary-drop-receiver-writes.patch` | builder |
| `mutation/patches/own-summary-writes-move-readonly.patch` | builder |
| `tests/fixtures/review/M4-T2b/README.md` | reviewer |

The continuation explicitly says “any other conflict … stops the merge,
recorded.” The plan's R10(a) likewise requires conflicts to be read by role,
with a split merge or an ordinary port of one role's files. This preflight
therefore stops the merge before `git merge main`. No merge is in progress, no
hunk was resolved, and no product, patch, fixture, golden or review file changed.
Rule 5's post-merge STATUS reading, the section 10 implementation and maybe-null
module test, acceptance commands, golden comparison and review-set run have not
started. No gate ran, as this lane's brief specifies.

## Handoff

The operator needs role-correct ports of the eight patch conflicts and the
review README conflict before the trusted-builder merge can continue. Re-run
the prerequisite check and preflight against the then-current main. If only
trusted-path conflicts remain, resolve each by both texts' meaning and record
each hunk here; merge main, record rule 5 in its own commit, then apply section
10 including O17 and its module test. Continue with the specified acceptance
commands and request the limited round, keeping round 1.

`STATUS.md` reopens the task under “Tasks in progress”; its previous triage
completion is retained there as historical validation. The review's first line
stays `status: approved` because no merged code or section 10 repair exists to
request review of yet.

## Commit validation

The required foreground root Gradle command and `make t0` are recorded below.

`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` ran in the
foreground after the final STATUS edit: PASS, exit 0, W4.845 s, quiet.
[Output](m6-t4b-f1-merge/root.log), [result](m6-t4b-f1-merge/root.time).
No known native-trace stop observed. The first timing-wrapper attempt could not
start because `/usr/bin/time` is absent (exit 127); the command itself then ran
once under Python's elapsed-time measurement, with no timeout override.

`make t0`: PASS, exit 0, `total ok wall=13.5 budget=60 limit=180.0
C=15.6 f=1.78 judged=8.7 Q=4/1 S=240.0`; every step ok, Gradle test memoized.
[Full output and table](m6-t4b-f1-merge/t0.log). The normal pre-commit hook
runs t0 again; it is not bypassed. `git diff --check` passes.

## Merge step (c), builder-trusted, 2026-10-20 (S2)

Starting HEAD `ae9acebe912f55ba0e77a0a1ac7cb4ac86060b9d`;
main remains `325f3d9a22975e99be4a2dfc7334d87d1770e5f0`.
Steps (a) (`10ce03bc1`, record `919394409`) and (b) (`fbca6c8be`,
record `ae9acebe9`) are committed ancestors. The eight patches and the review
README equal main's bytes. Preflight names exactly the three permitted files;
trial tree `941f19527e78ff12289b56aa2106b6745d88268c`.
`git merge --no-commit main` produces those same three conflicts, no other.

### Every conflicted hunk (marker line numbers before resolution)

| File / hunk | Both meanings retained |
| --- | --- |
| ownership, 50 (Limits) | Main's accumulated ascending heads and unchanged statement/depth budgets; this branch's “any of the three limits” and entire TB paragraph, including held slots and round-entry shapes. Main's obsolete “either” is superseded by the third bound, as section 4 directs. |
| ownership, 373 (iteration) | Main's accumulated join (`h_n` retained), null-refinement example and final-pass-only reasons, summaries, resolution and outward sends; this branch's typed-junction sentence before the two-implementations clause. The branch's unaccumulated recurrence and old claim about monotone accepted transfers are superseded by KN4's explicit recurrence. |
| ownership, 436 (SCC) | Main's sentence requiring accumulated heads, including lost nullable back edges; this branch's typed-shape finiteness and TB bound replace the old dimensions/acyclicity parenthesis. |
| MethodAnalysis, 924 (field read) | Main's nullable flag and `State.read` group/hold behavior; TJ1 filters the candidates first, keeps left-out paths stale, and retains untypedRead's reports and Ref-only bottom. A stale result makes no held slot. The untyped read's nullness and constructor report read the same slot flag as KN4. |
| MethodAnalysis, 999 (element store) | Main's complete operand-before-write row, unconditional universal write, null/alias reports and move/index rules. The operand path is saved before entering TJ2, preserving O9 even for a planted static-root move. Arrays are always typed by V-STORE-1. |
| MethodAnalysis, 1083 (field store before write) | Main's slot flag, operand classification, class flow and universal write; TJ1 guards before slot formation at an untyped usable base. Its separate row keeps reports and facts for both Ref and permitted M values, with no omitted slot/write. |
| MethodAnalysis, 1111 (field store value) | Main's copy/move/conditional-move branches, nullable DA rule and facts; definite moves enter TJ2, conditional `M((A(s)))` moves form only the already-typed slot, as section 10 says. |
| MethodAnalysis, 1151 (move) | Main's definite move rewrites group bindings and held slots together, after universal write. Its mutation-sensitive body stays intact as rewriteMove, surrounded by move/TJ2. This branch's obsolete pre-KN4 copy/killCovered helpers and repeated writes are superseded by main's universal write. |
| MethodAnalysis, 1280 (move tail / TJ helpers / TB) | Main's whole-group binding rewrite and index-invalid hold removal; TJ2 reads the actual moved operand, omits incompatible rewritten binding paths and holds, stales affected bindings, and ends only a definite Ref move in scope. This branch's TJ0/levels/L helpers remain; TB reads State.paths, covering every group's binding and held slots even without locals. |
| State, 94 (state representation) | Main's complete group representation, copies, nullable refinement and read/hold behavior; this branch's absorbing bottom guards extend across all mutators so a junction's bottom cannot be revived by assignment, DA, L or invalidation. paths() exposes all binding paths/holds for TB without asking a root's type. |

No resolution needs a new policy: note sections 3.3, 3.7, 4 and 10, and
ownership sections 4, 5, 5.0 and 5.1 supply each combination. No other
conflict, no promise vocabulary or same-behavior change, and no budget change.
The automatic merge's call effects already use formedAt for both Ref and M
entries. O17 remains deliberately separate: callBot currently sees the newly
expanded refs map and must receive only the Ref entries for TJ4(b).

### Spec/API reading and preservation

Re-read [JVMS 21 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2):
its null-to-class/array assignability rules admit null regardless of the
non-null path's class; interface destinations also admit unrelated class
references. This is why only Ref and reference-class scope justify TJ4(b).
No verification rule changes.

Recomputed section 7's protected-run/exact-plant audit on main's merged base,
using the earlier reader with BASE changed to `325f3d9a2`, without its patch
check (step (d)'s). All 64 own hunks / 37 distinct removed lines and all 73
exact plant texts preserved: zero protected changes. The move's original
return/transform run stays unchanged in rewriteMove to keep insertion plants.
No patch check or patch edit in this step.

Added module tests for held-slot filtering and rereading a surviving no-local
group, and TB at L/L+1 for held slots and no-local group bindings. O17/F3 tests
follow in the section 10 commit. Validation commands/results are appended below.

### Merge commit validation

Required foreground root command `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`: PASS, exit 0, W291.185 s. No M6-flake3 stop. [Log](m6-t4b-f1-merge/c-root.log), [timing](m6-t4b-f1-merge/c-root.time). TypedJunctionsTest: 17 tests, zero failures (including the two new held-slot cases). The ordinary make t0 and commit hook follow; neither is bypassed. The preservation census is [hunks](m6-t4b-f1-merge/c-hunks.tsv) and [plants](m6-t4b-f1-merge/c-plants.tsv). Source/spec/test diff whitespace is clean; whitespace already present in main's imported logs is left untouched.

### Rule 5 (a commit of its own after merge f76607823)

Read `git diff main -- STATUS.md`. The additions are this task's planned row,
claim and its design/review/implementation/merge history. There is no removed
main line. Compared main to the previous merge base `afb69cb3e`: one removed
line (blank), zero restored nonempty lines. Nothing needs removal; main's
header and records and the M6 milestone token stay. This reading and the
STATUS line are committed separately before O17.

Explicit `make t0`: PASS, W45.9/180 s, C85.8, f1.70, judged50.4/240 CPU s.
Merge commit `f76607823`'s ordinary hook: PASS, W23.4 s, C42.1, f1.78,
judged23.6/240 CPU s. All steps ok, no limit end, no bypass. The root
command runs again below because this commit edits STATUS.

Rule-5 foreground root command: PASS, exit 0, W278.729 s, no M6-flake3 stop ([log](m6-t4b-f1-merge/c-rule5-root.log), [timing](m6-t4b-f1-merge/c-rule5-root.time)). Explicit T0: PASS, W11.4 s, C26.0, f1.00, judged26.0/240 CPU s ([table](m6-t4b-f1-merge/c-rule5-t0.log)). The ordinary commit hook follows.

### Section 10 / round 1 O17

After merge `f76607823` and rule-5 commit `4c6826846`, call still uses
`refs` containing both Ref and M for all row reports, independence and typed
read/write effects. A second map, `definiteRefs`, captures only Ref arguments
in the statement's incoming state. Only that map is passed to callBot.
Its existing signature and its reference-class scope remain intact. In
particular a Ref invalidated by a sibling argument's write is still a Ref
operand of this call; an M that happens to be refined elsewhere is not made
one here. No effect is dropped from refs and no report is suppressed.

The module document `typed-junctions/asq.json` is step 0 round 2's asq probe,
now a module resource: a V1 upcast to its node, narrowed to V2 on one arm and
null on the other, passed to a nullable V2 parameter, then a write to p.n.
Both the no-effect and writing callee callers must keep writes [p]. The
boundary test injects the resulting M(P0) into call with read/write summary
shapes; both effects are omitted, the state remains unchanged, and the Ref
control still ends it. This directly reaches O17's newly expanded set.

Before the repair, the two new tests fail and only those two fail: the
safe-cast caller has writes [] and the boundary call returns bottom
([failure messages](m6-t4b-f1-merge/c-o17-before.txt)). The checks are unchanged
when the implementation is repaired. Earlier F3's counterexample therefore
has a regression independent of the callBot-only reflection tests.

The field-read group rule holds only the already filtered typed path; move
filters bindings and held slots together; maybeMove forms only its typed
slot. Those section-10 sites were combined in the merge, with held-slot/TB
tests there. F3/O17 adds no reason code, assumes word, flag or promise rule.

### Section 10 acceptance

- `./gradlew -q :frontend:own:test :frontend:emit:test`: PASS, exit 0;
  own 469 tests / emit 128, zero failures, suite-time sums 6.887 / 63.272 s
  (not command wall time). [Output](m6-t4b-f1-merge/c-acceptance.log),
  [counts/times](m6-t4b-f1-merge/c-acceptance-tests.txt).
- `bin/achates fixtures build --out build/fixtures`: PASS, exit 0, W3.757 s;
  2,043 built, zero errors, 89 waiting parts retained.
  [Output](m6-t4b-f1-merge/c-fixtures-build.log).
- `bin/achates fixtures golden`: PASS, exit 0, W13.771 s;
  all 1,956 IR documents, 1,956 manifests and 10,108 Lean modules equal;
  zero missing/failures. [Output](m6-t4b-f1-merge/c-fixtures-golden.log).
  `git diff --exit-code main -- tests/fixtures/expected`: clean. Every golden
  remains main's; no text-directed exception is needed and no golden is edited.
- Recomputed protection after O17: 64 own hunks, 37 distinct removed lines,
  73 exact plant texts, zero protected changes. The patch check is step (d)'s;
  no patch or review fixture is edited or checked here.
- Rule-5 commit `4c6826846`'s hook: PASS, W10.9 s, C13.6, f1.70,
  judged7.9/240 CPU s. No native-trace stop or bypass.

A test-writer fixture for asq's safe cast / nullable call / following write is
listed in STATUS; its module resource and step 0's probe already cover it here.
No gate on S2, and no new Done line for the overall task: steps (d) and (e)
still belong to their owners. The limited-round request follows the section-10
commit so that it can name both that commit and the merge; round 1 is kept.

Section-10 foreground root command: PASS, exit 0, W291.573 s, no M6-flake3 stop ([log](m6-t4b-f1-merge/c-o17-root.log), [timing](m6-t4b-f1-merge/c-o17-root.time)). A source-declaration comparison with main keeps all 46 MethodAnalysis and 22 State method/constructor signatures; the other own classes are unchanged. Explicit T0 and the ordinary hook run next.

Explicit section-10 T0: PASS, W41.8/180 s, C83.1, f1.00, judged83.1/240 CPU s ([table](m6-t4b-f1-merge/c-o17-t0.log)). Main advanced during validation from the merged snapshot `325f3d9a2` to `da7f45ae4` (Merge M6-T1d). This adds no change to the three resolved files, the eight patches, the ported M4-T2b README or the golden tree; validation and the limited request identify the merged snapshot explicitly. The staged split merge is not restarted to chase an unrelated main update.

### Step (c) committed; limited round requested

Section 10 committed as `61636b4e5`; its normal hook passed: `total ok wall=22.9 budget=60 limit=180.0 C=41.8 f=1.76 judged=23.7 Q=4/1 S=240.0`. The review request names merge `f76607823`, rule-5 commit `4c6826846`, section-10 commit `61636b4e5`, range `main...M6-T4b-f1` and round-1 O17, and retains every earlier round. STATUS marks step (c) done and hands off to builder (d), then reviewer (e), keeping the overall task in progress. The root command runs once more below because this record edits STATUS.

Final-record foreground root command: PASS, exit 0, W277.904 s, no M6-flake3 stop ([log](m6-t4b-f1-merge/c-request-root.log), [timing](m6-t4b-f1-merge/c-request-root.time)). Final explicit T0 and the normal hook follow before the request is committed. No gate was run or requested on S2.

Final explicit `make t0`: PASS, W10.9/180 s, C13.6, f1.00, judged13.6/240 CPU s ([table](m6-t4b-f1-merge/c-request-t0.log)); no limit end or bypass. The normal commit hook remains enabled. Step (c) is complete; next is builder step (d), then reviewer step (e). Nothing was pushed.
