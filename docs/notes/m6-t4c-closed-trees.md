# Closed-tree lifting (M6-T4c)

Base: `9463f3b80`. Lane S1, CPUs 12–15. The first-parent prerequisite
merges are present; group S has no fixture file. Its three review-set
waiting lines remain until the later activation.

Latest: the continuation below repairs the mixed diagnostics and completes
S1's scoped acceptance. Code done; the reviewer step before round 1 is next.
The checkpoint history is retained. Gate, deep, dry run and activation are
still later steps on lane T; no Done line is written on S1.

## Inspected specifications

[JVMS 21, 5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5)
checks permitted membership when deriving the subclass. It does not establish
that each entry in a parent's list actually extends that parent. KS1 therefore
checks every listed child's superclass as well as asking Link about every
member. Classification starts at an Object-rooted candidate and publishes
nodes only after its entire tree closes. Lists retain class-file order;
record order remains ascending UTF-8 name order.

[Class.getNestHost](https://docs.oracle.com/en/java/javase/21/docs/api/java.base/java/lang/Class.html#getNestHost())
uses the JVM's host determination. A member's attribute alone is insufficient;
the later delegation implementation must ask the JVM in a fresh loader, in
caller-then-callee order, rather than infer nest membership from attributes.

The authoritative rendering is ir-spec 4.1 and naming's “Closed class trees”:
the existing structured `if` chain stays, with each test rendered as a match.
The consumer already implements that rendering. No whole-chain rewrite or new
IR statement is required.

## Validation and handoff

Initial required root command passed in the foreground. Claim commit
`358203058`: standalone T0 PASS (W13.9 s, judged10.0/240 CPU s); hook T0
PASS (W12.9 s, judged8.1/240 CPU s). No native-trace stop.

Implementation and acceptance results follow below as the task progresses.

KS1: four focused lift tests PASS. All 103 mutation patches apply unchanged.
Implementation T0 first attempt ended during progressing Gradle at W180.3 s
(limit180), C509.8/f1.80 = judged282.6/240 CPU s, host-load7.04.
No test failure was printed. The unchanged check must pass before committing.

## Implemented checkpoint

- KS1: `ClosedTrees` reads complete rooted trees from World's class files and
  L12 Link. No candidate publishes a mark until its whole tree closes. Node
  records preserve permitted order; rule 5 reaches descendants, parents and
  siblings. Tests add no class-set seed (2.6.1 / V-CLS-2).
- KS2.5: `Delegations` checks each declared constructor and each link of a
  finite chain, including private access through a fresh ordered JVM nest
  query. Constructor receiver origins account for argument words. Argument
  evaluation stays before the omitted call. Raw numeric pool tags, parameter
  slots, long arguments, missing declarations, a missing nest, a dynamic ldc,
  constructor cycles and a field-writing chain have module tests.
- KS3: accessible closed-tree targets enter step 3; other targets retain step
  1's refusal. Reference joins use their nearest common tree ancestor. The
  flush writes stack variables at each successor's common-node type. Tests
  become `Ir.Test`; proved casts become marked same-reference assignments.
  `TreeNarrowings` meets individual edges from top, retains copy groups and
  iterates to the greatest fixpoint. It is charged to the existing meter.
  The current missing diagnostic case is recorded below; this is not code done.
- KS4: `LibraryExceptions.modeled(ClassPath, String)` exposes the single
  predicate in World for the listing's future caller (binary class name).
  Library chains use only L35's two constructor descriptors and retain exact
  exception records. All five modeled pin classes and negative controls have
  module tests. The structured default throw is preserved.
- No structurer or emitter production rewrite is needed: the existing `if`
  chain is retained and the consumer emits its tests as matches. Module tests
  validate Java/ECJ/Kotlin chains and copied narrowings through the actual
  structured validator. An emitted lifted Java package builds and agrees with
  the JVM on four inputs, including overflow. Merging two fresh variant paths
  still reports AMBIGUOUS_PATH; no ownership rule was changed.

## Exact stop: mixed step-3 diagnostics (unfinished)

`TypeRows.reasons` currently calls the provisional block translation and
`TreeNarrowings.reasons` only when `found.isEmpty()`. Thus an otherwise
unproved narrowing loses its own refusal when another step-3 row already
fired. Section 7 / 7.3 says the rows remain independent. This must be completed
before the task can say code done or hand off round 1.

A javac probe in `build/m6-t4c-mixed/` (not a verdict fixture) confirms it:

```java
sealed abstract class R permits A, B { }
final class A extends R { int x; }
final class B extends R { }
int mixed(boolean flag) {
  R r = flag ? new A() : new B();
  if (r == new B()) return 0;
  return ((A) r).x;
}
```

On the actual probe class `p.C`, `control(Z)I` without the identity line has
`UNSUPPORTED_INSN:checkcast @23 line13`. `mixed(Z)I` has only
`IDENTITY @30 line8`; its unproved cast is missing. Both methods are rejected
and neither has an emitted model. The next session must add a module
regression and finish analysis for mixed type-row refusals. Simply removing
`found.isEmpty()` is insufficient: the ordinary translator assumes that all
other type rows passed (OTHER locals, identity branches, ambiguous null slots,
unsupported casts and exception shapes need a deliberate analysis treatment).
Do not hide this with a fabricated cast reason or by weakening any expectation.

The current non-failing tests cover copies and alias kills, preserving loops,
all six comparisons / six constants / both operand orders / both edge
polarities, two branch arms entering one block, stored tests, switches,
bypasses, unproved casts, and nest-query tool stops. The mixed-row regression
is the remaining module-test ask. No group S fixture file exists on main;
those module cases also remain fixture asks for the test writer.

## Six intentional golden changes, read against the text

All are below `tests/fixtures/expected/`:

1. `ir/kotlinc/kotlin/ownership/OwnKtNothing.ir.json`: KS4 removes the obsolete
   `new` and constructor refusals for KotlinNothingValueException. The call
   returning Void remains UNKNOWN_EXTERNAL, and the method remains REJECTED.
2. `manifest/kotlinc/kotlin/ownership/OwnKtNothing.manifest.json`: those same
   two obsolete reasons disappear; the IR hash changes. No acceptance or
   assumption changes.
3. `lean/kotlinc/kotlin/ownership/OwnKtNothing/Funs.lean`: only the refusal
   comment changes to those reasons.
4. `lean/kotlinc/kotlin/ownership/OwnKtNothing/JdkExternal_Template.lean`:
   deleted after reading its five lines. The sole entry modeled the now-
   modeled library constructor, so it is a stale template by KS4.
5. `ir/kotlinc/review/M4/KRejects.ir.json`: KS1 marks KRSeal and lists its
   permitted variant; rule 5 adds KRSeal$A. KRSeal has fields and stays open
   under ownership 3.1; this changes no method verdict.
6. `manifest/kotlinc/review/M4/KRejects.manifest.json`: only the IR hash changes.

The test writer must rederive OwnKtNothing.kt's `viaNothing` header and its
comment from KS4: the header still lists UNSUPPORTED_INSN beside
UNKNOWN_EXTERNAL. No fixture was edited here. Its current verdict stays
REJECTED; its reason set changes. This is a preparation finding, not a reason
to retain the old refusals in the implementation.

## Reviewer preparation before round 1 (still later)

`git grep` found the concrete stop at
`tests/fixtures/review/M1-S1/tools/Reemit.java`, `typeClasses` (around line519):
it deliberately throws on any marked record, leaving the activation's
inductive reading to this task's reviewer step. The newly marked KRSeal in
KRejects reaches it. Its dependent readers/sets, found through Reemit,
Reemit3 and Reemit4 references in tools and run.sh, are:

- review/M1-S1, M2-T6a, M3-D2spike, M3-S1, M3-T4a;
- review/M4-T4a, M4-T4b, M5-T1c.

Also re-read review/M4 and M4-T2a's KRejects inputs, M5-F4's generated-comment
reader and M6-F4's OwnKtNothing/header checks. The group S sets review/M6-T4a,
M6-T4b and the future M6-T4c set remain waiting; their owner prepares them
before round 1. Canon2 in review/M3-R2 already supports sealed/permitted from
the consumer step; keep that support. The unchanged member
`Translator.translateBlocks` is named by review/M5-F3b-f3's fault tools; its
signature is retained. No member those tools name was removed.

No reviewer set was run as a record on S1. The complete grep census was wider
than the directly moving inputs; it must not be mistaken for a claim that
all those sets need changed expectations. Bring each expectation from the
rule text, never to match the product.

## Scoped checks on S1

- Four-module acceptance passed (lift, structure, own, emit), with the new
  Java/ECJ/Kotlin pipeline tests and the emitted package/JVM comparison.
  The final seed-removal correction is rechecked before committing.
- Fixture build: 2,118 built, 1,923 compile memo hits, zero errors.
- Whole golden comparison after the six changes: 2,031 IR documents and
  2,031 manifests equal; 10,450 modules in 2,031 packages equal; zero missing,
  stale or failing results.
- All 103 mutation patches apply unchanged, including after the production
  edits. No patch needs context refresh and no removed line needs routing.
- R6: eight planting paths PASS, exit0. Final frozen snapshot:
  `80504896e5bc86b97b7977321da849a9a939601f72b1bac60c6ff885f8b961ff`.
  Raw output: `m6-t4c-r6.log` beside this note. The java-patch paths' status
  “survived” here means applies/compiles/changes the dump; this command is the
  planting check, not a claim of mutation-suite catches. An earlier R6 pass
  preceded removal of a redundant test-target class seed and is superseded.
- No gate, affected deep, activation or Done line on S1. The waiting lines
  stay. The task is an implementation checkpoint, not ready for round 1.

## Late checkpoint validation

The first checkpoint root run failed only
`MutateCommandTest.selfTestUsesTheSameRunnerAsTheGate`, item7's reflective
member census. The new nest lambda preceded the existing link lambda and
javac changed `lambda$execute$0` to `$1`. The task explicitly preserves named
tool members: the nest method was moved after execute, with no behavior or
comparison change. `javap` confirms `lambda$execute$0` is retained, and the
unchanged mutation self-test passed (10 tests, zero failures/errors/skips).
No declaration in mutation/ was edited.

The following root command, four-module acceptance and eight-path R6 all
passed. A second standalone T0 reached its wall limit during progressing CLI
tests: W180.4/180 s, C294.9/f1.00 = judged294.9/240 CPU s, host-load3.51.
There was no test failure; the last observed worker stack was compiling in
MutationExitStopTest. The diagnostic is a wall-limit diagnostic, not evidence
that the test had stopped progressing. The required root command is now run
immediately before the unchanged T0 retry, at low load. No limit or budget is
raised.

The immediate root warm-up passed (exit0), then the unchanged standalone T0
passed: W29.7/180 s, C60.4/f1.74 = judged34.6/240 CPU s, Q4/1. All steps ok;
smoke: 4,222 methods pass, zero mismatches/timeouts/crashes, 190,629 rows,
4,221 memoized. The normal commit hook must pass too; it is never bypassed.
The member-preserving final R6 also passed on the final production source;
the raw log and the snapshot hash above are that last run. Earlier R6 runs
are superseded after the class-seed correction and lambda-member correction.
No MutationNativeTraceTest stop occurred in this session.

This commit is deliberately an incomplete implementation checkpoint. The
counterexample above is retained openly for the next session; no failing
existing test was hidden, moved or weakened. It is not a code-done or round-1
handoff. The next builder starts at TypeRows.reasons / TreeNarrowings, adds
the mixed-row module regression, and completes independent type-row reasons
before the planned reviewer preparation and lane-T work.

## Continuation from 7f2c8081c (2026-10-22, S1)

The mixed-row stop above is repaired. TypeRows now asks the same KS3
must-analysis when another type row fires. The ordinary translator remains
strict. Its separate diagnostic projection preserves the lowering of valid
tests, copies, assignments and edges, but carries refused operands by their
analysis size/type. It supplies neither a test nor a comparison constant for
an unsupported result. An identity branch retains both edges and proves
nothing. A refused null store kills every representation of that slot, using
L3 to preserve pending reads; a null flush writes every successor's reference
representation. Existing facts on unrelated locals survive these operations.
An unsupported cast between representable references retains the same-value
copy on its successful continuation, without proving the target. In
particular a refused inaccessible cast must not invent a refusal for a later
narrowing already proved by a test of the same object; a separate guarded and
unguarded assembled pair checks that case.
The projection is used only to collect additional reasons: it is never
structured, emitted, or used to admit a method already refused by another row.

The new `MixedTreeRowsTest` covers the original identity/unproved-cast pair
and the proved-cast control under both javac and ECJ. It also covers OTHER
locals/entry stacks, null and incompatible array operations, invalid tests,
another throwing cast, stored and crossing exception entries, and a null
throw. Assembled cases exercise ambiguous null stores and block exits, the
intrinsic text row, an invalid test used as a comparison operand, and an
untyped stack join before JVM verification. Each has an unproved-cast and a
proved-cast form. The Java cases check the final cast's exact instruction
offset and source line. No fixture file was edited; these are additional
fixture asks for the test writer.

For the projection's stack effects, inspected ASM **9.10.1**'s `Frame.java`
from the [pinned source archive](https://repo.maven.apache.org/maven2/org/ow2/asm/asm-analysis/9.10.1/asm-analysis-9.10.1-sources.jar),
and the [Frame API](https://asm.ow2.io/javadoc/org/objectweb/asm/tree/analysis/Frame.html).
`Frame(Frame)` copies the values array; `execute` uses one stack entry per
argument, including a long, and an additional receiver for an instance call.
Its invoke helper uses argument count, not argument word count. The
projection executes only those already analysed instructions whose modeled
operand form is unavailable, on a metered frame copy with the existing
verifier. A result's actual kind matters: `aaload` on a null produces the
analysis null, not an arbitrary reference. Scalars with unknown value become
loads rather than literal zero, so they cannot establish a false test proof.
Limits and reader stops unwrap by the existing rule; an unexpected runtime
or assertion failure remains internal. The catch census adds that one site.

The prerequisite first-parent merges remain present. Main advanced to
`ddae3a8cc` (the F6 merge) during this continuation; the five catalog names
of group S still name no fixture file there. This worktree retains its base,
and no waiting line is removed. The reviewer preparation census above was
checked again with git grep: Reemit's marked-record sentinel still stands,
and M3-T4a check 10 explicitly reads KRejects through Reemit3/Reemit4. No
reflectively named member was removed: `Translator.translateBlocks` retains
its signature, and the existing verifier lambda is unchanged.

Final S1 acceptance and commit checks are recorded below.

- Final four-module command PASS: lift 829, structure 318, ownership 473,
  emitter 130 tests (1,750 total), no failures, errors or skips.
- Fixture build PASS, W4.0 s: 2,118 builds, 1,923 compile memo hits, zero
  errors. Final whole golden comparison PASS, W15.7 s: 2,031 IR documents,
  2,031 manifests, 10,450 Lean modules in 2,031 packages all equal. No
  additional golden edit after the checkpoint's six named changes.
- All 103 mutation patches on this branch apply unchanged on the final
  source. No context refresh or removed-line routing is needed.
- Final R6 PASS, exit 0, W273.1 s, all eight paths. Frozen snapshot:
  `8f17abf51f7494f55b507bd542f7acf219a51bfdf6a4c9bb3daacd034de0bab9`.
  Raw output: `m6-t4c-r6-final.log`. As above, a java-patch's “survived” in
  this planting command means applies/compiles/changes the dump, not a
  mutation-suite catch. The earlier pass at snapshot `d51d7079…`, W317.3 s,
  in `m6-t4c-r6-continuation.log` is superseded by the final cast-copy edit.
  Module acceptance and the golden comparison were also rerun after that
  edit; their final results are the ones above.
- `docs/reviews/M6-T4c.md` is the reviewer-preparation handoff, with the
  required first line and `main...M6-T4c` range. Round 1 still follows that
  preparation. The waiting lines remain and the task stays in progress.
- Required foreground root warm-up PASS, exit 0, W294.3 s. Its cold CLI
  mutation-key tests were observed making progress; no native-trace stop
  occurred. The immediate unchanged standalone `make t0` PASS, exit 0:
  W31.0/180 s, C60.8/f1.00 = judged60.8/240 CPU s, Q4/1, all steps ok.
  Smoke: 4,221 selected methods pass, 190,569 rows, all 4,221 memoized,
  zero mismatches/timeouts/crashes. Full output and table are retained in
  `m6-t4c-continuation-t0.txt`. No limit or budget changed; the ordinary
  pre-commit hook must pass as well.
