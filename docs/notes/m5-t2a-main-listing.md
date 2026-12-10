# M5-T2a: the listing after main's round-3 M5-T2d merge

Builder-trusted, 2026-10-09, branch `M5-T2a`, continuing from
`5cf6563f` and `docs/notes/m5-t2a-text-handoff.md`.

## Evidence inspected

The requested main tip is `48453c40` (`Merge M5-T2d`). It contains the
round-3 repair and approval of the original E3. The listing's last change
is `666b9b80`; its exact SHA-256 is
`894d2e8324b471e8e513e4440af1c26801b7922690d8894c0a1021fc8af8522c`.
It has 448,139 lines and 76,373,472 bytes, and starts with
`format achates-jdk-closure/1`. Its image hash is
`737a13c77f49f19769dc08843b8f44b77f4e102fa44adc7e74a2132fa4245ad0`.

Read `docs/reviews/M5-T2d.md`, including round 3's **The redesign**:
“This approval is of the program under `main`'s present E3.”
The next sentence leaves decision “M5-T2a redesign”'s separate step 2
outstanding. `docs/notes/m5-jdk-closure-round3.md` agrees: “The separate
redesigned step 2 is not incorporated here.”

This is a fresh, corrected listing of the original closure, not a stale
render of the redesigned grammar. A foreground
`bin/achates jdk-closure --check` exited 0:
`jdk-closure: 35 roots, fresh listing equals docs/jdk-model-closure.txt`.
It took 28.067 s wall, 29.203 s user CPU, 1.039 s system CPU.

Examples read directly from the committed listing:

| Root | Current listing | Redesigned measurement, not a gate listing |
|---|---|---|
| 00, `Integer.bitCount(I)I` | 6 methods, 3 natives | the root alone |
| 10, `Math.abs(I)I` | 157,085 methods, 1,348 natives, 2,842 Error allocation sites, 12,749 dynamic sites | the root alone |
| 16, `System.arraycopy` | 3 methods, 2 natives | the root, the named native |
| 19, `Arrays.copyOf([II)[I` | 157,085 methods, 1,348 natives, 2,842 Error allocation sites, 12,749 dynamic sites | the root, `Math.min(II)I`, `System.arraycopy`, and the array-clone site |

The measurement column is from `docs/notes/m5-t2a-redesign.md` section 2
and the no-finding step-0 round 2 in `docs/reviews/M5-T2a.md`.
It does not replace the required step-2 listing.

## Renderer API inspected

`ClosureListing.render` writes root masks, initialization nodes,
method/native/throwable/opaque facts, and summaries of instruction counts.
It writes no G verdict or first instruction outside G. The CLI's
`jdk-closure --check` compares that render byte for byte with the file;
success establishes freshness for those rules, not conformity to G.

The program still follows initialization and virtual-dispatch edges.
These are the rules round 3 repaired and approved; step 2 expressly
removes them. Neither the listing nor its successful byte comparison can
supply the G verdicts and rejected-instruction positions required by
`plan/M5-tasks.md`, **The builder-trusted text**.

## Where work stops

Main was merged into this worktree for inspection. The merge was aborted
before committing because T0 still failed over its budget on a quiet host
(details below). The branch is back at `5cf6563f`; no incoming source change
is retained. No authoritative JDK text was written
in `docs/ir-spec.md`, `docs/ownership.md` or `docs/naming.md`, and no
row's admission was inferred from the original closure's summaries.
The R2-N1–R2-N7 insertion draft in
`docs/notes/m5-t2a-text-handoff.md` remains the text handoff.

The task remains in **Tasks in progress**. Its acceptance is
`make gate` once before the text's request; it is not run while the
required source listing is absent. No Done line or text review request
was written. The review file retains the reviewer's no-finding step-0
record.

Next is the already-planned M5-T2d step 2: render the complete
`invokestatic` closure under G, record clone sites and initialization
prerequisites without initializer edges, report each method's verdict and
first rejected instruction, commit the listing, and check the
R2-N1–R2-N7 cases. Then resume the existing text checklist, the single
acceptance/gate run, and the text review request.

Also retain T2d's notes N1, N2 and N4 when writing the native reasons and
G: implicitly constructed JVM exceptions, an Error thrown without a
local allocation, and a synchronized method's monitor without
`monitorenter`. R2's redesign rejects `athrow` and synchronized
methods; no current summary count should be substituted for those rules.

## Verification

The required post-merge preparation
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist`
passed in the foreground. `git diff --check --cached` passed.

Before merging, foreground `make t0` passed in 6.7/60 s.
With main's CLI and differential changes in the working tree, two T0
runs reached only their time budget during the all-methods smoke step.
The first was 60.3/60 s (smoke 40.5 s, 68.7 CPU s); after waiting for
the 1-minute load to fall to 2.90, the retry was 60.1/60 s (smoke
50.4 s, 96.6 CPU s). Every completed step was ok. No budget or profile
changed; the smoke step selected the same 11,414 methods in 1,164 units.

The identical smoke command was then run to completion in the foreground:
`bin/achates diff --method all --affected --profile smoke`.
It exited 0 in 70.095 s wall (120.191 s user CPU, 13.611 s system CPU):
11,414 of 11,414 methods passed in 1,164 units, 570,015 rows,
0 mismatches/errors, 11,414 memoized comparisons. Object inputs still
regenerate under main's repaired comparison key, as recorded in
`docs/runs/M5.md`, **Full smoke and object-generation cost**.

A further T0 retry began after another wait, at 1-minute load 3.69.
The load rose to 5.33 during it. It again failed only over budget:
60.4/60 s, smoke cut at 43.2 s (74.8 CPU s); all finished steps ok.

The last T0 retry started at load 1.62, read 1.24 while running, and
ended with load 0.89. It still exceeded the budget: 60.4/60 s,
smoke cut at 50.7 s (95.7 CPU s). All completed steps were ok.
The container has `cpu.max = 200000 100000` (two cores' quota), while
`nproc` reports four. The successful full smoke above took 133.802 CPU s
in child processes alone. Its measured cost does not fit T0's remaining
50.3 s at that quota. This is the merged CLI/differential path, not a
trusted source change of T2a. No resource setting or test selection was
changed.

After the required quiet-host retry also failed, the uncommitted merge
was aborted with `git merge --abort`. This records the failure outside
the text task rather than bypassing a hook or changing the gate. The
incoming commits remain on main. A future merge of main needs the T0
cost resolved first; this session requests no gate or review of an
incomplete text task.

T0 step timings on the automatic merge tree (seconds):

| Step | Initial merged run | Retry at load 2.90 | Retry at load 3.69 | Retry at load 1.62 |
|---|---:|---:|---:|---:|
| Content hash | 1.8 | 1.7 | 2.7 | 1.7 |
| Gradle test | 1.3 | 0.0 (memoized) | 0.0 (memoized) | 0.0 (memoized) |
| Install CLI | 0.4 | 0.2 | 0.5 | 0.2 |
| Fixture lint | 1.0 | 0.5 | 1.1 | 0.5 |
| Fixture build (affected) | 3.2 | 2.0 | 4.3 | 2.0 |
| Fixture list | 1.5 | 0.8 | 1.0 | 0.8 |
| Golden IR, manifest, Lean (affected) | 8.1 | 2.4 | 2.8 | 2.4 |
| Lake build AchatesExec | 0.1 | 0.0 (memoized) | 0.0 (memoized) | 0.0 (memoized) |
| Smoke differential (affected) | OVER BUDGET, 40.5 | OVER BUDGET, 50.4 | OVER BUDGET, 43.2 | OVER BUDGET, 50.7 |
| Total | FAILED, 60.3/60 | FAILED, 60.1/60 | FAILED, 60.4/60 | FAILED, 60.4/60 |

The fixture steps compared 1,664 IR documents, 1,664 manifests and
8,320 Lean modules: all equal, no missing listed golden or failure.
T0 on the restored branch passed, exit 0, 9.4/60 s; it found no affected
fixture or differential method for the documentation changes.
`git diff --check` passed. The commit hook runs T0 again before committing
the blocker record and this note.



| Restored-branch T0 step | Result | Seconds |
|---|---|---:|
| Content hash | ok | 1.7 |
| Gradle test | ok (memoized) | 0.0 |
| Install CLI | ok | 2.5 |
| Fixture lint | ok | 0.5 |
| Fixture build (affected) | ok | 0.6 |
| Fixture list | ok | 0.8 |
| Golden IR and Lean (affected) | ok | 0.6 |
| Lake build AchatesExec | ok | 0.1 |
| Smoke differential (affected) | ok | 0.3 |
| Total | ok | 9.4/60 |
