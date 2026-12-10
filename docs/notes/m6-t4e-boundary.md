# Boundary nodes: trusted implementation record

2026-10-23, builder-trusted, lane S1 (nproc 4, CPUs 12–15).
Base: `bb2d3a90b`; claim: `de21ffcb5`. Main's first-parent history
contains `d862988a3` (promise v4) and `bb2d3a90b` (closed-tree activation).
`2bc50bf2` is an ancestor of main; no promise file is changed.

## Text and reference reading

Promise v4's `assumptions.md` section 1 defines the named-class set through
fields and each node's permitted list. Sections 2 and 4 list `closed_world`
for a named node, including when the activation performs no match.
`same-behavior.md` section 2 compares a node value by its exact variant and
that variant's fields. Equal fields in different variants are unequal.
Ownership 3.1 and naming's Closed class trees implement those sentences.
The N14 choice is refusal of two getter results, without a new final-field
refinement. The existing recursive-tree refusal remains.

The [Lean reference on structural recursion](https://lean-lang.org/doc/reference/latest/Definitions/Recursive-Definitions/)
permits mutual structural recursion, including descent through nested data.
The existing bridge uses mutual functions over `Ty` and lists of its field
schemas. The node schema will use that same checked recursion; runtime code
will not use a partial definition or an unchecked cast. Compilation with the
pinned toolchain, rather than the online manual's current version, decides
whether each definition elaborates.

The bridge's existing `Fmt.obj` takes generated projections and setters;
`Ty.obj` reads an object with one fixed set of fields. A node needs selection
by the variant class before field decoding, so using an untagged `Fmt.obj`
would lose the identity of empty or equally shaped variants.

## Separate builder and reviewer steps

The builder must document and implement node values as `null` or one member
`{"binary.Variant":{...ordinary variant fields...}}`, with that exact class
retained during encoding, comparison and JVM materialization. For a declared
node it must generate every variant in turn, including intermediate nodes,
node-typed fields, nullable slots and gen-hook exact-class checks. Ordinary
variant-typed values keep their existing untagged object encoding.

Group B's waiting line is only `review/M6-T4e/`, whose directory does not yet
exist. Existing boundary fixtures include `review/M6-T4a/kt/Seal4.kt`
(`retNode`, `H.s`, `fieldIs`). The reviewer step must update readers of KS7,
node formats and the named-node trigger before round 1; no fixture is edited
by this role. The exact sets and changed goldens will be recorded after the
code and its scoped acceptance.

## Initial checks

The required foreground root Gradle command exited 0 (cold build, about
356 s); no MutationNativeTraceTest failure. Standalone T0 and the ordinary
claim commit's hook both passed (13.9 s and 11.2 s respectively).
All 112 `mutation/patches/*.patch` apply to the base (`git apply --check`);
`build/m6-t4e-patches-before.txt` holds the local initial result.

## Implemented rules and module coverage

- Node and ordinary class fields now participate in one least fixed point.
  Acyclic references to another tree are supported; cycles through one or
  more node/variant dependencies remain open. Support still depends on every
  variant of the whole tree; ownership depends on the node's own variants.
- Parameters, results and ordinary node methods are judged by those types.
  Abstract-node constructor entries retain `UNSUPPORTED_TYPE`; delegations
  remain omitted, with no node zero object. Named-node closure replaces the
  operation-only match trigger, without adding a promise word.
- Class arguments, returns and stores inject their exact variant at the
  declared boundary. Callee write-backs project to the caller's view before
  rebuilding its root, including fresh objects moved into node fields.
- A path through a sum follows its actual constructor at every node level.
  All ancestors are reconstructed with their original tags. Accessors share
  one typed local helper per (type, path suffix); the new module case with
  19 shared branching levels checks that the code stays bounded by that DAG
  rather than enumerating its paths. Impossible sibling paths keep the old
  absent/unchanged behavior and cannot become independent live snapshots.
- `Bridge.Ty.node`, `VariantFmt` and `Fmt.node` select the exact variant class
  before reading its fields. Ordinary object formats are unchanged. The
  class wrapper adds JSON depth in the existing `Val.fitsDepth` check; no
  limit changes. Unknown/extra class members are `unknown-member`, no class
  member is `missing-member`, and a null/non-object payload is
  `type-mismatch`. Field errors retain the ordinary object reader's ids.
- `AchatesProof.BridgeM3` extends its full dynamic type-preservation theorem
  through node selection. `BridgeM6` checks round trips, distinct empty
  variants, schema refusals and malformed payloads. The executable library
  adds no theorem, unchecked operation or forbidden keyword.

Module acceptance on S1: `:frontend:own:test :frontend:emit:test` passes
**478 + 132 = 610 fast tests**, plus five dependent emit `gateTest` cases; all **615 pass**, zero failures/errors/skips. The same foreground
command installs the CLI. Final wall time after the fresh-node move repair: 89.819 s; local log and timing:
`build/m6-t4e-module-tests-final.log`, `.time`. The preceding complete run was 81.099 s. The two new compiled-package cases
also cover intermediate-node boundaries, exact empty variants, node results,
node `this`, mutable node parameters/fields, array/JDK and loop write-backs,
fresh moves, direct variant-to-node calls/returns, and a joined `.box.w` path
through different variant field types (one box keeps `I`, the other `J`).
The own module pins nullable nodes, ordinary ownership failures and N14's
separate getter results. No verdict fixture is added by this role.

`lake build AchatesExec AchatesProof` passes (49 jobs). The final repeat is
up to date; the preceding build checked `BridgeM3` and `BridgeM6` with the
pinned toolchain. `make check-promise` passes, and the forbidden-keyword
search has no match in the executable library.

## The seven intentional golden changes

The first complete no-cache comparison had **2,038 IR and 2,038 manifests
all equal**, and **10,478 of 10,485 Lean modules equal**. Only the following
`Bridge.lean` files differed. Each complete diff was read against naming's
Node boundaries (including its literal template), and each node's recorded
permitted order. Each diff adds exactly seven lines: the node's codec after
its two variant codecs. Every pack/unpack uses the matching constructor,
refuses a null payload, and excludes the other constructor. No existing
line, entry, type, function, manifest, IR document or evidence changes.

All paths below are under `tests/fixtures/expected/lean/`:

| Path | Node | Variant order |
|---|---|---|
| `assembler/review/M6-T4c/ParamJoin/Bridge.lean` | `review.PJN` | `PJV1`, `PJV2` |
| `javac/review/M6-T4c/SlotJoin/Bridge.lean` | `review.SlotJoin$N` | `SlotJoin$V1`, `SlotJoin$V2` |
| `ecj/review/M6-T4c/SlotJoin/Bridge.lean` | `review.SlotJoin$N` | `SlotJoin$V1`, `SlotJoin$V2` |
| `kotlinc/review/M6-T4c/SlotJoinK/Bridge.lean` | `review.SjkN` | `SjkV1`, `SjkV2` |
| `javac/review/M6-T4c/SlotStale/Bridge.lean` | `review.SlotStale$N` | `SlotStale$V1`, `SlotStale$V2` |
| `ecj/review/M6-T4c/SlotStale/Bridge.lean` | `review.SlotStale$N` | `SlotStale$V1`, `SlotStale$V2` |
| `kotlinc/review/M6-T4c/SlotStaleK/Bridge.lean` | `review.SskN` | `SskV1`, `SskV2` |

## Patches and reviewer readers

`git apply --check` passes for **all 112 patches**, before and after the
implementation. No patch is edited, no context-only refresh remains, and
no altered minus-line needs routing to its builder. In particular the
write-back argument conversion leaves the exact original call-loop lines
that `emit-call-no-writeback-this.patch` names in place.

Existing members named by reviewer tools remain: `TypeClasses.kind`,
`plain`, `classKind`, `supported`, `namesLeaf`; `Scan.closedTree` (still the
syntactic flag, no longer the manifest trigger); `CallGraph.closedWorld`;
`ObjectTypes.hasPathView`, `convert`, `structures`; the old bridge `Ty`,
`Val`, `Fmt` and object/field codec members. No IR member or schema changes.
New members extend these interfaces. Reader source text that assumes KS7 or
the old operation-only trigger still needs the planned reviewer step:

- `review/M4-T2a`: `trees6.py` and `goldens4.py` (node fields/parameters,
  classification and named-node trigger; KS7 plants are no longer rules).
- `review/M4-T16d`: `plants16d.py`'s two literal CallGraph plants must retain
  the new named-node trigger when attacking the leaf trigger.
- `review/M6-T4a` and `review/M6-T4b`: boundary refusals, callable node
  methods, N14 and the former node-root filter observation O17.
- `review/M1-S1`, `review/M3-T4a` and `review/M4-T4a` (and sets using their
  second emitters): node codecs in Bridge, the seven changed goldens, and
  the new sum-path helpers from naming. `review/M4-T4b`'s object/codecs
  reading must also include node boundaries.
- `review/M6-T4c`: its seven activated packages now have node codecs; its
  fixture source, lifted IR, verdicts, functions and entry points do not move.

Source searches also found references in `review/M6-T1b`, `review/M6-T6`
and `review/M6-F6`; their reviewer checks should establish whether the
changed named-node rule affects their readers. These are a handoff list,
not reviewer verdicts. No reviewer file or test is edited here.

The still-missing independent boundary verdict fixtures should exercise:
mutable node parameter/field post-states; nullable node boundaries; fresh
variant moves into node fields; direct variant-to-node arguments/results;
intermediate nodes; equally shaped variants; joined paths through equally
named fields of different classes/types; and an unused node local's word.
The raw N14 case on main remains `review/M6-T4a/kt/Seal4.kt#fieldIs`.

## Late move case and validation sequence

Code review found the remaining move form after the first R6 snapshot had
been made: a callee genuinely returns a fresh node `S`, the caller proves
variant `A`, then moves the narrowed local into an `A` field. The move must
first project the fresh `Option S` root to its stored local's checked `A`
view, then apply the field's ordinary boundary conversion. Using the raw
root directly would ask for an ordinary downward conversion and fail to
emit. The code now performs that projection; `moveNode` in the compiled
boundary module case also updates through the old node view after the move
and checks the complete variant-field post-state. The focused case and the
complete 615-case module acceptance both pass after this change.

The initial R6 snapshot is `f35ff862b7dee05e7e9fc3fadab138c4a9a329e6615f79724c972fb6db092001`;
it precedes this repair and is not final acceptance. Inspection of
`RunCatalog.phaseA` confirmed that it switches `root` to `frozen.tree()`
after copying the inputs and install, before executing any planting: the
in-progress command uses its immutable snapshot. Its completion and the
final-code R6 result are recorded below when available. No limit is raised
and no progressing command is stopped.

The last complete no-cache golden comparison after the repair passes:
2,038 IR documents, 2,038 manifests and 10,485 Lean modules equal, wall
21.297 s (`build/m6-t4e-golden-final.log`). Fixture build passes, 2,125 built,
zero errors, wall 2.414 s. All 112 mutation patches still apply after the
repair, with no outstanding refresh.

The builder should use the contextual node schema (`Fmt.ty` on the Lean
side), rather than infer one from `Val.ty`: the tagged representation reuses
`Val.obj`, and its null reuses `Val.nullObj`. As with ordinary objects, a
value alone does not recover its declared class schema. The full relative
type predicate and reader theorem are in `AchatesProof.BridgeM3`.

The [JVMS verification type system, section 4.10.1.2](https://docs.oracle.com/javase/specs/jvms/se21/html/jvms-4.html#jvms-4.10.1.2)
identifies a class verification type by its name and initiating loader.
Assignment to an ordinary class uses the resolved subclass relation; the
interface rule is broader. This extension therefore consumes the existing
checked class-tree contract and keeps interfaces open. It adds no linking
rule or bytecode transformation.

The required final-code foreground root command
`./gradlew -q -Pachates.t0=true test :frontend:cli:installDist` passed, wall
677.718 s (`build/m6-t4e-root-warm-final.log`, `.time`). Native trace and
streaming trace tests completed; no known native-trace stop occurred.


## Final scoped acceptance and T0

Final-code R6 **PASS**, all nine planting checks ok, exit 0, wall 515.100 s;
its frozen input is
`1ad926d91f23983ca1c0db11c6fde29864a4762e43a93a7ecb6979be7c586962`.
The complete output is [r6-final.log](m6-t4e-validation/r6-final.log), with
start/end load samples in [r6-final-load.txt](m6-t4e-validation/r6-final-load.txt).
The earlier pre-move-repair snapshot also finished with all nine ok, wall
2,288.275 s; its output is retained as `r6.log` in that directory, not used
as final acceptance. Java patch rows check apply/compile/dump; their printed
`status=survived` is not a full mutation-suite outcome.

The standalone exact T0 smoke line, `bin/achates diff --method all --affected
--profile smoke`, passed on final code: **14,535 methods in 1,433 units,
14,535 pass; 695,056 rows; zero mismatches, timeouts, crashes, errors or
unmodeled methods**, wall 1,481.189 s, initially zero memoized results. The
runtime bridge change required those fresh package builds/results. No
profile, seed, count, CPU allocation or timeout changed. Summary:
[smoke-summary.txt](m6-t4e-validation/smoke-summary.txt).

The later own-module check also pins that declaring a static method on a
node alone does not name that node in the promise's set (only an instance
method names its own class). All 478 own tests passed, wall 36.095 s;
`ownership.md` says instance method explicitly. The 132 emit fast tests and
five dependent gate-tagged module tests remain green. No `make gate` runs
on this lane; the builder and reviewer steps, then lane-T gate/deep and
activation, remain later work. Triage can port this acceptance record to
`docs/runs/M6.md` from these committed notes.

The first final-code standalone T0 had **every check finished and ok**, but
failed only its CPU budget while final R6 still ran in this same cgroup:
W89.2/180 s, C327.9/f1.00 = judged327.9, Q4/1, share240 CPU s. No check,
cap or wall-limit failure. Its complete table is
[t0-budget-only.txt](m6-t4e-validation/t0-budget-only.txt). The large
unattributed shell/cgroup CPU row overlaps R6's work; attributing that excess
to the overlap is an inference. Per the explicit T0 budget-only retry rule,
wait for low one-minute load and rerun T0 alone, without changing its budget.
After both commands ended, the one-minute load fell to 5.05 on the host's
20 online CPUs, with no remaining test/Lean process in this container.
The passing retry and ordinary hook are recorded below.


T0 alone **PASS**, exit 0: tier W47.3/180 s, C135.7/f1.00 = judged135.7,
Q4/1, share240 CPU s. Every step is ok; all 14,535 smoke methods are read
from their matching final-code results. No wall limit or cap ends a step.
Complete table: [t0-code-retry.txt](m6-t4e-validation/t0-code-retry.txt).
The wrapper elapsed time is 48.334 s. The ordinary pre-commit hook still
runs T0 independently and is not bypassed.


Implementation committed as `2ebb7a97c`, with `Role: builder-trusted`.
The ordinary code-commit hook's T0 **PASS**, exit 0: W47.2/180 s,
C135.3/f1.69 = judged79.9 / share240 CPU s, Q4/1, every step ok.
Table: [code-hook-t0.txt](m6-t4e-validation/code-hook-t0.txt).
The final session record retains the task in Tasks in progress with the
required builder-step handoff; it does not activate group B or claim the
whole task done. The review request records the remaining separate steps.


After updating STATUS for the handoff, the required foreground root Gradle
command passed again, wall 0.764 s. The final commit is records only; the
trusted implementation remains `2ebb7a97c`. Its standalone T0 and ordinary
hook must pass before this session ends. No gate was run on S1.


Records-only standalone T0 **PASS**, exit 0: W11.4/180 s,
C14.6/f1.00 = judged14.6 / share240 CPU s, Q4/1. No model result is affected
since `2ebb7a97c`; the existing goldens and full validation remain the
implementation's. Table: [t0-record.txt](m6-t4e-validation/t0-record.txt).
The final ordinary hook independently enforces the record commit.
