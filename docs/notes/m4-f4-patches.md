# M4-F4 builder step: the 13 Java patches

2026-10-07, branch `M4-F4`, builder. Base: `caf270b5`, the first
commit of this step, merging main `01a7e8ba` (M4-T2b and M4-T4b included).
The test writer's entries are unchanged from `e15b5292`.

Each file in `mutation/patches/` is applied to a scratch source tree by
`mutation/RunCatalog.java`; none changes the checked-out product sources.
The runner compiles the whole patched module with Java 21, `-Xlint:all`
and `-Werror`. `--check-patches --with-waiting` compares its fixture dump
with an unpatched module built by the same route. It includes the M4
fixtures that await activation. This checks application, Java compilation
and a nonzero change count; it does not establish a catch by the suites.
M4-T9a runs the catalog after activation.

## What each patch changes

| Entry | Source in the scratch copy | Planted behavior and boundary |
|---|---|---|
| `own-off-alias-args` | `MethodAnalysis.call` | Omit the independence check; keep summary effects and path invalidation. |
| `own-off-alias-args-write-read` | `MethodAnalysis.alias` | Omit the clause-3a reason; the separate clause-3b check remains. |
| `own-off-alias-args-both-written` | `MethodAnalysis.independence` | Omit the clause-3b reason; clause 3a remains. |
| `own-alias-args-index-vars-distinct` | `CallAccess.overlaps` | Regard different local index variables as unequal only for argument independence; `covers` still uses the original relation for binding invalidation. Constants, equal variables, fields and summary wildcards retain their original comparisons. |
| `own-alias-args-receiver-skipped` | `MethodAnalysis.independence` | Skip receiver position 0 in both directions of the pair check; static argument 0 still participates. |
| `own-alias-args-read-only-rejected` | `MethodAnalysis.independence` | Add rejection of overlapping owned argument trees reached by the callee, whether read or written. Preserve the existing checks too. |
| `own-summary-drop-callee-writes` | `MethodAnalysis.call` | Do not add call writes to the caller's summary. Direct writes, reads and binding invalidation remain. |
| `own-summary-drop-receiver-writes` | `MethodAnalysis.call` | Do not add call writes through a receiver to the caller's summary. Other positions and static position 0 remain. |
| `own-summary-scc-single-round` | `OwnChecker.check` | Run the component's analysis body once and suppress the repetition. Its member order, union of shapes and final-report path remain. |
| `emit-tuple-drop-this` | `Heap` | Filter the receiver from ordinary methods' returned written roots and ordinary calls' write-back positions. Result types, returns and bridge formats all read these lists. Constructor results remain. |
| `emit-return-entry-this` | `Heap`, `Flow`, `Translator` | Return the ordinary method's entry receiver variable in its existing tuple position. Make this variable live through loops and outlined regions, using the same selector for translation and liveness. |
| `emit-call-no-writeback-this` | `Translator.call` | Keep the result binder, but skip an ordinary callee's receiver write-back. Constructor write-backs and other parameter positions remain. |
| `emit-ctor-result-zero-object` | `Heap`, `Flow`, `Translator` | Return the constructor's entry receiver instead of its updated root; keep other written parameters and consistent liveness. |

## APIs inspected

`Ir.Lifted.hasReceiver()` (IR section 2.3, V-SIG-1) compares the number
of parameters to the parsed method descriptor. The receiver is position
0 only when that predicate is true. The name alone is insufficient: a
static method's parameter can be named `this`. The receiver-specific
patches therefore use `hasReceiver()` and the position.

`CallAccess` retains concrete index expressions in an argument path and
wildcards in a summary's suffix. Its `overlaps` also serves `covers`, which
invalidates bindings after a call. The index-variable mutant separates
those callers so that it plants the catalog's independence mistake alone.

`Heap.written` supplies bridge formats, while `Heap.returned` adds a
constructor's receiver as its result. `Translator.resultComponents`,
`MethodReturn`, and `Heap.callWrites` must agree about the tuple's arity.
The tuple mutant changes their common lists rather than deleting text
from just a return. Returning an entry receiver also changes the variable
that `Flow.uses` and `Translator.returnLive` must keep in scope for an
outlined block or loop; otherwise the mutation would plant a Lean scope
error in addition to the wrong value.

## Validation

This section records the 2026-10-07 pre-activation run. The blocker was
resolved on 2026-10-08 after main `38b39645` was merged at `38a748ca`:
all 17 Java patches now apply, compile and change fixture output. The
SCC patch's context refresh is recorded in `m4-f4-activation.md`, and
the continuation's acceptance and gate tables are in `docs/runs/M4.md`,
"M4-F4 activated-pipeline continuation".

The merged main still has the pre-activation lifter. The unpatched
`OwnArgsSelf` javac manifest rejects `add` with `UNSUPPORTED_TYPE` and
`UNSUPPORTED_INSN:getfield`, and `twice`/`doubleIt` with
`UNSUPPORTED_INSN:invokevirtual`. `FieldInt` likewise rejects its field
accessors and instance methods with `UNSUPPORTED_TYPE` and
`UNSUPPORTED_INSN:getfield,putfield`. These failures happen before call
independence or object emission. `--with-waiting` includes a fixture but
does not activate the missing lifting rules. The check's zero-change
result therefore remains a failed acceptance condition, not a successful
validation or a mutation catch. M4-T1c reaches main with M4-T2a; the
builder cannot import or change those trusted sources in this step.

The commands, output and timings are recorded in `docs/runs/M4.md`,
"M4-F4 builder step". Review each patch against its unchanged `bug`,
`spec` and `caught_by` fields in `mutation/catalog.toml`; the review
request is `docs/reviews/M4-F4.md`.
