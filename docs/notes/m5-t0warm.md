# M5-t0warm: the gate supplies T0's exact Gradle results

Builder, 2026-10-09; the person's one-off task of 2026-10-08. Base main:
`eaa76b155961d07758633c8685a028ca1b716153`.

## Cause and change

M4-T17 selected `deep` as the excluded tag in normal `test`, and `deep,gate`
in T0. Gradle correctly treats those filters as different task inputs, even
in modules with no gate-tagged tests. A normal gate therefore published no
result for T0's filter. The shared seed could happen to contain a T0 result
from another session, but a passing gate alone was insufficient.

`JavaModulePlugin` now always selects `deep,gate` as `test`'s excluded tags.
Normal `test` depends on `gateTest`, which includes `gate` and excludes `deep`.
T0's property removes that dependency. `check` and `build` still depend on
normal `test`. `deepTest` still includes `deep`, including a test also tagged
`gate`. Untagged tests still run in T0. No test source, tag, count, comparison,
budget or trusted build file is changed.

The compiler seed also needs to grow. Previously its large directories were
copied only when absent. Adding `gateTest` changes the convention plugin and
the Kotlin DSL accessors, so a fresh home also needs the compiler workspaces
created by the new build. `gradle-env.sh` now publishes and refreshes completed
Kotlin DSL `scripts`/`accessors` and transform directories individually, using
their Gradle content keys. Exact 32-digit hex names (and the pinned accessor
suffixes `-PS`/`-VC`) are copied; locks and UUID-suffixed temporary workspaces
are excluded from incremental copying. Each directory is copied beside its
destination and renamed whole. `mv -nT` prevents a competing publisher from
moving its temporary directory *inside* an already published directory.
Existing entries are never replaced. The generation stays at 2.

Inspection of the pinned 8.10 `gradle-execution` jar with `javap -c -p` confirms
that `AssignImmutableWorkspaceStep` reads immutable-workspace metadata and
checks output hashes; its `WorkspaceMoveHandler` calls
`FileSystemAccess.moveAtomically` from the temporary workspace into the final
one. The directory layouts and suffixes above were read from this private
home's `caches/8.10/` and the shared compiler seed. Gradle still validates its
own keys and workspace metadata; this change introduces no replacement key.
The seed regression publishes an initial workspace, then a later one, and
checks that an already seeded home receives it while locks and temporary
directories stay out. `--seed-only` runs that check without Gradle.

The task filters, source/test classes, classpath, JVM arguments and declared
external inputs remain in Gradle's cache keys. The live shared directory
cache remains off. The existing generation-2 publication after a passing tier
copies complete local task-cache entries into the shared seed; a new checkout
copies them into its private Gradle home. An existing checkout refreshes when
the seed's stamp is newer. The checkout lock and class/jar verification remain
in force. A different input misses the cache; this change neither substitutes
a broader test result for a narrower one nor edits task input declarations.

The [Gradle build-cache documentation](https://docs.gradle.org/current/userguide/build_cache.html)
describes task keys and recommends checking reuse in a different directory.
The pinned 8.10 behavior is checked by the real builds below, rather than
inferred from documentation for another version. The earlier API inspection
of `JUnitPlatformOptions.getExcludeTags()` is recorded in
`docs/notes/m4-t17-test-tiers.md`.

## Regression probe

`bash scripts/prove-t0warm.sh` builds small projects under this checkout's
ignored `build/`. A normal `build` must produce results for fast and untagged
tests in `test`, and a gate-tagged test in `gateTest`. T0 in a different project
directory must report `:test FROM-CACHE`, with exactly the same fast and
untagged tests and no `gateTest` execution. `deepTest` must cover both deep
and gate/deep tests. Changing a production source's return value must execute
`test` and fail both affected assertions. It uses the real convention plugin,
JUnit and Gradle cache, without disabling inputs or tests. Its logs remain
under the printed scratch directory.

## Measurement boundaries

The session rules forbid creating worktrees or touching the main checkout.
All fresh-tree measurements therefore use `git archive main` into new
directories under this task's `build/t0warm/`, with no Gradle outputs, project
history or private Gradle home. They contain main's exact tracked files at
the revision above, and use the same wrapper, dependency cache, compiler
seed and commands as a fresh worktree. They do not exercise `git merge` or
the operator's main-checkout gate. The gate command is run once in this
authorized task worktree. The container has a two-CPU quota (cpu.max:
`200000 100000`), rather than the four quiet CPUs of the reported incident.

The initial fresh unchanged main snapshot used today's shared seed and
restored all 19 T0 test tasks in 35.044 s. That seed includes T0 entries from
other sessions, so it cannot measure the reported gate-only case. A normal
`./gradlew --console=plain --info build` in that snapshot passes (4.017 s,
19 normal test tasks restored). To isolate what that gate step supplies,
a private measurement seed copies its local cache entries except the 19
different T0 test keys printed by the first command. Compiler/script cache
entries and the normal-build test results are retained. The shared seed is
never changed by this control. A second fresh main snapshot consumes that
gate-only seed with the exact T0 Gradle command. No test is omitted and the
normal task cache key is not weakened. This is a controlled reconstruction
of a gate-only seed, not a claim that today's main seed is cold.

That fully cold copy failed in 154.669 s: `ConformanceCommandTest` and
`HarnessTest` simultaneously built the same fresh Lean output directory;
Lake reported missing `.olean` files. This predates the task change. A second
fresh copy prepares `lake build AchatesExec AchatesProof conformance` first
(90.353 s, explicitly outside the measured Gradle step), while leaving all
Gradle outputs/history absent and consuming the same gate-only seed. This
separates the Gradle filter miss from cold Lean compilation and that race.
The prepared control passes in **307.685 s**, executing all **19** T0 test
tasks and all **2,353** selected test cases. The old normal build's cached XML
contains **2,366** cases: the extra **13** are the gate-tagged, non-deep cases.
These case identities are retained for exact comparisons with the new tasks.

The small regression probe passes in 83.421 s including first-home seed,
configuration and all four Gradle invocations; the planted source change
executes `:test` and fails exactly the two affected tests. It does not publish
anything to the shared seed. A later full-tree probe changes only the
measurement copy's untrusted `frontend/verify/ScalarType.java` to verify the
same behavior on Achates's own tests.

With the final seed code the complete regression probe passes in **6.609 s**.
The source plant executes all **37** verification tests and fails the boolean
edge assertion (5.256 s); its key changes from
`65271979dec19d11118ddc9dc6bce92c` to `d6ab467e3419597e44f36981e87c3fde`.
Restoring the exact source restores the original passing cache result (1.225 s).

## After measurement

The single gate is budget-only (682.0/600 s), and its cancelled Gradle build
alone completes in the foreground in 277.580 s, with all tests passing.
The gate itself publishes no seed. After adding the compiler-workspace refresh,
the updated publisher runs against that passing build (1.013 s); this is the
measurement's reproduction of what the final code's passing gate will publish,
not a second gate or a manual test warm-up in each consumer. The final operator
gate must run the final implementation and be green before merge.

A fresh main archive with the implementation applied, no Gradle outputs,
history or private home, restores **all 19** test tasks with no test JVM in
**56.040 s**. Host load at launch was **10.33**, higher than the cold control;
the elapsed time includes seeding and first configuration. All **2,353** case
identities equal the old T0 exactly. A merge-like control applies the same two
files to the old, already seeded main copy while retaining its Gradle history:
**27.352 s**, **11 FROM-CACHE / 8 UP-TO-DATE**, no test JVM, identical case names.
The new normal build's test and gateTest XML together match all **2,366** old
normal case identities exactly. Both consumers ran the ordinary T0 Gradle
command; neither ran a preparatory Gradle command after applying the change.

Final timings, the foreground T0 and the single gate table are in
`docs/runs/M5.md`. Raw logs are ignored under `build/t0warm/`.

## Commit blocker outside Gradle

Four foreground T0 runs reach the smoke differential's remaining budget
with the Gradle step already passing or memoized. Changing root build logic
conservatively selects all 11,414 methods. The exact smoke command completes
alone in 161.062 s, all methods passing with zero mismatches or errors. A
diagnostic run with four unit workers takes 162.087 s even with every comparison
memoized, on this container's two-CPU quota.

`Diff.runMethod` in `frontend/diff` generates object inputs through
`Sides.Real.objectInput` and `JvmRunner.objectInput` before it computes the
comparison cache key and looks up a saved result. A thread dump captures both
workers waiting in this path. Caching comparisons therefore does not remove
this input-generation cost. A fourth T0 after the successful standalone smoke
still cuts at 50.8 s (50.7 s available), total 60.1/60 s. This task did not
change the input generator, cache keys, affected selector, worker count or
budgets to avoid that check.

The change cannot be committed under the mandatory passing-T0 rule. The
handoff in `STATUS.md` asks for sufficient resources or a separate investigation
of differential input generation with identical inputs and complete dependency
keys. No fallback is named for this blocker, and no hook bypass was attempted.

## Continuation: the repaired memo still exceeds this T0 run's budget

On 2026-10-09 the person authorized bringing in main and measuring again,
with an explicit stop if the all-method smoke still did not fit. Main was
fast-forwarded to `bd5c2ff6`, including M5-diffmemo (`2c801c86`). Both sides'
status/run records and the local implementation were preserved; the two
obsolete status lines restored by the union driver were removed.

The required foreground Gradle preparation passes. One foreground `make t0`
still fails only over budget, **60.4/60 s**. Gradle is **0.9 s**; all golden
checks pass (1,664 IR/manifests, 8,320 Lean modules). All **11,414 methods in
1,164 units** are selected. Smoke is cut at **48.5 s wall / 91.8 CPU s**,
against **48.1 s** remaining, under the unchanged two-CPU quota.

The merged `Diff.runMethod` uses `diff-result/5`. Read-only inspection shows
that scalar/array methods can hit before their pure input generation, while
object parameters and instance receivers still run the existing JVM candidate
loop before hashing the actual lines and looking up the result. This is the
reviewed repair's intended dependency behavior; the worker cost remains.
The cutoff provides no completed hit/row summary, so this run cannot isolate
that cost or claim that every comparison was memoized. Full table and load
measurements are in `docs/runs/M5.md`, the continuation subsection.

Stopped as explicitly instructed. No retry, standalone smoke, acceptance-probe
rerun or continuation gate after this failure. No hook bypass or commit:
mandatory passing T0 still blocks it. The original Gradle acceptance evidence
above remains valid, and implementation changes stay uncommitted here.

## Four-CPU continuation

The person supplied four CPUs at high CPU weight for this continuation
(`cpu.max = 400000 100000`, `cpu.weight = 532`). The first foreground
`make t0` passes in **42.3/60 s**, with all **11,414 methods** selected.
Smoke completes in **32.1 s wall / 85.9 CPU s**, all comparisons memoized,
570,015 rows and zero mismatches/errors. The unchanged object-generation
path fits this allocation, clearing the earlier commit blocker without a
budget, worker-count, input-count or selection change. Full table and the
subsequent acceptance/gate outcome are in `docs/runs/M5.md`.

The implementation is committed as `4c9ce3c3`; its hook's full T0 also passed
in **38.8 s**. Final acceptance passes in **9.932 s**. The one requested
continuation gate is **only over budget, 606.8/600 s**, with every completed
step green and no completed review over cap. Full quick differential and
evidence pass. Cancelled steps, missing rows and exact probe/table readings
are recorded in `docs/runs/M5.md`. The gate was not rerun; the milestone's
budget-only rule permits Done, and the operator's merge gate must be green.
No trusted paths changed and no review request is needed.
