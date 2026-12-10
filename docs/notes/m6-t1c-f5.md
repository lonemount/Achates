# M6-T1c: F5's naming text

Builder-trusted, 2026-10-22, lane S1 (cores 12–15, nproc 4,
Q4/1, 7 GiB), starting clean at `97aca96b3`. Read the task history,
the M6 plan and task rules, PLAN sections 3, 4, 6, 7 and 8, the F2
note, and the reviewer's F5 and entry-placeholder observations in
`docs/reviews/M6-T1c.md`. This is the scoped text step before the
reviewer's Reemit4 update and the affected deep.

## Existing emitter forms inspected

`frontend/emit/src/main/java/achates/emit/Translator.java`:

- `translate`, lines 155–163, initializes parameter roots from their
  arguments, then every kept allocation root with `dummy(r.type())`
  when `heap.maybeUses` holds. `dummy`, lines 322–334, writes reference
  placeholders as `(_root_.Option.none : T)`. Prologue steps have no
  source-line comment. `Heap` computes `maybeUses` from the checker's
  use facts in the body and outlines, and orders kept roots with
  parameters first and then allocation roots by index.
- `writeBack`, lines 743–775, collects the ordinary write-back into a
  present-arm list for an `M(p)` argument. `conditional`, lines
  519–527, writes `let R ← if _root_.Java.isnull x then .ok R else
  (do S₁; …; Sₘ; .ok R)`: the present steps end by rebinding the root.
  An empty path contributes `let R := wb<n>`; a field step contributes
  `putfield` and the root's `Option.some` binding. The containing step
  carries the call's source line; the embedded steps render their text
  without comments.

The two additions to `docs/naming.md`, under "Roots and snapshots" and
"Calls", pin those forms in the file's existing style. They implement
ownership section 9, E2/E3, without changing a semantic rule, API,
assumption, implementation, test or golden.

## Foreground verification

Commands ran sequentially as foreground subprocesses. Exact commands,
UTC times, exit codes, wall times and host loads are recorded in
`m6-t1c-f5-data/{root,golden,emit}.{json,log}`.

| Check | Result | Wall seconds |
|---|---|---:|
| `./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` | PASS, exit 0; no MutationNativeTraceTest stop | 4.017 |
| `bin/achates fixtures golden tests/fixtures/kotlin/ownership/OwnNullReturn.kt tests/fixtures/review/M4/KRejects.kt tests/fixtures/kotlin/ownership/OwnKtDataCopyArray.kt` | PASS, exit 0; 3 IR, 3 manifests, 15 Lean modules equal; zero missing/failures | 0.979 |
| `./gradlew -q :frontend:emit:test` | PASS, exit 0 | 64.154 |

The quiet emit command reports no executed-test count. Its retained XML
reports contain 130 tests in 24 suites, zero failures/errors/skips, with
timestamps preceding this session; no newly executed count is claimed
(`emit-reports.json`). The golden command compares only, with no update
option. `git diff --exit-code -- tests/fixtures/expected` passes.

`OwnNullReturn` holds E3's entry placeholder and E2's boundary read.
`KRejects` holds a boundary read and a marker helper; `OwnKtDataCopyArray`
is the reviewer's third focus golden. No existing Lean golden holds the
conditional call write-back: the reviewer holds it in
`review/M3-T4a/documents/m6/M6WriteBack.ir.json`, whose Reemit4 update
belongs to the next step. No fixture or stored result was added.

No gate or deep on S1. The previous lane-T gate remains recorded in
`m6-t1c-post-activation-step4-resume.md`; no fresh gate-green claim is
made for this text. The task remains in progress, the review file keeps
`status: requested` and `main...M6-T1c`, and F5 awaits the reviewer's
Reemit4 step before the affected deep on lane T. No push.

Standalone foreground `make t0` PASS, exit 0, `total ok`: command
W12.375 s; tier W11.5/180 s, C14.3 CPU s, f1.70,
judged8.4/S240 CPU s, Q4/1. Every row ok, no cap or limit end;
Gradle's row is memoized and smoke reports nothing affected. Exact
output/table and timing/load: `m6-t1c-f5-data/t0.{log,json}`.
`git diff --check` passes. The ordinary pre-commit hook runs T0 and
decides the commit.
