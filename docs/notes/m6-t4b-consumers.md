# M6-T4b — hierarchy consumers

## Sources inspected

2026-10-19, builder-trusted. The executable contract is the merged text in
`docs/ir-spec.md` 2.6.1, 3.2.4, 3.3, 6.1 and 10f,
`docs/ownership.md` 3.1, and `docs/naming.md`, “Closed class trees”.

Read [JVMS 5.3.5](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-5.html#jvms-5.3.5):
derivation checks the subclass against its superclass’s permitted list, including
module and package constraints; it also refuses a final superclass and superclass
cycles. That does not establish that every name in a list is an immediate
subclass. The lifter checks that direction and loading; the document validator
checks the approved record rule, without inventing class-file access facts.
The pinned HotSpot’s empty-list behavior remains the measured limitation in
`permitted-subclasses.md`, not an inference from the specification.

Read [JVMS 6.5 instanceof](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-6.html#jvms-6.5.instanceof):
null produces int zero without target resolution. Otherwise resolution precedes
the class test, whose int result is one exactly for the target class or a
subclass in this class-only subset. A test reads a tag and changes no reference
or object; the lifter retains target accessibility checks.

## First checkpoint

The class-record extension preserves the four-argument Java constructor and omits
the new members on unmarked records. Permitted-list order is retained. The
validator reads every class record before following references and applies each
of V1–V6 to every marked record. Its superclass walk uses visited names; unmarked
cycles remain earlier valid documents. V-CLS-2 follows the checked lists as well
as its existing reach. The schema enforces the paired members and the literal
true mark; the semantic validator establishes tree closure.

`./gradlew -q :frontend:ir:test` passed, including round-trip, malformed syntax,
each closure check, and a self-cycle satisfying V1–V5 but failing V6. No producer,
fixture or expected verdict changed. At that checkpoint the test/narrow nodes, their must-analysis,
and the checker/emitter still remained; the completed consumers follow below.

## Test and narrowing validation

The reader/writer and schema now carry `test` and the literal `narrow: true`.
The earlier shape/type/use/label/outline checks run before the typed narrowing
analysis. The internal decoder is package-private and is called there only when
those checks succeeded. Documents without marked assignments do not pay for the
must-analysis.

`NarrowingValidation` implements 6.1's structured equations by explicit edges.
Each arm has its own edge, including two empty arms with the same continuation.
A block's breaks reach its continuation; a loop's normal end and continues reach
its header; returns and throws have no normal edge. An outline is scheduled at
its call site with the enclosing labels. Scheduling is iterative, so a chain of
outlines adds no Java call-stack depth. These are exactly the normal-end, break
and continue contributions in the structured equations.

Each state has canonical representatives of the reference-local partition and
immutable per-local sets of proved tree classes. Entry separates every local
and has no facts; every edge starts with the universal partition and every tree
class proved. Incoming states intersect both equalities and facts. Copying,
killing an assigned target, and adding a direct test's fact are the specified
transfers. A worklist descends to the greatest fixpoint without an iteration cap.
Only after convergence are marked assignments judged. A stored int test and a
switch establish no fact. A heap read or assigning call kills its target's old
facts. The existing load/use and depth walks also descend through `test`.

## Ownership and path views

`ClassTrees` queries checked marks/lists, including explicit list membership;
an unlisted record gains no variant type from its `super` alone. Variants use
the earlier final-class fixed point, with an empty node-field chain. Node-typed
fields remain open even when that node's variants are all values. Every variant
of the whole tree must be supported for any node to be supported; a supported
node's own cases determine whether its footprint is value or owned. Node entry,
result and field boundaries remain refused in this first form. Calls selecting
a node method through a variant remain unknown externals.

Ordinary unequal-class flows inject only into ancestor nodes. A checked marked
assignment copies the source binding, retaining its owner, fresh/borrowed status
and path. Tag reads check the binding without reading a field or adding a summary
write. A test or narrowing in the activation triggers the existing `closed_world`
word through the call graph. No assumption word or same-behavior rule changed.

Inspected `PathStep`, `Shape` and `CallAccess`: earlier field steps retained only
the field name, sufficient for the earlier object types. A variant field now also
retains its declaring class. That supplies the representation view at a path
through an inductive root and prevents equally named fields on different
variants from merging as one borrowed path. Earlier fields retain their empty
annotation and spelling. Summary/overlap comparisons still project to field
names, conservatively allowing more overlap/invalidation, and do not put those
coarser shapes into a local binding or the emitter's resolution.

## Lean representation

Read the [Lean reference on pattern matching](https://lean-lang.org/doc/reference/latest/Terms/Pattern-Matching/):
constructor applications are patterns, alternatives bind the matched payload,
and `_` binds nothing. The emitted matches use qualified constructors and an
explicit result type; unused payload patterns use `_`. The actual package test
builds without warnings on pinned Lean `v4.34.1`.

`Types` visits case payload structures in permitted-list depth-first order, then
writes the node inductive. Intermediate nodes get their own flattened sum. No
node zero object or boundary format is emitted. Conversions preserve the final
variant and null, including re-numbering from an intermediate node into its
ancestor. Only the checked narrowing requests a downward local conversion;
its other cases return the documented total fallback, `none`.

A later field access follows the checker's current root rather than the saved
local snapshot. Path descent retains both original and viewed types. An update
is reconstructed through those views in reverse, wrapping the same variant
back into the original node and rebuilding containing objects/arrays. A callee's
results remain captured until its writes are applied. The unreachable sibling
write has well-typed total fallbacks even when its original root is a variant
parameter rather than a node.

The M3-only test interpreters explicitly refuse the new object test. The M4
object test interpreter reads the actual heap object's class/super chain.
Exhaustive expression/depth/class-set helpers were extended; no lifting rule
produces a new node yet.

## Validation and lane-T continuation

Passed:

- `./gradlew -q :frontend:ir:test :frontend:own:test :frontend:emit:test :frontend:lift:test :frontend:structure:test`.
- After the final loop/null additions, `./gradlew -q :frontend:emit:test --tests achates.emit.ClosedTreesTest` (both tests).
- IR: both merged M6 examples, every one of 10f's 17 patches, the six record checks,
  both operand orders/proving edges, copy/kill/meet behavior, loops and breaks,
  outlines, heap-read/call kills, use and depth checks.
- Ownership: value/owned/open trees, field-state restrictions, first boundary,
  tag summaries, borrowed roots/writes/returns, unmarked downward flow, inherited
  node calls, and equally named fields of different variants.
- The real emitted package: eleven hand-written methods, eleven calls. It tests
  intermediate conversion, projection to an intermediate node from a descendant
  fact, two empty variants, null injection, a loop back edge, a callee write-back,
  a nested array-field write/read through another alias, and the dead sibling
  write. Arithmetic uses Java int edge values and their exact wrapped results.

The first-worktree foreground Gradle prebuild passed. Claim commit `8db12e66`'s
hook passed (W12.2 s, judged CPU 8.6/240 s). Record checkpoint `73c191bd`'s hook
passed (W39.6 s, CPU 77.3/240 s, factor 1.00); 1,903 fixture IR documents and
manifests and 9,830 Lean modules were byte-equal, with 4,221 smoke methods passing.
The final commit also runs the hook; its T0 output is the commit's verification.
The required foreground prebuild passed after the ready-line STATUS edit. A final
text alignment removed the redundant test-target class-set seed; the prebuild
was then rerun on that final code and passed (exit 0, quiet). The complete five-module
command above passed again after it.

This is lane S: no R6 command, milestone gate, affected deep, activation, Done
line or review request has run here. On lane T the operator's continuation runs
`bin/achates mutate --check-planting --one-per-path --tier quick`, one `make gate`,
and `AFFECTED=1 make deep` at 12 GB, with the load record as the plan requires and
the generator-at-scale step not run. Only then write the Done line and request
review in `docs/reviews/M6-T4b.md`, range `main...M6-T4b`, implementing PLAN 6–8,
ir-spec 2.6.1/3.2.4/3.3/4.1/6.1/10f, ownership 3.1 and naming's Closed class trees.

Before round 1 the reviewer brings `review/M4-T16c` and `review/M4`'s kotlinc
parts to the approved text. The independent activation fixtures still need the
three ownership forms listed under this task's STATUS line. The reviewer should
attack the root/path reconstruction, mixed value/owned cases and dead sibling
branch in particular (the text review's N7).

Final module results (test / gateTest, failures/errors/skips all zero):

| Module | test | gateTest |
|---|---:|---:|
| ir | 177 | 0 |
| own | 427 | 0 |
| emit | 123 | 4 |
| lift | 579 | 20 |
| structure | 312 | 0 |

Total: 1,642. The final class-set regression also checks that an unrelated record
named only as an invalid test target stays unreachable: a test target is not an
independent class-set seed. Its operand's type and the tree's supers/lists supply
the required reach, as the approved text specifies.

## Final commit's first hook attempt — busy-host limit

The first final-consumer commit attempt did not commit. Its T0 ended only at the
180 s wall limit during golden checking; no golden comparison failure was
printed. Host load at the limit was 16.45. All 1,903 fixture variants built from
the compile memo (1,824 memo entries, zero compiler executions), with zero errors.
The required prebuild and all 1,642 module tests had passed on this code.

| T0 step | Result | Wall s | Limit remaining s | CPU s |
|---|---|---:|---:|---:|
| content hash | ok | 9.7 | — | — |
| Gradle test | ok | 2.5 | 128.2 | 0.6 |
| CLI install | ok | 0.4 | 124.8 | 0.5 |
| fixture lint | ok | 0.6 | 124.4 | 0.8 |
| fixture build | ok | 10.7 | 123.8 | 3.4 |
| fixture list | ok | 7.5 | 113.1 | 1.1 |
| AchatesExec build | ok | 0.1 | 160.6 | 0.0 |
| golden IR/manifest/Lean | OVER LIMIT | 105.5 | 105.5 | 12.3 |

Total W181.3/180 s, C30.0, factor 1.75, judged CPU17.1/240 s, Q4/1.
Log: `build/m6-t4b-consumers-commit.log`. This is the busy-host T0 limit case
explicitly allowed to retry by CLAUDE.md, not a comparison or test failure. Wait
for the one-minute load to become low before retrying; no budget, input count,
probe constant or hook has changed.

The retry waited through one-minute loads 7.67, 6.64, 8.45 and 5.02. At retry the
one-minute load was 2.83, below the worktree's four-core allocation, and both
`/proc/pressure/io` avg10 readings were 0.00. Source, inputs and limits are
unchanged from the first attempt; only this record was added. The retry's
foreground hook log is `build/m6-t4b-consumers-commit-retry1.log`.

**Retry PASS, committed as `b2b41f18`.** T0 total ok: W35.1/180 s (60 s
budget), C67.6 s, factor 1.72, judged CPU39.1/240 s, Q4/1. Every step completed:
1,903 IR documents and manifests and 9,830 Lean modules byte-equal; all 4,221 smoke
methods / 190,569 rows passed, zero mismatches, timeouts or crashes. The source
was unchanged between attempts. STATUS retains the lane-S ready line; R6, the
milestone gate, affected deep, Done line and review request remain on lane T.
