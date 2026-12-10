# M5-mutdeep-f2: R2 with W's one directory (builder, 2026-10-14)

Continues 82749353, after the complete Θ series on eaca5132. Implements
J8 (a)–(d), in order and in R1's block, with the person's answers on R2
and W, and the third note's configured-path rule. J8 (e) follows this
commit. No other build-file byte changes.

R2's exact bytes are recorded once as mutation/ChangedPaths.java's R2
literal. The private parent is Task.temporaryDir/achates; store and work
are its two children. All three File values are captured at configuration.
One doFirst action empties that parent and creates both children, checking
all three operations. It calls no Task.project at execution. The test JVM
receives the absolute private store, no ACHATES_CACHE_BELOW, and the private
work directory. bin/ is declared whole in R1's form. T's scratch class
for a task's temporary root is restricted to that parent alone.

K(b) now substitutes its R2 literal for R0. MutationChangedPathsTest's
existing cases read that literal: an extra line, a declaration narrowed
or widened, and R0 left alongside it each red. Existing assertions stay.
Each case is a module test of the comparison rule on private stand-ins,
reading only declared ChangedPaths.java. No real build file is read by
a module case; the real file is K(b)'s later declared input.

## Implementation and API readings

The first installDist invocation stopped at Kotlin DSL compilation, before
any module test: this script's java DSL accessor shadows a package-valued
java.nio/java.util expression. Its eight diagnostics and 3.801 s timing
are retained in j10-R2/initial-config. The action was corrected within
R2's block to the third note's measured File.deleteRecursively/mkdirs
form, with failures checked. No assertion, rule or extra build line changed.

Read the pinned Gradle 8.10 gradle-core jar with javap (the retained
DefaultProcessForkOptions.javap): getEnvironment returns its own backing
map after initializing it from the inherited environment, and
getActualEnvironment copies that map for launch. Thus remove on the task's
environment removes the inherited lower-store entry for its JVM; it is
not a removal from a throwaway copy. No additional probe or case.

## Forced I6 and the required private-empty-store check

PASS: 420 fast + 16 gate-tagged, zero failures/errors/skips. Form:
installDist followed by gateTest --rerun and test --rerun, --console=plain,
with a new empty /var/tmp/m5-f2-r2-module/store and no lower layer for the
Gradle invocation. R2 gives each Test JVM its separate private empty store
beneath build/tmp/{test,gateTest}/achates/store. No shared store is read by
the test JVM's commands through the environment.

MutateCommandTest's ten checks PASS (17.405 s), including its self-test;
this is the mandatory empty-store check before proceeding beyond R2.
The earlier main failure recorded on C1-codecache-f1 (its
c1-codecache-f1.md, Initial claim) is three failed RunCatalog checks in
that test. It does not recur here. MutationChangedPathsTest's four cases
PASS (0.326 s). Both XML files and the whole logs are retained.

Whole forced command wall 170.111 s, bash child CPU 1.452 user + 0.149
system s (daemon excluded); container CPU envelope 254.038459 s. This
is a development measurement, not acceptance or a budgeted tier.
No T after R2, J3, S10, post-R2 plants, item 14 completion, items 15–19,
acceptance, gate, Done or review request yet. Foreground T0 and the normal
hook follow with this container's ACHATES_CACHE unchanged.

Foreground component T0 PASS W5.4/C6.7/S240, Q4/f1.00. Whole printed
table retained in j10-R2/component-t0.log and docs/runs/M5.md. No CLI
module measurement beyond the forced run is claimed. Normal hook follows,
container ACHATES_CACHE unchanged. R2 is committed alone before J3's repair.
