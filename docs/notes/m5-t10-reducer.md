# M5-T10b1: command-local loading and the reducer measurement

Builder, 2026-10-10, branch `M5-T10b`, main base `3f825762`.
Scope: step 1 only, R7 and the measurement; no R1–R6 implementation and no
review-set change. The task and decision are on branch `M5-T7d`:
`plan/M5-tasks.md`, M5-T10b/M5-T10b1; decision "M5-T7d and M5-T10, the
second redesign"; `docs/notes/m5-t7d-second-redesign.md`.
`docs/reviews/M5-T7d.md`, "Step 0, round 3, M5-T10", explicitly reports no
finding for M5-T10b and permits M5-T10b1 to start.

## R7 and the observed APIs

Picocli 4.7.7 builds models of annotation `subcommands` eagerly, including
field/option types. `CommandLine.execute` calls the virtual `parseArgs`
method before its existing execution strategy and exception handlers. The
implementation routes with a separate picocli model made only of command
names, then registers and parses the selected real command models. Group
commands (`fixtures`, `licenses`) follow the same rule for their children.
Unselected classes are named by strings in a generated resource.

`CommandIndex` is build-only registration. It reads the existing compiled
command annotations and writes deterministic UTF-8 help metadata, including
hidden commands and aliases. `commandIndex` runs from `compileJava`'s output
and the dependency runtime classpath, without `processResources` on its
classpath; its output is a resource input of `processResources`. Thus help
text has one source, and the build graph has no resource/compile cycle.
R2's cut retains this non-class resource, so help never needs to read an
unloaded command's class file.

The root's runnable uses its injected command spec and output writer, as the
two group commands already do. Main's execution exception handler is retained.
The process contract is PLAN §6.5 and §6.5's command documentation; the
redesign's reference to `docs/cli.md` names a file absent on this base.

The standalone draft compares the eager registration with the lazy one for 127 root,
command and nested-command help/version/error cases: all output, stderr and
exit codes equal. This includes malformed help values, unknown options before
subcommands and option delimiters. Routing accepts opaque option strings;
the real command owns validation. Replacing a placeholder restores the
catalog's sibling order, including on parent error/help paths.
Permanent CLI tests cover this comparison, reuse of one
command line, and class-loading logs from fresh JVMs. Final Gradle acceptance
and the single gate are recorded below when finished.

## The four commands on record, before and after

Project classes only; lambda classes synthesized by the VM have no jar entry
and are excluded. The normalized class-loading records, including each jar
and class name, are `m5-t10-data/commands.tsv`. Original logs are under
`build/m5-t10b/{before,after}/`. The before install is the main product
snapshot; the final after logs use the real Gradle-built R7 install. The
initial draft used an isolated copy until every main review trace finished.

| Command | Before: project classes / CLI classes / project jars | After |
|---|---:|---:|
| `--version` | 61 / 35 / 15 | 5 / 5 / 1 |
| `fixtures lint` | 75 / 35 / 15 | 25 / 8 / 3 |
| `fixtures list --json` | 84 / 35 / 15 | 34 / 8 / 3 |
| `validate-ir --help` | 61 / 35 / 15 | 8 / 6 / 2 |

All four exit 0. Version, lint and validation-help stdout/stderr equal. The
first list comparison crossed the preparatory fixture build and therefore
reported the build's entries in the after output only; after matching that
state, its entire JSON equals too. The list's matched-state baseline log is
retained separately from the original unbuilt log.

## Measurement provenance and method

The host has a deep run with priority and four cores in all. This container's
`cpu.max` is `200000 100000`: two cores. No quota, cap, probe, budget or wall
limit changed. Review measurement runs are sequential, in the foreground,
at lower scheduling priority. Their Bash `time` records user and system CPU,
separately from wall seconds. As with the gate's step table, that excludes
an independently surviving Gradle daemon; historical savings use the actual
step-table CPU, not the new wall times or a guessed daemon allocation.

`m5-t10-trace-sets.sh` runs each of main's 43 declarations containing `cli`
once with `-Xlog:class+load=info:file=<set>/classes-%p.log`. It records each
exit and preserves each JVM's log. Sources, review sets and main's installed
code stay unchanged during that pass. The claim changes no declared part of
STATUS. Some helper JVMs do not pass `JAVA_OPTS`; a trace is a hint, never
proof of a dependency's absence (R3/R5). Empty traces and failed runs receive
no savings credit. Eligibility also requires the declaration to contain
`cli` on both sides of the historical merge.

`M5InstallHistory.java` reads git objects, not another checkout, and reproduces
`install_key`'s main inputs, named scripts, tool-version text, SHA-256 framing
and the host's path collation. Using Java's String ordering instead of the
gate's `sort` initially gave different keys; the driver now invokes that same
sort. Its baseline key is checked against the real gate function, and its
selected inputs against the real `tree_without(install_left_out())` output.
Every before/after install of the nine M5 merges that change those inputs is
present in the content-addressed install store. The key pairs are recorded in
`m5-t10-data/installs.tsv`.

`M5ReducerMeasure.java` fingerprints the external jars and both installed
start scripts whole; the CLI jar's traced class entries and all its non-class
entries; and each other project jar whole when a class was traced from it.
It hashes each file/entry once and uses the table for subsequent sets. The
rest of `reads` is compared by selected paths and git blob content identity,
including the set directory, bin/achates, fixture/output selections, versions
and the declared STATUS part. These are retrospective entry fingerprints and
input-equality comparisons, not installed R4 memo keys or retained passes.
The cut's absence must still be enforced by R1–R5 and checked by R6 in step 2.
Applying R7 traces to older jar entries is a counterfactual dependency
comparison: those old CLI jars still have eager annotations and are not
executable cut worlds. It assumes R7's command-local registration on both
sides. No historical pass is retained by this measurement.

The original main traces also expose the eager-model contamination; R7 traces
are collected during the required single gate by `M5TraceGate.java`, observing
new per-PID log files and their review-script ancestors. This changes no gate
or review script, comparison or cap. Its own CPU is reported and included in
the container's gate accounting. Logs with no review ancestor belong to the
gate's own steps. Any missing/cancelled review trace remains explicit.

## Historical keys and CPU comparison

All 43 main sets pass: 4,950.060 wall s, 1,061.303 user + system CPU s.
The recorded revision is claim-only `a8ab06d8`; its product, review sets and
installed code are exactly main `3f825762`, with an empty working diff at
the start. Normalized traces, key-change flags and CPU weights are in
`m5-t10-data/main/`; per-run timings are `m5-t10-data/main-runs.tsv`.

Before R7, all relevant traces carry the eager-model dependencies. The
comparison on main is:

| Merge | Install-key reruns (eligible sets) | R4 moves | Unchanged candidates | Unknown |
|---|---:|---:|---:|---:|
| `2c801c86` diffmemo | 36 | 35 | 0 | 1 |
| `bd5c2ff6` T9 | 37 | 33 | 0 | 4 |
| `48453c40` T2d, first | 37 | 36 | 0 | 1 |
| `e48f4c31` t0warm | 38 | 14 | 23 | 1 |
| `134af487` T2d, second | 38 | 37 | 0 | 1 |
| `76f18d98` T1-f2 | 39 | 38 | 0 | 1 |
| `4119f1f3` T3 | 42 | 39 | 0 | 3 |
| `1944fcec` F3a | 42 | 11 | 30 | 1 |
| `c6e77bce` T8 | 43 | 5 | 33 | 5 |

An unknown trace still proves a move when its other declared inputs change;
otherwise it receives no savings credit. Moves can therefore exceed the
number of usable traces. A changed install key counts an invalidation of a
previous pass, not a claim that every set had one before the merge.

`M5CpuReport.java` weights comparisons by completed, non-memoized rows of
recorded step tables, keeping raw and judged CPU separately. Related tables
are `docs/runs/M5.md`: diffmemo round 2, T9, T2d round 3, t0warm repair
round 3, T2d step 2, F3a's gate, T8 completion; and
`docs/reviews/M5-T1-f2.md`'s trial-merge gate before 5b. These eight are
builder/reviewer task gates, not unavailable operator merge logs; T9's table
also predates its scope correction. Missing/cancelled rows remain unknown.
T2d step 2 records no table rows and F3a completes no review row, so neither
has an observed review-CPU subtotal. `related-costs/` records coverage and
per-set CPU; `T3-costs/` supplies the complete T3 table as a separately
labelled common cost reference for all nine comparisons. The latter is not
the measured cost of the other eight merges.

The exact M5-T3 merge-gate table is copied from the approved step-0 record
on M5-T7d into `m5-t10-data/m5-t3-merge-gate.table` (merge `4119f1f3`,
parent `10295523`). Its 39 `cli` sets that run bin/achates cost 873.6 CPU s;
the redesign identifies two more without bin/achates, 45.8 CPU s, and one
whose declared path changed, 39.8 CPU s. No set's new wall time is used as
this comparison's cost.

Its full eligible population costs **959.2 raw / 956.7 judged CPU s**.
On main, R4 moves cost 913.4 raw CPU s (including the changed declared
input's 39.8); unknown rows cost 45.8. **Zero CPU is spared before R7.**
The R7 comparison and the single gate follow below.

For M5-T10a the redesign estimates about 175 CPU s saved in this gate's
bookkeeping (178 before). Its final paired bookkeeping benchmark measures
137.192 CPU s saved (209.123 to 71.931; real and planted declarations), per
`docs/notes/m5-t10a-bookkeeping.md`. That benchmark and the actual gate's
bookkeeping are different populations; both comparison figures will be
reported rather than asserting an unmeasured full-gate saving.

## R7 comparison and the decision for step 2

The one gate on `26a518a0` completed every step, recording 244 JVM log
files. `r7/owners.tsv` records their review-script ancestors; the project
class union is `r7/traces.tsv`. `r7/keys.tsv` compares every eligible set
at every install-changing merge. Failed/capped runs receive no credit.

| Merge | Install-key reruns | R4 moves after R7 | Unchanged candidates | Unknown | Spared raw CPU in related recorded rows | Rows without recorded CPU |
|---|---:|---:|---:|---:|---:|---:|
| `2c801c86` diffmemo | 36 | 13 | 20 | 3 | 263.7 | 20 |
| `bd5c2ff6` T9 | 37 | 31 | 0 | 6 | 0.0 | 31 |
| `48453c40` T2d, first | 37 | 34 | 0 | 3 | 0.0 | 24 |
| `e48f4c31` t0warm | 38 | 14 | 21 | 3 | 242.7 | 19 |
| `134af487` T2d, second | 38 | 12 | 23 | 3 | unavailable | 38 |
| `76f18d98` T1-f2 | 39 | 23 | 14 | 2 | 29.8 | 34 |
| `4119f1f3` T3 | 42 | 12 | 25 | 5 | **491.6** | **0** |
| `1944fcec` F3a | 42 | 11 | 28 | 3 | unavailable | 42 |
| `c6e77bce` T8 | 43 | 5 | 31 | 7 | 631.7 | 0 |

Related CPU subtotals use the eight partial task tables described above;
only T3's row is the actual complete merge-gate population. For a common
reference, weighting all nine comparisons by the T3 step table gives spared
raw CPU **457.8, 0.0, 0.0, 396.0, 493.0, 277.3, 491.6, 570.4, 625.7**
respectively. T8's extra set has no T3 weight and receives no credit there.
Raw/judged pairs and every per-set value are in `r7/{related-costs,T3-costs}/`.

**M5-T3:** the 25 unchanged candidates spare **491.6 raw / 490.9 judged
CPU s**; moving keys cost **323.5 / 321.7**, unknowns **144.1 raw**.
The unknowns include the gate's two capped sets, M3-R2 and M3-T4a,
which cost 49.2 + 49.1 = 98.3 CPU s in T3's table and receive zero credit.
The remaining unknown CPU is the redesign's 45.8. The changed declared
path's 39.8 remains in the moving population.

**Decision:** 491.6 exceeds both T10a's approximate T3 saving of 175 and
its separate measured benchmark saving of 137.192. The measurement supports
step 2; the stop-for-insufficient-gain condition does not hold. This is a
candidate dependency comparison, conditional on R1–R6's world enforcement
and validation, not a measured retained-pass saving. Step 2 stays unstarted
under this session's step-1-only instruction and the red gate below.

## The single gate and the remaining blocker

`make gate`, once, foreground, observed by `M5TraceGate`: **FAILED, exit 2**.
All product and reviewer assertions complete successfully; no step is
cancelled, but two rows fail their CPU caps:

| Set | Raw CPU | Factor | Judged / cap | Cgroup throttled periods / ms |
|---|---:|---:|---:|---:|
| M3-R2 | 68.7 | 1.00 | 68.7 / 60 | 1656 / 217388 |
| M3-T4a | 68.3 | 1.00 | 68.3 / 60 | 1757 / 227592 |

Tier W **1422.7** / limit **1800**, C/f **1912.8** / share **1200**, Q=2,
f=1.00. The cap failures mean it does **not** count under the budget-only
exception. No second gate was run. The own-shell and Gradle-daemon rows are
148.3 and 8.8 CPU s; observer CPU is 1.170 s and is not subtracted. Full
table and probe readings: `r7/gate.table`, also `docs/runs/M5.md`.
Observed host load rose to about 73, then fell to about 11 at completion.

Main's separate passing runs used 49.880 CPU s for M3-R2 and 50.474 for
M3-T4a. Reading their scripts establishes that M3-R2's heavy helper runs
only IR/Jackson and calls the CLI only for `--version`; it does not exercise
R7's selected model parser. Every non-CLI jar has identical entry names and
entry bytes before/after, although archive bytes differ (ZIP timestamps).
The comparison is `r7/library-entry-comparison.txt`. No root cause for the
cap inflation is asserted; concurrency and throttling differ. Fixtures,
caps, comparisons, budgets, CPU shares and wall limits stay unchanged.

M5-T10b remains under Tasks in progress, with the exact stopping point and
a Needs-a-human line for the reviewer/operator. A qualifying gate and Done
record still remain; this branch is not ready for `ops/finish`.

## Reproducing the measurement

From the matching main worktree before R7, run
`bash docs/notes/m5-t10-trace-sets.sh build/m5-t10b/main-traces` once.
Compile the four Java note drivers together. Commands below are historical
reproduction instructions, not permission to rerun this branch's once-only
gate. The paths are arguments, not another checkout:

```sh
javac -Xlint:all -Werror -d build/m5-t10b/measure-classes docs/notes/M5{InstallHistory,ReducerMeasure,TraceGate,CpuReport}.java
java -cp build/m5-t10b/measure-classes M5InstallHistory build/m5-t10b/history docs/notes/m5-t10-data/versions.txt /cache/achates/gate/install
java -cp build/m5-t10b/measure-classes M5ReducerMeasure build/m5-t10b/history /cache/achates/gate/install build/m5-t10b/main-traces build/m5-t10b/main-measure
java -cp build/m5-t10b/measure-classes M5TraceGate build/m5-t10b/r7-gate > build/m5-t10b/observer.log 2>&1
java -cp build/m5-t10b/measure-classes M5ReducerMeasure build/m5-t10b/history /cache/achates/gate/install build/m5-t10b/r7-gate build/m5-t10b/r7-measure
java -cp build/m5-t10b/measure-classes M5CpuReport build/m5-t10b/r7-measure/keys.tsv historical build/m5-t10b/r7-related-costs
java -cp build/m5-t10b/measure-classes M5CpuReport build/m5-t10b/r7-measure/keys.tsv docs/notes/m5-t10-data/m5-t3-merge-gate.table build/m5-t10b/r7-T3-costs
```

`M5TraceGate` invokes the one gate; it is not an extra trace-only run.
For diagnostic code using these package-private drivers, compile it into
the same classpath before running it. Java source-file launch uses a memory
class loader; an otherwise same-named default package in that loader cannot
access the app loader's package-private classes (`IllegalAccessError`).

## Acceptance and continuation

- `./gradlew :frontend:cli:test :frontend:cli:installDist --console=plain`:
  **pass**, 270 tests, zero failures/errors/skips, including the three new
  tests. Wall 1,090.404 s on the busy host; client/child CPU 2.049 + 0.342 s
  excludes the existing Gradle daemon. The catalog/resource build graph and
  configuration cache succeed.
- The four real installed commands: **pass**, stdout and stderr byte-equal
  to main. Final class counts equal the table above.
- Pre-implementation-commit T0: **pass**, W 89.7 s / limit 180 s,
  C/f 108.7 / 120 CPU s, Q=2, f=1.00. Wall over budget is allowed by
  the CPU-budget rule. The hook also passes, W 14.7, C/f 11.6/120.
- The one gate: **fails**, two cap rows and tier CPU over share as above.
- Final-records T0: **pass**, W 10.0 s, C/f 10.4/120 CPU s, Q=2, f=1.00.

Step 2 is not started in this session.

## Step 2 continuation: copied worlds and loaded-install passes

Builder, 2026-10-10. The user authorized R1–R6, disposing of the step-1
cap rows by plan/M5.md rule 4 (c), decision "M3-S4" item 5: a deep run
shared the four-core host. Step 2's own gate is the acceptance. The recorded
491.6 CPU-s gain remains the decision to proceed; the historical rows and
measurement are unchanged.

`reads_scratch_make` is the shared world builder. It copies selected source
files, initializes a separate git repository, copies an install only for a
CLI or fixture/output declaration and only justified fixture outputs, and
keeps no ignored Gradle outputs or checkout
`.lake`. It dereferences file links into copies and makes those copies
writable. JVM option injection variables and `ACHATES_OPTS` are unset for
every world run. No reviewer declaration is changed here. `lean <key>`
worlds belong to M5-T10c after the tripwire supplies its keyed store; no such
entry is accepted by this branch while those places are unavailable.

`ReviewInstall` inventories the actual install once per tier. It identifies
project jars using the checkout's Gradle module names and identifies the CLI
jar by the launcher's current main class, `achates.cli.Main` (an install
without exactly one project jar containing it fails closed). Project entries
keep their ZIP enumeration order.
External jars and both scripts are hashed as bytes. Cut-world project
archive copies are canonicalized with fixed entry times, no original ZIP metadata, and all
selected entries in that order. This makes their archive bytes a function
of the entry-based key even when Gradle rewrites ZIP timestamps. Library
jars remain whole in both worlds; their entries are never reduced. Product
extraction identities already hash sorted entry names and contents, so this
preserves their shared identities.

The JVM's `-Xlog:class+load` file sink accepts `%p`; `filecount=0` prevents
rotation. The file name is `classes-%p.log`, one log for each launcher JVM.
The collector keeps only classes whose file source is a project jar under
a world's install. Hidden lambda names (without a jar entry) are ignored.
A JVM that ignores `JAVA_OPTS` supplies no trace and can only fail a cut,
grow a later hint through other JVMs, or force the whole-install mark.

A loaded pass contains its trace atomically under the hash of the cut world
and the rest of `reads`, versions and reducer code. Each tier hashes jar
entries once and uses that inventory for every candidate hint. The last
three distinct successful traces are hints; missing or malformed hints
cannot retain a pass. Marks are keyed on the set directory, including its
`reads`, and clear only when those bytes change. Each miss runs at most
twice. Each `run.sh` has its own CPU/factor/cap result; the outer gate row
accounts for wrapper CPU without applying a cap to the sum. Over-cap runs
record no pass. Deep comparison uses fresh cut and whole worlds and checks
stdout and stderr separately, byte for byte.

The Lake gate step now always runs (its generic memo is disabled), before
the review queue. This is the task's explicit one-line fallback until
M5-T7d lands. The existing output directory can no longer survive a memo
hit without Lake refreshing this tree's targets.

Acceptance output and timings follow in docs/runs/M5.md when complete.

The queue passes a preselected immutable tree table to each loaded runner,
so that parsing and hashing do not rebuild a path index of the whole checkout
in each wrapper. World files come from that same table. The whole install's
inventory remains one shared read-only table for the tier; no helper rehashes
project entries while evaluating a hint.

The fallback whole key additionally keeps the current `install_key` identity;
all loaded keys include the effective gate `JAVA_OPTS`. Wrapper, environment,
memo, cap and world-building scripts are included in the reducer fingerprint.
The loaded wrapper receives the parent's probe log and cgroup directory so
that its timed-set readings also subtract probe CPU from the enclosing tier.

The final review caught an R1 error outside the loaded case: an install was
copied even for pure `path` declarations. Copying it now requires a CLI form
or a fixture/output entry. The new probe starts with an already prepared
inventory and confirms that a pure-path world receives neither the install
nor ignored outputs. The complete declaration proof was restarted after this
correction, so the migration list comes from the final source.

The strengthened seven-JVM probe exposed a locale mismatch between `sort`
and `comm`; its path comparison now uses `LC_ALL=C` for both. R5 no longer
depends on shell collation or trace order: the Java helper validates the two
class sets and computes their difference. A stored cut that fails without
growth is tested separately from the cold first-cut mark.

Ordinary whole-install and guarded worlds copy the original install bytes,
regardless of whether a loaded set already prepared the inventory. Only
cut worlds use the canonical entry copies. The
whole-world ZIP byte comparison runs with the inventory already prepared.

R6's whole counterpart and R5's fallback also copy the original archives.
Normalizing their ZIP metadata could erase a difference before comparing
outputs. The inventory hashes each project archive's original bytes once
alongside its entry inventory; whole keys select these byte hashes, and cut
keys select only the entry hashes. A metadata-only library change leaves an
unloaded cut's key unchanged, moves the whole key, and is caught by R6 when
the tool observes that metadata without loading a library class.

The declaration proof exposed another parent lookup: `FixturesCommand.findRoot`
walks ancestors for `versions.toml`, independently of Git. A world below the
checkout that does not declare that file can discover the enclosing checkout
and load fixtures there. Git initialization alone does not stop this API.
R1 worlds now live in separate `/tmp/achates-reads.*` directories. Their
copied files and keys are unchanged; they have no checkout ancestor. A planted
CLI set omits the marker while its source checkout contains it and verifies
that a parent search cannot find that checkout. In particular, the earlier
M4-T1e proof's zero-fixture diagnostic is not accepted as a final migration
failure: its fixture command found the enclosing checkout rather than its world.

A combined branch-hint/resource probe found that R6 selected the newest hint
while the gate could keep a pass under an older hint. The real probe printed
`cut memoized`, R6 returned 0, but the actual retained cut printed `absent`
and the whole world printed `present`. A shared matching-hint lookup now
selects the same cut for the gate and deep. Without a matching cut pass (or
with a whole mark), deep still uses the newest hint to check reducibility.
The regression has one unchanged set, an external mode input, and two valid
branch traces; it checks the difference after an older cut is memoized.

`GATE_FRESH=1` must also bypass the loaded pass lookup, so merge gates really
execute the set. Its trace remains a hint. Re-recording the same passing key
is idempotent: GNU `mv -nT` can return failure when the destination exists,
so a known existing pass directory is retained instead of moving onto it.
The fresh-run regression caught that publication error before acceptance.
Only M3-T13a declares the changed helper directory (`path scripts`); its
world proof is rerun after these helper-only changes. None of the 64 current
real declarations opts into `cli loaded`, so their R1 construction is unchanged.

Builder acceptance is complete: the final self-test passes, all 64 declared
worlds were attempted (56 pass, eight precise migration failures), and the
one affected declaration passes again after the final helper corrections.
The single gate passes every step with no cap violation: judged 807.2 CPU s
of its 1200.0 share, wall 821.8 s. The final table is
`docs/notes/m5-t10-data/b2-gate.table`; timings and the eight failures are in
`docs/runs/M5.md`. R8 remains the reviewer's step; no real declaration was
migrated or fixture edited by the builder.
