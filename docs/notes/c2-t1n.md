# C2-T1n — measurements and the bounded-source design stop

2026-11-19; builder-trusted; x86_64 container `achates`, lane L
(cpuset `8-11`), container CPU quota four
cores and memory 16 GB. Baseline `920403de1` (`Merge C2-T1k`), claim
`590d497b4`; product sources remain exactly that baseline. Decision
**C2-T1m item 1 (d) stops this design before implementation**: the bounded
source-list representation described below requires
`frontend/ir/src/main/java/achates/ir/IrLeanWriter.java` and generated
`Ir.lean` changes. Those paths/products are expressly outside C2-T1n.
This is a request for the architect's decision, not completed acceptance.

## What was inspected

The task's binding rules; decision C2-T1m item 1; M12-T7a's heartbeat
measurement; M12-S7 O3/O4; PLAN §§3, 4, 6, 7 and 8. Product sources:
`Tv/Tactic`, `ClosedMetadata`, `DocumentFacts`, `MethodLookup`, `ClassFacts`,
`ReadIndex`, `ReadsNil`, `ValueGraph`, `StaticFacts`, `ReferenceCall`,
`ReferenceScalarCall`, `ScalarGraph`, `Walk`, `TotalEntry`, `TotalReader`;
and the IR writer's construction of `Ir.doc` (read only).

Pinned Lean **v4.34.1** source inspection:

- `Lean/Util/Heartbeats.lean`, `withHeartbeats`: reads the allocation counter
  before and after an action; internal counts divided by 1,000 give user
  heartbeats. It does not reset or enlarge a limit.
- `Lean/Elab/BuiltinEvalCommand.lean`, `runMeta`: `run_meta` executes an
  ordinary `MetaM` action. Each probe command keeps the default limit.
- `Lean/Meta/Closure.lean`, `mkAuxDefinitionFor`/`mkAuxDefinition`: infer the
  value's type, compute its closure, then `addDecl` checks the definition.
  Naming a fully expanded source-list suffix therefore still checks that
  suffix; it is not a constant-cost reference to an existing declaration.
- `Lean/Meta/Tactic/AuxLemma.lean`, `mkAuxLemma`: adds an ordinary checked
  theorem. Its nonpersistent cache does not make a new source-list equality
  independent of the records involved in the equality.

## Probe method and reproduction

All probes and raw logs are under `build/C2-T1n/`, outside git. No product
source, golden, fixture, option, heartbeat limit or build configuration was
changed. The only option in probe packages is the existing emitted
`maxRecDepth 16384`. Heartbeats, rather than timings, decide the coverage
question. These are diagnostic probes, not acceptance builds.

The source of each generated package was copied to
`build/C2-T1n/gen-<compiler>-<chunk>/pkg`; its `.achates-ir.json` was copied
to the parent as `Rv.ir.json`. The original generated artifacts were not
edited. Other packages were emitted with the existing CLI's `check` and
`lean` commands, using the reviewer's generators read only:

```
bash scripts/gen-step.sh --count 50 --seed 20261116
python3 tests/fixtures/review/M12-T5d/tools/gen.py build/C2-T1n/Rv.ir.json
python3 tests/fixtures/review/M12-T5d/tools/pad.py "$PWD" build/C2-T1n/Rv.ir.json <out> <n> 'rv.Ctl#pad'
python3 tests/fixtures/review/M12-T5d/tools/padr.py "$PWD" build/C2-T1n/Rv.ir.json <out> <n> 'rv.Ctl#pad' both
python3 tests/fixtures/review/M12-T5d/tools/padc.py "$PWD" build/C2-T1n/Rv.ir.json <out> <n>
python3 tests/fixtures/review/M12-T5d/tools/padv.py "$PWD" build/C2-T1n/Rv.ir.json <out> <groups> <mode>
```

The base has 170 methods and 13 classes. `pad` uses n=30,60,100,300 for
200,230,270,470 methods; `padr` and `padc` use n=30,300; `padv` uses six
`value` groups (66 added value classes, 79 classes total), nine `one` groups
(one added value candidate among 112 classes). The largest fixture is
`tests/fixtures/expected/ir/kotlinc/kotlin/spec/KtDataClass.ir.json`: 68
methods, five classes, 44 accepted. Its first covered theorem is measured.
For O3, copy `M12-T5b/tools/gen.py` under build, replace only `% 10` and
`range(10)` in the `chain = [method("Gap",...)` definition with 30, run it
without `--gate`, and emit its document. This yields 176 methods with a
cycle of thirty; the review set itself is untouched.

After `bash scripts/lake.sh build AchatesProof`, each package's dependencies
were built by `bash scripts/lake.sh -C <pkg> build Types Consts Funs Ir`.
Each profile is run by `bash scripts/lake.sh -C <pkg> env lean <probe>.lean`.
The initial attempts that preceded completion of the AchatesProof root and
reported a missing object file are discarded; the successful import runs
are the measurements below.

`Cold.lean` imports AchatesProof/Ir/Funs, declares the profiling tactic below,
and takes one emitted theorem verbatim, replacing `achates_tv` with
`c2_profile_tv`. Selected ids: `rv.Ctl#rdK(I)I` for the padded documents,
`rv.Ctl#mkHold(I)I` for the value/candidate documents,
`rv.Gap#f0(I)I` for the cycle, and the first covered id for each generated
unit and the fixture. No model or theorem statement changes.

```lean
open Lean Meta Elab Tactic
open AchatesProof.Tv
elab "c2_profile_tv" : tactic => do
  let (result, hb) ← Lean.withHeartbeats do
    try
      evalTactic (← `(tactic| achates_tv))
      pure (none : Option Exception)
    catch e => pure (some e)
  logInfo m!"C2PROFILE theorem heartbeats={hb / 1000}"
  if let some e := result then throw e
```

`Warm.lean` inserts separate `run_meta` commands before that theorem, using
`withHeartbeats` around each action in the following order. The key is
`doc := mkConst ``Ir.doc`; `id` is the selected string literal. It then
repeats the same theorem with a fresh name. This tests the existing readers'
cache reuse; it does not implement bounded preparation. Each action has
its own unchanged default count. A command stopped at the default limit is
reported as **limit**, even when its profiler cannot log after the exception.

| Label | Action | Cost class |
|---|---|---|
| method-value | `MethodLookup.value doc id` | document-wide index |
| method-equation | `MethodLookup.proof doc id` | document-wide checked index and source-prefix selection |
| class-equation | `ClassFacts.equation (Sem.findClass doc lastClass)` | document-wide class index and source-prefix selection |
| tags | `ClassFacts.completeTagColumn? doc` | document-wide ancestry/tag table |
| reads | `ReadIndex.equation doc id` | document-wide call/read indexes, component/reach-specific fixed point |
| reads-nil | `ReadsNil.proof? doc id` | document-wide empty-read test, then reached reads |
| no-values | `ValueGraph.noValuesEquation doc` | document-wide class classification |
| layout | `ValueGraph.layout? doc` | document-wide value layout |
| callee-table | `ReferenceScalarCall.methodTable doc` | document-wide method table |
| theorem | emitted theorem | shared facts plus the method/reached models' proof |

The actions' results are discarded; existing library functions add only their
normal checked facts/caches. The wrapper catches and prints ordinary errors;
limit failures retain Lean's own error line. Raw commands and exit/wall
records are `probes-baseline-rerun.log`, `probes-baseline.log` (the valid
value6/one9 runs), and `generated-probes-baseline.log`.

## Design and stop

The required property is stronger than making a 1,561-method file pass:
**each preparation command must read at most a fixed number of source
records, or combine a fixed number of already named parts; every theorem
must consume those facts without another document/component walk**.
A single `achates_tv_prepare Ir.doc` that calls the existing readers, or
one such command per category, fails this property. The measured Warm
probes do exactly that separation for diagnosis, not as a proposed repair.

The first unresolved link is source provenance. `IrLeanWriter.java:56–62`
writes `Ir.doc.methods` as one literal list of all `#method<i>` constants.
The records are named separately, but their **list spine is not partitioned**.
The classes have bounded inline record parts (`RecordWriter.LIMIT = 256`),
but the parent of arbitrarily many parts is again one `List.flatten` list.
Constants have the same unbounded aggregate issue. No change of Sem.Ir.Doc
is necessary, but its producer must give the aggregate a bounded construction.

Two attempted in-Tv representations do not establish the required bound:

1. **Copy/name the normalized list or suffix.** Each `_tv_data` definition
   still checks every list constructor in its value. This is a whole-list
   declaration, even though each element is an already named method.
2. **Name compact projections instead.** `tail0 := Ir.doc.methods`,
   `tail(i+1) := taili.tail` has small declarations, but a later checked head
   equality unfolds the preceding projections. It moves growing work into
   another command; it does not remove that work. Bottom-up named cons/append
   parts would move the same issue into the final equality with the original
   flat `Ir.doc.methods`.

The source-link experiments below measure these two rejected approaches.
They are not an impossibility theorem for every possible proof algorithm;
I do not have a justified bounded construction within the permitted paths.
The design I can specify needs the frozen producer changed, which is the
explicit stop of decision C2-T1m item 1 (d).

**Proposed architect route:** let the IR writer emit named bounded source
parts and fixed-arity parent parts, with `Ir.doc` fields pointing to named
roots. In particular, merely adding 256-record leaves and a flat list of
all leaves repeats the problem at the root. The equalities connecting the
source roots to proof-side indexes must also combine only a fixed number
of named children. This changes `frontend/ir/**` and `Ir.lean` goldens,
which C2-T1n forbids. No such change is made here.

With that source contract, the intended proof-side schedule would be:

- library commands for source leaves and joins, emitted before every helper
  or theorem; leaf commands compute method/class/call/read/static metadata
  for bounded records, join commands combine two named certified parts;
- method selection and absent/duplicate handling certified by the resulting
  indexed structure (preserving first-match semantics); class indexes,
  superclass/node/tag columns and value-layout tables follow the same rule;
- entry/helper tables, no-reference tests, static views, decoding certificates
  and every `ClosedMetadata` entry whose computation scans the document
  prepared through the corresponding parts, rather than hidden in the first
  consumer;
- an explicit expected-words certificate using the indexed activation and
  reached method/class data. `Tactic.lean` currently proves signature metadata
  with `simp ... <;> decide`, so it must consume that certificate too;
- cycle metadata/induction preparation split by members and fixed-arity
  combinations, with the actual model, record, direction and complete closed
  query still in the key. The proof of the method and its reached program is
  distinct from these shared facts.

Those commands would add only `_tv_data_<n>` definitions and ordinary
auxiliary lemmas without declaration ranges, using `DocumentFacts`' checked
APIs. The emitter's new lines would name the leaf/member and join commands,
then retain the existing helper lines and theorem statements. There is no
new declaration kind, trusted checker change, promise change or limit change
in this design. Exact command syntax and an implementation are deliberately
not committed before the source contract is decided.

## Additional cause: expected words

`Sem/Words.lean:183` builds the document's call index and repeats its closure
step `doc.methods.length` times. `expectedWords` uses that activation, and
`Sem/Tv.lean:127` compares it in every signature check. Existing
`ReadIndex.equation` facts are not used by the signature's `decide`.
This is document-wide work even for rdK, which reaches no padded method.
It explains the remaining growth after the existing metadata caches are warm.

For attribution only, a separate **conditional** cycle theorem adds a binder
`c2_words : Sem.expectedWords Ir.doc "rv.Gap#f0(I)I" = <the emitted words>`.
The actual theorem conclusion and tactic remain unchanged; the simplifier
can use this binder. After the Warm probes, its two runs cost 101,583 and
76,504 heartbeats and close. This is not a validated public theorem or an
acceptance result: the word equality is assumed in this experiment. It shows
that the reported cycle failure cannot simply be labelled an unavoidable
method-body cost. No cycle-own-cost stop is asserted on this evidence.

## Measurements

The following tables are generated from the completed raw probe logs.
`limit` means Lean reported the unchanged 200,000-heartbeat limit. First
and repeated theorem counts are action counts, excluding wrapper work;
a stopped action can therefore display slightly below 200,000.

| Shape | Methods/classes | Method index/equation | Class equation | Tags | Reads | No-values/layout | Cold theorem | Warm/repeated theorem |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| fixture68 | 68/5 | 29 / 237 | 119 | 4,174 | 5,099 | 1,028 / 4,963 | 41,939 | 34,033 / 2,205 |
| method200 | 200/13 | 85 / 825 | 186 | 13,487 | 12,084 | 570 / 375 | 94,827 | 81,359 / 1,204 |
| method230 | 230/13 | 98 / 1,017 | 186 | 13,487 | 13,240 | 570 / 375 | 116,515 | 101,661 / 1,204 |
| method270 | 270/13 | 114 / 1,275 | 186 | 13,487 | 14,781 | 570 / 375 | 149,132 | 132,407 / 1,204 |
| method470 | 470/13 | 199 / 2,546 | 186 | 13,487 | 22,481 | 570 / 375 | limit | limit / limit |
| reads30 | 200/13 | 85 / 825 | 186 | 13,487 | 12,941 | 570 / 375 | 95,693 | 81,349 / 1,204 |
| reads300 | 470/13 | 199 / 2,546 | 186 | 13,487 | 30,844 | 570 / 375 | limit | limit / limit |
| classes30 | 200/43 | 85 / 718 | 327 | 44,775 | 11,925 | 636 / 421 | 95,833 | 82,611 / 1,204 |
| classes300 | 470/313 | 198 / 1,481 | 1,866 | limit | 20,935 | 1,438 / 961 | limit | limit / limit |
| value6 | 236/79 | 100 / 797 | 490 | 87,035 | 13,990 | 6,911 / 80,581 | limit | 168,251 / 3,499 |
| one9 | 269/112 | 114 / 901 | 641 | 130,676 | 14,670 | 6,981 / 3,083 | limit | 199,426 / 3,499 |
| cycle30 | 176/1 | 75 / 608 | 84 | 393 | 191,611 | 1,590 / 79 | limit | limit / limit |

The class probes use the O4 document sizes, while rdK stays unchanged;
its first theorem already suffices to exhibit the document cost. The
value/candidate probes use mkHold, as O4 does. `reads` in the cycle is
191,611: this combines the document index with its thirty-member activation.
The stage split alone does not certify a bound for either one.

| Source-link experiment | 200 methods | 230 methods | 270 methods | 470 methods | Generated ECJ c0000 (1,511 methods) |
|---|---:|---:|---:|---:|---:|
| raw-method-list-alias | 25 | 29 | 36 | 60 | 194 |
| expected-words-reduction | 46,844 | 59,076 | 77,595 | limit | limit |
| projected-method-list-alias | 0 | 0 | 0 | 0 | 0 |

Projected-head equations at positions 0,99,last: 2/52/118 for a
230-method document (last=229); 2/52/138 at 270 (last=269);
2/52/240 at 470 (last=469); 2/52/767 in generated ECJ c0000
(position 1,499). Those probes name each compact `.tail` definition as
a separate declaration and check the selected head with
`DocumentFacts.equation`. The expanded-list alias probe weak-head reduces
`Sem.Ir.Doc.methods Ir.doc` and passes that expression to
`DocumentFacts.namedValue`; the projected-list probe passes the unreduced
projection instead. Both rejected designs retain a cost depending on
records outside the selected method.

A third source-link probe gives each method its own singleton definition and
combines those definitions through binary `List.append` parents. Each new
data declaration names at most two children. The final checked equation
`Ir.doc.methods = <named root>` still costs **306** heartbeats at 230 methods,
**679** at 470, and **2,525** at 1,511 (`*-BottomUp.log`), growing with the
original flat spine. This tests the root-link issue directly. Reproduce by
reading the existing `Ir.«#method<i>»` references in source order, declaring
one singleton list per reference, pairing adjacent lists with `++` until one
root remains, and measuring `DocumentFacts.equation` between the unchanged
source projection and that root. No new heartbeat/depth/async option is used.

### Six generated units, unchanged automation

The generator command exits 0: **8,639/8,639 methods**, **1,734,978 rows**,
0 mismatches, timeouts, crashes or errors; all six units are memoized semantic
results from the saved seed. The following new proof probes execute Lean;
none is a saved successful validation result. The selected id is
`gen.G0000#a0(BI)B` in c0000 and `gen.G0025#a0([II)V` in c0001.

| Unit | Methods/classes | Method index/equation | Tags | Reads | No-values/layout | Cold theorem | Warm/repeated theorem |
|---|---:|---:|---:|---:|---:|---:|---:|
| gen-ecj-c0000 | 1,511/150 | 633 / 3,497 | limit | 174,707 | 2,170 / limit | limit | limit / limit |
| gen-ecj-c0001 | 1,502/150 | 629 / 3,477 | limit | 180,536 | 2,187 / limit | limit | limit / limit |
| gen-javac-c0000 | 1,511/150 | 633 / 3,497 | limit | 181,000 | 2,170 / limit | limit | limit / limit |
| gen-javac-c0001 | 1,502/150 | 629 / 3,477 | limit | 188,678 | 2,187 / limit | limit | limit / limit |
| gen-kotlinc-c0000 | 1,561/150 | 653 / 3,811 | limit | 196,267 | 2,032 / limit | limit | limit / limit |
| gen-kotlinc-c0001 | 1,552/150 | 650 / 3,792 | limit | limit | 2,049 / limit | limit | limit / limit |

The tag-table and layout actions reach the default limit in all six units;
their first and repeated theorem actions do as well. A cold method-selection
equation still closes (for example ECJ c0000, 4,130 heartbeats). This separates
the shared table/signature costs from the method-selection cost. No CPU/RSS
projection for a successful generated `tv` run is claimed: no implementation
or post-change acceptance run exists.

## Validation, evidence and handoff

- `make t0` before the claim: exit 0 (93.0 s wall, 39.6 judged CPU s);
  claim hook: exit 0 (41.2 s wall, 162.0 judged CPU s).
- `make t0` before the stop record: exit 0 (6.2 s wall,
  8.5 judged CPU s); `build/C2-T1n/record-t0.log`. The record commit
  uses the unchanged normal pre-commit hook.
- `bash scripts/lake.sh build AchatesProof`: exit 0, 286 jobs, ending
  `Build completed successfully (286 jobs).` The unchanged
  `AchatesProof.Tv.Tests` takes 854 s; it emits four caught index-out-of-bounds
  info diagnostics under `Tests.lean:4519`, with no failed declaration.
- The semantic generator baseline and all requested sizes were exercised as
  described above. All measurement and library commands finished before
  this record.
- No product, test, fixture, golden, script, proof-regression product or promise
  file changed. No impact set was made red by a product change.
- Item 3, post-change generated `tv`, full fixture no-regression, patch checks,
  impact sets, prover item 4, lane-T gate and review are **not completed**.
  The task remains under Tasks in progress; it has no Done entry.
- **Next owner: architect**, for decision C2-T1m item 1 (d), the source-writer
  boundary. The last subject has no `(resume)` or `(prover next)` marker,
  as the task brief requires for this stop.

Raw files remain under `build/C2-T1n/` and are not committed. Selected exact
logs (all below 1 MB; commands above reproduce them):

| Log | Bytes | SHA-256 |
|---|---:|---|
| library-baseline.log | 103,399 | `6ac47673b92d7dcdb5a615ef00fb7f718004e1eee34966fcc1ed2345457ec527` |
| generated-baseline.log | 1,090 | `44bb5e4a49e0f8bb801236ce45911616ed06cb698ff1b58650a88486f24f6231` |
| probes-baseline-rerun.log | 2,772 | `112b43053b2107f714075cdf7782f798652c6073c45a05f12145a594b8a579fa` |
| generated-probes-baseline.log | 1,826 | `0ca913f45430b379c4cd2686df9caf290b4200d5ef1cbfb5df96dc9ac93c540f` |
| links-baseline.log | 618 | `05b924d65b1df19a73dc330b31c6bd409810b841a9433afa21d613cfff8878f5` |
| root-links-baseline.log | 148 | `5a4da129ca837305589ec8d5bb57564a477f91277b466a0907573f44b86effea` |
| cycle30-WarmWords.log | 2,025 | `f16d16a961f86084a348520ada2829d164169658dd9ba93674a20a935e6abd5a` |

## Resumption after C2-T1r: design against C2-T1s

2026-11-19, lane S1 (cores 12 to 15), 16 GB. `main` through
`Merge C2-T1r` is merged into this branch. The preceding stop and its
measurements are historical, not an outstanding request for the same writer
change. Decisions C2-T1r items 1 to 3 and C2-T1m item 1 were read together
with the amended C2-T1n/C2-T1s entries and the binding rules. No code or
measurement below presumes that C2-T1s has merged.

### Source contract and declaration schedule

C2-T1s keeps a list within 256 entries byte for byte. A longer list becomes
ordered leaves within 256 entries and `_root_.List.flatten` parents over at
most 256 child names, recursively; the root may be named or inline. The
reader must accept both root choices. A record's own nested data remains
that record's work. This applies to methods, classes, constants and lists
of part names, including parent levels. C2-T1n may not change that contract.
`Ir.entries` and `Ir.helpers` must use the same construction above 256,
retaining today's exact text below the bound. They are emitter products,
not additions to the fresh IR writer's checked source.

The implementation schedule is bottom-up and explicit in `Tv.lean`, before
any helper or theorem. The proposed command families are the following;
their eventual concrete syntax must carry explicit source/member names,
not hide a whole-document walk in one command.

| Family | Records read by one invocation | Checked product / consumers |
|---|---|---|
| `achates_tv_source` | One literal leaf (at most 256 entries), or at most 256 named child certificates; the field/root link reads only its immediate expression | Source decomposition, length, ordered first-match method/class/constant lookup summaries |
| `achates_tv_rows` | One method/class/constant or a bounded source leaf, or named child summaries | Calls, reads, word scans, type names, superclass columns, class candidates, entry/helper rows and decoding facts |
| `achates_tv_select` | One selection node and named child selection/exclusion proofs | Exact first-match lookup, absent-id and selected-read/scan facts, without `take`/`getElem?` over the document prefix |
| `achates_tv_activation` | One member/round/part with already named prior and child facts | Closure-step, reached/fixed-point and read membership facts; the document's round count is a named length fact |
| `achates_tv_words` | One method and named activation, selected scans, read and type-closure facts | Exact `Sem.expectedWords` equation |
| `achates_tv_cycle` | One component member and named predecessor/member certificates | Shared call/induction metadata; method/reached-program body proofs retain their actual dependencies |
| `achates_tv_ready` | A fixed number of named final facts; no source enumeration | Publish the document/member caches used by the tactic |

These are staged commands, not a single preparation command that calls the
old readers. Large input schedules require more invocations, not more work
inside an invocation. A node certificate is derived by a generic list
homomorphism/selection theorem, with opaque named child proofs. It must
not check its conclusion by reducing a flattened aggregate. Each lookup
path's joins are named separately. Exclusion summaries must preserve
first-match semantics even when ids repeat; an unordered map is not its
proof. Each command checks its bound before traversing source records.
No source traversal, fixed-point loop, or component-wide proof construction
is permitted in `achates_tv_ready` or as a reader's lazy cache fallback.

The prepared caches replace the document-wide scans in `MethodLookup`,
`ClassFacts` (selection, tags, superclass/node/field columns), `ReadIndex`,
`ReadsNil`, `StaticFacts`, `ValueGraph` (classification/layout), and the
method/entry/helper tables in `ReferenceScalarCall`, `ReferenceCall`,
`EntryGraph` and `EntryState`. Every `ClosedMetadata` producer must be
classified during that migration: a whole-document/component key alone is
not a reason to keep work lazy. Body/direction/model certificates remain
keyed by their complete queries; certificates about unrelated models or
open terms must not alias. Cycle preparations require their own separate
member/round commands; moving a complete cycle computation into the first
member command would violate the rule.

Each public theorem and marker command then reads exact named facts.
`Tactic.lean`'s scalar signature check and `EntryGraph.signatureEquation`'s
reference signature check must both consume the word equation. The rest of
the signature still checks parameters, writes, word kinds and shape
metadata. A missing prepared fact rejects with a reason, instead of silently
recomputing a document-wide query. Preparation proofs are standard auxiliary
lemmas with no declaration range (`DocumentFacts.proof`/`mkAuxLemma`), and
data are `_tv_data_<n>` definitions (`DocumentFacts.namedValue`). No new kind
of declaration, axiom, option, promise or trusted check is introduced.

### Expected-words proof interface

`Sem.expectedWords` depends on three independent document aggregations:
activation, ordered scans of active method records, and the empty/nonempty
read result. It also runs leaf/node searches over the transitive class-name
closure. The certificate must preserve those facts as defined in
`AchatesExec/Sem/Words.lean`; it cannot substitute the manifest's words for
one of the facts it is supposed to prove.

The first library layer factors the active method scans and read rows into
functions of a list of source records and an explicit active list. Append
and flatten lemmas transport named child certificates without enumerating
the source again. `WordScan.merge` has a proved identity/associativity law,
so its ordered fold composes while retaining both CHA and every type name.
A final expected-words theorem takes the selected method, activation,
selected scans, read emptiness, and leaf/node results as hypotheses. Its
proof unfolds the word constructor only, rewrites those facts, and never
reduces closure rounds or class fuel over `Ir.doc`.

Class-name searches need a completion certificate, not just a calculation
at small fuel. A false result at exhausted fuel is not stable when more
classes are present. The library therefore certifies a completed execution
as `forall fuel >= steps, go fuel todo seen = result`. Terminal empty queues
use zero steps; seen/missing/class-expansion steps consume one; leaf/node
hits use one step. Each step names only its current class and the previous
certificate. A separate named bound relates steps to the unchanged
`wordsClosureFuel`; method/class counts and class-field/child counts are
assembled per source part. Empty queues never force evaluation of that
fuel. Lookup and superclass-absence facts are explicit inputs. This handles
cycles, missing names, duplicates, fields, sealed children and order using
the original evaluator. Fuel exhaustion has no certificate constructor.

This layer is independently buildable/testable on small handwritten
source lists before C2-T1s. The later command layer must supply its premises
from checked part facts, not `rfl` on the document aggregate. The existing
`ReadIndex.activation_index`/`activationAt_fixed` are the semantic bridge
for reached/fixed-point rounds; their current whole-index reduction is not
a bounded implementation and must be replaced by the per-part schedule.
No post-change bound or real-size acceptance is claimed by these lemmas
alone.

### Inspected Lean APIs and next boundary

Pinned v4.34.1 `Lean/Meta/Tactic/AuxLemma.lean` was read again:
`mkAuxLemma` uses `addDecl` with a theorem for safe proof terms; its cache
is local/nonpersistent and is not an imported prepared index.
`Lean/Meta/Closure.lean` explains why closing a let-expanded expression can
repeat its evaluation: a named proof must refer to child constants rather
than carry expanded aggregate terms. The list lemmas for `filterMap`,
`flatten`, `foldl` and append are checked generic theorems; using them with
symbolic child lists does not require reducing each child. These are local
source inspections, not changes to the pinned toolchain.

Before the first build/measurement that reads C2-T1s's actual parts, require
`git log --first-parent --format=%s main | grep -x 'Merge C2-T1s'` and merge
`main` when it succeeds. If absent, record the exact next step in STATUS
and end a normal-hook commit with ` (waits C2-T1s)`. Acceptance still needs
all amended C2-T1n items, including the six real units, both word/signature
paths, the impact sets, prover, gate and independent review. Neither the
proposed command names nor this proof interface claims those are done.

### Implemented independent library layer

`lean/AchatesProof/Tv/ExpectedWords.lean` now provides the scan/read
append/flatten rules, ordered word-scan fold laws, the `of_facts` bridge
and method-only `boundary`, completed `LeafResult`/`NodeResult` search
steps, selected-class/absence leaf facts, and additive class-weight/fuel
facts. A false result caused only by exhausted fuel cannot be promoted by
these lemmas. `fuel_of_facts` takes named class count and weight premises,
so it does not reduce a document's field/child totals in its consumer.

The same module's `AchatesProof.Tv.ExpectedWords` reader records only a
closed exact checked equation under the full document/id query. It names
the proof through `DocumentFacts.proof`, reuses it on a repeated request,
and rejects open or mismatched evidence. A miss reports
`tv.words.unprepared`; it does not compute the missing words. The
production tactic, emitter and other readers have not yet been migrated.
This is the certificate interface, not completed capacity restoration.

`ExpectedWordsTests.lean` exercises first-match refusal, duplicate active
records in source order, inactive/refused exclusions, a dead CHA call,
marker activation, an unused outline's static read, constructor/narrow/
ordinary parameter order, missing and repeated class names, sealed-child
and field-cycle searches, exhaustion that must not certify false,
symbolic sufficient fuel, and initial fuel counted once across parts.
The cache tests require a named reusable proof, distinct document/id keys,
rejection of wrong and open evidence, no fallback on a miss, and retention
of a checked certificate after a rejected replacement. All documents are
small handwritten unit tests; none reads C2-T1s's generated parts.

Validation so far (foreground commands, raw logs under `build/C2-T1n/`):

- `bash scripts/lake.sh build AchatesProof`: exit 0, 288 jobs;
  `resumed-library-build.log`. Includes both new modules, no new warnings.
- `bash scripts/lake.sh env lean "$PWD/build/C2-T1n/ExpectedWordsAudit.lean"`:
  exit 0; `expected-words-axioms.log`. `of_facts` and the explicit boundary
  test use only `propext`, `Classical.choice`, `Quot.sound`; the inspected
  class-search/fuel lemmas use subsets of those three standard axioms.
- Initial `make t0`: wall limit in the Gradle step, no reported test failure;
  `resumed-t0.log`. Total wall 180.7 s, CPU 136.7 s, factor 1.77,
  judged 77.1 CPU s, host load 15.00. The task brief's cold-Gradle recovery
  is the unchanged `gradle_and_cli` command of `scripts/gate.sh:831` with
  argument `test`, in the foreground, followed by `make t0` and the normal
  commit hook. Its result and the passing rerun are recorded below when
  complete; no limit is changed.

The prescribed impact grep was run, with its paths in `impact-files.txt`
and sets in `impact-sets.txt`: 69 matching files in 27 sets. No set has
been run or classified red in this partial session. Their normal/deep
runs remain required after production integration and before the gate.
The generated six-unit acceptance, post-change heartbeat probes, all
fixture `tv`, check self-test, patch judgment, emitter changes/tests,
prover, gate and review remain outstanding. The next implementation step
is the actual source-part adapter/command, which reads C2-T1s's form and
must first merge its reviewed implementation from `main`.

The foreground cold-Gradle recovery command exited 0
(`resumed-gradle-warm.log`, quiet output). A diagnostic during the run
showed the CLI worker in `MutationNativeTraceTest.run:71`, called by
`killedOpenAndExecLoopsKeepCompleteRecordsAtFiveDelays:275`; the test run
completed successfully, so this is not an additional M6-flake3 failure.
No test, fixture, process or guard was changed. `make t0` is then rerun
normally, as the brief requires.

The recovery `make t0` exits 0 (`resumed-t0-rerun.log`): wall 15.2 s,
CPU/judged 19.5 s, factor 1.00; every step ok. The design and this evidence
are committed before the first product-code commit of the resumption.

The separate design commit is `cf3a9c2fa`; its normal hook's t0 also
passes (wall 12.1 s, judged 15.6 CPU s). At the next source-part boundary,
`git log --first-parent --format=%s main | grep -x 'Merge C2-T1s'` still
has no match. The independent library layer is therefore committed with
the required ` (waits C2-T1s)` marker. Resume by merging that reviewed
writer from main and implementing/testing the source-part adapter, then
the remaining preparation/readers/emitter/signature integration and the
amended acceptance. All commands of this session have ended before the
handoff, apart from the commit verification while it is being performed.

Before the code commit, `make t0` passes with the new modules staged:
wall 12.1 s, CPU 15.5 s, factor 1.89, judged 8.1 CPU s; every step ok
(`resumed-code-t0.log`). The following commit also uses the normal hook;
its output is `resumed-code-commit.log`.

## C2-T1s merged: bounded source, selection and row commands

2026-11-19, the same S1 lane and 16 GB container. The required first-parent
check now finds `Merge C2-T1s`. `git merge main` completed cleanly at
`9f1683d85`, bringing that reviewed writer, C2-T1o and the review-set repairs.
No part-reading build or probe below predates that merge. The earlier
`(waits C2-T1s)` boundary is met.

The first source-dependent layer implements the existing design's first
three stages, without switching production readers prematurely:

- `Source.lean`: `achates_tv_source <term>` prepares one leaf, one join over
  at most 256 already prepared children, or one definition/document-field
  link. `Source.get` is an exact closed-query read and never prepares a
  missing node. It retains the ordered immediate children and composes
  a named length equation from their named equations. No flatten is
  weak-head-normalized and no child definition is opened to parse a parent.
- `SourceSelect.lean`: `achates_tv_select <source> "<id>"` prepares one
  method/class first-match result. A leaf checks at most 256 records; a
  join uses only the exact predicate's prepared child equations. Named
  generic `Results`/`find_flatten` proofs preserve duplicates, refused
  records, absence and order. A missing child/key rejects instead of
  scanning the tree. Unrelated definitionally equal queries do not alias.
- `SourceRows.lean`: `achates_tv_row <mapper> <record>` calculates one
  record's rows; `achates_tv_rows <mapper> <source>` combines only prepared
  record/child rows. Named output data are themselves flatten nodes over
  at most 256 named row lists. A named empty-list certificate also composes
  through the tree; consumers need not discover emptiness by reducing an
  aggregate. Only the record command evaluates the mapper.
- `PreparedRows.lean`: `achates_tv_method_record <record>` prepares the four
  record-local call, read, raw-read and word-scan rows, including outlines
  and dead statements. `achates_tv_method_rows <source>` combines those four
  maps at one node. `achates_tv_index <doc>` reads four named root facts and
  derives exact `callIndex`, `readIndex` and `docReads` equations by generic
  bridge lemmas. Its work has a fixed number of inputs. Word scans remain
  ordered and keyed; they have not been substituted for expected words.

The row mapper is part of the complete cache query. Each producer checks
closedness; record, part, selection and index readers have no lazy fallback.
`DocumentFacts` still adds the same `_tv_data` definitions and auxiliary
lemmas without declaration ranges. No generated `Tv.lean` line has moved yet,
and none of the existing production readers has been changed to claim that
these stages complete activation, expected words or capacity restoration.

### Lean source inspection and the actual writer's local lets

The pinned v4.34.1 source was inspected at `Lean/Meta/WHNF.lean:535–556`:
`project?` weak-head-normalizes its input before projection; `projectCore?`
projects a constructor. The adapter instead opens exactly the named
`Sem.Ir.Doc.mk` definition and selects its argument, leaving the field tree
closed. Likewise it opens a named list definition once and parses its
literal/join expression, without general delta reduction.

The first real-source probe found a missing parser case: Lean elaborates
long list notation using local `letE` bindings, including within a literal
spine. The handwritten `mkListLit` bound test alone did not exercise this.
The corrected reader substitutes only those local bindings, with a fixed
256-step cap on head lets and on spine lets, and still never unfolds a
named child. The module tests now also cover long source notation and an
overlong local-let chain. This required no further writer form or option.

`Init/Data/List/Find.lean:365–371` proves `find?_flatten` using the ordinary
ordered append/option rule. The selection bridge follows the same rule,
using explicit child equations rather than executing the flattened query.
`Lean/Meta/Tactic/AuxLemma.lean:43–64` constructs and adds the checked theorem;
`Lean/Meta/Closure.lean:447–452` infers the data type before creating the
auxiliary definition. These APIs do not justify bypassing kernel checking.

### Validation of this layer

Foreground commands, all ended; raw logs and temporary probes remain under
`build/C2-T1n/`:

- `bash scripts/lake.sh build AchatesProof`: exit 0, 296 jobs, including all
  eight new modules (`source-library-build.log`). The small module tests
  check the command forms, both 256-entry bounds, local lets, named facts,
  missing-child refusal, exact-query isolation, first-match/refused/duplicate
  behavior, empty parts and compositional empty-read facts. The semantic
  rows test includes a dead CHA call and an unused outline's static read.
- `bash scripts/lake.sh env lean "$PWD/build/C2-T1n/SourceAudit.lean"`:
  exit 0 (`source-axioms.log`). The seven inspected generic source,
  selection, row and semantic-bridge lemmas use only `propext` and, for
  selection/semantic bridges, `Quot.sound`.

Fresh `bin/achates check` and `bin/achates lean` outputs were written below
`source-probes/<name>/pkg/` from the existing `Rv.ir.json` inputs. These use
C2-T1s's writer (the 1,502-method document has six method parts). Each package
ran `bash scripts/lake.sh -C <pkg> build Ir`, then `env lean SourceProbe.lean`
through that same wrapper. All five packages exit 0. `SourceProbe.lean`
imports `Ir` and the new library, prepares list definitions in writer order
then the three document fields, and profiles each `Source.prepare` with
`Lean.withHeartbeats`, without changing any count. It then prepares the
first, last and absent method-id predicates at each method part and root.
The profile excludes syntax elaboration; it includes the checked links,
data declarations and auxiliary proofs made by each preparer. It establishes
this source layer's bound, not the still-outstanding public-theorem bound.

| Methods | Largest method leaf | Method field/root | Largest selection command |
| ---: | ---: | ---: | ---: |
| 200 | inline | 72 | 20,367 |
| 230 | inline | 82 | 22,330 |
| 270 | 91 | 12 | 23,263 |
| 470 | 91 | 12 | 20,889 |
| 1,502 (`gen-javac-c0001`) | 90 | 20 | 37,446 |

All figures are heartbeats, the raw counter divided by 1,000. A leaf's
method-id work can vary with the ids it names; a root does not repeat it.
The 1,502-method root's three selection commands each take 23 heartbeats.
Logs: `source-probes.log` and `source-probes/<name>/{ir,source}.log`.
The build-only probe scripts are `source-probe-prepare.py` and
`run-source-probes.py`; their inputs are the original note's probe documents.
This is one generated unit's link/selection probe, **not** the six units'
`tv` acceptance. No cost estimate is made.

Next: supply activation/selected-read/scan certificates through these bounded
parts, migrate the corresponding production readers without a lazy fallback,
then the remaining class/static/value/entry/helper/cycle facts, both signature
paths and the emitter schedule/lists. All post-integration probes, six-unit
acceptance, fixture `tv`, check self-test, patch judgment, impact sets, prover,
gate and review remain required. No review set was run or classified red in this
library-only stage, and no fixture, promise, script, count or option changed.

The first pre-commit `make t0` for this layer reached its 180 s wall limit
in Gradle with no reported test failure (`source-t0.log`): wall 180.3 s,
CPU 293.4 s, factor 1.71, judged 171.5 CPU s, host load 1.93. This is the
cold-build case explicitly covered by the task brief, not an outside-task
failure. The prescribed unchanged foreground recovery is
`bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test`,
then `make t0`, then the normal commit hook. A diagnostic of PID 5018 during
the first run was the Kotlin compile server, not evidence of a NativeTrace
failure (`source-t0-worker-threads.log`). No M6-flake3 occurrence is inferred
from that process. Recovery results follow when those commands finish.

The unchanged recovery command exits 0 (`source-gradle-warm.log`, quiet).
A later diagnostic showed the worker in
`MutationNativeTraceTest.b3RefusalBeneathEachLiteralWayIsUnnamedAndTheLinkItselfStaysStrict:376`
via `run:71` (`source-warm-threads.log`); the run completed successfully, so
this is not another M6-flake3 stop. `make t0` is now rerun normally.

The recovery `make t0` passes (`source-t0-rerun.log`): wall 16.1 s,
CPU 20.2 s, factor 1.67, judged 12.0 CPU s; every row ok. The code is
committed through the normal hook with ` (resume)`, not a prover or review
handoff. The immediate reader integration must factor the pure `callIndex`,
`readIndex` and `docReads` definitions/lemmas out of their current meta-reader
modules before importing `PreparedRows` there, to avoid an import cycle.
That refactor and the bounded activation/selected-scan preparation are the
next work; no fallback or reader migration is claimed in this commit.

## Bounded selected rows and membership-based activation

2026-11-19, resuming from `1491da2f7` on the same S1 lane, cores 12 to
15, 16 GB. `git rev-list --count HEAD..main` was zero at entry; the
first-parent check still finds `Merge C2-T1s`. No additional merge or
writer-form change was needed. The source-dependent work below follows
that reviewed writer's bounded literal/flatten representation.

The pure read/activation definitions and bridge lemmas moved verbatim
from `ReadIndex` and `ReadsNil` to `ReadFacts.lean`. `PreparedRows` imports
that pure module instead of either meta reader. This removes the recorded
import-cycle boundary without migrating a production reader prematurely.

The bounded command schedule now extends through selected rows and
activation:

| Command/API | One invocation reads | Checked output |
| --- | --- | --- |
| `achates_tv_contains source "id"` | One prepared string leaf, at most 256 ids; or at most 256 immediate child facts; or one link | Exact named `source.contains id = b` |
| `achates_tv_subset source target` | One prepared source leaf and its already named target-membership facts; or immediate child subsets | Exact named `source ⊆ target`; never scans target |
| `achates_tv_selected_record record` | One source method record | Raw calls, raw reads, unkeyed word scans |
| `achates_tv_selected_member record active` | One record, its three row facts, and one prepared exact membership query | Selected record rows; no active-set traversal |
| `achates_tv_selected_rows source active` | One bounded node and its named record/child facts | Ordered selected row trees and empty certificates |
| `achates_tv_selected_index doc active` | Three prepared method-field roots | Step, read-row and scan equations |
| `achates_tv_activation_start doc "id" initial` | One prepared singleton leaf | Named membership equivalence at round zero |
| `achates_tv_activation_round doc "id" k combined next` | One prior round, one selected-call root, the two-child join, and two prepared subsets | Named membership equivalence at round `k+1` |
| `achates_tv_activation_fixed doc "id" k combined` | The same fixed number of inputs, with the current active list as next | Membership fixed point |
| `achates_tv_activation_finish doc "id" k` | Named reached, fixed and method-count facts | Membership equivalence for the unchanged `Sem.activation` |
| `achates_tv_reads doc "id"` | Activation and selected-read roots and their checked output length | Exact read equation and exact read-emptiness equation |

Every cache key includes the full source/mapper/active query or the full
document/id/round query. Readers reject missing preparations. No command
executes a document-wide closure loop, walks a flattened parent, or prepares
a missing child on demand. The only evaluated row mapper is record-local.

### Refinement of the activation interface

The earlier exact-list activation interface remains valid, but the new
bounded implementation certifies **membership equivalence** (`ActivationFacts.Same`).
This is sufficient because `Sem.reads` and `ExpectedWords.scans` inspect the
active ids only through `contains`. The new generic transport lemmas prove
this for all records, retaining the source order, duplicates and refusal
behavior of those scans. `words_of_facts` gives the same unchanged word
constructor using that proved interface. It does not infer equality of
ordered method records or discard any active duplicate source record.

Each round uses bidirectional subsets between the next active-id list and
the two-child join of the previous active ids and the selected calls.
Generic lemmas transport membership through the semantic `eraseDups` and
through subsequent rounds. The final proof still requires a reached round,
a fixed point and `k ≤ doc.methods.length`, with the count supplied by
`Source`'s named length fact. This avoids evaluating a growing component's
duplicate removal in a single preparation command. No semantic definition,
round count, promise rule or option changes.

A record may itself contribute more than 256 rows. `Source.namedRecordList`
partitions that one record's evaluated output into bounded named data leaves
and bounded flatten parents, preparing their source facts. `SourceRows`
parent commands then prepare only their own immediate output node. Thus
selected-call/read outputs can themselves be used as bounded sources for
membership/subset commands. This is proof-side `_tv_data` construction,
not another writer form or another kind of generated declaration. The
257-row unit test checks the partition and the exact row equation.

`Source.emptiness` derives `isEmpty` from the named compositional length.
`PreparedReads` proves both the exact read equation and its empty/nonempty
predicate from activation and selected reads. For empty reads the value is
`[]`; for nonempty reads its named definition is still the symbolic
`List.eraseDups <raw-root>`. This command does not normalize that operation.
Migrated readers must consume the prepared tree/predicate certificates
rather than unfold this value and reintroduce a component-wide scan.

### Lean inspection and validation

The pinned v4.34.1 `Init/Data/List/Basic.lean:2276–2296` defines `eraseDups`
through a left-to-right accumulator and keeps first occurrences.
`Init/Data/List/Lemmas.lean:3092–3102` supplies append/flatten membership;
`:3715–3729` the cons/append duplicate-removal equations; `:3762–3764`
proves membership is preserved by duplicate removal. Those are the generic
facts used by the membership interface; no small-fuel or order assumption
is substituted for them. `Lean/Meta/Tactic/AuxLemma.lean`'s `mkAuxLemma`
checks the standard auxiliary theorem through `addDecl`, as before.

A test-only compiled definition referring to `_tv_data` exposed Lean's
`unknown join point 'block_0'` compiler error. `_tv_data` is deliberately
not compiled (`DocumentFacts.namedValue`, `compile := false`); the test's
two proof-data aliases were corrected to `noncomputable def`. The product
commands add only the existing auxiliary lemmas and `_tv_data` definitions,
and introduce no generated alias with a declaration range. No compiler,
build configuration or option was changed.

Focused builds pass for the new membership, selected-row, activation and
read modules/tests (`selected-tests.log`, `row-output-tests.log`,
`prepared-activation-tests.log`, under `build/C2-T1n/`). Tests include
Unicode/prefix membership, a 65,536-entry bounded join with an absent key,
record outputs above the bound, dead calls/CHA scans, outlines, inactive
records, refused/duplicate ids, exact query isolation, a mutual-call cycle,
and a nonordered active list with duplicates. Missing membership/row/round/
fixed facts, a wrong two-child join, rounds beyond the unchanged semantic
count, failed subsets, open queries and false row replacement all reject.
The cycle's read certificate and the clean document's empty-read certificate
are checked separately.

`bash scripts/lake.sh env lean "$PWD/build/C2-T1n/ActivationAudit.lean"`
passes (`activation-axioms.log`): the twelve inspected generic lemmas use
only subsets of `propext`, `Classical.choice`, `Quot.sound`; the source
length-to-emptiness lemma uses none. Full-library and t0 results are recorded
below after the foreground commands finish.

Next: compose selected word scans and their class-name search/fuel facts
into the prepared expected-word equation; migrate the production readers,
both signature paths and the emitter's complete explicit schedule and
entry/helper lists. `ReadIndex` and `ReadsNil` still have their old runtime
behavior apart from the pure-module factoring. No public-theorem bound,
six-unit tv acceptance, fixture/check/patch/set acceptance, prover handoff,
gate or review is claimed by this layer. The original impact grep still
selects 27 sets; none was run or classified red here. No new writer-form or
C2-T1m item 1(d) stop was found. The session's final subject uses ` (resume)`.

`make t0` passes (`activation-t0.log`): every step ok, wall 21.2 s,
CPU/judged 68.8 s at factor 1.00, share 240 CPU s. No cold-Gradle recovery
or NativeTrace stop occurred. Role-path and forbidden-keyword checks also
pass. The final commit still runs its normal hook.

The actual-writer preparation probe is `python3
build/C2-T1n/selected-probe.py`: imports the fresh `Ir` packages made by the
preceding source probes, prepares every record and method-source node, then
two active sets for one selected root, their selected rows, explicit subset
joins, a reached/fixed activation, and reads. Each actual library command has its own default heartbeat count, observed
with `Lean.withHeartbeats` in one command-elaboration wrapper. The wrapper
does not reset the count or add a compiled helper per step.
The 200-method package passes all 2,238 commands (root `rv.Ctl#absI(I)I`,
including its external call). Its largest selected-row node uses 3,778
heartbeats; its final activation/read commands use 6/10. These are preparation
probes, not public method-theorem or six-unit tv acceptance.

The initial 1,502-method probe had a harness mismatch: it omitted the
unchanged generated `Tv.lean` line `set_option maxRecDepth 16384`, so one
record (`#method743`) stopped at Lean's default depth 1,000 and downstream
queries correctly refused missing preparations. Its log is retained as
`source-probes/gen-javac-c0001/selected-depth1000.log`; the identified Lean
PID 2373 was stopped after this known setup error. The isolated
`Record743Probe.lean`, copying that existing generated line, exits 0
(`record743.log`). The corrected full probe copies the line verbatim from
`Tv.lean` and saves its process PID before waiting. No product setting,
heartbeat count or tested input count changed. Its result is recorded below
when it ends, separately from the failed setup.

The foreground full library build passes (`activation-library-build.log`,
305 jobs), including the existing `Tv.Tests` regression module (1,175 s).
After the final output-source/emptiness additions, `bash scripts/lake.sh
build AchatesProof` passes at 306 jobs (`activation-library-final.log`),
including all new and existing source/row tests. The existing regression
module prints the previously recorded `index out of bounds` meta diagnostic
(`Tests.lean:4519`, its `array_store_both` proof); the same class of diagnostic
is recorded at `docs/notes/m12-t5c.md:9243`. Its theorem and the library build
still succeed. No test or diagnostic was suppressed or changed.

The intermediate `run_cmd` profiling harness compiled one helper for each
step and accumulated roughly 12 GB of container memory before completing
the large diagnostic. That instrumentation was replaced, with the same
inputs and 16,614 preparations, by a single `profiled` elaborator wrapping
the actual `achates_tv_*` commands. Its command invokes
`Lean.withHeartbeats (Elab.Command.elabCommand c)`; it never widens or resets
the heartbeat budget. The 200-method actual-command probe passes. The
intermediate log remains `selected-run-cmd.log`; its saved wrapper PID
4542 was stopped before the actual-command run. This corrects a probe
artifact, not a product capacity or option. The original harness remains
under `build/C2-T1n/selected-probe-run-cmd.py`.

The actual-command probes both finish, exit 0, with no error and every
planned preparation profiled. Commands:

```
python3 build/C2-T1n/selected-probe.py method200
python3 build/C2-T1n/selected-probe.py gen-javac-c0001
```

| Methods / root | Commands | Largest record command | Largest selected-row part | Method-field selected-row root | Final activation / reads |
| --- | ---: | ---: | ---: | ---: | ---: |
| 200 / `rv.Ctl#absI(I)I` | 2,238 | 396 | 3,778 | 3,616–3,778 (inline leaf) | 6 / 10 |
| 1,502 / `gen.G0035#pa(JI)I` | 16,614 | 5,591 | 6,269 | 147–148 (six named parts) | 6 / 10 |

Figures are heartbeats, the raw counter divided by 1,000. The larger
record cost is that record's own scan, not a document index. The fixed-point
and selected-index commands take 4 and 6 respectively in both packages.
This validates the new preparation stages and their actual writer links,
including a generated two-method call cycle. It is not the post-integration
public-theorem bound or the six units' complete `tv` acceptance.

Raw artifacts stay under `build/`. The large log and generated probe are
not committed; the wrapper/generator that made them is
`build/C2-T1n/selected-probe.py` (8,338 bytes, sha256
`39fcd6135d598822d15f053b2b0ec52d442ae2fbded7c9c68ad13fa296661924`).
The commands above produce:

- `source-probes/gen-javac-c0001/selected.log`: 1,094,546 bytes, sha256
  `a70c23cdd3385b25b63d0b75a15c415ec5b3a378e825f23b77d5a620e760c7b5`;
  its last lines certify subset roots, fixed point, activation and reads.
- `source-probes/gen-javac-c0001/pkg/SelectedProbe.lean`: 1,939,397 bytes,
  sha256 `f6da4faec3b422a0a5acd6fd31319fe3f78dcd05b321d8de4ed741f256e93d51`.

All foreground runs have ended. The next step remains the selected
word-scan merge and completed class-name search/fuel certificates, followed
by the production reader/signature/emitter migration. No fixture/set was
changed, no set was classified red, and no architectural stop was reached.

## Expected-word preparation, continued

2026-11-19, baseline `3c99af240`, S1, cores 12 to 15, 16 GB.
`HEAD..main` is empty; the first-parent C2-T1s check succeeds. This session
continues the preceding next step, with the same writer form and stops.

The merged scan must keep its names as a bounded tree, rather than evaluate
the append of every active member's names. A record command names its own
scan fields; a source command combines at most 256 named scans, ORs their
Boolean fields, and joins their ordered name lists by `List.flatten`.
An inductive, generic merge theorem proves the resulting scan without
unfolding a child name list. This preserves duplicates and source order.

Class queries similarly compose `List.any` results per bounded source node
(for superclass presence) and the existing first-match selection facts.
Class-weight and source-length facts supply the unchanged closure fuel.
Completed leaf/node searches must still prove stability for every sufficient
fuel; an exhausted calculation is never accepted as a completed search.
The final word command consumes activation, the selected scan, read
emptiness, the two completed searches and selection by name. It evaluates
only the selected method's boundary word constructor. Missing facts reject.

These are ordinary `_tv_data` definitions and auxiliary lemmas without
ranges, as in the preceding layers. Neither source traversal nor an earlier
preparer is a fallback of a final reader.

### Implemented word certificates and validation

The new modules are `PreparedWordScan`, `SourceAny`, `PreparedClassWords`,
`SourceUncons`, `PreparedWordSearch` and `PreparedWords`. Their explicit
commands cover record/member/part scan merging, per-node class weights,
per-name class facts, queue decomposition, one forward search step, one
backward completion step, the sufficient-fuel bridge, and final word assembly.
`achates_tv_words doc "id"` reads these facts and the existing prepared
activation/reads and first-match selection. It has no lazy preparer.
Missing/refused first matches get the unchanged empty word list without
requiring unrelated activation or class facts.

`SourceUncons` derives an empty queue from its compositional length. A
nonempty leaf names its bounded suffix; a join uses immediate child head or
empty facts and names a tail over at most 256 child lists. Search transitions
name a theorem universally quantified over the suffix's steps and result.
The reverse command consumes just that theorem and one completed suffix.
A final search must start with an empty seen list (proved from its named
length), and its completed step count must fit the unchanged semantic fuel.
There is no exhausted-fuel constructor and no recursive preparation fallback.

Pinned Lean sources inspected: `Lean/Meta/Reduce.lean:16–48` first takes weak
head form, then recursively visits explicit arguments; record computations
use it, while joins use generic composition proofs and literal counts.
`Lean/Meta/LitValues.lean:37–44` parses Nat literals without evaluating code.
Boolean results are inspected as constructors; no native evaluator justifies
an equation. `Lean/Meta/Tactic/AuxLemma.lean:43–70` checks safe proof terms
with `addDecl`. `Init/Data/List/Lemmas.lean:104–114` gives the length-to-empty
bridge, and `:1099–1114` the map-identity lemmas. The merge result constructor
supplies its function parameter explicitly: inference from a reduced scan
could otherwise select a constructor projection instead of the intended
identity function. The small command tests caught that mismatch.

`PreparedWordScanTests`, `PreparedWordSearchTests`, `PreparedWordsTests` and
`WordSourceTests` pass. They cover ordered duplicate names, Unicode, CHA,
a record with 257 names, selection/refusal, absent exact queries, empty-prefix
joins and links, empty joins without child head preparations, sealed children,
field cycles, duplicate seeds, missing names before hits, nonempty initial
seen, open queries, and independent document keys. The final word equation
checks narrow parameter indices, extracted constants and closed-world words
in the original order. Production readers and the emitter are not migrated
in this layer.

`bash scripts/lake.sh build AchatesProof` passes at 316 jobs
(`build/C2-T1n/words-library-build.log`); the final extra search guards pass in
`word-search-tests-final.log`. `bash scripts/lake.sh env lean
"$PWD/build/C2-T1n/WordsAudit.lean"` passes (`words-axioms.log`): the thirteen
new generic lemmas use only subsets of `propext` and `Quot.sound`, and the
numeric bound lemma uses no axioms. `make t0` passes (`words-t0.log`), every
step ok, wall 20.2 s, CPU/judged 46.0 s, factor 1.00, share 240 CPU s. No
cold-Gradle recovery, NativeTrace stop or out-of-task failure occurred.

Actual-command probes extend the previous selected-row schedule, preserve
the generated recursion-depth line, and use the same `Lean.withHeartbeats`
command wrapper. No count or option is reset or widened. Commands:

```
python3 build/C2-T1n/word-probe.py method200
python3 build/C2-T1n/word-probe.py gen-javac-c0001
```

| Methods / selected root | Commands / errors | Record scan max | Selected scan part max | Class weight max | Method selection part max | Empty queue | Search step / finish max | Final words |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| 200 / `rv.Ctl#absI(I)I` | 2,850 / 0 | 25 | 863 | 55 | 272 | 3 | 7 / 16 | 625 |
| 1,502 / `gen.G0035#pa(JI)I` | 21,154 / 0 | 41 | 1,148 | 421 | 37,124 | 3 | 7 / 15 | 354 |

Counts are heartbeats (raw ticks / 1,000). Each scan/selection/weight part
names at most the writer's 256 immediate entries; these two roots have empty
scan-name queues, and the small tests above separately exercise nonempty
searches. These are expected-word preparation probes, not migrated public
method theorems, all amended bound probes, or six-unit tv acceptance.

Raw artifacts remain under `build/`. The generator is `word-probe.py`,
2,860 bytes, sha256
`1a3fc348effdefe8a46dcee15b9e1dc52f118e6bfa69e49317962374a2a5836b`.
The generated-unit `source-probes/gen-javac-c0001/words.log` is 1,454,221
bytes, sha256
`8eb6315055acb21559fbe55e3e2ca3b6510e792ff0027868e8f4576d3eef2638`;
its final lines above certify both searches and the expected words.
`source-probes/gen-javac-c0001/pkg/WordProbe.lean` is 2,488,173 bytes,
sha256 `a11b3aa6dbf84e71587dd56097c06825ce42f44baa9bcb9a717e1b627e4d4991`.

Next: production scheduling and reader migration. In particular, the
single-root diagnostic enumerates inactive records; repeating that schedule
for every root would materialize a document-by-method table. Production
needs shared selection/exclusion summaries for inactive parts before the
emitter's complete schedule is installed. This is an automation design
refinement within the existing source form and paths, not an architectural
stop or permission request. Both signature paths, all other document and
component readers, bounded entry/helper lists, post-integration probes and
acceptance, prover, gate and review remain. No set has been run or classified
red, and no fixture, golden, promise, script, limit or writer form changed.
All foreground commands in this layer have ended.

## Sparse selected parts

Continuing from `24e5d9c12` on S1. The preceding actual-command diagnostic
was for one root; its enumeration of all records is not a production schedule.
`InactiveRows` now proves a whole source part empty for one active set from
already named live-id lookups. It composes one bounded active-source node at
a time. Its predicate ignores refused records but finds a later lifted record
with the same id; ordinary first-match method lookup is insufficient for this
purpose. The generic lemmas preserve all lifted duplicates in semantic scans.

`SourceRows.certify` checks and names a source-level equation supplied by
such a consequence, without evaluating a mapper or enumerating a source.
`achates_tv_inactive_rows` installs three checked empty rows from the absence
certificate. No raw or selected record facts are needed for an inactive part.

A part containing live ids is handled by `achates_tv_sparse_leaf`: at most
256 source records, each with an already named raw row and exact active-id
membership. Its head proofs stay inline inside one named part equation.
It retains no per-record selected-row cache entries. The record rows are
shared globally; the per-query storage consists of bounded part results,
inactive-part certificates and their joins. `achates_tv_sparse_inactive`
uses the empty consequence and merges its empty scan. `achates_tv_sparse_parent`
combines only immediate prepared children/links and their scan roots. These
are explicit preparers, never fallbacks of readers or public theorems.

`InactiveRowsTests` and `SparseSelectedRowsTests` pass. They check refused-only
parts, a refused record before a lifted duplicate, duplicate source records,
missing preparation and exact-key isolation, open input, forbidden shape
commands, retained name order, three exact rows compared with the existing
small per-record path, absence of per-record selected cache entries after a
sparse batch, and refusal of an attempted false source-row certificate.
`bash scripts/lake.sh build AchatesProof` passes at 320 jobs
(`sparse-library-build.log`). `SparseAudit.lean` checks eight generic lemmas;
only subsets of `propext`, `Classical.choice`, `Quot.sound` occur, and the link
lemma uses none (`sparse-axioms.log`). `make t0` passes (`sparse-t0.log`), all
steps ok: wall 16.5 s, CPU/judged 24.1 s, factor 1.00, share 240 CPU s.

The actual-writer diagnostic `build/C2-T1n/sparse-probe.py` keeps the same
root/closed active set as the earlier probes, shares raw rows/record scans,
prepares a live literal part in one command, and uses absence certificates
for other parts. It ends at the selected-index and scan certificates, not
at a method theorem or the complete expected-word schedule. Its corrected
commands are recorded below when the generated run finishes.

The initial generated probe had a multiline regular-expression error: its
declaration-name group crossed a newline and copied earlier IR definitions
into a source command. The retained `source-probes/gen-javac-c0001/sparse-source-parser.log`
starts `SparseProbe.lean:9:2: error: tv.source.type`, followed by parser and
redeclared-name errors. The generator now restricts that group to one line.
The 200-method probe had no named method parts and was unaffected. This was
a probe-generator correction, with no product, input-count or option change.

The corrected probes both exit 0:

```
python3 build/C2-T1n/sparse-probe.py method200
python3 build/C2-T1n/sparse-probe.py gen-javac-c0001
```

| Methods | Commands / errors | Live parts | Live leaf max | Live-id lookup max | Absence / inactive max | Parent / index |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 200 | 604 / 0 | 1 | 5,979 | — | — | — / 6 |
| 1,502 | 3,291 / 0 | 1 | 7,537 | 37,113 | 6 / 29 | 180 / 6 |

Heartbeats are raw ticks / 1,000. Raw-record maxima are 396/5,590 and raw
word-scan maxima 24/29, the same record-local work as before. The generated
probe has five inactive parts and one live literal part within the writer's
256-entry bound. These are sparse selected-row preparation probes, not
public-theorem or six-unit tv acceptance.

The final library build passes at 320 jobs (`sparse-library-final.log`),
including all previous/new row, activation, word and sparse tests. A final
cache guard makes source-level certification compare cached values by exact
expression, never by unfolding a potentially document-sized output tree.
The sparse leaf reuses each already prepared row directly; its repeat-command
test passes. Record-local certification retains its existing comparison.
This strengthens the new source-cache interface; no existing comparison is
loosened.

Raw evidence stays under `build/`. `sparse-probe.py` is 3,169 bytes, sha256
`e79ab361e3b394b8aa6b0df6322dc6b8fe3f42b7733bb7516fbddaa854e17149`.
The corrected generated log is 174,538 bytes, sha256
`47629f9d57071d627ecb2969a18cc6ca95a886991c3e079d01e1375f15aee5d6`;
its last lines show the inactive part, parent and selected-index facts.
The retained initial parser-error log is 1,776,662 bytes, sha256
`b9bbe2f9cde9dcfcd9386d210d142ff90ea46758df4a9e0503e46066bcf26c9a`.
The malformed generator pattern was `^def (.*?) : ...` with DOTALL; the
corrected name group is `[^\n]+`. No large log or generated probe is committed.

Next: migrate production metadata readers to the prepared queries and
write the emitter's complete explicit schedule, using inactive certificates
and bounded live-leaf batches. Both signature paths must read the prepared
word equation. Bounded entry/helper lists, document/component cache
migration, all post-integration probes and acceptance, prover, gate and review
remain. No fixture/golden or impact set was changed or made red in this
layer, no new writer form or other C2-T1m item 1(d) stop was found, and no
review or prover handoff is claimed.

For the sparse proofs, pinned `Init/Data/List/Find.lean:239–240` equates
`find? p records = none` with the failure of `p` on every member. Thus a
miss of the lifted-only predicate certifies every lifted duplicate absent;
a hit of a refused-first ordinary lookup would not. Pinned
`Init/Data/List/Lemmas.lean:2140–2142` equates an empty flatMap with an empty
row for every source member. These are the generic bridges used above.

The final current-code `make t0` also passes (`sparse-t0-final.log`), every
step ok, wall 18.2 s, CPU/judged 23.6 s, factor 1.00, share 240 CPU s. No
NativeTrace/cold-Gradle or out-of-task failure occurred. All foreground runs
have ended; the final commit runs the normal hook.

## Production metadata lists

2026-11-19, continuing from `242bb5457` on S1, cores 12 to 15,
16 GB. `git log --oneline HEAD..main` is empty; the required first-parent
`Merge C2-T1s` check succeeds. The next integration step is the emitter's
entry/helper lists, before the prepared readers and complete command schedule.

`Ir.entries` and `Ir.helpers` currently flatten a leading empty list followed
by one singleton row per accepted entry/callable helper. The leading empty
list counts as an entry in that outer literal: 255 rows fit, 256 rows require
parts. The new writer keeps the complete existing text through that bound,
including each singleton row's block. Above it, ordered children are grouped
in at most 256-entry parts; named parents repeat the same grouping until the
inline root fits. Internal names use disjoint `«#entriespartN»` and
`«#helperspartN»` families, outside JVM-derived identifiers and the IR writer's
existing kinds. Only these metadata definitions change in `Ir.lean` above
the bound; no fixture golden reaches it. A row's parameter/word lists remain
that row's own data. Each definition reads at most 256 rows or child names,
independent of the document's other methods. This is C2-T1r's existing form,
with no additional writer requirement or new kind of `Tv` declaration.

The corresponding source preparation must name each literal singleton and
the leading empty list before its leaf, then each leaf before its parent,
as `Source.prepare` requires. That scheduling/reader migration follows the
writer; adding a bounded list alone does not make the old table readers
bounded and is not claimed as the public-theorem acceptance.

Each leaf retains its own empty sentinel, so all rows (including the first
row of a later part) keep the exact original singleton block. Thus a leaf
holds at most 255 rows and its sentinel; parents hold at most 256 names.
Repeating an empty list changes no list value. The structural test checks
that every production row block is still present verbatim.

Pinned Lean `Init/Data/List/Basic.lean:666–672` gives `flatten_nil` and
`flatten_cons` by reflexivity, expressing flattening by append. These are the
empty-sentinel/value bridge and the same shape consumed by `Source.prepare`.
`frontend/cli/.../PackagePlan.java:220–254` compares non-IR module blocks
and delegates IR comparison; preserving each row block also avoids moving
that consumer's input format. No packer or check change is required here.

### Metadata writer validation

`./gradlew -q :frontend:emit:test --tests achates.emit.TvEmitterTest
:frontend:cli:installDist` exits 0 (`metadata-tests-final.log`): 23 tests,
0 failures. The independent graph parser checks every declaration, consumes
each part exactly once, reconstructs all rows in order (including repeated
complete rows), and checks row fields rather than ids alone. Cases include
0, 1, 255, 256, 257, 65,280, 65,281 and 65,537 rows, both name families,
escaped quotes/backslashes, Unicode, and actual entry/helper filtering at
0, 1, 255, 256 and 257 rows. The last test-data refinement to the boundary
and duplicate cases is covered by the final module/t0 runs below. The first
local test run found a row at the start of a second part lost its original
block prefix; retaining the sentinel per leaf fixes it. No expected output
or comparison was loosened.

The read-only fixture comparison regenerates just these two tables from
all corresponding IR golden documents and the current ownership result:
2,185 metadata sections compared, 0 changed, largest combined row count 56
(`metadata-bytes.log`). No golden is edited, including every `Ir.lean`.
The same harness writes metadata for the six existing seed-20261116 units;
it does not rerun or change the generator or select a different count.
The kernel checks the new table equal to the old flat layout by `rfl` in
each unit. The existing `achates_tv_source` command prepares every singleton,
leaf, named parent and root, bottom-up, without a source-form extension.
Each new metadata definition and source command is profiled under its own
default count by the same `Lean.withHeartbeats` wrapper used in prior layers;
it neither resets nor widens the budget. The unchanged emitted recursion
depth line is copied from each unit's `Tv.lean`. Results:

| Unit | Methods | Entry / helper rows | Commands | New definitions max | Source command max | `rfl` entries / helpers |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| javac/c0000 | 1,511 | 1,511 / 0 | 1,527 | 10,918 | 2,156 | 6,794 / — |
| javac/c0001 | 1,502 | 1,502 / 0 | 1,518 | 10,829 | 2,145 | 6,750 / — |
| ecj/c0000 | 1,511 | 1,511 / 0 | 1,527 | 10,918 | 2,156 | 6,794 / — |
| ecj/c0001 | 1,502 | 1,502 / 0 | 1,518 | 10,829 | 2,145 | 6,750 / — |
| kotlinc/c0000 | 1,561 | 1,486 / 75 | 1,580 | 10,926 | 2,160 | 6,679 / 10 |
| kotlinc/c0001 | 1,552 | 1,477 / 75 | 1,571 | 10,899 | 2,157 | 6,639 / 10 |

All six exit 0, with no Lean errors; counts are heartbeats (raw ticks / 1,000).
The flat reference and equality are diagnostic declarations, absent from the
product and excluded from the new-definition maximum. These are metadata
value/source checks, not the generated row's complete `tv` or the final bound
probes. The old production metadata readers still traverse their tables.

Reproduction from this worktree (raw harnesses/probes remain under `build/`):

```
javac -cp 'frontend/cli/build/install/achates/lib/*' -d build/C2-T1n/metadata-probes build/C2-T1n/MetadataProbe.java
java -Xmx2g -cp 'build/C2-T1n/metadata-probes:frontend/cli/build/install/achates/lib/*' achates.emit.MetadataProbe gen-javac-c0000 gen-javac-c0001 gen-ecj-c0000 gen-ecj-c0001 gen-kotlinc-c0000 gen-kotlinc-c0001
python3 build/C2-T1n/metadata-probe.py gen-javac-c0000 gen-javac-c0001 gen-ecj-c0000 gen-ecj-c0001 gen-kotlinc-c0000 gen-kotlinc-c0001
```

`MetadataProbe.java`: 2,992 bytes, sha256
`39636386a356681082f2f68dba7e73b8536d9f1820cdecce7da9eb9d3298d4d4`.
`metadata-probe.py`: 3,971 bytes, sha256
`b90727b67cccce4b88d63d52e5e0865a18e0bb65485b41362b605bfd7f5e7155`.
Each unit's `metadata-probes/<unit>/lean.log` is below 61 KB; the combined
summary is `metadata-probe-summary.log`. No raw evidence is added to git.

The exact plan's impact grep now selects 28 sets, the earlier 27 plus
`review/C2-T1s` (`metadata-impact-sets.txt`); 71 matching files. Its directory
diagnostics are retained in `metadata-impact-errors.txt`: the prescribed
nonrecursive glob includes directories. No selected set was run or classified
red in this checkpoint. Their shallow/deep runs remain before the task's
single final gate, after the remaining integration. No fixture, option,
limit, promise, script or IR writer changed; no architectural stop was found.

The full `./gradlew -q :frontend:emit:test` also exits 0
(`metadata-module-tests.log`), 167 tests in 28 reports, 0 failures/errors/skips, including the final
boundary/duplicate test inputs and existing generated-package executions. The final
current-code `TvEmitterTest` report has 23 tests, 0 failures/errors.

The initial `make t0` ended at its wall limit in the Gradle step, with no
test failure reported (`metadata-t0.log`, 28,089 bytes). Table: Gradle
`OVER LIMIT`, wall 174.4 s (remaining limit 174.4 s); tier wall 180.3 s,
CPU 302.3 s, factor 1.69, judged 178.8/240 CPU s, host load 1.72. The
sampled test process was making progress (first the mutation runner's
self-test, then CLI helper compilation). This is the brief's cold-Gradle
recovery case. The unchanged command read from `scripts/gate.sh:831,936`
is run in the foreground, with its output in `metadata-gradle-recovery.log`:

```
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

The required next check is `make t0`, then the normal hook; no hook or tier
limit is bypassed.

The exact recovery command exits 0 (`metadata-gradle-recovery.log`);
no test failure, NativeTrace stop or outside-task failure occurred in it.

The first post-recovery `make t0` passes Gradle (0.7 s), all fixture
compilation/listing and the golden checks: 2,193 IR documents, 2,193
manifests and 15,642 Lean modules equal, 0 failures. Its smoke diff selects
8,621 of 20,607 methods in 15 units under the unchanged `--affected` command.
It then reaches the wall limit while native model builds are progressing
(`metadata-t0-final.log`): diff `OVER LIMIT`, wall 153.8 s against its
remaining 153.7 s, CPU 394.4 s; tier wall 180.2 s, CPU 456.1 s, factor 1.70,
judged 268.1/240 CPU s, end host load 9.42. No test failure/value mismatch
was reported. As the t0 rule requires, wait for the one-minute host load to
fall, then rerun the same tier. Completed model builds remain in its normal
cache; no input/state or hook is changed to reduce the scope.

The next unchanged `make t0` also reaches the smoke diff's wall limit while
compiling further models on the busy host (`metadata-t0-warm.log`). Gradle
is memoized and all golden checks pass; diff wall 166.1 s (remaining limit
166.1 s), CPU 623.5 s; tier wall 180.1 s, CPU 652.4 s, factor 1.69, judged
384.7/240 CPU s, end load 10.17. Native builds are visibly progressing;
no test failure or value mismatch is reported. Keep this occurrence and its
table; wait for a low one-minute load and run the unchanged t0 again, as its
rule requires. The selected 8,621 methods / 15 units and all limits stay the
same, and no model, result, fixture or state file is removed or moved.

After the one-minute load fell to 3.23 (from 4.27, then a 10-second wait),
the unchanged `make t0` passes (`metadata-t0-ready.log`): every step ok,
wall 54.0 s, CPU 127.4 s, factor 1.68, judged 75.6/240 CPU s. Its smoke
diff keeps the same 8,621-method / 15-unit selection: all pass,
431,369 rows, 0 mismatches, 0 errors (6,873 methods memoized); golden checks remain
2,193 IR documents, 2,193 manifests and 15,642 Lean modules equal. No input,
result, state, fixture, timeout or budget was changed for these retries.
The final commit still uses its normal hook.

Next: the production document/component readers (including metadata point
queries), both signature paths and the complete explicit emitter schedule.
The bounded entry/helper writer is complete; the old readers still walk
their tables. Public-theorem bound probes, six-unit complete `tv`, fixture
`tv`/check/patch/set acceptance, prover, the single final gate and review
remain outstanding. This is a ` (resume)` checkpoint, not a prover or
review handoff. All foreground commands have ended before committing.

## Prepared readers and metadata point queries

2026-11-19, continuing from `7c734f139`, lane S1, cores 12 to 15,
16 GB. `HEAD..main` is empty and the first-parent `Merge C2-T1s`
check succeeds. This integrates readers with the existing independent
preparers; the emitter's complete schedule is still outstanding.

For a document whose method/class source field has been registered by
`achates_tv_source`, `MethodLookup` and `ClassFacts` read the exact
`SourceSelect` query. They return its value and named proof; comparing an
expected record checks only that selected record. A missing query refuses
with `tv.select.unprepared`, before consulting a legacy index or equation
cache. Duplicate ids retain first-match semantics, including a refused
method before a lifted duplicate. Class-count queries use the source's
compositional length certificate. This does not yet migrate the other
class columns, candidate filters or class-cycle analysis.

`ReadIndex.equation` and `ReadsNil.proof?` use `PreparedReads` for a
registered method source. Emptiness comes from the prepared Boolean;
neither reader reduces the named read-list tree. Missing preparation
refuses with `tv.reads.unprepared`. `ClassFacts` treats `Sem.expectedWords`
as metadata, so its simplifier replaces that query before an enclosing
Boolean/comparison can reduce it. Registered documents require the exact
`ExpectedWords` certificate, including when an old class-evaluator cache
has an equation for the same query. Method-id projection/literalization
is record-local. The scalar signature path now uses the same
`EntryGraph.signatureEquation` as the reference signature path. All
parameter, written-position, word-kind and shape checks remain in the
original `sigOkMethod`; only the expected-word calculation is replaced.

`ReferenceScalarCall.MethodTable.prepared` holds the document expression,
not an enumeration. The reference walk and its recursive proof interfaces
pass this reader through and select each actual callee with the prepared
method lookup. No production lifted-method table is constructed on that
path. The schedule must prepare absent selections for actual external/JDK
call ids too: their dispatch now asks the point reader instead of testing
membership in a prebuilt lifted-method map. The older readers remain available for unscheduled handwritten
documents and the generated packages until the emitter migration. That
compatibility path is not the task's bounded production acceptance.

### Metadata preparation and source connectivity

The row parser moves into `PreparedMetadata`, with two explicit commands
per node in addition to its existing source preparation:

```
achates_tv_metadata_visit Ir.doc "entries" <node>
achates_tv_metadata Ir.doc "entries" <node>
```

The helper form uses `"helpers"`. Source preparation remains bottom-up.
Visits are top-down, starting at the actual namespace's `entries` and
optional `helpers` declarations. Each visit checks only its source node
and marks its immediate children reachable; unrelated lists cannot
install surplus hints. A nonempty child is claimed once across both
roots. Reusing it in one parent or across different ancestors is refused;
repeating an empty sentinel is allowed. This enforces the writer's tree
without traversing descendants or merging their maps in a parent.

Metadata preparation is then bottom-up. A leaf parses at most the source
bound (256) of rows, with the same tuple/literal checks as the previous
parser. It checks duplicate ids both locally and against already parsed
rows before installing any of the leaf's rows. This retains rejection of
duplicates anywhere in either table, including between entries and
helpers. A parent/link requires only its immediate children's completion
markers. Completion of both actual roots is required by every reader.
Each point read is keyed by the complete document, entry declaration,
optional-helper presence and id. Adding a helper declaration invalidates
old completion and row keys. No whole-table parsing, copying or union
occurs in the reader or parent. These remain untrusted proof hints;
the signature and independent body walks check the metadata they use.

`ReferenceCall` uses these point queries for registered documents, even
if it is handed a legacy entries cache. Its helper reader still rejects
a public entry row and retains the existing missing-helper diagnostic.
The new commands add no declarations themselves. Named source and word
proofs retain the existing auxiliary-lemma and `_tv_data` forms. No new
writer representation, declaration kind, script, option, limit, promise
or public theorem statement is needed; no C2-T1m item 1(d) stop occurs.

Pinned Lean v4.34.1 APIs inspected for this integration:

- `Lean/Meta/AppBuilder.lean:29–36`: `mkExpectedPropHint` wraps a named
  proof with the requested proposition; it is not a newly proved lemma.
  The lookup-reader test checks reuse of the underlying source proof.
- The same file, `110–125`: `mkEqTrans` composes equality endpoints
  (and omits a reflexive input). Source-length and id links must still
  carry the original query through their checked equations.
- `Lean/Environment.lean:1509–1525`: a regular environment extension
  starts from its initializer across imports. The new metadata maps use
  the existing synchronous `ClosedMetadata.register` replay interface;
  preparing one package or importing a test module does not prepare
  another package's rows. Helpers' later presence is part of the key.
- The scalar signature proof must be built in its goal's `withContext`:
  its named method-selection hypothesis is a local free variable.

### Reader validation and remaining boundary

`PreparedReaderTests` exercises named method/class lookup, refused and
duplicate ids, Unicode, conflicting expected records, exact-key isolation,
stale legacy caches, class counts, prepared empty and nonempty reads,
callee point reads, missing word preparation, and helper-row selection.
It proves complete scalar and reference `Sem.tv` examples with prepared
word/read facts, and refuses the corresponding missing-word plants.
`PreparedMetadataTests` checks incomplete roots, out-of-order preparation,
unrelated surplus rows, aliases, local and cross-table duplicates,
repeated children/shared grandchildren, empty sentinels, optional helpers
declared later, malformed kinds and open inputs. These are small library
tests; no large acceptance document is added to the library build.

The exact plan impact grep still selects 28 sets and 71 files
(`readers-impact-files.txt`, `readers-impact-sets.txt`). Its directory
diagnostics are retained in `readers-impact-errors.txt`; the specified
nonrecursive glob includes directories and exits 2. No selected set has
been run or classified red in this checkpoint. Their shallow/deep runs
remain before the single final gate, after production integration.

Next: prepare and migrate the remaining class/superclass/node/field/tag,
static-constant, value/layout and decoding facts, and the shared call-cycle
metadata. Finish `TvEmitter`'s explicit schedule, including source nodes,
metadata visits/completions, exact selections, sparse selected parts and
word searches before the first helper/theorem. Then rerun all bound probes,
all six complete generated units, fixture/check/patch/set acceptance and
the allowed `Tv.lean` golden updates; the prover's own session, final
lane-T gate and review remain after that. This checkpoint does not claim
whole-document/component integration, real-size acceptance or a review
handoff.

Validation commands for this layer (foreground, raw output under
`build/C2-T1n/`):

```
bash scripts/lake.sh build AchatesProof.Tv.PreparedMetadataTests
bash scripts/lake.sh build AchatesProof.Tv.PreparedReaderTests AchatesProof.Tv.HelperCommandTests
bash scripts/lake.sh env lean "$PWD/lean/AchatesProof/Tv/PreparedReaderTests.lean"
bash scripts/lake.sh build AchatesProof
make t0
```

The focused commands pass (`metadata-reader-tests.log`, `readers-tests.log`,
`readers-final-audit.log`). Both complete prepared-path examples,
`PreparedReaderTests.scalar_tv` and `PreparedReaderTests.Reference.array_tv`,
depend only on `propext`, `Classical.choice` and `Quot.sound`.
The initial full library build found one diagnostic regression:
`Tests.lean:262` expects exactly `signature metadata mismatch`, while the
new scalar path's catch had appended its internal error. The implementation
restores the original diagnostic; the test and its exact comparison are
unchanged. The failed run remains in `readers-library-build-initial.log`.

Final current-code `make t0` passes (`readers-t0.log`): every step ok,
wall 17.3 s, CPU/judged 40.4 s, factor 1.00, share 240 CPU s, unchanged
180 s wall limit. The affected fixture/golden selection is empty for this
proof-only change; it is not the final all-fixture `tv` acceptance. The
commit still uses its normal hook. No gate or review request is made at
this intermediate integration boundary.

The full current-code library rerun exits 0: `Build completed successfully
(323 jobs)` in `readers-library-build.log`, including the final named
prepared-reader examples and the unchanged exact diagnostic test. The
passing combined module prints Lean `Do.suggestInvariant` informational
`index out of bounds` backtraces at the unchanged generic
`array_store_both` (`Tests.lean:4519`); Lake marks the module built and the
run has no `error:` diagnostic. The raw initial/final library, reader,
metadata and t0 logs are each below 1 MB and remain under `build/`; none is
added to git. All foreground validation commands have ended.

## Bounded class predicates and superclass presence: design

Resumed from `a490fd967`; main has no missing commits, and its first-parent
`Merge C2-T1s` is present. The next migration replaces whole-class
`List.all`/`List.filter` reductions with explicit source-node preparations.
Each leaf reads at most the existing 256 source records and checks each
predicate equation; each parent consumes only its immediate named child
results. Filtered values retain the same bounded tree, not one flattened
literal. Readers require the exact source and predicate facts before looking
at legacy caches. This preserves order, duplicate records and both Boolean
outcomes. No consumer walks the source to manufacture a missing fact.

Superclass absence uses the existing `SourceAny` tree for
`PreparedClassWords.superPredicate name`; plain-class and mutable-owner
checks consume its Boolean and named equation. Candidate emptiness uses
the same bounded predicate mechanism, including its negative outcome;
layout/no-value shortcuts no longer reduce the document's class list.
Tree-node selection is a prepared filter over that same class source.

Ancestry is prepared separately; field queries consume the reached
class/chain values. Remaining class-cycle, tag/decoding, static/layout preparations and
the production emitter schedule are separate remaining integration work;
this step does not claim the full bounded production path or acceptance.

### Implemented class-source interfaces

`SourcePredicate` carries both ordered `filter` and Boolean `all` equations.
A leaf calls its row reader for at most 256 records. A link requires the
child fact; a join requires at most 256 immediate child facts and applies
the generic `Results` theorems. Filtered children are named lists; a parent
is a named `List.flatten` over those names. The result is registered as a
source node too. No join reduces the descendants to a literal or asks a
row reader to compute a missing child. Both Boolean outcomes and duplicate
records are preserved. These are `_tv_data` definitions and the existing
range-free auxiliary-lemma form only.

`achates_tv_class_predicate <source> <predicate>` currently admits exactly
`ClassFacts.notValueCandidate` and `ClassFacts.nodePredicate <doc> <name>`.
It checks the source's class element type and refuses other predicate forms
with `tv.class.predicate.kind`. This prevents the public command from
turning an arbitrary document computation into a supposed record-local
check. Node predicates require a registered document and exact prepared
ancestry facts. Generic `SourcePredicate.prepare` is the library interface
for later staged predicate families, with an explicit bounded row reader.

An additional necessary migration appeared during implementation: the old
class-chain evaluator runs `doc.classes.length + 1` steps on a cycle.
Using that evaluator inside a bounded node leaf would make one record's
work grow with unrelated classes. `PreparedClassChain` instead proves a
completed execution (`forall fuel >= steps`) from one record and one named
superclass completion. `achates_tv_class_chain <doc> "<name>"` prepares
root, missing-class and predecessor cases, in dependency order. It consumes
the exact first-match selection, source length and predecessor fact; it
never recursively prepares the superclass or runs the document's fuel.
The final bridge checks its step bound against the named class count.
A cons result names only the current record and the named predecessor list.
Cyclic ancestry needs a separate negative invariant preparation: it is
currently refused as `tv.class.chain.unprepared`, never inferred from fuel
exhaustion. That preparation is remaining integration work, not a narrowing
of the task's final coverage.

`ClassFacts` reads these class-chain, predicate, tree-node and superclass
presence facts before its legacy caches. `treeNodes` consumes a prepared
filter and retains its source tree. `plainClass` and mutable-owner
superclass absence consume `SourceAny` facts for
`PreparedClassWords.superPredicate`; no superclass column is made for a
registered document. Direct enumeration of a registered `doc.classes` is
refused with `tv.class.index.unprepared`. The candidate shortcut consumes
the prepared `all` result. `ValueGraph`'s required layout and no-value
readers propagate a missing preparation; neither a cached old result nor
a failed shortcut enables the old raw-reduction fallback. Ordinary
unscheduled handwritten documents retain their compatibility path.

### Inspected semantics and Lean APIs

The unchanged `AchatesExec/Sem/State.lean:136–147` defines `classChain`:
Object/Record terminate before lookup, and every other step uses the first
`findClass` result. The completion lemmas preserve that order, propagate
missing ancestry as `none`, and establish the exact original query from
its prepared length. No executable semantics changed.

Pinned Lean v4.34.1 source inspected:

- `Init/Data/List/Lemmas.lean:1267–1269,1999–2001,3278`: filter is ordered,
  distributes over flatten, and complementing `any` gives `all` of the
  complement. The new parent lemmas compose these laws from named children.
- `Lean/Expr.lean:730–751`: `mkNatLit` is a frontend `OfNat.ofNat` term;
  `mkRawNatLit` is the kernel numeral constructor. The prepared class-length
  reader now returns the latter, as its legacy branch already did. This
  fixes `nonliteral class count` when preparing node ancestries.
- `Lean/Elab/Do/Basic.lean:823–850,888–904`: nested actions are lifted from
  ordinary term syntax. A document-field read must be inside a separate
  guarded `if`, not nested in the right operand of `&&`. The first full
  library build exposed my guard-order error in the existing
  `DocumentFactsTests` ordinary-list cases; the reader was fixed, and the
  existing tests and comparisons were left unchanged. That failed run is
  retained as `build/C2-T1n/class-library-build-initial.log`.
- `Lean/Environment.lean:1509–1525`: regular extension state does not
  propagate across imports. The new facts use the existing synchronous
  `ClosedMetadata.register` replay interface and exact closed query keys.

`ClassSourceTests` covers bottom-up ordering, missing child and root facts,
stale legacy superclass/node/layout caches, duplicate nodes, exact document
keys, Unicode names, missing ancestry, both JVM root names, incomplete
cycles, open inputs, rejected predicate kinds/types, and a false candidate
shortcut that cannot fall back to reducing the document. Its seven named
theorems' audits use only `propext`, `Classical.choice` and `Quot.sound`.
The inputs are small library tests, not the large acceptance probes.

The exact impact grep still selects 28 sets / 71 files
(`class-impact-files.txt`, `class-impact-sets.txt` under `build/C2-T1n`).
The nonrecursive glob's directory diagnostics are retained in
`class-impact-errors.txt`. No selected set has run or been classified red
in this checkpoint. They remain before the final gate after the emitter's
complete production schedule. No fixture or golden changed.

### Class-source validation and remaining boundary

Foreground commands, raw output under `build/C2-T1n/`:

```
bash scripts/lake.sh build AchatesProof.Tv.ClassSourceTests
bash scripts/lake.sh env lean "$PWD/lean/AchatesProof/Tv/ClassSourceTests.lean"
bash scripts/lake.sh build AchatesProof
make t0
```

The focused build passes (`class-source-tests.log`), and the final direct
source check passes with all seven standard-only audits
(`class-source-audit.log`), including the added inherited-field example.
`make t0` passes (`class-t0.log`): every step ok, wall 19.4 s,
CPU/judged 45.3 s, factor 1.00, share 240 CPU s, unchanged 180 s limit.
Its affected fixture/golden selection is empty for this proof-only change;
it is not the task's final all-fixture acceptance. The full library's
large tactic module was still running beside that short tier; both were
kept attached, and no session ended with a command running. The commit
still uses its normal hook.

Next: bounded negative ancestry/class-cycle and tag facts, full
value/layout/decoding and static coverage facts, shared call-cycle
preparations, then the emitter's complete explicit schedule (including
filtered-source predicate stages). All bound/real-size/fixture/check/patch/
set acceptance, allowed `Tv.lean` golden changes, the prover's separate
session, the final lane-T gate and review remain. No C2-T1m item 1(d)
stop, another writer form or new kind of declaration is needed. This is
an implementation checkpoint, with the final subject ending ` (resume)`.

### Next-step derivation sketch (not implemented)

The next negative-ancestry stage can avoid fuel entirely. For a named list
`bad : List String`, give each member a checked non-root guard, exact
first-match class selection, and a named membership proof for its
superclass in `bad`. A generic fuel induction then proves `go fuel name =
none` for every member and every fuel, hence `Complete doc name 0 none`.
The per-member witness and the closure proof over a source node must be
separate commands: a leaf combines only its bounded member witnesses,
a parent only its immediate closure facts, and the final member command
uses the closure root and its named membership. Constructing or checking
one component-sized literal inside any of those commands is not allowed.
Proof-side source handles can name their bounded lists through the existing
`_tv_data` form; this needs no new IR writer representation.

The existing `ClassFacts.BadWitness`, `ClosedBad`, `class_bad_at`
(`ClassFacts.lean`, their named definitions) already give the analogous
class-typing argument. The legacy `cycleFalse?` still discovers the route,
names the whole `bad` list and builds its closure in one call; those are
the pieces to stage. Its membership keys are `Bool × String`, whereas
`SourceContains` explicitly accepts only `String`. Do not send the pair
keys to that reader or reduce whole-set membership with `mkDecideProof`;
add a bounded typed membership interface or an equivalent two-mode
construction with proved membership links.

Static read coverage can be staged as an `any` over the constant source
for each actual field key, then an `all` over the prepared read source.
`StaticFacts.coverage` currently reduces that entire nested query. The
final `constantsCoverReads_index` bridge can remain unchanged once its
coverage premise is named. `SourceSelect.predicate` currently supports
method and class ids only; do not assume it already selects constants.

The full library rerun exits 0: `Build completed successfully (326 jobs)`
in `class-library-build.log`. It retains the same four caught
index-out-of-bounds informational traces from `Tv/Tests.lean` as the prior
`readers-library-build.log` (already recorded above); no test failure or new
trace is reported. The final focused module rebuild also exits 0 (92 jobs,
`class-source-final-build.log`), with the inherited-field example included
and all seven named audits still standard-only. All validation processes
finished before the checkpoint commit.

## Negative ancestry resumption: staged closure design

Resumed from `41517db17` on lane S1, 16 GB. `HEAD..main` is empty
and main's required first-parent `Merge C2-T1s` is present. The next
stage implements the preceding sketch for ancestry first. A witness command
reads one exact selected class, checks its non-root guard, and consumes a
named membership equation for its superclass in a named bad-name source.
A closure command reads one bounded source node: at most 256 named
witnesses in a leaf, or at most 256 immediate named closure proofs in a
join. A negative-result command consumes the closure root and one named
membership equation. A generic fuel induction proves `Complete ... 0 none`
for every fuel; no command runs the document's ancestry fuel or discovers
a cycle. The result enters the same exact class-chain cache as positive
completions, so the existing reader and predecessor command can use it.
Every emitted declaration remains an existing `_tv_data` definition or a
range-free auxiliary lemma. The emitter must later schedule bad-name trees,
membership paths, row witnesses, closure nodes and result commands explicitly.
Class-type cycles with pair keys, tags, layouts/static/decoding facts and the
shared call-cycle schedule remain subsequent integration, not acceptance
narrowing.

### Ancestor-name mapping for bounded tag preparation

The next supporting interface is `achates_tv_class_names <doc> "<name>"`.
A successful chain's character-name list is built from one selected class
and its already named predecessor mapping, with roots mapping to the empty
list. The result is a registered source tree (a singleton and the named
predecessor, joined), not a reduction of `chain.map` over the ancestors.
Incomplete chains are refused by this mapping command; the tag-table stage
can propagate their exact negative chain facts separately. This stage also
keeps each declaration to a record and fixed named dependencies.

### Implemented negative ancestry and tag-row stages

`achates_tv_class_bad_member <doc> <bad> "<name>"` checks one
non-root first-match class and consumes its superclass's exact
`SourceContains` equation in `bad`. It neither discovers an ancestry route
nor evaluates membership over the bad-name list. A witness may describe
an edge from outside `bad`; membership of that source is a separate
requirement for the final result.

`achates_tv_class_bad_closed <doc> <bad> <source>` combines the
prepared member witnesses of one bounded leaf, one prepared link, or the
immediate prepared closures of a bounded join. Its `ClosedBad` theorem
quantifies over the source's actual members, preserving duplicates.
`achates_tv_class_chain_bad <doc> <bad> "<name>"` requires the exact
root closure and a true named membership equation. The library's single
fuel induction gives `Complete doc name 0 none` and publishes the normal
class-chain fact. Existing positive/predecessor preparation consumes it
without any special cycle traversal. Both JVM roots are excluded before
lookup; roots in a purported bad set cannot acquire witnesses.

`PreparedClassNames` implements the mapping stage described above. A root
names a registered empty source. Another successful chain names a
singleton for its selected record and joins that with its already named
predecessor's names. Its map proof unfolds at most the current chain link;
it never evaluates the ancestor map. Both roots, Unicode, duplicate names
and exact document keys have small tests.

`achates_tv_tags <doc> <source>` prepares `ClassFacts.tagRows` on one
class source node. A leaf consumes named completed chains and, for positive
rows, named ancestor maps. It encodes only the current record's name and
mark. A join combines its immediate children's optional tag equations.
Successful results are registered bounded source trees; a negative child
produces an exact `none` equation without flattening positive child rows.
The generic `tag_rows_append`, `tag_rows_flatten` and `join_tags_some`
lemmas prove these compositions once in the library. `completeTagColumn?`
requires the registered document's exact tag root before consulting any
legacy cache, including cached `none`. The old path remains for ordinary
unscheduled handwritten documents.

The implementation uses only the task's allowed proof-library and note
paths. No emitter line, golden, fixture, semantic definition, writer,
check, promise, option, limit or script changed. There is no new writer
form and no C2-T1m item 1(d) stop. The remaining tag predicates must also be
staged: producing a tag table alone does not complete a production tag
check. Negative **class-typing** dependencies (`ClassFacts.cycleFalse?`,
with its mode/name keys) remain distinct from the negative **ancestry**
completion implemented here.

### Inspected reference and validation of this stage

Read in the pinned Lean v4.34.1 source, in addition to the executable
`Sem.classChain` definition inspected above:

- `Init/Data/List/Lemmas.lean:523–524,1956–1975`: true string
  containment implies actual membership, and flatten membership distributes
  to a child. The generic negative-closure proof uses these laws; it never
  treats a native comparison as its membership proof.
- `Init/Data/List/Basic.lean:477–478,618–619`: map and append expose one
  list constructor. The ancestor map and tag append lemmas rely on those
  exact constructor equations.
- `Init/Data/Option/Basic.lean:125–126`: `bind` on `none` stops before
  invoking its continuation. Negative tag joins therefore need no
  reduction of any successful child's row list.
- `Lean/Util/Heartbeats.lean:26–31`: `withHeartbeats` only observes the
  allocation counter, with 1,000 internal units per user heartbeat. The
  diagnostic below does not reset or enlarge the command's default count.
- `ClosedMetadata`'s documented import boundary was rechecked: its
  nonpersistent state starts empty in another module. A test that consumes
  another module's prepared caches would be invalid. The cycle/tag tests
  prepare their inputs within their own module.

Small `NegativeClassChainTests` and `PreparedTagTests` exercise missing
member/child/root facts, exact keys, aliases, duplicate first-match class
selection, both ancestry roots, all-fuel failure, predecessors of cycles,
missing ancestry, open inputs, type mismatches, false membership, escaping
edges, successful tag order and marks, and negative tag joins. Their nine
named theorem audits use only `propext`, `Classical.choice` and `Quot.sound`.
The earlier `ClassSourceTests` passes unchanged. Initial compile attempts
found syntax/implicit-constructor mistakes in the new code and tests;
those were fixed without changing any existing test, expected value or
comparison. Logs for the initial failures remain under `build/C2-T1n/`.

Foreground commands (raw evidence under `build/C2-T1n/`):

```
bash scripts/lake.sh build AchatesProof.Tv.PreparedTagTests AchatesProof.Tv.NegativeClassChainTests AchatesProof.Tv.ClassSourceTests
bash scripts/lake.sh build AchatesProof.Tv.PreparedTagTests
bash scripts/lake.sh env lean "$PWD/build/C2-T1n/NegativeBounds.lean"
bash scripts/lake.sh build AchatesProof
make t0
```

The focused builds pass (`prepared-tags-tests.log`, 96 jobs;
`prepared-tags-final-tests.log`, 63 jobs, including the additional
cached-negative/root/type cases). `negative-bounds.log` passes at the
default count. It exercises **only this stage**, on duplicate self-cyclic
class/name records split into leaves of at most 256 and named joins. It is
not the task's full bound acceptance or the specified value/candidate shapes.
The first diagnostic used a plain string instead of interpolation in its
log statement; that log statement was corrected and the probe rerun.

| Records | Largest leaf closure | Closure root | Negative result | Largest leaf tag rows | Tag root / field link |
|---:|---:|---:|---:|---:|---:|
| 200 | 944 | 2 | 13 | 948 | 2 / 2 |
| 230 | 1,209 | 2 | 13 | 1,206 | 2 / 2 |
| 270 | 1,465 | 5 | 13 | 1,452 | 9 / 2 |
| 470 | 1,469 | 5 | 13 | 1,454 | 8 / 2 |

Counts are user heartbeats, not time budgets. The first witness costs 83,
then 13 in each namespace. The 270/470 first leaves each hold 256 records;
their count stays effectively constant. Leaf work varies with its own
records, while the join and final result consume named facts.

`make t0` passes (`negative-tags-t0.log`): every step ok, wall 19.4 s,
CPU/judged 44.6 s, factor 1.00, share 240 CPU s, unchanged 180 s limit.
Its affected fixture selection is empty for this proof-only checkpoint.
The full proof-library build completed successfully; its result is
recorded below. The commit uses the normal hook.

The exact impact grep remains 71 files / 28 sets, with only the glob's
directory diagnostics (`negative-tags-impact-{files,sets,errors}.txt`).
No selected set has been run or classified red in this checkpoint. All
impact runs, the emitter schedule and allowed Tv-only golden changes, the
six-unit generated acceptance, all fixture/check/patch/bound acceptance,
the prover's separate session, lane-T gate and review remain outstanding.

### Next integration boundary

Next: stage negative **class-typing** dependencies and tag predicates, then
full value/layout/decoding and static coverage facts and shared call-cycle
preparations. `ClassFacts.cycleFalse?` still discovers a route over the
whole class index and materializes a pair-key bad set. Its replacement
needs explicit edge/member/closure stages, never `mkDecideProof` on
whole-component membership. Two separately named string sources for true
and false modes can use `SourceContains` with a proved mode-selection
bridge; this avoids pretending that the existing string-only reader
accepts pair keys. Field edges name one field position in one selected
record. Sealed-variant edges must consume prepared variant metadata and
named membership. No builder may edit the reviewer's sets.

For tags, `PreparedClassNames` registers each singleton and predecessor
join as sources of `List Char`. A staged `SourceAny` predicate comparing
one ancestor's characters with the target can consume those nodes without
walking an ancestry list. The row/table predicates must use shared exact
expression keys; independently naming an equal target encoding in each
consumer creates different cache keys. The new tag test explicitly refuses
a registered table's unprepared `all` query, even with a constant-true
predicate. The remaining emitter work must schedule these preparations
and give proof-side component-name parts handles backed by `_tv_data`
definitions, not add ranged declarations to `Tv.lean`.

### Positive table boundary probe

`bash scripts/lake.sh env lean "$PWD/build/C2-T1n/PositiveBounds.lean"`
also exits 0. It uses duplicate successful `Leaf` records, each with
Object as superclass, at the same prescribed 200, 230, 270 and 470 sizes
and the same bound of 256. This checks the positive tag-row path's default
count, rather than relying only on the cheaper negative path.

| Records | Ancestor-name member | Largest tag leaf | Tag root | Document field link |
|---:|---:|---:|---:|---:|
| 200 | 62 | 17,292 | 2 | 2 |
| 230 | 62 | 20,132 | 2 | 2 |
| 270 | 62 | 22,648 | 24 | 2 |
| 470 | 62 | 22,652 | 24 | 2 |

The last two first leaves each contain 256 records. Root name maps use
5–7 heartbeats. Each positive tag join composes named child rows and maps;
no command traverses a whole table or ancestor list. These are stage-only
probes, not a substitute for the real class shapes, method probes or
six generated packages still required by the task.

The final `make t0`, after the added registered-tag predicate guard, also
passes (`negative-tags-final-t0.log`): every step ok, wall 17.3 s,
CPU/judged 40.4 s, factor 1.00, share 240 CPU s. The normal hook still
decides the checkpoint commit.

### Full library result and retained evidence

`bash scripts/lake.sh build AchatesProof` exits 0, ending
`Build completed successfully (329 jobs).` The unchanged large
`AchatesProof.Tv.Tests` completes (1173 s) and retains the same four caught
index-out-of-bounds informational traces at `Tests.lean:4519` as the
previous checkpoints. There is no failed declaration or new trace. The
latest focused tag module also passes with the additional predicate guard;
all nine new named audits remain standard-only. Every validation process
finished before the checkpoint commit.

Raw evidence stays under `build/C2-T1n/`, outside git. Commands are above;
the diagnostic sources `NegativeBounds.lean` and `PositiveBounds.lean` are
retained beside the logs, generated with the described fixed part form
and prescribed sizes. No log here exceeds 1 MB.

| Log | Bytes | SHA-256 |
|---|---:|---|
| negative-bounds.log | 680 | `319d8a3f9ffa21de227f41ae8c24f0c11f4af009eb1914e8c136102fde7d25d3` |
| positive-bounds.log | 503 | `613a13591804b97aae6f7046264e42068676597f642a8edc4ed059101e7cd5f2` |
| prepared-tags-final-tests.log | 879 | `a5b6c1cb8f72e1a264375be1d4e4d615603411d72604d177904dd3a61781a808` |
| negative-tags-library-build.log | 95,865 | `3a026f31ba1deb0035482b4b99ac42f6ffe6aee7423623f82a338be2c85ccbab` |
| negative-tags-final-t0.log | 2,559 | `6986694ad06e84c1579d35ae4276615c6958c69a9e1727848d7b0cf25a7d7697` |

This checkpoint ends ` (resume)`: class-typing cycles and tag predicates
are the next implementation step. The full production schedule and all
task acceptance beyond this layer remain as listed above and in STATUS.
No prover or review handoff is claimed.


## Class-typing resumption: mode-indexed negative closures

2026-11-19, resumed from `9d63c1caa`, lane S1, cores 12 to 15,
16 GB. `HEAD..main` remains empty and the required first-parent
`Merge C2-T1s` check succeeds. The amended task, C2-T1s form, binding
rules and decisions C2-T1m item 1 and C2-T1r items 1 to 3 were read again.

Before code: use two explicitly registered string-source trees, for the
true and false modes of `Sem.classTypeAt`. A necessary edge changes mode
only as justified by its checked dependency proof. Membership reads the
named `SourceContains` equation of the target mode's tree; the mode bridge
is proved once, not decided over a materialized list of pairs. A closure
command combines one bounded leaf's named edge witnesses or its immediate
named child closures. A result command consumes the two root closures and
one named membership equation, deriving false for every fuel by a generic
library induction. It does not evaluate the document's class count.

The field-edge command names one field position in one first-match class,
checks that record alone, and supplies the existing `field_dependency`
lemma. Variant dependencies must consume explicit prepared tree/variant
metadata and named membership, not discover a route or decide membership
in a whole variant list. The generic negative layer accepts a checked
necessary-dependency proof; dedicated variant metadata stages remain part
of the integration boundary until their prerequisites exist.

Registered documents must read class-typing results before legacy caches.
An unprepared class-typing query is refused rather than invoking the old
component search or recursively consuming document fuel. This intermediate
stage therefore also requires subsequent positive class-typing preparation;
it does not claim completed production integration. The old handwritten,
unscheduled document path remains available. Every new generated proof is
a range-free auxiliary lemma; no emitted declaration kind, semantics,
writer form, check, promise, option or limit changes.


### Tag predicate schedule before implementation

Tag consumers need canonical expression keys: a shared character-key helper
fully reduces only one target name, returning its character literal without
allocating a fresh `_tv_data` alias on every use. The row checker fully
reduces only the row's own name for variant membership. Both therefore use
identical `SourceAny` keys for an equal target, including Unicode. Target
length is the named record's own data, never document-wide data.

`achates_tv_tag_ancestors` consumes one already prepared ancestor-name
mapping. It checks its current singleton (or the empty root) and combines
the already prepared predecessor's membership result. It never opens the
predecessor. `achates_tv_tag_exact` and `achates_tv_tag_node` each consume
one prepared tag-source node; a leaf checks its bounded rows through named
ancestry and variant-membership facts, while joins require named child
predicate facts. A missing fact rejects even when Boolean short circuiting
could make a particular result easy.

String-to-character variant maps use `SourceRows` with a singleton mapper:
record commands encode one name, and source commands combine bounded
leaves/immediate children. The companion membership command for a leaf
checks its already named singleton rows and combines their results; for a
join it consumes only immediate named children. `TotalReader.tagCheck?`
uses the same predicate constructors and character keys, and registered
documents require the exact mapped-name fact instead of reducing `map`
over their full variant list. No new source writer form is required.


### Implemented class-typing and tag predicate stages

`PreparedClassType` provides mode-indexed necessary dependencies, witnesses,
bounded closure joins and a single generic all-fuel induction.
`achates_tv_class_type_field` checks one positioned field of one selected
first-match record, using `ClassFacts.field_dependency`.
`achates_tv_class_type_closed` reads one bounded name-source node.
`achates_tv_class_type_bad` reads the two complete mode closures and one
named membership equation. A negative result is keyed by the full document,
mode and name. `ClassFacts.equation` consults that result before any legacy
cache and keeps the caller's fuel symbolic. Literal zero is handled without
preparation; other missing registered class-typing results are refused with
`tv.class.type.unprepared`. Positive completion stages remain required.

The generic member API accepts only an exact kernel-checked necessary
edge, consumes the target mode's named `SourceContains` equation and
refuses an edge leaving that tree. The small test's sealed Root/Child
component exercises a genuine true-to-false mode change followed by a
field edge. Its checked small metadata premises stand for the dedicated
variant stages still to be implemented, not a production source traversal.
No command discovers a class-typing route or creates a whole pair-key list.

`PreparedTags` adds the exact/node predicate constructors, one-name rows,
bounded name maps, per-node mapped membership and per-class ancestor
membership. The latter checks only the current singleton, then combines
its named predecessor. The predicate callback opens exactly the generated
`TagRow` constructor without `whnf` on a parents projection, which would
open its list tree. A row then reads named ancestor/variant membership;
its only local reductions concern its own name, mark and final Booleans.
Parents combine immediate named predicate facts. Both positive and
negative results check their scheduled dependencies; short circuiting
cannot hide a missing membership fact.

`TotalReader.tagCheck?` uses the same constructors and character helper on
registered documents. Its name map is a named exact map fact, rather than
a reduction of the full variant list. The existing unscheduled path and
the exact/node semantic bridge theorems retain their original behavior.

The first tag test exposed a key distinction within equal character values:
fully reducing a character list can retain different proof fields inside
`Char`. The helper now reifies one name through `Char.toNat` into `toExpr`
character literals, as the existing class-name reader does. It does not
reify an ancestor or variant list. The original name equation is still
kernel-checked, so native reification chooses the key, never proves it.
Unicode passes on both the preparation and semantic-consumer paths.

Pinned Lean v4.34.1 source inspected for this stage:
`Init/Data/List/Lemmas.lean:523–524` (`contains_iff_mem`),
1956–1977 (flatten membership), 3057 (`contains_eq_any_beq`);
`Lean/Expr.lean:730–750,968–970` (wrapped versus raw Nat literals);
`Lean/Meta/LitValues.lean:73–85` (literal character/string representation);
and `Lean/Meta/Tactic/AuxLemma.lean` (ordinary auxiliary declarations and
local caches). The executable `Sem/Words.lean:61–88` was inspected again:
field edges keep mode, while the sealed whole-tree dependency is in false
mode. No semantics or promise interpretation is changed.

### Validation and bounded-stage probes

Foreground validation commands, raw evidence under `build/C2-T1n/`:

```
bash scripts/lake.sh build AchatesProof.Tv.PreparedClassTypeTests AchatesProof.Tv.ClassSourceTests AchatesProof.Tv.NegativeClassChainTests AchatesProof.Tv.PreparedTagTests
bash scripts/lake.sh build AchatesProof.Tv.PreparedTagPredicateTests
bash scripts/lake.sh env lean "$PWD/build/C2-T1n/TypeTagBounds.lean"
bash scripts/lake.sh build AchatesProof
make t0
```

The focused tests pass. The five new class-typing and four new tag audits
use only `propext`, `Classical.choice` and `Quot.sound`. Cases include
symbolic fuel, both modes, a mixed-mode cycle, duplicates and first-match
shadowing, exact document/set aliases, cached pre-registration positive and
negative class results, missing children/members, empty closures, a wrong
mode dependency, Unicode, both predicate results and the existing
`Sem.Tv.exact_tags_column`/`node_tags_column` consumers. The unchanged
class-source, ancestry and tag-row modules pass alongside them.

`TypeTagBounds.lean` exits 0 at the prescribed 200, 230, 270 and 470
sizes under the unchanged default count. Lists are bounded at 256 with
the writer's ordered leaf/flatten form. The class-typing probe has repeated
Loop records and repeated true-mode names, a self-field edge and an empty
false-mode source. The tag probe has repeated Leaf records and variant
names; its leaf maps, contains and exact/node checks consume the prepared
source nodes. `withHeartbeats` only observes each command's count.

| Records | Type edge | First type-closure leaf | Negative result | Symbolic-fuel reader | Ancestor member | First name-map leaf | First mapped-membership leaf | First exact-tag leaf | First node-tag leaf |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 200 | 181 | 987 | 9 | 7 | 119 | 1,034 | 794 | 11,073 | 6,482 |
| 230 | 134 | 1,268 | 8 | 6 | 118 | 1,221 | 831 | 13,326 | 8,002 |
| 270 | 136 | 1,523 | 11 | 6 | 118 | 1,391 | 932 | 15,405 | 9,413 |
| 470 | 136 | 1,524 | 11 | 6 | 118 | 1,322 | 926 | 15,435 | 9,420 |

At 270 and 470 the first leaves contain the same 256 records. Class-typing
closure joins cost 6, tag joins 112–114, the mapped-name joins 26 and their
membership joins 91; the tag document-field predicate costs 83. These are
stage-only measurements, not the task's full shapes, method probes, six
units or whole-fixture acceptance, which remain required.

`make t0` passes (`class-type-tag-t0.log`): all rows ok, wall 23.0 s,
CPU/judged 64.8 s, factor 1.00, share 240 CPU s, unchanged 180 s limit.
Its affected fixture/golden selection is empty. No real Gradle failure or
MutationNativeTraceTest stop occurred. The normal hook still decides the
commit. No gate or review request is made at this intermediate boundary.


### Next integration boundary

Start with completed tree/variant metadata and positive class typing.
`Sem.treeRoot` uses a chain's `getLast?`; reducing the named full chain
there would reintroduce ancestor work. A last-class stage can instead
combine the current selected class and its predecessor's named last fact
(the empty-root chain has no last; another cons retains a nonempty
predecessor's last). Its root equation checks only that last class's
superclass. Missing/cyclic chains use the exact existing negative chain
fact. Do not put `getLast?` on the full chain in the next command.

`Sem.variants.go` needs a completion interface with a step bound, as chain
preparation has, composed over the selected record's own child list and
named completed child results. Each returned list must remain a registered
bounded source tree. Negative sealed cycles need explicit necessary-edge
and closure stages, not recursive route discovery. The dedicated sealed
class-typing edge command can then consume these exact tree/variant
results plus named child membership and use the generic mode-indexed
member API implemented here. The mixed-mode unit test is its semantic
bridge test, not a substitute for these production preparations.

Positive class typing needs completed child typing facts and the existing
named plain/variant/tag predicates. Its step bound must come from named
length/weight arithmetic, never by reducing the document's length in a
consumer. Follow that with value/layout/decoding/static coverage and the
shared call-cycle schedule; finish the emitter's explicit preparation
order and handles. The full shapes/bounds, six real units, all fixtures,
patches, sets, goldens, prover, lane-T gate and independent review remain
required. No new writer form or C2-T1m item 1(d) stop is present.


### Full library result

`bash scripts/lake.sh build AchatesProof` exits 0, ending
`Build completed successfully (333 jobs).` The unchanged large
`AchatesProof.Tv.Tests` retains the same four previously recorded caught
informational index-out-of-bounds traces at `Tests.lean:4519`; there is no
failed declaration or new trace. The new named audits are standard-only.
The validation checker self-test is allowed to finish before the commit.


### Checker result and final checkpoint (2026-11-20 UTC)

`bash scripts/tv-check.sh --self-test` exits 0. Its decisive lines are
`tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)`
and `tv-check self-test: ok (22 plants and 22 honest forms)`.
The wrapper accepts its freshly emitted honest package and preserves the
expected `statement.term` and `kernel` refusals. Those plant refusals are
passing self-test expectations, not package-validation regressions.

Tooling observation: this checker command also builds the large library
`Tests` module. Starting it before the library command ended duplicated that
module's build. Both commands finished, with no source changes while they
ran. The final **sequential** `bash scripts/lake.sh build AchatesProof`
exits 0 (`Build completed successfully (333 jobs).`), confirming the
completed output graph. Serialize these Lake commands in future sessions.
No process was stopped and no limit or option was changed.

All validation processes finished before the normal-hook commit. No review
request or prover handoff is made: positive class typing and tree/variant
metadata are next, followed by the full integration/acceptance list above
and in STATUS. The final subject ends ` (resume)`; the scope is not narrowed.

Raw evidence remains outside git under `build/C2-T1n/`; no selected log
exceeds 1 MB. The probe source and generation method are described above.

| Log | Bytes | SHA-256 |
|---|---:|---|
| class-type-tests-final.log | 981 | `addd32d16381bc4a392b836df30489ab42a800b00c2c01d4d04f332b43575c83` |
| tag-predicate-tests-repair.log | 913 | `31b8fd6d7af8ca2f0bec80ad89d532515ba39e898e9da475a45929fd5ecab9d1` |
| type-tag-bounds.log | 2,055 | `54033a62a7f8b4017c09f38eddb8ecfbd5472ea7c7aa5b006ed4c28b354a9714` |
| class-type-tag-library.log | 97,567 | `a69b27d9326184359731569d5efb1b36821e82c32e4470a2cee0440d0f0b3232` |
| class-type-tag-check-self-test.log | 384,167 | `bfaf5980af95570edd5347ce87b641b70e4128dd927b73b8bad9a3b07fe227b1` |
| class-type-tag-t0.log | 2,559 | `393b2eee10eceb8158920c3d4edc03c5146c123941cb3f42152a36170efebf56` |
| class-type-tag-sequential-build.log | 95,072 | `5ade0d177c7b2be9b3a63cfcc6e2bdfe84081b16c662e0fe5ad82a4f0ad726e7` |


## Tree/variant resumption: completion design before code

2026-11-20, resumed from `2e07c459f`, lane S1, cores 12 to 15,
16 GB. `HEAD..main` is empty; the required first-parent `Merge C2-T1s`
check succeeds. The amended task and C2-T1s form, binding rules and
decisions C2-T1m item 1 and C2-T1r items 1 to 3 were read again.

Tree roots consume a named class-chain completion and a named last-class
fact. A last-class command examines the current selected record and its
predecessor fact, using the generic `List.getLast?_cons` equation; it never
evaluates `getLast?` on a named full chain. Missing and cyclic chains
consume the exact prepared negative fact. The tree-root command then checks
only the last class's superclass. Every result is an auxiliary lemma,
with closed data named through the existing `_tv_data` form.

Variant completions state a result for every fuel above a named step
bound. A command reads one first-match record and that record's immediate
permitted list, consuming already completed child facts. It constructs a
bounded tree of named child result lists, preserving depth-first order and
duplicates. Its step bound uses the maximum of the named child bounds plus
one; the document-fuel bridge uses `Source`'s checked length certificate.
Neither the command nor the reader expands a descendant list. Negative
cycles must have explicit edge/closure preparations rather than recursive
route discovery. Registered readers consult prepared results before old
caches and refuse missing preparations.

Inspected definitions: unchanged `Sem/State.lean` class-chain fuel and
`Sem/Words.lean` variants/treeRoot/classTypeAt, ownership sections 3 and
3.1, IR section 2.6.1, and the pinned Lean source
`Init/Data/List/Lemmas.lean` (`getLast?_cons`, whose result uses the tail's
`getLast?.getD`) and `Init/Data/List/Monadic.lean` (`mapM`). The root is
exactly the last class below Object, not Record. Variants are the ordered
flattening of completed immediate children, including repeated names.
No executable semantics, writer form, comparison, declaration kind,
promise, option or limit changes are planned.

Positive typing design, before its first code commit: a completion carries
a stable Boolean result and an explicit dependency depth. A bounded field
fold combines named child completions at their maximum depth; a class adds
one step. Scalar/array checks remain record-local. A named superclass-
presence predicate gives plain eligibility; inherited eligibility has a
separate per-ancestor/per-target preparation, consuming named variant
membership and the predecessor's Boolean. It never runs `all` on the full
chain. A nonsealed class command consumes these exact eligibility facts,
not an old cached composite expression. Bad syntax, absent classes and
proved denied eligibility have zero-depth false completions.

Fuel readers accept literal fuel, the document's exact class-count-plus-one
expression with the prepared length equation, or arbitrary symbolic fuel
for a zero-depth completion. Other symbolic bounds are refused, rather
than normalized in search of a bound. This is an automation restriction,
not a change of `classTypeAt` or the check. The pinned `Lean/Expr.lean`
`nat?` only recognizes `OfNat.ofNat` numerals; raw literals are recognized
separately. `Sem.className` checks ASCII binary-name syntax; it is not a
platform-class exclusion.

Sealed typing design: bounded `PreparedTypeList` nodes fold completed
class-typing members, keeping each mode separate and each join dependent
only on immediate named children. A tree completion consumes one selected
class, its named root and both variant results, the prepared tree filter,
a record-local node-field `all` predicate, and the two relevant typed-list
roots. The own-variant value check is unnecessary in owned mode, as the
unchanged Boolean guard states. Missing roots/variants give exact
zero-depth negative completions. Every other bound is the maximum child
depth plus one, never a traversal of document fuel.

Inspection also identified the generic node-filter row as an ancestry scan:
its `(classChain ...).getD [].any` could reopen a named cons chain. The
replacement has a separate per-ancestor/per-target `contains` fact,
consuming one local name comparison and its named predecessor. A registered
`nodePredicate` reads this before old caches. The class-source unit test now
requires that additional preparation and checks its missing-fact refusal;
its semantic assertions are unchanged. The eligibility check's empty-chain
case also consumes its named chain equation, rather than reducing the
original query. No verdict fixture, writer form or executable changed.

### Implemented tree and typing stage contracts

The source contract remains C2-T1s's ordered literal/flatten tree, bound 256.
Generated data uses `_tv_data`; generated proofs are range-free auxiliary
lemmas. The added commands have these record-read boundaries:

| Command | Work it may read |
|---|---|
| `achates_tv_class_last` | One chain completion, the current selected class and its predecessor's last fact; no chain spine traversal |
| `achates_tv_tree_root` | One chain equation and last fact, and the last class's own superclass |
| `achates_tv_variants_children` | One bounded source leaf's named class completions, or immediate named child-source completions |
| `achates_tv_variants` | One first-match class, its local leaf test or exact child-source completion, and the named document length |
| `achates_tv_variants_bad_member` | One selected sealed record and two named membership equations (permitted children and bad-name source) |
| `achates_tv_variants_bad_closed` | One bounded source node's witnesses or immediate named child closures |
| `achates_tv_variants_bad` | One closure root and named member, plus the named document length; the induction is generic |
| `achates_tv_variant_parent` | One ancestor record, its named predecessor check, and named variants/membership when its local guard permits it |
| `achates_tv_variant_class` | One record, one prepared chain's first cell, and its named parent check; missing/empty chains use named equations |
| `achates_tv_class_node_member` | One selected ancestor record's name and its named predecessor membership |
| `achates_tv_class_type_plain` | One selected class and its own fields, named eligibility and completed class-field dependencies; no other class is opened |
| `achates_tv_class_type_list` | One bounded name-source leaf's completed typing facts, or immediate named child completions |
| `achates_tv_class_type_tree` | A fixed number of prepared roots: selected class, root/variant equations, tree filter/field predicate and variant typing completions |
| `achates_tv_class_type_variant` | One selected sealed record, its root and variant results, and named variant/target-mode membership |

Variant outputs stay registered bounded sources. Joining two successful
outputs uses the generic `append_some` theorem: reflexivity against
`flatten [left, right]` would risk traversing `right` to remove its appended
empty list. No successful join relies on that reduction. Each literal,
source join and source-node proof fold stays within the fixed bound; a record's fields
and permitted entries remain its own data, as the task permits.

Registered `ClassFacts` readers consult these exact preparations before
legacy caches. `classTypeAt` keeps its caller's fuel expression; a named
length equation proves its document bound. Positive/stable completions
carry explicit depths. Zero-depth negatives accept symbolic fuel, while
an unknown positive symbolic bound refuses as `tv.class.fuel.unprepared`.
These readers do not evaluate closure rounds, ancestor `getLast?`/`any`/`all`,
a whole variant list or the class-count list to discover a result. Other
legacy metadata readers still need migration, as the next boundary records.

Small tests cover missing prerequisites and exact keys, both class-typing
modes, first-match shadowing, depth-first order/duplicates/Unicode, owned
and immutable fields, missing ancestors/variants, Record versus Object
roots, a sealed cycle, and a mixed-mode sealed/field cycle. The latter now
uses the production metadata and dedicated variant-edge commands instead
of the earlier test's handwritten small metadata equations. The existing
class-source test adds the required node-membership preparations and a
missing-member guard; none of its semantic assertions is weakened.

### Validation and stage-bound diagnostics

Focused build (all exit 0), after the final guards and empty-chain case:

```
bash scripts/lake.sh build AchatesProof.Tv.PreparedPositiveTypeTests AchatesProof.Tv.PreparedTreeTests AchatesProof.Tv.PreparedTreeTypeTests AchatesProof.Tv.PreparedClassTypeTests AchatesProof.Tv.ClassSourceTests AchatesProof.Tv.PreparedTagPredicateTests
```

`tree-typing-focused-final.log` ends `Build completed successfully (128 jobs).`
The 33 new named audits (14 tree/variants, 15 positive typing, four negative
sealed/mixed-mode cases) use only standard axioms. No `sorryAx` or new
trace appears in these focused builds. All commands ran in the foreground.

The diagnostics use `withHeartbeats` only to observe allocation counts,
divided by 1,000 as in the earlier probes. The source bound is 256 and the
heartbeat count stays the default 200,000. The diagnostic's recursion
setting is the generated file's existing `maxRecDepth 16384`, not a new
production setting.

The initial `TreeBounds.lean` omitted that existing recursion setting. Its
chain stages completed at all four sizes, but `SourceAny`'s 256-record
leaf in the subsequent positive-typing setup reached the toolchain's
smaller default recursion depth at 270/470. The dependent unprepared
errors are consequences of that diagnostic setup failure. No heartbeat
failure occurred. A prior version also had a syntax error in only the
fuel-reader diagnostic. Neither failed whole command is counted as a
passing full probe. The generator is corrected; the independent affected
variant/positive stages were rerun at all four sizes:

```
python3 build/C2-T1n/tree-bounds.py --variants-only
bash scripts/lake.sh env lean "$PWD/build/C2-T1n/VariantsBounds.lean"
```

That command exits 0 (`variant-positive-bounds.log`). The full generator
without `--variants-only` also writes the ancestor-chain stages. Each
chain has the prescribed number of distinct records and reaches Object;
the last-class and node-membership commands are measured at its deepest
member. The variant/type-list cases use repeated Leaf names and class
records in the writer's bounded literal/flatten form.

| Records | Deepest last-class | Deepest ancestor membership | Tree root | Node-filter row reader | First variant-child leaf | Variant root | Variant fuel reader | Plain positive type | Positive fuel reader | First typed-name leaf |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 200 | 5 | 72 | 270 | 52 | 3,956 | 11 | 12 | 494 | 13 | 1,202 |
| 230 | 5 | 72 | 270 | 51 | 4,761 | 11 | 12 | 445 | 12 | 1,502 |
| 270 | 5 | 75 | 270 | 53 | 5,421 | 11 | 12 | 445 | 12 | 1,786 |
| 470 | 5 | 75 | 270 | 53 | 5,422 | 11 | 12 | 445 | 12 | 1,786 |

At 270/470 the first leaves each name 256 entries. Their variant root
joins use 42 heartbeats and typed-name joins 11; below the bound the
alias-root commands use six and three. The tree-root reader uses one or
two heartbeats. These are stage diagnostics, not the full original
method/value/candidate/cycle shapes, actual writer packages, six generated
units, whole fixture/check/patch/set acceptance or a production schedule.
All those remain required. No acceptance size or coverage is narrowed.

The pinned `Lean/Meta/Reduce.lean` was also inspected: `reduce` calls
`whnf` before visiting the remaining expression's arguments. The new local
field computations select a scalar/array or false-guard branch before
normalizing it; class-typed live branches consume a named child completion.
They never pass a live document-wide class computation to that normalizer.

### Next integration boundary after tree/positive typing

Value/layout/decoding/static coverage and shared call-cycle preparation
are still required before emitter integration. Concrete next readers
inspected in this session:

- `ValueGraph.noValuesEquation`/`layout?` already route registered classes
  to the guarded checks. Beyond the existing all-non-candidate shortcut,
  `ValueLayout.lean`'s guarded checks need exact bounded source predicates:
  no-value classes, field-closed class targets and the layout row. The
  field-closed guard includes a class-source `all` of subclass/value facts;
  do not place that nested document traversal inside a leaf row reader.
- `ClassFacts.subclass_selected` uses named ancestry when complete, but
  its `any` must use the staged membership. A missing/cyclic full chain
  falls back semantically to `Sem.subclassPrefix`, which can succeed
  before the missing ancestor/cycle: it needs its own completed prefix
  interface, not an assumption that a negative full chain means `none`.
  `fieldsOf` likewise still needs a per-ancestor result-list fold.
- `StaticFacts.coverage` still kernel-reduces the nested whole read-list /
  constant-list premise of `constantsCoverReads_index`. Prepare per-key
  `SourceAny` facts over constant parts, then a bounded all over the
  prepared read source; consume that named premise in the existing bridge.

Finish the shared decoding/class columns and call-cycle preparations, then
the emitter's full explicit schedule (component-name/source handles,
source nodes, metadata visits/completions, exact selections, sparse parts,
activation, word searches and these new class stages). The next full
probes and acceptance remain exactly the amended task. No new writer form
or C2-T1m item 1(d) stop has been found; no prover/review/Done handoff is
claimed by this checkpoint.

`make t0` exits 0 (`tree-typing-t0.log`): every row ok, wall 20.3 s,
CPU/judged 49.4 s, factor 1.00, share 240 CPU s, unchanged 180 s limit.
No Gradle test failure or `MutationNativeTraceTest` stop occurred. The
normal hook still decides the commit.

The amended task's exact impact grep again selects 28 sets / 71 files
(`tree-impact-files.txt`, `tree-impact-sets.txt`). Its `tools/*` glob also
supplies 40 directory operands to grep, reported as `Is a directory` in
`tree-impact-grep-errors.log` (for example `C1-S5-f1/tools/base` and
`tools/old`); these are selection diagnostics, not executed set verdicts.
No impacted set has been run or classified red in this checkpoint. No
fixture, golden, promise, option, limit, script, check, executable semantics
or IR writer changed.

### Full library result for this checkpoint

`bash scripts/lake.sh build AchatesProof` exits 0, ending
`Build completed successfully (345 jobs).` The existing large
`AchatesProof.Tv.Tests` completes and retains the same four previously
recorded caught informational `index out of bounds` traces at
`Tests.lean:4519`. There is no failed declaration or new trace. The checker
self-test follows this completed build sequentially, so it does not start
a duplicate build of that test module.

### Checker result and committed checkpoint

`bash scripts/tv-check.sh --self-test` exits 0. Its decisive lines are
`tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)`
and `tv-check self-test: ok (22 plants and 22 honest forms)`. The wrapper
also exits 0; its planted declaration/runner refusals are passing expected
self-test cases. The checker reused the completed 345-job library graph;
no duplicate large test build ran.

All validation processes finished before the normal-hook commit. The
subject ends ` (resume)` and STATUS names the concrete next step above.
No prover or review handoff is requested, and no production/full-size
acceptance is claimed. Raw evidence remains under `build/C2-T1n/`, outside
git; the generator's construction and commands are recorded above.

| Evidence | Bytes | SHA-256 |
|---|---:|---|
| tree-typing-focused-final.log | 9,055 | `8d040410fc9aca97689dfb726dcd5cdbf5688ae075a204eec05d8570b0489542` |
| tree-type-bounds.log | 3,431 | `1f4c8c5a9fc04b772e5b1545778c091de7cbcd24a4c0a9ac9cd8ce8a4095807f` |
| variant-positive-bounds.log | 1,230 | `5493284b63c395ab806ff6cf76b98a78403dbfdc57ed391066cce1ed1ec97254` |
| tree-typing-library-build.log | 103,266 | `56265f5f7fdb4c443c6038b7bb0c583cb458d76f47510aed4777befe01779a07` |
| tree-typing-check-self-test.log | 406,934 | `ef39c57e93ebbd02de84c543dad07ca56063c1c06678abd821319532f3316204` |
| tree-typing-t0.log | 2,559 | `6015e591b2a81bbfdf2e01c455ef0f61687217af003c1cfd0befa5240fa862c5` |
| tree-bounds.py | 4,482 | `5390d3b24b5c598a19620d156f1f6b42888eb0e3e259517069f38b4d3e985cec` |

## Subclass-prefix and inherited-field resumption: design before code

2026-11-20, resumed from `8c94b0775`, lane S1, cores 12 to 15,
16 GB. `HEAD..main` is empty and the required first-parent
`Merge C2-T1s` grep succeeds. The amended task, binding rules, C2-T1s
form and decisions C2-T1m item 1 and C2-T1r items 1 to 3 were read again.

`Sem.subclass` has two distinct branches. A successful complete chain
uses the named per-target ancestor membership. An incomplete chain uses
`Sem.subclassPrefix`, whose equality test precedes the root and missing
checks: reaching the target can succeed before a missing ancestor or a
cycle. A prefix completion states the exact Option Bool result for all
fuel above its depth. One command consumes one selected record and one
completed parent; equal names, roots and absent records terminate locally.
A negative cycle consumes the existing closed bad-chain certificate and
prepared membership/nonmembership facts for the start/target. Induction
on fuel establishes unknown for every fuel; no component is traversed.
The public subclass completion consumes the expected class selection, the
completed actual chain and either its named membership or prefix fact.
Registered readers must require these facts before old caches.

Inherited fields are a second fold over a completed chain. One command
consumes one selected class and the named parent's field result. It maps
only the current record's fields, names that record-local output with
`Source.namedRecordList`, and joins that source with the already named
parent source. The result preserves declaring-class keys, order and
duplicates; failed chains produce none. It never expands the full ancestor
list or inherited field list. Every added object is an existing permitted
`_tv_data` definition or range-free auxiliary lemma. The guarded value and
layout predicates will consume these sources and explicit per-target
class-source folds; a leaf must never rediscover those folds. No writer,
semantics, check, promise, script, option, comparison or limit changes.

### Implemented subclass, fields and value/layout interfaces

- `PreparedSubclass.lean`: `achates_tv_subclass_prefix doc actual target`
  prepares one stable prefix completion. Equal names, roots and missing
  records terminate locally; every other step consumes the named parent.
  `achates_tv_subclass_prefix_bad doc bad actual target` consumes the
  existing `PreparedClassChain.ClosedBad` certificate and the named
  membership/nonmembership. Its generic fuel induction proves unknown
  for every fuel when that closed source excludes the target.
  `achates_tv_subclass doc actual target` consumes the expected record
  selection and the exact chain/membership or prefix completion. Complete
  chains retain their ordinary membership rule, including the exclusion
  of Object/Record roots even if such a record is present.
- `PreparedFields.lean`: `achates_tv_class_fields doc name` consumes the
  completed chain. A successful non-root step maps this record's fields
  only and joins their named source with the already prepared parent's
  source. It preserves declaring-class keys, field order and duplicates.
  Missing/cyclic chains publish none; Object/Record roots publish empty.
  No ancestor list or inherited field spine is reduced.
- `ValueLayout.lean` adds named row functions without changing the existing
  guards or their definitions. The explicit schedule uses
  `achates_tv_class_predicate source (Sem.Tv.noValueRow doc)`,
  `... (Sem.Tv.fieldTargetRow doc target)` and
  `... (Sem.Tv.layoutRow doc)` bottom-up over class-source nodes. A target
  row reads one named subclass result and, if needed, one completed value
  classifier. The nested target scan is prepared before any field reads it.
- `PreparedValueLayout.lean`: `achates_tv_value_fields doc name` prepares
  the closed-field predicate for this class's own fields and combines it
  with the named inherited predicate. Its private recursive helper visits
  only the source produced from this one record's fields; it never visits
  the inherited source. A missing parent predicate refuses before any row
  preparation. The class-source layout rows then consume the exact named
  field-list all, rather than reducing inherited fields.
- `ClassFacts.equation` routes registered subclass, prefix, fields, target
  closure and top-level value/layout queries before legacy caches. Per-class
  value and row queries also bypass old composite results. The old proved
  all-noncandidate shortcut is retained; if it does not apply, the exact
  new root predicate is required. `SourcePredicate.find?` only performs an
  exact closed-key lookup. No fact is proved by native execution.

The added command declarations retain the decision's permitted kinds:
`Source.namedRecordList` creates only `_tv_data` definitions, and equations
use `DocumentFacts.proof`/`equation`'s range-free auxiliary lemmas. The writer
representation remains C2-T1s's bounded list/flatten form; nothing new is
asked of it.

### Inspected semantics and Lean APIs for this stage

Read `Sem/State.lean:136-172` and `:201-204`: `subclassPrefix` checks equality
before root/lookup, `subclass` first requires the expected class, and only
an incomplete chain uses the prefix; fields always require a complete
chain. Read `Sem/Words.lean:89-91` and the unchanged value guards in
`ValueLayout.lean`: a value class has a successful true-mode classifier and
is unsealed; reference-field closure excludes interfaces and quantifies
over dynamic subclasses. An absent target's closure check is vacuously
true in this definition, so the new bridge preserves that result; other
type premises determine whether such an input is admissible.

Pinned Lean v4.34.1 source inspected:
`Init/Data/List/Basic.lean:687-690` (`flatMap_nil`, `flatMap_cons`),
`Init/Data/List/Lemmas.lean:522-524` (`contains_iff_mem`, requiring
`LawfulBEq`), and `Lean/Util/Recognizers.lean:94-102` (`Expr.listLit?`).
The recognizer returns the element type and a list of expressions, and
accepts only the literal cons/nil spine. Here it is used after reduction
of one record's own fields, never on an inherited or document source.
The closed-cycle prefix proof uses lawful String membership to exclude
equality at every step. The public reader reuses `PreparedClassFuel.bound`
for literals, the exact document-count expression or a zero-depth symbolic
completion; it never normalizes a document fuel expression.

### Focused validation and next integration boundary

The production-command tests in `PreparedSubclassTests.lean` cover first-match
shadowing, Unicode names, inherited field order/duplicates and declaring-class
keys, missing chains/parent folds, complete chains, known incomplete prefixes,
missing expected classes, Object/Record roots, a cycle excluding the target
and a cycle reaching it, zero fuel, arbitrary symbolic fuel on a zero-depth
completion, and refusal of a missing/insufficient positive bound. Legacy
whole-query caches are warmed before registration and cannot satisfy the
new registered subclass/fields queries. `ClassSourceTests` adds its explicit
field schedule rather than retaining an implicit inherited-list reduction.

`PreparedValueLayoutTests.lean` covers duplicate class-source records, immutable
scalar/reference fields, a mutable array class, positive and negative layout
bridges, missing root/target/parent preparations, stale whole-query and
per-class caches, an interface target and an absent target. Every named audit
uses only the standard `propext`, `Classical.choice`, `Quot.sound` axioms or
none. No verdict fixture was edited, and these deliberately malformed/small
metadata documents require no Java verdict fixture.

Next: full decoding/class columns and static read/constant coverage, then
shared call-cycle preparation. `StaticFacts.coverage` still reduces the nested
whole raw-read/constant premise. `ReadIndex.equation` already returns the prepared
read result, whose nonempty value is a named `eraseDups` of a source tree. Its
coverage bridge must consume a bounded all over the raw read tree, composed
from per-key `SourceAny` facts over constant-source parts; prove the all
property through duplicate removal, never enumerate the erased result.
Pinned Lean `Init/Data/List/Lemmas.lean:3762-3764`'s `mem_eraseDups` preserves
membership under lawful equality and supplies that proof bridge.

The explicit emitter schedule and source/component handles, source nodes,
metadata visits/completions, exact selections, sparse parts, activation,
word searches and class stages still need integration. All original full
bound/shape probes, the six-unit real-size `tv`, fixture/check/patch/set
acceptance, allowed `Tv.lean` goldens, the prover and final lane-T gate/review
remain. No acceptance is narrowed and no new writer form or decision
C2-T1m item 1(d) stop was found.

Registered field-closure queries also refuse an open type with
`tv.value.field.open`. Reducing a match on an unknown type could otherwise
normalize the unchosen class branch over the document. IR field types are
closed; the new negative unit test checks this boundary explicitly. This
guard was added while the first full-library build and the closed-stage
probe were running; final library validation follows those completed runs.
The closed-stage measurements are diagnostics of the closed path and do
not stand in for the final full acceptance probes.

### Completed closed-stage bound diagnostics

Commands (all processes completed in this session):

```sh
python3 build/C2-T1n/prefix-fields-bounds.py
bash scripts/lake.sh env lean "$PWD/build/C2-T1n/PrefixFieldsBounds.lean"
```

Exit 0. The probe uses the existing emitted `maxRecDepth 16384` and the
unchanged default heartbeat count. It constructs bounded source trees in
C2-T1s's form. One shape has a chain of the indicated size, one scalar field
per ancestor, exact selections and named parent folds; the other repeats a
final class through the source, preparing the true classifier and the named
no-value/layout predicates before their readers. Counts are heartbeats per
command (`withHeartbeats`' allocation count divided by 1,000).

| Stage | 200 | 230 | 270 | 470 |
|---|---:|---:|---:|---:|
| deepest inherited-field completion | 31 | 31 | 31 | 31 |
| deepest inherited closed-field fold | 56 | 56 | 56 | 56 |
| deepest prefix completion | 34 | 34 | 35 | 35 |
| public subclass completion | 3 | 3 | 3 | 3 |
| fields reader | 2 | 2 | 2 | 2 |
| subclass reader | 2 | 2 | 2 | 2 |
| prefix reader at the named document bound | 12 | 12 | 12 | 12 |
| first no-value leaf (200/230/256/256 records) | 2,582 | 3,218 | 3,826 | 3,828 |
| first layout leaf (200/230/256/256 records) | 4,739 | 5,968 | 7,139 | 7,145 |
| no-value source join (1/1/2/2 children) | 24 | 23 | 30 | 29 |
| layout source join (1/1/2/2 children) | 24 | 23 | 29 | 29 |
| each document-field predicate link | 7 | 7 | 7 | 7 |
| each final no-value/layout reader | 1 | 1 | 1 | 1 |

The remaining leaves at 270/470 contain 14/214 records; their no-value
counts are 64/1,005 and layout counts 99/1,835. The fixed-size leaves retain
small allocation-count differences, recorded exactly rather than called
identical. No command normalizes the inherited list, and the source joins
consume immediate named child facts. This is the new stages' diagnostic,
not the original full bound/shape acceptance or a real-size `tv` result.
The first invocation supplied a relative file path from Lake's `lean/`
working directory and failed before elaboration with `no such file or
directory`; the absolute-path command above is the completed diagnostic.

Evidence under `build/C2-T1n/` (not committed):

| File | Bytes | SHA-256 |
|---|---:|---|
| prefix-fields-bounds.py | 3,821 | `48d29af316de33aee07facfff69c88bb124c1d184f9768214bf1bad13a3af331` |
| PrefixFieldsBounds.lean | 506,622 | `bdc7b9cb873ea2045d3824f80a389cd3c51707421584b5b6a768ad085a30d877` |
| prefix-fields-bounds.log | 1,690 | `211cbf1086a2aaa506ca0c236cb4e96db650f5e7ac0526c164c2ced5839d1157` |
| value-layout-tests-final.log | 4,682 | `c9ba755561443ad1bced388f253751a932aec4cf91efb4670f1f139c7525ee21` |
| value-layout-target-tests.log | 1,346 | `cf85df371d9933f683aa3c43d50340f1c36f273ed7ba49d9a3ad0a54fc8a17dd` |
| prefix-fields-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| prefix-fields-impact-sets.txt | 204 | `95919ae9a544986ef7281fa1fdc8f58c13f8fc468d992ce57f079886ee9fd273` |
| prefix-fields-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |

The exact impact grep selects 28 sets / 71 files again. Its `tools/*`
glob includes directory operands, recorded in the diagnostic log; these
are not executed verdicts. No impacted set was run or classified red in
this checkpoint. The mandated shallow/deep runs remain before the final
gate, and any red stays owned by the reviewer.

### Reproducing the closed-stage probe generator

Save the following as `build/C2-T1n/prefix-fields-bounds.py`, then run the
two commands above. It is the exact generator whose checksum is recorded.

```python
from pathlib import Path
out=['import AchatesProof.Tv.PreparedValueLayout', 'import AchatesProof.Tv.PreparedPositiveType', 'open Lean Meta Elab Command AchatesProof.Tv', 'set_option maxRecDepth 16384']
def probe(label,call):
 out.extend(['run_cmd liftTermElabM do',f'  let (_, used) ← withHeartbeats do discard <| {call}',f'  logInfo m!"HB {label} {{used / 1000}}"'])
def tree(items):
 names=[]
 for start in range(0,len(items),256):
  name=f'part{start//256}'; names.append(name)
  out.extend([f'def {name} : List Sem.Ir.Class := [{", ".join(items[start:start+256])}]',f'achates_tv_source {name}'])
 out.extend([f'def classes : List Sem.Ir.Class := List.flatten [{", ".join(names)}]','achates_tv_source classes','def doc : Sem.Ir.Doc := {classes := classes}','achates_tv_source doc.classes'])
 return names+['classes','doc.classes']
for n in (200,230,270,470):
 out.append(f'namespace Chain{n}')
 for i in range(n):
  parent='java.lang.Object' if i==0 else f'N{i-1}'
  out.append(f'def c{i} : Sem.Ir.Class := {{name := "N{i}", super := "{parent}", fields := [{{name := "x", ty := .I}}]}}')
 sources=tree([f'c{i}' for i in range(n)])
 for i in range(n):
  for src in sources: out.append(f'achates_tv_select {src} "N{i}"')
 out.extend(['achates_tv_class_chain doc "java.lang.Object"','achates_tv_class_fields doc "java.lang.Object"','achates_tv_value_fields doc "java.lang.Object"','achates_tv_class_node_member doc "java.lang.Object" "N0"'])
 for i in range(n):
  out.extend([f'achates_tv_class_chain doc "N{i}"',f'achates_tv_class_node_member doc "N{i}" "N0"'])
  for label,call,command in [
   ('fields',f'PreparedFields.prepare (mkConst ``doc) (mkStrLit "N{i}")',f'achates_tv_class_fields doc "N{i}"'),
   ('field-fold',f'PreparedValueLayout.prepareFields (mkConst ``doc) (mkStrLit "N{i}")',f'achates_tv_value_fields doc "N{i}"'),
   ('prefix',f'PreparedSubclass.preparePrefix (mkConst ``doc) (mkStrLit "N{i}") (mkStrLit "N0")',f'achates_tv_subclass_prefix doc "N{i}" "N0"')]:
   if i==n-1: probe(f'{n}/{label}',call)
   else: out.append(command)
 probe(f'{n}/subclass',f'PreparedSubclass.prepare (mkConst ``doc) (mkStrLit "N{n-1}") (mkStrLit "N0")')
 for label,query in [('fields-reader',f'mkAppM ``Sem.fieldsOf #[mkConst ``doc, mkStrLit "N{n-1}"]'),('subclass-reader',f'mkAppM ``Sem.subclass #[mkConst ``doc, mkStrLit "N{n-1}", mkStrLit "N0"]')]:
  probe(f'{n}/{label}',f'ClassFacts.equation (← {query})')
 probe(f'{n}/prefix-reader',f'do\n    let doc := mkConst ``doc\n    let fuel ← mkAppM ``HAdd.hAdd #[← mkAppM ``List.length #[← mkAppM ``Sem.Ir.Doc.classes #[doc]], mkNatLit 1]\n    ClassFacts.equation (← mkAppM ``Sem.subclassPrefix #[doc, mkStrLit "N0", fuel, mkStrLit "N{n-1}"])')
 out.append(f'end Chain{n}')
 out.append(f'namespace Rows{n}')
 out.append('def c : Sem.Ir.Class := {name := "Atom", kind := "final"}')
 sources=tree(['c']*n)
 for src in sources:
  out.extend([f'achates_tv_select {src} "Atom"',f'achates_tv_any {src} (PreparedClassWords.superPredicate "Atom")'])
 out.extend(['achates_tv_class_type_plain doc true "Atom"','achates_tv_class_chain doc "java.lang.Object"','achates_tv_class_chain doc "Atom"','achates_tv_class_fields doc "java.lang.Object"','achates_tv_class_fields doc "Atom"','achates_tv_value_fields doc "java.lang.Object"','achates_tv_value_fields doc "Atom"'])
 for kind in ['noValueRow','layoutRow']:
  for src in sources:
   probe(f'{n}/{kind}/{src}',f'SourcePredicate.prepare (← Elab.Term.elabTerm (← `(term| {src})) none) (← mkAppM ``Sem.Tv.{kind} #[mkConst ``doc]) ClassFacts.equation')
 for kind in ['noValueClassesGuarded','valueLayoutGuarded']:
  probe(f'{n}/{kind}/reader',f'ClassFacts.equation (← mkAppM ``Sem.Tv.{kind} #[mkConst ``doc])')
 out.append(f'end Rows{n}')
Path('build/C2-T1n/PrefixFieldsBounds.lean').write_text('\n'.join(out)+'\n')
```

### Full-library validation of this checkpoint

`bash scripts/lake.sh build AchatesProof` exits 0, `Build completed
successfully (350 jobs).` It retains the same four caught informational
`index out of bounds` traces under `Tests.lean:4519` as the prior checkpoint.
The final open-type refusal was added after that build had loaded the earlier
`ClassFacts` module. The subsequent mandatory build inside
`bash scripts/tv-check.sh --self-test` builds the final source state and also
ends `Build completed successfully (350 jobs)`, with the same four traces.
The updated focused tests pass in that build, including the open-type
refusal, and all 22 new named audits use only standard axioms. No declaration
fails. The checker follows this final build sequentially; no duplicate
large test build runs beside it. The normal hook still decides the commit.

### Checker, t0 and committed resumption boundary

`bash scripts/tv-check.sh --self-test` exits 0. Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The wrapper also exits 0; its planted runner/declaration refusals are expected
passing cases. Its final-source library build ends with 350 jobs, and the
subsequent wrapper builds reuse it. No checker, script or configuration was
changed.

`make t0` exits 0: every row ok, wall 22.0 s, CPU/judged 27.9 s, factor 1.00,
share 240 CPU s and the unchanged 180 s limit. No Gradle test failure or
`MutationNativeTraceTest` stop occurred. The normal commit hook still decides
the commit; no command is left running at the resumption boundary.

Next is the decoding/class columns and static coverage described above, then
shared call-cycle preparation and the complete emitter schedule, followed by
all original acceptance. This checkpoint ends ` (resume)`, not a prover or
review request. No fixture, golden, promise, option, limit, script, checker,
executable semantics or IR writer changed. No new writer form or C2-T1m
item 1(d) stop has been found.

Final local evidence under `build/C2-T1n/` (not committed):

| File | Bytes | SHA-256 |
|---|---:|---|
| prefix-fields-library-build.log | 107,317 | `16092586572e3171d64edaa672aca1dab81c5abebf6b4c0bd5869efdc7106166` |
| prefix-fields-checker-selftest.log | 425,227 | `ba5c56fa02cb1aef260c6688cce18bd2f1f896a9676d560f50c5dd20bec38d2b` |
| prefix-fields-t0.log | 2,559 | `00ec0bd7076861607bb8e5647057ed909ae6fabc0b10f8c2873798174477d104` |

## Static coverage resumption: design before code

2026-11-20, resumed from `78692f12e`, lane S1, cores 12 to 15,
16 GB. `HEAD..main` is empty; the first-parent `Merge C2-T1s` check
succeeds. The amended task, C2-T1s form, binding rules and decisions
C2-T1m item 1 and C2-T1r items 1 to 3 were read again.

Static coverage will use the existing constant-source tree, unchanged.
`achates_tv_any source (Sem.Tv.constantMatches key)` computes one bounded
constant leaf or combines named immediate child results, per exact field
triple. `achates_tv_static_reads doc source` folds one raw-read source
node with `Sem.Tv.staticReadRow doc`, reading each key's named root any
fact; it never visits the constants. `achates_tv_static_coverage doc id`
combines the named raw-read all with the existing exact read equation.
A generic membership proof carries all through `eraseDups`; neither the
erased list nor its spine is enumerated. Both Boolean outcomes are exact,
and the public coverage reader refuses false or missing preparations
before consulting its legacy cache. Each command reads at most one
source node plus named immediate dependencies, or a fixed number of
named completed facts. No theorem computes raw reads, constant scans or
duplicate removal. All generated objects retain the existing permitted
`_tv_data` definitions/range-free auxiliary lemma kinds.

Pinned Lean v4.34.1 `Init/Data/List/Lemmas.lean:3762-3764` was inspected
again: `mem_eraseDups` requires `LawfulBEq` and preserves exactly the
original membership. FieldKey's lawful equality supplies that premise.
The bridge must preserve order-sensitive original operations and cover
Unicode, repeated keys/constants, descriptor differences, missing
constants, empty reads, stale caches, missing children, and exact-query
isolation. No writer, semantics, checker, promise or limit change is
needed. Decoding/class columns follow this stage after their remaining
whole-document paths are inspected.

The reader inspection also found `EntryGraph.lean`'s reference-entry static
setup scanning `doc.constants` after computing the read keys. Its next
bounded replacement is a per-key first-match constant selection, using
`SourceSelect` over the existing constant tree. Each command names one
source node/key and consumes named immediate child selections. A root
selection supplies both original-list membership and exact field-triple
agreement; the reference-entry decoder then visits only the keys it reads.
Choosing a matching member preserves every existing `constantsAgree`
premise, including documents with repeated constant keys; no comparison or
semantic assumption is changed. The remaining read-key enumeration must
also be audited before full acceptance. Pinned Lean `Init/Data/List/Find.lean`
297-308 supplies `find?_some` and `mem_of_find?_eq_some`, both deriving their
conclusions from the exact checked `find?` equation without reducing a list.

### Implemented static coverage and constant selection

- `PreparedReads.Fact.rawEquation` retains the named exact
  `reads doc id = raw.eraseDups` bridge that preparation already proved.
  The final value remains the same named semantic `eraseDups` result.
- `PreparedStatic.lean` adds `constantMatches` and `staticReadRow` in
  the proof library, the all/eraseDups membership bridge,
  `achates_tv_static_reads doc source` and
  `achates_tv_static_coverage doc "id"`. A raw leaf consumes per-key
  `SourceAny` facts on `doc.constants`; links and joins require the
  named immediate raw-child facts. Completion consumes only the
  already named raw-read equation and root all. False is preserved,
  and `StaticFacts.coverage` refuses a false or missing prepared fact
  before its legacy cache whenever the methods source is registered.
- The existing executable `Ty` and `FieldKey` Boolean equalities had
  no available lawfulness instance. Private proof-library instances
  prove their exact derived equalities lawful, by constructor induction
  and field equality. No executable instance or definition changed.
  Read Lean v4.34.1 `Init/Core.lean:802-804`, `Init/Data/Bool.lean:65`,
  `Init/Data/List/Basic.lean:845-861`, and the derived
  `Sem.instBEqTy.beq.eq_1` / `Sem.instBEqFieldKey.beq` declarations.
  The enum's generated equation tests constructor indices before its
  recursive branch; unfolding that equation once per known constructor
  avoids a looping simplifier rewrite on a variable recursive argument.
- `PreparedConstants.lean` adds `achates_tv_constant source key`. It
  composes the existing `SourceSelect` facts and names original-list
  membership plus exact field-key agreement. It preserves first-match
  order, scalar/array distinction, duplicates and absence. A reader
  cannot prepare a missed selection.
- `EntryGraph.readConstants` uses those exact prepared root selections
  for the method's read keys. The registered branch never enumerates
  `doc.constants`; its scalar/array decoders consume the same static
  agreement, membership and read premises as before. The unregistered
  literal branch retains every matching constant, including duplicates.
  The former constant-list scan is confined to that legacy branch.

Each preparer still creates only `_tv_data` definitions and range-free
auxiliary lemmas through the established APIs. `DocumentFacts.proof`
interns by proposition: a legacy proof warmed in the unit test may be
reused only after every new prerequisite has been checked. The stale-cache
test requires missing preparations to refuse, and a separate fresh
negative query checks that the raw bridge names the raw-read premise.
This is proof reuse, with no old whole-list computation or lazy preparation.

### Static tests and bounded-stage diagnostics

`bash scripts/lake.sh build AchatesProof.Tv.PreparedStaticTests` exits 0
(155 jobs including dependencies). Tests cover repeated reads, repeated
constant keys with differing values, Unicode class/field names, exact
descriptor differences, scalar/array selection, empty reads, missing
constants, missing source/child/root preparations, exact-document
isolation, stale positive coverage, open ids, original-source membership
and exact-key read membership. The reader tests reject missing/absent
constant selections before unusable proof placeholders can be consumed.
Eight named audits use only standard `propext`, `Classical.choice`,
`Quot.sound` axioms (the selection audits use subsets of these).
No verdict fixture was needed or edited.

The closed-stage diagnostic is generated by
`python3 build/C2-T1n/static-bounds.py`, then run by
`bash scripts/lake.sh env lean ../build/C2-T1n/StaticBounds.lean`.
It exits 0 at the unchanged default heartbeat count and emitted recursion
depth. At each size, the methods source repeats one lifted static reader
(to exercise raw duplicate removal) and the constants source places its
matching scalar after unrelated constants. Both document sources use
leaves of at most 256 records and literal flatten parents, C2-T1s's form.
Every `SourceAny` and constant-selection invocation is measured separately;
raw predicate nodes are measured inside the diagnostic's explicit
bottom-up schedule. These measurements do not reset any budget.

| Document records | Largest constant-any leaf | Largest constant-selection leaf | Constant-root link | Largest raw predicate node | Coverage completion | Coverage reader |
|---:|---:|---:|---:|---:|---:|---:|
| 200 | 285 | 298 | 13 | 1,449 | 1 | 0 |
| 230 | 308 | 322 | 13 | 1,709 | 1 | 0 |
| 270 | 281 | 294 | 13 | 1,944 | 1 | 0 |
| 470 | 295 | 309 | 13 | 1,869 | 1 | 0 |

Counts are raw `withHeartbeats` differences divided by 1,000, as in the
earlier probes; zero means the difference is below 1,000 raw heartbeats.
Leaves grow only to their fixed bound; above it the first full 256-record
any leaf is 281 at both 270 and 470, its selection 294 at both. Root
selection is 13 and coverage completion 1 at all four sizes. No
full-document, component, full-shape or real-size acceptance is claimed
from these closed-stage diagnostics.

The first diagnostic attempt failed after size 200 because four test-only
term elaborators used the same token `calls`. Lean syntax declarations
are not scoped by the surrounding namespace, so later tokens were
ambiguous. The generator now uses `calls200`, `calls230`, `calls270` and
`calls470`; the complete corrected run exits 0. The product code was
unchanged by that diagnostic correction.

### Remaining integration boundary after static selection

Reference-entry setup still enumerates the named erased read result to
construct key-membership proofs. Its registered path must instead consume
a prepared read inventory / membership handles whose construction is
bounded per raw-source node; the reader must not discover a raw-tree
spine or unrelated empty branches. This remains before any full capacity
acceptance claim. Decoding/class columns also need their remaining
reader/fallback audit. `TotalReader`'s tag column is already prepared, but
its incomplete-tag fallback must have an explicit predicate schedule.

Shared call-cycle preparation remains: `ReferenceCall.needsHeapAt` scans
one method's own call targets and recursively follows callees; `needsHeap`
caches the completed query, avoiding stack-dependent negative cache
entries. Before moving this computation, preserve that distinction.
The earlier cycle-cost classification in this note still stands; no
measurement has shown a new C2-T1m item 1(d) stop.

The emitter's complete explicit source/component schedule, metadata
visits/completions, exact selections, sparse parts, activation, word
searches and class stages remain. All original full bound/shape probes,
six-unit real-size `tv`, fixture/check/patch/set acceptance, allowed
`Tv.lean` goldens, prover, final lane-T gate and review remain. The impact
grep's previously selected 28 sets / 71 files remain unrun at this
checkpoint. No fixture, golden, promise, option, limit, script, checker,
executable semantics, IR writer or build configuration changed. No new
writer form or C2-T1m item 1(d) stop was found.

### Reproducing the static-stage diagnostic generator

The following writes only the local probe under `build/C2-T1n/`; run it
with Python 3, then run the Lake command above. Source-node preparation
uses the existing commands; recursive visitors here are diagnostic-only.

```python
from pathlib import Path
out=['import AchatesProof.Tv.StaticFacts','open Lean Meta Elab Command AchatesProof.Tv','set_option maxRecDepth 16384']
def probe(label,call):
 out.extend(['run_cmd liftTermElabM do',f'  let (_, used) ← withHeartbeats do discard <| {call}',f'  logInfo m!"HB {label} {{used / 1000}}"'])
def tree(prefix,ty,items):
 names=[]
 for start in range(0,len(items),256):
  name=f'{prefix}{start//256}'; names.append(name)
  out.extend([f'def {name} : List {ty} := [{", ".join(items[start:start+256])}]',f'achates_tv_source {name}'])
 root=f'{prefix}s'
 out.extend([f'def {root} : List {ty} := List.flatten [{", ".join(names)}]',f'achates_tv_source {root}'])
 return names+[root]
for n in (200,230,270,470):
 out.extend([f'namespace Size{n}', 'def root : Sem.Ir.MethodRecord := .lifted {id := "root", body := [.ret (some (.load (.static "Hot" "x" .I)))]}', 'def noise : Sem.Ir.Constant := .scalar "Noise" "x" .I "0"', 'def hot : Sem.Ir.Constant := .scalar "Hot" "x" .I "1"'])
 methods=tree('m','Sem.Ir.MethodRecord',['root']*n)
 constants=tree('c','Sem.Ir.Constant',['noise']*(n-1)+['hot'])
 out.extend(['def doc : Sem.Ir.Doc := {methods := ms, constants := cs}','achates_tv_source doc.methods','achates_tv_source doc.constants','def active : List String := ["root"]','achates_tv_source active','achates_tv_selected_record root','achates_tv_contains active "root"','achates_tv_selected_member root active'])
 for source in methods+['doc.methods']: out.append(f'achates_tv_selected_rows {source} active')
 out.extend(['achates_tv_selected_index doc active','achates_tv_activation_start doc "root" active',f'elab "calls{n}" : term => do return (← SelectedRows.get (mkConst ``doc) (mkConst ``active)).calls.value',f'noncomputable def combined : List String := List.flatten [active, calls{n}]','achates_tv_source combined'])
 out.extend('''private partial def visit (source : Expr) (action : Expr → MetaM Unit) : MetaM Unit := do
  match (← Source.get source).shape with
  | .leaf _ => pure ()
  | .link child => visit child action
  | .join children => for child in children do visit child action
  action source
private def members (source key : Expr) : MetaM Unit :=
  visit source fun source => do discard <| SourceContains.prepare source key
private def subsets (source target : Expr) : MetaM Unit :=
  visit source fun source => do
    if let .leaf items := (← Source.get source).shape then
      for item in items do members target item
    discard <| SourceSubset.prepare source target
run_cmd liftTermElabM do
  subsets (mkConst ``combined) (mkConst ``active)
  subsets (mkConst ``active) (mkConst ``combined)
achates_tv_activation_fixed doc "root" 0 combined
achates_tv_activation_finish doc "root" 0
achates_tv_reads doc "root"'''.splitlines())
 for source in constants+['doc.constants']:
  src=f'(← Elab.Term.elabTerm (← `(term| {source})) none)'
  key='(← Elab.Term.elabTerm (← `(term| (⟨"Hot", "x", .I⟩ : Sem.FieldKey))) none)'
  probe(f'{n}/any/{source}',f'SourceAny.prepare {src} (← mkAppM ``Sem.Tv.constantMatches #[{key}])')
  probe(f'{n}/constant/{source}',f'PreparedConstants.prepare {src} {key}')
 out.extend(['run_cmd liftTermElabM do','  let raw := (← PreparedReads.get (mkConst ``doc) (mkStrLit "root")).raw.value','  visit raw fun source => do','    let (_, used) ← withHeartbeats do PreparedStatic.prepareReads (mkConst ``doc) source',f'    logInfo m!"HB {n}/raw/{{source}} {{used / 1000}}"'])
 probe(f'{n}/coverage', 'PreparedStatic.prepare (mkConst ``doc) (mkStrLit "root")')
 probe(f'{n}/reader', 'StaticFacts.coverage (mkConst ``doc) (mkStrLit "root")')
 out.append(f'end Size{n}')
Path('build/C2-T1n/StaticBounds.lean').write_text('\n'.join(out)+'\n')
```

Inspected IR-spec 2.7 and `Sem/Words.lean:359-367`: a static field
key includes its declaring class, name and exact descriptor. The unchanged
`constantsAgree` quantifies over every original constant member and applies
its scalar/array premise when that exact key is read. The prepared decoder
consumes that same premise for its selected member. Duplicate-key module
cases deliberately exceed valid IR's uniqueness rule; they test that the
automation preserves its original checked meaning on malformed metadata
without changing a fixture or accepting a different semantic statement.

A possible next read-inventory interface (design only): prepare an explicit
bounded source tree containing the method's read keys as proof hints. Each
leaf names at most 256 keys and consumes, for each key, a named any-match
fact on the raw-read tree; a generic eraseDups membership bridge yields
its exact semantic read-membership proof. Parents retain child handles,
never copying their maps. A completed inventory root lets the entry decoder
visit only those key parts and consume named memberships, without inspecting
the raw read tree. This inventory must depend on the method's reads, not
carry unrelated empty document parts. As with entry/helper hints, a missing
needed key cannot prove a later static operation; `constantsCoverReads` and
all existing static agreement premises remain independently checked. The
emitter must generate every actually needed key, and the small command tests
must cover missing/extra/duplicate hints and exact-query isolation. This is
not implemented, and supplies no acceptance result for the remaining path.

### Full-library validation of this static-stage checkpoint

The mandatory final-source library build inside
`bash scripts/tv-check.sh --self-test` exits 0, ending
`Build completed successfully (353 jobs).` It includes the updated
`EntryGraph`, all new static-module tests, and the full existing
`AchatesProof.Tv.Tests`. It retains the same four caught informational
`index out of bounds` traces at `Tests.lean:4519` as earlier checkpoints;
no declaration fails. The proof-support audit checks 287 theorems with its
same one native dependency in bit-level examples only. The new eight
named audits use standard axioms only. The checker cases follow this
completed build sequentially; no second full test build runs beside it.

### Checker, t0 and committed static-stage boundary

`bash scripts/tv-check.sh --self-test` exits 0, including its wrapper.
Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The wrapper's kernel/stage-run refusals are its expected passing plants.
Its repeated library summaries reuse the same final 353-job source state;
no checker, script, configuration or option changed.

`make t0` exits 0: every step is ok, wall 22.8 s, CPU/judged 28.8 s,
factor 1.00, share 240 CPU s, unchanged 180 s limit. No Gradle test
failure or `MutationNativeTraceTest` stop occurred. The normal hook still
decides the commit. `HEAD..main` remains empty before commit.

Next is the prepared read-key inventory / membership path, the remaining
decoding/class-column fallback audit, shared call-cycle preparation, and
the complete explicit emitter schedule, followed by every original
acceptance item. This checkpoint ends ` (resume)`; no prover, review or
Done handoff is claimed. No new writer form or C2-T1m item 1(d) stop.

Local evidence under `build/C2-T1n/` (not committed; the generator is
reproduced above):

| File | Bytes | SHA-256 |
|---|---:|---|
| static-tests.log | 1,331 | `7f1266cd558116f015041b50390d26f7952c3549cd0e7f2eab6d27c09918531d` |
| static-bounds.py | 3,722 | `774c392847ee9f2c30ce53a81b6ef535583d4decdd7343efc004db65bb54954c` |
| static-bounds.log | 31,284 | `710653824fca07760a01253838725acbd1cd0fb1b53ec48f4a4c5b93915191eb` |
| static-checker-selftest.log | 428,259 | `0839c17f31132c41082a9b9c170fd4c94fff23e33ed5f7772d06302812199734` |
| static-t0.log | 2,559 | `90047ca6d92757648144c087c39868fd5eece20b98abce21e11b5186960cf0e1` |

## Read-key inventory resumption: design before code

Resumed from `5e3f39dd3`. `HEAD..main` is empty and the required
first-parent C2-T1s merge subject is present; the existing `9f1683d85`
merge already meets the source-build dependency. No source or writer
contract changes.

Reference entry currently unfolds `PreparedReads.value` to enumerate the
erased read list. Replace its registered path with an explicit bounded
source of read-key hints. Each inventory leaf consumes a prepared
`SourceAny` result on the raw-read source for every hinted key. A generic
membership lemma transports that named raw membership across the unchanged
`eraseDups` equation. A leaf names at most 256 key/member pairs; a parent
consumes only its immediate prepared child handles and never copies their
maps. Empty children are discarded and unary parents reuse the child
handle, so the reader traverses only branching handles and nonempty key
leaves, without exploring unrelated empty raw-source branches.

The inventory is exact as a set: extra keys are refused by their raw-read
membership check, and completion requires a separately prepared predicate
on every raw-source node proving each raw key occurs in the inventory.
Those row predicates consume prepared any-match facts over the inventory
source; no command discovers or prepares a missing dependency. Completion
consumes the inventory root, raw predicate root and read equation only.
Duplicate keys remain permitted hints and are deduplicated in the
method-local reader map; exact descriptor equality and Unicode names keep
their original meaning. The entry reader consumes the completed inventory
and its named memberships, and never enumerates the erased read result.
Legacy packages without registered method sources retain their existing
reader. Static coverage and all original constant-agreement premises remain
independently checked.

Commands will cover one inventory node, one raw predicate node, or one
completion, with the exact document, method id, source and key in their
cache queries. The emitter schedule must later produce these commands
before any helper/theorem, along with the remaining stage families. New
proofs use `DocumentFacts.proof` and data use `DocumentFacts.namedValue`,
retaining only the existing permitted auxiliary-declaration kinds. No
whole-document or full capacity acceptance follows from this stage alone.

### Implemented read-inventory contract and inspected APIs

`PreparedReadInventory.lean` supplies the following explicit stages:

| Command / reader | Records and dependencies consumed | Result |
|---|---|---|
| `achates_tv_read_inventory_part doc id source` | One bounded hint leaf and an exact raw-source any fact per key, or immediate prepared child handles | Named semantic memberships; compact nonempty inventory handles |
| `achates_tv_read_inventory_coverage doc id inventory source` | One raw-source node; a leaf consumes exact any facts on `inventory`, a parent consumes child predicates | Every raw key occurs in the hint root |
| `achates_tv_read_inventory doc id source` | The prepared hint part, raw predicate root and read equation | Exact completed inventory, with a named `readInventoryCovers` proof |
| `EntryGraph.readMemberships doc id` | One completed exact-query inventory; only its nonempty key leaves and branching handles | The method's deduplicated key-to-named-proof map |

The part cache is keyed by the complete document, method id and source;
completion is keyed by the exact document and id and rejects a different
source after completion. Every preparer refuses open inputs. Extra hints
refuse at their leaf; missing hints refuse completion, before a body proof
is attempted. Empty inventories still require explicit part and raw
coverage preparation. The legacy reader remains only for unregistered
method sources. A warmed legacy read index cannot satisfy a registered
inventory read. The reference-entry decoder now calls `readMemberships`,
then the already prepared constant selections, without unfolding the
named erased read result.

Inspected the pinned Lean v4.34.1 sources at
`Init/Data/List/Lemmas.lean:573-578` (`any_eq_true`, `all_eq_true`) and
`:3762-3764` (`mem_eraseDups`). The latter requires `LawfulBEq`, rather than
an assumption that structural Boolean equality is lawful. The bridge
lemmas are in `PreparedStatic.lean`, beside its existing private proofs
for the unchanged `Ty` and `FieldKey` equality instances. Membership of
the raw list transports to semantic reads through `List.mem_eraseDups`;
coverage transports through the existing `all_eraseDups` lemma. Neither
bridge enumerates a list.

The first test attempt imported another test module's prepared data.
`ClosedMetadata.register` deliberately installs nonpersistent environment
extensions, so imported modules do not supply that transient state. The
new test module now prepares its own complete small schedule. A test-only
elaborator also needed an explicit `do` around a nested monadic action.
Both were corrected before the passing run; no product rule or comparison
was changed.

### Read-inventory validation and remaining decoding audit

`bash scripts/lake.sh build AchatesProof.Tv.PreparedReadInventoryTests`
exits 0 (156 jobs including dependencies). Tests exercise all three public
commands, exact descriptors, Unicode, repeated raw reads and duplicate
hints, scalar/array memberships and selected constants, empty results,
compressed empty/unary branches, omitted and extra keys, missing raw/part/
any/predicate/completion dependencies, conflicting roots, exact document
and method isolation, open ids, a warm legacy cache and the legacy reader.
The four named audits (`scalarMember`, `arrayMember`, `complete`,
`emptyComplete`) use only `propext`, `Classical.choice` and `Quot.sound`.
No fixture was needed or edited.

The closed-stage diagnostic extends the preceding static-stage generator
with one key hint, named raw-source any facts, one coverage predicate per
raw node, inventory completion and the actual entry membership reader.
Every original command is separately budgeted at Lean's unchanged default
count; `withHeartbeats` is diagnostic only. The command is
`python3 build/C2-T1n/read-inventory-bounds.py`, then
`bash scripts/lake.sh env lean ../build/C2-T1n/ReadInventoryBounds.lean`.
It exits 0.

| Document records | Largest raw membership node | Inventory part | Largest raw coverage node | Completion | Entry membership reader |
|---:|---:|---:|---:|---:|---:|
| 200 | 550 | 2 | 1,391 | 1 | 0 |
| 230 | 649 | 1 | 1,642 | 1 | 0 |
| 270 | 739 | 1 | 1,869 | 1 | 0 |
| 470 | 733 | 1 | 1,869 | 1 | 0 |

Counts divide raw heartbeat differences by 1,000, as above; zero means
less than 1,000 raw heartbeats. The leaf/node growth ends at the fixed
256-entry bound. Completion and the reader do not grow with the unrelated
raw source. These are closed-stage diagnostics, not the task's full
bound/shape or real-size acceptance.

The continued decoding audit found these remaining integration obligations:

- `TotalReader.tagCheck?` correctly consumes prepared tag rows when the
  complete column exists. When an unrelated class has an incomplete chain,
  `completeTagColumn?` returns `none`, and the exact-object / node fallbacks
  must consume their own explicitly prepared per-class predicates. The
  current `achates_tv_class_predicate` whitelist does not yet name these
  two predicates. This needs library stage interfaces and their emitter
  schedule, without changing the subclass or tag rules.
- `EntryGraph`'s scalar-constant path still reduces `Sem.evalConst` and
  builds its equation directly. Inspection of `Sem/Eval.lean:15-25` and
  `Sem/State.lean:182-197,207-215` shows that primitive/array values are
  record-local, but a class-typed null reaches `Sem.zero` and then
  `findClass`; its acceptance also reaches `findClass`. `ClassFacts`'
  metadata recognizer does not yet classify the outer `evalConst`, `zero`
  and `accepts` wrappers. Subsequent inspection of IR-spec 2.7 and
  `ConstantValidation.java`'s `key` / `scalar` methods establishes that
  scalar static records have only primitive descriptors and canonical
  decimal values; class-typed null static records are outside that form.
  The registered decoder can reject these malformed scalar kinds before
  reduction, rather than add class-null static support. This remains an
  explicit rejection/audit obligation; no document scan is justified by
  malformed metadata.
- `TotalReader` enumerates `PreparedFields`' inherited layout while proving
  a class reader. That is the selected class's own reachable layout, not
  an unrelated document scan. `ReferenceInventory.build` traverses the
  current theorem's argument/heap/path facts; it is not a document cache.
  `ValueGraph`'s registered no-value and layout queries route to prepared
  predicates; old whole-document caches are bypassed on that route.

Shared call-cycle preparation and the complete explicit emitter schedule
remain, together with these decoding predicates/wrappers. Every original
full bound/shape probe, six-unit `tv`, fixture/check/patch/set acceptance,
allowed `Tv.lean` goldens, prover, final lane-T gate and review remains.
No new writer form or C2-T1m item 1(d) stop was found.

### Reproducing the read-inventory diagnostic

The static diagnostic generator is reproduced above. After reconstructing
`build/C2-T1n/static-bounds.py`, this extension writes the new probe; it
uses the same fixed sizes and never changes a product option or count.

```python
from pathlib import Path
import runpy
base = runpy.run_path('build/C2-T1n/static-bounds.py')['out']
out = []
for line in base:
    if line == 'import AchatesProof.Tv.StaticFacts':
        line = 'import AchatesProof.Tv.EntryGraph'
    if line.startswith('end Size'):
        n = int(line.removeprefix('end Size'))
        out.extend(['def inventory : List Sem.FieldKey := [⟨"Hot", "x", .I⟩]',
                    'achates_tv_source inventory',
                    'run_cmd liftTermElabM do',
                    '  let doc := mkConst ``doc',
                    '  let id := mkStrLit "root"',
                    '  let raw := (← PreparedReads.get doc id).raw.value',
                    '  let key ← Elab.Term.elabTerm (← `(term| (⟨"Hot", "x", .I⟩ : Sem.FieldKey))) none',
                    '  let predicate ← mkAppM ``Sem.Tv.readKeyMatches #[key]',
                    '  visit raw fun source => do',
                    '    let (_, used) ← withHeartbeats do discard <| SourceAny.prepare source predicate',
                    f'    logInfo m!"INVENTORY {n}/member-node/{{source}} {{used / 1000}}"',
                    'achates_tv_any inventory (Sem.Tv.readKeyMatches ⟨"Hot", "x", .I⟩)'])
        for label, call in [('part', 'PreparedReadInventory.preparePart (mkConst ``doc) (mkStrLit "root") (mkConst ``inventory)')]:
            out.extend(['run_cmd liftTermElabM do', f'  let (_, used) ← withHeartbeats do discard <| {call}', f'  logInfo m!"INVENTORY {n}/{label} {{used / 1000}}"'])
        out.extend(['run_cmd liftTermElabM do',
                    '  let doc := mkConst ``doc',
                    '  let id := mkStrLit "root"',
                    '  visit (← PreparedReads.get doc id).raw.value fun source => do',
                    '    let (_, used) ← withHeartbeats do PreparedReadInventory.prepareCoverage doc id (mkConst ``inventory) source',
                    f'    logInfo m!"INVENTORY {n}/coverage-node/{{source}} {{used / 1000}}"'])
        for label, call in [('finish', 'PreparedReadInventory.prepare (mkConst ``doc) (mkStrLit "root") (mkConst ``inventory)'), ('reader', 'EntryGraph.readMemberships (mkConst ``doc) (mkStrLit "root")')]:
            out.extend(['run_cmd liftTermElabM do', f'  let (_, used) ← withHeartbeats do discard <| {call}', f'  logInfo m!"INVENTORY {n}/{label} {{used / 1000}}"'])
    out.append(line)
Path('build/C2-T1n/ReadInventoryBounds.lean').write_text('\n'.join(out)+'\n')
```

### Concrete next-stage interfaces (design, not implemented)

For the incomplete-column fallback, introduce canonical exact-object and
node-row predicates in `Tv/**`. A leaf command consumes each record's
already prepared `PreparedSubclass.get doc rowName target`; a node row
also consumes a prepared membership query for `rowName` in the permitted
variant names. Scalar Boolean checks use only that record and named
results. Join commands require child predicate facts. The reader then
consumes the root predicate even when the tag column is incomplete; a
small library equality transports the node predicate back to the unchanged
`Sem.Tv.nodeTags`. A missing row/subclass/name fact rejects. The complete
column path remains its existing named tag predicate. Do not evaluate an
unrecognized outer predicate with raw reduction, which could unfold the
subclass operation before the metadata evaluator sees it.

For static scalar decoding, IR-spec 2.7 permits primitive descriptors
and canonical decimal text only; arrays use their separate record form.
`ConstantValidation.key` rejects any unsupported type, and `scalar` checks
the primitive range. This rules out class-typed null scalar static records
from validated IR. First guard the registered decoder's scalar kind before
`evalConst` / `zero` / `accepts` can reduce class metadata; reject a
malformed kind with a reason. A selected primitive record's parse and
acceptance are record-local, so no extra class-null support is required.
If shared scalar decoding is named, its command consumes just the selected
record and checks exact failed parses/ranges too. A generic acceptance
lemma can quantify over the entry heap without caching theorem-local
variables. Do not add class-null support based only on the executable
semantics' more general `evalConst` definition.

### Final-source full-library validation

The mandatory build inside `bash scripts/tv-check.sh --self-test` exits
its build phase successfully: `Build completed successfully (355 jobs).`
It includes both new modules and every existing dependent test module.
`AchatesProof.Tv.Tests` retains the same four caught informational
`index out of bounds` traces at `Tests.lean:4519`; no declaration fails.
The proof-support audit checks the same 287 theorems with its one native
dependency in bit-level examples only. The new four named inventory audits
use standard axioms only. The checker cases follow that completed build.

### Checker result and committed resumption boundary

`bash scripts/tv-check.sh --self-test` exits 0, including its wrapper.
The decisive lines are:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The final kernel/stage-run refusals are the wrapper's expected passing
plants. Repeated library summaries reuse the same final 355-job source
state; no checker, script, build configuration or option changed.
`HEAD..main` remains empty before commit. No code changed after the full
build. The commit ends ` (resume)`, with the concrete next interfaces
above; no prover, gate, review or Done handoff is claimed.

Evidence under `build/C2-T1n/` remains uncommitted; both probe generators
are reproduced in this note.

| File | Bytes | SHA-256 |
|---|---:|---|
| read-inventory-tests.log | 819 | `54efdd81bff61da6370a4b9a6797724a0220f3594452c91d21ffdf70bed6703f` |
| read-inventory-bounds.py | 2,463 | `beb073d5d9b23d46c9cb48313f6afad6e494e7ac4465cdc1e3ae73bb320568ef` |
| read-inventory-bounds.log | 130,307 | `11ae21255f76fee7398c3de6c271fbccd5f67d285a93448101e08121d6d5f88b` |
| read-inventory-checker-selftest.log | 430,937 | `2028c9410b4f5c970de46b67069e3adb9d6e1b2df63fe8cdee0d8a8a1e8c8981` |
| read-inventory-t0.log | 2,559 | `727b8323bae117b2278f0ac359ae5c361a32d1da9221ffd1dbef63cc1ac665a7` |

## Decoding fallback resumption: design before code

Resumed from `4a2e2be4b`, lane S1, cores 12 to 15, 16 GB.
`HEAD..main` is empty; the required first-parent `Merge C2-T1s` is
present. Read the amended task, C2-T1s form, binding rules, C2-T1m item 1
and C2-T1r items 1 to 3 again. No merge is needed.

Add canonical exact-object and node-tag predicates over class records in a
separate library module. A leaf command consumes `PreparedSubclass.get`
for each own row name and target; a node row also consumes an explicitly
prepared any-match fact over its permitted variant-name source. It checks
only the record's name/kind/sealed fields and the named Boolean results.
Parents consume only immediate child predicate facts through
`SourcePredicate`; they never read child records. The class source is
C2-T1s's literal/flatten tree, with the existing fixed bound 256.

`TotalReader` keeps its complete-column route. Its incomplete-column
registered route gets the canonical predicate's root fact and transports
it through a library equality to the unchanged exact-subclass or
`nodeTags` obligation. A missing root, subclass or variant membership
refuses; it cannot invoke raw metadata reduction. Unregistered documents
retain their existing total-reader behavior. These commands still add
only the existing `_tv_data` definitions and auxiliary proofs without
ranges, via `DocumentFacts`.

Guard scalar static decoding before `evalConst`, `zero` or `accepts` can
be reduced: only the six primitive descriptor constructors of IR-spec 2.7
are supported on the registered path. Factor the guarded decoder so module
tests can exercise the same production call. Successful primitive parsing
and acceptance remain record-local; failed parses/ranges still refuse.
No class-null support or change to executable semantics is needed.

Inspected pinned Lean `Lean/Meta/Reduce.lean:16-48`: reduction first takes
weak head form and then visits explicit arguments. Consequently the row
reader must substitute named subclass/membership results before reducing
a scalar Boolean expression; reducing an outer unknown predicate first
could expose a document search. `Lean/Meta/Tactic/AuxLemma.lean:43-76`
uses ordinary `addDecl` for checked proof terms. Inspected
`Sem/Eval.lean:15-25`, `Sem/State.lean:182-215` and IR-spec 2.7: primitive
scalar evaluation/acceptance discards the document and heap, whereas a
class-null scalar can inspect `findClass` and is outside the valid IR form.

The emitter's complete schedule, shared call cycles and all original
full-size acceptance remain after this stage. No new writer form or
C2-T1m item 1(d) stop is identified.

The same audit found `Walk.calleeTable` still enumerating `doc.methods` in
both typed scalar entry points, independently of the prepared lookup used
elsewhere. Migrate its registered path to `MethodLookup.value doc id` for
the one called id. It consumes the already named first-match selection,
checks only that selected record is lifted, and refuses a missing/refused
record. Missing preparation must not reach the legacy table. Unregistered
inputs keep the old table. A separate helper exposes exactly this lookup
for unit tests; the production typed walkers use it, including the
backward-only test entry. This is another document-reader migration, not
the later shared call-cycle construction.

### Implemented decoding and scalar-call contracts

`PreparedDecoderTags` supplies `exactRow` and `nodeRow`, with
`achates_tv_decoder_exact doc source "target"` and
`achates_tv_decoder_node doc source "target" names`. Both operate on one
registered class-source node through `SourcePredicate`. A node row consumes
`SourceAny.get names (namePredicate rowName)`; `achates_tv_any` prepares
that membership bottom-up over the separately registered string source.
Both true and false/unknown subclass results keep `getD false` exactly as
the executable predicate does. Every leaf row is visited, including
duplicate class names and rows outside a sealed traversal. Missing
subclass, membership and child/root predicate facts refuse explicitly.

The `TotalReader` incomplete-column branch consumes these root facts and
uses `exact_tags_prepared` or `node_tags_prepared`. These two bridges are
just the unchanged predicates with canonical row names and use no axioms.
The complete-column branch is unchanged. A warm legacy totality certificate
was another bypass of explicit preparation: ordinary and constructor
readers now keep separate prepared and legacy certificate caches, keyed
by the complete existing proposition, including the actual instance.
Registration cannot reuse a legacy certificate before its new root facts
are present. This adds no new kind of declaration.

`EntryGraph.scalarConstant` is the production scalar slot decoder. It
checks for any registered method/class/constant source (three fixed
queries, including partially scheduled documents), then requires one of
the six primitive constructors before evaluation. A malformed kind refuses
with `tv.constant.scalar.kind`; failed parses and ranges keep the existing
`undefined scalar constant` refusal. The primitive record's parse remains
its own work, and its exact equation is named by the existing helper.
The legacy unregistered route is unchanged, including the more general
executable class-null operation.

`Walk.preparedCallee` requires the registered method source and its exact
`MethodLookup.value` selection. The two typed scalar entry points use it
through `calleeReader`; they never construct a registered `calleeTable`.
At a call, the selection premise also consumes `MethodLookup.proof`;
leaving `mkEqRefl (findMethod ...)` there would make the kernel search the
document even after the Meta lookup was fixed. Body/direction proof caches
remain local to the theorem and concern its reached methods. Shared
call-cycle discovery and induction preparation are still separate work.

### Focused validation and closed-stage bounds

`bash scripts/lake.sh build AchatesProof.Tv.PreparedScalarCallTests
AchatesProof.Tv.PreparedDecoderTagsTests AchatesProof.Tv.ScalarConstantTests`
exits 0 (163 jobs including dependencies). The tests exercise the two new
public commands, incomplete unrelated ancestry, exact and non-exact
objects, ordinary/constructor/node totality, Unicode, duplicate classes
and permitted names, omitted concrete variants, empty parts and names,
links/joins, missing dependencies, exact document/name-source/id keys,
open inputs and warmed legacy caches. Scalar tests cover every primitive
kind, boundary values, failed canonical parses/ranges, class/array/void/
unsupported kinds, partial registration and a cached legacy class-null
equation. Scalar-call tests check complete forward/backward body proofs,
first lifted selection, refusal before a later lifted duplicate, absent
ids, exact descriptors and missing/foreign preparations. The checked
scalar body proofs are audited for the three standard axioms.

The five named test audits use only `propext`, `Classical.choice` and
`Quot.sound`. `DecoderAudit.lean` checks the two new row lemmas (only
`propext`) and the two transport bridges (no axioms). The initial local
build caught a namespace typo in a test, the structured `Ret` field, and
negative bit-vector notation/unsupported `ToExpr Ty` in the tests; these
were corrected without changing a semantic comparison. The probe's first
version used Lean's reserved `instance` as a local name; the corrected
generator below exits 0. No fixture was needed or edited.

Both diagnostics run at 200, 230, 270 and 470 records with C2-T1s's
literal/flatten source form, the existing recursion-depth line and the
unchanged default count. `withHeartbeats` observes one original command
per invocation; it resets no count and changes no option. The decoding
documents have distinct class-record declarations, repeated unrelated
class names and one missing superclass that makes the tag column
incomplete. They prepare subclass facts explicitly. The scalar-call
documents put the selected callee last, after distinct unrelated ids.

| Records | Largest exact leaf | Largest node leaf | Largest exact/node parent | Root link | Object reader | Node reader | Scalar decoder | Scalar call lookup | Two-direction scalar body | Backward body |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 200 | 5,945 | 5,633 | 24 | 7 | 150 | 184 | 76 | 1 | 772 | 675 |
| 230 | 7,531 | 7,081 | 24 | 7 | 145 | 181 | 76 | 0 | 767 | 676 |
| 270 | 9,029 | 8,461 | 31 | 7 | 145 | 181 | 76 | 0 | 767 | 676 |
| 470 | 9,037 | 8,492 | 30 | 7 | 145 | 181 | 76 | 0 | 767 | 676 |

Counts divide raw heartbeat differences by 1,000; zero means less than
1,000 raw heartbeats. Leaf growth ends at the fixed 256-entry source bound;
parent fanout remains bounded and the final reader does no unrelated scan.
This is stage validation, not the task's original full-shape/whole-package
bound or six-unit acceptance. No elapsed-time or cost projection was
measured: these counts decide whether the construction meets its bound.

Commands, from the worktree root:

```sh
python3 build/C2-T1n/decoder-bounds.py
bash scripts/lake.sh env lean ../build/C2-T1n/DecoderBounds.lean
python3 build/C2-T1n/scalar-call-bounds.py
bash scripts/lake.sh env lean ../build/C2-T1n/ScalarCallBounds.lean
bash scripts/lake.sh env lean ../build/C2-T1n/DecoderAudit.lean
```

### Reproducing these diagnostic generators

Save the following as `build/C2-T1n/decoder-bounds.py`:

```python
from pathlib import Path
out = ['import AchatesProof.Tv.EntryGraph', 'import Lean.Util.Heartbeats',
       'open Lean Meta Elab Command AchatesProof.Tv', 'set_option maxRecDepth 16384']
def probe(label, call):
    out.extend(['run_cmd liftTermElabM do',
                f'  let (_, used) ← withHeartbeats do discard <| {call}',
                f'  logInfo m!"DECODER {label} {{used / 1000}}"'])
for n in (200,230,270,470):
    out.extend([f'namespace Size{n}', 'achates_class "Target" Target',
                'achates_node "Target" Node ("Target" Target)'])
    for i in range(n):
        name = 'Target' if i == 0 else 'Broken' if i == n-1 else 'Other'
        parent = 'Missing' if i == n-1 else 'java.lang.Object'
        out.append(f'def c{i} : Sem.Ir.Class := {{name := "{name}", super := "{parent}", kind := "final"}}')
    sources = []
    for start in range(0,n,256):
        part = f'part{start//256}'
        sources.append(part)
        items = ', '.join(f'c{i}' for i in range(start,min(start+256,n)))
        out.extend([f'def {part} : List Sem.Ir.Class := [{items}]',f'achates_tv_source {part}'])
    out.extend([f'def classes : List Sem.Ir.Class := List.flatten [{", ".join(sources)}]',
                'achates_tv_source classes', 'def doc : Sem.Ir.Doc := {classes := classes}',
                'achates_tv_source doc.classes', 'achates_tv_source ["Target"]'])
    sources.extend(['classes', 'doc.classes'])
    for name in ('java.lang.Object','Target','Other','Missing','Broken'):
        for src in sources:
            out.append(f'achates_tv_select {src} "{name}"')
        out.append(f'achates_tv_class_chain doc "{name}"')
    for name in ('java.lang.Object','Target','Other'):
        out.append(f'achates_tv_class_names doc "{name}"')
        out.append(f'achates_tv_class_node_member doc "{name}" "Target"')
    for name in ('java.lang.Object','Target'):
        out.append(f'achates_tv_class_fields doc "{name}"')
    for name in ('Missing','Broken'):
        out.append(f'achates_tv_subclass_prefix doc "{name}" "Target"')
    for name in ('Target','Other','Broken'):
        out.extend([f'achates_tv_subclass doc "{name}" "Target"',
                    f'achates_tv_any ["Target"] (PreparedDecoderTags.namePredicate "{name}")'])
    for src in sources:
        out.append(f'achates_tv_tags doc {src}')
        probe(f'{n}/exact/{src}',f'PreparedDecoderTags.prepare (mkConst ``doc) (← Elab.Term.elabTerm (← `(term| {src})) none) (mkStrLit "Target")')
        probe(f'{n}/node/{src}',f'PreparedDecoderTags.prepare (mkConst ``doc) (← Elab.Term.elabTerm (← `(term| {src})) none) (mkStrLit "Target") (← mkListLit (mkConst ``String) [mkStrLit "Target"])')
    for kind in ('Target','Node'):
        out.extend(['run_cmd liftTermElabM do',
            f'  let carrier ← Elab.Term.elabTerm (← `(term| Option {kind})) none',
            '  let absInst ← synthInstance (← mkAppM ``Sem.Abs #[carrier])',
            '  let ty ← mkAppM ``Sem.Ty.cls #[mkStrLit "Target"]',
            '  let (_, used) ← withHeartbeats do',
            '    discard <| TotalReader.build (mkConst ``doc) ty carrier absInst',
            f'  logInfo m!"DECODER {n}/{kind}/reader {{used / 1000}}"'])
    probe(f'{n}/scalar/reader', 'EntryGraph.scalarConstant (mkConst ``doc) (mkConst ``Sem.Ty.I) (mkStrLit "1")')
    out.append(f'end Size{n}')
Path('build/C2-T1n/DecoderBounds.lean').write_text('\n'.join(out)+'\n')
```

Save the following as `build/C2-T1n/scalar-call-bounds.py`:

```python
from pathlib import Path
out = ['import AchatesProof.Tv.Walk', 'import Lean.Util.Heartbeats',
       'open Lean Meta Elab Command AchatesProof.Tv', 'set_option maxRecDepth 16384']
for n in (200,230,270,470):
    out.extend([f'namespace Size{n}',
      'def callee : Sem.Ir.Method := {id := "C#callee(I)I", params := [{name := "x", ty := .I}], ret := {ty := .I}, body := [.ret (some (.load (.local "x")))]}',
      'def caller : Sem.Ir.Method := {id := "C#caller(I)I", params := [{name := "x", ty := .I}], ret := {ty := .I}, body := [.assign "r" (.call "C#callee(I)I" [.load (.local "x")]), .ret (some (.load (.local "r")))]}',
      'def calleeModel (x : JInt) : JResult JInt := .ok x',
      'def callerModel (x : JInt) : JResult JInt := do',
      '  let r ← calleeModel x', '  .ok r'])
    records = ['.lifted caller']
    for i in range(n-2):
        out.append(f'def c{i} : Sem.Ir.MethodRecord := .lifted {{id := "unrelated{i}"}}')
        records.append(f'c{i}')
    records.append('.lifted callee')
    sources = []
    for start in range(0,n,256):
        part = f'part{start//256}'
        sources.append(part)
        out.extend([f'def {part} : List Sem.Ir.MethodRecord := [{", ".join(records[start:start+256])}]',f'achates_tv_source {part}'])
    out.extend([f'def methods : List Sem.Ir.MethodRecord := List.flatten [{", ".join(sources)}]',
                'achates_tv_source methods', 'def doc : Sem.Ir.Doc := {methods := methods}',
                'achates_tv_source doc.methods'])
    sources.extend(['methods','doc.methods'])
    for id in ('C#caller(I)I','C#callee(I)I'):
        for src in sources: out.append(f'achates_tv_select {src} "{id}"')
    for label,call in [('lookup','Walk.preparedCallee (mkConst ``doc) "C#callee(I)I"'),
        ('both','do\n    let proof ← Walk.buildTyped (mkConst ``doc) (mkConst ``caller) (mkConst ``callerModel)\n    DocumentFacts.proof proof'),
        ('backward','do\n    let proof ← Walk.buildTypedBackward (mkConst ``doc) (mkConst ``caller) (mkConst ``callerModel)\n    DocumentFacts.proof proof')]:
        out.extend(['run_cmd liftTermElabM do',
                    f'  let (_, used) ← withHeartbeats do discard <| {call}',
                    f'  logInfo m!"SCALAR-CALL {n}/{label} {{used / 1000}}"'])
    out.append(f'end Size{n}')
Path('build/C2-T1n/ScalarCallBounds.lean').write_text('\n'.join(out)+'\n')
```

### Remaining integration boundary after decoding

Shared call-cycle preparation is next. In `Walk`, `helperDependencies`
currently inspects every member of `PartialFixpoint.EqnInfo.declNames` and
`helperOrder` constructs the component's helper order; `backwardMethods`
and `forwardMethods` construct its induction data in the theorem. In
`ReferenceWalk.recursiveCertificate`, the current root-index lookup,
function/type/motive arrays, induction-step assembly and used-member masks
also concern the whole recursive model block. These are specific audit
sites, not a claim that the first member command can run the old builders.
The stage design still has to separate per-member facts, bounded joins and
final named consumers under decision C2-T1m item 1(a). Per-method/reached
body proofs remain separate from shared metadata; the existing conditional
cycle probe is evidence for investigating that split, not a narrowed cycle
acceptance or a new C2-T1m item 1(d) stop.

After that, `TvEmitter` must write the complete explicit schedule before
helpers/theorems: source nodes, per-record metadata and visits/completions,
first-match selections, activation/selected/sparse parts, read inventories,
static coverage/selections, word scans/search/completion, class stages,
tags and these decoder fallback predicates. No production emitter schedule
was added in this checkpoint. All original full bound/shape probes, the
six-unit `tv`, fixture/check/patch/set acceptance, allowed `Tv.lean` goldens,
the prover's separate session, the final lane-T gate and review remain.
The impact grep still selects 28 sets / 71 files; its nonrecursive glob
also reports directories and exits 2 as previously recorded. No set has
been run or classified red in this checkpoint, and none was edited.

### Continued expression audit: concrete next reader gap

`ReferenceEval.expression` falls through to `successful term` for an
ordinary IR constant expression. The outer query is `Sem.evalE doc state e`;
it does not syntactically contain the recognized `zero`/`findClass` metadata
constants. Consequently `ClassFacts.value` and `refl` can weak-head-reduce
this outer wrapper before the named class selection is consulted. This is
a capacity/construction gap, not an incorrect equation.

The local probe below registers `doc.classes` but prepares no class
selection; `ReferenceEval.expression` still produces the class-null value,
and naming its proof with the exact expected `evalE = some value` type
passes the kernel. Command:

```sh
bash scripts/lake.sh env lean ../build/C2-T1n/ClassNullAudit.lean
```

Decisive line: `CLASS-NULL-AUDIT Sem.Val.ref none`. Unlike a scalar static
record of IR-spec 2.7, an ordinary class-null IR expression is supported.
Do not apply the static-kind rejection to this valid form. The next step
is an explicit registered constant-expression branch that obtains a named
class selection before reducing class-null evaluation, using a generic
`evalConst`/`evalE` transport; primitive/array/unsupported literals retain
their own semantics and record-local checks. Test missing selections and
constant-size readers through the bounded class source. Then continue the
shared call-cycle work and full emitter schedule above. No new writer form,
executable/checker/promise change or C2-T1m item 1(d) stop is needed or
claimed by this observation.

Probe source, under `build/C2-T1n/ClassNullAudit.lean`:

```lean
import AchatesProof.Tv.ReferenceEval
open Lean Meta Elab Command AchatesProof.Tv
namespace ClassNullAudit
def classes : List Sem.Ir.Class := [{name := "C", kind := "final"}]
def doc : Sem.Ir.Doc := {classes := classes}
achates_tv_source classes
achates_tv_source doc.classes
run_cmd liftTermElabM do
  let e ← Elab.Term.elabTerm (← `(term| (Sem.Ir.Expr.const (.cls "C") "null"))) none
  let state ← Elab.Term.elabTerm (← `(term| ({} : Sem.St))) none
  let (value, proof) ← ReferenceEval.expression (mkConst ``doc) state e none {}
  let query ← mkAppM ``Sem.evalE #[mkConst ``doc, state, e]
  let expected ← mkEq query (← mkAppM ``Option.some #[value])
  discard <| DocumentFacts.proof (mkExpectedPropHint proof expected)
  logInfo m!"CLASS-NULL-AUDIT {value}"
end ClassNullAudit
```

### Final-source library and inner-loop result

`bash scripts/lake.sh build AchatesProof` exits 0 (359 jobs), on all final
product/test sources of this checkpoint. It retains the same four caught
`Error: index out of bounds` traces inside one informational message at
`Tests.lean:4519`, as at the preceding checkpoints. There is no failed Lake
job. No product or module-test source changed after this full build.

`make t0` exits 0: every step ok, wall 20.3 s, CPU/judged 47.4 s,
factor 1.00, share 240 CPU s. It needed no cold-Gradle recovery and had no
MutationNativeTrace stop or out-of-task failure. The normal hook still
decides the commit. `HEAD..main` remains empty; no merge is needed.

Clarification from this audit: `ClassFacts.metadataArity` already recognizes
syntactic `Sem.zero` and `Sem.accepts` queries. The remaining gap is an
outer `evalConst`/`evalE` wrapper before those inner operations are exposed;
the earlier decoding-audit shorthand must not be read as saying the two
inner functions are wholly unrecognized. Inspected the pinned
`Lean/Util/CollectAxioms.lean`: `collectAxioms` follows kernel-checked
constant dependencies and imported dependency summaries. The scalar-call
test audits name a checked proof first and admit only the three standard
axiom names; this is an audit, never justification of a computed equation.

### Checker result and committed resumption boundary

`bash scripts/tv-check.sh --self-test` exits 0, including its wrapper.
Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The final statement/kernel refusals are the wrapper's expected passing
plants. Repeated library summaries reuse the same final 359-job source
state. No checker, script, option or build configuration changed. No new
writer form or C2-T1m item 1(d) stop occurred. The subject ends
` (resume)`; the concrete next step is the ordinary class-null expression
branch above, then shared call-cycle preparation and the complete emitter
schedule. No prover, gate, review, full bound/shape, real-size or Done
handoff is claimed.

Local evidence remains outside git, under `build/C2-T1n/`. The two
bound-diagnostic generators and the class-null audit are reproduced above.

| File | Bytes | SHA-256 |
|---|---:|---|
| decoder-tests-final.log | 1,637 | `df635d3ca02a3d507a018ca6ab66b3e67f5f9d715831c9df7653e302daf54d1a` |
| decoder-axioms.log | 293 | `1c3fb63381eed64485913d4d1bca01da8f8b04c3fcac76a40bc71909ebeea3d4` |
| decoder-bounds.py | 3,436 | `f217bc3d1575c6196d8f5d6e7ef921f7644b122b5b1e77bbb805306615010d7f` |
| decoder-bounds.log | 1,168 | `d78f5770468b0cf51a451ecf4cf3e77e73a0009cd7fb63eb51ba06daccd6564b` |
| scalar-call-bounds.py | 2,374 | `8d6dec6c428d5757aa464f84439a1d5ae8facee39b07cc5b8a369ea266288c80` |
| scalar-call-bounds.log | 316 | `942e07e6395f5f35e045d8a3e28d74235b03ce46212b7a66b2be372fa62d2a10` |
| class-null-audit.log | 34 | `e04f2f142d59b693f0460c8c54cf2ba6273887f0578c4ba3c09e58ee4b1fb7af` |
| decoder-library-build.log | 108,420 | `e78937339310daf3fac48fe1da1243ca3f8794add0ded75c4db649879a54abaf` |
| decoder-checker-selftest.log | 434,318 | `0664c860c0c940f92a3a01fb9078af840e98bce2b7f44b2a98115b13cbb844f9` |
| decoder-t0.log | 2,559 | `e4ff8d38e5503b37358c1a4ab8e5cf9e2b836d5a9dd8cc464320f798d754d9f6` |

## Class-null expression resumption: design before code

Resumed at `221f26dbd`. `HEAD..main` is empty and the first-parent
`Merge C2-T1s` check succeeds; no merge is needed. Read the task, binding
rules, C2-T1s form, C2-T1m item 1 and C2-T1r items 1 to 3 again.

An ordinary `Sem.Ir.Expr.const (.cls name) text` must retain its valid
null semantics (IR-spec 3.2), unlike the malformed scalar-static record of
IR-spec 2.7. Add a generic library transport from a checked
`Sem.findClass doc name = selected` to the evaluator equation, with an
RHS that contains only the literal text and `selected.isSome`. For any
registered document field, the expression reader requires the exact class
root and its exact named first-match selection before reducing that RHS.
It calls `SourceSelect.get` directly; a warmed legacy `ClassFacts` or
`DocumentFacts` equation cannot authorize missing preparation. No ancestry,
class kind or field information is required by `Sem.zero`. Absence is
represented by the prepared `none` selection and remains an undefined
expression. Primitive, array and unsupported constants keep their existing
record-local evaluation. Unregistered handwritten documents keep their
legacy route.

The transport's kernel proof is generic in the document and selected row.
One expression consumer reads one literal and one named selection, with
no class enumeration, and adds only the existing auxiliary lemma kind.
Test duplicate names (the first row, of any kind, suffices), Unicode,
absence, aliases, malformed literals and kinds, exact document/name
isolation, partial schedules and warm legacy equations. Probe the same
200/230/270/470 class-source sizes with 256-record leaves and explicit
selection joins; these are closed-stage diagnostics, not full acceptance.
Then audit the component-wide sites recorded above before adding the
production schedule. No new writer form or C2-T1m item 1(d) stop is found.

### Component preparation: first member stage, before code

Inspected pinned Lean
`Lean/Elab/PreDefinition/PartialFixpoint/Eqns.lean:17-45`: each member's
`EqnInfo` retains its own predefinition `type` and `value`, with the
shared `declNames`, `declNameNonRec` and fixed-parameter permutations.
`declNameNonRec` is the generated block's unique anchor. A command given
one member and its explicit index can check `declNames[index]` without
searching the block. `getUsedConstants` visits that member's body only.
For each mentioned constant, its equation metadata identifies membership
by the anchor, without constructing a map of every block member.

The first component layer will have two explicit commands:
`achates_tv_component_member doc model index` reads one model's type and
parameter names and checks the explicit index;
`achates_tv_component_dependencies doc model` reads that member's own body
and the already registered rows for its recursive references. It stores
only their indices, in declaration order, instead of a full component
Boolean mask. Missing member/index/dependency facts refuse with reason
codes. Cache keys include the exact document and exact model constant
(including universe levels); an equal document alias does not authorize
reuse. These meta-level records assert no semantic equality; eventual
proofs remain checked by the kernel. No declaration of another kind is
added. A repeated command uses the exact existing row.

Registered `Walk` and `ReferenceWalk` consumers will use these rows for
root indices, parameter names and sparse used-member indices. No first
consumer may discover a missing row by scanning the block. Legacy
handwritten inputs retain their previous discovery. This removes the
repeated block scan for each member's used mask; it does not yet stage
the complete helper order or induction assembly. The current builders'
whole arrays of functions, instantiated types, motives, admissibility,
steps and trivial unreached members, and their final induction application
still require separate bounded stages. `helperDependencies`/`helperOrder`
also require an explicit scope/order interface rather than rebuilding
the entire dependency array at the first loop. These remain the next
boundary, not acceptance claimed by adding sparse rows.

The actual thirty-member probe exposed a scheduling detail: Funs declares
`f0,f1,f10,...` lexically, while Lean's `EqnInfo.declNames` is
`f0,f1,f2,...,f29`. Pinned `PreDefinition/Main.lean:36-52` splits
predefinitions by `SCC.scc`; source order is not an index contract. The
initial probe's lexical indices were correctly refused (`tv.component.index`).
Do not copy that assumption into the emitter. Add bounded `_at` variants
of the two commands: an anchor model and one numeric index select exactly
one `declNames[index]`, then use the same checked member/dependency
registration. No component enumeration is hidden in these commands. A
schedule may use either exact member/index pairs or indexed anchor steps.
This reads existing Lean metadata, requires no source-writer change, and
adds no declaration kind. The corrected diagnostic uses the actual indices
from an unmeasured diagnostic dump; it is not a relaxation of the checks.

### Implemented constant-expression and component-member contracts

`ReferenceEval.const_class_selected` transports the prepared class lookup
to the exact `evalE` equation; the document remains an opaque parameter.
`classConstant` obtains `Source.get` and `SourceSelect.get` before reducing
the record-local RHS. The registered path includes partially scheduled
method/constant-only documents, which refuse a missing class root. It
never uses a cached legacy `zero` equation as a substitute for selection.
The ordinary unregistered route remains available. The tests also check
that `Sem.Ty.arrayShape` admits primitive leaves only: an array with a
class/void leaf is undefined, while nested primitive arrays retain null.
IR-spec 3.2's constant row and `Sem/Eval.lean:129-133` were read together
with `Sem/State.lean:170-178,207-215`.

`PreparedComponent` implements the per-member and per-dependency APIs and
commands above, including `_at` forms. `Walk` now consumes the registered
root index, member parameter names/types and sparse dependency arrays in
its scalar method and loop induction builders. `ReferenceWalk` consumes
the same registered root/type/count/dependency facts in its recursive
certificate and loop builders. Neither registered used-mask reader
reconstructs a full block mask or scans all declaration names to find a
member. Their context-bound approximant/IH arrays still exist and are
explicitly part of the remaining induction staging work.

Pinned Lean `Util/FoldConsts.lean:18-60` confirms that
`Expr.getUsedConstants` visits constants occurring in the supplied
expression once, without opening their definitions; both its array and
set forms share that traversal. The preparation visits only the named
member's original body. A dependency in another block is ignored; a
dependency in this block requires that exact document/model/level row
already registered. The type cache is instantiated with the real model's
universe levels. An applied model, open document, wrong index, missing
metadata or missing row refuses. Source keys are exact, so another
definition of the same document does not share its rows.

The focused test command exits 0 (237 jobs):

```sh
bash scripts/lake.sh build AchatesProof.Tv.PreparedComponentTests \
  AchatesProof.Tv.PreparedConstantExprTests \
  AchatesProof.Tv.PreparedScalarCallTests AchatesProof.Tv.ReferenceWalk
```

`PreparedConstantExprTests` covers ordinary class-null expressions,
Unicode, duplicated class names, aliases, an arbitrary state, prepared
absence, missing selections/roots, exact document/name isolation, warm
legacy equations, primitive limits, malformed literals/kinds and array
shapes. `PreparedComponentTests` covers a recursive pair with permuted
fixed arguments in both proof directions at both entries, warm legacy
construction, missing/cached/wrong index and dependency rows, the `_at`
forms, self/multiple/cross-block references, explicit universe levels,
and open/applied refusals. Both test audit helpers force a fresh
synchronous `mkAuxLemma` check, even for a previously cached proposition,
then admit only `propext`, `Classical.choice` and `Quot.sound`.

### Closed-stage diagnostics (not whole bound/shape acceptance)

`bash scripts/lake.sh env lean ../build/C2-T1n/ClassNullBounds.lean` exits 0.
Each class source consists of 256-record leaves, named flatten parents
and the document link; it prepares each target selection bottom-up. The
reader phase calls `ReferenceEval.expression` and names its exact
`evalE = some value` proof. Axiom collection is outside the heartbeat
measurement: it follows already checked dependency declarations and is
not part of constructing the reader proof. The initial combined timing
incorrectly included that audit, so only the separated counts below
measure the reader. No limit or option was changed.

| Classes | Largest selection leaf | Selection parent | Document link | Reader + exact kernel proof |
|---:|---:|---:|---:|---:|
| 200 | 6,731 | 9 | 3 | 76 |
| 230 | 7,511 | 9 | 3 | 74 |
| 270 | 8,389 | 12 | 3 | 74 |
| 470 | 8,249 | 12 | 3 | 74 |

Counts are rounded up from `withHeartbeats`' raw thousandths. The changing
leaf cost is bounded by the fixed 256-record leaf, and the named consumer
remains independent of unrelated class records. All named proof audits
use only the standard axioms. This does not claim to cover the original
complete method/class/expected-word probes.

`bash scripts/lake.sh -C build/C2-T1n/cycle30/pkg env lean ComponentProbe.lean`
exits 0 on the original cycle of thirty. Its ninety lines report one
member, dependency and reader phase for each member. Every phase reports
1 heartbeat (`raw / 1000`, hence each is below 2), with zero errors. Each
dependency is checked against the expected successor in that exact
cycle. The member and dependency phases use `prepareMemberAt` and
`prepareDependenciesAt` at indices 0 to 29, anchored at `rv.Gap.f0`; every
phase is its own command/default count. The reader phase gets the row,
checks its index and consumes its type, parameter names and sparse
indices. This is shared-metadata evidence only, not a completed cycle
theorem or the task's full cycle acceptance.

### Next integration boundary after sparse component rows

The class-null gap is closed. Next: stage helper scopes and dependency
order joins (`Walk.helperDependencies`, `helperOrder`, `forwardMutual`
and `forwardMethodStep`), then the complete component induction data and
proof assembly (`Walk.mutualLoop`, `backwardMethods`, `forwardMethods`;
`ReferenceWalk`'s loop builder and `recursiveCertificate`). Their remaining
full arrays, index maps, motive/admissibility/step construction, trivial
unreached members and final induction application are not bounded merely
by having named type/dependency rows. Preparation must split those
operations too. The body walks' actual method/reached-program work
remains separate. No measurement supports a component-own-cost stop, and
none is claimed.

Then the full explicit `TvEmitter` schedule remains: source decomposition,
record/metadata visits and completion, selections, activation/selected
and sparse parts, read inventory, static coverage/selections, word
scan/search/completion, class/tree/tag predicates, the class-null
selections and these component stages, before helpers/theorems. Original
full bound/shape and expected-word probes, six-unit `tv`, fixture/check/
patch/set acceptance, allowed `Tv.lean` goldens, prover, the one final
lane-T gate and review remain. No production emitter schedule or golden
was changed here. The task is still active and the final subject uses
` (resume)`, with this next step under its STATUS line.

### Inner-loop result and selected sets

`make t0` exits 0: every step ok, wall 21.1 s, CPU/judged 53.7 s,
factor 1.00, share 240 CPU s. It needed no cold-Gradle recovery and had
no MutationNativeTrace stop or out-of-task failure. The normal hook
still decides the commit. The final focused tests also pass after their
audit helpers were changed to force fresh kernel checks (237 jobs).

The task's exact impact grep was run again, with filenames in
`build/C2-T1n/class-null-component-impact-files.txt` and its diagnostics in
`class-null-component-impact-grep-errors.log`. It still selects 71 files
in 28 sets. Its nonrecursive `tools/*` glob names 40 directories, so
`grep` exits 2 as at the earlier checkpoints; these are filename-selection
diagnostics, not failed set verdicts. No impacted set was executed, made
red or edited here. All selected shallow/deep commands remain before
the task's final gate.

Static evidence (raw files stay under `build/C2-T1n/`):

| File | Bytes | SHA-256 |
|---|---:|---|
| prepared-expression-component.log | 176 | `e72408379d38d8f8197b39b3792bf7a6004753489d5ba5a3dee6e82f2b7a1121` |
| class-null-bounds.log | 683 | `a33b5cb295e6b3c9f4b9fc427dd98417810b2f4f90bcd8f62374afc2f369d4d8` |
| component-cycle30.log | 2,850 | `a62eb9dc683c20f38ebdcd21d0dbd077b89d833aa685456dc5cf5e767b51ddec` |
| component-cycle30-names.log | 610 | `3b83b36bd2b3d791a5e7b7ea421dd9f0170e70ecf136fd2dfedc8f9fec25a753` |
| class-null-component-t0.log | 2,559 | `55edf68a5496bdc01f4399d428a440c53cb21a63d6275ef0f002ef3c5927b502` |
| class-null-component-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| class-null-component-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |

### Final-source full-library result

`bash scripts/lake.sh build AchatesProof` exits 0, all 362 jobs. It
retains the same four caught `Error: index out of bounds` traces inside
one informational message at `Tests.lean:4519`; no Lake job failed.
The final cached full-library invocation, after the test audit helpers'
fresh-check change, also exits 0 (362 jobs). No product or test source
changed after that final build.

| File | Bytes | SHA-256 |
|---|---:|---|
| class-null-component-full-library.log | 107,880 | `ebb693bc2dae12e01a14c3102391892686345c2d855d076fe5f2fa28458fddaf` |
| class-null-component-final-library.log | 107,611 | `65f729d316f7e6a91f029e6f2d40af09ed4542aac79abc6600a6dc0c37c697aa` |

### Checker result and committed resumption boundary

`bash scripts/tv-check.sh --self-test` exits 0, including its wrapper.
Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The last kernel/statement refusals are the wrapper's expected passing
plants. Its full-library summaries reuse the same final 362-job source
state. No checker, script, option or build configuration changed.

`build/C2-T1n/class-null-component-tv-check.log`: 434,318 bytes,
SHA-256 `99916d9895711d0cbcc03319f80c044c3e18222e522ab992a2969d2662c69746`.

The worktree remains `C2-T1n`; `HEAD..main` is empty and no merge is
needed. No fixture, golden, promise, executable semantics or IR writer
changed. No new writer form or C2-T1m item 1(d) stop occurred. The normal
commit hook is required; no bypass is used. The last subject ends
` (resume)`. The next step is the helper-order and complete component
induction staging above, then the full emitter schedule. All full
bound/shape/real-size acceptance, prover, final lane-T gate and review
remain; no handoff or Done status is claimed.


## Helper-order resumption: design before code

Resumed from `0bcdcd329`, lane S1, cores 12 to 15, 16 GB. `HEAD..main`
is empty; the first-parent `Merge C2-T1s` check succeeds. Decisions C2-T1m
item 1 and C2-T1r items 1 to 3, both task entries and the binding rules were
read again. The writer's bounded parts and the expected-word design above
remain the contract. No additional writer form is needed by this stage.

`Walk.forwardRegions` and `forwardMethodStep` still call `helperDependencies`
over every member and `helperOrder` with a full-component marks array.
Their replacement for a registered source will be `PreparedHelperOrder`:
one explicit scope row per member and one immutable traversal event per
command. A scope distinguishes a non-region member, a method-level region,
and a region belonging to one exact loop-root constant. Dependencies still
come from the already prepared sparse member row. The command never
reconstructs the graph or discovers a missing row. Scope annotations are
construction data; checked backward program points verify their own scope,
and the forward consumer checks each region against those program points.
They assert no semantic theorem and cannot substitute for kernel checking.

The commands are `achates_tv_helper_scope doc member <kind> [loopRoot]`,
`achates_tv_helper_order_begin doc root <mode>`,
`achates_tv_helper_order_step doc root <mode> <stage>`, and
`achates_tv_helper_order_finish doc root <mode> <stage>`. Kinds are
`excluded`, `method`, `loop`; order modes are `all`, `method`, `loop`.
`all` preserves the existing unfiltered standalone loop path. The emitter
will schedule scopes after member/dependency preparation, then order steps
before helpers or theorems. A stage is indexed explicitly; replaying it is
idempotent. It reads its immediate predecessor, not a chain of predecessors.
The anchor/index member form remains available to the emitter when Lean
reorders the source block into SCC order.

Begin seeds only the root. A step handles one enter/exit event: an enter
reads that member's sparse edges and the scope rows of its own references,
with the root edge removed; an exit closes one vertex and prepends its
index to a reverse order. Already finished vertices are skipped in one
step; a gray non-root vertex refuses with a reason code. The pending list
and visited trie are persistent, so saving an immutable state never copies
a whole component array. After the last event, each further step moves
one reverse-order cell to the final forward list. Finish checks empty
pending/reverse lists and publishes the final list by pointer, without
reversing or enumerating it. One command thus names one member and its
own edges, or one already prepared order cell, independent of unrelated
members. Missing states, scopes, dependencies and unfinished traversals
refuse. Keys include exact document, root with universe levels, mode and
stage; no alias authorizes a hit.

The registered reader fetches that order; it does not compute dependency
arrays, allocate component marks, filter a component, sort a graph or
reverse a list. It visits only the prepared reached regions needed to
build the method's actual proof, checking their actual scope by name.
Legacy unscheduled inputs keep the current discovery. Only meta-level
closed construction data are added: no new package declaration kind,
option, executable semantics or statement. Full component motives,
admissibility, steps and final induction assembly are still a separate
boundary after this stage, followed by the production emitter schedule
and all original acceptance items.

Pinned Lean v4.34.1 source inspected: `Lean/Data/PersistentHashMap.lean`
(the hash-trie insert/find interface) and `Lean/Data/PersistentArray.lean`
(32-way path copying, but a large-tail fallback). This design uses a
persistent hash trie for marks and linked lists for both order phases;
it does not use a saved mutable array whose copy grows at each stage.
The cache's append-only, synchronous environment replay in
`ClosedMetadata.lean` keeps each explicitly indexed state branch-local.


### Cache-index correction found during helper-stage review

The traversal's marks were persistent, but `ClosedMetadata.Cache.values`
still used `Std.HashMap`. Pinned
`Std/Data/DHashMap/Internal/Defs.lean:195-236` explicitly expands that map
by visiting every old bucket when capacity grows. Therefore an otherwise
bounded preparation command could still pay for unrelated cached rows.
Change this shared meta-only index to `Lean.PersistentHashMap`, using its
`find?` interface; retain exact `Expr` keys, first-insert behavior,
synchronous branch-local replay, the recent-key delta and open-key refusal.
No semantic fact or proof is changed. The existing across-declaration,
exact-document and open-query cache regressions apply, as do the staged
reader tests. Rerun the closed-stage diagnostics and full library on this
final source; the earlier diagnostic is provisional until that rerun.


### Implemented helper-order contracts and focused validation

`PreparedHelperOrder.lean` implements the scope rows, three order modes,
immutable numbered states and explicit completion described above. An
enter reads only one member's prepared sparse dependency row, looking up
the scope of its own references when scoped filtering is requested. The
root edge is always omitted. Each exit marks one vertex finished; a
separate one-cell step finalizes each reversed order entry. A shared DAG
suffix is emitted only once, and a remaining non-root cycle is refused
(`tv.helper.order.cycle`). Finish refuses either unfinished phase and never
drains it. A repeated successful step and a repeated matching scope are
idempotent; conflicting scopes refuse. Missing scope, order, state or
dependency rows never trigger discovery. The exact document, root constant
and its universe levels, mode and stage are part of the cache keys.

Registered `Walk.forwardRegions` and `forwardMethodStep` now use
`regionOrder`'s prepared path. The legacy dependency-array and DFS builders
are reached only by an unscheduled document. `forwardRegion` walks the
prepared list to build the actual reached-region proofs, checking each
scoped member against the backward walk's program-point map. Backward
`recordRegion` also checks its annotation at the actual program point.
Forward helper constants retain the root's actual universe levels.
Standalone unfiltered loops use `all` mode and require no scope filtering;
checked method-entry and loop-entry forward scopes use `method` and
`loop`, respectively. No command adds a semantic assumption or bypasses
kernel checking. The new command data add no declaration kind to `Tv`.

The focused command passes (90 jobs):

```sh
taskset -c 12-15 bash scripts/lake.sh build \
  AchatesProof.Tv.PreparedHelperOrderTests \
  AchatesProof.Tv.PreparedComponentTests
```

Tests cover the command syntax and repeat behavior, missing and unfinished
stages, missing/conflicting/incorrect scopes at the actual backward program
point, a remaining cycle, cross-block loop ownership, exact document and
mode isolation, explicit universe levels and open-query refusal. A diamond
checks finished-vertex reuse and dependency-before-user order. Fresh
synchronous kernel checks admit only `propext`, `Classical.choice` and
`Quot.sound` for both scalar proof directions of a method-level join, a
standalone loop with permuted fixed arguments, and a method/loop/join
sharing one SCC. The recursive pair tests retain both entries and their
permuted arguments. Legacy proofs warmed before source registration cannot
satisfy missing scheduled facts. These are module tests, not changes to
any verdict or reviewer fixture.


### Reproducing the helper-order bound diagnostic

The diagnostic imports the actual original thirty-member cycle's `Funs`
and `Ir` under `build/C2-T1n/cycle30/pkg` (the earlier baseline's package,
176 document records). It repeats the preparation under distinct exact
documents at the task's 200/230/270/470 counts, with unrelated method
records repeated and writer-form literal leaves of at most 256 records.
Those synthetic documents measure only independence from unrelated source
records; they are not semantic acceptance packages. No source bound,
option, heartbeat count, generator count or test fixture is changed.

`build/C2-T1n/write-helper-order-probe.py` generates
`cycle30/pkg/HelperOrderProbe.lean`. Its structure is:

1. Import `AchatesProof.Tv.PreparedHelperOrder`, `Funs`, `Ir`; open
   `Lean Meta Elab Command AchatesProof.Tv`.
2. For the original document and each fixed count, use `achates_tv_source`
   on every literal part, then on `<doc>.methods`. At 270/470 the document
   field is `List.flatten [ms0, ms1]`; the leaves contain repeated
   `Ir.«#method0»`. At 200/230 it is one literal in the field.
3. For explicit indices 0 through 29, prepare each member with
   `achates_tv_component_member_at <doc> rv.Gap.f0 <index>`, then each
   dependency row with `achates_tv_component_dependencies_at`.
4. In separate `run_cmd liftTermElabM` declarations, measure one
   `PreparedComponent.modelAt` and `PreparedHelperOrder.prepareScope`
   with `.excluded`, per index, using `withHeartbeats` and reporting
   integer `hb / 1000` as `HELPER <count> scope <index> <heartbeats>`.
5. Similarly measure `prepareBegin`, each explicit `prepareStep`,
   `prepareFinish`, and `get`, for root `rv.Gap.f0`. `all` mode takes 89
   steps: 30 unique enters, 30 exits, 29 final-order cells. `method` mode
   takes two: enter and exit of the root, whose successor is excluded.
   One declaration measures one operation; no heartbeat counter is reset
   inside an operation.
6. Outside the measured readers, assert that `all` yields
   `(List.range 30).tail.reverse` and that `method` is empty. These checks
   enumerate only the diagnostic output, not a production reader.

The exact run is:

```sh
python3 build/C2-T1n/write-helper-order-probe.py
taskset -c 12-15 bash scripts/lake.sh \
  -C build/C2-T1n/cycle30/pkg env lean HelperOrderProbe.lean \
  > build/C2-T1n/helper-order-persistent-bounds.log 2>&1
```

This is closed-stage metadata evidence. Complete cycle induction, the
original shape/expected-word probes and the real six-unit acceptance
remain outstanding.


The helper-order tests also exercise rollback of an imported cache
extension and its subsequent command replay. Pinned
`Lean/MonadEnv.lean:22-54` was inspected: `withEnv` and
`withoutModifyingEnv` restore the original environment in a `finally`
clause. An initial standalone cache-test draft tried to register its own
`initialize` extension and evaluate it in the same module; Lean refuses
that initializer. The final test instead uses the actual imported helper
extension, adds one real scope inside `withoutModifyingEnv`, verifies the
row there, then requires `tv.helper.scope.unprepared` after rollback in
the next declaration. Exact-alias, duplicate/conflicting preparation and
open-query behavior are covered through the same public helper interface.


### Final-source helper-order diagnostic result

The persistent-index diagnostic exits 0. All 635 measured operations
finish at the default count; the two exact output assertions pass for
each document. Reported whole-heartbeat maxima (`hb / 1000`):

| Document records | Excluded scope | Begin | All-order step | Method-order step | Finish | Reader |
|---|---:|---:|---:|---:|---:|---:|
| original, 176 | 1 | 1 | 2 | 3 | 1 | 0 |
| 200 | 1 | 1 | 2 | 3 | 1 | 0 |
| 230 | 1 | 1 | 2 | 3 | 1 | 0 |
| 270 | 1 | 1 | 2 | 3 | 1 | 0 |
| 470 | 1 | 1 | 2 | 3 | 1 | 0 |

Zero means below one reported heartbeat; a reported maximum of three is
below four. Each row contains 30 excluded-scope commands, the 89 all-order
steps and two method-order steps, plus their starts, completions and
readers. The all-order result contains exactly the 29 reached non-root
members in dependency order, and the scoped method order is empty. No
complete thirty-member semantic proof is claimed by this metadata check.

### Remaining integration boundary after helper ordering

Helper scope and dependency-order construction is now staged. Next is
complete component induction construction: `Walk.mutualLoop`,
`backwardMethods`, `forwardMethods`, and `ReferenceWalk`'s loop builder
and `recursiveCertificate`. Full function/index/type/motive/admissibility/
step arrays, unused-member closure and final induction application still
need a bounded construction. The actual method/reached-program body
walks remain distinct from these shared facts. No measurement establishes
a component-own-cost stop, and no such stop is claimed here.

Then the emitter still needs the complete explicit schedule before helpers
and theorems: source decomposition, metadata visits/completions,
selections, activation and sparse selected parts, read inventories,
static/word/class/tree/tag stages, constant/class-null selections, and
the component and helper-order stages. Production currently retains its
legacy schedule. All original full bound/shape/expected-word probes,
real six-unit `tv`, fixture/check/patch/set acceptance, permitted
`Tv.lean` goldens, prover regeneration, final lane-T gate and review remain.
No acceptance item has been narrowed and no final review is requested at
this checkpoint. The final subject uses ` (resume)`.


### Inner-loop and impact selection at this checkpoint

`taskset -c 12-15 make t0` exits 0: every step is ok, wall 21.4 s,
CPU/judged 53.9 s, factor 1.00, share 240 CPU s. It needed no cold-Gradle
recovery and reported no MutationNativeTrace stop or outside-task failure.
The normal pre-commit hook still decides the commit.

The task's exact impact grep was run again, with filenames in
`build/C2-T1n/helper-order-impact-files.txt` and diagnostics in
`helper-order-impact-grep-errors.log`: 71 files in 28 sets. Its nonrecursive
`tools/*` glob still names directories, so the command exits 2 as at the
previous checkpoints. These are filename-selection diagnostics, not failed
set verdicts. No selected set was run, classified red or edited here; all
selected shallow/deep commands remain before the final gate.


### Final-source full-library result

`taskset -c 12-15 bash scripts/lake.sh build AchatesProof` exits 0,
all 364 jobs, on the final persistent-index source and the rollback test.
The final build freshly checks both new helper/component test modules.
It retains the same four caught `Error: index out of bounds` traces within
one informational message at `Tests.lean:4519`; no Lake job failed.
The earlier pre-index full build also passed all 364 jobs. No Lean product
or test source changed after the final full build.


### Checker result, raw evidence and committed resumption boundary

`taskset -c 12-15 bash scripts/tv-check.sh --self-test` exits 0,
including the wrapper. Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The final refusal lines are the wrapper's expected passing plants.
Both library builds it invokes reuse the same final source. No checker,
script, option, executable semantics, IR writer or build configuration
changed. `HEAD..main` remains empty; no merge is needed. No fixture or
golden changed, no new writer form was needed, and no C2-T1m item 1(d)
stop occurred. The final subject ends ` (resume)`; the next step is the
complete component induction construction above. No prover/review/Done
handoff is claimed. The normal commit hook is required and is not bypassed.

Raw files remain under `build/C2-T1n/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| helper-order-persistent-bounds.log | 15,985 | `d7ec83c0ba9ebabeb434b681128e1c3f271ce7ccd3bd2196397bbb3a9e95f396` |
| helper-order-persistent-library.log | 114,872 | `32dfcabcccc10df6d2fe11b71e2de58ac55513bebd3c9b52fe10fe47df166515` |
| helper-order-tv-check.log | 434,318 | `9b54f7834a372e44b23d8bc76e1e575ab1f142092d808f1a275f3ee115bcbad5` |
| helper-order-t0.log | 2,559 | `c10e08052183182b37499a6b3d7ea39ac5e753d392c69e4e9b6d82be3a0e9b03` |
| helper-order-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| helper-order-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| write-helper-order-probe.py | 2,641 | `d6883c065fddd15bc51bbbde501aba8c108bbf863b4a48ea021d6c9ec3a89d9f` |


## Component induction resumption: closed row design before code

Starting from `af5f68747`, the tree is clean and `HEAD..main` is empty;
`Merge C2-T1s` is on main's first-parent line. The source contract remains
the writer's bounded literals and flatten parts, with no new writer form.
All initial measurements and acceptance sizes remain as recorded above.

The five induction builders currently copy the component function/index/
parameter arrays and instantiate all member types inside a method proof.
Prepare these closed facts one member per command. A numbered layout
prefix contains persistent index/name tries and a count, not mutable arrays
that a saved environment would copy. Begin reads one prepared anchor;
a member step reads one explicit checked member, its permutation, type and
parameter list; finish checks the count and publishes the tries by pointer.
A completed layout is shared by the block's exact anchor with its actual
universe levels, under the exact document key. Missing, incomplete or
out-of-order layouts refuse, with no reader discovery for registered source.
Unregistered handwritten documents retain legacy discovery.

Each row carries its closed model/type/parameter/permutation data and a
varying-type family abstracted over precisely the fixed parameters. Reading
one type instantiates that row's family with the current fixed arguments;
it never maps the block. Also prepare that row's trivial motive and its
standard admissibility certificate, generalized over the fixed parameters,
for eventual unused-member closure. Fixed arguments can be permuted and
universe dependent: do not erase or specialize them. Open keys/values are
refused. No new declaration kind or semantic assumption is introduced.

Scalar mutual loops/backward methods and reference loops/recursive methods
will retrieve function, type and name-index rows through this layout.
Contextual motives, admissibility, step goals, unreachable closure and final
induction assembly must still be separated from this closed layer. Forward
method induction over checked associations likewise remains a boundary.
This checkpoint does not assert complete component acceptance. After that
boundary comes the full emitter schedule, original shape/word bounds, six
units, no-regression/patch/set acceptance, permitted Tv goldens, the prover,
the final lane-T gate and review; nothing is narrowed.

Pinned Lean v4.34.1 source inspected: `Lean/Elab/PreDefinition/FixedParams.lean`
(`FixedParamPerm` picking/building/instantiateForall), `Lean/Meta/Basic.lean`
and the existing `Induction.admissibleType`/`admissible_const_true` use.
The type family must retain each member's own permutation and universe
levels; a block's source declaration order is not its fixed-point SCC order.


The scalar builders also allocate component-length optional approximant/IH
arrays at every reached member and scan those arrays to discover the used
edges, even though each member already has its prepared sparse dependency
row. Replace these temporary tables with persistent Nat-keyed tries and
iterate the member's explicit used indices. This changes no motive, step
or association: the same declared used order supplies the same local
approximants and IHs. Root-edge handling and closure requirements remain.
Reference recursion's public frames still carry arrays and are a later
contextual boundary; do not silently claim they have been staged here.


The same sparse-step correction also applies to reference recursion frames
and loop groups: replace optional arrays by Nat-keyed persistent tries,
retain only the used approximants/IHs, and search only those used bindings
when matching a local approximant. Forward constant matching uses the
completed layout's name index, rather than `names.idxOf?`/`contains` or a
component-sized `List.range`. The existing used-member order still
introduces every local binder. Only the exclusion set for captured local
variables folds the sparse table; its order has no proof meaning.


Admissibility's ordinary function-order instance depends on the member's
type, not on the contextual program point. Include the generalized motive
type and admissibility proposition family in the same closed row. Creating
a contextual motive/IH placeholder then applies this already prepared
family; it does not rerun `Induction.functionOrder` across the block.
Actual admissibility proofs for reached program points still use the
existing observation constructor and remain context dependent.


### Implemented component row and sparse-step contracts

`PreparedComponentLayout.lean` implements `achates_tv_component_layout_begin`,
`achates_tv_component_layout_member` and `achates_tv_component_layout_finish`.
A member command adds precisely the explicit next index. The completed
layout is canonical to Lean's first member (including universe levels),
so every root of the same fixed-point SCC shares it. Its count, Nat-indexed
rows and Name-indexed positions are persistent; neither publication nor
lookup enumerates them. Registration is by the exact document source.
Missing prepared layouts never trigger discovery on registered documents.
The explicit `getPrepared` diagnostic reader also refuses aliases and open
keys; ordinary unregistered handwritten proofs retain their legacy path.

Rows hold a closed varying-type family, motive-type family, admissibility
proposition family and trivial motive/admissibility proof family over the
canonical fixed arguments. `FixedParamPerm.forallTelescope` supplies that
canonical order and `instantiateForall` handles each member's original
binder positions. Consumers apply only the needed row, retaining actual
universe levels. No contextual free variable or unresolved metavariable
is saved in the row. Closed function-order instances no longer get rebuilt
for each contextual placeholder.

Scalar mutual loops/backward methods and reference loop/recursive-method
builders now read functions, parameter names, type families and constant
positions through the completed layout. Their contextual type tables are
functions over prepared rows. Scalar and reference step frames use sparse
Nat-keyed persistent approximant/IH tries. Matching a constant uses the
layout index; matching a local approximant visits only that step's used
bindings. The old ascending used-member order still controls binder
introduction and scalar edges. Reference scans with unspecified trie order
only find a unique local binder or construct an exclusion set; neither
operation gives that order proof meaning. Reference unused-member closure
also applies the row's trivial/admissibility families. The remaining closure
of the step's own universally quantified goal is still contextual.

The focused build of `PreparedComponentTests` and `PreparedHelperOrderTests`
passes (91 jobs), including fresh synchronous kernel audits admitting only
`propext`, `Classical.choice` and `Quot.sound`. Added coverage: missing,
incomplete, out-of-order and repeated preparation; sharing a layout across
roots; an absent member retried without a published failed successor;
exact alias/document/universe isolation; open-query refusal; fixed and
varying parameters permuted between members; universe-dependent type,
motive and admissibility families; and environment rollback of both stages
and completion. Existing scalar joins, standalone permuted loops, mixed
method/loop SCCs and shared dependencies still pass in both directions.
A test draft incorrectly tried to register an alias document as writer
source; Source properly refuses that form (`tv.source.document`). The
final alias test directly checks exact prepared lookup, while staged and
rollback tests use writer-form literal documents. No rule was changed.

### Component layout bound diagnostic

The generator below imports the original packages' `Funs`/`Ir` for cycles
of 10, 20 and 30, then prepares each exact document at its original size
and at unrelated-document counts 200/230/270/470. Synthetic larger documents
repeat the original record in writer-form literal leaves bounded at 256;
they measure closed-stage independence, not semantic acceptance.

Each `run_cmd` measures one operation, under its own default count, using
`withHeartbeats` only around the diagnostic call. All 645 operations pass
on the final row-template source. Whole-heartbeat maxima are identical at
every document count and every cycle size:

| Operation | Maximum heartbeats |
|---|---:|
| begin | 1 |
| one member, including type/order/admissibility families | 8 |
| finish | 1 |
| completed lookup | 0 |
| one type/admissibility read, including lookup and inferType | 0 |

Zero means below one whole heartbeat in the diagnostic's integer `hb/1000`
report, not zero work. The earlier pre-proposition-template member maximum
was 7; only the final value 8 is the final-source result. No complete-cycle
proof or original full shape/expected-word bound is claimed by this table.

To reproduce, save this as `build/C2-T1n/write-component-layout-probe.py`
(the baseline packages are those of the earlier measurement):

```python
from pathlib import Path

def generate(size):
    out = ['import AchatesProof.Tv.PreparedComponentLayout', 'import Funs', 'import Ir',
           'open Lean Meta Elab Command AchatesProof.Tv']
    root = 'rv.Gap.f0'
    def timed(label, expression):
        out.extend(['run_cmd liftTermElabM do',
                    f'  let (_, hb) ← withHeartbeats <| {expression}',
                    f'  logInfo m!"LAYOUT {size} {label} {{hb / 1000}}"'])
    for label, count in [('original', None), ('200', 200), ('230', 230), ('270', 270), ('470', 470)]:
        out.append(f'namespace Probe{label}')
        if count is None:
            doc = 'Ir.doc'
        else:
            doc = 'doc'
            if count <= 256:
                value = '[' + ', '.join(['Ir.«#method0»'] * count) + ']'
            else:
                parts = []
                for i, lo in enumerate(range(0, count, 256)):
                    name = f'ms{i}'
                    entries = ', '.join(['Ir.«#method0»'] * min(256, count-lo))
                    out.extend([f'def {name} : List Sem.Ir.MethodRecord := [{entries}]',
                                f'achates_tv_source {name}'])
                    parts.append(name)
                value = 'List.flatten [' + ', '.join(parts) + ']'
            out.append(f'def doc : Sem.Ir.Doc := {{methods := {value}}}')
        out.append(f'achates_tv_source {doc}.methods')
        d, r = f'(mkConst ``{doc})', f'(mkConst ``{root})'
        for i in range(size):
            out.append(f'achates_tv_component_member_at {doc} {root} {i}')
        timed(f'{label} begin', f'PreparedComponentLayout.prepareBegin {d} {r}')
        for i in range(size):
            timed(f'{label} member {i}', f'PreparedComponentLayout.prepareMember {d} {r} {i}')
        timed(f'{label} finish', f'PreparedComponentLayout.prepareFinish {d} {r} {size}')
        timed(f'{label} reader', f'PreparedComponentLayout.getPrepared {d} {r}')
        for i in range(size):
            timed(f'{label} type {i}', f'do\n    let layout ← PreparedComponentLayout.getPrepared {d} {r}\n    let row := layout.row {i}\n    let perm := row.member.info.fixedParamPerms.perms[{i}]!\n    perm.forallTelescope row.member.type fun fixed => do\n      discard <| inferType (layout.typeAt fixed {i})\n      discard <| inferType (layout.admissibleAt fixed {i})')
        out.append(f'end Probe{label}')
    Path(f'build/C2-T1n/cycle{size}/pkg/ComponentLayoutProbe.lean').write_text('\n'.join(out)+'\n')
for size in (10,20,30): generate(size)
```

```sh
python3 build/C2-T1n/write-component-layout-probe.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg build Types Consts Funs Ir > build/C2-T1n/component-layout-cycle${size}-inputs.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ComponentLayoutProbe.lean > build/C2-T1n/component-layout-cycle${size}-final-bounds.log 2>&1 || exit "$?"
done
```

The first attempt at cycle10's probe lacked local `Funs.olean`; the exact
input build above supplies Types/Consts/Funs/Ir before the measurement.
There was no heartbeat failure or change of a model, option, count or cap.

### Remaining component boundary after row preparation

The next shared work is the contextual induction assembly. Scalar
`mutualLoop`/`backwardMethods` and reference `repeatingLoop`/
`recursiveCertificate` still allocate full motive/admissibility placeholder
arrays, program-point/step arrays and the induction application spine.
Their row computations and per-step binding tables are now prepared or
sparse, but that does not stage the remaining arrays. Forward method
induction still discovers the needed association closure and builds its
conjunction, motive and steps. Reference unused-member closure still
iterates the component and closes each unassigned step's quantified goal.
These operations must be constructed in bounded stages or measured against
the architect's explicit method-own-cost stop; no such stop is claimed.

After this boundary: the full emitter source/metadata/selection/activation/
sparse/read/static/word/class/tree/tag/component/helper schedule before
helpers and theorems, the original full bounds, six-unit tv, fixture/check/
patch/set acceptance, permitted Tv goldens, prover regeneration, final
lane-T gate and review. Production retains its legacy schedule. Nothing
is narrowed and this checkpoint requests no final review. The subject ends
` (resume)`.


### Final focused tests, inner loop and impact selection

The last focused test adds a two-member block whose fixed type parameters
and values exchange binder positions at universe levels 0 and 1. Its
varying/motive/admissibility families compare to the original member type
and are freshly kernel checked. `PreparedComponentTests` passes (90 jobs);
the combined component/helper-order run passes (91 jobs). The final
`ReferenceWalk` module build passes (236 jobs), including the sparse frame
and generalized proposition-template source. No product/test source changed
after these results.

`taskset -c 12-15 make t0` passes on that final source: all steps ok,
wall 18.7 s, CPU/judged 43.1 s, factor 1.00, share 240 CPU s. The earlier
run before the additional two-universe test also passed (wall 20.7 s,
CPU/judged 48.0 s). Neither needed cold-Gradle recovery or reported a
MutationNativeTrace stop or out-of-task test failure. The normal commit
hook still decides the commit.

The exact impact grep again selects 71 files in 28 sets, recorded in
`build/C2-T1n/component-layout-impact-files.txt`. Its nonrecursive tools
glob still names directories (diagnostics in the corresponding
`component-layout-impact-grep-errors.log`), as at prior checkpoints. No
selected set has been run, classified red or edited here. Every selected
shallow/deep run remains before the final lane-T gate. No fixture, golden,
promise, executable semantics, checker, IR writer, script, build option,
input count or limit changed. `HEAD..main` remains empty. No new writer
form or C2-T1m item 1(d) stop was found.


### Raw evidence for this component-row checkpoint

Raw files remain outside git under `build/C2-T1n/`. Commands and the
probe generator are above; the final full-library/checker results follow.

| File | Bytes | SHA-256 |
|---|---:|---|
| write-component-layout-probe.py | 2,523 | `1bd6d78d97bbc678eb50f8dc5e04a61390b66d1455f1f3d62d8ab0fa8f563090` |
| component-layout-cycle10-final-bounds.log | 2,855 | `35558daefaf73ff6700a9f25701fd63a086761bee649d23c94298cd9a94186b6` |
| component-layout-cycle20-final-bounds.log | 5,455 | `9940e86d052367d6a5a4f8129b78e7a769cf79d843799eef09ad44c1ae12be32` |
| component-layout-cycle30-final-bounds.log | 8,055 | `3bae0730d0f77324f00db5a175c5e6aa1ee8f549dac4771114d63f021866e593` |
| component-layout-templates-tests.log | 281 | `c4f0c7731e142fbb365629da5c341269f663a987ec41184702bdc7a58b0dadf7` |
| component-layout-permuted-tests.log | 104 | `eed079b17dd1db3329c5879c596a87e67217ff5cf1f3e4da9aee826bdd607d88` |
| component-layout-final-template-reference.log | 570 | `889d28885f5b728647f673a7c42abcc552f1b03e5b864626a53529e8ee10177d` |
| component-layout-library.log | 107,947 | `8f546e03640c2d0bc77c04cd07c7002775223ace2704c7b534cd42f9c620dba6` |
| component-layout-final-t0.log | 2,559 | `32af3152b550c6493e98a645c6c4edb846753111e48eb20eaaea6e9721993d52` |
| component-layout-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| component-layout-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |


### Final-source full-library result

`taskset -c 12-15 bash scripts/lake.sh build AchatesProof` exits 0,
all 365 jobs, on the final row/proposition-template and sparse reference
source. The final build freshly checks `Tests.lean`; its four caught
`Error: index out of bounds` traces remain in the same informational message
at `Tests.lean:4519` as before. No Lake job fails. The earlier intermediate
full-library build also passed (365 jobs); the final run was required by the
subsequent proposition-template and sparse-reference changes. No product
or module-test source changed after the final-source build.

| File | Bytes | SHA-256 |
|---|---:|---|
| component-layout-final-library.log | 107,947 | `2574d38784443f60e6db017190526e4937d133755981a37f71008932672f9f36` |


### Checker result and committed resumption boundary

`taskset -c 12-15 bash scripts/tv-check.sh --self-test` exits 0,
including the outer wrapper checks. Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The final two refusal lines are the wrapper's expected passing plants.
All library builds it invokes reuse the final source. No product or module
test changed after the successful final focused, full-library and checker
runs. The last `make t0` passed as recorded above; the commit uses the normal
hook. `HEAD..main` is still empty. No new writer form or C2-T1m item 1(d)
stop occurred. The final subject ends ` (resume)`, with contextual induction
assembly as the next step above, and no prover/review/Done handoff.

| File | Bytes | SHA-256 |
|---|---:|---|
| component-layout-tv-check.log | 434,318 | `91988334bfefe705185c22e69ba8fc67733018aadf87c72168e67c9631612656` |


## Contextual induction resumption: step templates before code

Starting at `2453f9a47`, `HEAD..main` is empty and main's first-parent
`Merge C2-T1s` marker succeeds. No merge is needed. The writer contract,
expected-word design, original acceptance sizes, paths and stops stand.

The remaining induction builders repeatedly infer the type of the entire
partially applied component principle to obtain each member's step. Prepare
the step's proposition family from that member's own equation and sparse
recursive dependency row instead. A command names one member, reads only
its row and its direct used rows, and abstracts over canonical fixed
arguments and the motives actually used by this step (including its own).
An unused member's trivial step is a second closed family over the direct
used motives: no contextual `forallTelescopeReducing` rediscovers its shape.
The final application to Lean's original principle still has exactly the
original motives, admissibility certificates and steps. Kernel checks of
that application enforce compatibility with the original step propositions;
the automation does not assume an equation between them.

Pinned v4.34.1 source inspected:
`Lean/Elab/PreDefinition/PartialFixpoint/Induction.lean`, lines 191--267.
Lean orders approximants and IHs by declaration order, masking both by the
approximants occurring in the member's unfolded functional. Its step is
`motive_i (F_i approximants)`. The existing sparse dependency preparation
uses the constants of the member's original equation, with sorted checked
indices. The new row uses the same substitution as the walkers, preserving
member-specific fixed-parameter permutations and actual universe levels.
Preparation must precede use for registered documents; unregistered
handwritten documents retain their existing discovery path. Tests must
compare the derived step types to the original principle, freshly check
proofs, and cover isolation, missing stages, rollback and permuted levels.

Program-point tables should also become persistent sparse maps: adding a
reached point then touches precisely that point, rather than copying a
component-length array. Contextual motives, association/conjunction closure,
final application construction and generated-principle realization remain
separate boundaries until measured or staged; no complete cycle acceptance
is claimed by these closed step families. Production scheduling, original
bound/shape/word probes, six-unit tv and every remaining acceptance line
remain next. No new writer form or decision C2-T1m item 1(d) stop is claimed.

### Implemented step-family and sparse-point contracts

`PreparedComponentStep.lean` adds `achates_tv_component_step` and its
index-selected form `achates_tv_component_step_at`. The key includes the
exact document, member constant and actual universe levels. Preparation
requires the completed layout and that member's dependency row. One family
abstracts the fixed arguments and only the own/directly used motives; its
approximant and IH binders have the original sorted dependency order. The
unused-member family abstracts the other used motives and proves the same
step with the member's own motive set to True. No contextual metavariable,
local variable or unresolved level enters either cached family. Registered
consumers refuse missing rows; unregistered handwritten proofs keep legacy
discovery. The emitter must schedule step commands after layout completion
and each member's dependency command, before helpers or theorems.

`Walk.mutualLoop`/`backwardMethods` and the backward branches of
`ReferenceWalk.repeatingLoop`/`recursiveCertificate` use these templates
instead of inferring the entire partially applied induction principle to
discover each successive step. Only assigned metavariables in that step's
own proposition are instantiated. Reference unused-member closure applies
the prepared trivial step rather than reducing/telescoping its contextual
goal. The forward single-loop interpreter principle keeps its own existing
single-step inference. No checked equality or rejection was loosened.

Both scalar program-point tables, the reference loop's join points, and the
reference recursion's member/join tables are persistent Nat-indexed sparse
maps. Pending order remains unchanged. Insertion and lookup touch the named
point; no component-length optional array is initialized or copied. The
reference forward method list is still the original pending order filtered
by member presence, never hash-map iteration order.

The integration tests found a real distinction in the legacy layout:
its rows had copied the root's `EqnInfo` into every member. That sufficed for
its former common permutation/type readers but cannot supply a member's own
equation. Legacy layout construction now looks up each member's own
`EqnInfo` at the already known name. The registered preparation already did
so. Pinned `PartialFixpoint/Eqns.lean`, lines 17--44, confirms `value` and
`levelParams` belong to each declaration; the step family instantiates the
original equation's level parameters with that member's actual levels
before substitution. No executable model or equation changes.

The focused component/helper-order build passes (92 jobs), including the
existing scalar semantic walks and fresh synchronous kernel audits. New
checks compare every family to Lean's independent `fixpoint_induct` step
for both roots of a two-member fixed-argument cycle, a polymorphic self
edge, two permuted fixed type/value pairs at different universes, and a
three-member block with self/multiple edges in a different textual order.
Each generalized unused-member proof is freshly kernel checked with the
other motives arbitrary. Missing/incomplete preparation, retry after a
missing dependency, repeated preparation, wrong indices, document/level
isolation, open keys and environment rollback are covered. The first
integration attempt failed because of the legacy root-equation issue above;
the final tests pass with that issue corrected. An intermediate diagnostic
error-message expansion was removed; ordinary refusal messages are intact.

### Closed step-family bound diagnostics

The earlier component-layout probe generator is reused with these changes:
import `PreparedComponentStep`, prepare the same source/member/layout rows,
then `achates_tv_component_dependencies_at` for every member; measure each
`PreparedComponentStep.prepareAt` separately. For each member also measure
completed layout/step lookup, and a local instantiation of both families
under fresh fixed arguments and arbitrary motives for precisely
`row.motives`. The generator is
`build/C2-T1n/write-component-step-probe.py`; its source is derived from the
fully recorded layout generator above, replacing the measured operation
block. It writes `ComponentStepProbe.lean` beside each cycle's unchanged
`Funs`/`Ir` inputs. Each measured operation uses only the diagnostic
`withHeartbeats` wrapper, under its command's default count.

```sh
python3 build/C2-T1n/write-component-step-probe.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ComponentStepProbe.lean > build/C2-T1n/component-step-cycle${size}-bounds.log 2>&1 || exit "$?"
done
```

All 900 operations pass: cycles 10/20/30, each at its original document
and the unrelated document counts 200/230/270/470. Maxima in whole
heartbeats (`hb / 1000`) are the same at every cycle size:

| Operation | Original document, first namespace | Counts 200/230/270/470, later namespaces |
|---|---:|---:|
| one member's step/trivial family preparation | 5 | 2 |
| one completed lookup | 0 | 0 |
| one local step/trivial family instantiation and type read | 2 | 1 |

Zero denotes less than one whole heartbeat. The namespace distinction is
retained rather than reporting all cold and warmed reads as equal. These
are closed-stage diagnostics, not complete-cycle acceptance. Synthetic
unrelated documents repeat an unchanged source method in bounded writer-form
parts, exactly as the earlier layout probe; no fixture or verdict moves.

### Remaining boundary after per-member step templates

The component's contextual motive/admissibility placeholder and step arrays
still span the component; final induction application and the generated
principle's realization are still shared boundaries. Forward method
association closure, conjunction/motive/step construction also remain.
The new families remove repeated component-spine type inference and unused
step telescoping, but do not stage these other operations or establish that
the remaining cycle cost is the method's own. No decision C2-T1m item 1(d)
stop is claimed. The next implementation step is sparse contextual frames
and bounded assembly/realization, then the full production emitter schedule.
Original full shape/word/source-link bounds, six-unit tv, fixture/patch/set
acceptance, permitted Tv goldens, prover, final lane-T gate and review all
remain. This checkpoint requests no final review; the subject ends
` (resume)`.


### Reproducing the step-family diagnostic generator

Save this as `build/C2-T1n/write-component-step-probe.py`; its inputs are
the unchanged cycle packages recorded above. No fixture source is written.

```python
from pathlib import Path

def generate(size):
    out = ['import AchatesProof.Tv.PreparedComponentStep', 'import Funs', 'import Ir',
           'open Lean Meta Elab Command AchatesProof.Tv']
    root = 'rv.Gap.f0'
    def timed(label, expression):
        out.extend(['run_cmd liftTermElabM do',
                    f'  let (_, hb) ← withHeartbeats <| {expression}',
                    f'  logInfo m!"STEP {size} {label} {{hb / 1000}}"'])
    for label, count in [('original', None), ('200', 200), ('230', 230), ('270', 270), ('470', 470)]:
        out.append(f'namespace Probe{label}')
        if count is None:
            doc = 'Ir.doc'
        else:
            doc = 'doc'
            if count <= 256:
                value = '[' + ', '.join(['Ir.«#method0»'] * count) + ']'
            else:
                parts = []
                for i, lo in enumerate(range(0, count, 256)):
                    name = f'ms{i}'
                    entries = ', '.join(['Ir.«#method0»'] * min(256, count-lo))
                    out.extend([f'def {name} : List Sem.Ir.MethodRecord := [{entries}]',
                                f'achates_tv_source {name}'])
                    parts.append(name)
                value = 'List.flatten [' + ', '.join(parts) + ']'
            out.append(f'def doc : Sem.Ir.Doc := {{methods := {value}}}')
        out.append(f'achates_tv_source {doc}.methods')
        d, r = f'(mkConst ``{doc})', f'(mkConst ``{root})'
        for i in range(size):
            out.append(f'achates_tv_component_member_at {doc} {root} {i}')
        out.append(f'achates_tv_component_layout_begin {doc} {root}')
        for i in range(size):
            out.append(f'achates_tv_component_layout_member {doc} {root} {i}')
        out.append(f'achates_tv_component_layout_finish {doc} {root} {size}')
        for i in range(size):
            out.append(f'achates_tv_component_dependencies_at {doc} {root} {i}')
        for i in range(size):
            timed(f'{label} prepare {i}', f'PreparedComponentStep.prepareAt {d} {r} {i}')
        for i in range(size):
            timed(f'{label} read {i}', f'do\n    let layout ← PreparedComponentLayout.getPrepared {d} {r}\n    discard <| PreparedComponentStep.get {d} (layout.model {i}) layout')
            timed(f'{label} instantiate {i}', f'do\n    let layout ← PreparedComponentLayout.getPrepared {d} {r}\n    let step ← PreparedComponentStep.get {d} (layout.model {i}) layout\n    let row := layout.row {i}\n    let perm := row.member.info.fixedParamPerms.perms[{i}]!\n    perm.forallTelescope row.member.type fun fixed => do\n      withLocalDeclsD (step.motives.map fun j => (`motive, fun _ => pure (layout.motiveTypeAt fixed j))) fun ms => do\n        let table : Std.HashMap Nat Expr := .ofArray (step.motives.zip ms)\n        discard <| inferType (step.typeAt fixed (table[·]!))\n        discard <| inferType (step.trivialAt fixed (table[·]!))')
        out.append(f'end Probe{label}')
    Path(f'build/C2-T1n/cycle{size}/pkg/ComponentStepProbe.lean').write_text('\n'.join(out)+'\n')
for size in (10,20,30): generate(size)
```

### Scalar cycle boundary probe after closed preparation

A separate probe supplies the original cycle's literal source, first-match
selections for its `f0` through `f(n-1)`, completed component layout,
dependencies and step families. Each method is excluded from helper scope;
each method-mode helper order has the root's enter/exit events and is empty
on publication. It then measures `Walk.buildTypedBackward` and
`Walk.buildTyped` for `f0`, each followed in the same command by a fresh,
synchronous `mkAuxLemma` kernel check. Its original model, IR and scalar
one-way/correspondence statements are unchanged. There is no signature or
expected-words proof in this probe, so it does not establish full `Sem.tv`
acceptance or the original bound/shape acceptance.

All three sizes pass under the default count:

| Members | Named principle lookup | Backward construction | Backward kernel | Both directions construction | Both directions kernel |
|---|---:|---:|---:|---:|---:|
| 10 | 0 | 6,157 | 2,218 | 7,640 | 2,611 |
| 20 | 0 | 12,227 | 4,471 | 15,219 | 5,278 |
| 30 | 0 | 18,310 | 6,718 | 22,828 | 7,961 |

The later cold-principle counter correction amends the inference that the
principle is already available from these imported `Funs` packages;
this is a lookup measurement, not a bound for cold induction generation.
The contextual scalar proof still grows with the reached cycle. This
aggregate probe does not yet divide motive/placeholder/association/final
assembly from actual semantic walking and checking, and does not justify
claiming that all residual cost is the method's own or claiming C2-T1m's
item 1(d) stop. It gives the next contextual audit a default-count baseline.
The public proof contains the full reachable cycle and freshly checks;
no method, body step, conjunct, direction or required proof was dropped.

```sh
python3 build/C2-T1n/write-component-walk-probe.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ComponentWalkProbe.lean > build/C2-T1n/component-step-cycle${size}-walk.log 2>&1 || exit "$?"
done
```

Save this generator as `build/C2-T1n/write-component-walk-probe.py`:

```python
from pathlib import Path
import re
for size in (10,20,30):
    pkg=Path(f'build/C2-T1n/cycle{size}/pkg')
    ir=(pkg/'Ir.lean').read_text()
    records={mid: name for name,mid in re.findall(r'def («#method\d+») : .*?id := "([^"]+)"', ir, re.S) if mid.startswith('rv.Gap#f')}
    out=['import AchatesProof.Tv.Walk','import Funs','import Ir','set_option maxRecDepth 16384',
         'open Lean Meta Elab Command AchatesProof.Tv','achates_tv_source Ir.doc.methods']
    root='rv.Gap.f0'
    for i in range(size):
        out.append(f'achates_tv_select Ir.doc.methods "rv.Gap#f{i}(I)I"')
        out.append(f'achates_tv_component_member_at Ir.doc {root} {i}')
    out.append(f'achates_tv_component_layout_begin Ir.doc {root}')
    for i in range(size): out.append(f'achates_tv_component_layout_member Ir.doc {root} {i}')
    out.append(f'achates_tv_component_layout_finish Ir.doc {root} {size}')
    for i in range(size):
        out.extend([f'achates_tv_component_dependencies_at Ir.doc {root} {i}', f'achates_tv_component_step_at Ir.doc {root} {i}'])
    for i in range(size): out.append(f'achates_tv_helper_scope Ir.doc rv.Gap.f{i} "excluded"')
    for i in range(size):
        out.extend([f'achates_tv_helper_order_begin Ir.doc rv.Gap.f{i} "method"',
                    f'achates_tv_helper_order_step Ir.doc rv.Gap.f{i} "method" 0',
                    f'achates_tv_helper_order_step Ir.doc rv.Gap.f{i} "method" 1',
                    f'achates_tv_helper_order_finish Ir.doc rv.Gap.f{i} "method" 2'])
    out.extend(['run_cmd liftTermElabM do',
                '  let (_, hb) ← withHeartbeats <| realizeGlobalConstNoOverloadCore (``rv.Gap.f0 ++ `fixpoint_induct)',
                f'  logInfo m!"CYCLE {size} principle {{hb / 1000}}"'])
    method='(← whnf (mkConst ``Ir.'+records['rv.Gap#f0(I)I']+')).appArg!'
    for label,func in [('backward','buildTypedBackward'),('both','buildTyped')]:
        out.extend(['run_cmd liftTermElabM do',
                    f'  let method := {method}',
                    f'  let (proof, hb) ← withHeartbeats <| Walk.{func} (mkConst ``Ir.doc) method (mkConst ``{root})',
                    f'  logInfo m!"CYCLE {size} {label} {{hb / 1000}}"',
                    '  let (_, hb) ← withHeartbeats <| withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof',
                    f'  logInfo m!"CYCLE {size} {label}-kernel {{hb / 1000}}"'])
    (pkg/'ComponentWalkProbe.lean').write_text('\n'.join(out)+'\n')
```

### Inner loop and patch-pin impact at this checkpoint

`taskset -c 12-15 make t0` passes on the final product and module-test
source: all rows ok, wall 20.9 s, CPU/judged 48.4 s, factor 1.00, share
240 CPU s. No cold-Gradle recovery, MutationNativeTrace stop or external
failure occurred. The normal hook still decides the commit.

The exact impact grep again selects 71 files in 28 sets. The nonrecursive
tools glob also names directories, as before; its diagnostics are retained
in `component-step-impact-grep-errors.log`. One selected shallow set was
run, `taskset -c 12-15 bash tests/fixtures/review/M3-T18/run.sh .`, exit 0:

```text
patches: 116 java-patch entries, 116 patches parsed, 0 failure(s)
checkpatches --self-test: the pinned lines with exit 1 clean (19 lean-patch lines among them), an F2 note clean; 44 of 44 plants caught; 6 pins (5 not applicable, 0 harness error, 1 dump stop; the harness error's plants on a stand-in pin); 0 failure(s)
M3-T18 review set: all ok
```

This checks patch texts/applicability/pins and the judge's plants, not the
full `mutate --check-patches` build/dump command or M3-T18's deep set. Those
remain for the final measured source, as do the other 27 shallow sets and
all selected deep sets before the gate. No set was red or edited. No
fixture, golden, promise, executable semantics, checker, IR writer, script,
option, input count or limit changed. `HEAD..main` remains empty.

### Contextual boundary split, diagnostic copy only

A second diagnostic copies the final `Walk.lean` to each probe package as
`ContextProfileWalk.lean`, renames only its namespace, and inserts
`IO.getNumHeartbeats` reads/logs around the existing backward/forward
construction sections. It uses the same prepared source and the same
unchanged models, records, statements and fresh kernel checks as the scalar
probe above. Pinned `Lean/Util/Heartbeats.lean`, lines 23--32, implements
`withHeartbeats` by exactly these read-only counter differences, with the
internal count divided by 1000 for a whole user heartbeat. There is no
counter reset or limit change. The product source is never edited for this
diagnostic. Each local profiling module is compiled through `scripts/lake.sh`
into its package's ignored build library before the probe imports it.

The table reports maxima over the backward-only and combined run where a
section executes twice; forward bodies are summed over the reached members.
All three complete directed/correspondence proofs and kernel checks pass.

| Section | 10 members | 20 members | 30 members |
|---|---:|---:|---:|
| backward target/layout/placeholder setup | 9 | 9 | 10 |
| backward root contextual motive/admissibility | 30 | 30 | 30 |
| backward induction/step assembly before walking | 3 | 6 | 9 |
| backward pending-member walk (including newly reached contextual points) | 6,106 | 12,166 | 18,238 |
| forward needed-association closure/filter | 3 | 6 | 10 |
| forward targets/conjunction/motive/admissibility | 274 | 557 | 849 |
| forward semantic bodies, summed | 1,181 | 2,361 | 3,546 |
| forward step total, including those bodies | 1,206 | 2,426 | 3,655 |
| forward induction application/root projection | 5 | 9 | 13 |

Each individual forward body is 118--119 heartbeats at all three sizes.
The backward-walk category still includes the contextual motives and
admissibility of newly learned points, not just node proofs; the forward
motive category still combines per-member targets with aggregate assembly.
These boundaries must be classified/staged before any claim that the only
growing part is the method's own reached program. No item 1(d) stop is
claimed. The initial aggregate body-probe counts above are the uninstrumented
ones; the extra diagnostic logs account for the small differences here.
No performance target or budget is introduced by either table.

```sh
python3 build/C2-T1n/write-component-context-profile.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean -o .lake/build/lib/lean/ContextProfileWalk.olean ContextProfileWalk.lean > build/C2-T1n/component-step-cycle${size}-context-compile.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ComponentContextProbe.lean > build/C2-T1n/component-step-cycle${size}-context.log 2>&1 || exit "$?"
done
```

Save the following as `build/C2-T1n/write-component-context-profile.py`;
it reads the final product source and the earlier scalar probe, and writes
only under `build/`:

```python
from pathlib import Path
s=Path('lean/AchatesProof/Tv/Walk.lean').read_text()
s=s.replace('namespace AchatesProof.Tv.Walk', 'namespace AchatesProof.Tv.ContextProfileWalk').replace('end AchatesProof.Tv.Walk', 'end AchatesProof.Tv.ContextProfileWalk')
a=s.index('private def backwardMethods ')
b=s.index('/-- Method identities are routing hints',a)
t=s[a:b]
t=t.replace('  let (target,count) ← typedTarget', '  let profileStart ← IO.getNumHeartbeats\n  let (target,count) ← typedTarget',1)
t=t.replace('    let lctx ← getLCtx', '    let profileSlots ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT backward-slots {(profileSlots - profileStart) / 1000}"\n    let lctx ← getLCtx',1)
t=t.replace('    initMethod rootIndex method\n', '    let profileRoot ← IO.getNumHeartbeats\n    initMethod rootIndex method\n    let profileAssembly ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT backward-root {(profileAssembly - profileRoot) / 1000}"\n',1)
t=t.replace('    let mut cursor := 0', '    let profileWalk ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT backward-assembly {(profileWalk - profileAssembly) / 1000}"\n    let mut cursor := 0',1)
t=t.replace('    unless cursor == layout.size', '    let profileDone ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT backward-walk {(profileDone - profileWalk) / 1000}"\n    unless cursor == layout.size',1)
s=s[:a]+t+s[b:]
a=s.index('private def forwardMethods ')
b=s.index('private partial def buildTypedCached',a)
t=s[a:b]
t=t.replace('  let mut pending :=', '  let profileStart ← IO.getNumHeartbeats\n  let mut pending :=',1)
t=t.replace('  withLocalDeclD `calls', '  let profileMotive ← IO.getNumHeartbeats\n  logInfo m!"CONTEXT forward-closure {(profileMotive - profileStart) / 1000}"\n  withLocalDeclD `calls',1)
t=t.replace('    let step ← withLocalDeclD', '    let profileStep ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-motive {(profileStep - profileMotive) / 1000}"\n    let step ← withLocalDeclD',1)
t=t.replace('''      let proofs ← points.mapIdxM fun i point =>
        forwardMethodStep doc calls point findCallee proveCallee (i != rootIndex) associations.arrayScopes''','''      let proofs ← points.mapIdxM fun i point => do
        let begin ← IO.getNumHeartbeats
        let proof ← forwardMethodStep doc calls point findCallee proveCallee (i != rootIndex) associations.arrayScopes
        let finish ← IO.getNumHeartbeats
        logInfo m!"CONTEXT forward-body {i} {(finish - begin) / 1000}"
        return proof''',1)
t=t.replace('    let proof ← mkAppM ``Sem.Tv.WithCalls.method_induct', '    let profileFinish ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-step-total {(profileFinish - profileStep) / 1000}"\n    let proof ← mkAppM ``Sem.Tv.WithCalls.method_induct',1)
t=t.replace('\n    return proof\n', '\n    let profileDone ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-finish {(profileDone - profileFinish) / 1000}"\n    return proof\n',1)
s=s[:a]+t+s[b:]
for size in (10,20,30):
    pkg=Path(f'build/C2-T1n/cycle{size}/pkg')
    (pkg/'ContextProfileWalk.lean').write_text(s)
    probe=(pkg/'ComponentWalkProbe.lean').read_text().replace('import AchatesProof.Tv.Walk','import ContextProfileWalk').replace('Walk.buildTyped','ContextProfileWalk.buildTyped')
    (pkg/'ComponentContextProbe.lean').write_text(probe)
```

### Final-source full-library result

`taskset -c 12-15 bash scripts/lake.sh build AchatesProof` exits 0,
all 366 jobs, on the final product and module-test source. `Tests.lean`
freshly builds (1,164 s); its four caught `Error: index out of bounds`
traces remain together in the same informational message at line 4519 as
the preceding checkpoint's build. No Lake job fails. `ScanTest` also
freshly builds (31 s). No product or module test changed after this build
started or after the successful final focused tests and `make t0`.


### Raw evidence for the step-template checkpoint

These files remain outside git under `build/C2-T1n/`. The commands and
generators are recorded above; no raw log, trace or dump is committed.

| File | Bytes | SHA-256 |
|---|---:|---|
| write-component-step-probe.py | 3,101 | `4b784ce2aaa0f0adaaa55c5dbe1db37269986c579ea8c7040ed1a2e6dcd4b72f` |
| write-component-walk-probe.py | 2,483 | `bd1996a62c136909aecade20bf5c71ca8bd53c663bbd9c4a5223c98b891e9b5e` |
| write-component-context-profile.py | 3,341 | `6ee73fd69e112aaf64c39adf11a48ec9143466b1180db89b5e5d977200fe5f86` |
| component-step-own-equations-tests.log | 345 | `c0bef174226a3afeab72dea925c2f6f3538a0881c08b100d08f21f2d765a60f0` |
| component-step-library.log | 108,476 | `1d8b23f483a4def6a9ccde1d512373c4c90dac23d3a833a9d66b426ff3d4bec7` |
| component-step-t0.log | 2,559 | `06758c5e506e8e1f83b1b1a4f02a45eafe5746eb64d619ca85ae08c05fd02cd0` |
| component-step-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| component-step-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| component-step-patch-pins.log | 394 | `3c6126aab18279b0ecea2c8b4251344cc5c7ff291684160da9e431505de0c29b` |
| component-step-cycle10-bounds.log | 3,800 | `240fc02a84ebf8d0a6dcd5efaa157a4eb618f03a2eae24f302717c5eb82c65d9` |
| component-step-cycle10-walk.log | 119 | `cf75fe66bd0d86194539cd9515aa105394a3560c600deaa60176f3bba9bdc1b3` |
| component-step-cycle10-context.log | 709 | `7b77abf617528988473e314ecea174cd5f247a05846e3eb47b99384d22bbf639` |
| component-step-cycle20-bounds.log | 7,750 | `37d8ce7ac157e110f141ce882e46b8024a0ed596dce6eaaca0b35daadef5f286` |
| component-step-cycle20-walk.log | 121 | `f156af56dcecf1138b18f9d4623e26f3ea2b1b63fe5b7d1bb4d1f4e6264816af` |
| component-step-cycle20-context.log | 993 | `fc6857cc0ab054dc19ee4b6636bb183a91966c81efad1820631d88e5a0d853f2` |
| component-step-cycle30-bounds.log | 11,700 | `a07da8437e226fd3cc5ee9456333495fc91cf953c2439b356a9690f89c19d232` |
| component-step-cycle30-walk.log | 121 | `f3cf53d5b3664550bb2af98751813347ad2e83f5b58f0aad4565cc67a7f8d020` |
| component-step-cycle30-context.log | 1,276 | `5cc3986a1830582f736d13d86accd022a6cde762efa5a7b52a2dac266db369af` |


### Checker result and committed resumption boundary

`taskset -c 12-15 bash scripts/tv-check.sh --self-test` exits 0,
including replay, package and outer-wrapper checks. Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

Its final refusal lines are the expected wrapper plants, not failures of
the self-test. Its library builds reuse the final successful source. No
product or module test changed after the focused tests, full-library run,
closed-stage and scalar kernel probes or successful `make t0`. The exact
forbidden-path diff against `main` is empty (`AchatesExec`, `TvCheck`,
`frontend/ir`, scripts, the promise and the proof-suite configuration).
`HEAD..main` remains empty. The commit uses the normal hook, with no bypass.

The next step is the remaining contextual motive/admissibility/step and
forward aggregate assembly at the measured boundaries above, then the
complete production emitter schedule and every original acceptance item.
The source still uses its legacy production schedule. No new writer form
or C2-T1m item 1(d) stop was found. The final subject ends ` (resume)`;
there is no prover/review/Done handoff.

| File | Bytes | SHA-256 |
|---|---:|---|
| component-step-tv-check.log | 434,318 | `1350ab7a295e6305694c1ffc548fa2b8e7b00db8757b5c45b6c34fb316d9a12c` |


## Forward contextual assembly resumption: design before code

Starting at `5f34c7349`, `HEAD..main` is empty and the first-parent
`Merge C2-T1s` marker succeeds. No merge is needed. Decision C2-T1r's
writer form and expected words, C2-T1m's rule and stops, and every original
acceptance item stand. The production preparation schedule still remains.

The scalar forward builder currently filters every association discovered
by the enclosing backward proof, even for a callee whose reached graph is
small. Replace the association array/filter with an exact-key index that
retains each first discovery's ordinal. Closure visits only the root and
its reached dependency rows; sorting just those rows by their saved ordinals
preserves the previous proof order. Same-id/different-model keys remain
distinct. A missing reached association rejects; it cannot silently disappear
from the induction. These are method-local routing data, never certificates.

The forward scalar and reference inductions also build right-associated
conjunctions and repeatedly infer their growing suffixes to build and
project proofs. Introduce a balanced, ordered conjunction tree over precisely
the reached targets. Build each node's type from its two cached child types,
construct `And.intro` with its explicit two proposition arguments, and project
with `Expr.proj`, without inferring an aggregate to discover a leaf. Scalar
admissibility combines independently checked leaf admissibility certificates
with the existing `Lean.Order.admissible_and` lemma. The reference forward
builder can split its goal according to the same tree and project the same
ordered leaves. Every reached method still has its original universally
quantified target and its separate semantic step. The public correspondence
statements and both directions stay unchanged. This assembly is contextual
to the reached program, not a new closed whole-component cache.

Tests will check all leaves, odd/singleton trees, exact bounds and refusal,
independent kernel audits, exact identity/discovery ordering, cycles and
unrelated associations. Existing scalar/reference recursion tests and the
cycle-of-thirty diagnostic must still kernel-check the full proofs. This
checkpoint does not settle the remaining component-sized placeholder/step/
induction-application construction or claim the item 1(d) stop. Those
boundaries, the emitter schedule and all original acceptance remain.

### Pinned API reading and implemented contracts

Read the pinned v4.34.1 sources before relying on these constructors:
`Lean/Expr.lean` 658--663 and 710--714 define `Expr.proj`, `mkApp2` and
`mkApp4` as expression constructors, with no type inference or proof-check
bypass; `Lean/Meta/Tactic/Apply.lean` 166--175 checks the goal and infers the
applied term in the goal's context. `Init/Internal/Order/Basic.lean`
238--242 proves `admissible_and` from precisely the two child certificates
using the original order. No new order, local instance or option is used.

`MethodAssociations.Index` now keeps exact `(literal id, model Expr)` rows,
the first representative/ordinal and the reached dependency relation. The
scalar forward walk enumerates only reached rows, then sorts those ordinals.
It no longer filters the enclosing caller's entire association array.

`ProofConjunction` builds a balanced binary tree without reordering its
leaves. Both scalar and reference forward builders use it for hypothesis
projections and the root certificate; the reference builder splits the
step according to this tree. Scalar and reference admissibility combine
the per-leaf certificates with the ordinary `admissible_and`. Outside the
reference motive's binder, only the tree's sizes and shape are consulted;
no type containing that old local `calls` variable enters a proof. Every
projection and split stays in the consumer's current lexical context.

An initial integration test caught a constructor error: explicitly using
the hypothesis tree's proposition arguments for `And.intro` gives the
wrong type for the semantic step, which observes `method doc calls` rather
than `calls`. The final proof assembler infers **each supplied leaf proof's
own type once**, retains that type in the recursive result and combines
the two child results with fully explicit `And.intro` arguments. It never
infers an assembled child proof to rediscover its proposition. A separate
test builds the same shape at different leaf propositions and kernel-checks
that step as well as the ordinary target. No comparison or target was
loosened to repair the rejected intermediate term.

Focused module build: `ContextualAssemblyTests`, `PreparedComponentTests`,
`PreparedHelperOrderTests` and `ReferenceWalk`, 242 jobs, exit 0. Tests
check distinct equality propositions at 1/2/3/5/9 leaves, every individual
and bulk projection, recombination and independently split proof, the
different step propositions, and closed admissibility at 1/3/6 leaves.
Fresh synchronous kernel checks permit only the standard three axioms.
Refusal covers empty/non-propositional targets, wrong proof counts and
out-of-range projections. Routing tests cover repeated discovery, a
diamond, cycles, a self edge, missing roots/dependencies, a small callee
beside unrelated caller rows, same-id/different-model keys and actual
universe differences. Existing prepared scalar proofs still freshly
check in both directions at both roots, including the permuted fixed
parameter component. These tests add no fixtures or verdicts.

### Reference integration and default-count boundary checks

`ContextualRecursionTests.lean` adds three mutually recursive methods
with a reference parameter. The IR order differs from the model's textual
order. The full public `Sem.tv` theorem for each root closes, with both
directions, at the original statement and standard axioms. Three targets
force an asymmetric conjunction, which the older two-member tests cannot
exercise. `scripts/lake.sh env lean AchatesProof/Tv/ContextualRecursionTests.lean`
exits 0. This is a module unit test, not a changed verdict fixture.

The existing `ComponentWalkProbe.lean` is unchanged. It reads the original
source and completed preparation, builds the full scalar backward and
correspondence certificates and synchronously kernel-checks each. All three
cycle sizes pass at the default count. Whole user heartbeats:

| Members | Principle lookup | Backward construction | Backward kernel | Correspondence construction | Correspondence kernel |
|---|---:|---:|---:|---:|---:|
| 10 | 0 | 6,157 | 2,218 | 7,640 | 2,605 |
| 20 | 0 | 12,228 | 4,471 | 15,204 | 5,247 |
| 30 | 0 | 18,310 | 6,718 | 22,786 | 7,884 |

The later cold-principle counter correction amends the earlier inference
that this principle is already available from imported `Funs`; the outer
lookup count is not a cold realization bound. The scalar probe does not
prove the signature/expected-word conjunct, and is not the original full
cycle, document/shape or six-unit acceptance. No body, member or proof
direction is omitted.

A synthetic association-index diagnostic holds the reached cycle at
10/20/30 and varies the total stored rows through 200/230/270/470. Every
result has exactly the expected reached ordinals, in order; all twelve
lookups take less than one whole heartbeat. Only routing is measured here,
not document reading or a complete theorem. The code's `reached` loop
visits the root and reached dependency rows and sorts just those rows; no
operation enumerates the index's unrelated rows.

A diagnostic copy of `Walk.lean`, under `ContextualProfileWalk`, inserts
read-only heartbeat differences into the per-point motive/admissibility
construction and forward assembly. The source, models, statements and fresh
kernel checks are unchanged. The production source is not instrumented,
and no heartbeat counter, limit or option changes. All three copied walks
and both kernel checks per size also pass. Whole user heartbeats:

| Contextual boundary | 10 members | 20 members | 30 members |
|---|---:|---:|---:|
| maximum one backward point's motive | 4 | 4 | 4 |
| maximum one backward point's admissibility | 26 | 26 | 26 |
| reached forward association closure/order | 2 | 5 | 9 |
| all reached forward targets | 22 | 45 | 68 |
| forward tree, motive and leaf admissibility, total | 263 | 527 | 793 |
| all forward projections/certificate routing | 0 | 1 | 2 |
| forward step proof assembly | 8 | 16 | 25 |
| forward induction application/root projection | 4 | 8 | 12 |

Each forward semantic body remains 118--119 whole heartbeats. The table
distinguishes a single reached contextual point from the sum of the reached
forward observations. The forward tree/admissibility category is still an
aggregate; it is not relabeled as a closed constant-sized operation. The
remaining component-sized placeholder, step-array and final model-induction
application assembly in the four entry builders is not settled by these
measurements. No C2-T1m item 1(d) stop is claimed.

Reproduction (the scalar probe generator is recorded at the preceding
checkpoint):

```sh
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ComponentWalkProbe.lean > build/C2-T1n/contextual-cycle${size}-walk.log 2>&1 || exit "$?"
done
taskset -c 12-15 bash scripts/lake.sh env lean ../build/C2-T1n/ContextualBounds.lean > build/C2-T1n/contextual-association-bounds.log 2>&1
python3 build/C2-T1n/write-contextual-profile.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean -o .lake/build/lib/lean/ContextualProfileWalk.olean ContextualProfileWalk.lean > build/C2-T1n/contextual-cycle${size}-profile-compile.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ContextualProfileProbe.lean > build/C2-T1n/contextual-cycle${size}-profile.log 2>&1 || exit "$?"
done
```

Save the following as `build/C2-T1n/ContextualBounds.lean`:

```lean
import AchatesProof.Tv.MethodAssociations
open Lean Meta Elab Command AchatesProof.Tv
private def key (i : Nat) : MethodAssociations.Key :=
  ("method" ++ toString i, mkConst (.num `model i))
private def graph (count cycle : Nat) : MethodAssociations.Index := Id.run do
  let mut index : MethodAssociations.Index := {}
  for i in [:count] do
    let k := key i
    index := index.record k (toExpr i) k.2
  for i in [:cycle] do
    index := index.addDependency (key i) (key ((i + 1) % cycle))
  return index
run_cmd liftTermElabM do
  for cycle in [10,20,30] do
    for count in [200,230,270,470] do
      let index := graph count cycle
      let (result,hb) ← withHeartbeats <| pure (index.reached (key 0))
      let .ok rows := result | throwError "association probe refused"
      unless rows.map (·.ordinal) == Array.range cycle do
        throwError "association probe lost a reached method"
      logInfo m!"CONTEXT associations total={count} reached={cycle} heartbeats={hb / 1000}"
```

Save the following as `build/C2-T1n/write-contextual-profile.py`:

```python
from pathlib import Path
s = Path('lean/AchatesProof/Tv/Walk.lean').read_text()
s = s.replace('namespace AchatesProof.Tv.Walk', 'namespace AchatesProof.Tv.ContextualProfileWalk').replace('end AchatesProof.Tv.Walk', 'end AchatesProof.Tv.ContextualProfileWalk')
a = s.index('private def backwardMethods ')
b = s.index('/-- Method identities are routing hints', a)
t = s[a:b]
t = t.replace('let initPoint := fun i (point : MethodPoint) => withLCtx lctx instances do', 'let initPoint := fun i (point : MethodPoint) => withLCtx lctx instances do\n      let pointBegin ← IO.getNumHeartbeats', 1)
t = t.replace('      motives[i]!.mvarId!.assign motive', '      let pointMotive ← IO.getNumHeartbeats\n      motives[i]!.mvarId!.assign motive', 1)
t = t.replace('      points.modify (·.insert i point)', '      let pointAdmissible ← IO.getNumHeartbeats\n      logInfo m!"CONTEXT point {i} motive={(pointMotive - pointBegin) / 1000} admissible={(pointAdmissible - pointMotive) / 1000}"\n      points.modify (·.insert i point)', 1)
s = s[:a] + t + s[b:]
a = s.index('private def forwardMethods ')
b = s.index('private partial def buildTypedCached', a)
t = s[a:b]
t = t.replace('  let pairs ←', '  let profileBegin ← IO.getNumHeartbeats\n  let pairs ←', 1)
t = t.replace('  withLocalDeclD `calls', '  let profileClosure ← IO.getNumHeartbeats\n  logInfo m!"CONTEXT forward-closure {(profileClosure - profileBegin) / 1000}"\n  withLocalDeclD `calls', 1)
t = t.replace('    let tree ←', '    let profileTargets ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-targets {(profileTargets - profileClosure) / 1000}"\n    let tree ←', 1)
t = t.replace('    let step ← withLocalDeclD', '    let profileMotive ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-tree-admissible {(profileMotive - profileTargets) / 1000}"\n    let step ← withLocalDeclD', 1)
t = t.replace('''      let proofs ← points.mapIdxM fun i point =>
        forwardMethodStep doc calls point findCallee proveCallee (i != rootIndex) associations.arrayScopes''', '''      let profileProjection ← IO.getNumHeartbeats
      logInfo m!"CONTEXT forward-projections {(profileProjection - profileMotive) / 1000}"
      let proofs ← points.mapIdxM fun i point => do
        let begin ← IO.getNumHeartbeats
        let proof ← forwardMethodStep doc calls point findCallee proveCallee (i != rootIndex) associations.arrayScopes
        let finish ← IO.getNumHeartbeats
        logInfo m!"CONTEXT forward-body {i} {(finish - begin) / 1000}"
        return proof
      let profileAssembly ← IO.getNumHeartbeats''', 1)
t = t.replace('      mkLambdaFVars #[calls,ih] proof', '      let assembled ← mkLambdaFVars #[calls,ih] proof\n      let profileAssembled ← IO.getNumHeartbeats\n      logInfo m!"CONTEXT forward-proof-assembly {(profileAssembled - profileAssembly) / 1000}"\n      return assembled', 1)
t = t.replace('    let proof ← mkAppM ``Sem.Tv.WithCalls.method_induct', '    let profileFinish ← IO.getNumHeartbeats\n    let proof ← mkAppM ``Sem.Tv.WithCalls.method_induct', 1)
t = t.replace('\n    return proof\n', '\n    let profileDone ← IO.getNumHeartbeats\n    logInfo m!"CONTEXT forward-induction-projection {(profileDone - profileFinish) / 1000}"\n    return proof\n', 1)
s = s[:a] + t + s[b:]
for size in (10,20,30):
    pkg = Path(f'build/C2-T1n/cycle{size}/pkg')
    (pkg/'ContextualProfileWalk.lean').write_text(s)
    probe = (pkg/'ComponentWalkProbe.lean').read_text().replace('import AchatesProof.Tv.Walk', 'import ContextualProfileWalk').replace('Walk.buildTyped', 'ContextualProfileWalk.buildTyped')
    (pkg/'ContextualProfileProbe.lean').write_text(probe)
```

### Inner loop and impact at this checkpoint

`taskset -c 12-15 make t0` exits 0 on the final product and module-test
source: every row ok, wall 21.2 s, CPU/judged 52.3 s, factor 1.00, share
240 CPU s. No cold-Gradle recovery, MutationNativeTrace stop or external
failure occurred. The normal hook still decides the commit.

The entry's exact impact grep again selects 71 files in 28 sets. Its
nonrecursive tools glob also names directories, as at the preceding
checkpoints; those diagnostics remain in
`contextual-impact-grep-errors.log`. The selected shallow patch-pin set,
`taskset -c 12-15 bash tests/fixtures/review/M3-T18/run.sh .`, exits 0:
116 Java patch texts parsed without failure, all 44 judge plants caught,
and the six pins read as before (five not applicable, one dump stop, no
harness error). This is not the full mutation-patch command or the deep
set. Both, and the other selected shallow/deep sets, still remain before
the final gate. No set is red or edited.

### Final-source full-library result

`taskset -c 12-15 bash scripts/lake.sh build AchatesProof` exits 0. The
initial full run builds 369 jobs, including a fresh `Tv/Tests.lean`
(1,163 s) and `ScanTest` (31 s). The same four caught informational
`Error: index out of bounds` traces remain together at `Tests.lean:4519`,
as at the preceding checkpoint; no Lake job fails. The new three-member
reference module separately builds in its 249-job dependency graph. The
final full-library invocation, after that module is present, exits 0 with
all 370 jobs. Its reused jobs are not a second execution of the large
test module. No product or module-test source changed after the passing
focused checks, probes and `make t0`.

The remaining implementation boundary is the component-sized contextual
placeholder/motive/admissibility/step and final model-induction-application
assembly in `Walk.mutualLoop`/`backwardMethods` and
`ReferenceWalk.repeatingLoop`/`recursiveCertificate`, including cold
principle realization. The reached forward routing and conjunction
assembly above are now implemented; the other boundaries still require
classification or staging under the original rule. Then comes the full
production source/metadata/selection/activation/sparse/read/static/word/
class/tree/tag/component/helper schedule before helpers and theorems.
The production schedule is still the legacy one. All original full
bound/shape/source-link/expected-word probes, six-unit tv, fixture/patch/
set acceptance, permitted Tv goldens, the prover's regeneration, final
lane-T gate and review remain. No stop, prover handoff or review request
is claimed by this checkpoint.

### Checker result, raw evidence and committed resumption boundary

`taskset -c 12-15 bash scripts/tv-check.sh --self-test` exits 0, including
the replay, package and outer-wrapper checks. Decisive lines:

```text
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
```

The final refusal lines are the wrapper's expected statement/kernel plants,
not self-test failures. All product and module-test source is unchanged
since the successful focused checks, full-library build, fresh cycle
kernel audits and `make t0`. The exact forbidden-path diff against `main`
is empty (`AchatesExec`, `TvCheck`, `frontend/ir`, scripts, the promise and
the proof-suite configuration). `HEAD..main` remains empty. The task line
records the missing three-member reference-cycle fixture for the test writer;
only the module case was added. No fixture, golden, option, limit, input
count or comparison moved. The final subject uses ` (resume)`, with the
remaining work above and under the task line. No final gate, prover handoff
or review request is claimed. The commit uses the normal hook.

Raw evidence stays under `build/C2-T1n/`, outside git. Commands and probe
generators are recorded above; no raw log, trace or dump is committed.

| File | Bytes | SHA-256 |
|---|---:|---|
| contextual-focused.log | 880 | `e4286bc3357a7c23fb54febdf53ede42cad96477b8cd2edef58dd65080a6561c` |
| contextual-reference-tests.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| contextual-reference-module.log | 108 | `4101494f29ea3c83c2ab6a26d355d23d8691a37b1f76af2b52b3cc98aa8ed222` |
| contextual-library.log | 107,947 | `945e24b07a566262a66db2e13c2e1ec1fc7c2f70d087f3aea487950fc07726b4` |
| contextual-library-final.log | 107,611 | `0874f806077c0b010db5ee45f3306a9dc68566815fad38c4d0c62f39621715b8` |
| contextual-t0.log | 2,559 | `d161728d27cf8fa3e1851867af70adbc02197f5615abd42f1d81928755158289` |
| contextual-tv-check.log | 434,318 | `167eebbd42e6961b92999c0d14f390b41abda30a53bd3e0a5f447058e9d19190` |
| contextual-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| contextual-impact-grep-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| contextual-patch-pins.log | 394 | `3c6126aab18279b0ecea2c8b4251344cc5c7ff291684160da9e431505de0c29b` |
| ContextualBounds.lean | 991 | `5e05c3f993f6e434cb55203058082934f3f5a5365756919662928c1f4e4cbd87` |
| write-contextual-profile.py | 3,676 | `9092de4e439a6b03e3723ae2cd80100698d837d7a0a3e94acdaad124d9c2ad57` |
| contextual-association-bounds.log | 660 | `0f5c27f2c582ae9ebfb04929967ecb9a6a5ddc50f8a2d000bb33c4c26f1df6df` |
| contextual-cycle10-walk.log | 119 | `ec25462b788ab6eb2f12031d53ec7a3d2ec72b661aba9f010e74df85fedc4e90` |
| contextual-cycle10-profile-compile.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| contextual-cycle10-profile.log | 1,360 | `ea8dff65eb38c4fbe72a7b126ff466bb4c48dbc175cb01368d6ff5a3cc5ee001` |
| contextual-cycle20-walk.log | 121 | `d4d95a5428ff2a776a285007c0a0242c0869d4653315c19ada2fda11e6301bb3` |
| contextual-cycle20-profile-compile.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| contextual-cycle20-profile.log | 2,443 | `dc4c838c9bffe84a9870ae5410edd78e7548aee420c62904122657efe37ca35c` |
| contextual-cycle30-walk.log | 121 | `dfb614eb56907231053ff8f6f007c55fc4b2501c8e4ec551e7f560a3e03c1895` |
| contextual-cycle30-profile-compile.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| contextual-cycle30-profile.log | 3,524 | `0daea6d4b67827501772400d93168425ff1e9a5b0f20a08500989e0d4f940f78` |

## Lazy contextual component resumption: design before code

Starting at `94335b49e`, `HEAD..main` is empty and main has the first-parent
`Merge C2-T1s` marker. No merge is needed. The original source contract,
expected words, acceptance and stops remain. No new writer form is needed.

The four backward component builders eagerly allocate every member's motive,
admissibility and step metavariables before reaching its program point.
Replace this with one contextual table of persistent member slots. Creating
the table reads no members. Requesting a motive reads that member's prepared
layout row; requesting a step reads its prepared step row and requests just
its explicitly named direct motives. Every placeholder is created in the
original induction's local context and instances. The table never exports
contextual expressions into an environment cache. Reached point assignment
retains its original motive and the ordinary admissibility construction.

Walk the pending points before applying the final induction principle.
Reference loop and recursion frames share the same contextual table, instead
of copying component-sized motive/admissibility arrays. Final assembly still
supplies exactly every original member's motive, admissibility and step, in
metadata order; a missing point gets the already prepared trivial family.
An unfinished reached point refuses, rather than acquiring a trivial motive.
The final assembly and Lean's cold `fixpoint_induct` realization remain an
explicit, separate boundary: this layer does not claim they are bounded.

Pinned v4.34.1 sources inspected: `Lean/Meta/Basic.lean` (local contexts,
local instances and metavariable creation), `Lean/Data/PersistentHashMap.lean`
(the keyed insert/find and fold interfaces), and
`Lean/Elab/PreDefinition/PartialFixpoint/Induction.lean:191-267`. Lean's
principle still orders all motives, then all admissibility proofs, then all
steps by the checked metadata order. The change must preserve that order,
fixed-parameter permutations and actual universe levels. It must also choose
the root loop's step by its metadata index, rather than assuming index zero.

Module checks will cover demand, sharing, direct dependencies, lexical
context, incomplete reached-point refusal, trivial unused members and fresh
kernel checks of assembled principles. Existing scalar/reference recursion
checks and cycle diagnostics remain required. The production schedule,
original full bound/shape/source/word probes, six-unit tv, all fixture/patch/
set acceptance, permitted Tv goldens, prover, final gate and review remain.

### Implemented demand-driven obligations and regression checks

`ContextualComponent.Goals` holds a document, its completed layout, canonical
fixed arguments, the base local context/instances and an IO reference to a
persistent member map. Creation inspects no member. A motive request allocates
that row's two placeholders at the base; a step request obtains that prepared
row and only its explicit motive indices, and creates the step at the base.
Repeated requests share the exact metavariables. No contextual value enters
an environment extension or a closed certificate cache.

All four backward entry builders now walk reached points before assembling
the original principle. Scalar captured-edge quantification requests only
the named edge's motive. Reference loop/recursion frames retain the same
contextual table, replacing the component-length motive/admissibility arrays.
Actual point assignment uses the original `Induction.admissible` construction
and explicitly refuses a free variable outside the base. Final assembly
retains metadata order and every premise. Unreached points use the original
prepared trivial families. A reached point without a completed step refuses,
including when its outer step is assigned to an unfinished child. The ordinary
final type comparison and fresh kernel checks still decide the proof.

The reference loop's root now requests its actual metadata index. Its former
`steps[0]` selected the first member even when the root was another member.
`ContextualRecursionTests.ReorderedLoop` puts the join first and loop root
second, asserts index one, and proves full public `Sem.tv`, with both scalar
branches reaching the join and with a reference parameter. Its axiom audit
permits only the original three standard axioms. The direct fresh module
check exits 0. Missing test-writer fixture: a reference loop whose join
precedes its root (module coverage added, no fixture changed).

`ContextualComponentTests` freshly checks demand/sharing, exact direct
dependencies, no later-entry local in either placeholder, unused-member
assembly without allocating those members, canonical permuted fixed
arguments, actual universe levels and a nontrivial self-recursive convergence
observation whose step is its IH. It also checks index, repeated-point,
escaped-context and the three unfinished-point refusals. These checks
independently kernel-check the final application to Lean's original principle.
Both its direct fresh check and its 95-job module build exit 0. The existing
prepared-component module and the three-root reference cycle also pass. An
initial integration error changed a missing-step diagnostic to missing-
dependencies; requesting the reached step before reading its dependency
indices preserves the original test's reason, without changing its expectation.

Commands (all on cores 12 to 15, in this worktree):

```sh
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.ContextualComponentTests
taskset -c 12-15 bash scripts/lake.sh env lean AchatesProof/Tv/ContextualComponentTests.lean
taskset -c 12-15 bash scripts/lake.sh env lean AchatesProof/Tv/ContextualRecursionTests.lean
```

### Demand diagnostics and the cold-principle counter correction

A diagnostic copy, `LazyProfileWalk`, records read-only heartbeat differences
at table creation, each point/motive/admissibility/step, aggregate assembly
and final application. It uses the unchanged `ComponentWalkProbe.lean`
source, models, preparation and fresh kernel checks. No option or limit
changes. At every cycle size the new table starts with zero requested slots;
each reached step takes less than one whole user heartbeat. Each point's
motive/admissibility maxima are respectively 4/26 at every size. Final
assembly is still an aggregate, explicitly not a bounded command claim.

| Cycle | Aggregate backward assembly | Backward construction | Backward kernel | Correspondence construction | Correspondence kernel |
|---|---:|---:|---:|---:|---:|
| 10 | 6 | 6,166 | 2,218 | 7,649 | 2,605 |
| 20 | 13 | 12,244 | 4,471 | 15,221 | 5,247 |
| 30 | 20 | 18,335 | 6,718 | 22,812 | 7,884 |

Every construction and fresh kernel check passes under the default count.
No signature/expected-word conjunct is claimed by this scalar diagnostic;
it is not the original full cycle/shape/document/six-unit acceptance.

**Correction of the earlier principle-lookup interpretation:** an outer zero
heartbeat difference does not establish that a principle was already
available from imported `Funs`. A new standalone module copies only each
cycle's mutual model block under `ColdCycle.Gap`, imports no `Funs`, checks
`Environment.contains` is false, and realizes the original principle. Its
outer difference is still zero. Pinned `Lean/Environment.lean:2642-2695`
explains why: `realizeValue` preserves and restores the caller's heartbeat
counter. `Lean/Meta/Basic.lean:2715-2760` explains the realization's saved
environment/options and its own context. These are Lean's existing behavior;
this task adds no counter reset or option to product code or diagnostics.

To observe the hidden work, a diagnostic-only copy of pinned
`PartialFixpoint/Induction.lean` inserts two `IO.getNumHeartbeats` reads
**inside** the unchanged `realizeConst` callback, around the generator. Its
namespace and output suffix become `ColdProfile`/`profile_fixpoint_induct`
so it cannot warm or replace the original principle. It retains all original
proof construction and declaration checking. Its cold counts are 157, 560
and 1,234 whole heartbeats for 10, 20 and 30 members, for the generator
callback, excluding the subsequent kernel replay. All three full Lean
invocations exit 0 under the original default, including that replay. This is shared component work, not a
method-local body cost; it remains to be staged before first-theorem use.
The earlier outer-zero tables remain readings of the caller only.

Reproduction uses the existing cycle input preparation recorded above.
The two generators are recorded below; all generated probes and logs stay
under `build/`.

```sh
python3 build/C2-T1n/write-lazy-component-profile.py
python3 build/C2-T1n/write-cold-component-probe.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean -o .lake/build/lib/lean/LazyProfileWalk.olean LazyProfileWalk.lean > build/C2-T1n/lazy-component-cycle${size}-compile.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean LazyProfileProbe.lean > build/C2-T1n/lazy-component-cycle${size}.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean -o .lake/build/lib/lean/ColdProfileInduction.olean ColdProfileInduction.lean > build/C2-T1n/lazy-component-cold${size}-compile.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ColdPrincipleProbe.lean > build/C2-T1n/lazy-component-cold${size}.log 2>&1 || exit "$?"
  taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle${size}/pkg env lean ColdInsideProbe.lean > build/C2-T1n/lazy-component-cold${size}-inside.log 2>&1 || exit "$?"
done
```

Save the following as `build/C2-T1n/write-lazy-component-profile.py`:

```python
from pathlib import Path
s=Path('lean/AchatesProof/Tv/Walk.lean').read_text()
s=s.replace('namespace AchatesProof.Tv.Walk','namespace AchatesProof.Tv.LazyProfileWalk').replace('end AchatesProof.Tv.Walk','end AchatesProof.Tv.LazyProfileWalk')
a=s.index('private def backwardMethods '); b=s.index('/-- Method identities are routing hints',a)
t=s[a:b]
changes=[
('    let obligations ← ContextualComponent.create doc layout fixed', '''    let slotStart ← IO.getNumHeartbeats
    let obligations ← ContextualComponent.create doc layout fixed
    let slotEnd ← IO.getNumHeartbeats
    logInfo m!"LAZY create hb={(slotEnd-slotStart)/1000} requested={← obligations.requested}"'''),
('    let initPoint := fun i (point : MethodPoint) => withLCtx lctx instances do', '''    let initPoint := fun i (point : MethodPoint) => withLCtx lctx instances do
      let pointStart ← IO.getNumHeartbeats'''),
('      obligations.assignMotive i motive', '''      let motiveEnd ← IO.getNumHeartbeats
      obligations.assignMotive i motive
      let admEnd ← IO.getNumHeartbeats
      logInfo m!"LAZY point {i} motive={(motiveEnd-pointStart)/1000} admissible={(admEnd-motiveEnd)/1000}"'''),
('      let step ← obligations.step i', '''      let stepStart ← IO.getNumHeartbeats
      let step ← obligations.step i
      let stepEnd ← IO.getNumHeartbeats
      logInfo m!"LAZY step {i} hb={(stepEnd-stepStart)/1000} requested={← obligations.requested}"'''),
('    let induction ← obligations.assemble (mkConst name fn.constLevels!)', '''    let assemblyStart ← IO.getNumHeartbeats
    let induction ← obligations.assemble (mkConst name fn.constLevels!)
    let assemblyEnd ← IO.getNumHeartbeats
    logInfo m!"LAZY aggregate-assembly hb={(assemblyEnd-assemblyStart)/1000} requested={← obligations.requested}"'''),
('    goal.assign proof', '''    goal.assign proof
    let finishEnd ← IO.getNumHeartbeats
    logInfo m!"LAZY aggregate-final-application hb={(finishEnd-assemblyEnd)/1000}"''')]
for old,new in changes:
 assert t.count(old)==1,old
 t=t.replace(old,new,1)
s=s[:a]+t+s[b:]
for size in [10,20,30]:
 p=Path(f'build/C2-T1n/cycle{size}/pkg')
 (p/'LazyProfileWalk.lean').write_text(s)
 probe=(p/'ComponentWalkProbe.lean').read_text().replace('import AchatesProof.Tv.Walk','import LazyProfileWalk').replace('Walk.buildTyped','LazyProfileWalk.buildTyped')
 (p/'LazyProfileProbe.lean').write_text(probe)
```

Save the following as `build/C2-T1n/write-cold-component-probe.py`:

```python
from pathlib import Path
pinned=Path('/cache/elan/toolchains/leanprover--lean4---v4.34.1/src/lean/Lean/Elab/PreDefinition/PartialFixpoint/Induction.lean')
s=pinned.read_text(); s=s[s.index('namespace Lean.Elab.PartialFixpoint'):s.index('\ndef isInductName')]
s=s.replace('namespace Lean.Elab.PartialFixpoint','namespace Lean.Elab.PartialFixpoint.ColdProfile',1)
s=s.replace('let inductName := name ++ postFix','let inductName := name ++ `profile_fixpoint_induct',1)
s=s.replace('  realizeConst name inductName do\n', '  realizeConst name inductName do\n  let profileStart ← IO.getNumHeartbeats\n',1)
s+='\n  let profileEnd ← IO.getNumHeartbeats\n  logInfo m!"COLD inside {inductName} hb={(profileEnd - profileStart) / 1000}"\n\nend Lean.Elab.PartialFixpoint.ColdProfile\n'
s='import Lean.Elab.PreDefinition.PartialFixpoint.Induction\n'+s
for size in [10,20,30]:
 p=Path(f'build/C2-T1n/cycle{size}/pkg')
 original=(p/'Funs.lean').read_text(); root=original.index('def rv.Gap.f0 ')
 a=original.rfind('mutual\n',0,root); b=original.index('\nend',root)+4
 block=original[a:b].replace('rv.Gap.','ColdCycle.Gap.')
 header='import AchatesProof.Tv.ContextualComponent\nset_option maxRecDepth 16384\n'
 outer='''
open Lean Meta Elab Command
run_cmd liftTermElabM do
  let target := ``ColdCycle.Gap.f0 ++ `fixpoint_induct
  logInfo m!"COLD before={(← getEnv).contains target}"
  let (name, hb) ← withHeartbeats do
    let name ← realizeGlobalConstNoOverloadCore target
    discard <| getConstInfo name
    return name
  logInfo m!"COLD realized={name} hb={hb / 1000}"
'''
 (p/'ColdPrincipleProbe.lean').write_text(header+block+'\n'+outer)
 (p/'ColdProfileInduction.lean').write_text(s)
 header=header.replace('import AchatesProof.Tv.ContextualComponent','import AchatesProof.Tv.ContextualComponent\nimport ColdProfileInduction')
 inside='''
open Lean Meta Elab Command
run_cmd liftTermElabM do
  PartialFixpoint.ColdProfile.deriveInduction ``ColdCycle.Gap.f0 false
'''
 (p/'ColdInsideProbe.lean').write_text(header+block+'\n'+inside)
```

### Final-source library, inner loop and remaining boundary

`taskset -c 12-15 bash scripts/lake.sh build AchatesProof` exits 0,
372 jobs. Its fresh `Tests.lean` (1,208 s) and `ScanTest` (31 s) retain
only the same four caught informational `Error: index out of bounds`
traces at `Tests.lean:4519` as before this checkpoint. No Lake job fails.
The final invocation also exits 0 with 372 jobs, including the strengthened
escaped-context test: its late local appears in a separately checked, valid
admissible observation, so that refusal checks lexical scope rather than
an unsupported predicate. Other reused jobs in that final invocation are
not a second execution of the large test module.

`taskset -c 12-15 make t0` passes: wall 24.4 s, CPU/judged 82.0 s,
factor 1.00, share 240 CPU s, no failed or limited step. The normal commit
hook still decides the commit. The exact forbidden-path diff against main
is empty (`AchatesExec`, `TvCheck`, `frontend/ir`, scripts, the promise and
the proof-suite build configuration); no fixture or golden changes.

The unchanged impact grep selects 28 sets / 71 files.
`taskset -c 12-15 bash tests/fixtures/review/M3-T18/run.sh .` exits 0:
116 patch texts, 44 judge plants, six pins, no failures. Its deep command,
the full mutation-patch command, and all other selected shallow/deep runs
remain for the full acceptance. No observed set is red or edited.

The next implementation boundary is the aggregate in
`ContextualComponent.Goals.assemble` and cold model-principle generation.
The reached forward targets/admissibility aggregate still needs its final
classification/staging too. The per-member contextual obligations above do
not settle those aggregates. Then comes the full production source/metadata/
selection/activation/sparse/read/static/word/class/tree/tag/component/helper
schedule before helpers and theorems; production still has its legacy
schedule. All original bound/shape/source-link/expected-word probes, six-unit
tv, fixture/patch/set acceptance, permitted Tv goldens, prover regeneration,
final lane-T gate and review remain. There is no new writer form or
C2-T1m item 1(d) stop. The final subject uses ` (resume)`; this checkpoint
claims no prover handoff, final gate, review request or Done status.

### Checker result and saved resumption boundary

`taskset -c 12-15 bash scripts/tv-check.sh --self-test` exits 0.
Replay, package and outer-wrapper checks all pass; the decisive summaries are:

```text
self-test suite honest, kernel, forge, overlap, names: ok
tv-check replay self-test: ok (17 package variants, N-level plants and suite sets)
tv-check self-test: ok (22 plants and 22 honest forms)
tv-check: 1 accepted, 1 validated, 0 uncovered
```

The wrapper's final statement/kernel refusals are its expected plants.
No product source changed after the passing library, cycle proofs and t0;
the final module build also checks the strengthened scope test. All commands
have ended. The normal hook decides the commit. `STATUS.md` names the next
aggregate/principle boundary and every remaining acceptance item, with the
` (resume)` subject and no final handoff.

Raw evidence remains under `build/C2-T1n/`, outside git; reproduction commands
and generators are recorded above. No raw log, trace or dump is committed.

| File | Bytes | SHA-256 |
|---|---:|---|
| lazy-component-unit.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| lazy-component-tests.log | 106 | `f0b68997d2d5365ef0b64a0d2abafc0cc77ea20e1d79eb48e1449d08d1548b8a` |
| lazy-component-reference.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| lazy-component-library.log | 107,962 | `5cea3aab91da81f1fc37e4cb55f1144ce628d3700744b39f88ac72924cbf40fe` |
| lazy-component-library-final.log | 107,679 | `b574d2c8543f05e2fb1d18f68b0c449b488b1a49abb387251da997e208b14f2f` |
| lazy-component-t0.log | 2,559 | `ea82097e86bc8682e07e4282cfa206e7e97dfcfe70226a0a11086d6339237b9a` |
| lazy-component-tv-check.log | 434,390 | `922d3e114a78f4178c145649ddaaa2cb71cf0eccb9e0c5a0b21dedb4cfd32c2b` |
| lazy-component-impact-files.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |
| lazy-component-impact-errors.log | 2,557 | `ef578c26a1a4cde8d3198f4090b3b892e443a630360c14e94ef9a1a6a6b66fd5` |
| lazy-component-patch-pins.log | 394 | `3c6126aab18279b0ecea2c8b4251344cc5c7ff291684160da9e431505de0c29b` |
| write-lazy-component-profile.py | 2,420 | `e00e33b8978be225312e51c9b393e494fcb10cb2f248f7cb854d189aac61ceeb` |
| write-cold-component-probe.py | 2,034 | `66e3b2cea9dad14f73bfa1624160107967a692387b251144a3ec1d2e49d77f7f` |
| lazy-component-cycle10.log | 1,641 | `2bff4ef11a9889c847e67c6ece166001df321b8c3da09999f440f49c82c31e70` |
| lazy-component-cycle20.log | 3,005 | `0922bd5b915301726eb87cece75e675ed714ac2d2db9321031d8848100ce01a1` |
| lazy-component-cycle30.log | 4,365 | `a1dc5951169e968adf62f847f58228bf7758b9c0257591d2ea611763dc80d91d` |
| lazy-component-cold10-inside.log | 60 | `ac0b3e750f39f9089a0a5bf5579a6e3c7fd36bd2d09984e7b6d93875d7e4e891` |
| lazy-component-cold20-inside.log | 60 | `ab9a6cdd6bddc5a25730f175decbe84920a03404334111b0ed91717b9c1f7ee0` |
| lazy-component-cold30-inside.log | 61 | `b16fe8470287d43ccb6ecd36cd93abff2c8a119ad361c67a249ac5fbe99ebc24` |

## Packed induction resumption: design before code

Starting at `7319cf5e0`, `HEAD..main` is empty and main has the first-parent
`Merge C2-T1s` marker. No merge is needed. The C2-T1s source form, expected
words, original acceptance and stops are unchanged. The next boundary is
aggregate contextual application and the cold whole-component induction
generator, rather than another contextual slot allocation.

Pinned Lean v4.34.1 sources inspected in this resumption:
`Lean/Elab/PreDefinition/PartialFixpoint/Induction.lean:191-267`,
`Lean/Meta/PProdN.lean`, and `Init/Internal/Order/Basic.lean:225-246,470-486,
742-759`. Lean's generator builds all motives/admissibility premises/steps
and projects the joint conclusion; `PProdN` uses right-nested products, with
the final member unwrapped and a singleton unchanged. `fix_induct` itself
requires only a joint admissible predicate and one closed preservation
proof. `admissible_and` and the two `admissible_pprod_*` theorems prove the
needed binary combination and projection operations. None of those
operations needs the generated component-sized induction telescope.

The next library layer will represent an admissible joint observation,
a checked projection that lifts admissibility, and a preservation rule
whose source is an explicit global joint predicate. Binary combination
uses two already named child observations/rules; projection composition
uses two already named projections. Rule source and target remain separate:
a member may need another member's IH, so combining independent local
fixed-point proofs would be unsound. Only the final joint preservation
rule permits `fix_induct`. Projection/weakening of an IH requires an
explicit checked implication. All definitions/theorems in this layer
are generic; they inspect no metadata and enumerate no component.

Small module checks will connect these operations to actual cold Lean
`partial_fixpoint` mutual models, retain every cross-member IH, and freshly
kernel-check the resulting convergence proofs with the normal axiom audit.
They must not realize the standard model `fixpoint_induct` declarations.
This is the algebra for subsequent model-specific staged commands, not
a claim that the current `Goals.assemble` aggregate or cold principle
generation is already replaced. The remaining closed row/name schedule,
contextual sparse assembly, reached-forward assembly and production emitter
integration still have to implement that connection under the original
per-command bound. No generated declaration of a new kind, writer form,
trusted path, option, limit or promise change is needed by this layer.

### Implemented packed certificates and cold-model checks

`PackedInduction.lean` adds generic checked projections, admissible
observations, binary observation/rule combination, explicit direct-IH
selection and a final application of Lean's existing `fix_induct`. Each
operation uses one projection/observation or two children. A `Rule` retains
an explicit source predicate separate from its target. The final theorem
requires that source to be the complete observation, so proving each
member under an unrelated local IH cannot close mutual induction. No
metadata, cache, generated declaration or source list is read in this layer.
No current `Walk`/`ContextualComponent` consumer changes yet.

`PackedInductionTests.lean` defines a cold native three-member cycle. Each
edge changes the varying scalar argument; fixed type/value arguments appear
in different binder positions. It constructs a genuine divergence proof
for each original model, at actual universe levels zero and one. All six
proofs are kernel-checked against types naming the original model, not just
the inferred generic packed conclusion. Every direct edge uses its callee's
IH through `Rule.weaken`; the test verifies that the current member's IH
has the wrong type for that selection. The observation tree also contains
a trivial unused sibling, so its shape differs from the model's packed
product and its rule must still be supplied. The last product member is
projected without assuming another pair wrapper.

Neither the ordinary nor the mutual `fixpoint_induct` declaration may exist
for any member before or after these checks. The test instead extracts
the real compiler body's joint `fix` application and retains its original
CCPO instance and monotonicity witness. The final comparison uses `.all`
transparency because the model definitions are irreducible to the normal
meta-level reducer; the independent kernel check explicitly uses the
original-model target type. No product comparison, option or rule changes.

Additional pinned API inspection: `Lean/Meta/AppBuilder.lean:333-411` says
`mkAppM` fills implicit arguments only *before* its last explicit argument.
The projection constructors' trailing CCPO instances therefore use
`mkAppOptM` with explicit instance slots. `Lean/Meta/Tactic/AuxLemma.lean:33-84`
says `mkAuxLemma` caches by type by default. The new audit explicitly uses
`cache := false` and synchronous declaration checking, then permits only
`propext`, `Classical.choice` and `Quot.sound` in the axiom audit. This
ensures each tested proof is freshly checked.

The small module's driver deliberately enumerates its three members. It is
a correctness test of the certificate algebra, not the future preparation
schedule or a bound measurement. There is no claim that this removes the
aggregate contextual application or cold shared generator from production.

Commands (cores 12 to 15, this worktree):

```sh
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.PackedInduction
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.PackedInductionTests
taskset -c 12-15 bash scripts/lake.sh env lean AchatesProof/Tv/PackedInductionTests.lean
taskset -c 12-15 bash scripts/lake.sh build AchatesProof
taskset -c 12-15 make t0
```

All exit 0. The final library build reports 374 jobs, freshly building the
new final test in 1.4 seconds; existing unchanged modules are reused/replayed.
The replay includes the same caught informational traces at
`Tests.lean:4519`, with no failed job. The fresh direct test is silent and
exits 0. `make t0` passes: wall 28.5 s, CPU 35.1 s, factor 1.69, judged
20.8 s, share 240 CPU s, no failed or limited step. The normal hook still
decides the commit. The forbidden-path diff against main is empty, as is
the diff of fixtures, goldens and `lean/ProofRegression`.

The exact impact grep in the task still selects 28 sets / 71 files; this
checkpoint changes no emitted form or existing consumer. The branch's
remaining selected shallow/deep runs and full patch check remain mandatory
before its one final lane-T gate. No set was observed red or edited here.

### Next integration boundary after packed induction algebra

Next implement model-specific bounded preparation of the joint fixed-point
interface and the member projection/observation/rule families using this
algebra. Their original-model links and types must themselves meet the
per-command bound; copying the whole packed type/body into one declaration
or realizing Lean's curried whole-component principle is not sufficient.
The small cold-model test above does not establish those links at scale.
Then integrate the named families into sparse contextual assembly, removing
the aggregate `Goals.assemble` loop and cold principle realization from the
scheduled path. Finish the classification/staging of the reached forward
target/admissibility aggregate as well. Production still uses the legacy
schedule and original principles.

The full source/metadata/selection/activation/sparse/read/static/word/class/
tree/tag/component/helper schedule, original full bound/shape/source-link/
expected-word probes, six-unit tv, fixture/check/patch/set acceptance,
permitted Tv goldens, prover regeneration, final lane-T gate and review all
remain. No new writer form or C2-T1m item 1(d) stop has been established.
The checkpoint subject ends ` (resume)` and makes no final handoff.

Raw evidence is under `build/C2-T1n/`, outside git; only its summary and
reproduction commands above are committed.

| File | Bytes | SHA-256 |
|---|---:|---|
| packed-induction-build.log | 95 | `33b65414d3ccf52081db5a1f5cd592f1508795b8f6495d72571c368d37cd0c37` |
| packed-induction-tests.log | 102 | `d495549ec50dca3f7e07c0f1531c7b6cf12681289531adb8ef36aed9e993c22a` |
| packed-induction-fresh.log | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| packed-induction-library-final.log | 107,675 | `83de1b711a2413305da83f39306542f4df7b04c445357c1c3f4d380f4534c666` |
| packed-induction-t0.log | 2,559 | `a273bf7e29f46439b2b732d0e87adf6ab14d0ef32c9b6a037739d3f8337d87af` |


## Original fixed-point interface resumption: design before code

Starting at `ab0f454a4`, `HEAD..main` is empty; main includes
`Merge C2-T1s`. This resumption follows the recorded next step: the closed
model-specific interface, before contextual integration. The source form
and all original acceptance and stop rules remain unchanged.

The first audit is the link to the compiler's actual joint fixed point.
The certificate algebra can combine named binary children, but its domain,
CCPO instance, functional and monotonicity witness must be available without
copying a component-sized expression into a declaration. A correctness test
that extracts the whole body is insufficient. Inspect the pinned compiler
and cold cycle models to determine which of those expressions are already
named, and test any candidate alias/link at the default count before adopting
it. Diagnostic probes live under `build/C2-T1n/`; no production scheduling
change is made until that interface meets the rule. If the representation
requires a writer change outside this task, record the precise need and stop
under the task's existing source-form/decision rule.

### Inspected compiler interface and source-link result

Pinned Lean v4.34.1 sources inspected:

- `Lean/Elab/PreDefinition/PartialFixpoint/Main.lean:113-220`: the
  compiler builds the full right-nested product type and CCPO instance,
  replaces each recursive call with a projection of that product, packs
  the member functionals, and stores the resulting joint `fix` as
  `declNameNonRec`. User-facing members project that constant.
- `Lean/Meta/Order.lean:52-58,93-101`: `mkFixOfMonFun` supplies the
  functional implicitly from the monotonicity witness's type; the resulting
  kernel term still contains it as an explicit argument of `fix`.
- `Lean/Meta/PProdN.lean:17-28,96-139`: the final product member is
  unwrapped; unpacking/projection operates on the nested expression, with
  no named boundary between its suffixes.
- `Lean/Meta/Closure.lean:434-452` and
  `Lean/Meta/Tactic/AuxLemma.lean:43-83`: `namedValue` infers the type,
  closes the expression and checks a definition; naming a term does not
  avoid checking its inline value/type. `DocumentFacts.equation` checks
  its equality through an ordinary auxiliary lemma.

On each existing cold cycle of 10, 20 and 30 members, the actual compiler
constant is `rv.Gap.f0.mutual`. Its `fix` arguments have these forms:

| Argument | Head / form |
|---|---|
| Joint type | inline `PProd` tree |
| Joint CCPO | inline `Lean.Order.instCCPOPProd` tree |
| Functional | inline lambda over the joint approximant |
| Monotonicity | named `rv.Gap.f0.mutual._proof_1` |

The monotonicity witness can be reused directly; its diagnostic alias below
is not a required preparation step. Its name does not provide separate
names for the inline type, instance or functional appearing in its type.
The original `fix` application includes those expressions even though
Lean's compiler inferred its functional from this witness.

Two candidate routes were checked under the unchanged default heartbeat
count. The table reports **raw heartbeat counters**; Lean's displayed
heartbeat unit is 1,000 of these counters. `Elab.async := false` only makes
these diagnostic declaration checks synchronous, as in the existing audit;
no heartbeat/recursion option or initial counter is changed. Timing the
operations excludes the initial whole-body extraction, so this is already
growth within the attempted preparation, before extraction's own cost.

| Checked operation | 10 members | 20 members | 30 members |
|---|---:|---:|---:|
| Name raw joint type | 1,202 | 1,667 | 2,129 |
| Name raw joint CCPO | 3,804 | 6,416 | 9,030 |
| Name raw functional | 22,668 | 44,015 | 66,465 |
| Name monotonicity witness (diagnostic only) | 25,546 | 48,879 | 73,306 |
| Largest binary type-alias step | 750 | 750 | 751 |
| Link binary type root to original type | 968 | 1,141 | 1,309 |

The first route merely names the extracted raw expressions: it still pays
for the entire component in those declarations. The second route names
right-nested type aliases bottom-up, one product at a time. Its individual
steps are stable, but the final checked equation between that root and the
compiler's original inline type still grows with the component. This is
the same source-link boundary that made proof-side aliases insufficient
for the flat IR lists before C2-T1r. The small counts here are not a limit
failure: the rule is independence from the component's size, including
source links, rather than staying below the limit at thirty members.

All three probe commands exit 0 and assert that no ordinary or mutual
`fixpoint_induct` for any member has been realized. The probes create actual
checked auxiliary definitions and the type-link lemma. They do not establish
any bound acceptance or nontrivial new model theorem. Their enumeration of
members is diagnostic, as in the earlier packed-algebra correctness test.

### Stop: the packed route needs a bounded model-source interface

The proposed packed route cannot be scheduled as previously described with
these inline compiler inputs. It needs a model-source interface whose joint
type/order and functional have bounded named parts, together with checked
links to the original model that themselves use only a bounded part. A
functional assembled from newly named per-member bodies alone leaves its
comparison with the original whole inline functional unresolved. Reusing
`_proof_1` also leaves that inline functional in the typed `fix_induct`
application. Neither observation supplies the missing bounded source link.

The present writer emits ordinary mutual `partial_fixpoint` blocks:
`frontend/emit/.../LeanEmitter.java:622-636,698-707`. It supplies none of the
bounded joint-domain/functional interfaces above. C2-T1s bounds `Ir.doc`'s
lists and changes no model source. A writer route for this interface would
therefore extend the model writer beyond C2-T1n's permitted `TvEmitter.java`
changes. No such writer or compiler change is made here. The architect may
instead specify another construction that meets the original bound; these
two failed routes are not a proof that every possible construction fails.

This is the entry's explicit stop, “A need for another writer form stops the
task,” and its next step is an architect decision on the bounded original
model interface. The observed cost is **component-wide**, not the method's
own: each cycle member keeps the same small equation and one direct edge.
Thus this record does not invoke the separate method-own-cost alternative
of decision C2-T1m item 1(d), or claim that the cycle capacity is restored.
No promise or acceptance criterion is narrowed.

Only `STATUS.md` and this note change in this resumption. Existing product
code, compiler, writer, checker, semantics, fixtures and goldens are retained.
The previous packed algebra remains a small correctness result. Production
integration and every acceptance item in the preceding section remain open:
the original probes, six-unit tv, all fixtures, full patch/selected-set
acceptance, prover regeneration, final lane-T gate and review. No new set is
observed red, and no set is edited. There is no gate/review/prover handoff.

### Reproduce the interface diagnostic

Use the existing `cycle10/pkg`, `cycle20/pkg` and `cycle30/pkg` models whose
construction is recorded earlier in this note. Save the following as
`build/C2-T1n/write-packed-interface-probe.py`:

```python
from pathlib import Path
probe = '''import AchatesProof.Tv.PackedInduction
import AchatesProof.Tv.DocumentFacts
import Funs
set_option maxRecDepth 16384
open Lean Meta Elab Command AchatesProof.Tv

run_cmd liftTermElabM do
  let root := mkConst ``rv.Gap.f0
  let some info := PartialFixpoint.eqnInfoExt.find? (← getEnv) root.constName!
    | throwError "missing metadata"
  let compiled ← getConstInfoDefn info.declNameNonRec
  let body ← info.fixedParamPerms.perms[0]!.instantiateLambda compiled.value #[]
  let some joint ← whnfUntil (PProdN.stripProjs body.eta) ``Lean.Order.fix
    | throwError "missing joint fix"
  let_expr Lean.Order.fix packed inst F mono := joint | throwError "invalid joint fix"
  let describe := fun (label : String) (value : Expr) => do
    logInfo m!"INTERFACE {info.declNames.size} {label} head={value.getAppFn.constName?.getD .anonymous} isLambda={value.isLambda} constants={value.getUsedConstants.size}"
  logInfo m!"INTERFACE {info.declNames.size} compiled={info.declNameNonRec}"
  describe "type" packed
  describe "instance" inst
  describe "functional" F
  describe "monotone" mono
  for (label,value) in [("type",packed),("instance",inst),("functional",F),("monotone",mono)] do
    let (_,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) do
      let value ← DocumentFacts.namedValue value
      discard <| inferType value
    logInfo m!"INTERFACE {info.declNames.size} name-{label} raw_hb={hb} hb={hb/1000}"
  let types ← PProdN.unpack packed info.declNames.size
  let mut namedType := types.back!
  let mut largest := 0
  for type in types.pop.reverse do
    let (next,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) do
      DocumentFacts.namedValue (← mkPProd type namedType)
    largest := max largest hb
    namedType := next
  logInfo m!"INTERFACE {info.declNames.size} binary-type max_raw_hb={largest} hb={largest/1000}"
  let (_,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) do
    discard <| DocumentFacts.equation packed namedType
  logInfo m!"INTERFACE {info.declNames.size} type-original-link raw_hb={hb} hb={hb/1000}"
  for name in info.declNames do
    unless !(← getEnv).contains (name ++ `fixpoint_induct) &&
        !(← getEnv).contains (name ++ `mutual_fixpoint_induct) do
      throwError "realized component principle"
'''
for n in [10,20,30]:
    Path(f'build/C2-T1n/cycle{n}/pkg/PackedInterfaceProbe.lean').write_text(probe)
```

Then run, in this worktree (cores 12 to 15, 16 GB):

```sh
python3 build/C2-T1n/write-packed-interface-probe.py
for size in 10 20 30; do
  taskset -c 12-15 bash scripts/lake.sh -C "build/C2-T1n/cycle${size}/pkg" env lean PackedInterfaceProbe.lean > "build/C2-T1n/packed-interface-cycle${size}.log" 2>&1 || break
done
taskset -c 12-15 make t0 > build/C2-T1n/packed-interface-t0.log 2>&1
```

`make t0` exits 0: wall 24.5 s, CPU 28.8 s, factor 1.69, judged
17.0 s against the 240 CPU-s share; no failed or limited step. The normal
pre-commit hook still decides the commit. The stop commit's subject has
no resumption/wait/prover marker, as the brief requires for a writer-form
stop. No command is left running.

Raw diagnostics stay outside git; the source and decisive results above
are the committed evidence.

| File | Bytes | SHA-256 |
|---|---:|---|
| write-packed-interface-probe.py | 2,453 | `bfa01c268f7ad0186d251ff07790262fd0ceeab7b9fffd5d75ade165735f7f63` |
| packed-interface-cycle10.log | 593 | `9aedb9d2b10ba563f66d2eff96cfb6cecdf2216a7a94830015f6f608e9b85d10` |
| packed-interface-cycle20.log | 594 | `54f84d82e7d7bf9bba1701750c008c690893aea28266c0e24c7cce7bea1e26da` |
| packed-interface-cycle30.log | 594 | `846ea4ade7a3d358169ab4bdf0da6d5be5ed88a496fc3a59d5cae82728fe70ac` |
| packed-interface-t0.log | 2,578 | `19efb4996051ebb05be6d81d5b05a8bdf73b36e8c0725f7855a4cd9ece289b7f` |

## C2-T1u resumption: component-part design before code

Main is merged as `bd7306657` (including `Merge C2-T1u`, C2-T1s and
C2-T1k). The previous stop is answered by decision C2-T1u, read whole,
and the task entry and binding rules were read again. Its fixed component
part contains at most 256 lifted methods; loops and joins belong to their
own method. This changes the permitted unit of preparation, not the model
writer or any result/heartbeat option.

Choose the raw-interface route already measured above: read the pinned
compiler's `PartialFixpoint.eqnInfoExt` and `declNameNonRec`, instantiate its
fixed-parameter permutation, strip projections, and expose its actual
`Lean.Order.fix` application. Name its raw joint type, original CCPO instance
and functional with `DocumentFacts.namedValue`; reuse the compiler's named
monotonicity witness. Any aliases or links are checked with the original
terms, never substituted by an unchecked assertion. This command reads one
component part only. Cache keys include the actual model, universe levels
and fixed arguments; open facts must be closed over their context or stay
local. No ordinary/mutual `fixpoint_induct` is realized on this route.

Member observation/projection and preservation preparation uses the packed
algebra's checked original-domain projections. Each member's preservation
rule retains the full joint observation as source; its explicit direct-IH
selection supplies all and only the needed member assumptions. Binary named
observations/rules combine already named children. The final joint rule
proves the least-fixed-point observation using `PackedInduction.prove`, and
member links project that named conclusion against the original model.
Source inspection, type checking and functional reduction can read that
same component part (up to 256 methods), never another component. A callee
outside it contributes its already named convergence theorem, not its
compiler fixed-point body. Document metadata, expected words and reader
facts keep the earlier source-part schedule; no theorem recomputes a whole
document or activation closure.

The intended library commands prepare the component interface once by its
root, prepare named member observations/steps, combine named children and
close/project the result before the first method theorem. Each reads one
component part or a fixed number of named children. Their emitted lines are
`achates_tv_*` library commands; generated declarations remain only closed
`_tv_data_*` definitions and auxiliary lemmas without declaration ranges,
as `achates_tv_helper` already makes. The theorem's `achates_tv` uses named
facts and the original statement. Exact command syntax and production
integration are deferred until the source interface passes the new boundary.

`TvEmitter` will classify recursive SCCs using the same lifted-call graph
as `call.recursive`. All members above 256 get `call.component`; the covered
table stays unchanged and the existing unsupported-callee propagation
withholds callers' theorems. The module test will hold 256/257-member cycles
and an external caller of each. The exact C2-T1u naming paragraph is copied
only with that implementation. A census over fixtures, the six generator
units and review model builders precedes acceptance; an observed component
above 256 is a stop, not an invitation to change this bound.

First preflight the unchanged cold cycle's `Funs` module at 256, using the
same method equations as the note's existing 10/20/30 cycles and the actual
model writer. Then probe interface preparation at 10/20/30/256 under the
default count, including source extraction/checking and links. This avoids
building more automation on a source size the compiler cannot produce.
If `Funs` fails at 256, or a cycle declaration reaches the default count,
C2-T1u item 2 explicitly stops the task for the architect; no alternative
bound, writer form, compiler change or heartbeat change is attempted.

Pinned compiler reading for this route is the same v4.34.1 API documented
under “Inspected compiler interface and source-link result”: Main.lean
113–220, Meta/Order.lean 52–58/93–101, PProdN.lean and AuxLemma.lean. The
compiler makes the joint type/order/functional inline; C2-T1u now explicitly
permits checking each within its bounded component part. The original-model
links must still be checked and the original global acceptance remains.

### Stop: the cold 256-member model fails before proof preparation

The prescribed source preflight fails before any Tv automation. The
unchanged actual CLI checks and emits a 402-method document holding the
256-member cycle, then `Types` and `Consts` build successfully. `Funs`
fails at its mutual block's first line (1786), which begins the component
containing `rv.Gap.f0`. The command exits 1:

```text
✔ [33/35] Built Types
✔ [34/35] Built Consts
✖ [35/35] Building Funs
error: Funs.lean:1786:0: (deterministic) timeout at `whnf`, maximum number of heartbeats (200000) has been reached
Some required targets logged failures:
- Funs
error: build failed
```

There is no `Tv` build, new preparation command, realized induction
principle or altered heartbeat option in this preflight. The source has
the actual writer's existing `maxRecDepth 16384` and no `maxHeartbeats`.
The diagnostic copies live under `build/`; no fixture or golden is edited.
The source failure alone meets C2-T1u item 2's explicit stop:

> if a declaration of the cycle part reaches the default count at 256
> methods, or the cold cycle's own `Funs` module does not build there, the
> builder stops and writes it for the architect. No other bound is chosen
> in the task.

This is the latter condition. No smaller component bound, compiler change,
new writer form or limit change is attempted. The architect needs to route
this failed prerequisite. The previous packed proof algebra and all
prepared stages stay as committed; no new correctness or capacity claim is
made. No production code is changed in this resumption. Every later
integration/shape/bound/six-unit/fixture/patch/set acceptance item remains
open. No review set was run or observed red, and none was edited. There is
no prover or review request, no gate (this resumption is records only), and
the stop commit has no resumption marker.

Reproduction uses the note's original review cycle builder, read only. Copy
its source under build and change only the chain's modulus and range to
C2-T1u's prescribed 256; the method equations remain identical:

```sh
python3 - <<'PYGEN'
from pathlib import Path
import subprocess
root = Path.cwd()
base = root / "build/C2-T1n"
base.mkdir(parents=True, exist_ok=True)
s = (root / "tests/fixtures/review/M12-T5b/tools/gen.py").read_text()
a = s.index("    chain = ")
b = s.index("    gsub = ", a)
s = s[:a] + s[a:b].replace("% 10", "% 256").replace("range(10)", "range(256)") + s[b:]
gen = base / "cycle256-gen-reproduce.py"
gen.write_text(s)
folder = base / "cycle256"
folder.mkdir(exist_ok=True)
subprocess.run(["python3", str(gen), str(folder / "Rv.ir.json")], check=True)
PYGEN
bin/achates check --out build/C2-T1n/cycle256/manifest.json build/C2-T1n/cycle256/Rv.ir.json
bin/achates lean --manifest=build/C2-T1n/cycle256/manifest.json --out=build/C2-T1n/cycle256/pkg build/C2-T1n/cycle256/Rv.ir.json
taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle256/pkg build Types Consts Funs > build/C2-T1n/component-preflight-256-funs.log 2>&1
```

The actual first generation cloned `rv.Gap#f0(I)I` from the note's
existing cycle30 IR, set each member's id, base return and next callee,
kept all non-cycle methods, and sorted as the original generator does.
The independent reproduction above was run through generation only and
confirmed **byte-equal IR** with that first input. No compiler rerun was
needed to reproduce a deterministic source timeout. The driver was
`python3 build/C2-T1n/preflight-component.py 256`, foreground throughout;
its log records check=0, emit=0, funs=1. It has ended. There is no command
left running.

Raw evidence remains outside git. The IR exceeds 1 MB and is not committed;
its exact generation, decisive result, size and checksum are recorded here:

| File under build/C2-T1n | Bytes | SHA-256 |
|---|---:|---|
| preflight-component.py | 1,616 | `fce940d3aaca6b93ca71dd1cc154d2e63eda0e543ec0966520ec3ebffa0a36ae` |
| component-preflight-256-driver.log | 399 | `53defd80103c76fb2ed06e3e36509a881552e15f801fbb8cadceaf3f14bcef81` |
| component-preflight-256-check.log | 202 | `8a7d1c8db95b54fb226cb30d12fc73f967725951ebdba84b9316b9a3bd46b794` |
| component-preflight-256-emit.log | 406 | `0313610282c0784624489a93c7baf149709b56f468635245a89f95dec599a8f7` |
| component-preflight-256-funs.log | 1,331 | `875ca701fb5b41e30ff8f51c37a5d0a80ddb64f4f174c436302f84ebcbafe957` |
| cycle256/Rv.ir.json | 1,031,815 | `1fbcb68c6ccc81b48cb1019133a44ec4cf8f462300402edd8fe7d67dbfa97ecb` |
| cycle256/pkg/Funs.lean | 192,878 | `f6e09c0a8b3ab0c52246e608aeae78aab35484b954e8c9daf7ea67b773ad7dde` |

### Inner-loop validation of the source stop

`taskset -c 12-15 make t0` exits 0, every step ok (Gradle tests
memoized): wall 23.5 s, CPU 28.2 s, factor 1.00, judged 28.2 s
against the 240 CPU-s share. The log is 2578 bytes,
SHA-256 `6cfb40965c999f1f5ed27359c935d08c8d194e10992e72c9ddedbb7594738f32`.
The normal pre-commit hook still decides the commit. Only STATUS.md and
this note differ from the merged main; no raw evidence is staged.


## C2-T1v resumption: block-source design before code

Resuming from `42bdf8ca0`, merge main first (including `Merge C2-T1v`),
then reread the complete amended C2-T1n entry, binding rules and decisions
C2-T1m item 1, C2-T1r, C2-T1u and C2-T1v. C2-T1v withdraws 256 as a
component bound. The permitted source part is one emitter mutual block
within C2-T1w's eventual J/S bound, including loop/join functions. No
validation-only bound or `call.component` kind is added without the named
fallback's required measurements. Until C2-T1w merges, work only on cold
cycles that build (the existing builder at no more than 128 members). No
measurement here is acceptance at the eventual bound or at the real size.

Choose the raw original-interface route: extract the actual compiler
`Lean.Order.fix` of one block from `PartialFixpoint.eqnInfoExt`, with the
root member's canonical fixed-parameter permutation. Close the joint type,
original CCPO, functional and monotonicity witness over those fixed
parameters, and name these checked families once. Cache closed keys by the
actual canonical root and universe levels, never by a displayed name alone.
A caller from any member of that block obtains the same interface; applying
the named families to its fixed parameters is local and does not extract
another body. Reordered binders and universe levels are tested explicitly.
Open arguments stay local; no cached term may retain local free variables.

`achates_tv_fixed_point <doc> <model>` prepares one block, after the source
registration. It creates only ordinary `_tv_data_*` definitions and
range-free auxiliary lemmas, like existing preparation commands. The
prepared reader refuses missing preparation and never realizes the compiler's
whole-component `fixpoint_induct`. The joint source and links use exactly
that block; an outside callee contributes its previously checked theorem,
never its fixed-point body. The kernel checks the named interface against
the original compiler terms, including the original order and monotonicity
witness. No new writer form, compiler change, option or trusted path is
needed by this stage.

Next stages prepare checked member projections and admissible observations,
retain the entire joint predicate as each preservation rule's source, combine
named binary children and close with `PackedInduction.prove`. Contextual
slots keep the original lexical context and all direct IHs. The production
schedule must also replace aggregate reached-forward target/admissibility
work and the legacy contextual aggregate; no claim is made that the source
interface alone does this. Every step reads one block or a fixed number of
named children. The document metadata/expected-word stages retain their
C2-T1s source-part construction and the unchanged `Sem.tv` statement.

Before any eventual bound/family or real-size measurement, check for
`Merge C2-T1w` on main, merge main and read its constants and census. If that
prerequisite is absent at that step, commit the completed stages, state the
next step in STATUS and end the last subject ` (waits C2-T1w)`. Otherwise
continue every acceptance item. Original source-form and C2-T1m item 1(d)
stops stand. The final gate is once, on lane T; none runs at this stage.


### Implemented block interface and packed contextual consumer

`PreparedFixedPoint.lean` implements the source command above and
`achates_tv_fixed_point_member <doc> <model>`. Its cache key includes the
actual compiler anchor and actual universe levels, and separates documents.
The source command closes the canonical fixed arguments, names the domain,
original CCPO, functional, monotonicity proof and fixed point, and checks an
equality to the original compiler constant. The member command names its
own domain, original order and admissibility-preserving projection, then
checks the projected point against the original model with that member's
fixed/varying permutation. Singletons and final product suffixes are
unwrapped. Product traversal extracts the compiler's original child orders;
it does not synthesize replacement instances for named aliases.

`PreparedPackedStep.lean` adds `achates_tv_packed_step <doc> <model>`.
Preparation reads its own prepared sparse step and its direct members'
prepared projections. It names a family of admissible observations and a
family transporting that sparse preservation proof to the actual joint
functional. The latter retains an arbitrary *joint source predicate* and
requires an explicit, typed selector for every direct IH. Type checking
compares the original equation's replacement of recursive calls with the
actual compiler functional. A reader never prepares a missing dependency.

`ContextualComponent.Goals.assemblePacked` combines these named families
in a balanced binary observation/rule tree and ends with
`PackedInduction.prove`. Contextual motives, admissibility proofs and steps
remain local to the walk's original lexical context. Reached unfinished
steps are refused; requested but unreached slots use the existing prepared
trivial families. Every rule uses the complete joint predicate as source,
and selectors project exactly the required member. The final type names
the original model, through its checked projection/link, including when
the ordinary meta reducer treats that model as irreducible.

The four contextual consumers (methods and mutual loops, in both `Walk`
and `ReferenceWalk`) select this route when the prepared source interface
exists. A partially prepared route fails at its strict member/step reader;
it does not silently revert to the compiler principle. Handwritten inputs
without the interface retain the old route. The production emitter does
not yet write the new preparation schedule, so this is not a claim of
whole-tool capacity restoration.

Per-command/per-theorem source contract for this stage:

| Operation | Records read |
|---|---|
| `achates_tv_fixed_point` | One compiler block only; its original joint type, CCPO, functional and monotonicity witness |
| `achates_tv_fixed_point_member` | That same block and one member's canonical type/permutation; no other block |
| `achates_tv_packed_step` | That block's functional, one prepared sparse step and its direct prepared projection rows |
| Packed contextual assembly | The completed rows of that one block; dynamic local motives/steps, named families and binary combinations; no compiler-principle generation or source discovery |
| Original-model result | The selected member's motive applied to its actual original function; the kernel checks its link to the joint proof |

The bounded block is C2-T1w's future checker bound; no constant is chosen
here. Closed source facts are prepared before the walk. The contextual tree
is specific to that walk's local observations; it is not a new cache over
`Ir.doc`, and retains no free variables in the closed environment caches.
None of these operations opens an outside callee's fixed-point source.

Additional pinned API inspection (v4.34.1):
`Lean/Meta/AppBuilder.lean:23-37` implements `mkExpectedTypeHint` as
`@id expectedType value`; the kernel must check the supplied type, including
the original CCPO. `Lean/Meta/Closure.lean:430-452` closes universe parameters
and checks auxiliary definitions, without compiling when requested.
`PartialFixpoint/Eqns.lean:17-44` records each member's original type/value,
shared generated anchor, member order and fixed permutations.
`Init/Internal/Order/Basic.lean:232-246,742-759` defines admissibility and
its conjunction/product transports. These are the operations used here;
no option, initial heartbeat counter or compiler behavior changes.

### Cold-model and module validation of the packed source stage

`PreparedFixedPointTests.lean` freshly kernel-checks links for all members
of a cold three-member cycle, reordered fixed binders, two actual levels,
a two-universe cycle with both level orderings, and both compiler forms of
a singleton. It checks exact-key isolation, idempotence and missing/ordinary/
open-model refusals. Actual divergence proofs for all three original
functions use the prepared interface and projections. No ordinary or mutual
`fixpoint_induct` exists before or after these checks.

`PreparedPackedStepTests.lean` uses fixed arguments in different binder
positions and freshly checks nontrivial least-fixed-point proofs for both
members. An explicitly wrong direct-IH selector fails fresh kernel checking.
The contextual consumer proves the production-shaped one-way convergence
observation for either root, handles unreached slots and refuses unfinished
reached steps. These checks audit only `propext`, `Classical.choice` and
`Quot.sound`, with auxiliary-proof caching disabled.

`PreparedPackedWalkTests.lean` uses the actual `Walk` consumers on both
roots and both directions. It also proves the full public `Sem.tv` statement
for a reference loop whose join precedes the root in compiler order, through
the actual `ReferenceWalk` packed consumer. The single-record test prepares
its static-read activation and supplies an independently kernel-checked
expected-word equation; it does not test the production word-emission
schedule. Every result is freshly checked/audited, and neither member's
standard component principle is realized. The missing test-writer fixtures
remain separate from these module tests.

The existing generated cold packages at 10, 20 and 30 members were used
unchanged. All source/member/step probes exit 0 under the default count.
The actual `Walk.buildTypedBackward` and `Walk.buildTyped` also exit 0 and
their proofs pass fresh synchronous kernel checks, with the standard
component principles still absent. This is a correctness/capacity diagnostic
on cycles that build, **not acceptance at C2-T1w's unknown bound**.

The table is in **raw heartbeat counters** (divide by 1,000 for Lean's
displayed count; its default is 200,000 displayed). Source preparation
includes extraction, named families and the original-source equality.
All operations in this table force synchronous diagnostic checking with
`withOptions (Elab.async.set · false)`. Inspection of
`Lean/AddDecl.lean:101-182,229-231` showed that `addDecl` otherwise schedules
auxiliary-definition checking in a separate task. The first diagnostic run
had not forced that checking, so these exact same inputs were run again with
the corrected harness; its logs have the prefix `sync-`. The table uses only
the corrected figures. This changes no production option or count.

| Operation | 10 members | 20 members | 30 members |
|---|---:|---:|---:|
| Prepare joint interface | 38,139 | 66,579 | 96,122 |
| Largest member projection/link command | 39,474 | 73,088 | 110,678 |
| Largest sparse-step transport command | 67,507 | 121,397 | 193,017 |
| Actual backward walk | 6,188,701 | 12,287,988 | 18,399,867 |
| Fresh backward-proof kernel check | 2,220,443 | 4,474,967 | 6,722,984 |
| Actual two-direction walk | 7,671,853 | 15,263,129 | 22,873,854 |
| Fresh two-direction-proof kernel check | 2,607,585 | 5,250,833 | 7,888,847 |

Commands (this worktree, cores 12 to 15, 16 GB):

```sh
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.PreparedFixedPointTests
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.PreparedPackedStepTests
taskset -c 12-15 bash scripts/lake.sh build AchatesProof.Tv.PreparedPackedWalkTests
# n = 10, 20, 30; package creation is the note's existing cycle builder.
taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle$n/pkg env lean PreparedFixedPointProbe.lean
taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle$n/pkg env lean PreparedPackedStepProbe.lean
taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle$n/pkg env lean PreparedPackedWalkProbe.lean
taskset -c 12-15 bash scripts/lake.sh build AchatesProof
taskset -c 12-15 make t0
```

### Remaining integration and C2-T1w prerequisite

The next cycle step is its required bound/family measurement. At this
checkpoint `git log --first-parent --format=%s main | grep -x
'Merge C2-T1w'` finds no marker. Before any such measurement, merge main
with that marker, read C2-T1w's constants/census and measure **every** cycle
part declaration on its prescribed family and at the largest permitted
member count. The source, projection, transport and contextual/kernel stages
above must meet C2-T1v's half-default rule there, or take only its measured
fallback if it also holds the thirty and census. No bound/fallback is chosen
in this checkpoint. Above-bound rejection/absence of Tv records is checked
only after that merge as well.

Then finish the remaining reached-forward target/admissibility staging and
the full source/metadata/selection/activation/sparse/read/static/word/class/
tree/tag/component/helper emitter schedule, the source-link/document-shape/
expected-word probes, six-unit tv, complete fixture/check/patch/selected-set
acceptance, permitted Tv-only goldens, prover regeneration, final lane-T
gate and review. All remain open. No capacity-restored, prover-next, review
or Done handoff is made here. The required last subject is ` (waits C2-T1w)`.
The impact grep still selects 28 sets / 71 files; none is observed red or
edited in this checkpoint. No fixture, golden, model writer, covered-kind
table or naming paragraph changes.


### Reproducing the packed-source diagnostics

First recreate the unchanged cycle packages using “Reproduce the interface
diagnostic” and the cycle builder above (10, 20 and 30, never an additional
input count). The following Python emits a standalone equivalent dependency
schedule and the same measured operations into each package. Each measured
operation is a separate `run_cmd` at the default count. Package/module header
and preparer ordering affect warmed meta caches; the logs in the table used
`PreparedFixedPointProbe`, `PreparedPackedStepProbe` and
`PreparedPackedWalkProbe` respectively, rather than this combined schedule.
The combined recipe verifies the same source links and actual-model proofs.

```python
from pathlib import Path

for n in (10, 20, 30):
    out = ["import AchatesProof.Tv.Walk", "import Funs", "import Ir",
           "set_option maxRecDepth 16384",
           "open Lean Meta Elab Command AchatesProof.Tv",
           "achates_tv_source Ir.doc.methods"]
    def emit(text):
        out.append(text)
    def measure(label, operation):
        emit("run_cmd liftTermElabM do")
        emit(f"  let (_,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) <| {operation}")
        emit(f'  logInfo m!"PACKED {n} {label} raw_hb={{hb}} hb={{hb/1000}}"')
    for i in range(n):
        emit(f'achates_tv_select Ir.doc.methods "rv.Gap#f{i}(I)I"')
        emit(f"achates_tv_component_member_at Ir.doc rv.Gap.f0 {i}")
    emit("achates_tv_component_layout_begin Ir.doc rv.Gap.f0")
    for i in range(n):
        emit(f"achates_tv_component_layout_member Ir.doc rv.Gap.f0 {i}")
    emit(f"achates_tv_component_layout_finish Ir.doc rv.Gap.f0 {n}")
    for i in range(n):
        emit(f"achates_tv_component_dependencies_at Ir.doc rv.Gap.f0 {i}")
        emit(f"achates_tv_component_step_at Ir.doc rv.Gap.f0 {i}")
        emit(f'achates_tv_helper_scope Ir.doc rv.Gap.f{i} "excluded"')
        emit(f'achates_tv_helper_order_begin Ir.doc rv.Gap.f{i} "method"')
        for stage in (0, 1):
            emit(f'achates_tv_helper_order_step Ir.doc rv.Gap.f{i} "method" {stage}')
        emit(f'achates_tv_helper_order_finish Ir.doc rv.Gap.f{i} "method" 2')
    measure("source", "PreparedFixedPoint.prepare (mkConst ``Ir.doc) (mkConst ``rv.Gap.f0)")
    for i in range(n):
        measure(f"projection-{i}",
                f"PreparedFixedPoint.prepareMember (mkConst ``Ir.doc) (mkConst ``rv.Gap.f{i})")
    for i in range(n):
        measure(f"step-{i}",
                f"PreparedPackedStep.prepare (mkConst ``Ir.doc) (mkConst ``rv.Gap.f{i})")
    for operation in ("buildTypedBackward", "buildTyped"):
        emit("run_cmd liftTermElabM do")
        emit("  let method := (← whnf (mkConst ``Ir.«#method73»)).appArg!")
        emit(f"  let (proof,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) <| Walk.{operation} (mkConst ``Ir.doc) method (mkConst ``rv.Gap.f0)")
        emit(f'  logInfo m!"PACKED {n} {operation} raw_hb={{hb}} hb={{hb/1000}}"')
        emit("  let (name,hb) ← withHeartbeats <| withOptions (Elab.async.set · false) <| mkAuxLemma [] (← inferType proof) proof (cache := false)")
        emit(f'  logInfo m!"PACKED {n} kernel raw_hb={{hb}} hb={{hb/1000}}"')
        emit("  unless (← collectAxioms name).all (fun n => [``propext, ``Classical.choice, ``Quot.sound].contains n) do")
        emit('    throwError "unexpected axiom"')
    emit("run_cmd liftTermElabM do")
    emit(f"  for i in [:({n} : Nat)] do")
    emit('    let name := Name.str `rv.Gap ("f" ++ toString i)')
    emit("    for suffix in [`fixpoint_induct, `mutual_fixpoint_induct] do")
    emit("      if (← getEnv).contains (name ++ suffix) then")
    emit('        throwError "standard component principle realized"')
    Path(f"build/C2-T1n/cycle{n}/pkg/PackedSourceReproduction.lean").write_text("\n".join(out) + "\n")
```

Run each resulting file with the checked route, for example:

```sh
taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/cycle30/pkg env lean PackedSourceReproduction.lean
```


### Final validation and evidence for this checkpoint

Main was merged first as `40e4ee173`, including C2-T1v. All new module
builds pass. The final `bash scripts/lake.sh build AchatesProof` exits 0:
379 jobs, no failed job. `Tv.Tests` is rebuilt in 1,156 seconds and emits
the same caught informational trace at `Tests.lean:4519` seen in this note's
earlier full-library runs; `ScanTest` then builds and Lake reports success.
There is no new library failure or relaxed expectation.

`taskset -c 12-15 make t0` exits 0, every step ok: wall 30.5 s, CPU
36.9 s, factor 1.69, judged 21.7 s against the 240 CPU-s share. The normal
pre-commit hook still decides the commit; its output is retained under
`build/C2-T1n/packed-source-commit.log`. No hook is bypassed. No lane-T gate
or review request is made at this intermediate prerequisite boundary.

The exact impact grep is unchanged (28 sets / 71 files). The diff of
`lean/AchatesProof/TvCheck`, `lean/AchatesExec`, `frontend/ir`, `scripts`,
`docs/promise`, fixtures/goldens and `lean/ProofRegression` is empty. Only
the eight permitted proof-library files, this note and STATUS change.
The next step is the bound/family measurement after C2-T1w merges, as above.

Raw evidence is outside git. Reproduction commands and the diagnostic
accounting correction are above. The final logs are:

| File under `build/C2-T1n/` | Bytes | SHA-256 |
|---|---:|---|
| fixed-point-tests.log | 105 | `b5f5f158435c7d033a79ea330deb7b0254f8b24b479027e56e3e9f62920ae79c` |
| packed-step-tests.log | 105 | `45d7dccc9d6ec1c771231ab0e13a4f91986e7fac9ba510b300607733be3a0cf0` |
| packed-walk-tests.log | 108 | `2731746f9d747accc52352df4f6f73d17e6f0c66dda4a3add4b98820f8cf8359` |
| sync-FixedPoint-cycle10.log | 562 | `2ac51a8929624c4b5070ae6889fb31cf0d94d9dda34b8cf77688146b4a7cfb10` |
| sync-PackedStep-cycle10.log | 450 | `c0db0597efde6079d5e4973392f7c71b7adee4dca1866e66f6ed9658841c8a4e` |
| sync-PackedWalk-cycle10.log | 202 | `6860d349aa232072bcc760dc24895ff8371f072beee23f79d45b2ddd641b9c9e` |
| sync-FixedPoint-cycle20.log | 1,082 | `df4f067f938fc68b05899db06770b6645bd56fb63170d3f8a168ce9873f4fe04` |
| sync-PackedStep-cycle20.log | 918 | `5b4b1a87898ec440d0d00b2b16b14e270cb81f7bf5c0b70663ce4804d006790a` |
| sync-PackedWalk-cycle20.log | 206 | `aa302d160a887c32493d87c697f6f1bf99d2f54a7cf8c3d6e4e687fbc51effe6` |
| sync-FixedPoint-cycle30.log | 1,612 | `c6efd3c6069d75d593125c28b67c3eb63d17bbba32177227385ce89de6a16b77` |
| sync-PackedStep-cycle30.log | 1,398 | `89c7e8f182704b948f6adcbf1dd7f368fb80d4484d904ca49cc225223312756f` |
| sync-PackedWalk-cycle30.log | 206 | `1db6acfe5b6e5ae9eceda410682c512e7c8c7f66e2c177df93f58ae65bd890a3` |
| packed-source-library.log | 108,162 | `9dde623d1fb385da0d32f5464ca0fa3fa128ca6e12229988bbc19d4d7df40fa7` |
| packed-source-t0.log | 2,559 | `f4167c0de686dfa869c7f1c18529f8bc6453bee9c01a1b4c54f1687725117256` |
| packed-source-impact.txt | 3,062 | `de41ae45d7374d2388e55382c2a1ddfc84beb90e18d1b3eddc4f4a866eeb563d` |

## C2-T1w merged: five-measure block and proof schedule

Main merged as `608148292`, with first-parent `5218e9c4e` (Merge
C2-T1w). Decisions C2-T1v, C2-T1y, C2-T1z and C2-T1za apply in
that order. A compiler block within the checker bound is one source
part. Its normalized measures are J, N, Q, P and A. The checker's
constants in `FixpointCheck` are 16,384, 16,384, 8,388,608, 1,048,576
and 131,072. N counts the signature and binding patterns as well as
the body. P charges each bind against its function's text and A
charges parameters against the larger of their number and the result
width. The exact comparison is 512 J + 512 N + Q + 8 P + 64 A ≤
8,388,608. R ≥ n for an SCC, so n ≤ 128 independent of document size.
The 256-entry IR writer bound is a separate constraint.

The retained census is C2-T1w's `Acceptance on the repaired tree` and
C2-T1za §7: 19,845 block occurrences, a maximum text score of 0.601
and independently checked emitter counts dominated by the checker's.
This session uses that census and the prescribed family's sources. Its
simple-ring input is the original M12-T5b assembler with the modulus and
range replaced. The checker's first rejected size determines the two
boundary packages, using the emitter's actual shape. The review's
`jcycle` is a separately generated Java program with its own shape and
boundary. Source, projection, layout, dependencies, step transport and
proof construction/kernel checking will be measured under the default
heartbeat count. A build or covered shape that fails will be recorded
where it fails; a measured proof bound can never justify changing the
model checker bound.

### Schedule and fallback

The source command names the original compiler block's domain, order,
functional and least fixed point, and checks the equality to the
compiler's definition. The member command names and checks a projection
and link for one member of that block. The layout starts from that
block's `EqnInfo` and adds one member per command. The dependency and
step commands use one member and its references inside that block.
The packed-step command transports a single member's rule using those
dependencies. Helper and external-call theorems contribute already
checked results. They do not contribute a second compiler block.

Both walks have contextual motives and steps whose free variables belong
to the invocation. The reached-forward suffix and loop-entry admissibility
need a named layout-backed aggregate interface. Count those operations
separately from source and member preparation. The prepared interface
must expose only the required local proof arguments and preserve each
member's direct dependency indices in compiler order. The general joint
induction fact belongs to the block and is constructed before the first
method theorem. A method walk may instantiate that fact for the members
it reaches. The source step reduces the original compiler functional in
this one part. No compiler option, induction principle realization,
executable definition, theorem statement, checker rule or proof-template
text changes. Declarations added in the generated Tv module retain the
existing `_tv_data_*`/range-free auxiliary-lemma forms.

A largest measured count above 100,000 at the five-measure face first
requires identifying the costly operation. A cost of the method itself
is decision C2-T1m item 1(d)'s cycle stop. For whole-block work, improve
the staged construction within the existing source form and measure it.
If a measured fallback is necessary, use C2-T1v's half-default family
test as amended: J_TV, N_TV, Q_TV, P_TV and A_TV are powers of two at
most the checker constants. Step down the greatest share of a failing
shape only by the decision's rule. Read the retained census and the
thirty-member cycle against each candidate. Only a successful fallback
adds `call.component`, propagates it to callers by the existing coverage
rule, and copies decision C2-T1za item 4's naming sentence. The fallback
requires testing both sides with a caller. A fallback that loses the
census or the thirty-member cycle is the architect's stop.

The fixed-point source and naming API remain the pinned ones inspected
above. For the bound I read `FixpointCheck.Block` and `BlockCounts.verify`:
the first supplies the ownership checker's upper counts, and the second
independently checks generated text and the bound before returning a
mutual command. The verdict is determined by the former. The emitted
text can supply an independent count of an accepted block, but cannot
supply evidence of checker acceptance for a block it never writes.

### Wide-loop layout: reuse its resolved member order

The review's accepted-side `wloop 135` program (score 0.998512,
nine functions, A = 90,129) builds `Funs` and `Ir`. Its first layout
row fails to synthesize `Lean.Order.CCPO` when the metaprogram applies
`admissible_const_true` with the generic tactic. The independent
`OrderProbe.lean` then separates the operations on the same first
member: `Induction.admissibleType` constructs the ordinary function
order, and an explicit application of `admissible_const_true` with
that order checks against the exact type. Applying the tactic to that
already resolved type still fails.

The layout row will specialize its already constructed admissibility
family at the trivial motive, extract the resolved order and pass it
explicitly to the same theorem. This removes the second instance
search. The motive and proposition are the same, and the row still
reads a single member type. The pinned v4.34.1 definitions are
`Init/Internal/Order/Basic.lean:235` (the `CCPO` theorem parameter)
and `Lean/Meta/AppBuilder.lean:356–408` (supplying each argument to
`mkAppOptM` checks its type). This route does not depend on increasing
the instance-search limit, changing the order or changing the writer.

### Diagnostics on the original ring and the accepted side of the family

Lane S1, cores 12–15, 16 GB. The merged CLI reports all ring members
`ACCEPTED` at 10, 20, 30 and 117. The 117-member block has J = 13,689,
N = 2,340, Q = 1,872, P = 9,360 and A = 117 (score 0.988375).
The unchanged assembler's counts increase monotonically with its ring:
one reference, four steps, four binds, 20 text nodes and one parameter
per member. At 118 the checker reports `FIXPOINT_BLOCK` alone for all
118 members, detail `rv.Gap.f0: n=118, R=118, N=2360, Q=1888, P=9440,
A=118`. The emitted Tv has no record for any of those members.

The accepted 117-member package also has 146 unrelated method records,
so its two source leaves are prepared before their field link. For the
direct proof test, the original first-match equation supplies the root IR
method. Every helper scope is registered before any ordered helper
traversal, and every member projection before the first packed step.
The first diagnostic incorrectly interleaved scope registration and
traversal and hit `tv.helper.scope.unprepared`; the schedule now puts the
necessary scope declarations first. The correct run never realizes the
standard curried component principles. Its proofs were checked with new
uncached auxiliary lemmas and only the three allowed standard axioms.

Counts below are Lean's displayed thousands of raw heartbeats. Selection
is an IR-leaf fact, separate from the model block. At each size the source
and member columns take the maximum of the indicated command family.
The walk columns separately report the construction and fresh synchronous
kernel check. The largest-bound ring command contains both operations:
the inclusive subtotal is 121,621 displayed heartbeats before any other
work in a complete generated theorem. The split columns therefore show
that the interface and construction each fit the target in isolation.
They do not establish the 100,000 target for a complete theorem.

| Ring members | Leaf selection | Fixed-point interface | Member projection | Packed step | Other block stage | Backward walk / check | Both directions / check |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 10 | 7,535 | 38 | 40 | 68 | 6 | 6,189 / 2,220 | 7,671 / 2,607 |
| 20 | 8,374 | 67 | 73 | 122 | 6 | 12,287 / 4,474 | 15,263 / 5,250 |
| 30 | 9,214 | 96 | 111 | 193 | 6 | 18,400 / 6,722 | 22,876 / 7,888 |
| 117 | 16,594 | 397 | 550 | 1,572 | 9 | 72,809 / 26,710 | 90,322 / 31,299 |

The accepted-side programs in `review/C2-T1w/expected/ends.tsv` give a
second actual-writer diagnostic, distinct from the architect's full
family. Every listed program emits its real model and builds `Types
Consts Funs Ir`. The following counts cover each closed member
declaration and the shared interface. They do not count the theorem
walks on the entire family.

| Program | Checked preparation peak |
|---|---:|
| jcycle 117 | 1,571 |
| ncycle 450 | 207 |
| qloop 1817 | 903 |
| ploop 194 | 1,196 |
| aloop 136 | 1,158 |
| mix 223 | 1,244 |
| bigexpr 101 | 961 |
| jedge 11 | 3,899 |
| acycle 243 | 4,681 |
| wloop 135, after the layout repair | 3,333 |

`qloop 1817` is covered and has only one IR method. It builds the
compiler's two-function block and completes every prepared block stage,
but its generated statement proved through the packed setup fails in
the forward reference walk at `/body/3 (loop)` with
`maximum recursion depth has been reached` (80,682 heartbeats when it
failed). The control keeps all 1,817 live assignments, with the last
conditional changed to its direct assignment so the loop is one
standalone `partial_fixpoint`. It fails at the same forward program point
and limit (80,108 heartbeats). This isolates a long-body boundary that
persists without a mutual block. It does not identify the O3 ring's
cost as method-local. The diagnostic uses the same theorem statement as
each emitted Tv and the single-record kernel-checked words certificate
from the existing packed-walk test. No fallback bound is selected.

Reproduction is under `build/C2-T1n/five-measure/`. Run
`python3 rings.py` from the repository root (prefix script names with
that directory), then `python3 ring-probe.py 10 20 30 117`. The first
copies the original assembler's ring definition and changes only the
modulus and range, as in the previous source-stop reproduction. It
runs `bin/achates check` and `bin/achates lean` on each input and
checks the manifest and Tv records. For each accepted package run
`taskset -c 12-15 bash scripts/lake.sh -C <package> build Types Consts Funs Ir`
and then `taskset -c 12-15 bash scripts/lake.sh -C <package> env lean RingProbe.lean`.
The probe is the earlier packed-source schedule with explicit writer
method-part links and scope stages in dependency order. Its local
`measure_tv` elaborates one command under `Lean.withHeartbeats`,
with asynchronous elaboration disabled for the diagnostic accounting.
It does not reset or alter any limit. Each walk is followed by a
synchronous `mkAuxLemma` with its cache disabled. The pinned
`Lean/Util/Heartbeats.lean:23–32` and `Lean/Elab/Command.lean:259–287,
1024–1033` describe the read-only counter and the command scope.
For the second diagnostic run `family.py` and `family-probe.py`, then
build the same modules and run `env lean FamilyProbe.lean` for each
package through the same wrapper. `loop-proof.py` adds the existing
unit-test's single-record setup in `LoopProof.lean`, and
`linear-loop.py` reruns the same proof schedule for the control.

The first post-merge `make t0` reached its 180-second cold Gradle limit
without a reported test failure. Running the gate's unmodified Gradle
test and install command in the foreground exited 0. The next explicit
`taskset -c 12-15 make t0` passed every row (28.7 s wall, 56.0 judged
CPU s of 240). The focused build
`bash scripts/lake.sh build AchatesProof.Tv.PreparedComponentTests AchatesProof.Tv.PreparedPackedStepTests AchatesProof.Tv.Walk`
passed 98 jobs with the layout repair, and `wloop 135` passed its
preparation probe after that rebuild. The impact grep still selects
28 sets and 71 files.

### Unfolding long loop functions: design before code

The pinned `Lean/Elab/PreDefinition/PartialFixpoint/Eqns.lean:45–120`
derives the lazy `eq_def` by expanding the left side down to its fixed
point, rewriting it with `Order.fix_eq`, then proving the full normalized
body equal by the meta `refl` tactic. An instrumented copy under build
shows that the reference loop has successfully reached and transported
the semantic step, then fails inside
`realizeGlobalConstNoOverloadCore (name ++ `eq_def)`. It does not reach
the expanded model body. A standalone call to the same realizer for
`E_qloop_1817.run.loop0` independently fails at the default depth.

The prepared original-model member link, named joint functional and
compiler order already give a smaller kernel proof of the same
unfolding. From `Order.fix_eq` (pinned
`Init/Internal/Order/Basic.lean:459`), congruence under the member
projection gives equality of the approximant functions. Transitivity
with the checked member link starts from the original model. Congruence
at the varying arguments gives the typed result. Check the resulting
lemma at the equation whose right side is that member's original
`EqnInfo.value`, with the original argument order and level assignment.
The kernel must check the exact equation and its original model. No
term is substituted on authority of metadata alone. A diagnostic
`NamedLoopEquationProbe.lean` checks the closed theorem at the real
qloop member and with only the three allowed axioms (151,121 raw
heartbeats). It does not realize the compiler's lazy theorem.

Prepare and name that auxiliary lemma in a separate command per
member, after the original fixed-point and member projection stages.
A registered reference loop with a prepared original fixed point
requires its prepared equality. It applies the lemma directly to the
model arguments, leaving the legacy source path for inputs without
this preparation. No limit, model or executable semantics changes.
The first consumer is the forward reference loop that exposed the
failure. Extending the same schedule to the remaining unfolding users
belongs to the next integration step if this checkpoint succeeds.

### Prepared unfolding and the remaining long-body proof

`achates_tv_fixed_point_equation` now publishes one original-order
equation per prepared model member. Its only model source is that
member's checked fixed-point interface and original compiler body.
`ReferenceWalk.repeatingLoop` consumes the equation before entering the
forward body. The focused Lean build checks the reordered arguments in a
fresh kernel lemma, the refusal for a missing named equation and the real
two-member reference loop, including absence of its lazy root
`eq_def`. The `TvEmitterTest` boundary case goes through
`LeanEmitter.emit`: at 117 it checks the 117 cycle theorem declarations
and the external caller's declaration, after its callee. At 118 the
checker refuses the cycle and caller, and the emitter writes no Tv
records. All 24 focused emitter tests pass.

The real 1,817-statement qloop now prepares its unfolding equality in
128 displayed heartbeats and proceeds through the pure prefix. The
complete proof still fails at `/body/3/body/1818/then/0 (assign)`,
forward, at the existing recursion-depth limit and 146,573 displayed
heartbeats. The same-prefix singleton prepares its equation in 120
displayed heartbeats and reaches the default heartbeat limit at
`/body/3/body/1628 (assign)`, forward, within one member. Those two
results separate the repaired lazy source theorem from the remaining
walk through one method's statements. They are also the reason the
closed-stage family table cannot be used as whole-cycle acceptance.

The qloop's greatest normalized share is N = 9,150 / 16,384 (Q is
3,326,980 / 8,388,608). Under the authorized one-step candidate
N_TV = 8,192, the same shape is within at 1,260 live assignments
(score 0.9992243) and outside at 1,261 (1.0001607), using the original
review generator and unchanged other measures. The model's five
constants are still the production constants. The exact proposed
proof boundary is probed separately; the census margin at a single N
step is 0.827 (C2-T1za §7). A candidate requires the entire prescribed
family, the thirty-member cycle and census validation before it can be
installed.

### Architect stop: the permitted N step still fails the long-loop proof

The model at the first candidate boundary (1,260 live assignments)
builds `Types Consts Funs Ir` and prepares its checked unfolding
equality in 91 displayed heartbeats. The full prepared proof reaches
`/body/3/body/1261/then/0 (assign)`, forward, and fails with
`maximum recursion depth has been reached` at 84,447 displayed
heartbeats. The family test requires a successful proof declaration as
well as a count within 100,000. This one fails at the existing depth.

At this candidate face, the N share is 6,365 / 8,192 (about 0.777);
the next largest is Q = 1,605,293 / 8,388,608 (about 0.191). The
prescribed second step would make N_TV = 4,096. The recorded census
block `flow:633:9:true`, `a.m5` (C2-T1za §7), then has exact score
5,361,553 / 4,194,304 = 1.278294:

```text
J = 4920, N = 3697, Q = 13666, P = 67680, A = 1211
J/16384 + N/4096 + Q/8388608 + P/1048576 + A/131072
```

This is the stop in C2-T1n for a bound failure whose measured fallback
cannot hold the census. The architect needs to route the long-body
proof at the final branch, which persists after separating the lazy
unfolding theorem. The O3 ring results remain a distinct successful
fixed-point proof diagnostic under the default count. The fallback is
uninstalled, the existing coverage vocabulary is retained, and the
original checker continues making its five-measure decision.

To reproduce the candidate, use the same `gen_end.py qloop` as in the
family probe with s = 1,260. Its exact text counts are
J = 6, N = 5s + 65, Q = (s + 7)^2 + 4, P = 25s + 241, A = 32.
These determine both adjacent scores above. Generate with
`python3 build/C2-T1n/five-measure/candidate-family.py`,
`family-probe.py` and `candidate-loop-proof.py` (all paths relative to
the repository root). Then build `Types Consts Funs Ir` in
`build/C2-T1n/five-measure/qloop-1260/pkg` and run
`bash scripts/lake.sh -C <package> env lean PreparedLoopProof.lean`.
For the original one-record diagnostic and its singleton, insert
`achates_tv_fixed_point_equation Ir.doc <loop0>` before the generated
theorem in their `LoopProof.lean`, keeping the original theorem text.

The next cycle step needs an architect route; the current wide-loop
order and named reference-loop equality remain kernel-checked stages.
The reached-forward target and aggregate, remaining unfolding consumers,
production emitter schedule, real-size checks and full acceptance
remain open. This checkpoint routes the finding for architecture, ahead
of the prover and reviewer gate. The normal hook decides the stop commit.

Raw evidence is retained outside git under `build/C2-T1n/five-measure/`:

| File | Bytes | SHA-256 |
|---|---:|---|
| rings.log | 503 | `95a7396031b5908fd39495bc5dcb4158c077afe9fc6816770c1443ee6947b606` |
| probe-117.log | 72,599 | `f3997c67d715b3e5449b4caa77f5bd921dcbac04b1555e83cf64bb12c0002415` |
| probe-30.log | 14,733 | `fc5efa602929f2b812f5d34aa37c7289785ab0d4c2043da9081680669d62f558` |
| probe-wloop-135-repaired.log | 2,133 | `69a214559320c0dc2f171ad9aab3aa22412cb30c1ce84975d2723767a0a5b729` |
| loop-equation.log | 193 | `483dd5d5d398fcad232ef4c3c6827ec01519c6a8ff5711b8fc8222da4e00c571` |
| loop-trace-2.log | 1,800 | `2adf4fe152eb3f154408fba8c6adb45e2fbcf6616437666588cf19a2df4eb9dc` |
| final-equation-tests.log | 1,121 | `3adc0b7fe71c4fa3963762a91f019e3a6fbdc38daf8fac7c7007e130980c9f01` |
| prepared-proof-qloop-1817.log | 1,620 | `27eb06cc480cd3820c3810e080a70876cb2b580dc5f0a1962f04044407d15439` |
| prepared-proof-linear-qloop.log | 1,163 | `25b33b64933abe70ddad4088084280bdfb98d1b415eca48477183db3be351bed` |
| candidate-qloop-proof.log | 1,616 | `89b6e87e832a3d6c213515d916e7b000fe674f5ab74a3ebec50db38073cd3a8a` |

The final focused Lean target build passed all 256 jobs. The first
explicit t0 after the emitter test passed every row and exceeded its
CPU share (327.6 judged CPU s of 240). The warmed explicit t0 passed
all rows. The normal pre-commit hook runs its own t0.

### Disposition of the above-bound replay

With all 118 ring entries refused, the package contains 146 surviving
methods and 146 covered Tv records, all for those methods. The foreground
`taskset -c 12-15 bash scripts/lake.sh -C build/C2-T1n/five-measure/ring118/pkg build Types Consts Funs Ir Tv`
built `Types`, `Consts`, `Funs` and `Ir`. At the architect stop its legacy
Tv build was still running. I interrupted that command through its own
session (exit 130). The package-level `scripts/tv-check.sh` replay awaits
a completed Tv build under the production schedule. Manifest and emitted
coverage records give the boundary result above.
The retained `build-118.log` is 378 bytes, SHA-256
`b38d35c8bd8d1abb224a87fef0202726a13f8405eeb2e89948f8cced124d2f5b`.

## C2-T1zb resumption: the long loop at the real-code boundary

On `faf518972` (C2-T1zb and C2-T1w merged), the validation boundary is
`512 J + 2048 N + Q + 8 P + 64 A ≤ 8388608`. The earlier block-source
schedule remains the one in “Schedule and fallback.” Its source and
layout commands read one compiler block. The member, dependency, step,
projection and unfolding commands each use their member and staged
facts from that block. The 737-assignment probe uses the prepared
equation in the forward reference loop. This was the dependency that
failed in prior larger probes, so this checkpoint checks that path
before changing other unfolding consumers or the emitter schedule.

For the emitter, decision C2-T1zb sets `N_TV = 4096` and keeps the
checker's J, Q, P and A constants. The planned routing gives each
contributing method above this bound `call.component` before the
existing coverage propagation runs. The ownership verdict and the
model are independent of that routing. The replacement emitter test
uses the two neighboring long-loop blocks with callers. The proof at
the included side must succeed before the boundary can be accepted.

### Probe and architect stop

Machine `achates`, lane S1 (cores 12 to 15), container limit 16 GiB.
I used the reviewer's unmodified `gen_end.py qloop` and `count.py` on
the two adjacent sizes. Both IR methods are `ACCEPTED`. The score
numerators below are from the emitted text, over 8,388,608.

| Assignments | J | N | Q | P | A | Validation numerator | Score |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 737 | 6 | 3,750 | 553,540 | 18,666 | 32 | 8,387,988 | 0.999926 |
| 738 | 6 | 3,755 | 555,029 | 18,691 | 32 | 8,399,917 | 1.001348 |

The 737-assignment package builds `Types Consts Funs Ir`. The
component preparation commands pass. The most expensive of those is
`achates_tv_packed_step` for the loop root at 394 displayed heartbeats.
The prepared unfolding equation passes at 57. The prepared
`achates_tv` command exits 1:

```text
PreparedLoopProof.lean:99:2: error: achates_tv: E_qloop_737#run(II[I)I: stuck at statement /body/3/body/738/then/0 (assign), forward
maximum recursion depth has been reached
BOUND proof raw_hb=41837339 hb=41837
```

The pinned Lean v4.34.1 source,
`Lean/Exception.lean:223–251`, tags this exception
`runtime.maxRecDepth` and checks the current depth against its limit
independently of heartbeat accounting. The probe kept the emitted
`maxRecDepth 16384` and the default heartbeat limit. The failure is
after the checked equation, in the forward statement walk. The exact
operation at that statement has yet to be isolated.

N is the largest normalized share (3,750 / 4,096). C2-T1zb item 2
permits no further step of N, and the failing proof meets its stop
condition at the prescribed real-code size. The architect needs to
route the remaining long-body proof. This checkpoint records the
probe. The emitted 738-assignment case verifies the score immediately
above the boundary. The acceptance sets await C2-T1zc.

### Reproduction

Under `build/C2-T1n/real-envelope`, derive `prepare-qloop.py`,
`cycle-stages.py` and `loop-proof.py` from the previous checkpoint's
`five-measure/candidate-family.py`, `family-probe.py` and
`candidate-loop-proof.py`. Point each at `real-envelope`. Set the
first script's `ends` to `[("qloop", "737", "738"), ("qloop", "738", "739")]`
and the last script's loop to `(("qloop", 737),)`. Run the three
scripts in that order with `python3` from the checkout root, then run
these commands with cores 12 to 15:

```bash
bash scripts/lake.sh -C build/C2-T1n/real-envelope/qloop-737/pkg build Types Consts Funs Ir
bash scripts/lake.sh -C build/C2-T1n/real-envelope/qloop-737/pkg env lean PreparedLoopProof.lean
```

The combined `qloop-737.log` is 2,142 bytes, SHA-256
`521979732fa8569ff521365e8227dbe02e5c3c7a6605aca4b058c997dfcc0cdc`.

`make t0` exited 0 on S1 in 43.1 s wall and 29.3 judged CPU s of
240. The Gradle test row used its memoized pass.

## C2-T1zd resumption: prepared equations at every model unfolding

C2-T1zd identifies the failing operation as the lazy equation of the
forward join, after the last reported assignment. The complete inventory
from searching `lean/AchatesProof/Tv` is:

- `ReferenceWalk.repeatingLoop` already calls `PreparedFixedPoint.unfold`.
  `joinEdge`, the forward join at a recursive head in `walk`, and the
  forward recursive method step in `buildReference` still derive
  `eq_def` directly.
- `Walk` derives it for the scalar loop expansion and its congruence
  proof, for recursive helper-body steps, and at a recursive method
  entry.
- `PreparedFixedPoint.unfold` itself still has a lazy branch for an
  unprepared block. The static lemmas about interpreter operations such
  as `Sem.runStmt.eq_def` do not unfold generated model functions.

The consumers will pass the actual applied model constant, including
its universe levels, and its original-order arguments to the same
reader. The reader requires the named, checked equation. The existing
proof of that equation uses the compiler's original order, functional,
and projection. Backward replacement with a local approximant uses the
member's stored source body and remains independent of unfolding the
original model. For every covered fixed-point block, the emitter
schedules its source command first, then each member's projection and
equation commands, before the first proof. The emitter uses the
checker's emitted member names for multi-function blocks. Singleton
candidates come from the method and loop names in the existing scan,
with Lean's `PartialFixpoint.eqnInfoExt` deciding whether a candidate
is a fixed point. The existing registered component schedule can
supply the same equations. The tests will check both scalar and
reference examples for absence of every member's lazy equation.
Handwritten examples with no generated preamble stage their named
equations explicitly.

In the pinned Lean implementation, `PartialFixpoint.EqnInfo.value`
stores the original member abstraction, while `declNameNonRec` and
`fixedParamPerms` identify the compiled joint model and its argument
order (`Lean/Elab/PreDefinition/PartialFixpoint/Eqns.lean`). Applying
`Lean.Order.fix_eq` under the projection recovers the original
equation with a kernel check, even when lazy equation realization
reaches the depth limit. This is the same equation obtained for the
earlier loop root; no model body or option changes.

The validation fallback uses `512 J + 4096 N + Q + 8 P + 64 A ≤
8388608` on the ownership checker's block counts. Every contributing
method over the validation bound receives `call.component` before the
existing worklist removes callers from coverage. The test presents
the adjacent 384- and 385-assignment qloop shapes with a caller. The
checker's verdict and executable package are still determined by its
own bound.

C2-T1zd section 4 reads C2-T1w's retained census by families' maxima.
The seven libraries score at most 0.347, goldens and proof regression
0.510, the six generator units 0.890, and the thirty-member review
cycle 0.350. The individually recorded blocks above the validation
bound are RandomFlow `flow:633:9:true`, `a.m5`, and
`review.T7k.mixed.loop0`. The generated run accounts for other
above-bound blocks with the same coverage kind.

### Checked unfolding and production block preparation

The walks now use the cached checked equation at every model unfolding.
The missing-equation path reports `tv.fixed_point.equation.unprepared`.
The component tests check the scalar cycle and the reference loop after
their proofs and enumerate every member when checking for a lazy
`eq_def`. The singleton command uses an exact identifier resolution
and checks whether Lean retained a fixed point for that candidate.
A method and its loops can appear in the IR even when the corresponding
definition is acyclic or the loop is eliminated. Lean's pinned
`Lean/ResolveName.lean:315–331` exposes the name together with any
unresolved suffix. The singleton command accepts only an exact match.
It uses the existing `?` token before the candidate so that the
ordinary identifier `singleton` remains available to model code.

The initial production replay of the 622-copy loop exposed a backward
consumer of the compiler's lazy `fixpoint_induct`. The emitter now
writes the existing member-at, layout, dependency, step, source,
projection, equation and packed-step commands for each covered mutual
block. Positional commands read the compiler's order. Each command
uses the previously prepared stages of that block. The source and
member commands use the document only as an exact cache key, so this
schedule can run before the rest of the document stages are wired.
The 622-copy production `Tv` build then passed. The full document,
helper-order and reached-forward schedules are open.

The external caller in each face pair is in the same emitted package.
The owning method or cycle and the caller have theorems at the face.
The next input retains the accepted methods and executable models,
marks the owning methods with `call.component` and marks the caller
uncovered through the existing worklist. At the four covered faces
below, staged proofs used the default count and Lean checked them.

| Family at the face | Next input | Largest checked theorem count observed |
|---|---:|---:|
| 384 additions in the reference loop | 385 | 51,440 for the loop |
| 622 copies in the reference loop | 623 | 57,647 for the loop |
| 84 array loads in the reference loop | 85 | 74,967 for the loop, 20,452 for the caller |
| 120 mixed source steps in the reference loop | 121 | 55,735 for the loop, 16,812 for the caller |
| 16-member expression cycle with 49 additions per member | 50 | 99,745 for a member, 98,694 for the caller |

### Architect stop at the parameter-heavy cycle's face

The ring has 16 methods and one recursive call per method. For 31
parameters, the five measures are J 256, N 1,760, Q 256, P 7,040 and
A 15,376. The validation numerator is 8,380,672 over 8,388,608.
At 32 parameters it is 8,643,328. The checker accepts the methods and
caller in both packages. The emitter gives the 32-parameter ring
`call.component` and its caller is uncovered. Its `Tv` theorems
were not built.

All of the covered ring's component, projection, packed step and
equation stages passed. In the emitted theorem using the staged
component and the legacy document lookup, the default count ended the
backward walk at `/body/1 (assign)`, the recursive call, in
`isDefEq` at 200,013 displayed heartbeats.

A separate body proof stages all of the document's first-match
selections and all helper orders. It calls `Walk.buildTypedBackward`
or `Walk.buildTyped` directly on the root, followed at the same
command by a fresh synchronous `mkAuxLemma` kernel check. This excludes
the theorem's signature, assumption words and outer boundary tactic.
The backward certificate checked at 82,824 displayed heartbeats.
The two-direction certificate checked at **100,683**, above the
family's 100,000-per-declaration limit. The largest share is
N / N_TV = 1,760 / 2,048 = 0.859375, and C2-T1zd permits no further N
step. This is the stop for the architect. The context around the
recursive call and the aggregate work for the reached members are the
remaining cost to separate. This proof does not establish a cost for
any other validation face.

### Reproduction of the parameter-heavy cycle

Generate a Java class `Params16_31` with methods `m0` to `m15`.
Each takes `int p0, int p1, …, int p30` in that order. Method `mi`
returns zero if `p0 <= 0`; otherwise it returns
`m((i+1)%16)(p0-1,p1,…,p30) + 1`. Add a method `caller` with the
same signature that returns `m0(p0,p1,…,p30)`. Compile with
`javac -g` and extract with `bin/achates extract --compiler javac`,
one `--entry` per method, including the caller. Use `bin/achates check`
and `bin/achates lean` with the resulting IR and manifest. The local
probe is `build/C2-T1n/t1zd/Params16_31/pkg`.

Copy the `Tv` preamble to a diagnostic with the default options and
add `achates_tv_source Ir.doc.methods` and one `achates_tv_select`
per literal method id. For each of the sixteen members, prepare its
helper scope as `"excluded"`. Prepare method-mode helper order with
begin, steps 0 and 1, and finish 2. In place of the theorem, select
the lifted `m0` record by its `Ir.«#method<n>»` name, call
`Walk.buildTyped` with `Ir.doc`, that record and `Params16_31.m0`,
then synchronously check `mkAuxLemma [] (← inferType proof) proof`.
Wrap the command in the existing `Lean.withHeartbeats` diagnostic.
Repeat with `Walk.buildTypedBackward` in a fresh input for the
one-direction count.

```sh
bash scripts/lake.sh -C build/C2-T1n/t1zd/Params16_31/pkg build Types Consts Funs Ir
bash scripts/lake.sh -C build/C2-T1n/t1zd/Params16_31/pkg env lean MeasureBackward.lean
bash scripts/lake.sh -C build/C2-T1n/t1zd/Params16_31/pkg env lean MeasureBoth.lean
```

| Log under `build/C2-T1n/t1zd` | Bytes | SHA-256 |
|---|---:|---|
| `count-Params16_31.log` | 4,732 | `07e508781e2d1962ab5abbb44112b6458edd84528141ba2d7733041c00fdc0f3` |
| `backward-Params16_31.log` | 4,330 | `101a3005c1ee4545058a650b489a56463a6eac876cd7ab8df8faae558a803d72` |
| `both-Params16_31.log` | 4,328 | `a55a2487f2bf14a4ccbd9fd9d5da3258738eadd7e5aab43c68f27c2770528bec` |

### Checkpoint checks

The final focused build of `PreparedComponentTests`,
`PreparedFixedPointTests`, `PreparedPackedWalkTests`,
`ContextualRecursionTests`, `PreparedReaderTests` and
`PreparedHelperOrderTests` passed. The scalar recursive-test prefix of
`Tests.lean` also passed with its explicit equations and its existing
error guards. The full library and package replay remain pending.
`make check-promise` passed.

Final emission and `lake build Tv` passed for the four long-loop
packages at 384, 385, 622 and 623. The fixture comparison checked 2,193
IR documents, 2,193 manifests and 15,642 Lean modules with zero
differences after regeneration. The committed golden diff adds only
preparation commands and their separating blank lines in 566
`Tv.lean` files.

The first `make t0` reached its 180-second limit during the cold
Gradle step. Its unmodified Gradle test and install command warmed that
step. The next `make t0` passed Gradle, the 2,280 fixture builds, the
golden comparison and `AchatesExec`, then reached the wall-clock
limit in the cold affected semantic smoke run while that run was
building packages. The host's 1-minute load was 9.78 at the limit.

The quiet-host retry began at 2.67 one-minute load and reached the
same limit during the still-cold smoke run, at 7.40 load. Running
`bin/achates diff --method all --affected --profile smoke` directly
with the current installed CLI completed with 13,313 passing methods
in 579 units, 652,075 rows and zero mismatches, errors, crashes or
timeouts. The run populated the ordinary method memo. Its log
`build/C2-T1n/t1zd/smoke-cold.log` is 227,655 bytes with SHA-256
`8f16b93e5a5000b59c3c17520db50adb45cda70c98f413fe235c54e7d2bdcbf8`.

The final pre-commit `make t0` passed in 28.6 wall seconds. The tier
reported 55.9 judged CPU seconds of 240, and every step passed.

## C2-T1ze resumption: carried-width design before code

The branch merged main at 43e7b9d5e, including the review-set repair in
C2-T1zc. The emitter will compare the checker block's five measures on
denominator 8,388,608, now with coefficient 512 for A at A_TV 16,384.
N_TV stays 2,048. Each function is read through
`FixpointCheck.Function.parameters()` and `resultWidth()`; the
independent `BlockCounts.verify` already checks these as upper bounds
on the actual emitted signature. `ShapeLayout` builds method functions
from the checked contract's model names and records the owning IR id
for the method and its generated functions. A block member is a method
body exactly when its name equals the owning callable's Lean name.
This also identifies marker methods and keeps loop and join binders out
of the sum of method parameters. The two per-function widths are
bounded by 48, the method width by 16, and the sum of method widths by
128. Check widths and sum in a single walk of the block.

On refusal the existing coverage worklist propagates the missing
callee result. Every owner in the block gets `call.component`; model
emission and the checker verdict follow the checker bound. The existing
384/385 loop test and three small adjacent boundary cases will check
both the member and an external caller.

The census uses the retained counts in decision C2-T1ze, item 1, and
the per-block script on the goldens and proof regression. The seven
libraries and the six generated units have recorded upper fractions
0.422 and 0.965. The recorded above-bound blocks are RandomFlow
`flow:633:9:true`, `a.m5`, and `review.T7k.mixed.loop0`. The previous
parameter-heavy stop and the above-envelope probes remain records.

### Reusing a forward target within the scalar cycle walk

The scalar forward walk currently builds the entry target twice for
each reached method: once with the semantic approximant for the
motive, and again with the step applied to that approximant. The target
builder constructs the same entry context, parameter telescope and
packing both times. The only dependence on the approximant is the
explicit call of the supplied interpreter in the target.

Keep the checked target and its parameter count together. Use the
approximant as a local free variable while building the conjunction,
then substitute the semantic step in that single variable for the
member's step obligation. All binders and IR/model terms stay the
same. Lean's pinned `Expr.replaceFVar` abstracts the specified free
variable and instantiates it under binders. The induction still checks
the composed step against its own target. This removes duplicate work
within a reached proof. The later preparation stage must still name
closed per-member targets and admissibility proofs before theorems, and
supply the corresponding reference-walk targets.

### Production helper orders for method-only blocks

For a block made entirely of method models, no vertex is a lifted
join or loop. The emitter can classify this shape using the same
owner/name comparison as the width limits. It will register every
member as excluded from the helper order, then write the begin,
two event steps and finish for each method root. The first step reads
the root's prepared direct dependencies and finds no helper successors.
The second closes the root. The consumer can prefer this exact
prepared order as soon as it is present. A registered document still
refuses a missing order. Mixed blocks still need a production
schedule based on their actual join and loop scopes.

The next scope stage can start from the prepared direct dependency rows.
For each actual method or loop root, follow edges through joins and stop
at another root. The join's first root identifies its candidate scope.
The emit-side root names come from the checked callable and the loop ids,
so user method names ending in `join1` or `loop0` need no suffix heuristic.
The backward walk still checks the inferred scope at the IR program point.
A read of the 387 golden and proof-regression `Funs.lean` blocks found 535
join definitions with exactly one root each using this traversal. That
read used the reviewer's `tools/count.py` parser and a join suffix to
identify candidates in the retained text. It gives a replay set for the
schedule; the prepared command must use the actual named roots.

### Focused verification and the remaining document cost

The final focused Lake build of `Tactic`, `PreparedHelperOrderTests`,
`ContextualRecursionTests` and `PreparedPackedWalkTests` passed (255
jobs). The 26 emitter tests passed. `make check-promise` passed.
Regenerating via `bin/achates fixtures golden --update` inspected 2,193
IR documents, 2,193 manifests and 15,642 Lean modules. The diff adds
495 helper scope/order command lines in 31 `Tv.lean` files. The impact
grep selects 71 files in 28 review sets.

The loop and ring diagnostics use the C2-T1ze `measure-production.py`
wrapper on emitted `Tv.lean`, after building `Types Consts Funs Ir`.
The wrapper checks that no member's `eq_def` was realized. The
30-member ring's full theorem peaked at 108,430 heartbeats with the
legacy document facts. A separate run reuses the emitted component and
helper preparation and adds `achates_tv_source Ir.doc.methods` and an
`achates_tv_select Ir.doc.methods "Ring30#f<i>(I)I"` for each member.
Calling `Walk.buildTyped` on `Ring30.f0` and synchronously
kernel-checking its result with `mkAuxLemma` took 27,638 heartbeats.
That run checks both body directions and excludes the public signature
and boundary proof. The full theorem still requires the production
document schedule before family acceptance.

Two t0 runs reached the 180-second limit in the cold Gradle step.
Each used the unchanged Gradle test/install command from
`scripts/gate.sh` as recovery. The first all-green t0 exceeded only
its CPU share while populating the smoke memo. The run checked 8,853
methods and 442,349 rows with zero failures, mismatches or timeouts.
Its table reported 287.0 judged CPU seconds of 240 and 81.5 wall
seconds. The golden comparison checked 15,642 equal Lean modules.

| Ring members | Measured declarations | Largest count on the current emitter schedule |
|---:|---:|---:|
| 10 | 133 | 36,746 |
| 20 | 263 | 66,756 |
| 30 | 393 | 108,430 |
| 32 | 419 | 118,314 |

Lean checked every theorem at its default limit and the wrapper found
no realized member equation. The 30- and 32-member counts remain above
the acceptance target on the legacy document path. Continue with the
full document preparation and with closed forward targets and
admissibility leaves. The block constants come from C2-T1ze.

Reproduce a ring by compiling `Ring<N>` with N static methods, numbered
`f0` to `f<N-1>`. Each takes one int parameter `p`, returns zero
when `p <= 0`, and otherwise returns the next member's result at
`p - 1` plus one. Extract every method as an entry, then run
`achates check` and `achates lean`. The raw records are under
`build/C2-T1n/t1ze/Ring<N>/measure.log`, with the additional
`Ring30/scoped-body.log` diagnostic.

The selected shallow patch-pin set
`bash tests/fixtures/review/M3-T18/run.sh .` passed. Its parser
read 116 patches and its judge caught all 44 plants across the six pins.

With the smoke memo current, pre-commit `make t0` passed at 40.5
wall seconds and 146.3 judged CPU seconds of 240.

### Validation faces and impact sets

The emitter replays compiled Java with `javac -g`, extracted every
entry, ran `achates check` and `achates lean`, built `Types Consts
Funs Ir` and checked each statement in emitted `Tv.lean` using the
counter and cold-equation guard. The existing reviewer `gen_end.py`
and `gen_live.py` supply the loop bodies. The copy variant changes
the repeated addition to `x = y;`. Each package also has an external
caller forwarding the arguments. The following are largest checked
counts across both the loop and caller declarations.

| Loop shape | Covered input | Adjacent uncovered input | Largest covered count |
|---|---:|---:|---:|
| add | 384 | 385 | 59,850 |
| copy | 621 | 622 | 67,616 |
| array load | 84 | 85 | 76,944 |
| mixed | 119 | 120 | 58,008 |
| live `rw` at 45 locals | 2 branches | 3 branches | 91,835 |
| live `rwn` at 45 locals | 2 branches | 3 branches | 86,588 |
| live `r` at 45 locals | 2 branches | 3 branches | 74,371 |
| live `rw` at 29 locals | 4 branches | — | 72,070 |
| live `rwn` at 29 locals | 5 branches | — | 74,669 |
| live `r` at 29 locals | 6 branches | — | 70,689 |

Each uncovered loop and caller is checker-accepted, with the root's
`call.component` record and zero theorems. The three cases at 46
locals and two branches give the same coverage result past the
function-width limit. At 137 array loads the checker refuses the
loop with `FIXPOINT_BLOCK` and the caller with `UNKNOWN_EXTERNAL`.
That package builds and has no validation records.

A cheap limit replay from `docs/notes/c2-t1ze/gen_cycle.py ring 0`
uses eight methods of 16 parameters, seven of 17, and thirteen of 10.
All methods and their callers are accepted by the checker and model
build. At both call limits (8 × 16) Lean checks the nine emitted
theorems under the default count. The largest is 151,265 heartbeats
on the legacy document path. Each cycle past a limit gives
`call.component` for its members, an uncovered caller, and no
theorem. These are the limit shapes; the cycle body faces still
need the completed schedule.

`bash tests/fixtures/review/M12-T5b/run.sh .` passed with zero
failures. `bash tests/fixtures/review/M12-T5d/run.sh .` exits 1
with one patch-check failure. The log `review-M12-T5d.log` reports
`FAIL 14-helper-write-dropped.patch: does not apply strictly` at
`TvEmitter.java:44`, then
`FAIL changed lines hash a65b342ca71f0ea4425833e609b3a63a1920b1ed06c0dd75235955ae6dd72c9f, pinned 43b0a95a3b0a331224ceb74b256d738cbbac68a340cb5164d94ecf2fb5848f77`
and `FAIL tools/patches.py`. The same pin checker passes on files
copied from main and emits the same failure on files copied from
`43e7b9d5e`, before this checkpoint. The control and plant proof
checks in the set completed. The patch is routed to the reviewer.

The implementation commit's pre-commit hook passed `make t0` at
40.0 wall seconds and 145.2 judged CPU seconds of 240.

The scoped body probe for the eight-member, 16-parameter root checked
both directions at 28,947 heartbeats. Its exact selections and prepared
helper order use the same probe structure as the 30-member ring; the
151,265 figure is for the whole legacy theorem. The ordinary
`bash scripts/tv-check.sh` replay for `Face_aloop_137` then exited 0,
reporting 0 accepted, 0 validated, 0 uncovered. Its first launch was
stopped when Lake started a duplicate cold `Tv.Tests` build already
running for the self-test. The replay used the successfully built
library.

`bash scripts/tv-check.sh --self-test` passed after the full
`AchatesProof` library build (379 jobs). The replay self-test
checked 17 package variants and the suite sets. The checker
self-test passed 22 plants and 22 honest forms, and the wrapper's
honest package reported 1 accepted, 1 validated, 0 uncovered.
The log is 434,734 bytes with SHA-256
`29344ba6f5e152fb8b0ac7a5fb813fc4540f8d192cc2c2c54e57b440d48269fe`.
The M12-T5d log is 4,143 bytes with SHA-256
`e245ffdcef0b69097984fe4d9e500361a4e6d8ada9dd6c352c11e490147d3a78`.

### Mixed helper scopes from prepared block edges

Resumed from 8ec1792a0. The requested merge found main already in the
branch. This container permits cores 12–15 only, so subsequent executions
use those four cores.

The emitter identifies the method and loop roots from the checked
callable and the IR loop ids. It registers every such root as excluded
before preparing an order. A method or loop order follows prepared sparse
edges through helper members and stops at any registered root. Each
reached helper gets the order's scope, and a second incompatible scope
refuses. Standalone loops also get the unfiltered order used by the scalar
walk outside call induction. The backward and forward consumers retain
their program-point checks.

A reached-order command reads one block and only visits vertices reachable
in that order. The cycle check, visited marks and postorder are the same
operations as the existing explicit event commands. The block size cap
comes from J: a mutual block of n vertices has at least n internal
references, and J_MAX is 128². Each entered vertex produces at most one
exit event. Each prepared direct edge is followed at most once and each
output cell is reversed once. Each command reads the prepared edges and
scopes of its own block and publishes construction data in the existing
environment extensions.

### Entry metadata on the production schedule

The entry and helper tables can be published independently of the
method source. Register each actual table's source nodes bottom-up,
visit them top-down, and parse the rows bottom-up. The existing
connectivity and duplicate checks remain the condition for publication.
The writer's immediate children of a metadata leaf are literal
singletons and an empty sentinel. One source command prepares those
immediate literals before linking the leaf. Named children of a parent
must already be prepared. The explicit metadata-source commands make
the point reader active without registering the separate method
source, whose remaining prerequisites are still under construction.

The part schedule uses the same names and level sizes as the metadata
writer. The table contents and the public and helper statements retain
their existing text. Each source/link/visit/parse command reads at
most 256 immediate rows or child nodes. The proof reads the two root
completion markers and one id at a time.

### Closed reached-forward targets

A forward induction's target for one method is a closed function of
the semantic call approximant. Prepare it once alongside its admissibility
proof. The cache key is the exact document, method id, model application
and scalar/relational route. The named target and proof depend on one
method record and its own entry metadata. A contextual induction keeps its
own reached order and combines those admissibility leaves according to its
existing conjunction tree. The local entry binders, reached body steps,
and final induction application still belong to the enclosing proof.
The kernel checks each leaf and its use in that application.

The emitter identifies direct heap routes from method signatures, locals,
null comparisons, static places and scalar JDK call rows. It propagates
the route through the call edges already recorded for coverage. It
prepares each reference-recursive method's target and each method that
a scalar induction can reach, including ordinary methods outside the
cycle. Each command names one numbered writer method record and one
model. A reference command also reads that method's completed metadata
row. The first target registers the document for exact target lookup;
missing targets on that document report `tv.forward.unprepared`.

The focused emitter suite passed 26 tests. The metadata boundary probe
used the writer's 255 singleton rows and sentinel in its first part,
one row in the second, and point reads from both sides. The commands
completed with Lean's default count. The two focused induction tests
checked the scalar and reference target consumers, including the
reference cycle's three public theorems and the scalar cycle's cold
equation assertions.

`ACHATES_NO_REBUILD=1 bin/achates fixtures golden --update` processed
2,193 IR documents, 2,193 manifests and 15,642 Lean modules. The diff
added 8,347 lines across 1,748 `Tv.lean` goldens, all blank lines or
preparation commands. `make check-promise` passed.

The strict reference consumer exposed an entry rewrite that needed the
walk's exact spelling of a definitionally equal method record. At the
forward step, `recursionStep` uses the checked member's method
expression in the semantic application and checks the conversion through
`replaceTargetDefEq`. The scalar and reference regression modules then
passed together with the helper-order and metadata modules (266 Lake
jobs). Fresh emission and builds of javac `TvRecursion` and
`RecursionArray` passed, including the mixed method join, scalar self
and mutual recursion, and recursive array calls.

`bash tests/fixtures/review/M3-T18/run.sh .` passed. The shallow
judge parsed 116 patches and caught all 44 plants. The full
`bin/achates mutate --targets all --check-patches --with-waiting`
run was stopped by its recorded process id on this intermediate tree
after the load and store index patches compiled and produced changed
parts. The complete patch run and its judgment are pending the full
document schedule.

The emitted prelude diagnostic re-emitted the saved IR and manifests,
built `Types Consts Funs Ir`, instrumented each generated command
with the existing counter and checked the member equations stayed
cold. The scalar consumers in this diagnostic had the named targets.
The later strict lookup and reference-record conversion were checked
in the focused tests and the fixture builds above.

| Package | Measured declarations | Largest heartbeat count |
|---|---:|---:|
| Ring of 30 | 426 | 107,466 |
| Eight methods of 16 parameters with caller | 119 | 150,134 |
| Live read/write loop with 45 locals, two branches and caller | 32 | 91,831 |

All three builds completed at the default count and passed the cold
equation check. The two cycle counts still include the legacy method,
activation, read and word computations. Both exceed the 100,000
acceptance target. The commands were produced by
`build/C2-T1n/t1ze/check-emitted-prelude.py` using the saved
`Ring30`, `CallLimit8_16`, and `Face_live_45_2_rw` packages.
Reproduce by emitting their IR files and manifests, then using
`build/C2-T1n/t1zd/measure-production.py` and checking the resulting
`MeasuredTv.lean`. Raw logs are under `build/C2-T1n/t1ze/scheduled/`.

Complete the source schedule next, preparing the writer's named
method, class and constant parts before their roots, then the scoped
selection, activation, read inventory, expected-word and class facts.
The acceptance measurements need theorems consuming those exact
prepared facts.

The first `make t0` reached its wall-clock limit in the Gradle
step with no test failure reported. The unchanged Gradle test/install
command from `scripts/gate.sh` completed successfully. The next t0
finished the Gradle, fixture and golden steps and reached the limit
while the smoke step was compiling fixture packages. Its table
reported 180.1 wall seconds, 617.4 judged CPU seconds of 240, and
host load 7.44. The golden check found 15,642 equal Lean modules.

The quiet-host retry also reached the smoke wall limit while compiling
packages. The foreground smoke command
`bin/achates diff --method all --affected --profile smoke` with the
current install then completed. It passed 20,607 methods and 1,024,412
rows with zero failures, mismatches or timeouts. Its log
`schedule-smoke-recovery.log` is 592,085 bytes with SHA-256
`a724d4aef9fbf8778594c0aac690ed06510297e18bdba87b1c7e53f225935c86`.

The final manual `make t0` passed at 95.2 wall seconds and 200.1
judged CPU seconds of 240. The smoke step read all 20,607 results
from the memo. The normal commit hook reruns t0 on the staged tree.

## Writer source and point selection resumption

The requested merge found main current at the start of this session. The
writer already exposes the bounded shape needed here. Each command for
a numbered part reads its literal spine or its immediate named children.
The methods and constants use unit weights. A class contributes one node
plus its inline field count. At 256 or more fields the writer moves the
field list out of the class, so the class contributes one node to the
outer list. The emitter mirrors that partition only to determine part
names. Lean checks the actual child names, order and length through the
writer's terms.

A source root can be staged under its exact projection before the other
consumers are ready. Staging checks the same node and equations as
`achates_tv_source`. The normal source command can publish the staged
node unchanged when its dependent schedules are connected. Point
selection uses either kind of prepared node, so the method lookup and
scalar callee reader can consume checked facts in this stage. For
each covered method and each of its directly named targets, the emitter
schedules one first-match query per method source node, bottom-up. That
includes JDK targets, whose method lookup must prove absence. Missing
point facts are errors for a staged method source. Each lookup reads a
closed result for the requested id. Selection respects refused records
and first-match order by construction.

The pinned Lean v4.34.1 `Lean/Expr.lean` defines `Expr.proj`,
`consumeMData` and application-spine access. Source uses the existing
syntactic projection and constructor decomposition to open one writer
definition without normalizing the list. `Lean/Elab/Command.lean`'s
`runCore` starts the count at the current heartbeat counter for each
command. The source and selection certificates use the existing
`DocumentFacts` named data and auxiliary lemma interface.

The first emitted `TvRecursion` build exposed a cache collision on a
throw path. The staged class projection and the older class reader
prove the projection against differently presented right sides. The
writer's one-step equation now uses the existing full-proposition
`DocumentFacts.proof` cache. Both proof types are kernel checked and
both cache comparisons retain their original conditions.

The final focused Lake run completed 262 jobs, including
`PreparedReaderTests`, `SourceTests`, `SourceSelectTests` and
`SparseSelectedRowsTests`. Fresh emitted javac packages `TvRecursion`,
`RecursionArray` and `OwnStaticTablePassedToReader` built
`Types Consts Funs Ir Tv` successfully. The emitter's 27 tests passed
in the t0 Gradle run, including 258 methods, 257 constants and a
257-node class list that each produce two writer parts. That unit
checks names and schedule order against `IrLeanWriter.text`.

The staging commands also checked on the saved 470-method document
(`build/C2-T1n/method470/Rv.ir.json`). Emit with the saved manifest in
`build/C2-T1n/source-probes/method470/manifest.json`. In a diagnostic
module import `AchatesProof` and `Ir`, retain the emitted recursion
depth line, the five writer source commands, and the first three
`achates_tv_select` commands. Build `Ir` and check the diagnostic
with `bash scripts/lake.sh -C "$package" env lean WriterSources.lean`.
The selected id is the JDK target `java.lang.Integer#bitCount(I)I`
and the two method leaves are each prepared before the root. Exit 0
(`build/C2-T1n/writer/method470-sources.log`, 175 bytes, SHA-256
`ab4e342485105eb3b4bacf940ffbbaa9561085c701f62a354d8d15eca75594c0`).
This verifies source preparation and a point query on split writer
input. The public-theorem replay follows the full schedule.

`ACHATES_NO_REBUILD=1 bin/achates fixtures golden --update` processed
2,193 documents and manifests and 15,642 Lean modules. The diff adds
36,384 lines across 1,748 `Tv.lean` files. All additions are
preparation commands or blank lines. `make check-promise` passed.
The complete checker self-test remains pending; its earlier library
build was stopped after the staged equation fix superseded that input.

The next publication step is the per-method selected row schedule and
activation, then read inventories, expected words, and class and
constant facts. The class and constant sources are staged only. The
per-method lookup schedule is already in production. The complete
acceptance replay, prover regeneration, gate and review remain pending.

The first `make t0` ended at 180.4 s in the Gradle step without
a reported test failure. The unchanged Gradle command from
`scripts/gate.sh` completed. The next t0 finished every step and
reported an over-budget smoke rebuild (346.4 judged CPU s of 240).
Smoke passed 20,607 methods and 1,024,412 rows with zero failures,
mismatches or timeouts, writing the normal per-method memos.
The final manual `make t0` passed in 50.4 s with 119.9 judged CPU s
of 240. All 20,607 smoke method results were memoized. Final log
`build/C2-T1n/writer/t0-final.log`, 384,376 bytes, SHA-256
`1ab5d0c1e6f8c48d392984ee5caaa1bbd96078ebc553b760926d51cfeea4cc2d`.

## Selected rows and activation on writer parts

The emitter proposes a final syntactic activation set from the target
sets already found for coverage. It names an ordered set of ids by
bounded leaf and join commands. Each selected source-part command uses
that active set and one actual writer node. An inactive part uses the
lifted-only absence predicate. A live leaf checks membership for its
records and composes the three named rows. Joins and links consume only
their direct child outputs. A record’s call, read, and word-scan rows are
prepared once. Roots with the same proposed set share the selected rows.

Initially the schedule checked consecutive active sets. That would
duplicate selected rows for all prefixes of every starting method's
cycle. The production schedule checks closure and reachability instead.
For closure, every selected call output is checked as a subset of the
proposed final set. The command for a call record checks only that
record, and each part command combines named child facts. For
reachability, the root is reached at round zero. Each subsequent
command takes one witnessed edge and the named fact that its caller was
reached. An edge combines a checked method selection and membership in
that record’s exact call row. Each witness’s depth is checked against
the named document method count. A separate subset certificate combines
the reached members of one proposed active-list node. The final bridge
uses closure, the root’s membership, and that subset. This certificate
holds for the existing finite-round semantics, including syntactic
calls in outlines, marker calls and absent target ids.

The pinned Lean v4.34.1 `Init/Data/List/Find.lean` gives
`List.mem_of_find?_eq_some`; `Init/Data/List/Lemmas.lean` relates
membership in `filter`, `filterMap` and `flatMap` to the relevant row
membership. These are the links from the exact named method selection
to a witness edge in `Sem.Tv.callIndex`. Each edge proof uses the named method selection and the row membership.

The new commands use the existing `DocumentFacts.namedValue` and `proof`
interfaces. Their data are auxiliary definitions and their certificates
are kernel-checked unnamed-range lemmas. Selected-row preparation reads
staged writer nodes through the same checked one-step source equations.
The final source publication remains tied to the other prepared readers.

### Read inventory and static preparation design

Use each active record’s syntactic static field keys as proposals. For a
nonempty inventory, each raw-record command examines just that record’s
read output. Each raw-part command takes the selected read output for one
writer node. Positive membership of every proposed key is checked against
the raw root. Independently, every raw key must satisfy the named inventory
predicate. These are the two directions already required by
`PreparedReadInventory`. Both preserve the class, name and type of the key.
The static coverage predicate uses the same part schedule with the actual
constant source and checked `any` facts. The first constant for a read key
also has a separately checked selection and membership certificate. For an
empty inventory the named `reads = []` equation proves both results.

The pinned Lean reference’s list lemmas (`Init/Data/List/Lemmas.lean` and
`Init/Data/List/Find.lean`) expose `List.all_eq_true` and
`List.mem_of_find?_eq_some`. The existing inventory and static lemmas use
these to transport named row facts to unchanged semantic propositions.
The empty branch uses only the checked `reads` equation. All new data handles name
auxiliary values of at most 256 immediate entries or child values.

### Package assembly

The Gradle warm run exposed seven CLI packing failures. `PackagePlan`
requires every `Tv.lean` member block to appear verbatim in the merged
emission. Activation and inventory handles therefore use the invoking
method id, the list kind and the node’s position within that list.
Record commands use the checked first-match method id. Each new command
forms an independent block, including source queries shared between
methods. The pack comparison retains its existing rules.

### Verification of the activation and read schedule

The focused Lean build completed 269 jobs for `+AchatesProof`,
`+AchatesProof.Tv.PreparedActivationTests`,
`+AchatesProof.Tv.PreparedReadInventoryTests` and
`+AchatesProof.Tv.SparseSelectedRowsTests`. The production syntax test
checks rejection of a false edge and an empty-inventory claim for a
nonempty read set. It checks an exact read from a reached outline and
its selected scalar constant while the document roots are staged.
`Lean/Parser/Basic.lean:665–667` gives the two-digit `\x` and four-digit
`\u` string escapes used in emitted field keys.

The first `make t0` reached 180.3 s in Gradle. The exact Gradle test and
install command then reported seven packing assertions in
`PackPlanTest` and `ExtractionMemoTest`. After the stable-handle and
independent-block change, the two focused classes passed all 34 tests.
`make check-promise` passed. The golden replay changed 1,748 `Tv.lean`
files with 348,934 inserted lines consisting of preparation commands
and their blank separators. The diff has zero deletions.

On the 470-record package from “Writer source and point selection
resumption,” the final-source diagnostic retained all writer source
commands, the point queries for `rv.Ctl#absI(I)I` and its JDK target,
and that root’s activation and read commands. The package builds
`+Ir +Funs`. `bash scripts/lake.sh -C "$package" env lean FirstRoot470.lean`
checked 34 measured commands. The largest count was 20,206 heartbeats
for a point selection, 7,950 for the live sparse leaf, and 9 for the
completed reads. The preceding full prefix used earlier numeric handles
and was stopped after 18 minutes of continued Lean CPU activity. The
final diagnostic concerns a single activation and the required writer
nodes. The complete replay remains pending.

`FirstRoot470.lean` is produced by
`python3 build/C2-T1n/activation-production/first-root-470.py "$package"`.
The script retains the emitted options and uses `Lean.withHeartbeats`
around each retained command. Script size 1,395 bytes, SHA-256
`dfb2701c87d772f4bfadd8148fc711c9229125de375ad32aaf87e3bb9f8d38b2`.
The diagnostic log is 1,247 bytes, SHA-256
`e96d9bd29a33e6b469315ececd351bf9413e967fc8a13373f247f2d42ddddc99`.
The optional `+AchatesProof.ScanTest` replay was stopped in the broad
`Tv.Tests` dependency. The focused builds above ran to completion.

The next integration step is the expected-word search over the named
scan sources and the class facts over the staged writer class parts.
`PreparedWords` can then use the activation and read certificates in
this stage. Once those facts are available, publish the method and
class roots to the remaining readers and replay the amended family,
the document probes, the six units, fixtures, checker tests, patch pins
and impact sets on the complete schedule. The prover, gate and review
follow in the order of the task entry.

`TvRecursion`, `RecursionArray` and `OwnStaticTablePassedToReader`
were freshly emitted and built through `+Types +Consts +Funs +Ir +Tv`.
Their `Ir`, `Funs` and `Tv` files match the generated goldens. The
remaining reader audit includes the nonempty read-list consumers in
`ReferenceCallInput.prepareReads` and `AccessGraph`. Their current
`ReadIndex` paths still need to consume the inventory and its named
coverage fact, or a checked exact read-list certificate. Keep the
existing check of any supplied read-list hint against the semantic list.

IR validation gives the emitter the call routing premise used by the
record schedule. `IrValidator`’s V-CALL-2 accepts a syntactic target
when it is a lifted record or a fixed JDK terminal with no record in
the document. The covered call closure supplies the lifted targets’
raw rows. Lean still checks reachability and closure against the actual
source rows and preserves refused-record semantics.

The final-source Gradle test and install command passed. The first
post-repair t0 completed every step. Its smoke step checked 20,607
methods and 1,024,412 rows with zero failures, errors or mismatches
and populated the normal smoke memos. The tier exceeded its CPU
budget at 452.5 judged CPU seconds of 240 and 165.1 seconds wall.
`build/C2-T1n/activation-production/t0-final.log`, 465,838 bytes,
SHA-256 `e97e615a02eaf2b785cbc8e4e5f724587b7d1115961c77dc0f36e6a48f146886`.

After the 1-minute load dropped to 1.45, the same `make t0` passed.
All 20,607 smoke results were memoized. The tier completed in 46.4
seconds with 134.5 judged CPU seconds of 240. Final log
`build/C2-T1n/activation-production/t0-memoized.log`, 384,376 bytes,
SHA-256 `cb5e6604d97b86572d34719fb33594ff50f725d3b185e869a064aee4e25b7707`.

## Production expected-word search schedule

The required merge is current and the first-parent history contains C2-T1w.
Use the named selected scan for the initial queue. The emitter proposes a
work schedule from the active records' syntactic type names and allocations
and the reached records' class fields and permitted subclasses. The
schedule supplies work positions. Lean derives the class names and results.
Lean reads each queue head from the checked source, obtains exact
first-match class and superclass-presence facts, and checks the transition
and its sufficient fuel using the existing soundness lemmas. A schedule
whose transitions do not reach a proved result cannot publish words.

One queue command inspects one source node and either pushes its first
nonempty child or seals the current head/tail from its named child head.
A visitation command consumes one earlier seen node and one new singleton.
A forward or backward command prepares or closes one search transition.
The search stops stepping at an empty queue or a checked hit, and later
commands for that search can reuse the checked result. The empty-scan case
checks the queue's named length. Part class weights, selections and any
queries use the writer's immediate nodes. The final word command reads
the names and the two search results, together with the already prepared
method, activation and read facts. As before, the only generated
declarations are named data and range-free auxiliary lemmas.

The emitter proposes queue stages in method-source order, with allocation
names before ordinary parameter, local and result names, as in
`Sem.wordsMethodScan`. The class visitation forecast uses first records,
superclass presence, permitted children and direct class fields. The pinned
writer's `fieldTy` maps field descriptors through `Ir.Type.of`, and
`Sem.wordsTypeNames` contributes direct class types only. A source head
uses the child's prepared length to skip empty prefixes. The pinned Lean
`Lean/Elab/Command.lean` initializes each command's heartbeat count at its
own start. No per-search loop runs inside a command. The signature reader
requires the exact words certificate for both staged and published writer
method roots.

The focused `PreparedWordsTests`, `PreparedWordSearchTests` and
`WordSourceTests` build passes. The production-syntax test checks that
the empty-scan command refuses a nonempty scan and that an unfinished
suffix cannot publish a search result. The selected leaf and sealed-class
fixture packages also completed their emitted proofs. The generator ran
`ACHATES_NO_REBUILD=1 bin/achates fixtures golden --update` over 15,642
modules. The line-order check found 195,857 preparation commands added
in 1,748 `Tv.lean` files and retained every existing nonblank line.
A 470-method diagnostic now retains the full first root's word preamble.
With the previous profile wrapper, the checked empty search and the
final word assembly count 24 and 243 heartbeats. See
`build/C2-T1n/word-production/method470.words.log`. This is one root's
preparation, with the full document-size and public theorem replay pending.

The first Gradle replay with fresh goldens reached
`NodesOfM4Test.structureAndValueDecisionsComeFromTheCheckerWithoutRecordKindTests`.
Its full-module comparison exposed the forecast's dependence on the
class kind in the emitted search length. The emitter now follows the
proposed queue to exhaustion for both searches. A checked Lean hit
absorbs the remaining stages, preserving identical output for the
test's two class kinds. The existing full-module assertion stands.

The first-root probe also completed at 200, 230 and 270 methods.
The empty-search stage counted 24 heartbeats at each size. The final
word command counted 624, 710 and 243, respectively, and 243 at 470.
Each run used the checked source part, exact point-selection and
activation/read commands for the same method, `rv.Ctl#absI(I)I`.

The last regeneration leaves 214,137 new preparation commands in the
same 1,748 `Tv.lean` files. The line-order check preserves all of the
prior nonblank lines. The refreshed `ObjSealedField` package matches its
`Tv.lean` golden and builds through `Tv`. The shallow M3-T18 patch judge
parsed 116 entries and caught all 44 of its self-test plants. The full
patch replay and impact sets remain pending.

The largest declaration in each first-root diagnostic is the point
selection at 11,117, 12,566, 13,852 and 20,206 heartbeats. These commands
read their immediate writer parts of at most 256 records. The diagnostics
measure the preparation prefix only. They leave the all-method,
class-shape and full theorem capacity checks pending.

A second diagnostic adds the emitted metadata commands and
`rv.Ctl.absI.tv` to each first-root prefix. It wraps `achates_tv` inside
the tactic's own execution so the counter includes the asynchronous
theorem's tactic work. The same public theorem checked at 5,593
heartbeats on each of the 200-, 230-, 270- and 470-method documents.
Reproduce with `python3 build/C2-T1n/word-production/profile-theorem.py
"$package"` followed by `bash scripts/lake.sh -C "$package" env lean
FirstRootTheorem.lean`. This probe exercises one staged root through
the public signature and body tactic.

The final Gradle test and install command passed, with all 176 emitter
tests passing. The first `make t0` completed every step, including
20,607 smoke methods and 1,024,412 rows with zero failures, errors or
mismatches. Its fresh smoke results populated the normal memos. The
tier exceeded its CPU share with 396.8 judged CPU seconds of 240
and 163.1 wall seconds. The run is
`build/C2-T1n/word-production/t0.log`.

The rerun started at a 1-minute load of 1.21 and passed `make t0`.
All smoke results were memoized. The tier took 47.0 wall seconds and
126.5 judged CPU seconds of 240. See `t0-memoized.log` in the same
directory. A census of the current goldens and proof regression with
`python3 -I docs/notes/c2-t1ze/census-blocks.py tests/fixtures/expected
lean/ProofRegression/Models` read 387 blocks in 189 files. The maximum
validation score is 0.371, the maximum carried width is 10, and the
method blocks carry at most nine parameters in all.

## Production class point and ancestry schedule

Resumed from `e36ddec6b`. Main is already merged and contains C2-T1w,
C2-T1zc, C2-T1zd and C2-T1ze. The validation's five measures and three
carried-width limits remain as recorded above.

The word searches and class readers share first-match class selection and
superclass-presence commands. A query consumes one writer node at a time.
The emitter orders superclass preparations from the first record for each
name, stopping at Object, Record, or an absent record, as
`Sem.classChain.go` in `AchatesExec/Sem/State.lean` does. It schedules a
checked closed set for cycles and otherwise emits a command after its
parent. The cycle commands name bounded sets using the source-list
machinery used for activation. Lean checks each superclass edge and
closure before publishing a negative chain. Neither a cycle nor a missing
class can be treated as a successful chain by downstream proofs.

The chain, its last record, tree root, class names and inherited fields each
have a separate command. Each consumes the selected record and the
corresponding parent certificate when a parent is needed. Preparation
can run against the staged class source, using the same exact node and
length evidence as the point reader. The theorem reader registration
follows the remaining class typing, variant, and tag schedules.

The staged class commands checked on the sealed-field package, but its
first public signature reported `reference signature metadata mismatch`.
A direct invocation of `EntryGraph.signatureEquation` on the same
production preamble exposed `cached document equation disagrees`.
Earlier preparation can prove an equality to a named definition while a
later consumer asks for the same left side and a different, convertible
right-side representation. In the latter consumer's restricted
transparency mode, checking convertibility against the earlier cached
right side can fail. The pinned `Lean/Meta/Tactic/AuxLemma.lean` keys
its auxiliary-lemma cache by the theorem's complete type. Use the same
key for closed `DocumentFacts.equation` results, as already used for
`DocumentFacts.proof`. A different equality needs its own exact
kernel check.

The cache keeps separate tables for directly checked equations and derived
proofs. The regression prepares one left side with a named value and then
with a literal value under restricted transparency, compares each exact
proposition, and checks that the false value is refused.

The class-source test stages a writer root, obtains its checked ancestry,
candidate predicate, and tag rows, then verifies publication is still
explicit. The read test obtains the exact nonempty read equation from a
staged method root and verifies that a missing read certificate is refused.
`ReadIndex.equation` now takes the prepared result in this case, so callers
of nonempty methods can reuse the same read equation before publication.

`ACHATES_NO_REBUILD=1 bin/achates fixtures golden --update` regenerated
15,642 modules. Only 1,748 `Tv.lean` files changed, with 12,412 added
preparation commands. An ordered comparison kept every old nonblank line.
`make check-promise` and the M3-T18 shallow patch judge passed. The judge
parsed all 116 patches and caught all 44 self-test plants.

The final focused Lake build completed 274 jobs for `+AchatesProof`,
`+AchatesProof.Tv.ClassSourceTests`, `+AchatesProof.Tv.PreparedActivationTests`,
`+AchatesProof.Tv.PreparedReaderTests` and
`+AchatesProof.Tv.DocumentFactsTests`. The exact t0 Gradle test and install
command passed, including 176 emitter tests and 645 CLI tests. The three
javac packages `ObjSealedField`, `OwnStaticTablePassedToReader` and
`OwnTypeLeafValue` checked all 16 of their emitted theorems with
`scripts/lake.sh -C <package> env lean Tv.lean`. These checks use the final
cache code and preamble. Two superseded wider library builds were stopped
in `Tv/Tests.lean` after the focused validation.

A publication diagnostic inserted `achates_tv_source Ir.doc.methods`
and `achates_tv_source Ir.doc.constants` before the first theorem in
copies under `build/C2-T1n/word-production/`. The three packages above
also pass with those roots published. In `TvRecursion` and
`RecursionArray`, single-method recursion fails at
`tv.component.member.unprepared`. The current optional singleton
equation command supplies the fixed-point equation. The
`PreparedComponent` member and dependency tables need separate stages. A second diagnostic
replaced each singleton equation line in those two packages with the
one-member component schedule (member, layout, dependencies, step,
fixed point, member equation, packed step, and method helper order).
Both packages pass that diagnostic. Production needs guarded stages for
actual singleton fixed points, since an IR loop candidate may disappear
or become nonrecursive in the model. The commands and package logs are
in the `PublishedMethods.lean` and `PublishedSingletons.lean` copies
and `build/C2-T1n/class-production/`.

The M12-T5d pin checker reproduced the reported stale
`14-helper-write-dropped.patch`: it refuses at `TvEmitter.java:44`
and reports a changed-lines hash mismatch. Reproduce with
`python3 -I tests/fixtures/review/M12-T5d/tools/patches.py . tests/fixtures/review/M12-T5d`.
The log is `build/C2-T1n/class-production/review-M12-T5d-pins.log`,
lines 6–7 and 16.

The first manual `make t0` reached its 180.2-second wall limit during
the affected smoke step, which was still building packages and had
reported no test failure. The 1-minute load was 8.79 at the tier's end
and the earlier checks all passed. Its log is
`build/C2-T1n/class-production/t0.log`.

The next `make t0` completed all checks. The smoke step passed 20,607
methods and 1,024,412 rows, with zero failures, mismatches, errors, or
timeouts. The tier reported 290.1 judged CPU seconds of 240 and 107.3
wall seconds. This run populated the normal memos and ended over budget. See `build/C2-T1n/class-production/t0-rerun.log`.

The memoized `make t0` passed in 47.4 wall seconds with 124.7 judged CPU
seconds of 240. It started at a 1-minute load of 1.66 and reused all
20,607 smoke results. See `build/C2-T1n/class-production/t0-memoized.log`.

## Production singleton components and method publication

Resumed from `35ba3012c` with `main` already merged. Publish the method
and constant writer roots after activation, read inventories, component
preparation and forward targets. The class root remains staged until its
typing and tag dependencies have a production schedule.

Lean's pinned `PartialFixpoint/Eqns.lean` registers one `EqnInfo` per
actual recursive declaration, including singletons. The compiler can
discard IR loop candidates, so use the same exact global-name and equation
metadata check as the existing optional unfolding command. The new first
command prepares the single member, its one layout row, its dependency and
step rows, and the empty reached-helper orders. The existing equation
command then prepares the fixed point, projection and checked unfolding.
The last command prepares the packed step. All three commands read only
that singleton and its named rows. An existing nonrecursive declaration
or an absent candidate needs no recursive preparation.

### Scalar frame cost on the published method source

The emitted 32-member ring checked at 56,960 heartbeats. The eight-method
cycle with 16 parameters per method checked at the default count, with
a maximum of 138,964 heartbeats. Both used the published method and
constant roots. The cold-equation assertions passed. The production
count of the latter still exceeds the half-default acceptance target.

A copy retaining the emitted preamble and replacing the public declarations
with separate calls to `ReferenceCall.needsHeap` and
`ScalarGraph.buildPreserve` counted 12,392 heartbeats for route discovery,
83 for frame construction and 21 for a separate closed frame proof check.
The profile already divides the raw counter by 1,000. The exact method
lookup is already prepared. `ScalarGraph.buildPreserve` still walks each
reached record and constructs all of its `ScalarMethod` proofs again for
each entry. It is shared work required by the construction rule. Its
measured cost cannot explain the cycle's remaining overrun.

Use the prepared activation ID source as the frame scope. Each method
certificate checks its actual selected record against a scope requiring
both ID membership and the exact first-match lookup. Each call obtains
the target's named selection and the already prepared ID membership.
One ID command builds the certificate for one record or checks its
absence. One part command combines the named certificates for that
source node. The root command applies the interpreter's existing generic
frame induction to the aggregate and a checked member. All proof
declarations are range-free auxiliary lemmas. A public scalar theorem
uses the checked closed frame and can retain the legacy builder for
handwritten inputs without a published method root.

### Scalar result boundary audit

A diagnostic copy of the actual tactic timed its phases independently
under the default count, with the emitted preamble intact and the first
public theorem of the eight-member cycle. The complete declaration used
138,867 heartbeats. Route discovery used 12,393, signature 1,240, total
entry 30,679, body proof 17,424, and the first result-boundary
simplification 65,092. The other result branches used 153 and 143.
The diagnostic is `build/C2-T1n/scalar-production/profile-tactic.py`;
the phase counts are in `tactic-profile.log`.

The success boundary carries the exact method selection, argument-list
equality and nonconstructor fact from the decoder. Those premises justify
the existing simplification of `Sem.Agree`, `Sem.components` and
`Sem.shape`. Auditing `AchatesExec/Sem/Tv.lean` shows that the boundary
needs those method and argument premises, independently of the body and
read-preservation proofs. A narrower simplifier invocation can cite
the named premises directly. Verify the resulting proof before making it
the production rule.

Naming just the three decoder premises improved the original boundary by
only 292 heartbeats. The expensive part was expanding `Sem.shape` into
pairwise and individual reachability obligations over the primitive
argument and result roots. The production proof now discharges the root
list with `shape_scalar_roots`. Its premise checks every root constructor
with `List.all`. The lemma proves all four existing shape clauses from
the absence of reference roots and uses the decoder's exact argument
equation. The pinned Lean reference implementation gives
`List.all_eq_true` in `Init/Data/List/Lemmas.lean` and
`List.pairwise_of_forall_mem_list` in `Init/Data/List/Pairwise.lean`.
The semantic shape, public theorem and comparison are unchanged.

In a diagnostic with the generic shape proof, the first success boundary
used 9,861 heartbeats and the complete declaration used 82,847.
The diagnostic scripts and logs are under `build/C2-T1n/scalar-production`.

### Checkpoint verification

On the emitted eight-method, 16-parameter cycle, the largest declaration
now counts **82,826** heartbeats. All nine public theorems checked, and the
module-level audit found no member's `eq_def`. The unchanged bound and
default count were used. Reproduce by re-emitting
`build/C2-T1n/t1ze/CallLimit8_16/program.ir.json` and its manifest,
building `Types Consts Funs Ir`, generating `MeasuredTv.lean` with
`build/C2-T1n/t1zd/measure-production.py`, and checking it with
`scripts/lake.sh -C <package> env lean MeasuredTv.lean`.
The exact replay is in `scalar-production/production-8x16.log`.

The focused build of `+AchatesProof`, `+AchatesProof.Tv.PreparedReaderTests`,
`+AchatesProof.Tv.PreparedPackedWalkTests`, and
`+AchatesProof.Tv.TotalEntryTests` passed all 274 jobs. The prepared frame
test checks the missing-row refusal, the named certificate and its axioms.
The emitter test checks preparation before publication and sharing across
members of a cycle. Gradle's exact t0 test and install command passed,
including the emitter suite.

Golden regeneration checked 2,193 IR documents, 2,193 manifests and
15,642 Lean modules. The net changes are 24,762 preparation commands
plus blank lines in 1,748 `Tv.lean` files. An ordered comparison preserved
every former nonblank line. `make check-promise` passed. The M12-T5d pin
checker still reports the strict apply failure for
`14-helper-write-dropped.patch` at `TvEmitter.java:44` and the changed
lines hash. See `scalar-production/review-M12-T5d-pins.log`, lines 6 and
16. The reviewer owns that repair.

The final preamble still needs variant, class-type, subclass, value-layout
and decoder tag completions before publishing the class root. The reference
preservation and heap-route readers also still traverse reached graphs.
The amended family, document-size evidence, generated units, full fixture
and impact acceptance, prover regeneration, lane-T gate and review remain.

The final result proof also passed in fresh javac `NarrowParams` (18
theorems), `ExitReturnVoid` (7), `TvRecursion` (12) and `RecursionArray`
(7), and kotlinc `TvKtUnsigned` (17), built with `Types Consts Funs Ir`
and checked with `scripts/lake.sh -C <package> env lean Tv.lean`.

The first `make t0` reached 180.4 wall seconds in the affected smoke
step at a 1-minute load of 7.35. The fixtures, golden check, executable
library and Gradle steps passed. The smoke step was still compiling
packages and had reported no test failure. The foreground
`bin/achates diff --method all --affected --profile smoke` then completed
20,607 of 20,607 methods and 1,024,412 rows with zero failures, mismatches,
errors or timeouts. Logs are `scalar-production/t0.log` and
`scalar-production/smoke-recovery.log`.

The warmed `make t0` passed in 56.7 wall seconds and 191.4 judged CPU
seconds of 240, with all 20,607 smoke results memoized. The pre-commit
hook repeats the tier on the staged tree. See
`scalar-production/t0-warm.log`.

## Production subclass completion design

Resume after `79eb30b40`. The completed ancestry order already names
each first-match superclass before its descendants. Schedule one
ancestor-membership row and one subclass result for each requested target
and actual name. A successful chain obtains its result from the named
membership. An incomplete chain takes the prefix rule in
`AchatesExec/Sem/State.lean`: equality comes before root or missing-record
termination. Keep the complete-chain and prefix outcomes distinct.

The existing checked cycle source gives two cases for prefix preparation.
When the target belongs to the cycle, start with equality at the target
and walk the recorded predecessor order. For a target outside the cycle,
check exclusion in each part of the existing bad-name source and use the
named closure. All other prefixes follow the prepared ancestry order.
Read the named class count while the writer root is staged. The staged
subclass reader will use exact facts already published for its pair, and
the class-root reader will require them when that root is published.

The checker self-test started from the method-publication checkpoint built
the 383 library jobs, then exited 1 on its first honest package. Replaying
`build/tv-check-self-test-3441036140577899/class-value/Tv.lean` exposed
`tv.source.unprepared` at the first class-null assignment. The strict
expression reader selected the prepared route because methods were published,
then asked for a published class source. Use the exact staged writer source
and its named first-match selection for this record-local evaluator. The
class source still requires its own checked selection. The existing
constant-expression test keeps its missing-fact checks and now obtains
its positive certificate from a staged class source.

### Subclass and class-null verification

The class-source tests pass with the exact subclass result available
before class publication. The existing subclass tests still cover
complete chains, absent targets, known and unknown prefixes, and cycles.
The focused ancestry build completed 103 jobs. The final
`+AchatesProof` and `+AchatesProof.Tv.PreparedConstantExprTests` build
completed 271 jobs. The checker self-test's honest class-value package
builds with the repaired reader. Running the same validation entry point
directly through `scripts/lake.sh env lean --run AchatesProof/TvCheck/Main.lean`
on that package returns one accepted and one validated method, with zero
uncovered. The full wrapper self-test still needs the completed schedule.

The new preamble adds 16,871 subclass and membership commands and
their blank delimiters in 510 `Tv.lean` goldens. The ordered comparison
preserves every existing nonblank line, and every other golden is byte
equal. `make check-promise` and the M3-T18 shallow patch judge pass.

The remaining variant schedule can use the validated tree edges.
IR-spec 10f V1–V6 gives each marked node an acyclic path to its root,
with existing permitted children, while V-CLS-1 fixes one record per
name. The kernel-side reader still checks actual first-match records
and the exact ordered child list. Compare the permit list spelling in
`IrLeanWriter.RecordWriter.classRecord` before preparing its bounded
parts. `ClassTrees.variants` supplies Java's order for the validated
tree, while proofs need to consume the writer spelling and checked
child completions.

The affected smoke command on this checkpoint used 328 units. It passed
all 10,853 methods and 548,204 rows with zero failures, mismatches, errors
or timeouts. See `subclass-production/smoke.log`. The M12-T5d pin checker
still fails strictly at the same apply and changed-lines checks. Its
latest log is `subclass-production/review-M12-T5d-pins.log`, lines 6–7
and 16.

Six fresh javac packages checked all 46 emitted theorems: `ObjSealedParam`,
`ObjSealedField`, `ObjInstanceofSealed`, `ObjSealedResult`,
`OwnTypeLeafValue` and `OwnStaticTablePassedToReader`. The trusted checker
also validated `ObjInstanceofSealed` directly on its current emitted
package. See `subclass-production/replay-final.log` and
`subclass-production/sealed-check-validate.log`.

The manual `make t0` passed in 54.5 wall seconds and 174.6 judged CPU
seconds of 240. The normal commit hook reruns it on the staged tree.
See `subclass-production/t0.log`.

## Production variant completion design

Resume after `ca5c89c79`, with `main` through C2-T1ze already merged.
IR-spec 10f V2–V6 gives each permitted child a first-match class
record and a superclass edge to its sealed parent. Reversing the
existing ancestry order therefore schedules a child before its parent.
The commands still check the actual records and the exact ordered permit
list. In `IrLeanWriter.RecordWriter.classRecord`, the permitted names
are a literal inside the selected record's `sealed` field. V2 has no
256-name ceiling. The schedule uses a cursor over that field, with an
exact completion certificate for every suffix. Lean 4.34.1's
`Init/Data/List/Notation.lean:19–42` documents the cons expansion and
the let-bound tails in longer literals. The cursor takes one head and
leaves the tail for the next command.

The initial command takes the checked first-match record. Each visit
reads one list cell and checks its name. The end checks the empty cell.
Each reverse step takes the already named result for the child and the
already named completion for the tail. The existing variant result
command consumes the checked completion for the selected field and the
named class count. These commands add only named data and range-free
auxiliary lemmas. They use the writer's existing representation and do
not publish the class root before its other readers are ready.

Variant membership is prepared over the named result sources of the
permitted subtrees. The two term forms name the completed result for
a class or for a permit-list suffix. A membership command for a suffix
uses the current child's and next suffix's named results. Once these
are available, each eligibility step consumes its predecessor's
checked ancestry result and the named membership for one guarded sealed
ancestor. A non-final record needs only its kind. A singleton complete
chain needs only its checked chain. The singleton shortcut preserves the
byte comparison when a plain final class is replaced by a plain leaf
class under identical checker decisions.

The boundary diagnostic used one inline permit literal of 257 names,
just past the bounded source leaf. This structural test repeats one
name to exercise the literal form with only two class records. The
valid nested production test uses distinct names and tests reversed
permit order, a premature end and exact named eligibility. The
diagnostic checked 521 commands under the default count, of which the
largest was 131 heartbeats. Reproduce with the following script from
the worktree. Its output stays under `build/`.

```sh
python3 - <<'PY'
from pathlib import Path
n = 257
file = Path("build/C2-T1n/variant-production/PermitBoundary.lean")
file.parent.mkdir(parents=True, exist_ok=True)
lines = [
    "import AchatesProof.Tv.PreparedVariants", "open Lean Elab Command",
    'elab "measure " c:command : command => do',
    "  let (_, hb) ← withHeartbeats <| elabCommand c",
    '  logInfo m!"BOUND {hb/1000}"',
    "def doc : Sem.Ir.Doc := {classes := [",
    '  {name := "Root", kind := "abstract", «sealed» := some ['
    + ", ".join(['"Child"'] * n) + "]},",
    '  {name := "Child", kind := "final", super := "Root"}]}',
    "measure achates_tv_writer_source doc.classes",
    'measure achates_tv_select doc.classes "Root"',
    'measure achates_tv_select doc.classes "Child"',
    'measure achates_tv_variants doc "Child"',
    'measure achates_tv_permits_begin doc "Root"',
]
lines.extend(f'measure achates_tv_permits_visit doc "Root" {i} "Child"' for i in range(n))
lines.append(f'measure achates_tv_permits_end doc "Root" {n}')
lines.extend(f'measure achates_tv_permits_finish doc "Root" {i} "Child"' for i in reversed(range(n)))
lines.append('measure achates_tv_variants doc "Root"')
file.write_text("\n".join(lines) + "\n")
PY
bash scripts/lake.sh -C lean env lean "$PWD/build/C2-T1n/variant-production/PermitBoundary.lean"
```

### Variant verification and class-typing handoff

The focused build of `+AchatesProof`, `+AchatesProof.Tv.PreparedTreeTests`
and `+AchatesProof.Tv.PreparedPositiveTypeTests` completed 272 jobs.
`./gradlew -q :frontend:emit:test :frontend:cli:installDist` passed.
The 29 emitter tests include the nested permit schedule. The exact
`NodesOfM4Test` module-byte comparison passes again with the singleton
eligibility shortcut.

`ACHATES_NO_REBUILD=1 bin/achates fixtures golden --update` checked
2,193 IR documents, 2,193 manifests and 15,642 modules. The diff adds
2,972 preparation commands and their blank delimiters in 535
`Tv.lean` goldens. It removes no lines. The bounded permit probe log has
4,432 bytes and SHA-256
`c41d385f42681f0cbf3525c453b69eaaf8e39fd0a91d3b1aa42f457fbd27c41f`.
`make check-promise` and the M3-T18 shallow patch judge passed. The latter
parsed 116 patches and caught all 44 plants. The M12-T5d pin checker still
reports the strict apply failure of `14-helper-write-dropped.patch` at
`TvEmitter.java:44` and the changed-lines hash failure. The failing lines
are 6–7 and 16 of `build/C2-T1n/variant-production/review-M12-T5d-pins.log`.

The next class-typing schedule can use the same exact variant sources
for per-node typing folds. For a sealed class, the false mode consumes
the root's owned variant list. The true mode also consumes its own
value variant list. Each nonsealed class consumes its own field
dependencies in the requested mode. A cycle using a true-mode sealed
edge to a value variant needs a checked necessary-edge witness for
that edge, as well as the existing owned-variant witness. Prepare the
root's filtered node-field check on the writer parts before sealed
typing. Then schedule the layout and decoder predicates and publish
the class root. The reached-reference proof audit and final acceptance
remain.

Six fresh javac packages checked all 46 emitted theorems.
`ObjSealedParam`, `ObjSealedField`, `ObjInstanceofSealed`,
`ObjSealedResult`, `OwnTypeLeafValue` and `OwnStaticTablePassedToReader`
were emitted from the fixture IR and manifest, built with
`scripts/lake.sh -C <package> build Types Consts Funs Ir`, and checked
with `scripts/lake.sh -C <package> env lean Tv.lean`. The summary is
`build/C2-T1n/variant-production/replay.log`.

The prescribed block-census reader checked the existing goldens and
proof-regression models with
`python3 -I docs/notes/c2-t1ze/census-blocks.py tests/fixtures/expected lean/ProofRegression/Models`.
All 387 blocks in 189 files are within the validation bound and carried
limits. The maximum score is 0.371. The maximum individual function
width is 10, and the maximum sum of method parameters is 9. The
seven-library and six-unit maxima remain the recorded 0.422 and 0.965.
See `build/C2-T1n/variant-production/census.log` and
`docs/notes/c2-t1ze.md`, section 5.

The first `make t0` reached its 180-second limit in the Gradle step.
It reported no failing test. The elapsed time was 180.3 seconds, with
434.1 CPU seconds, load factor 1.00 and host load 2.45. See
`build/C2-T1n/variant-production/t0.log`. The recovery uses the exact
Gradle test and install command from `scripts/gate.sh`.

The foreground Gradle recovery passed. The next `make t0`
completed every step and checked 10,931 smoke methods in 353 units,
with 551,606 rows and zero failures, mismatches, errors or timeouts.
It exceeded the tier CPU share at 281.1 judged seconds of 240,
with wall time 125.3 seconds and load factor 1.04. This run populated
the smoke memo. See `build/C2-T1n/variant-production/t0-warm.log`.

The memoized `make t0` passes in 49.3 wall seconds and 137.3
judged CPU seconds of 240. All 10,931 smoke methods passed again.
See `build/C2-T1n/variant-production/t0-final.log`.

## Production class typing and layout design

The two typing modes are separate vertices. Sem/Words.lean's
`classTypeAt` uses the same mode for a reference field, owned mode for
every variant of the tree root, and value mode for this node's variants
in value mode only. IR §10f V2–V6 supplies the permit order and tree
edges. The emitter orders the vertices by these dependencies. The
commands check each completed step against the selected class and its
named dependencies. When no vertex remains ready, each remaining
vertex has a necessary edge to another remaining vertex. Bounded
source nodes hold the two residual name sets. One field or one
variant membership proves each witness. The mode-indexed closure
then gives a zero-step negative result for each residual vertex.
Lean checks the value-mode edge from the final conjunct of
`class_type_tree` and the owned-mode edge from its middle conjunct.

A sealed typing fold follows the permit schedule. Its leaf reads one
variant's completed typing result. Each suffix reads the child's
fold and the next suffix's fold. The node consumes its completed
root or own list. A tree field command checks one writer part's node
filter and the corresponding filtered part's field predicate, using
the named child results at a join. Layout checks follow typing and
field-target checks, then fold inherited fields in superclass order.
The prepared class reader is activated at the start of this schedule
so preparation itself uses the same exact facts as the theorems.

## Reached heap route and reference frame design

`Sem.activation` includes syntactic call targets of a method and its
outlines, including absent method records for modeled JDK targets.
Reuse the checked activation source for both routing decisions.
One record command reads the selected method's own signature and IR
body, or the two existing JDK registries after an exact absent lookup.
One part command combines the local flags or the named child flags.
A theorem reads the flag of its activation root. The flags select proof
builders; the resulting proof still has to check against the actual
`Sem.tv` goal. No heap relation or preservation premise is supplied by a
flag. The reference walk's no-effects case consumes the same checked
scalar preservation certificate as the scalar walk. A command that
prepares a scalar row, part or frame checks the reached effect flag
before issuing any obligations for an effectful scope.

### Scalar entry at the call-cycle face

The eight-method, sixteen-parameter cycle with thirty statements per
method built and checked all nine public proofs. Its first theorem used
101,857 heartbeats and every following theorem used fewer than 70,000.
The read-only counter gives J 64, N 1,744, Q 9,800, P 6,976 and A 2,048.
N has the largest share and is fixed at 2,048. The prior focused
profile shows that scalar entry totality can charge more than 30,000
heartbeats to the first theorem. Move that closed obligation into a
command for its selected method before the first public theorem.
`TotalEntry.build` checks only the method's ordinary parameter spine
and its actual model's library decoders. The public theorem consumes
the named certificate of the exact `Sem.Tv.EntryTotal` type. The two
body walks and public result obligations retain their existing checks.

The repeated face check under the production schedule reached 66,139
heartbeats at the caller and 64,964 at the first cycle member. The
largest scalar-entry command used 46,560. All nine proofs checked and
the cold-equation assertion passed. The source generator was
`docs/notes/c2-t1ze/gen_cycle.py Cycle_8_16_stmts_30 8 16 stmts 30 <source>`.
The probe ran `javac -g`, `achates extract` with the nine printed entries,
`achates check`, `achates lean`, and the existing
`docs/notes/c2-t1ze/measure-production.py` wrapper over the emitted
package. Lean 4.34.1's `Lean/Meta/Tactic/AuxLemma.lean:43–65`
creates an ordinary theorem through `addDecl` for safe inputs.
`DocumentFacts.proof` uses that range-free declaration form for the
closed `EntryTotal` certificate.

The class-source replay checked 46 theorems across `ObjSealedParam`,
`ObjSealedField`, `ObjInstanceofSealed`, `ObjSealedResult`,
`OwnTypeLeafValue` and `OwnStaticTablePassedToReader` before the
route and scalar-entry changes. The focused final-source library build
completed 275 jobs, including `PreparedTreeTypeTests` and
`PreparedPackedWalkTests`. The value-mode sealed-edge unit test checks
a negative closure whose witness takes a value-mode child. The
M12-T5d pin recheck still fails at lines 6 and 16 of
`build/C2-T1n/class-typing/review-M12-T5d-pins.log` with the same strict
patch and changed-lines hash failures.

The raw before-entry face trace is 17,846 bytes, SHA-256
`7467ad8f62f99981fa27dc81f913c21be70ad7dcd70120b882e7ee2ce9f35b58`.
The repeated face summary is 107 bytes, SHA-256
`f29220c834ecd9a0e17cdb61276f9441f497d54d095cd2e31b5aaf5ee160d3f5`.
Both are under `build/C2-T1n/class-typing/`.

The final-source replay of the six focused fixture packages checked all
46 theorems. The focused emitter and nullable-emission tests passed.
Golden regeneration checked 2,193 documents, 2,193 manifests and 15,642
modules. Relative to main, only 1,748 `Tv.lean` goldens differ. Their
1,102,316 inserted lines are preparation commands and their blank
delimiters. The theorem, import, option and coverage lines compare
byte for byte. The promise hash check passed.

The first `make t0` stopped in Gradle at its 180-second wall limit
without a failing test. The 180.4-second run recorded 555.7 judged CPU
seconds and 3.74 host load while the heartbeat replay was active.
The prescribed foreground Gradle command from `scripts/gate.sh` then
passed. See `build/C2-T1n/class-typing/t0.log` and `gradle-warm.log`.

### Production family results

The largest declaration in each covered case follows. The measured
commands use the default heartbeat budget and the sizes in
decision C2-T1ze. Each row checked the full emitted theorem set and
checked that Lean left every block member's `eq_def` unrealized.

| Shape | Largest heartbeats |
|---|---:|
| Ring, 10 members | 14,887 |
| Ring, 20 members | 23,652 |
| Ring, 30 members | 32,634 |
| Ring, 32 members | 34,433 |
| 12 methods, 5 parameters, 25 statements | 55,981 |
| 16 methods, 8 parameters, chain of 38 | 68,678 |
| 8 methods, 16 parameters, 30 statements | 66,139 |
| `ncycle`, 48 additions | 58,134 |
| `qloop`, 384 assignments | 50,906 |
| Copy loop, 621 assignments | 55,742 |
| `aloop`, 84 | 66,057 |
| `mix`, 119 | 50,780 |
| `rw`, 45 locals and two branches | 74,390 |
| `rwn`, 45 locals and two branches | 70,046 |
| `r`, 45 locals and two branches | 58,065 |
| `rw`, 29 locals and four branches | 55,709 |
| `rwn`, 29 locals and five branches | 58,737 |
| `r`, 29 locals and six branches | 54,969 |

The one-past cycle cases, both call-width cases and the one-past
loop cases emitted their models and kept the `ACCEPTED` verdict.
Each block member had `call.component` and each caller was uncovered
through the existing caller rule. The first probe runner expected
the caller's own kind list also to contain `call.component`. Its
assertion reported those rows as failures. The corrected diagnostic
checks the same emitted packages for the block members' kinds and
the complete set of uncovered methods. Every one-past replay passed.

The probe logs are under `build/C2-T1n/class-typing/`. The cycle sources
come from `docs/notes/c2-t1ze/gen_cycle.py` and
`tests/fixtures/review/C2-T1w/tools/gen_end.py`. The loops and rings
reuse the same C2-T1ze inputs recorded in the preceding sections.
Each package is emitted from the IR and its checked manifest with
`bin/achates lean --manifest=<manifest> --out=<package> <IR>`.
Then `scripts/lake.sh -C <package> build Types Consts Funs Ir`,
`python3 docs/notes/c2-t1ze/measure-production.py <parent>` and
`scripts/lake.sh -C <package> env lean MeasuredTv.lean` check the
production schedule. The `aloop` package at the checker's rejected
boundary is also sent through the validation checker.

The warmed Gradle tier reached smoke and stopped at the 180-second
wall limit, at host load 6.16. The smoke process was building packages.
Running its exact command `bin/achates diff --method all --affected
--profile smoke` in the foreground checked 20,607 methods and
1,024,412 rows with zero failures, mismatches, errors, or timeouts.
See `t0-rerun.log` and `smoke-recovery.log`.

### Exception reader exposed by the document-size replay

The 68-method fixture completes. The 200-method document finds ten
related proof failures at throws and their callers, with
`tv.class.index.unprepared`. In `Sem/State.lean`, `exnOf` introduces
the full class count before it selects a predefined exception or follows
one recorded superclass. Both scalar and reference walks ask
`ClassFacts` for that equation. Stage the equation for each reached
throw and its superclass chain. IR §10 V-THROW-1 guarantees that the
chain of a valid throw reaches a predefined exception. The command
checks a predefined case by reducing one step on the empty document,
or consumes one first-match record and one named parent completion.
It links the result to the actual count through the existing named
fuel bound. This uses the existing writer representation.

The exception command and its unit test check a predefined root and
two recorded child steps. The unit test also checks refusal before
the parent completion is available. The focused build completed 277
jobs. Fresh javac packages for `ThrowAppExn`, `ThrowChecked`,
`ThrowConditional` and `ThrowNameGrammar` checked all 22 public
theorems. The repeat golden pass changes 55 `Tv.lean` files for
exception preparation. The branch delta against main still consists
only of added preparation lines in 1,748 `Tv.lean` files.

The warmed `t0` completed all of its steps, with all 20,607 smoke
results memoized. It exceeded the CPU share during concurrent probe
work, with wall time 89.7 seconds and 356.4 judged CPU seconds of 240.
See `build/C2-T1n/class-typing/t0-warm.log`. The standalone Ring10
checker run validated all ten accepted methods.

The rejected-boundary `aloop` manifest contains `FIXPOINT_BLOCK`
and the package contains no Tv record. Its checker exits zero with
zero accepted, validated and uncovered methods. The 200-method
pre-fix diagnostic log is 441,750 bytes, SHA-256
`4323ab1cbb93662d69839a51fa4564d807da97cb7d339be5abaa34005e5816c7`.
It records the ten failing proofs and their deciding reason.

After exception staging, the exact Gradle command passed. The first
full `t0` executed every step successfully, with 20,607 smoke passes
and zero mismatches. It exceeded the CPU share at 606.5 judged CPU
seconds, with wall time 175.6 seconds. The repeat reused all 20,607
smoke results and exceeded the CPU share at 271.4 judged CPU seconds,
with wall time 74.3 seconds. Logs are `t0-final.log` and `t0-quiet.log`.

The memoized `make t0` passed in 58.0 wall seconds with 192.9 judged
CPU seconds of 240. It checked all 20,607 smoke results with zero
failures or mismatches. The record is
`build/C2-T1n/class-typing/t0-commit-check.log`.

### Scalar entry certificate and checker binding test

The checker's binding test builds an alternative model of the same
function type and asks the checker to refuse that binding. The
prepared entry lookup originally identified the specific model
constant. That made the binding plant stop during elaboration with
`tv.scalar.entry.unprepared`, before the checker could exercise its
comparison. The failure is at line 5 of
`build/C2-T1n/class-typing/binding-repro.log`.

`TotalEntry.atIndex` reads the type and normal library function
instance at each argument and establishes that the decoders can
supply arguments. It has no premise about the model's implementation.
Prepare its closed proof for every function of the selected model's
type. Instantiate that proof with the theorem's actual model, and
check the precise type including the function instance and words.
The method's body proof and the validation check keep their exact
model binding.

The focused Lean build including `TotalEntryTests` passed all 275 jobs.
The new test applies a certificate prepared with an identity model
to a constant model of the same function type. Rebuilding the
binding plant's `Tv` now succeeds, so the checker can test its binding.
The exception-stage generation command completed the same 8,639
methods and 1,734,978 rows across six units, with zero failures. Its
emitted package sources require no further regeneration because this
repair changes only the Lean reader. Fixture validation was stopped
on the earlier snapshot after the binding regression was confirmed.
The validation row and full self-test will run on the repaired library.

`make t0` passed for the generic-entry repair in 13.6 wall seconds and
31.0 judged CPU seconds of 240. See
`build/C2-T1n/class-typing/generic-entry-t0.log`.

The checker's `implemented-by` plant also has to elaborate in order
to reach its strict `ir.term` refusal. Replaying its exact record
update stopped at `tv.source.document`. Lean 4.34.1 elaborates that
update as a head let followed by `Doc.mk`, with the two unchanged
fields projected from the original writer constructor.
`build/C2-T1n/class-typing/binding-implemented-repro/inspect.log`
records the term.

Read the head lets using the existing fixed cap. For an inherited
field, take that field from one named parent constructor. The
parent's list still goes through the ordinary bounded leaf or join
check. This permits the plant to reach the checker while the
production writer keeps its existing form. A scalar-only schedule
also has no value-layout reader. Avoid emitting its unused layout
rows, which otherwise try to classify the plant's newly added,
unreached class.

The record-update plant now builds `Tv`, and the focused Lean source
tests and emitter tests pass. The repeat golden pass changes 605
`Tv.lean` files. Relative to main, 1,748 `Tv.lean` files have
1,102,302 added preparation lines and no deleted lines. A fresh emit
of all six generated inputs compares equal for `Types.lean`,
`Consts.lean`, `Funs.lean`, `Ir.lean` and `Tv.lean`.

The first `t0` stopped in Gradle at 180.4 seconds with no reported
failing test. The exact Gradle recovery passed. The next `t0` ran
every step successfully and covered 13,352 smoke methods in 619
units, with zero failures and zero mismatches across 674,591 rows.
It used 385.3 judged CPU seconds and 141.9 wall seconds while the
470-method probe remained active. See `update-source-t0-warm.log`.

The memoized `make t0` passed with 30.4 wall seconds and 80.5 judged
CPU seconds of 240. All 13,352 smoke results were memoized and clean.
See `update-source-t0-final.log`.

## Scalar argument elimination on large documents

The post-exception build of the 270-method document checked 252
theorems. One scalar caller, `rv.Plant.useMask.tv`, took 30,448,
32,422 and 35,240 heartbeats on the 200-, 230- and 270-method
documents. Its model, argument type and reached callee are the same.
This trend prompted a separate diagnostic retaining the production
preparation for just the caller and its marker callee, with the
original document and writer parts.

On 200 and 470 methods the diagnostic took 21,704 and 33,039
heartbeats inside the tactic. The scalar walk itself took about
3,011 on both. Opening the scalar input existential with
`MVarId.cases` alone took 12,599 and 23,941. Lean 4.34.1's
`Lean/Meta/Tactic/Cases.lean` delegates to `MVarId.induction` even
with independent indices. `Lean/Meta/Tactic/Induction.lean`
reverts and reintroduces the major variable and builds the recursor
motive. The decoder has an independent result proposition, so
`Init/Core.lean`'s `Exists.elim` can use that proposition directly.
The diagnostic with this elimination and the two conjunction
projections checked at 9,094 and 9,096 heartbeats.

The product uses the direct elimination for existential decoder
witnesses and projects the named conjunction facts in the shared
entry reader. The scalar decoder transports its application
hypothesis through the existing selected-application lemma and
rewrites the successful result by the selected method. The
reference void boundary likewise takes the checked entry selection.
The kept-cell reader uses the named method selection at its two call
sites. These readers need the current method or its reached callee
and never match a proof by conversion against an expanded document.
The statements, writer and command schedule are the same.

The diagnostic scripts and logs are under
`build/C2-T1n/class-typing/`. Generate `UseMaskCases.lean` and
`UseMaskExists.lean` with `use-mask-probe-cases.py` and
`use-mask-probe-exists.py`, giving the 200- and 470-method package
paths. Check the resulting files with `scripts/lake.sh -C <package>
env lean <file>`. The wrapper logs are `use-mask-cases-method*.log`
and `use-mask-exists-method*.log`.

The production tactic on the same paired preparations measured
9,229,763 and 9,229,633 raw heartbeats, about 9,230 each. See
`use-mask-production-method200.log` and `use-mask-production-method470.log`.
The focused library build `bash scripts/lake.sh build
+AchatesProof.Tv.Tactic` completed all 264 jobs.

The earlier whole 470-method package checked all 452 theorems on
the pre-elimination library. It counted 19,345 preparation commands
with a maximum of 28,336 for selection within a writer part. The
old maximum theorem was `rv.Plant.useMask.tv` at 48,106. The log
`documents/method470/measure.log` is 962,678 bytes, SHA-256
`65ad4ee3d885b66a53d0432fb59cf08859199d8a7e0532cb148517f8ff90d590`.
The post-exception 200-method repeat checked all 182 theorems
before the elimination change. Its preparation maximum was 20,369.

On `1dacb1784`, all 34 family cases passed, including 18 covered
shapes, 168 theorems and the checks against realizing `eq_def`.
The largest count was 74,393 at the 45-local `rw` face.
`family-projections.log` is 2,852 bytes, SHA-256
`b073e934d11bd9434778a1fedbf0bf885749f3e80cac6acbe3ff03c0a2699c2b`.
`bash scripts/tv-check.sh --self-test` passed all 22 plants and
22 honest forms, along with the wrapper's honest, binding and
kernel checks. See `tv-self-test-projections.log`.
The official generated validation still needs the corrected proof
library. The earlier direct build of ECJ c0000 entered `Tv.lean`
and remained in that stage when stopped by its saved process
group after the document-growth diagnosis.

### Validation after direct elimination

The final family replay on `b25f1f0c0` checked 34 inputs, 18
covered shapes and 168 theorems. No block member's lazy `eq_def`
was realized. The largest declaration was the 45-local `rw` face
at 74,248 heartbeats. All one-past coverage rows agreed. The log
`family-direct-elim.log` is 2,852 bytes, SHA-256
`22c9e06f6506ad1d4181fc7ba1a41f226f30c61bdcba97ad005cd5d6f6aa2f4c`.
The separate `aloop` check at 137 verified a `FIXPOINT_BLOCK`
rejection on the block method and no `Tv` record. The package's
`bash scripts/tv-check.sh` exited 0. The caller remained rejected
through the existing external-target check. See `aloop-rejected.log`.

The 236-method, 79-class value document and the 269-method,
112-class candidate document built with the new entry reader.

| Document | Preparation commands | Max preparation | Theorems checked | Max theorem |
|---|---:|---:|---:|---:|
| `value6` | 25,241 | 30,698 | 218 | 29,506 |
| `one9` | 43,389 | 35,687 | 251 | 29,501 |

Both maxima for theorems are `rv.Plant.mkUBox.tv`. The peak
preparation command checks a single bounded writer part. These are
the same source inputs as the O4 baseline. The replay command is
`python3 -I build/C2-T1n/class-typing/document-probes.py value6 one9`.
The logs are `documents/value6/measure.log` (1,232,044 bytes,
SHA-256 `90d2a5046764d8d967aba9884048ea33abfc628ba4e4d5087efee752b10faf0f`)
and `documents/one9/measure.log` (2,118,697 bytes, SHA-256
`74423fd3a5ecfcbd7b7dfa761e64028626fd5a719b3666b1415204428fdaddc6`).
The 230-method package also passed its post-exception replay before
the elimination change, with 212 theorems. Its largest preparation
was 22,331 heartbeats. See `documents-current.log`.

The final `fixture68` replay checked all 44 theorems and 6,024
preparation commands. The largest preparation used 47,623 heartbeats
in `achates_tv_helper`. The largest theorem used 107,006 in
`spec.KtDataClassKt.span.tv` under the ordinary default. See
`document-direct-elim-68.log`.

The 13-package focused replay checked 80 theorems for sealed
parameters, fields, tests and results, immutable values, static
reads, throws, array copy and constructors. The final
`bash scripts/tv-check.sh --self-test` exited 0 with 22 honest forms
and 22 plants, all replay checks and the wrapper checks.
See `direct-elim-fixtures.log` and `tv-self-test-direct-elim.log`.
`make check-promise` passed. Compared with main, 1,748 goldens
changed, all `Tv.lean` files. The diff adds 1,102,302 lines and
deletes none.

The first `make t0` reached its wall-clock limit in the Gradle
step with no reported test failure. The tier's exact Gradle test
and install command completed. The next `make t0` passed with
23.4 wall seconds and 92.1 judged CPU seconds of 240. The normal
commit hook then passed with 22.2 wall seconds and 87.4 judged CPU
seconds. See `direct-elim-t0.log`, `direct-elim-gradle-warm.log`,
`direct-elim-t0-warm.log` and `direct-elim-commit.log`.

The generated `tv` row on this library replayed 19,220 declarations
of 272 modules, then entered the six-package build. The fixture
enumeration found all 2,193 input packages. The fixture worker is
checking groups with the standard `tv-build.sh --fixtures` selector,
before a run over the full fixture set. Completed standard group
runs can populate the same per-package memos.

### Reviewer-owned findings

`bash tests/fixtures/review/M12-T4/run.sh .` exits 1. Its golden
reader still admits only the old module header, records, helper lines
and theorems. It reports the preparation lines as an unexpected
extension, including in the plant harness's control. Canonical IR
comparison passed all 14 packages. See lines 4–22 of
`impact-final/M12-T4-shallow.log`.

`bash tests/fixtures/review/M12-T5d/run.sh .` exits 1 on the
existing stale `14-helper-write-dropped.patch` and its changed-lines
hash. Line 7 of `impact-M12-T5d-current.log` reports the strict
apply failure at `TvEmitter.java:44`. Lines 17–18 report the hash
and patch checker failure. Its package checks ran to completion.

### Proof-regression document qualification

`bash tests/fixtures/review/M8-T7-r9/run.sh .` stopped in its
`proof-models.sh --check` step. The scratch model's
`build/m8-t7-r9-witness.nI4XKf/models.log` first differs at
`achates_tv_writer_source`. The witness expands every `_root_.Ir.`
prefix while `scripts/proof-models.sh` relocates `Ir.doc`
references followed by a string. Source projections, sibling
definitions and document arguments followed by a model name or a
parenthesis therefore need a representation compatible with the
existing rewrite.

The preparation terms can carry the model's document followed by a
string selector. The reader resolves the constructor field of the
document or the named sibling in that document constant's namespace.
This selects the same Lean expression as the original fully qualified
name, with no source traversal or extra declaration. It works with the
existing writer's parts and metadata definitions. The public theorem
and helper lines already satisfy the rewrite and keep their spelling.

`achates_tv_ir%` reads a named `Sem.Ir.Doc` constant and a literal
selector. For source fields it applies the existing projection.
For metadata, parts and records it reads exactly one constant
from the document's namespace. The renamed-document module test
prepares a named sibling and its parent document, then consumes
the ordinary exact method lookup. The focused Lean build completed
265 jobs and the emitter test suite passed all 178 tests.

The ordinary `AlgoGcdIter` package built through `Tv`. Its new
document references produce identical output under the two existing
relocation patterns. The full golden update wrote 1,748 `Tv.lean`
files. An ordered-line comparison with main retained every old
line and counted 560,118 new preparation commands. Applying the
proof-model rewrite and the witness's prefix rewrite to each
current golden gives identical bytes.

The previous generated build, partial assembler replay and impact
driver were stopped before updating the shared library and CLI.
The assembler run had finished 47 packages, all passing, with
131 accepted and 131 theorem results. It had yet to reach its
library-digest and memo-writing step. The previous impact replay
finished 28 shallow cases with 25 passes and the three reported
failures. The full current-source validation now uses the new
qualification. The saved generator seed and count are unchanged.
`bash scripts/gen-step.sh --count 50 --seed 20261116` again passed
all 8,639 methods and 1,734,978 rows in six units with no mismatches,
errors or timeouts. All six saved validation sources contain the
new qualification. See `gen-step-relocation.log`.

The first `make t0` reached its wall-clock limit waiting for Gradle.
The tier's exact Gradle test and install command then exited 0.
Its exact smoke route passed 20,607 methods and 1,024,412 rows with
no failures or mismatches. See `relocation-t0.log`,
`relocation-gradle-warm.log` and `relocation-smoke.log`.

The reviewer command `bash tests/fixtures/review/M8-T7-r9/run.sh .`
now exits 0. The relocated package matches the existing
`proof-models.sh --check` regeneration and the witness preserves
both missing-witness refusals. See
`impact-M8-T7-r9-relocation.log`. The requested `--deep .` form
exits 1 at line 5 because this set accepts the root as its first
argument and passes `--deep` to `cd`. This runner issue belongs
to the reviewer. See `impact-M8-T7-r9-deep.log`.

The warmed tier completed the affected fixture rebuild and reached
its wall limit in smoke on a busy host. See `relocation-t0-final.log`.
The next exact smoke replay used the resulting fixture build
and checked all 20,607 methods from their passing memos. See
`relocation-smoke-after-fixtures.log`.

The final qualified library also passed `bash scripts/tv-check.sh
--self-test` with all 22 plants, all 22 honest forms and the replay
and wrapper checks. The memoized tier run completed every step
but exceeded the CPU share while the other validation jobs were
active. See `relocation-t0-memo.log`. The generated worker was
paused for the quiet tier and resumed afterward.

The isolated `make t0` passed in 47.9 wall seconds with
133.8 judged CPU seconds of 240. The normal hook took 48.1 wall
seconds and 114.8 judged CPU seconds. Both read passing memos for
all 20,607 smoke methods. The patch job was also suspended for the
isolated runs and resumed with the generated worker. See
`relocation-t0-isolated.log` and `relocation-isolated-commit.log`
for commit `78208df8f`.

The 34-case replay on `78208df8f` has identical summary bytes
to the direct-elimination replay. All 168 theorems checked and
the maximum remained 74,248. The standard checker validated all
30 ring theorems and passed the separate rejected `aloop` package.
See `family-relocation.log` and `boundary-checker-relocation.log`.
`bash tests/fixtures/review/M12-T5b/run.sh --deep .` exited 0
with zero failures on the checked-in set.

### The patch control awaits the prover's regeneration

`bin/achates mutate --targets all --jobs 1 --check-patches
--with-waiting --keep` ran on the frozen direct-elimination
snapshot. It printed all 116 Java patch results, including the
six pinned Java outcomes. The unmutated proof-regression control
then failed before the 19 Lean patches could run. The runner
exited 2. The M3-T18 judge exited 1. See
`check-patches.out`, `check-patches.err` and
`check-patches-judge.log`.

Rebuilding only the two failed modules in the kept control
reproduced `tv.fixed_point.equation.unprepared` for
`RecursionGcd` and `AlgoBinSearch`, including their loops.
See `mutation-proof-control-repro.log`. Their checked-in products
predate the prepared equations required by C2-T1zd.
The existing `scripts/proof-models.sh --update` regenerated both
models into a scratch copy of `78208df8f`. Both `Tv` modules
built there. See `relocated-proof-controls-final.log`. This
diagnostic leaves the tracked products for item 4's prover session.
The full patch command still requires the regenerated control.

A full scratch `ProofRegression` build also exposed stale loop
products in the other models. Regenerating the nine copied models
from their `SOURCE` inputs with the same script made the scratch
`ProofRegression` build pass all 332 jobs. See
`relocated-control-suite.log`. Item 4 still owns the tracked
regeneration and the full `make proofs` run.

The deep M12-T5d run on the qualified source repeats the stale
review patch at lines 7 and 17–18 of
`impact-deep-relocation/M12-T5d-deep.log`. At lines 206–207 its
recursive-helper reader reports an extra command prefix. The
two actual helper lines match the expected pairs. Its separate
count matches `^achates_tv_helper`, which also admits the new
helper preparation commands. This set remains with the reviewer.

The complete deep run reported three failures. The stale patch
also fails in the mutant emitter step at lines 234–236. The
200-method, static-read and 43-class probes in steps 8–10 passed.
Step 12 checked the 35-class documents and the 68-class candidate
document. The prefix-name controls and plants also behaved as
expected. The larger independent method and class probes remain
recorded above.

### Current-source fixture groups

Each group used `bash scripts/tv-build.sh --fixtures <pattern>`
with the standard library replay, package build, checker, listing
and audits. The four completed groups populated the normal memos
on `78208df8f`.

| Pattern | Packages | Accepted | Theorems | Failures |
|---|---:|---:|---:|---:|
| `*/spec/UnsupNelDetail*` | 4 | 0 | 0 | 0 |
| `document/*` | 8 | 30 | 30 | 0 |
| `assembler/*` | 101 | 426 | 426 | 0 |
| `kotlinc/review/*` | 16 | 200 | 199 | 0 |

There are 127 distinct packages, 656 accepted methods and 655
theorems. Two C2-T1k boundary packages also appear in the
assembler group. The remaining uncovered Kotlin method has its
existing `call.overlap` coverage record. See
`relocation-fixtures/fixture-replay-*.log`. The unfiltered
`bash scripts/tv-build.sh` then started with two workers and its
own output and report directories under `relocation-fixtures/`.

The C2-T1s deep set passed the honest 257-method package and the
altered-entry refusal at `ir.term`. Its missing-part plant stops
during elaboration because the preparation names the actual writer
part that the plant deletes. The set expects to reach the checker.
See line 25 of `impact-deep-relocation/C2-T1s-deep.log` and
lines 9–14 of
`build/c2-t1s-review.FCldzS/g257/methods-part-missing.build.log`.
This is a finding for the reviewer of the set.

### Session cutoff and resumption

The foreground validation jobs were stopped at 20:23:42 UTC before
this session's limit. The final-source generated `tv` command
replayed 19,223 library declarations of 272 modules, then spent
3:28:05 wall and 2:46:57 process CPU in the first unit's Lean
build without reporting a unit verdict. The wall interval includes
the pause for the commit hook. The cgroup reported no OOM kills.
This provides neither a completed unit measurement nor a projection.
See `generated-tv-relocation.log` and `session-cutoff-processes.txt`.
The six current generator units remain under the recorded count-50
seed `20261116` and chunk 25.

The unfiltered fixture run reported 269 passing packages of 2,193,
722 accepted methods, 714 theorems, 109 memo hits and zero reported
failures before it was stopped. The full run did not reach its
digest and final summary. The completed fixture groups above are
the reusable passing memos. The partial results are under
`relocation-fixtures/full-fixture-reports/`.

The deep impact run completed M12-T5b, C1-S4 and C2-T1k with exit 0,
and M12-T5d with its recorded reviewer findings. It stopped in
C2-T1s after the honest checks and the recorded missing-part plant.
The rest of the deep list is pending. See `impact-deep-relocation.log`
and its per-set logs. The 28 shallow cases were exercised before
the qualification change, with M8-T7-r9 rerun successfully on
the final emitter. M12-T4 and M12-T5d have the recorded reviewer
findings.

Resume the generated row and full fixture command on this source,
then finish the impact runs. The patch control also needs the
prover's tracked regeneration before the full judge can finish.
The lane-T gate and review remain pending.

### Acceptance replay on the qualified source

The worktree starts at `49c993383`. The preparation code and
goldens are the ones from `78208df8f`. `git merge main` reports
that the branch is current. The first-parent merges include
C2-T1k, C2-T1o, C2-T1s, C2-T1w, C2-T1zc and C2-T1ze.
The golden diff against main has 1,748 `Tv.lean` files and
1,102,302 added lines. It has zero deleted lines.

The saved generator state is seed 20261116, count 50 and chunk 25.
The unchanged generated `tv` row reads 8,639 compared methods
and 9,139 document records. ECJ and javac each have packages
of 1,511 and 1,502 records. Kotlin has packages of 1,561 and
1,552. The longest cycle in each package has two members.

The fixture target is C2-T1d's 2,193 packages, 12,623 accepted
methods and 12,572 theorems, with 51 uncovered methods and
the same per-kind totals. C2-T1k's four repaired packages add
zero accepted methods and zero theorems. See the C2-T1d entry
in `docs/runs/C2.md` and the validation section of
`docs/notes/c2-t1k.md`.

On lane L, the two foreground commands use `JOBS=2` and
separate reports under `build/C2-T1n/resumption/`.

```bash
record="$PWD/build/C2-T1n/resumption"
JOBS=2 GEN_TV_SEM_REPORTS="$record/generated-reports" \
  bash scripts/generated-tv-sem.sh tv > "$record/generated.log" 2>&1
JOBS=2 TV_OUT="$PWD/build/C2-T1n/class-typing/relocation-fixtures/full-validation-packages" \
  TV_REPORTS="$record/fixture-reports" \
  bash scripts/tv-build.sh > "$record/fixtures.log" 2>&1
```

Both report the successful replay of 19,223 declarations from
272 modules, 337 excluded unsafe or partial declarations and
113 checked duplicate theorems. The initial fixture reports
include 109 memo hits from completed runs.

`bash tests/fixtures/review/M12-S7/run.sh --deep .` exits 0 in
796 seconds. It checks 32 control theorems, rejects 32 planted
twins, compares 208,869 rows across 53 methods with zero
mismatches, and closes all 53 corresponding package theorems.
See `resumption/impact/M12-S7-deep.log`.

`bash tests/fixtures/review/C2-T1s/run.sh --deep .` again
passes the honest 257-method package and the altered-entry
refusal at `ir.term`. Line 25 of
`resumption/impact/C2-T1s-deep.log` reports the missing-part
plant's elaboration failure. The honest 600-method case is
the next package in this set.

`bash tests/fixtures/review/M12-T4/run.sh --deep .` exits 1.
The runner takes the root as its first argument. Its line 55
passes `--deep` to `cd`, with the failure in
`resumption/impact/M12-T4-deep.log` lines 1–3. This joins the
existing shallow finding for the reviewer.

`bash tests/fixtures/review/M12-T5a/run.sh --deep .` exits 0
in 399 seconds, with the larger control theorems and the
planted failures judged by the set. All nine emitter patch
comparisons match the pins. See `resumption/impact/M12-T5a-deep.log`.

The checkpoint's `make t0` exits 0 in 52.0 wall seconds
and 206.3 judged CPU seconds of 240. See
`resumption/t0-checkpoint.log`. At this checkpoint, the
unfiltered fixture replay has 155 passing package reports
and zero failures. The generated row is still building its
first two packages.

The hook for `76d6c0a00` also passes. It takes 46.9 wall seconds
and 185.8 judged CPU seconds of 240. See
`resumption/commit-checkpoint.log`.

The six emitted `Tv.lean` files have 1,511, 1,502, 1,511, 1,502,
1,486 and 1,477 covered records in ECJ, javac and Kotlin unit
order. The 8,989 covered records leave no uncovered construct
kind in the emitted sources. The generated row determines which
theorems build and validate.

`bash tests/fixtures/review/M12-T5c/run.sh --deep .` exits 0
in 596 seconds. Its 108 records include the four expected
overlap exclusions and the twelve patch comparisons match
their pins. See `resumption/impact/M12-T5c-deep.log`.

The supported root-only M12-T6a command passes all eight
plants in 94 seconds. The requested
`bash tests/fixtures/review/M12-T6a/run.sh --deep .` exits 1
because line 8 passes the flag to `cd`. See lines 1–4 of
`resumption/impact/M12-T6a-deep.log`. The M12-T4 root-only
replay reproduces the golden and plant-control failures on
the qualified source. Its 14 canonical IR comparisons
pass. See lines 4–24 of
`resumption/impact/M12-T4-shallow.log`.

The M12-T7a deep replay checks that `Sem.expectedWords` equals
the emitted words for 12,593 accepted entries across 2,185
golden packages. It closes five theorems of its honest
`src/q` package with the standard axioms. Its class-record
plants leave the original preparation schedule in place.
Eleven refusal cases then fail before the expected theorem
and the `C-incomplete-chain` control fails in preparation.
The first failures are `tv.class.chain.unprepared`,
`tv.predicate.unprepared`, and variant preparation errors.
See lines 14, 17–18, 31–34 and 37–41 of
`resumption/impact/M12-T7a-deep.log`.

The next acceptance checkpoint has 265 passing fixture reports,
720 accepted methods and 712 theorems, with 109 memo hits and
zero package failures. The generated row has no unit verdict yet.
`make t0` passes in 45.7 wall seconds and 181.1 judged CPU
seconds of 240. See `resumption/t0-review-progress.log`.

M12-T7a exits 1 in 2,033 wall seconds with the twelve recorded
failures. The same run builds all 52 theorems of the honest
`kotlinc/review/M6-T4e/Round4e` package at the default heartbeat
limit. M12-T7b deep exits 0 in 717 seconds. Its binding, axiom,
and IR-term controls and its honest packages all pass. Both
logs are under `resumption/impact/`.

### Fixture pass memos before the session limit

The unfiltered fixture command writes memos only after it
checks the library digest at the end. The session has a fixed
eight-hour limit and the unfiltered replay was still working
through ECJ packages after 85 minutes. I ended that invocation
through its recorded process group. It had 302 passing reports,
964 accepted methods and 956 theorems, with 109 prior memo hits
and zero failures. It exits 143 before its summary and memo
publication. The partial reports are in `resumption/fixture-reports/`.

Continue on the same source with 22 standard
`scripts/tv-build.sh --fixtures <glob>` invocations. The selectors
partition all 2,193 built fixture packages exactly once. Each
uses the existing library replay, package build, validation,
statement listing, audits and final digest check, and can
publish its own passing memos. Reuse the existing package build
directory and keep logs and reports in `resumption/fixture-groups/`.
The selectors and counts are in `resumption/fixture-groups.tsv`.
The driver `resumption/fixture-groups.sh` runs the unfiltered
command after all groups pass. That command's full summary
still supplies the acceptance result.

The honest C2-T1s 600-method package completes its `Tv` build
and passes the checker with one accepted and one validated
method. Its semantic printer agrees with the IR projection
in all 178,307 bytes. See lines 26–27 of
`resumption/impact/C2-T1s-deep.log`.

`bash tests/fixtures/review/M12-T7c/run.sh --deep .` exits 1
in 768 seconds. The honest package passes the worker and is
memoized. Cases `proofs-honest`, `proofs-hand-def` and
`proofs-plant` stop in the model comparison. The first
reported difference is the new preparation command for the
relocated `RecursionGcd` writer source. See lines 33 and
35–36 of `resumption/impact/M12-T7c-deep.log`. The prover's
regeneration precedes a replay of these cases.

`bash tests/fixtures/review/M12-T7d/run.sh --deep .` exits 0
in 637 seconds. The golden judge reports 3,131 cases as
expected and its live and stale-product cases agree. See
`resumption/impact/M12-T7d-deep.log`.

`bash tests/fixtures/review/M12-T7e/run.sh --deep .` exits 1
in 920 seconds and reports seven failures. The empty-entry
tests stop at `missing reference callee metadata`. The
missing-method tests stop in activation lookup, scalar
frame preparation and the call-target reader. Those cases
leave the staged `Tv` schedule in place after changing the
metadata or IR. The proof-suite words case stops at the
unregenerated products. See lines 16–24 and 38 of
`resumption/impact/M12-T7e-deep.log`, and the
`p-table-empty.build.log` and `p-doc-lacks.build.log` files
under `build/m12-t7e-review.JJ07zj/`.

At the fixture-group checkpoint, `ecj/java/ownership/*`
has 70 passing reports, 147 accepted methods and 141
theorems, with zero failures so far. `make t0` passes in
46.7 wall seconds and 185.2 judged CPU seconds of 240.
See `resumption/t0-fixture-groups.log`.

### Resource interruption and the library digest

During M12-T7g's concurrent checker cases, the cgroup recorded
four OOM events and two kills. The C2-T1s `p600 methods-entry`
build exited 137. The `OwnMoveRowThenReturn` fixture got
through validation and reported an empty statement listing.
See line 28 of `resumption/impact/C2-T1s-deep.log`, its
`p600/methods-entry.build.log`, and the
`bcc5316a0dce3ddada5c.result` and `.log` in
`resumption/fixture-groups/01/`. M12-T7g itself exits 0 in 844
seconds. M12-T7h exits 0 in 256 seconds.

The one-worker retry of
`ecj/java/ownership/OwnMoveRowThenReturn` passes all package
phases. Its invocation exits 1 at the library digest check and
publishes no memo. M12-T9's `B-suite-build` had rebuilt
`ProofRegression` objects in the same checkout at 22:51 UTC
before running into the stale regression proof products. Both
acceptance drivers include every checkout `.olean` in their
digest. See `resumption/fixture-retry-row-then-return.log`
and line 44 of `resumption/impact/M12-T9-deep.log`.

The in-flight fixture group had the same invalidated digest.
I stopped it at 130 passing reports and the one interrupted
listing, preserving those reports for diagnosis. The exact
same 22 fixture selectors run again from
`resumption/fixture-groups-stable.sh`, with separate reports in
`resumption/fixture-groups-stable/`. The restart began after
`B-suite-build` stopped writing objects.

The first two generated workers also captured the earlier
digest. Their parent worker shells are paused while their
in-flight Lake builds continue. The parent pause leaves the
Lean compilation and the output paths intact. Once both
package builds end, restart the standard generated row under
the settled library digest and use the package artifacts
through Lake's ordinary build check.

A later overlap raises the cgroup counters to seven OOM
events and four kills. The new fixture group's
`ecj/java/ownership/OwnDispatchAbstract` worker reports a
failed statement listing. Its report is
`resumption/fixture-groups-stable/01/394dbe303653b8ef5e90.result`.
Retry an interrupted fixture through the ordinary selector.
The existing digest guard decides whether the retry can
publish a memo.

I stopped C2-T1s deep at 23:15 UTC to free memory for
acceptance. Its `p600 methods-part-missing` Lake build was
still active. The remaining plants can run after the large
acceptance workers have cleared. The two honest packages,
the 257-method missing-part refusal during elaboration,
and the 600-method plant's exit 137 are recorded above.

M12-T9's deep run reports stale proof products at
`B-suite-build` and the missing `AlgoAdler.Tv` object at
`B-census`. The strict comparison finds zero differences
across 433 available objects and 75,524 constants. See
lines 44 and 88 of `resumption/impact/M12-T9-deep.log`.

The restarted group reaches 71 passing reports and no
further listing interruptions at this checkpoint.
`make t0` passes in 47.0 wall seconds and 186.5 judged CPU
seconds of 240. See `resumption/t0-stable-library.log`.

### First complete fixture group

The settled `ecj/java/ownership/*` group completes in 3,901
seconds. Its standard digest guard permits publication of
170 passing memos. The results contain 296 accepted methods,
288 theorems and the single `OwnDispatchAbstract` listing
interruption. The previously interrupted
`OwnMoveRowThenReturn` passes in this run. See
`resumption/fixture-groups-stable/01.log`.

The exact `ecj/java/ownership/OwnDispatchAbstract` selector
then runs with `JOBS=1` and exits 0, with one package, zero
accepted methods, zero theorems and zero failures. It
publishes its passing memo. This completes the group's
171 packages. See `resumption/fixture-retry-dispatch-abstract.log`.
The subsequent assembler group completes with 101 passing
reports. See `resumption/fixture-groups-stable/02.log`.

M12-T9 deep finishes with the two recorded stale-suite
failures. Its `B-stale` build and second-run memo check pass.
M2-T3b deep exits 0 in 456 seconds. The requested
`bash tests/fixtures/review/M1-T6/run.sh --deep .` exits 1
because line 39 reads the flag as the root. See
`resumption/impact/M1-T6-deep.log` lines 1–3.

`make t0` passes in 44.9 wall seconds and 178.2 judged CPU
seconds of 240. See `resumption/t0-first-complete-group.log`.

### Qualified shallow sweep and ECJ pitfall group

The shallow impact sweep on the qualified source has 26 passes
and two reviewer findings across all 28 sets. M12-T4 repeats
the golden reader's preparation-line failure. M12-T5d repeats
the strict-apply and changed-lines-hash failures at lines 7
and 17–18 of
`resumption/impact-shallow-qualified/M12-T5d.log`. M1-T6
passes its supported root-only command. The aggregate is in
`resumption/impact-shallow-qualified.log`, with the three
qualified results noted above for M12-T4, M12-T6a and M8-T7-r9.

The deep results under `resumption/impact/` include passing
M5-F3a (2,736 seconds), M5-F4 (243 seconds), M6-F2 (47 seconds),
M6-F4 (74 seconds) and M6-F5 (119 seconds). In M5-F3a the
probes, patch judge and power cases all agree with their pins.

The settled document group passes all eight packages. The
`ecj/java/pitfall/*` group completes in 2,688 seconds and
publishes 69 passing memos. It checks 574 accepted methods
and all 574 theorems, with zero failures and zero uncovered
methods. See `resumption/fixture-groups-stable/04.log`.
Together with the earlier passing groups, 367 distinct fixture
packages now have passing memos.

`make t0` passes in 40.4 wall seconds and 160.1 judged CPU
seconds of 240. See `resumption/t0-qualified-sweep.log`.

### ECJ spec group and the completed checker patch set

The selector `ecj/java/spec/[A-Ma-m]*` passes 112 packages,
1,078 accepted methods and 1,075 theorems in 4,211 seconds.
Its three uncovered methods follow the existing coverage
records. The group's final digest check permits publication
of its passing memos. See `resumption/fixture-groups-stable/05.log`.
The completed selectors and earlier groups now cover 479
distinct fixture packages.

`bash tests/fixtures/review/C2-T2c/run.sh --deep .` exits 0
in 6,373 seconds. The 28 honest witnesses and all 19
checker-patch cases pass. Every patched case is judged
against all 28 witnesses. See
`resumption/impact/C2-T2c-deep.log`.

`bash tests/fixtures/review/M3-T18/run.sh --deep .` passes
the text check for 116 Java patches and its judge self-test,
including all 44 plants. I stopped its duplicate full patch
run at the known proof-control dependency. The previous
full command already produced the 116 Java results and
stopped before the 19 Lean patches. The next full judge
uses the prover's regenerated products. See
`resumption/impact/M3-T18-deep.log` and “The patch control
awaits the prover's regeneration” above.

`make t0` passes in 48.1 wall seconds and 190.9 judged CPU
seconds of 240. See `resumption/t0-checker-set.log`.

The second spec selector, `ecj/java/spec/[!A-Ma-m]*`,
passes all 132 packages and all 821 accepted methods'
theorems in 3,260 seconds. The run has zero failures and
zero uncovered methods. Its digest matches the settled
snapshot and its passing memos bring the distinct fixture
total to 611. See `resumption/fixture-groups-stable/06.log`.

`make t0` passes in 23.1 wall seconds and 90.8 judged CPU
seconds of 240. See `resumption/t0-second-spec-group.log`.

The ECJ tricky selector passes all 73 packages, with 544
accepted methods, 543 theorems and one uncovered method.
The command exits 0 in 2,048 seconds. The passing memos
bring the distinct fixture total to 684. See
`resumption/fixture-groups-stable/07.log`.

The ECJ public selector completes all 104 packages in
1,730 seconds. It checks 102 accepted methods and all 102
theorems, with zero failures and zero uncovered methods.
See `resumption/fixture-groups-stable/08.log`. The group's
memos bring the distinct fixture total to 788.

I stopped the grouped driver after it published those memos.
The remaining session window goes to the ordinary
`ecj/review/M3-T1*/*` selector. It holds 15 of the 76
packages in the next ECJ review group. Its reports have a
separate directory under `resumption/`. The existing
unfiltered acceptance target covers all 2,193 packages.

The `ecj/review/M3-T1*/*` selector exits 0 with 15 passing
packages, 147 accepted methods and 147 theorems, with zero
failures or uncovered methods. It publishes its memos. See
`resumption/fixture-ecj-review-checkpoint.log`.

The `ecj/review/M3-T3b/*` selector exits 0 with eight passing
packages and all 42 accepted methods' theorems. It publishes its
memos. See `resumption/fixture-ecj-joins-checkpoint.log`.
Combining the completed current-source reports by package,
including the earlier groups, gives 811 distinct packages,
4,260 accepted methods and 4,247 theorems with passing memos.

### Session cutoff on 2026-11-23

I stopped the generated row at 04:27:27 UTC before the
eight-hour session limit. The original two ECJ Lake builds
were still elaborating `Tv.lean`. Each had been in that
Lean process for 7:49:10 wall time. Their process CPU times
were 5:50:52 and 5:51:06. Both still lacked a `Tv.olean`.
The row exits 143 with no unit verdict after reporting the
successful library replay. See
`resumption/generated-cutoff-processes.txt` and
`resumption/generated.log`.

Resume the six-unit generated row from the saved seed and
packages under the settled library digest. Continue the
fixture selectors with the remaining 53 ECJ review packages
and the later groups, then run the unfiltered command for
the full acceptance summary. The existing figures give no
completed generated unit timing or projection.

The remaining C2-T1s plants, prover regeneration and the
dependent patch and proof-suite checks are recorded in the
preceding sections. The lane-T gate and review are pending.
`make t0` for this checkpoint passes in 39.1 wall seconds
and 154.8 judged CPU seconds of 240. See
`resumption/t0-final-checkpoint.log`.

### Real-size replay and point selection

The resumed generated row reads the same six saved packages under
`build/gen/s20261116-n50`. Its first ECJ package emits 11,285
ordinary point-selection commands and 7,737 lifted-only selections.
Each ordinary selection reads one writer part. An absent lookup in
`#methodsmethodspart1` took 2.3–2.5 seconds to reduce and another
2.6–2.9 seconds to check its equation. The named transport took about
a millisecond. The command reads one bounded part. Repeating the
reduction across the part queries delays the public theorems.

The diagnostic `SelectionPhases.lean` runs in the first ECJ package's
Lake environment using the emitted part names and ids. Its phase
timestamps are in `acceptance-20261123/selection-phases.tsv`.
`KeysChecked.lean` uses the existing literal-string proof helper on
the same absent keys. Key projection took 6–7 ms and preparing and
kernel-checking the string membership proof took 151–167 ms. The
measurements decide the route to testing the generated packages.

The pinned Lean `Lean/Meta/StringLitProof.lean` builds literal
inequality from a differing character's natural number or the
shorter's empty suffix. Its proof avoids reducing UTF-8 array
equality. `Init/Data/List/Find.lean` provides the head-match and
head-skip rules for `find?`. Use them to make the writer leaf's
selected record and every skipped key check explicit. A lifted-only
query filters refused records through its key projection. Ordinary
method and class queries keep the first matching record, including
a refused method. Source joins still combine the named results of
their immediate children. The general selection proof handles
constant predicates and computed keys. Both routes certify the
exact `List.find?` proposition for the named writer node.

`CandidateLookup.lean` replays the first ordinary selections in
the emitted ECJ package and two lifted-only queries on its actual
256-entry parts. It checked all 95 commands in 7,248 ms of command
time, with a maximum of 176 ms and 1,645 heartbeats. The full probe
took 8.64 wall seconds including imports. See `candidate-lookup.tsv`
and `candidate-lookup.log` in `acceptance-20261123/`.

I stopped the baseline generated run before either ECJ package
finished. The ECJ review selector had 16 passing reports when I
stopped it. Seven other workers reached the intermediate Lean
edit before its compilation repair and reported a source type
error. The group did not publish memos. See `generated.log` and
`fixture-groups/09/` in the same record directory. The lookup
repair changes the library digest, so replay all fixture groups
under the new digest before the unfiltered summary.

The focused Lake targets `SourceSelectTests`, `InactiveRowsTests`,
`SparseSelectedRowsTests` and `PreparedReaderTests` build with the
literal-key proofs. The emitter module test and `make check-promise`
both exit 0. The fixture document with 68 methods checks all 44
theorems and 6,024 preparation commands. The largest theorem uses
107,042 heartbeats and the largest preparation command uses 47,670.
The probe outputs are `documents.log` and
`documents/fixture68/measure.log` under `acceptance-20261123/`.

`make t0` before `82e9635d0` passes in 18.2 wall and 45.8 judged
CPU seconds of 240. The normal commit hook passes in 13.7 wall and
31.3 judged CPU seconds. See `t0-selection-final.log` and
`commit-selection.log`. The diff against main adds 1,102,302
lines across 1,748 `Tv.lean` goldens, with zero deletions.

The full Lean build completes all 386 jobs, including the checker
and the production-reader tests. The refreshed family runner,
`python3 -I build/C2-T1n/acceptance-20261123/family.py`, checks 34
inputs and all 168 theorems of the 18 covered cases. The largest
declaration is the 45-local `rw` caller at 74,315 heartbeats.
Every one-past coverage check passes, and the probe found no
realized member `eq_def`. The log `family.log` is 2,852 bytes,
SHA-256 `5320aeb2ac9e69470cca38dacf8dd96ace1942831950622c95912a8707c45d96`.

The 200-method document checks 182 theorems. Its maximum preparation
is 10,760 heartbeats and its maximum theorem is 24,854. The other
document sizes use the same runner, `documents.py`. All six saved
generated units agree byte for byte with fresh emission for
`Types.lean`, `Consts.lean`, `Funs.lean`, `Ir.lean` and `Tv.lean`.
See `generated-source-match.log`.

The current generated row uses `JOBS=2` and
`GEN_TV_SEM_REPORTS="$PWD/build/C2-T1n/acceptance-20261123/generated-final-reports"`
with `bash scripts/generated-tv-sem.sh tv`. The fixture driver
`replay-fixtures.sh` starts after the row's full library build. It
uses the existing 22 selectors, choosing the same fixture set as
the previous run, and finishes with unfiltered `bash scripts/tv-build.sh`.
Each selected command can publish memos for its group. Both
standard drivers are required for the acceptance totals.

### Compact certificates for generated writer parts

The 1,200-line prefix of the first saved ECJ package still has
thousands of point queries ahead. Its resident memory grew from
1,794,688 KiB before the selection schedule to 3,705,776 KiB by
line 1,200. See `GeneratedLookupMemory.lean` and
`lookup-memory.tsv`. The per-skip certificates retain a proof
for each pair of distinct strings, so their terms would exceed
lane L's 16 GB on this input. I stopped the standard generated
restart during its library build and the document replay after
the 230-record result. The fixture restart was waiting for the
generated row's library build.

Share a named list of numeric keys for each writer leaf and key
projection. Lean checks it once against the actual record list.
Every point query checks its encoded key and the first numeric
match or absence. A positive result also checks the selected
record's exact string key. Exact equality implies equal numeric
keys, so a negative result excludes all exact matches and an
exact match at the first candidate preserves first-match order.
The general proof handles a numeric collision, a computed key,
or a leaf whose keys take more than 8,000 UTF-8 bytes to prepare.
This threshold chooses the proof construction for one leaf.

The pinned Lean `Init/Data/List/Find.lean` expresses `find?`
using `findIdx?` and `getElem?`. Its map theorem transports
candidate positions from the record list to the checked numeric
list. A separate induction checks that the candidate predicate
includes every exact match and that any returned record matches
exactly. The kernel checks each step against the original
selection proposition from the existing command.

In the saved inputs the method leaves carry at most 6,976 key
bytes. The checked code-list probe on an ECJ leaf with 256 records
uses 100,166 heartbeats including one lookup. The compact reader
passes the focused selection, lifted-only and sparse-row tests.
Its same-leaf trial checks both first-match and absence commands.
See `CodeProbe.lean`, `CompactLookup.lean`, `code-probe.log` and
`compact-lookup.tsv` in `acceptance-20261123/`.

The compact proof checks the same 1,200-line prefix. Resident memory
increases from 1,652,516 to 1,729,420 KiB, a gain of 76,904 KiB.
The earlier proof retained 1,911,088 KiB over the same commands.
The compact probe imports the selection module directly. Compare
growth after imports. See `CompactLookupMemory.lean`,
`compact-memory.tsv` and `compact-memory.log`.

The compact build passes the four focused Lean targets listed above.
The 68-method replay again checks 44 theorems and 6,024 preparation
commands, at maxima of 107,025 and 47,660 heartbeats. The 200-method
document checks 182 theorems, with 24,850 heartbeats for the largest
theorem and 57,751 for the largest preparation command. `make t0`
passes in 46.1 wall and 179.8 judged CPU seconds of 240. The normal
hook for `10c36df4b` passes in 20.4 wall and 72.0 judged CPU seconds.
See `compact-library.log`, `compact-documents.log`, `t0-compact.log`
and `commit-compact.log`.

The compact library completes all 386 jobs. Its production family
replay again checks 34 inputs, 168 theorems and all one-past coverage
records. It finds no realized member `eq_def`. The 45-local `rw`
caller peaks at 74,312 heartbeats. `compact-family.log` is 2,852
bytes, SHA-256 `bad888a72a5b95ab7cc349c10afd510b14ed165c6379f60cbb491a4487e0cc3e`.

The 230- and 270-method documents check 212 and 252 theorems.
Their maximum theorem is 24,842 heartbeats in both documents.
The maximum preparation is 65,109 and 71,599 respectively, in
`achates_tv_select` preparing a single writer leaf. The standard
generated and fixture drivers each pass library replay with 19,274
declarations from 272 modules. See `compact-generated.log` and
`fixture-final-groups/01.log`.

At 05:53 UTC the two generated builds, the fixture worker and the
470-method probe together reached the 16 GB container limit.
`memory.events` recorded 2,311 limit hits and zero OOMs or kills.
I stopped the document runner and its waiting checker runner to leave
memory for the two standard acceptance commands. The document log
has 10,158 lines through `achates_tv_sparse_parent`. The remaining
document selectors are `method470 value6 one9`. Run them and the
rejected-boundary and checker replays once a large worker frees
memory. See `compact-concurrency-pressure.txt`.

With the document runner stopped, concurrent fixture checks still
raised the memory-limit count to 4,905, with zero OOMs or kills.
At 05:57 UTC I stopped the fixture driver to leave the generated
pair running. The first fixture group has 48 passing reports,
89 accepted methods and 83 theorems, with no failures. Its passing
memos require a completed group and the final digest check.
See `compact-fixture-pressure.txt` and `fixture-final-groups/01/`.

The two generated processes alone reached 15,684,214,784 cgroup
bytes at 06:01 UTC. I stopped their driver with no completed unit.
Each `Tv.lean` process had run for 28 minutes 46 seconds of wall
time and 27 minutes 36 seconds of CPU time. See
`compact-generated-pair-pressure.txt` and
`compact-generated.log`. The standard
`bash scripts/generated-tv-sem.sh tv` row restarts with `JOBS=1`
and reports under `compact-generated-serial-reports/`. Its saved
inputs still match fresh emission.

The current `aloop` 137 package rejects its block method with
`FIXPOINT_BLOCK` and rejects the caller through its target check.
It emits no `Tv` record. The package build and validation checker
both pass, and the checker reports zero accepted methods, theorems
and uncovered methods. See `compact-aloop-rejected.log`. The
checker self-test and the standard eight-package `document/*`
fixture selector run beside the early part of the serial replay.

The compact `bash scripts/tv-check.sh --self-test` exits 0,
including all 22 plants and 22 honest forms, the package replay
tests and the wrapper's honest and refusal cases. Its log is
436,906 bytes, SHA-256
`5612e116406cd4f57b9124ee2992172d45534088a6fa27be605a8947555f7efa`.
The `document/*` selector exits 0 with eight packages, 30 accepted
methods, 30 theorems and zero failures or uncovered methods. Its
digest check publishes all eight memos. See
`compact-checker-self-test.log` and `compact-fixture-document.log`.

The retried 470-method package checks all 452 theorems and 19,345
preparation commands. Its largest theorem is `rv.Plant.mkUBox.tv`,
at 24,840 heartbeats, compared with 24,850 at 200 methods and
24,842 at 230 and 270. The largest preparation is a single
writer-leaf selection at 69,394 heartbeats. Reproduce with
`python3 -I build/C2-T1n/acceptance-20261123/compact-large-documents.py method470`.
Its `compact-large-documents/method470/measure.log` is 960,937
bytes, SHA-256 `d1d2fab94b12c55513315a45cac222d9906d6741b241efea053e95f18d81088a`.

The compact `ecj/review/M3-T3b/*` fixture selector checks all
eight packages and their 42 accepted methods' theorems, with
zero failures and zero uncovered methods. It publishes its
memos. The completed compact fixture groups therefore cover
16 distinct packages, 72 accepted methods and 72 theorems.
See `compact-fixture-joins.log`.

The next selector, `ecj/review/M3-T1*/*`, publishes 15 further
passing memos, with 147 accepted methods and 147 theorems.
The three completed selectors now cover 31 distinct packages
and 219 theorems. See `compact-fixture-first.log`.

The first serial ECJ unit also reached the memory limit. At
06:46 UTC only its Lean build was active. The cgroup held
17,174,880,256 of 17,179,869,184 bytes and recorded 5,621 limit
hits, zero OOMs and zero kills. The Lean process had used
39 minutes 19 seconds of CPU in 40 minutes 18 seconds of wall
time. I stopped the row during reclamation before a unit
published a result. See `compact-generated-serial-pressure.txt`
and `compact-generated-serial.log`.

`serial-frontier-package` replays that package's emitted command
sequence with memory markers between commands. It uses the
standard `scripts/lake.sh` package build and preserves the
saved IR and model. The markers report the next emitted command
and process RSS in `serial-source-frontier.tsv`. The separate
`value6` document probe runs during this replay's early stages.

### Batched activation memberships

The command trace reaches the initial activation records at
source line 15,001 with 2,736,140 KiB RSS. It reaches the repeated
activation schedule at line 20,001 with 3,215,376 KiB, then line
28,001 with 3,650,408 KiB. The emitted first ECJ package has 3,120
`achates_tv_active_members_part` commands that visit 388,927 cells
of writer leaves. Each cell currently installs a named membership
proof. Each live leaf then builds three row proofs that walk all of
its records. The 32-batch diagnostic retains 102,092 KiB with those
membership proofs and 59,496 KiB with compact individual proofs.
Both versions still retain one fact per cell.

Use each existing batch command to certify the matching records
in its slice. A shared, checked list of character lists gives
the writer leaf's exact record ids. A shared list gives the
active leaf's exact keys. The pinned Lean `String.toList_injective`,
`List.mem_map`, `List.map_take` and `List.map_drop` establish the
membership mask for the slice. One named batch certificate checks
its ordered filter result against the actual writer part. It
includes every match, including repeated ids. The live leaf
composes the named slice results, and the three row mappers read
only the matching records and their named raw rows. Actual
activation ids still receive the point certificates used by the
closure and the public readers. Composite active lists use the
existing named membership path.

The trace reaches 8,484,516 KiB RSS at line 94,001 during the
repeated activation and word schedule. The first 32 production
batches retain 42,860 KiB with the ordered filter certificates,
compared with 102,092 KiB for the per-member preparation.
See `serial-frontier-stop.txt`, `membership-before.tsv` and
`membership-batched.tsv`. The emitter selects `filter` mode
when the active source has one leaf. The original invocation
still supplies point facts for its per-record readers.

The 68-method emitted package, through the filtered commands,
checks its 44 theorems. The live-leaf reader provides the checked
empty sources used by the scan and closure readers. The focused
sparse test compares its three filtered rows with the original
per-record assembly, including an inactive record, a refused
record and repeated ids.

The compact selector's two class probes also pass. The value
document checks 218 theorems and the candidate document checks
251. Their largest public theorems use 29,514 and 29,508
heartbeats. See `compact-value-document.log` and
`compact-candidate-document.log`.

The filtered implementation passes `SparseSelectedRowsTests`
and `PreparedActivationTests`. Golden regeneration changes
12,499 preparation commands in 1,748 `Tv.lean` files by appending
`filter`. The source comparison checks every changed line. The
full diff from main still consists of 1,102,302 inserted lines
in those files. Fresh emission for the six saved generated
inputs gives the same `Types`, `Consts`, `Funs` and `Ir` files
and only the filter annotation in `Tv`. See
`filtered-goldens.log`, `filtered-golden-diff.log` and
`filtered-generated-source.log`.

The first `make t0` reaches its wall limit in cold Gradle.
The tier's Gradle test and install command then passes.
The warmed tier compares all 15,642 golden modules and reaches
its wall limit during the smoke run. The same smoke command
in the foreground checks all 20,607 methods and 1,024,412 rows
with zero failures, errors or mismatches. See `t0-filtered.log`,
`filtered-gradle-warm.log`, `t0-filtered-warm.log` and
`filtered-smoke.log`.

The memoized `make t0` passes in 48.7 seconds wall and 137.1
judged CPU seconds of 240. Its normal hook commits `f33c06144`.
The library builds all 387 jobs. The standard serial generated
row replays 19,384 declarations from 273 modules. See
`t0-filtered-memo.log`, `commit-filtered.log`,
`filtered-library.log` and `filtered-generated.log`.

The production family on `f33c06144` checks all 34 inputs,
168 theorems and the one-past coverage records, with no realized
member `eq_def`. Its maximum is 74,315 heartbeats, on the
45-local `rw` caller. The log `filtered-family.log` is 2,852 bytes,
SHA-256 `5498cfc572c03783bc6f8558c4abcb4508d523b9a1f94e651471e88f09e7f3dd`.
The 68-method replay checks 44 theorems. The 200- and 230-method
documents check 182 and 212, with their largest public theorem
at 24,835 and 24,846 heartbeats. See `filtered-documents.log`.

The 270- and 470-method replays check 252 and 452 theorems.
The same public theorem `rv.Ctl.absI.tv` uses 4,515 heartbeats
at 200, 230, 270 and 470 records. The largest theorem uses
24,838 at 270 and 24,842 at 470. The largest preparation at
470 is one writer-leaf lookup at 69,394. The 470-method
`measure.log` is 957,513 bytes, SHA-256
`1b39aa445cf94857e6061fc9cdff343644d5d3d0d583e866fde8ee2c00d30e94`.
The filtered head's `document/*` and `ecj/review/M3-T3b/*`
groups both pass their digest checks. They publish 16 memos
for 72 accepted methods and 72 theorems.

The third selector, `ecj/review/M3-T1*/*`, passes 15 packages
with 147 accepted methods and 147 theorems. Across the three
selectors the current digest has 31 passing package memos, 219
accepted methods and 219 theorems, with zero failures or uncovered
methods. See `filtered-short-fixtures.tsv` and
`filtered-fixture-first.log`.

The filtered `value6` class document checks 218 theorems at a
maximum of 29,514 heartbeats. Its 25,241 preparation commands
use at most 86,721 heartbeats, in `achates_tv_select`. The fresh
`aloop` 137 extraction manifest keeps the block method's
`FIXPOINT_BLOCK` refusal and the caller's `UNKNOWN_EXTERNAL`
refusal. Its emitted package has no `Tv` records, builds, and
passes the checker with zero accepted, validated or uncovered
methods. See `filtered-documents.log` and
`filtered-aloop-rejected.log`.

The filtered `one9` candidate document checks 251 theorems
at a maximum of 29,517 heartbeats. Its 43,389 preparation
commands reach 97,600 in one `achates_tv_select`. The
`one9/measure.log` file is 2,114,109 bytes, SHA-256
`d1faabf9ae2ba91487eac982052541a415373cbf1cc08ad54e3b95005a3d07c1`.
The document probes run with `python3 filtered-documents.py`
from the checkout and retain the original emitted theorem types.

At 42 minutes 12 seconds into the first serial ECJ unit's
`Tv` elaboration, the filtered process reports 7,800,792 KiB
RSS. The preceding serial attempt had reached the container
limit at 40 minutes 18 seconds. The filtered unit remains in
elaboration and has yet to report a verdict. The next fixture
selector is `assembler/*`, with one worker.

`bash scripts/tv-check.sh --self-test` exits 0 on the filtered
head. All 22 plants, 22 honest forms and the wrapper refusal
checks pass. The log `filtered-checker-self-test.log` has
436,906 bytes, SHA-256
`4870c60607eace25cfbd19ca0cae45df4afdfe8f455f4b07b3b6d462c2119f34`.

The filtered ring runs at 10, 20, 30 and 32 members close
all 92 theorems. Their largest declarations use 14,834,
23,542, 32,275 and 34,033 heartbeats. Both
`bash tests/fixtures/review/M12-T5b/run.sh .` and its
`--deep .` invocation exit 0. The deep run also checks
all seven pinned mutant outputs. See `filtered-family.log`,
`filtered-M12-T5b.log` and `filtered-M12-T5b-deep.log`.

`python3 -I docs/notes/c2-t1ze/census-blocks.py tests/fixtures/expected lean/ProofRegression/Models`
finds 387 blocks in 189 files. The largest validation score
is 0.371 for `rv.Joins.chain.loop0`. The maximum function
parameter or result width is 10 and the maximum number of
parameters across a block's methods is 9.
See `filtered-census.log`.

`bash tests/fixtures/review/M1-T6/run.sh .` passes. The
required `--deep .` invocation exits 1 before its checks.
Its line 39 takes the flag as the checkout path and calls
`cd --`; see lines 1–3 of `filtered-M1-T6-deep.log`. This
reproduces the reviewer finding recorded in `STATUS.md`.

Both `bash tests/fixtures/review/C2-T1k/run.sh .` and its
`--deep .` invocation exit 0, including the edge-name
controls and refusals. See `filtered-C2-T1k.log` and
`filtered-C2-T1k-deep.log`.

`bash tests/fixtures/review/M8-T7-r9/run.sh .` passes the
relocated proof-model witness and both expected missing-witness
refusals. Its `--deep .` invocation exits 2 at line 5 before
the checks, with `cd: --: invalid option`. See lines 1–2 of
`filtered-M8-T7-r9-deep.log`.

The first filtered ECJ unit ends in Lake's `Tv` build at
4,299.893 seconds wall and 4,249.24 seconds CPU. The cgroup
records one OOM kill. Lake reports `Lean exited with code 137`.
The build leaves no `Tv.olean`. There is no earlier elaboration
error in its log. The last direct sample of the process, at
71 minutes 3 seconds into elaboration, is 11,839,848 KiB RSS.
The assembler group was also running a validation worker.
The driver's 175,108 KiB RSS sample misses the Lean process
and cannot be used as the unit's peak. See `filtered-generated.log`,
lines 3–9 of `filtered-generated-reports/52ed2c421edc686e5c34.log`
(1,116 bytes, SHA-256
`e561db6c0b658853b4c92dbd0e09d1a158c18ae668a030cfc967801be07fa280`).
The stock run proceeds to the second ECJ unit. The remaining
large builds run alone after the assembler group, and
`watch-generated.py` samples the verified worker process group
and the cgroup memory counters every five seconds. Resume the
failed first unit with the stock row after saving any later passes.

The shallow and deep invocations pass on the filtered head
for M6-F2, M6-F4, M6-F5 and C1-S4. The C1-S4 deep evidence
judges 43 methods with zero failures and 19 matching results.
See `filtered-review-m6.tsv`, `filtered-review-suite.tsv` and
`filtered-C1-S4-deep.log`.

The M12-T6a shallow invocation checks all eight plants. Its
deep invocation exits 1 because line 8 treats the flag as the
checkout path. Lines 1–4 of `filtered-M12-T6a-deep.log` show
the rejected `cd --` and the subsequent CLI path failure.
The existing reviewer finding in `STATUS.md` records this case.

`bash tests/fixtures/review/C2-T1s/run.sh .` exits 0 on the
filtered head. The honest 257-method package validates, its
altered entry is refused at `ir.term`, and its deep semantic
print agrees with the IR projection in all 27,761 bytes. The
deep run reproduces the missing-part plant's build failure at
line 25 of `filtered-C2-T1s-deep.log`. I stopped that run during
the honest 600-method elaboration when a shared cgroup sample
reached 15,167,361,024 bytes. The 600-method replay therefore
has no current-head verdict. See `filtered-review-writer-stop.txt`.

The one-worker `bash scripts/tv-build.sh --fixtures 'assembler/*'`
run exits 0 at 09:17 UTC. It checks all 101 packages, 426
accepted methods and 426 theorems, with zero failures and
zero uncovered methods. Every passing report is memoized after
the library-digest check. Together with the three completed
selectors, the filtered head has 132 fixture memos for 645
accepted methods and 645 theorems. The aggregate
`filtered-fixture-assembler.log` is 309 bytes, SHA-256
`c83542612de7c17a5b93dd46dc5e6f1cbc61044bff871fd986b399179564a9d7`.
The generated driver continues with one worker and without
concurrent fixture or review validation.

### Bounded batches of public theorems

The second ECJ unit was isolated after the assembler run. It
reached the public-theorem phase near 59 minutes and went
from about 13 GB of process RSS to 18,023,000 KiB. At 59 minutes
23 seconds, `ps -T` finds 1,497 threads, 1,495 waiting in
`futex_wait_queue`. The lane's other validation jobs had
ended. The cgroup records the second OOM kill. Lake leaves no
`Tv.olean` and reports exit 137 after 3,660.883 seconds wall
and 3,713.63 seconds CPU. See `filtered-isolated-failure.txt`
and `filtered-generated-memory.tsv`. I stopped the driver
before evaluating later units on this source.

The pinned Lean 4.34.1 `Lean/Elab/MutualDef.lean` uses
`elabAsync` for a closed theorem header and commits its
signature before it schedules body elaboration and kernel
checking. `Lean/Environment.lean` defines
`Environment.toKernelEnv` as `env.checked.get`.
`Kernel.Environment.find?` reads a named declaration from
that checked map. Checking the last theorem's kind there
joins the batch through Lean's existing environment task.

When a document emits more than 256 public theorems, emit
`achates_tv_checked <last theorem>` every 32 theorems. The
command waits for one batch and returns `Unit` after checking
one name. Lean's ordinary module finalization joins a final
short batch.

Fresh emission of all six saved generator packages supplies
46 or 47 joins per unit. The six new `Tv.lean` files match
their predecessors byte for byte after removing the 278 join
commands. `Types`, `Consts`, `Funs` and `Ir` compare equal.
See `theorem-batches-generated-source.log`. The 470-method
probe emits 452 public theorems with 14 joins.

The library completes all 387 jobs, including the two
focused `achates_tv_checked` invocations. The emitter's
179-test suite and CLI install pass. Its new unit test
checks all eight joins in a 257-theorem document and the
one remaining theorem. See `theorem-batches-lean.log` and
`theorem-batches-gradle-retry.log`.

The first `make t0` reaches its wall-clock limit in the cold
Gradle step. Its exact Gradle test and install command runs
in the foreground before restarting the tier. See
`t0-theorem-batches.log` and `theorem-batches-t0-gradle.log`.

The emitted 470-method package builds all 452 theorems via
`bash scripts/lake.sh -C build/C2-T1n/acceptance-20261123/theorem-batches-method470 build Types Consts Funs Ir Tv`.
It finishes in 14 minutes 55.851 seconds wall, with a highest
five-second sample of 43 Lean threads and 4,649,624 KiB Lean
RSS. The build log is 1,170 bytes, SHA-256
`edd0467577e57cfe7c3fe26eb8670cb27ba29d86e0859fd757d76ead31a7bae8`.
See `theorem-batches-method470-memory.tsv` for the samples.
The exact cold Gradle retry exits 0.

The warmed tier compares all 2,193 IR documents, 2,193
manifests and 15,642 Lean modules. It reaches its wall limit
during smoke at host load 6.88. Running the tier's exact
smoke command in the foreground checks the remaining 8,621
affected methods and 431,369 rows with zero failures, errors,
mismatches or timeouts. See `t0-theorem-batches-warm.log` and
`theorem-batches-smoke.log`. The generated row's library replay
checks 19,388 declarations from 273 modules before its first
unit starts.

The memoized `make t0` passes at 45.2 seconds wall and 154.6
judged CPU seconds of 240. The normal hook passes at 45.4
seconds wall and 153.5 judged CPU seconds. Commit
`efa6f2802` installs the batch schedule. See
`t0-theorem-batches-memo.log` and `commit-theorem-batches.log`.

The 470-method package's emitted source compares byte for
byte with the activation-filter probe after removing its
14 join commands. See `theorem-batches-method470-source.log`.

The fresh cycle-family run checks 34 inputs and 168
theorems, with a largest declaration of 74,315 heartbeats
and the same one-past coverage records. No member's
`eq_def` is realized. The 2,852-byte log
`theorem-batches-family.log` has SHA-256
`5498cfc572c03783bc6f8558c4abcb4508d523b9a1f94e651471e88f09e7f3dd`.
The fresh `aloop` 137 package has the block and caller
refusals, emits no validation record and passes
`bash scripts/tv-check.sh` with zero accepted, validated or
uncovered methods. See `theorem-batches-aloop-rejected.log`.

The checker self-test passes all 22 plants, 22 honest forms
and the wrapper checks on this digest. The `document/*`
and `ecj/review/M3-T3b/*` selectors publish a total of 16
passing memos for 72 accepted methods and 72 theorems
after their digest checks. See
`theorem-batches-short-checks.tsv` and the three test logs
named by that run.

The fresh `ecj/review/M3-T1*/*` selector checks its 15
packages, 147 accepted methods and 147 theorems. The three
completed selectors publish 31 memos for 219 accepted
methods and 219 theorems with zero failures or uncovered
methods. See `theorem-batches-short-checks.tsv` and
`theorem-batches-fixture-first.log`. The generated replay
continues in isolation after these jobs finish.

### First generated proof verdict

On the batch-check library the first ECJ unit reaches Lean's
proof diagnostics. It samples at most 52 Lean threads and
17,972,556 KiB process RSS. Container memory reaches
17,178,894,336 bytes, with the OOM-kill counter still at two.
The unit fails in `lake build Types Consts Funs Ir Tv` after
4,967.906 wall seconds and 4,951.15 CPU seconds. Lake leaves
no `Tv.olean`, so the unit has no validation memo. The driver's
189,352 KiB sample misses Lean. Independent samples in
`theorem-batches-generated-memory.tsv` total 80,315 bytes,
SHA-256 `ca52f436a44d65869ab9cda8f462d0162a038a066bc775d41679d694b7c30a80`.

The 12 errors are on the forward proof path. The log reports
eight unknown free variables, two `model_bind_if` application
type mismatches and two simulated join-local mismatches. Its
deciding lines are 5–66 of
`theorem-batches-generated-reports/52ed2c421edc686e5c34.log`.
That log is 4,560 bytes, SHA-256
`1cd684e8c096223bd308b6e7b3ba3ff54c3efd007c7de3eb340eadc082558d44`.
The serial row is stopped after the first verdict.

`replay-generated-failures.py` projects each failing group
from the saved unit's IR. It retains the original method
records and closes the set over their referenced method ids.
The strict checker identifies unused class and constant
records. The projection then checks and emits each resulting
3- to 6-method package through the normal CLI. All original
failing methods still have accepted manifests, and all 12
Lean failures recur at the same statement paths across the
seven packages. See `generated-failure-witnesses-valid.log`
and `generated-failure-witnesses/gen.G*/lean.log`.

### Scoped helper continuations and immediate returns

The seven reduced packages also fail against a scratch
archive of `main` at `e70ea719b`. Nine diagnostics match
the same failing statement and cause. On the three callers
in `gen.G0002` and `gen.G0004`, that library reaches the
default heartbeat limit before the respective callee failure.
The archive uses the preceding preamble form. See
`generated-failure-baseline.log` and the
`baseline-lean.log` files in the seven witness directories.

A scope probe in `Walk.helperModel` identifies the same
continuation shape for the eight free-variable errors and
the two application mismatches. The continuation holds a
local result expression introduced after the helper's
lexical context was saved. `factorSpine` can name a suffix
with no formal parameters. Its local declaration has type
`JResult A`, and ordinary function lets have a forall type.
`closeHelperAliases` now expands both kinds of result
aliases in their original context before the switch to the
helper context. Lean's `Meta.transform` visits the expression
inserted by `Expr.beta`; applying a let value to an empty
argument array obtains that value. The helper still
generalizes scalar inputs through its actual parameters.
See `generated-scope-witnesses.log` and the per-package logs.

The suffix fix lets nine of the original failing theorems
close and reaches a backward join in `gen.G0002#m1(J)Z`.
The three remaining errors all occur at immediate returns.
Their join witnesses demand older values for locals that
these return expressions never read. The join now derives
the required locals from the first statement when it is a
return, including names read by conversion and binary
operations. Existing bindings for model captures and join
arguments still supply the exact `Sim` proof required by
the helper. The kernel checks the original theorem in both
directions.

Two focused module tests check both directions with
kernel-checked proof terms. On the scratch baseline, the
loop suffix example fails at its loop's branch with an
unknown free variable. The immediate-return example fails
at the return with a mismatch for local `i`. All seven
projected packages build after the repairs, including all
12 original failing methods. See `generated-repair-focused.log`,
`generated-return-witnesses.log`,
`generated-repair-unit-baseline.log` and
`immediate-return-unit-baseline.log`.

The focused tests, all 387 library jobs and the promise hash
check pass on the repair. The cold `make t0` stops in Gradle.
Its exact foreground Gradle test and install command then
exits 0. The warmed tier passes in 20.0 wall seconds and
64.2 judged CPU seconds. The normal hook passes in 17.6 wall
seconds and 57.1 judged CPU seconds. See
`generated-repair-library.log`, `generated-repair-promise.log`,
`t0-generated-repair-warm.log` and `commit-generated-repair.log`.

The 34 cycle-family packages again check 168 theorems.
The largest declaration is `Face_live_45_2_rw.caller.tv`
at 74,315 heartbeats. Each one-past case retains its
coverage record. The family checks that no block member's
`eq_def` is realized. The 2,852-byte
`generated-repair-family.log` has SHA-256
`c050bac7f0446e8b301ba3da78b068d0a164eb348cfc724ed006f31f99d0a6bf`.
The shallow and deep M12-T5b runs both exit 0 on the repair.
The deep run checks all seven pinned mutant outputs.

The normal checker, invoked with each emitted package and
its projected IR and manifest, validates all seven witness
packages. They total 28 accepted methods and 28 validated
theorems, with zero uncovered methods. This includes the
12 methods reported by the full-size failure. See
`generated-repair-checker.tsv` and the `tv-check.log` files
under `generated-return-witnesses/`.

The checker self-test passes on the repair, including all
22 plants and 22 honest forms. The checked 137-load
`aloop` package again builds with no validation records.
See `generated-repair-self-test.tsv`,
`generated-repair-checker-self-test.log` and
`generated-repair-aloop.log`.

The repaired `ecj/review/M3-T1*/*` fixture run completes
15 packages and 147 theorems, all accepted and memoized,
with zero failures and zero uncovered methods. The other
two previously qualified selectors share one invocation
of `tv-build.sh` under the glob
`@(document/*|ecj/review/M3-T3b/*)`. It selects the same
16 packages. See `generated-repair-fixture-first.log` and
`generated-repair-fixture-union.log`.

The repaired 470-method package builds all 452 theorems
from the existing source and its 14 join commands. It
takes 19 minutes 10.934 seconds wall while the checker and
fixture runs are active. See the 258-byte
`generated-repair-method470.log`, SHA-256
`02aff2cbd8ca7ed16b137f8158e53e8d699db96968aad42d381a2fd101d69088`.

Both M12-S7 runs exit 0 on the repair. The deep run closes
32 control theorems, refuses 32 planted twins and agrees
with the JVM on 208,869 rows across 53 methods. All 53
corresponding package theorems close. See
`generated-repair-M12-S7.log` and
`generated-repair-M12-S7-deep.log`.

The two remaining fixture selectors publish 16 passing
memos for 72 accepted methods and 72 theorems. The repaired
digest now has 31 passing fixture packages, 219 accepted
methods and 219 theorems, with zero failures or uncovered
methods. Both C2-T1k review invocations also pass.
See `generated-repair-fixture-union.log` and
`generated-repair-T1k.tsv`.

The shallow and deep runs for C1-S4, M6-F2, M6-F4 and
M6-F5 also pass on the repaired library. See
`generated-repair-C1-S4.tsv` and `generated-repair-M6.tsv`.

The repaired proof-model review runs pass in shallow mode
for M8-T7-r9 and M12-T6a. Their deep invocations again
treat `--deep` as the checkout path. M8-T7-r9 exits 2
at the `cd` on line 5, logged on lines 1–2 of
`generated-repair-M8-T7-r9-deep.log`. M12-T6a exits 1
after its `cd` on line 8 and the ensuing CLI path failure,
logged on lines 1–4 of `generated-repair-M12-T6a-deep.log`.

### Session checkpoint on 2026-11-23

The first full-size verdict took nearly 83 minutes. The last
part of the eight-hour session was used to close and validate
its seven reduced witnesses and to obtain durable fixture
results on the repair. The next full-size command is
`JOBS=1 bash scripts/generated-tv-sem.sh tv`. It starts with
`gen/ecj/s20261116/c0000` and the six saved sources with the
278 batch joins. Run it in isolation on the repaired proof
library. The six full verdicts and their CPU, RSS and theorem
timings, the run over all 2,193 fixture packages, the patch
judge and the remaining review-set acceptance are pending.

### Golden scope on the resumed head

`git merge main` reports up to date on `4aaf865ef`, with C2-T1w
and C2-T1zc in its history. Against `main`, `git diff --name-status
main -- tests/fixtures/expected` lists 1,748 changed `Tv.lean`
files. The zero-context diff adds 560,118 `achates_tv_*` command
lines and 542,184 blank lines. Every original line is preserved.

### Full-size build reached the lane memory limit

`JOBS=1 bash scripts/generated-tv-sem.sh tv` on `4aaf865ef`
replayed 19,391 library declarations from 273 modules. The
first ECJ unit failed in `lake build Types Consts Funs Ir Tv`
after 4,502.855 wall seconds and 4,559.22 CPU seconds. Lake
reported exit 137 from Lean. The cgroup recorded one OOM kill,
and no `Tv.olean` or passing memo was written. The runner's
RSS sampler missed the Lean process. The process-group samples
reached 18,314,060 KiB for Lean and 17,178,415,104 bytes for the
cgroup, with at most 42 Lean threads. I stopped the row by its
saved PID after the first verdict.

The deciding lines are 3–5 of `scoped-full-generated-reports/52ed2c421edc686e5c34.log`
under `build/C2-T1n/acceptance-20261123/`. That log is 1,116 bytes,
SHA-256 `d97286d973a097baf49545fa76593890fdd88a42450a3f67248affd2d3e74e59`.
`scoped-full-generated-memory.tsv` is 70,627 bytes, SHA-256
`80744cdfd1bb4d8dabcc32cfcdfbea9f9b23fd12883d16af64c8d13e3ef65a3b`.

### Share ancestry preparation within a command

The ECJ source runs 22,800 `achates_tv_class_node_member` commands
immediately before a subclass command for the same actual and
expected classes. Lean 4.34.1 retains each parsed command's snapshot
through module elaboration. `Lean/Language/Lean.lean` publishes its
result and info tree separately, and `Lean/Elab/Frontend.lean` gathers
the info trees when writing the `.ilean` file.

For an expected class present in the writer's class records, use the
subclass command to prepare both certificates. The membership
step uses the actual class's selected record and the already named
membership of its direct parent. The subclass step adds the selected
expected class equation and uses the membership just prepared, or the
existing prefix certificate for an incomplete chain. Emit the commands
in the existing parent-first order. An absent expected class still has
its explicit membership command, since the separate class filters can
read membership for that query even when `Sem.subclass` returns `none`.
Both certificates still have their original closed keys and kernel
checks. The change removes one command snapshot for each present pair.

The ECJ unit also emits 45,596 expected-word queue-head commands.
Pair consecutive ticks of the same queue head. Use one term
elaboration for the document and run two existing `head` steps in
it. The second step uses the first step's checked result, the same
way as a separate command. Each command follows at most two named
source edges or checks two bounded parts. An odd final tick retains
the single-step form. The command shares one ordinary heartbeat
count across the two steps. Queue order, the list of staged ticks
and the resulting word certificate stay the same.

I also tried `Lean.Elab.withEnableInfoTree false`, which restores
the previous flag after the action in `Lean/Elab/InfoTree/Main.lean`.
The diagnostic wraps the first 24,000 preparation commands of the
saved ECJ unit. Both copies build. Their peak RSS readings with the
flag enabled and disabled are 5,798,980 and 5,755,492 KiB. This
probe supplies no case for changing editor information in production.
See `info-retention/PrefixInfo.time` and `info-retention/PrefixNoInfo.time`.

The focused ancestry and paired-queue tests pass. Fresh emission
removes 42,946, 42,912, 42,596, 42,562, 44,246 and 44,212
preparation commands in ECJ, javac and kotlinc order, chunk zero
then one. The emitted `Types`, `Consts`, `Funs` and `Ir` files
compare byte for byte. Expanding each queue-head pair and dropping
the standalone membership lines gives the original command and
theorem sequence. See `compact-prefix-generated-sources.log`.

The golden regeneration checks 2,193 IR documents, 2,193 manifests
and 15,642 Lean modules. It updates 510 `Tv.lean` files. The diff
against `main` still has no deleted golden lines, and its only
changed golden paths are the original 1,748 `Tv.lean` files.

The Gradle test and install command, the 387-job library build,
and the focused paired-queue test exit zero. The first `make t0`
finishes all steps but exceeds the tier budget. Its smoke run
passes 10,853 methods and 548,204 rows. The warmed `make t0`
then passes in 50.3 wall seconds and 140.0 judged CPU seconds.
See `t0-compact-prefix.log` and `t0-compact-prefix-warm.log`.

The next command is the isolated one-worker generated replay
over the six freshly emitted `Tv.lean` files. The earlier first
unit's OOM is the only full-size verdict on the repaired proof
library before these preparation changes.

### Derive direct-root ancestry from the prepared class chain

The compact-source replay at `daa6609ff` reaches the memory cap
again. The first ECJ unit reports `Lean exited with code 137`
after 4,183.031 wall seconds and 4,234.46 CPU seconds. Its highest
sample is 17,863,940 KiB for Lean and 17,179,029,504 bytes for
the cgroup. The run records two additional OOM kills and no passing
memo. The deciding lines are 3–5 of
`compact-prefix-full-generated-reports/52ed2c421edc686e5c34.log`
in the same workspace record directory. See also
`compact-prefix-full-generated-memory.tsv` (66,583 bytes, SHA-256
`1690ed0bd32b011746a737d7a20da3c222e5ad1cac70f1930ed884945e5d4511`).

Each root and each class directly below `Object` or `Record`
already has a named `Sem.classChain` equation. `PreparedClassChain`
builds root chains with one step and the empty list. A successful
child adds one step and one record to that already checked list.
A complete chain with at most two steps thus contains zero or one
records. The `Sem.subclass` complete-chain branch first selects the
expected class, then searches the actual class's chain.

For these actual classes and a present expected class, the emitter
can omit the per-pair command. The reader takes the prepared
class-chain and selected-class equations. It checks membership by
reducing just the empty or singleton chain and uses its reflexivity
proof directly in `subclass_chain`. A longer chain can use the same
calculation when it asks for the membership of its short parent.
Missing targets, incomplete chains and nontrivial chains retain
the existing preparation. The chain certificate determines whether
the bounded reader applies even if the emitter supplied an
inconsistent schedule.

The six units also contain sealed subclasses one record further down.
The same bounded calculation covers the first two records. A complete
chain with at most three steps has at most two records. The emitter can
see those two edges from the actual class and its parent. A longer
chain still requires its named membership steps. The focused test uses
a three-record chain to exercise that boundary.

The 62-theorem `gen.G0002` projection compares the tactic's info
collection enabled and disabled. Both versions write checked `.olean`
files, with peak RSS of 3,556,460 and 3,555,000 KiB. See the logs
under `proof-info/` and `proof-info-diagnostic.log`.

The focused class-source, subclass, value-layout, decoder-tag and
word tests all pass. The full two-record schedule removes 22,800
subclass commands from each ECJ and javac unit and 22,650 from each
kotlinc unit compared with `daa6609ff`. The four model and IR
modules are byte-identical for every unit. The scoped golden check
still adds lines only within the 1,748 `Tv.lean` files against
`main`. See `two-class-focused.log`, `two-class-generated-sources.log`
and `two-class-goldens.log`.

The Gradle test and install command and the promise hash check pass.
The first `make t0` finishes the smoke run with 10,853 passing methods
and 548,204 rows, then reports the tier over budget. The warmed run
passes in 59.9 wall seconds and 198.5 judged CPU seconds. See
`t0-two-class.log` and `t0-two-class-warm.log`.

### Bound pending proof tasks more tightly

The short-chain run at `e4d712d89` replays 19,398 library
declarations. Its first ECJ unit again exits 137 while building
`Tv`, at 4,266.366 wall seconds and 4,306.17 CPU seconds. The
sampled Lean peak is 17,992,192 KiB with 46 threads. The cgroup
reaches 17,178,611,712 bytes and records one additional OOM kill.
The run writes no passing unit memo. See lines 3–5 of
`two-class-full-generated-reports/52ed2c421edc686e5c34.log`
and the 68,805-byte `two-class-full-generated-memory.tsv`,
SHA-256 `6df61e717b014d596a2981ba066850075de677119e07a504ea61667538c89a57`.

At the first sample with at least 30 Lean threads, the new
class preparation lowers Lean RSS by 1,175,724 KiB. The later
rise during theorem checking still reaches the cap. The next
schedule joins after each eight public theorems in a large
package. Lean's existing `checked` environment task joins the
preceding kernel checks, so the tighter interval reduces the
number of pending proof tasks. Every theorem is still elaborated
and checked in the same `Tv` module at its own default count.

All six sources compare byte for byte after removing the join
commands and their blank delimiters. They contain 188, 187,
188, 187, 185 and 184 joins in ECJ, javac and kotlinc order,
chunk zero then one. The focused emitter test checks the same
schedule on 257 small methods. The fixture goldens compare equal.

The Gradle test and install command exits zero. The first
`make t0` passes its 8,621 smoke methods and 431,369 rows, then
reports the tier over budget. The warmed `make t0` passes in
33.4 wall seconds and 90.9 judged CPU seconds. See
`t0-eight-join.log` and `t0-eight-join-warm.log`.

### Architect stop at `Tv.olean` serialization

The eight-theorem schedule on `6ecb0b6ad` reaches module
serialization in the first ECJ unit. The unit reports Lean exit
137 after 4,303.392 wall seconds and 4,346.88 CPU seconds. Its
sampled Lean peak is 18,052,060 KiB with 21 threads. The cgroup
reaches 17,177,325,568 bytes and records two more OOM kills. The
run writes no complete `Tv.olean` or passing unit memo. I stopped
the row by its saved PID after the first verdict.

All four runs in this session left a zero-byte output temporary
file for the failed Lean process in the first package's
`.lake/build/lib/lean/`. The last one is `Tv.olean.tmp.2632555`,
created at 18:55:53 UTC, before Lake reports exit 137. Lean 4.34.1
in `Lean/Elab/Frontend.lean` runs and reports the snapshot tree
and returns on errors before calling `writeModule`.
`Lean/Environment.lean` builds the module data from the checked
kernel environment and passes it to `CompactedRegion.save`.
This puts the failure in the full-module serializer after the
frontend has reported diagnostics and checked the declarations.

The deciding lines are 3–5 of
`eight-join-full-generated-reports/52ed2c421edc686e5c34.log`
under `build/C2-T1n/acceptance-20261123/`. The log is 1,116 bytes,
SHA-256 `62b3a9396936561764cd749d54fb5b4ef135903c93517e66e5f28496f5b1653e`.
The sampled process and cgroup log is `eight-join-full-generated-memory.tsv`,
68,216 bytes, SHA-256 `c6ca8580cc71b7518eb319b24acca5466543cf04bb796c16410311af7772a327`.

The open design question is how to bound what the package
serializes together. The current package build writes one `Tv`
module. `TvCheck/Check.lean` requires each public theorem's origin
to be that module (`theorem.module`), and its layout, reads and
constant audit name the same module. A new proof output form or
build route needs the architect under decision "C2-T1m", item 1
(d). The isolated row retains the six original units and their
input sizes for that decision's acceptance replay.

### Final-head bounded checks

The checker self-test exits zero on `6ecb0b6ad`, including its
honest, kernel, forge, overlap and name cases. The standard model
build and checker validate all 62 methods in the freshly emitted
`gen.G0002` projection. See `eight-join-self-test-retry.log` and
line 954 of `proof-info/two-class-package-check.log`.

The 34-input cycle family checks all 168 theorems, with a maximum
of 74,315 heartbeats at `Face_live_45_2_rw.caller.tv`. Every
one-past coverage case passes. No block member's `eq_def` is realized.
The 2,852-byte `final-bounded-family.log` has SHA-256
`c050bac7f0446e8b301ba3da78b068d0a164eb348cfc724ed006f31f99d0a6bf`.

At the checker's one-past `aloop` case (137 loads), the block
method has `FIXPOINT_BLOCK` and its caller has `UNKNOWN_EXTERNAL`.
The package builds and the checker reports zero accepted,
validated or uncovered methods. See `final-aloop-137.log`.

All seven document probes on the eight-theorem schedule pass.
The preparation maxima below include the bounded writer selection
commands. The final word certificate is `achates_tv_words`, which
replaces the earlier whole-document `expected-words-reduction` probe.

| Document | Theorems | Largest preparation | Largest theorem | Largest word certificate |
|---|---:|---:|---:|---:|
| Largest fixture, 68 methods | 44 | 47,742 | 107,037 | 8,932 |
| 200 methods | 182 | 57,751 | 25,065 | 3,966 |
| 230 methods | 212 | 65,109 | 25,060 | 3,966 |
| 270 methods | 252 | 71,599 | 25,051 | 3,970 |
| 470 methods | 452 | 69,394 | 25,058 | 3,971 |
| Value classes | 218 | 86,721 | 29,742 | 3,966 |
| One candidate | 251 | 97,600 | 29,729 | 3,971 |

The largest theorem in the controlled 200- through 470-method
documents is `rv.Plant.mkUBox.tv` in each case. Counts are displayed
heartbeats. See `final-bounded-documents.log` and the per-document
`measure.log` files below `final-bounded-documents/`. The summary
is 732 bytes, SHA-256
`92b7460b66111cdc5e7149ed2826c24976de5c2e41b0ccbc0a4090bfc1816807`.

Both `M12-T5b` invocations exit zero. See `final-M12-T5b.log`
and `final-M12-T5b-deep.log`.

`bash tests/fixtures/review/C2-T1s/run.sh --deep .` completes
with six failures for the reviewer. The honest `g257` and
`p600` controls pass validation and print comparison. Six plants
fail while building `Tv`, before checker invocation. See lines
25, 29, 34, 36, 37 and 41 of `final-C2-T1s-deep.log`.

| Plant | First `Tv` build error |
|---|---|
| `g257 methods-part-missing` | Unknown `Ir.«#methodsmethodspart0»` |
| `p600 methods-part-missing` | Unknown `Ir.«#methodsmethodspart0»` |
| `p600 methods-boundary` | `tv.source.bound` |
| `p600 methods-flat` | Unknown `Ir.«#methodsmethodspart0»` |
| `p600 methods-extra-part` | `tv.source.unprepared` |
| `p600 constants-flat` | Unknown `Ir.«#constantsconstantspart0»` |

The remaining generated row, the unfiltered fixture row, the patch
judge, prover regeneration, the gate and review remain open.
`make t0` passes for the stop record in 14.4 wall seconds and
16.5 judged CPU seconds. See `t0-serialization-stop.log`.

## C2-T1zf resumption at five programs per unit

Merged `main` into C2-T1n at `d88e15cff` on lane L, cores 8–11
with a 16 GiB cgroup. The merge brought the C2-T1zf decision and
plan amendment. The product source and fixture goldens are identical
to the serialization checkpoint. The block design and boundary
results above still apply to this source.

```sh
bash scripts/gen-step.sh --count 50 --chunk 5 --seed 20261116
```

The generator exits zero. All 8,639 compared methods pass across
30 units. It compared 1,734,978 rows with zero mismatches, timeouts,
crashes or errors. See `chunk5-generator.log` under
`build/C2-T1n/acceptance-20261123/`.

Before running the generator, I saved the six previous manifests
under `chunk25-manifests.json`, because both chunk sizes use
`build/gen/s20261116-n50/lean`. The probe `compare-chunks.py`
compares the multisets of compiler, method ID and verdict across
the old and new manifests. They contain the same 9,139 distinct
rows. All 30 new documents pass the writer's 256-record threshold.
They hold between 294 and 316 methods. The manifest inventory
includes closure methods, so it has more rows than the differential
reports. See `chunk5-inventory.tsv`.

| Evidence | Bytes | SHA-256 |
|---|---:|---|
| `chunk5-generator.log` | 20,350 | `51f168f1addb4ec99b802598ed0e23307ff58c5cda8472f4197e6979bb41fe12` |
| `chunk5-inventory.tsv` | 596 | `2c066e3112ed8380454519b34249aea4f217d90ca63820408d840fba1696579a` |

For the isolated first validation, `first-tv-unit.sh` uses the
generated-row script's own hash, library replay and timed worker
for `ecj/c0000`. `watch-command.py` samples Lean RSS grouped by
package working directory, cgroup memory, anonymous memory and
the cgroup OOM counter every five seconds. The standard row then
uses the first worker's observed peak, rounded up in GiB, to set
the planned job count. Per-theorem timings use the same synchronous
command-elaboration measurement as the M12-T5a probe, on a source
copy. They observe pinned Lean's `IO.monoNanosNow` before and after
`elabCommand`, including the synchronous kernel check. They are
elapsed times. The standard row's worker reports provide CPU time,
elapsed time and sampled peak process-tree RSS.

The guava entry inventory is prepared using the same public
`ClassPath.classes`, `Lifter.methods` and `MethodInfo.hasNoCode`
route as `Scanner.scanUnit`. The jar is guava 32.1.2-jre from the
read-only Gradle cache and matches SHA-256
`bc65dea7cfd9e4dacf8419d8af0e741655857d27885bb35d943d7187fc3a8fce`.
The inventory names 15,544 methods with code. The C2-T1zf scan
reported 15,456 entry verdicts. The extraction will use all named
methods and measure the resulting document.

### Guava's whole-document inventory

The jar alone fails extraction at `ClosingFuture#<init>`. The
scratch JVM cannot link `InternalFutureFailureAccess`. Guava's
embedded Maven POM lists `com.google.guava:failureaccess:1.0.1`.
I added the bundled dependency from the same read-only Gradle
distribution (SHA-256
`a171ee4c734dd2da837e4b16be9df4661afab72a41adaf31eb84dfdaf936ca26`)
and ran the same entry inventory. The dependency jar contributes
two closure methods. No Guava entry was dropped.

```sh
ACHATES_NO_REBUILD=1 bin/achates extract --classpath "$guava:$dependency" \
  --compiler javac --closure "@$trial/guava/entries.args" --out "$trial/guava/guava.ir.json"
ACHATES_NO_REBUILD=1 bin/achates check --out "$trial/guava/guava.manifest.json" "$trial/guava/guava.ir.json"
ACHATES_NO_REBUILD=1 bin/achates lean --manifest "$trial/guava/guava.manifest.json" \
  --out "$trial/guava/pkg" "$trial/guava/guava.ir.json"
```

All three commands then exit zero. Extraction holds 15,546 method
records, 1,161 classes and two constants. The checker accepts
384 methods and rejects 15,162. The emitter writes one theorem
for each of the 384 accepted methods. The emitter's `Tv.lean` has
746,679 preparation commands and public theorems, of which
315,639 are subclass commands and 179,000 are subclass-prefix
commands. `ClassSchedule.subclasses` iterates prepared ancestry
names for each requested target. The package is within both
proposed document bounds.

The build command `bash scripts/lake.sh -C "$trial/guava/pkg"
build Types Consts Funs Ir` exits zero. It uses 111.133 CPU
seconds and 64.625 wall seconds. The Guava processes peak at
4,875,816 KiB sampled RSS. The lane also hosts the first generated
worker during this sample, and its combined cgroup peak is
7,756,312,576 bytes with zero OOM kills.

| Input or evidence in `guava/` | Bytes | SHA-256 |
|---|---:|---|
| `entries.args` | 1,673,304 | `ef9f825ff96c9b936564feb77a56942b33d3fbc7b294329d101163f1e2cfb07c` |
| `guava.ir.json` | 11,055,905 | `3f4e7ebbb19b26b2401cea83949668712775ab9285dedadc7c21389c9518182b` |
| `pkg/Ir.lean` | 10,097,717 | `f1b109a08ff1f42beb245ef06512e4df50a7f57a9bec98c5392dc96ccfc0d561` |
| `pkg/Tv.lean` | 103,618,897 | `bc9dc5a72dc97bd110be585642bcfb0cf5d2e81bd2f74ae49fff51aa372c97d3` |
| `model.log` | 312 | `11efd80b7a5cc687ddf271edff49a08190bbdf8a3e6444e2b03e9948ec2a96bf` |
| `model.memory.tsv` | 3,002 | `2680819f995a96a443bda3be764f4e1e8421f32aaf717aa385555cc5a8accaa8` |

The subclass commands cover 1,245 actual names and 500 target
names. `ClassSchedule.prepare` adds field target types from every
class record before emitting the cross-product schedule. This
explains a difference between the two inputs. The first generated
unit has 306 theorems and 25,836 commands and theorems. Guava has
384 theorems and almost 29 times as many commands and theorems.

### Architect stops in the first generated unit and Guava

The standard generated-row timed worker built the first ECJ
unit's `Tv` in 621 seconds. The independent checker reports
306 accepted, 306 validated and zero uncovered. The worker
then fails in statement listing at the default compiler
recursion limit, with `List.flattenTR` in the inline stack.
Its verdict is `fail  gen/ecj/s20261116/c0000  statement listing`.
The worker took 1,120.627 wall seconds and 1,130.30 CPU seconds.
The package's Lean processes reached 5,695,564 KiB sampled RSS.
The cgroup peak of 11,566,866,432 bytes covers the overlap with
the Guava commands. No OOM kill was recorded. The worker's own
process-tree sampler missed the Lean descendants in this run
and reported only 252,920 KiB. The separate RSS sampler supplies
the package peak.

The exact statement-listing invocation reproduces in isolation
with exit 1 on the already validated product.

```sh
run="$PWD/build/gen/s20261116-n50/lean/ecj/c0000"
bash scripts/lake.sh --root "$PWD" -C "$run" env lean --run "$PWD/scripts/check_statements.lean" \
  Types Consts Funs Ir Tv --manifest Ir.doc "$run/.achates-manifest.json" "$run/.achates-ir.json"
```

`scripts/check_statements.lean` closes the input document term by
substituting checked kernel definitions. `closeInputTerm` maps
`List.flatten` to the core's equal executable spelling
`List.flattenTR`. `wordsAudit` compiles the resulting single
closed term with `Meta.evalExpr` before it emits any listing rows.
This stage needs a route for writer-part documents that preserves
the inert input and word-audit rules. The lister and the IR writer
are outside C2-T1n's paths under decision "C2-T1m", item 1 (d).

Guava's full `Tv` build reported 29 default-heartbeat errors in
`achates_tv_select` at source lines 87–140. They appear when Lake
flushes the output after I stop the running Lean process by its
sampled PID. The stopped run used 942.502 CPU seconds and 942.641
wall seconds. Guava's `Tv` process peaked at 5,651,364 KiB sampled
RSS and the overlapping cgroup reached 10,259,562,496 bytes.
There was no OOM kill. No complete Guava `Tv` artifact was
produced, so the checker was never reached.

The first error reproduces in isolation with exit 1. The prefix
uses 87 verbatim lines from the real Guava package and contains
its original writer-source commands and its first two selection
commands. The command at line 87 times out in `isDefEq` while
selecting `com.google.common.base.Ascii#<init>()V` in the second
method leaf.

```sh
head -n 87 "$trial/guava/pkg/Tv.lean" > "$trial/guava/GuavaFirstSelection.lean"
bash scripts/lake.sh -C "$trial/guava/pkg" env lean "$trial/guava/GuavaFirstSelection.lean"
```

`SourceSelect.prepareCodes` declines the numeric-key proof path
when the leaf holds more than 8,000 UTF-8 key bytes.
`SourceSelect.prepareLeaf` then asks Lean to reduce
`List.find?` and check the resulting equation. Guava's first
two method leaves hold 19,953 and 21,208 key bytes. The
corresponding ECJ leaves hold 6,298 and 1,219. The Guava
selector's per-command heartbeat failure is independent of
the ancestry schedule's command count.

The ancestry schedule independently fails the construction
condition for the proposed document bound. IR spec §2.6
includes classes through superclass, field-type and subclass
closure. It does not bound that class set by the method count.
`ClassSchedule.prepare` gathers field targets from the entire
class set and `ClassSchedule.subclasses` walks the entire
ancestry order for each target. For the 61 missing targets
in Guava, it emits 1,245 membership commands apiece, or
75,945, as well as the subclass work. Adding class records can
increase the work emitted for existing parts at fixed method
and theorem counts. These commands need a bounded class
preparation schedule for C2-T1zf's two-bound construction.

| Evidence under `build/C2-T1n/acceptance-20261123/` | Bytes | SHA-256 |
|---|---:|---|
| `chunk5-first-reports/52ed2c421edc686e5c34.log` | 117,529 | `d0efad62b9793999d4be728140f46a1879627d2a221d03a930d373ca2486056a` |
| `chunk5-first.memory.tsv` | 50,411 | `f255b90c65ebb1a544703fe80f9e53b7d14babf9dd2c9420969650af5586d876` |
| `chunk5-first-listing.log` | 268 | `ed2fea42d989958b51522b22963fd42cdef84542c3dc37c6aebde14c2bb64eee` |
| `guava/translation-validation.log` | 9,680 | `83c700f0add5aa909923e11c7f2ed154bf086e4aa205a9f9f899635c6fe57561` |
| `guava/translation-validation.memory.tsv` | 42,153 | `f4729bf3678795e697693a8d6ff562f9d4fa3f98e263cdee1cb336b9b4b47b24` |
| `guava/GuavaFirstSelection.lean` | 5,816 | `f93294e800036896b880e7458a4faf29197de61ee18664d48f737943327e9f8f` |
| `guava/first-selection.log` | 388 | `109afb48aa9b05b012a0d8f528d19f793cffc46cabb3ef4d60611a45bb3a249f` |

The deciding generated-worker lines are 3–4 and 1192–1198.
Guava's first timeout is line 5 of its full log and line 1
of the isolated prefix log. The current fixture golden diff
still has 1,748 files, all `Tv.lean`, with 985,112 inserted
command or spacer lines and no deletions.

Both stops are covered by decision "C2-T1zf", item 3. The
remaining generated row and unfiltered fixture row await a
route for the lister and the large-document preparation.
The person's A/B choice is still pending. The product source
and checker configuration were untouched in this resumption.

The pre-commit `make t0` exits zero in 14.1 wall seconds
with 14.9 judged CPU seconds of 240. See `chunk5-t0.log`.

## C2-T1zh resumption and command-count stop

Merged main at `7b1e8148e` with `Merge C2-T1zh` at
`7ba1117a6`. C2-T1zi was absent from main and the document-bound
choice in STATUS.md was still open. The original block source
design is under “C2-T1v resumption” and “C2-T1w merged”. The current
fallback uses the adopted five measures with N_TV = 2,048 and
A_TV = 16,384, the other three checker constants, and the carried-width
limits from C2-T1ze. Every partial-fixpoint member is unfolded by its
prepared equation. The stop below concerns the document schedule.

### Selection and class preparation design

`SourceSelect.prepareCodes` and `selectLeaf` choose a whole-leaf
`List.find?` reduction above the key/needle byte cutoff or on a
candidate collision. `ActiveLeaf.encode` uses the same byte cutoff
to choose the membership schedule. Prepare code equations separately
from searches. Each encoding command names a contiguous slice of
one source leaf with a fixed total byte allowance. An individual key
can occupy its own slice. Check each slice's original key projections
and record positions. Combine their equations in source order with
the mapping theorem for flattened lists and a fixed fan-in. Cache
a needle equation as a fact about its literal, independent of the
leaf.

For selection, compare the named numeric codes first. Use the
original key only on records sharing the candidate code, in order.
A matching candidate supplies an exact-key proof and a mismatching
one supplies a literal inequality. The proof that every exact hit
has the candidate code licenses skipping the other records. This
keeps first-match semantics, including duplicate keys and the
distinct lifted-only predicate in `InactiveRows`. For constant
point selection in `PreparedConstants`, apply the same construction
to the owner, field name and type of the projected key. Its current
general predicate reduces the bounded writer leaf. It has no size
branch but also has no staged string-key preparation. The pinned
Lean source `Lean/Meta/StringLitProof.lean` establishes literal
inequality through `String.ofList_injective` and a single differing
character or a nonempty suffix. A reduction of `String.decEq` over
every original record is unnecessary.

Activation can reuse the slice equations via a proved relation
between code membership and exact string membership. The active
names take the same slice preparation. Use the exact-name evidence
on code collisions, or prove the digit encoding injective to
discharge the collision case once. The existing `ActiveLeaf.Filters`
proof assembles the masks in source order. For multi-node active
lists, compose membership from named child facts. Joined code
comparisons use a fixed number of prepared slices and keep their
original order. For class-chain membership,
`PreparedNodeMembership.short?` and `ClassSchedule.shortChain`
currently choose a reduction for chains of at most three steps.
The per-part class route must use one prepared-edge rule at every
chain length.

For the class side, distinguish actual names from targets.
`module` gathers actual method types, allocation and cast names
and field owners from `Kinds.classes`, which closes over field
types and permitted descendants. It gathers exception requests
from `Kinds.thrown`. `ClassSchedule.prepare` adds all class
records, the object types of their fields, and the ancestors of all
of those names. `WordSchedule.queries` also selects the names
reached by expected-word searches. The current subclass targets
are the method class names, the object field types used by the
layout obligations, and the roots of the sealed trees. Decoder
targets are method class names with a record. Missing expected
classes can share one checked absence and the universal
`subclass_missing` consequence. Ancestry, fields, complete chains,
and bad-cycle closure are per actual name. Keep prefix facts distinct
from complete-chain membership. A prefix stops at a target before
looking up its superclass even when the full chain fails.

The proposed class schedule groups names in fixed-size segments
of the topological ancestry order, with cycle members routed by
their own checked closure or target-rooted prefix order. One
target/segment command combines already prepared ancestor evidence
and produces the row facts for a bounded segment. Decoder and
layout folds consume those facts per class-source part. The
variant ancestor and membership work also needs a segment rule.
Replacing only the three commands in `subclasses` would leave
`variant_parent` and the decoder's variant-membership loops
emitting per-pair work.

The existing writer's class parts charge field nodes as well as
class records. `IrLeanWriter.RecordWriter.record` outlines record
children to stay within 256 nodes. `records` then packs the
remaining nodes into source leaves. Guava's saved package already
has ten named class writer leaves at 1,161 class records. Eight is a
bound on uniformly packed 256-name segments at 2,048 names. Class
selection, weight, layout and decoder commands that consume the raw
writer tree need that distinction in their count argument.

### Command inventory and bound check

Use T for covered public theorems, M for method records, K for
constant records and C for class-side names. The proposed ceilings
are T ≤ 512, M and K ≤ 16,384, C ≤ 2,048. The table counts emitted
commands, including the families that currently contribute none
on some inputs. Names omit their common `achates_tv_` prefix.
P_m and P_k count the writer nodes for methods and constants,
including their root. P_c counts the writer nodes for classes.
P_c is O(C) because each nonempty leaf contains a class record.
The ancestry segments in the design have S = ⌈C / segment size⌉
parts. Both P_c and S must appear when the commands read different
representations. A fixed JDK row inventory contributes a constant.

| Emission site | Command families | Count driver |
|---|---|---|
| Writer and metadata preparation | `source`, `writer_source`, `metadata_source`, `metadata_visit`, `metadata` | P_m + P_k + P_c and the entry/helper trees, which have at most M rows each |
| Key preparation design | Writer selector code slices and joins, active-name code slices and joins, needle equations | At most one slice per key and bounded joins, per writer or active source. At most O(M + K + C) distinct original record keys plus the scheduled needles |
| Point selection | `select`, `live_select`, `constant` | (M + fixed JDK inventory) × P_m for method and live keys, C × P_c for class keys, K × P_k for constant keys |
| Activation roots and closure | `activation_record`, `activation_root`, `activation_edge`, `activation_reach`, `activation_included`, `activation_complete`, `selected_index` | At most M roots and M plus the fixed JDK inventory of reachable IDs per root. At most one discovery edge per reached ID for each root |
| Activation source and selection | `active_leaf`, `active_join`, `active_members_part`, `active_members`, `sparse_parent`, `sparse_leaf`, `sparse_inactive`, `inactive`, `call_record_subset`, `call_part_subset` | Per active source node or bounded comparison batch. The number of active sets, their IDs, and the staged method parts are bounded by M, the fixed JDK inventory and P_m |
| Read coverage | `reads`, `empty_reads`, `read_leaf`, `read_join`, `read_record_any`, `read_part_any`, `any`, `read_inventory_part`, `read_record_coverage`, `read_part_coverage`, `read_inventory`, `static_coverage` | Per active root, ID, source part, inventory part or static read key. V-STATIC-1 requires a constant record for every static read, so there are at most K distinct keys |
| Scalar frames and output | `route_record`, `route_part`, `scalar_row`, `scalar_part`, `scalar_frame`, `scalar_entry`, `helper`, `checked`, public theorem | Per active ID, node, root or accepted entry as appropriate. At most M helper commands and T public theorems |
| Class sources and ancestry | `select`, `any` for superclass lookup, `class_chain`, `class_bad_member`, `class_bad_closed`, `class_chain_bad`, `class_last`, `tree_root`, `class_fields`, `class_names`, `exception`, bad-cycle `active_leaf` and `active_join` | O(C × P_c) point lookups and O(C) per-name ancestry and closure facts |
| Subclass, layout and decoder | `subclass_prefix`, `subclass_prefix_bad`, `class_node_member`, `subclass`, `contains` for cycle membership, `class_predicate`, `tree_fields`, `value_fields`, `decoder_node`, `decoder_exact` | Existing pair loop is O(C²). The proposed segment schedule gives O(C × S) for its replacement. Folds over raw sources still use O(C × P_c) |
| Variant and class typing | `permits_begin`, `permits_visit`, `permits_end`, `permits_finish`, `variants`, `variant_parent`, `variant_selected`, variant `any` and `contains`, `class_type_plain`, `class_type_tree`, `class_type_list`, `class_type_field`, `class_type_variant`, `class_type_bad`, `class_type_closed`, typing `active_leaf` and `active_join` | Per name, direct permitted edge, bounded source part, or current variant/ancestor pair. V2–V6 constrain permitted edges to the declared tree. Variant pair dispatch still needs the segment rule above |
| Component and singleton | `component_member_at`, `component_layout_begin`, `component_layout_member`, `component_layout_finish`, `component_dependencies_at`, `component_step_at`, `fixed_point`, `fixed_point_member`, `fixed_point_equation`, `packed_step`, `helper_scope`, `helper_order_begin`, `helper_order_step`, `helper_order_finish`, `helper_order_reached`, `singleton_component`, `singleton_step`, `forward_target` | Per covered method, loop or function of one eligible mutual block. The block's per-member work is under C2-T1ze. The number of loops is a method-body quantity, with IR's own loop-ID range |
| Expected words | `word_weight`, `word_class`, `word_empty`, `words`, `word_start`, `word_head`, `word_seen`, `word_advance`, `word_close` | The first five scale with class parts, distinct class names or active roots. The last four are scheduled by queued occurrences, a dimension absent from T, M, K and C |

### Reproduced stop at expected-word queue multiplicity

`WordSchedule.search` enqueues each object field type, retaining
duplicates. It emits a `word_seen` command for every prior
point at each nonempty queue point. Even a field type that is
already in `reached` consumes a point and the full earlier-point
schedule. `ProductionWords.contains` looks up the exact
prepared `seen` source of that point. `PreparedWordSearch.step`
implements the exact queue step of `Sem.wordsNamesLeaf.go`
or `Sem.wordsNamesNode.go`. The queue transport lemmas in
`PreparedWordSearch` link source lists with the unchanged
definitions in `AchatesExec/Sem/Words.lean`. Dropping Java
duplicate entries alone would misalign the schedule with that
queue and its fuel.

The reproducer holds one method record, one theorem, two class
records, three class-side names including Object, and zero
constants at all three sizes. Both classes are final, so neither
search finds an early leaf or node. The parameter `Packet` is
the one seed. With F fields of the same type `Leaf`, each search
has F + 1 nonempty points. Together they emit exactly
(F + 1)(F + 2) `word_seen` commands. IR §2.6 and
`IrValidator.classes` require distinct field names and check
the descriptors and class closure. The count of field occurrences
is independent of the class names and none of the proposed bounds
limits that count on JSON documents.

| Fields | word_head | word_seen | word_advance | word_close | Independently validated |
|---:|---:|---:|---:|---:|---:|
| 1 | 16 | 6 | 6 | 6 | 1 |
| 5 | 56 | 42 | 14 | 14 | 1 |
| 10 | 106 | 132 | 24 | 24 | 1 |

For each F the scratch source under
`build/C2-T1n/t1zh-design/fields-F/WordProbe.java` is this
program with the field declaration repeated using names
`field0` through `field(F−1)`.

```java
package w;
final class Leaf {}
final class Packet {
    final Leaf field0 = new Leaf();
}
public final class WordProbe {
    public static int size(Packet packet) { return 1; }
}
```

From the worktree root, with `work` set to the scratch case:

```sh
javac -g -d "$work/classes" "$work/WordProbe.java"
ACHATES_NO_REBUILD=1 bin/achates extract --classpath "$work/classes" --compiler javac \
  --closure --entry 'w.WordProbe#size(Lw/Packet;)I' --out "$work/input.ir.json"
ACHATES_NO_REBUILD=1 bin/achates check --out "$work/input.manifest.json" "$work/input.ir.json"
ACHATES_NO_REBUILD=1 bin/achates lean --manifest "$work/input.manifest.json" \
  --out "$work/pkg" "$work/input.ir.json"
bash scripts/lake.sh -C "$work/pkg" build Types Consts Funs Ir Tv
bash scripts/tv-check.sh --package "$work/pkg" --manifest "$work/input.manifest.json" \
  --ir "$work/input.ir.json"
rg -c '^achates_tv_word_seen ' "$work/pkg/Tv.lean"
```

All three builds and checks exit zero. The counts above are in the
132-byte `commands.tsv` under the same trial, SHA-256
`18c0ccc4e6454d0527a7555a104496e04ab67ac75b0c7f1d8631a51776cde698`.
The ten class parts are counted with
`rg -c '^achates_tv_source .*#classesclassespart'` on the saved
Guava module named above. Neither test changes a fixture.

This is C2-T1zh item 5's command-kind stop, found before any
product edit. The next design needs a checked expected-word route
whose command count follows distinct names and bounded parts,
including proof of the fuel/queue behavior on duplicate fields and
duplicate seed occurrences, or an architect amendment to the
construction. The selection and class work above is the design
checkpoint. Guava's prefix and whole-document acceptance follow
their implementation. The 30-unit run still depends on C2-T1zi,
and the document-bound step still depends on the person's answer.

## C2-T1zj resumption design

### Ordered document lookup

V-DOC-2 and V-CLS-1 specify UTF-8 order on the id and name.
V-CST-1 compares the owner, name and descriptor as three UTF-8
strings (see `ConstantValidation.compareKeys` and
`IrValidator.compareUtf8`). The Lean 4.34.1 source
`Init/Data/String/Basic.lean` defines `String.lt` through the
lexicographic order of `String.toList`; valid UTF-8 preserves
scalar order, including BMP versus supplementary characters.
Use a short list of strings for the projected key
(one string for a method or class, three for a constant). The
constant projection uses `Ty.descriptor`. A constant query
checks the full original triple as well: the order theorem
needs only that an original match implies equality of ordered
keys. This also covers arbitrary Lean values of `Ty` whose
descriptors coincide.

Let `sorted` be `List.Pairwise (fun a b => key a < key b) xs`.
The positive theorem takes `sorted`, membership of the announced
record, its exact key and its original predicate. It certifies
`xs.find? predicate = some record` from the implication that a
predicate hit has the queried key. The negative theorem uses
`sorted` and two adjacent indexed records with strictly smaller
and greater keys. A one-sided interval uses the first or last
record; the empty list uses its checked length. If the ordered
key is present for a narrower predicate (lifted-only or full
field triple), an exact rejection on that record and uniqueness
of its key certify absence. In `Init/Data/List/Pairwise.lean`,
`pairwise_iff_getElem` relates every two increasing indices;
`Init/Data/List/Find.lean` provides the found-record membership
and predicate consequences of `find?`.

Each literal part supplies bounds on its first and last keys
and a sorted proof formed from adjacent key comparisons. Form
these in byte-bounded slices, with a long key pair alone. Join
the bounds and order through checked adjacent boundary
comparisons at fixed fan-in. The source equation transports
this certificate through the writer's named list. The host uses
the ordered bounds to choose a place; Lean checks its indexed
record(s) in the one or two chosen leaves and transports those
indices through the named part tree with child lengths. Empty lists,
before-first, first, last, inter-part gaps and after-last all
use the same certificate rules. The old selector remains
available to callers over genuinely unordered auxiliary lists.
The live query uses the same ordered keys with a narrower
predicate; inactive parts obtain their certificates from the
bounded activation masks, dropping the per-(id, leaf) schedule.
Static constant presence follows from the checked selection and
`List.any_eq_true`, with absence available from its negative
form. The active-name encoding in `ActiveLeaf` keeps its
original projection and uses a checked key slice for every byte
batch rather than selecting reduction by the sum of the bytes.

### Class-side segments

The set of class-side names starts with every class record. Add
the object's field target, each permitted child and superclass,
the classes from covered methods' actual types, allocations,
casts, field owners and thrown-class scans, and the targets
used by the class side. Close that set over these same edges;
a missing record is still a name when any per-name command
asks about it. Use a reverse index of direct superclass names
for `wordsIsLeaf`; prove the grouped claims from each writer
leaf once. A name whose record is absent can use the checked
point selection shared by all readers. This accounting includes
the roots (including `java.lang.Object` when named) and the
class layouts' value and decoder targets. R1's seeds are
already named by IR rule 2.6 and R1 adds no new class-side
name.

Use the ancestry dependency order for fixed segments of 256
names; include each name once, with missing parents handled at
the edge and cyclic names handled by their checked closed set.
Keep certificates about an ancestor prefix separate from
complete-chain certificates: reaching the target cuts a prefix,
including in a cycle. The per-target passes traverse the name
segments, sharing the previously proved parent edge and each
cycle's certificate. One segment prepares a bounded group of
subclass, prefix, layout, decoder or variant facts. The
`shortChain` and `PreparedNodeMembership.short?` paths go;
a direct-root edge uses the same checked parent evidence as a
deeper chain. Folds over class records first project leaf-local
rows independently of the target. A segment consumes the
prepared row for each of its names and the final fold joins
segment certificates. Class writer leaves are packed by the
writer's node count, and only preparation per leaf reads their
records. A class query uses the 256-name segments as its second axis.

### Search over names

For (s) equal to the leaf search or node search, let
`hit_s doc n` be respectively `wordsIsLeaf doc n` or
`(findClass doc n).any (·.sealed.isSome)`. Let `next_s doc n`
be empty for an absent record. For a present record it is the
field type names, prefixed by the permitted list for the leaf
search. The theorem for a closed set states, for every
`fuel`, `seeds`, `seen` and predicate `Z`, that
`(∀ n ∈ seeds, Z n)`, `(∀ n, Z n → hit_s doc n = false)`
and `(∀ n, Z n → ∀ m ∈ next_s doc n, Z m)` imply
`go_s doc fuel seeds seen = false`. Induct on fuel and use
closure for the queued suffix. The theorem for reach states that
if some seed reaches a hit along `next_s doc`, then
`go_s doc (wordsClosureFuel doc seeds) seeds [] = true`.
Use a path with decreasing ranks as the emitted witness. For the
library proof, maintain that an unprocessed reachable hit is
reachable from the queue, since every processed non-hit has
already exposed its successors. Charge each first expansion
to its first-match record. Processed names are distinct, so
those records form a subset with no duplicate charge even if
the arbitrary Lean document has repeated ids. The record's
charge is its field count plus permitted count; `wordsTypeNames`
contributes at most one name per field. Use the sum of weights
of still uncharged records plus remaining queue length as the
fuel invariant, with the extra one in `wordsClosureFuel`.
Seen or missing names consume a queue entry. One expansion
replaces the entry with at most the released charge. A hit
can therefore never be lost to fuel exhaustion.

Per class-side name, prepare the original lookup, leaf and node
tests, successors and either a closed-membership fact or a
strictly decreasing successor witness. Compute reverse
reachability in Java once per search kind; the declarations
check the certificate against the actual rows. For a reachable
method record, check whether its `wordsMethodScan` seeds all
belong to the closed set or include a ranked witness, and its
CHA flag. Deduplicate facts shared by different theorems.
Per theorem and method writer part, fold these statuses only
over its activation using the prepared record membership.
The theorem consumes the two final search results and the
existing word order. The flat queue, its positions and its
prior points disappear from the emitter.

### Command counts by decision C2-T1zj

The table groups common preparation and reader families.
Command prefixes `achates_tv_` are omitted. An index node is
part of a fixed-fan-in list tree. Auxiliary declarations are
checked `_tv_data_<n>` definitions and no-range lemmas.

| Commands | Unit and maximum driver |
|---|---|
| `source`, `writer_source`, `metadata_source`, `metadata_visit`, `metadata` | U3, each writer part or entry/helper tree part once |
| Ordered key snapshots, byte slices, adjacency and order joins | U2/U3/U4, linear in source keys and the nodes that contain them; each adjacency checked once |
| `select`, root `live_select`, `constant`, selection-derived static presence | U2, one per distinct method (including fixed JDK ids), class or constant lookup; at most two chosen leaves with index evidence |
| `activation_root`, `activation_complete`, `selected_index`; `activation_record`, `activation_edge`, `activation_reach`, `activation_included` | U1 for the root, U4 for its original call edges and U5 for its discovery/active records |
| `active_leaf`, `active_join`, `active_members_part`, `active_members`, `sparse_leaf`, `sparse_parent`, `call_record_subset`, `call_part_subset` | U3 for the tree, U5 for its reached records and each method writer part. Empty active parts use the same checked mask or an ordered interval exclusion; no `live_select` per id/part |
| `reads`, `empty_reads`, `read_leaf`, `read_join`, `read_record_any`, `read_part_any`, `any` over read inventory, `read_inventory_part`, `read_record_coverage`, `read_part_coverage`, `read_inventory`, `static_coverage` | U1/U2/U3/U5 for roots, constant keys, parts and reached records. Per-key static evidence is bound to its actual originating read or a batch of the theorem/part coverage |
| `route_record`, `route_part`, `scalar_row`, `scalar_part`, `scalar_frame`, `scalar_entry`, `helper`, `checked`, public theorem | U3/U4 for row preparation, U5 for activation pairs, U1/U2 for entry, helper and theorem facts |
| `class_chain`, `class_bad_member`, `class_bad_closed`, `class_chain_bad`, `class_last`, `tree_root`, `class_fields`, `class_names`, `exception`, cycle `active_leaf` and `active_join`; superclass group preparation | U2/U3/U4, once per name, bounded group, edge or writer leaf |
| Subclass prefix, membership, subclass, class predicate, tree/value fields, decoder node/exact | U2/U3 for per-name or leaf-local rows; U5 for the target/256-name-segment folds, at most eight segments |
| `permits_begin`, `permits_visit`, `permits_end`, `permits_finish`, `variants`, `variant_selected`, `class_type_plain`, `class_type_tree`, `class_type_list`, `class_type_field`, `class_type_variant`, `class_type_bad`, `class_type_closed` and the typing source tree; variant parent/membership/dispatch | U2/U3/U4 for names, rows, parts and direct edges; U5 for the remaining target/segment pairs |
| `component_member_at`, `component_layout_begin`, `component_layout_member`, `component_layout_finish`, `component_dependencies_at`, `component_step_at`, `fixed_point`, `fixed_point_member`, `fixed_point_equation`, `packed_step`, `helper_scope`, `helper_order_begin`, `helper_order_step`, `helper_order_finish`, `helper_order_reached`, `singleton_component`, `singleton_step`, `forward_target` | U1/U4 per theorem or block member; every premise about a block takes the prepared source equation and C2-T1ze's five measures and carried-width rules |
| `word_weight`, `word_class`, closed-set/rank facts, method-scan status, word activation fold, `word_empty`, `words` | U3 per class weight part, U2 per name and reached original method record, U5 per (theorem, methods part), U1 per theorem. No queue occurrence or pair is a unit |

### Ordered selection and the search lemmas

The emitted lookup uses `order_key` per record position,
`order_merge` per pair of adjacent subparts of one writer leaf,
and `order` per writer part. `SourceOrder.Summary` checks the
endpoints and the strict ordered relation. Its merge consumes
the two named proofs and a single boundary comparison. Binary
search uses the prepared endpoint and length metadata to select
an index. A hit validates the original predicate on the indexed
record. For a gap, `miss_between` checks the two adjacent
positions and their key comparisons, or the corresponding list
endpoint. The offset proof cites each immediate part's existing
length certificate. A lookup then publishes one named
`find?` equation. A static constant also publishes the
`List.any` equation derived from that same selection.
Inactive batches consume the ordered claims in the assembled
absence proof. They share the per-position equations and omit
the earlier `live_select` command for each id in each writer
leaf.

The first emission used a numeric count in each key slice.
Seven fixture-pack tests exposed that this argument varied
between a fixture and a pack even for small inline lists.
`PackagePlan.sameText` compares the emitted blocks word for
word. The implemented stage uses one key per projection and
positional binary joins. Each command block of a fixture
continues to appear in its pack when the list remains inline.
The targeted Gradle run of `PackPlanTest` and
`ExtractionMemoTest` passed with that schedule. The goldens
regenerated 1,748 `Tv.lean` files, with only preparation blocks
changed in those files.

`WordReach.go_false` and `WordReach.go_true` are proved against
the two unchanged executable searches. For the positive case,
the processed names have missed and every successor of a
processed name lies in the queue or has been processed. A
reachable name stays in the union until a hit. If the queue is
empty the processed set itself supplies the contradiction. The
remaining fuel exceeds the queue length plus the total weight
of records with unprocessed names. Looking up a first-match
record provides both membership in the original class list and
equality of its name. Processing the name releases at least
that record's charge, which pays for every generated queue
entry, including duplicates. Tests check both search modes
using duplicate seeds and 1, 5 and 10 repeated field types, and
prove the negative case on a cycle at arbitrary fuel.

The ordered-selection unit tests check endpoints in each of two
nonempty parts, an inter-part gap, both outer gaps and an empty
source. Static tests check a real array descriptor, an absent
triple, and the corresponding `List.any` certificates. The
inactive tests include a refused key and an active lifted key
that prevents certification. On the saved 470-method document,
a diagnostic with the emitted writer, order and selection
commands checks all 490 queries under the default heartbeat
budget. To reproduce it, emit from `method470/Rv.ir.json` and
`source-probes/method470/manifest.json` under `build/C2-T1n`.
Build `Types Consts Funs Ir`. In a scratch module import `Ir`
and `AchatesProof.Tv.SourceSelect` and retain the emitted
`maxRecDepth` line and the `source`, `writer_source`,
`order_key`, `order_merge`, `order` and `select_ordered`
commands before the first metadata command. Check it with
`bash scripts/lake.sh -C "$package" env lean OrderProbe.lean`.

Activation's key encoding, the class-segment schedule and
the emitter integration of the two word lemmas remain open.
The class-side `any` queries and the expected-word queue
commands still need their replacements. Guava, the document
bounds and the 30 generated units follow those steps.

The foreground Gradle test/install preflight passed. The first
`make t0` passed Gradle, the 2,280 fixture builds, the golden
comparisons and the executable library build. Its 180-second wall
limit ended the smoke differential while it was still building
packages. The unchanged `bin/achates diff --method all --affected
--profile smoke` completed in the foreground with 20,607 of
20,607 methods passing and 1,024,412 rows with zero mismatches.
See `source-order-t0.log` and `source-order-smoke-warm.log` in
`build/C2-T1n`. `make check-promise` also passed.
The warmed `make t0` completed every step and passed at 229.1
judged CPU seconds of 240. See `source-order-t0-warm.log`.

### Activation key preparation at every size

The ordered method-key command also checks that the original record's
id projects to its exact numeric code. The unordered activation
leaf gets the same certificate per position through `active_key`.
This command counts against U5 for the records the activation reaches.
Each of these declarations reads one key. The filter command joins
the named key equations for its two bounded leaves, then checks the
existing membership mask over the projected keys. There is no
aggregate byte cutoff. The unfiltered schedule still handles composite
activation sources by their prepared child membership facts.

For explicit unordered selection, a first-match certificate consumes
individual predicate equations in source order. The kernel checks
the cons equation with the selected head or the named tail result.
This preserves duplicate-key and refused-first behavior for callers
of the unordered interface. The production document lookups continue
to use the ordered index. Lean 4.34.1's `List.find?_cons` and
`List.map_cons` provide the cons rules for the two constructions.

### Prepared superclass presence

The superclass predicate only asks whether a parent name occurs as
a projection of a writer class record. A shared ordered set can
absorb each writer leaf in order, with a checked transition
`after.contains k = (before.contains k || part.any (superPredicate k))`
for every key. A join composes its immediate child transitions,
checking that each final set is the next child's initial set. The
root starts at the empty set. Each queried name checks membership
in the final set by its search path. Only the writer's own leaf
commands read class records. The set changes at each insertion
along the tree's update path, where previously named subtrees are
reused. This assigns the transitions to U3 and the lookups to U2.
The implementation uses the pinned Lean `Std.TreeSet` insertion
and membership lemmas and checks the actual set values in the kernel.

The first reading of Guava's ten saved writer leaves reached the
default count on the first full-leaf index update
(`guava-super-index.log`, line 1). Each writer leaf now stages
fixed slices of eight class records before one leaf transition.
A slice checks only its eight updates. The leaf transition joins
those named facts in order by the same concatenation theorem.
Slice commands are linear in the records of the writer leaf (U4)
and depend on no target. Leaf and join commands are U3.

The eight-record slices first reached the default count in
Guava's second leaf, at record 48 of that leaf
(`guava-super-slices.log`, line 1). Kernel string comparison
takes a path through the UTF-8 implementation on each index
step. The revised index stores one checked numeric code per
name. In the pinned Lean source, `UInt32.toNat_lt` bounds each
character digit and `Char.toNat_inj` and `String.toList_injective`
recover the original name. The digit recurrence uses a nonzero
end marker and base 2^32. Quotient and remainder recover the
tail and head, so a code match is exact for all strings.

With numeric codes, the saved Guava `SuperIndexProbe.lean`
checks all 1,161 classes and the root queries for a present and
an absent superclass. The command is
`bash scripts/lake.sh -C build/C2-T1n/acceptance-20261123/guava/pkg env lean SuperIndexProbe.lean`.
It exits zero with the default heartbeat count. Its writer leaves
have 127, 98, 122, 101, 116, 124, 115, 114, 125 and 119
records. The probe's slice positions are generated by the same
eight-record schedule as the emitter. This checks the superclass
index stage only. Guava's whole validation still needs the
subclass, layout, decoder, variant and expected-word routes.

The focused Lean builds pass the ordered and unordered selection
tests, the sparse activation test with duplicated method ids and
the class-source and prepared-word tests. The exact t0 Gradle
test and install command exits zero after regenerating the
preparation lines of 1,748 `Tv.lean` goldens. The first t0 run
had ended its cold Gradle step at 180 seconds without reporting
a test failure. See `prepared-keys-t0.log` and
`numeric-index-gradle.log` under `build/C2-T1n`.

### Prepared-node and word proof probes for the next stage

Two scratch theorem probes under `build/C2-T1n` check the
propositions needed by the remaining schedule. `AncestryIndexProof.lean`
gives one universal membership fact for a complete class chain.
It proves the prefix fact separately: at adequate fuel, a target in
the names visited so far gives `some true`. A miss returns the
terminal result. An ordinary edge adds its own name to its parent's
index. Roots and missing names have singleton prefix indices, with
their respective terminal results. The same probe checks the
positive cycle theorem: cut a checked closed walk at its starting
name, rotate it by joining the two pieces, and apply the path
theorem for a target on the walk. The existing checked bad-set
closure supplies the negative case for a target outside it.

`WordIndexProof.lean` proves closure from facts about the original
class records, by the membership and key consequences of
`List.find?`. A missing lookup gives a miss with no successors.
Its scan outcome is either a reached hit or a proof that all seeds
belong to the closed set. Append combines outcomes by Boolean OR.
The final equation uses `WordReach.go_false` or `WordReach.go_true`
with the original fuel. Both probes pass with
`bash scripts/lake.sh -C lean env lean ../build/C2-T1n/<probe>.lean`.
They exercise the proof interfaces only. The production class-pair
and word schedules still need their staged implementations.

The complete `AchatesProof` library build exits zero (391 jobs).
The saved five-field package builds `Types Consts Funs Ir Tv` and
`scripts/tv-check.sh` reports one accepted and one validated.
This exercises the new stages before the existing expected-word
schedule. The three-size word-command comparison belongs to the
new R1 schedule. See `prepared-keys-word5-{build,check}.log`.

The saved Guava `FirstMethodPartProbe.lean` checks all 256 key
projections and their order for the first writer leaf, then the
ordered selection for `com.google.common.base.Ascii#<init>()V`,
the key in the previous stopping line. It exits zero with
`bash scripts/lake.sh -C build/C2-T1n/acceptance-20261123/guava/pkg env lean FirstMethodPartProbe.lean`.
This is a single-leaf diagnostic. The full Guava preparation and
validation are separate acceptance runs still due after R3 and R1.

After warming Gradle, t0 passed fixture construction and the
golden comparisons. It reached its wall limit in the cold
smoke differential while package builds were still completing.
The unchanged standalone command
`bin/achates diff --method all --affected --profile smoke`
then passed all 20,607 methods in 1,563 units and 1,024,412 rows,
with zero mismatches, timeouts or crashes. See
`numeric-index-t0.log` and `numeric-index-smoke-warm.log`.

The warmed `make t0` passes in 51.4 seconds with 139.2 judged
CPU seconds out of 240. See `numeric-index-t0-warm.log`.

### Shared ancestry indexes before class segments

Resume after merging main through `27ac72fee`. The existing complete-chain
equation distinguishes a chain reaching Object or Record from a missing
ancestor or a cycle. The subclass-prefix semantics visit the starting name
before either stop, and can succeed on a cyclic prefix. Preserve both
observations in the index. A complete-chain index uses the selected record's
name and excludes the terminal root. The prefix index includes its terminal
root or missing name. Each ordinary edge inserts one name into its parent's
checked index. A ring shares a closed-walk certificate and an index of those
walk names. Rotation proves a hit from each member, and closure proves the
miss at any fuel. The prefix bound comes from the checked number of steps and
the staged document length.

| Command kind | Reads | Unit |
|---|---|---|
| `class_node_index` | One checked chain equation, one selected record, one named parent index | U2 |
| `subclass_index` | One selected record and one named parent prefix, or one terminal equation | U2 |
| `subclass_ring_edge` | One selected record and one named suffix of the walk | U2 |
| `subclass_ring_index` | One checked ring and membership of its starting name | U2 |

The shared index uses `Std.TreeSet.Raw.contains_insert`, whose well-formedness
premise is proved by `Raw.WF.insert` in the pinned v4.34.1 library. The superclass
index already checks this insertion with named subtrees. Generalize it to names
so the class, subclass and superclass readers use the same path. The pair
readers query that path and compose the selected lookup or chain equation.
The layout, decoder and variant folds still need the per-segment schedule.

### Class segment view for target folds

A position certificate from the ordered writer index identifies a class
record and its position in the original class list. Each segment is a
checked view of that list, in writer order. Its slices are consecutive
record positions in groups of eight. A slice proof gives the original
lookup at every position in the slice. Append joins these proofs using
the named slice lengths. The root checks the starting position and total
length, which promotes the view to an equality with the original list.
Place absent names after the records when counting 256-name segments.
They need their own named facts and have no row in a fold over the list.

| Command kind | Reads | Unit |
|---|---|---|
| `class_segment_slice` | Eight position certificates from the ordered class index | U4 |
| `class_segment` | Up to 32 named slices | U2, at most one per 256 names |
| `class_segments` | Immediate named segments and the writer root's length | U2 |
| Target predicate or decoder fold | A slice, the named slice results of a segment, or the segment results at the root | U5 |

The slice bound is fixed at every document size. The predicate's result
travels along the checked root equality, which preserves both order and
multiplicity for the consumers of the filtered list. The pinned Lean
list library uses `List.ext_getElem?` for extensional equality and
`List.getElem?_append_left` and `List.getElem?_append_right` for
composing position checks, as the ordered index already does.

### Reachability word schedule before wiring

The positive index is extended only by a kernel-checked direct hit or
an edge to a name whose positive theorem already exists. The Java
emitter visits the reverse edges from the hits. It supplies an edge
witness and never evaluates the Lean queue. The complement of the
completed index is the negative set. Every class row either proves it
is in the positive index or checks that it misses and all its named
successors are in the complement. A selected name with no record
misses and has no successors by the `findClass` definition. The
per-writer-part closure joins those already named row facts.

Each method record's checked scan contributes an outcome for its names.
Its positive outcome gives a seed reaching a hit. Its negative outcome
proves all its seeds lie in the shared complement. Selected scan parts
join their immediate outcomes by Boolean OR and transport the result
across the already prepared word scan equation. A theorem consumes the
two outcomes and the class closure by name. The positive result uses
`WordReach.go_true` with the original `wordsClosureFuel`. The negative
result uses `WordReach.go_false` at every fuel.

| Command kind | Reads | Unit |
|---|---|---|
| `word_class` | One selected record and the shared superclass index | U2 |
| `word_hit`, `word_reaches` | One hit or one edge and its successor's named proof | U2 |
| `word_class_closed` | One class record and the final positive index | U2 |
| `word_closed_part` | Immediate class rows or child closures | U3 |
| `word_scan_record` | One prepared method scan and the final positive index | U2 |
| `word_scan_part` | Immediate selected scan results for one writer part | U5 |
| `words` | A method's selected scan root, class closure and read facts | U1 |

The pinned Lean source's `registerEnvExtension` supports synchronous
state for the sequential positive index updates. The read keys of the
closure and scan outcomes include the resulting checked set. The
standalone draft is under `build/C2-T1n/word-closure-draft`. Its probe
checks repeated successors, a closed self-edge, and a checked selected
method scan. The draft route is separate from the packaged fixture and
Guava acceptance.

The draft emitter compiled against the installed CLI libraries. On the
saved F = 1, 5 and 10 IR and manifests from `t1zh-design`, it emitted
eight word commands at each size. The three `TvReachability.lean`
modules elaborated against their saved `Types`, `Consts`, `Funs` and
`Ir` modules, using `DraftPreparedWords.olean` for final assembly.
The emitted modules and logs are under `word-closure-draft`. This is
a kernel check of the scratch route. The production packages and their
independent checker acceptance follow the wiring.

### Variant indexes for the remaining class pairs

The positional proofs can also support a variant membership index.
`List.findIdx?_eq_some_iff_getElem` in pinned Lean v4.34.1
expresses a first hit by its position and the absence of an earlier
hit. The existing strictly ordered key proof discharges the absence.
A singleton variant list then sets the bit at its name's checked
position. The proofs in `build/C2-T1n/VariantMask.lean` check the
singleton, an absent query and list append, using `Nat.testBit_or`.
`Nat.testBit_and` checks the intersection used by a parent's eligibility
predicate. An empty complete chain starts with the constant-true
predicate. Every ordinary parent step intersects its checked predicate
with the current ancestor's locally guarded variant mask. The decoder
and negative class-type readers can then look up the exact target bit.

A position is U2. A variant singleton or permitted-list append is U2
or U4, and a parent index built from one edge is U2. The remaining
implementation connects these proofs to `PreparedVariants` and
`PreparedVariantClass`, and replaces the emitted membership pairs.

### Ancestry and class-segment checks

The Guava ancestry probe exits zero. It uses the saved whole-library
IR and manifest and includes 7,505 lines of the re-emitted class
writer, order, selection, superclass and ancestry-index stages.
The generation and proof logs are `ancestry-index-guava-emit.log`
and `ancestry-index-guava-probe.log`. The probe is
`acceptance-20261123/guava/pkg/AncestryPreparation.lean` under the
same scratch directory. The isolation retained the source header,
class writer parts and their order and superclass commands, class
lookups, and the complete-chain and ancestry-index commands from
the re-emitted module. It leaves the full validation replay pending.

The Lean targets `ClassSourceTests`, `PreparedSubclassTests`,
`PreparedValueLayoutTests` and `PreparedDecoderTagsTests` pass.
`make check-promise` passes. Against main, the golden diff names only
1,748 `Tv.lean` modules and adds preparation lines without deletions.
The direct Gradle test and install step passes. The first t0 reached
its limit in cold Gradle. The next reached its limit while warming
smoke packages. The standalone smoke command completes all 11,070
selected methods in 376 units with zero mismatches. The next t0
finished every step, including that same memoized smoke selection,
at 290.8 judged CPU seconds out of 240 on the loaded host. See
`class-segment-{t0,t0-warm,gradle,smoke-warm,t0-ready}.log`.

The warmed retry passes `make t0`, at 205.6 judged CPU seconds out
of 240. Its log is `class-segment-t0-retry.log`.

### Reachability schedule wired into production

The class-fold checkpoint is `c7d08d7a9`. Its full proof library build
and replay passed. The fixture selector
`JOBS=1 bash scripts/tv-build.sh --fixtures 'javac/review/M6-T4e/Boundary4eJ'`
validated 10 of 10 accepted methods, with zero failures.
The saved 87-line Guava prefix also elaborates.

The production word commands are emitted by class, class writer part,
method record and selected method part. The first production pass
conditionally emitted direct-hit commands, so the byte-for-byte
checker-classification test `NodesOfM4Test` found a changed preparation
line when it substituted a class record's kind. The uniform
`word_vertex` command now performs the two hit checks inside Lean and
extends each positive index only on a proved hit. The emitter supplies
a checked successor for each additional reachable class. This preserves
the test's original module comparison.

The class-view slices take their named positional proofs from the
writer leaf's `order_key` command. The ordered reader traverses the
prepared index path and composes the checked leaf point with its
ancestors' facts. The slice does not re-evaluate the leaf's record
positions.

On the saved F = 1, 5 and 10 IR and manifests, the three corrected
production packages each emit eight word commands and build
`Types Consts Funs Ir Tv`. The packages and per-stage logs are under
`build/C2-T1n/word-vertex`. The focused
`bash scripts/lake.sh build +AchatesProof AchatesProof.Tv.WordClosureTests`
passes. The updated goldens contain preparation-command changes only.

### Variant dispatch and final class-side schedule

The variant mask uses the checked `findIdx?` position of each named class.
A permitted-list step combines the masks of its two named results with
bitwise OR. An eligibility step checks one superclass edge and intersects
the parent's prepared filter with the record's variant mask. The decoder
and negative class-type readers use the checked target position. These
commands emit no declaration for an individual variant-parent or variant
dispatch pair. Their only new emitted kinds are `variant_masks` (one per
document), `class_position` and `variant_parent_index` (U2).

The mask candidate and the integrated production version both build
the 10-theorem `javac/review/M6-T4e/Boundary4eJ` document, which has
13 class records including four sealed records. Logs are in
`variant-index-draft/fixture-lean.log` and
`variant-index-production/fixture-build.log`. The focused proof library
build passes (287 jobs) with `ClassSourceTests`, `PreparedDecoderTagsTests`
and `WordClosureTests`.

The integrated F = 1, 5 and 10 packages again build with eight emitted
word commands each. The re-emitted Guava manifest has 15,546 records
and 384 accepted methods. Its manifest, `Types`, `Consts`, `Funs`
and `Ir` match the saved versions byte for byte. Its 469,806-line
`Tv.lean` has 26,919 word commands and no queue-point, subclass-pair,
node-membership-pair or variant-parent-pair commands. Its first 87
lines elaborate on the final proof library. The full package build is
separate. Its files and logs are under
`acceptance-20261123/guava/reachability` in the scratch directory.

The combined Gradle preflight and promise check pass. The standalone
smoke differential completes 20,607 methods in 1,563 units and
1,024,412 rows with zero mismatches, timeouts or crashes. In the first
two combined t0 runs every step passed, but the tier exceeded its
CPU share while the Guava and proof builds were running. See
`variant-index-production-t0{,-retry}.log`. The Guava sampler records
the interval paused for the commit preflight and hook separately.

### Emitted count drivers after the class and word changes

The unchanged families in “Command counts by decision C2-T1zj” keep
their listed units. The implemented replacement families use these
drivers. A class segment has up to 256 names and up to 32 eight-record
slices. Slices and their joins contribute a fixed factor per segment
to each target fold.

| Commands | Unit and maximum driver |
|---|---|
| `order_key`, `order_merge`, `order` | U2/U3/U4, one key proof and fixed-fan-in joins; each class key also carries its checked leaf position |
| `select_ordered`, `constant_ordered`, `class_position` | U2, one ordered selection per distinct key with one checked index path for its position |
| `super_slice`, `super_slice_after`, `super_index` | U3/U4, fixed-size superclass index updates on each leaf and joins over its named children |
| `class_node_index`, `subclass_index`, `subclass_ring_edge`, `subclass_ring_index` | U2, one extension per name or cycle edge and a shared checked ring |
| `class_segment_slice`, `class_segment`, `class_segments` | U2/U4, one positional certificate per slice, joins per segment, one checked root equality |
| `tree_fields`, targeted `class_predicate`, `decoder_exact`, `decoder_node` | U5, per target and segment, at most 32 slice commands and one segment join plus a root join; target-free layout and class predicates are U3 |
| `variant_masks`, `variant_parent_index` and masks within `variants` and `permits_finish` | One index setup per document. U2/U4, one parent edge or direct permitted edge per update |
| `word_vertex`, `word_reaches`, `word_class_closed` | U2, one vertex and closure per class, with at most two reached-edge proofs per class in all |
| `word_closed_part`, `word_scan_record`, `word_scan_part`, `words` | U3 per class writer part, U2 per original scan, U5 per activation and method writer part, U1 per public theorem |

Guava has 1,245 prepared class positions and five named class segments.
Its `Tv` source has 384 rows marked covered. The sorted command counts
are in `acceptance-20261123/guava/reachability/command-counts.txt`.
The committed word and variant checkpoint is `c0e3ffd18`. The
preflight and hook with Guava paused both pass t0, at 202.6 and 204.4
judged CPU seconds of 240. The foreground Guava process was paused
for 159.6 wall seconds and resumed, as recorded in `build.pauses.tsv`.

Each of the final F = 1, 5 and 10 packages passes
`bash scripts/tv-check.sh --package <package> --manifest <manifest> --ir <ir>`
on the integrated library. Each reports one accepted, one validated
and zero uncovered methods. See
`variant-index-production/fields-{1,5,10}-check.log`.

For the class-name bound, Guava's record names, superclass names,
permitted names and object field targets form a set of 1,242 names.
The prepared positions contain all of them plus the three reached
exception targets `ArithmeticException`, `IllegalArgumentException`
and `IllegalStateException`, all in `java.lang`. This matches the
1,245 names counted from the emitted position commands.

### Class-free word evidence and the checker self-test

The independent checker's `implemented-by` case first builds a
scalar theorem against a document whose Lean definition contains an
unrelated class, then tests that the checker refuses the changed
definition. The new class schedule used the original empty class list
to stage the changed list, so Lean refused `tv.order.slice.unprepared`,
`tv.super.index.slice.unprepared` and `tv.words.closure.class.unprepared`
before the check could run. The case and its required `ir.term`
comparison stay the same.

An activation with no type-name seeds needs no class-list evidence to
prove the two searches return false. `Source` already derives the
seed list's length compositionally. The library can apply the
empty-queue theorems in `Sem.Tv.ExpectedWords` with that equation,
without reducing the source list or inspecting the class list. An
emitted package with no class records and whose eligible methods ask
for neither class targets, thrown classes nor a heap proof can omit
class preparation. It still prepares both seed facts and independently
checks their emptiness. Packages with class records or a class-side
query take the same schedule as before. This gate removes a dependency
where the proof does not use it. It adds no alternative lookup or
size-dependent reduction.

The focused Lean word-closure tests and `TvEmitterTest` pass. The
altered package builds through `Tv`, and independent `tv-check`
refuses it as `ir.term`, the self-test's expected comparison. See
`class-free/implemented-by-{build,check-retry}.log` under
`build/C2-T1n/`. The Guava re-emission is byte-identical in `Types`,
`Consts`, `Funs`, `Ir` and `Tv`. The golden update removes 8,022 lines
of class preparation from 573 `Tv.lean` files. The full branch diff
against `main` still changes only `Tv.lean` files and adds only
preparation commands.

The first t0 with both Lean builds active finishes every step with
zero failures. Its smoke step passes all 13,219 compared methods and
667,671 rows. The tier exceeds its CPU share at 420.2 judged seconds.
See `class-free/t0.log`. The quiet preflight and commit hook run with
the two foreground builds briefly paused by their recorded PIDs.

The quiet preflight and hook pass at 50.1 and 50.3 judged CPU
seconds. Both foreground builds resumed after 59.8 wall seconds.
The repair is committed at `97f8ff4cd`. The proof library builds all
397 jobs, with the existing caught trace in `Tv/Tests.lean`. The
independent wrapper self-test exits zero, including 22 honest forms,
22 plants and the wrapper's replay checks. The `implemented-by`
plant is refused at `ir.term`. See `class-free/self-test.log`.

The same 34-input real-shape family succeeds on the repaired
schedule. It proves 168 theorems and records the 98 uncovered
one-past rows. No block member's `eq_def` is realized. The largest
declaration uses 74,335 heartbeats at `Face_live_45_2_rw.caller.tv`.
The maxima for rings of 10, 20, 30 and 32 functions are 14,834,
23,542, 32,280 and 34,030. The runner is `class-free/cycle-family.py`,
with the same inputs and assertions as `final-bounded-family.py`.
Its 2,853-byte summary has SHA-256
`697f66d376ebc1b0695981462627613c94f4cbc0802f647b611306898d271d23`.
The separate checker face at `aloop` 137 builds and passes the
independent checker with zero accepted rows, validated theorems or
uncovered rows. See `class-free/aloop-137/check.log`.

### Option A document bound design

The bound's theorem count is the accepted portion of the eligible set
after the existing caller coverage propagation. The two record counts
are `doc.methods().size()` and `doc.constants().size()`. The class
count is the distinct union of the record names, their superclasses
and permitted types, their object field types, and the class and
exception queries collected by the eligible scans. These are the
inputs of the class schedule, including names with no class record.
The emitter can use the same field target set for the count and the
schedule.

The gate is evaluated before a writer source, a helper or a theorem
is emitted. Above any face, the emitter puts `document.size` in the
sorted coverage record of every accepted method. The same IR and
manifest are used to emit the ordinary Lean model. The staged facts
in the commands table are emitted only inside all three bounds.

### Statement-listing dependency merged

`main` gained `67c2f1dc5` (`Merge C2-T1zi`). The branch merged it at
`6ef155c4a` while the Guava build was still running. The merge
changes the statement-listing script and its review set. It does
not change the package source, emitter or proof library used by the
Guava build.

The earlier measured first ECJ worker gives a Lean RSS peak of
5,695,564 KiB, or `P = 6` GiB rounded up. The planned 30-unit
row therefore starts at `JOBS=2` (`floor(14 / 6)`), using that
record in place of another isolated worker run. The row's own
RSS samples will give the peak for the projection.

### Guava OOM and bounded predicate certificates

The foreground run built the Guava model modules and attempted its
full `Tv`. Lean exited 137, Lake exited 1, and `memory.events`
recorded one OOM and one OOM kill. The recorded build was 20,689.14
wall seconds and 20,311.96 CPU seconds. Maximum process RSS was
18,155,156 KiB. The process rose from about 4 GiB to the lane limit
in its last minute. The cgroup limit is 17,179,869,184 bytes. The
package directory contains `Tv.setup.json` but no completed `Tv.olean`
or output temporary file, so this observation does not identify the
exact allocation in Lean's final build phase. The checker could not
run.

The evidence is the foreground `bash scripts/lake.sh -C
<reachability/pkg> build Types Consts Funs Ir Tv` run. Its 1,219-byte
`build.log` has SHA-256
`1fed247f5c8b9cbe9c3e81eb45a82d1aee9a6eafdaf6f0eb910acdbeceea5288`.
The 143,203-byte `build.memory.tsv` has SHA-256
`2002dd0fc924d8337cea40cdc8d21a3e10986dcc172476cb6a8c4adc48a18abd`.
Both are under `acceptance-20261123/guava/reachability`.

`Lean.Elab.Frontend` reports the completed snapshot tree before
`collectCommandLints` and `Lean.writeModule`. `mkModuleData` exports
the kernel declarations, including the private auxiliary lemmas.
The Guava schedule has 50,041 class-predicate and 26,448 exact-decoder
commands. `SourcePredicate.prepare` names each intermediate suffix's
`all` and `filter` computation and its normalization. A segment's
eight-record slice needs only the two final equations. Replacing
those suffix definitions with a single bounded row certificate
lets the same exact facts be composed by a join without saving all
suffix computations in the module. A generic lemma derives each
equation from the per-row checked Boolean result. The predicates,
source partitions, public statements and checker keep their existing
meaning.

The same Guava source has 174 exact decoder targets and 329 layout
field targets. All 174 decoder targets have no incoming superclass
edge, as do 243 field targets. Sixty-one field targets have no
class record. The staged superclass index already proves absence
of an incoming edge by name. A library theorem about `classChain`
and `subclassPrefix` can turn that certificate into absence of a
strict subclass. For an exact decoder this gives the whole
predicate. For a field target with no incoming edge, the predicate
depends only on the target's own row, if present. A target with no
class record is immediately covered because `subclass` returns
`none` for an absent target. The remaining targets still fold
through the existing segments. These routes use checked relations
about the actual classes and select no reduction by list size.

The repaired emitter writes 174 `decoder_childless` and 250
`field_target` commands on Guava. Both are U2, one command per
distinct target. The class-predicate count falls from 50,041 to
12,041 and all 26,448 `decoder_exact` slice commands are replaced.
The new `Tv.lean` has 341,758 lines including the same 384 public
theorems, and the 87-line prefix compares byte for byte. `Types`,
`Consts`, `Funs` and `Ir` also compare byte for byte. See
`compact-predicates/guava-command-counts.txt`.

The focused 144-job Lean build passes. Its decoder test proves the
exact predicate for a childless target in a document with an
incomplete chain and duplicate names. It also rejects the root
with an incoming superclass edge. The value-layout tests exercise
the present and absent target paths. The emitter unit tests pass.
Golden regeneration updates preparation commands in 510 `Tv.lean`
files, with 961 added and 5,823 removed command lines. The other
golden modules, IR documents and manifests compare equal.

The repaired sealed fixture builds and the independent check
validates all ten accepted rows with zero uncovered. Each repeated
field package still emits eight word commands and validates its
one accepted row. The warmed smoke selection passes 10,853 methods
and 548,204 compared rows with zero mismatches, timeouts or crashes.
The promise check passes. Logs are in `compact-predicates/` under
`build/C2-T1n/`.

Both initial t0 runs finish each check successfully and exceed the
tier's CPU share while the Guava class-target probe and proof library
rebuild run. They record 290.9 and 268.8 judged seconds. The quiet
retry and normal commit hook temporarily pause those two exact
foreground jobs by their recorded PIDs.

The quiet tier and normal hook pass at 138.6 and 138.8 judged CPU
seconds. Both Lean jobs resume after 103.8 wall seconds. The code
checkpoint is `75d19a113`. Its independent checker self-test exits
zero with all 22 honest forms, 22 plants and the wrapper replay
checks. The focus proof and its self-test use the lane's original
memory and Lean settings.

The isolated Guava class-target module also builds and serializes.
It selects the class writer, order, selection, position and
superclass preparation from the source before its first
`class_chain`, including the variant-mask setup. It then keeps
the class stage from the first `class_chain` to the first
`field_target` and adds every emitted `field_target` and
`decoder_childless` command. The 19,219 commands include all 424
replacements on the real document. The invocation from the root
is `bash scripts/lake.sh -C build/C2-T1n/compact-predicates/guava
env lean -o GuavaClassTargets.olean GuavaClassTargets.lean`.
It exits zero in 1,976.74 wall seconds, including the pause for
t0 and the hook, with 1,915.58 CPU seconds and a maximum process
RSS of 5,234,680 KiB. The cgroup's sampled peak of 10,199,105,536
bytes includes the overlap with the proof-library rebuild. The
cgroup records no additional OOM.

The 1,894,397-byte probe source has SHA-256
`2006d7d04d8ee07258f2029a493ef81224e2a815580c0b97616fd53695ca2732`.
Its 63,102,688-byte `GuavaClassTargets.olean` has SHA-256
`a12a7a4699795ac0fded4471282203f2b00db03aadf258ea7b5580d2f30587dc`.
The evidence lives in the scratch `compact-predicates/guava`
directory. This probe isolates the class commands. The production
`Tv` module and independent whole-document check remain pending.

The controlling session command is `timeout --kill-after=60 8h`,
started at 03:09:27 UTC. This leaves less than an hour after the
first whole-Guava OOM and the repair. The saved repaired package is
`build/C2-T1n/compact-predicates/guava`. Its four model modules
already build, and its 384 public statements and coverage records
compare byte for byte with the first run. The next full replay is:

```sh
record="$PWD/build/C2-T1n/compact-predicates"
input="$PWD/build/C2-T1n/acceptance-20261123/guava"
bash scripts/lake.sh -C "$record/guava" build Types Consts Funs Ir Tv
bash scripts/tv-check.sh --package "$record/guava" \
  --manifest "$input/reachability/guava.manifest.json" --ir "$input/guava.ir.json"
```

Sample those two commands separately for CPU, process RSS and
cgroup peak, as for the first build. Then apply option A and run
its faces before the 30 generated units. The C2-T1zi merge is
already present.

### Whole Guava replay and option A preparation

`main` at `67c2f1dc5` already includes C2-T1zj and C2-T1zi.
The whole Guava replay runs on `47e21b0ba`, with the library and
package from the compact-predicate checkpoint. Its four model
modules were already built. The unchanged package build and
independent check above run in order, each under the existing
`acceptance-20261123/watch-command.py` sampler. A scratch wrapper
records elapsed and child CPU seconds and `RUSAGE_CHILDREN`'s
maximum process RSS. The build and check records use the prefixes
`compact-predicates/whole-build` and `compact-predicates/whole-check`.

The option A draft is staged under `build/C2-T1n/document-bounds-stage`.
It computes the class field targets once and passes that same set to
both the count and the class schedule. The other names come from the
class records, their direct superclass and permitted names, and the
eligible class and exception queries. IR rules V-CLS-1 and V-SEAL-2
supply unique class records and a record for each permitted name. The
ancestry pass adds names by following `superName` of one of these
records, so it cannot introduce a name outside the counted set. The
method count uses the accepted eligible entries after coverage has
propagated through callers. On a bound failure the emitter clears
eligibility before emitting any preparation, and adds `document.size`
to each accepted entry's sorted kinds.

The three draft module tests pass against the installed Java
libraries. They exercise both record lists at 16,384 and 16,385, the
class-name set at 2,048 and 2,049 using shared absent class names, and
the public theorem count at 512 and 513. A second coverage table makes
all 513 accepted entries ineligible to test that the bound counts
potential theorems. The draft is outside the product tree pending
the whole Guava result.

## Read inventory origins

`read_part_any` currently checks each inventory key against every method
part. `read_record_any` similarly checks each key against each reached
record, even when a record has no occurrence of the key. A read witness
can instead cite one record that actually reads the key and already has
a checked reach proof for this root. A library theorem turns membership
in that record and its raw read row into membership in `Sem.reads`.
The emitter picks one witness per distinct inventory key, and Lean
checks the chosen raw row and the existing named selection and reach.
The inventory keeps its full coverage proof over the selected raw rows,
so a missing key still fails. A key with an invalid witness fails even
if its spelling appears elsewhere in the inventory.

An order certificate for the inventory's own key list gives each
positive inventory membership from one checked position, so `any`
need not be prepared for every key on every inventory part. The
emitter orders the three field-key components by UTF-8, as for the
constant writer. Every order command is U4 for an inventory key,
or U3 for a bounded join over the key-list parts. `read_origin` is
U4 for the read statements of a named reached record and U5 for
that record's link to the root. It reads one record, one key and
one prepared reach fact. `read_inventory_key` is U4 for the key's
positive lookup in the inventory. The coverage folds remain U5
for reached records and document parts. Their premises are the
checked positive inventory memberships and the constant lookups.

`Sem.reads` in `Words.lean` is the deduplicated flat map over lifted
records with an active id. `read_mem_record` uses the named
`findMethod` and activation equations, list membership in the checked
raw row, and `List.mem_flatMap` and `List.mem_eraseDups`. The inventory
order uses `SourceOrder.fieldKey`, the same three-component projection
as the constant list. The original coverage fold still checks all raw
reads, and the original semantics stays in both conclusions.

The production activation test exercises an outline read of a reached
callee. A witness naming the caller fails with `tv.read.origin.missing`.
That test and `javac/java/spec/StaticTableLinksOther` build with the
staged library and emitter. The large Guava replay still measures
its saved compact-predicate source.

The focused library build completes 172 jobs. Regeneration changes
85 `Tv.lean` goldens, all preparation lines. The first Gradle priming
run reads the prior goldens and fails `NullableEmissionTest` on
`java/spec/StaticTableRead`. The regenerated modules carry the
same statements and model terms. See `read-origin-stage/gradle.log`
and `read-origin-stage/goldens.log` under `build/C2-T1n/`.

The warm Gradle command, `make t0` and the normal commit hook
pass. The smoke run passes all 8,899 selected methods and 442,189
compared rows. Its tier uses 225.0 judged CPU seconds. The repair
is committed at `4c76d5343`.

The full proof library builds all 397 jobs. `bash scripts/tv-check.sh
--self-test` passes 22 honest forms, 22 plants and the wrapper replay
checks. On the re-emitted `javac/java/spec/StaticTableLinksOther`,
`Types Consts Funs Ir Tv` build and the independent checker validates
its one accepted row. The logs are `read-origin-stage/self-test.log`
and `read-origin-stage/static-checked-check.log`. The fixture golden
diff against `main` still names exactly 1,748 `Tv.lean` files.

### Document and cycle replays on the read-origin schedule

`python3 build/C2-T1n/read-origin-stage/measure-documents.py` runs
all seven saved shapes at the default count. The runner differs from
`acceptance-20261123/final-bounded-documents.py` only in its output
directory. Each package builds its four model modules and checks each
production `Tv` command and theorem through the same synchronous
heartbeat wrapper used for the earlier table.

| Document | Theorems | Largest preparation | Largest theorem | Largest word certificate |
|---|---:|---:|---:|---:|
| Largest fixture, 68 methods | 44 | 47,876 | 107,149 | 8,935 |
| 200 methods | 182 | 10,760 | 25,611 | 3,970 |
| 230 methods | 212 | 10,760 | 25,610 | 3,970 |
| 270 methods | 252 | 10,760 | 25,606 | 3,974 |
| 470 methods | 452 | 10,760 | 25,607 | 3,974 |
| Value classes | 218 | 10,760 | 30,274 | 3,970 |
| One candidate | 251 | 10,760 | 30,281 | 3,975 |

`rv.Plant.mkUBox.tv` is the largest theorem in each of the four
controlled sizes. The 755-byte `read-origin-stage/documents.log` has
SHA-256 `66bfe634f78fe6a39c2e2f783c5c7484d9ec4dd72feca5a2dfc921b09999646d`.

`python3 build/C2-T1n/read-origin-stage/cycle-family.py` runs the
same 34 inputs and assertions as `class-free/cycle-family.py` in a
fresh output directory. All 168 theorems and 98 uncovered rows
match the expected coverage. The largest declaration uses 74,335
heartbeats at `Face_live_45_2_rw.caller.tv` and no member's `eq_def`
is realized. The 2,853-byte `read-origin-stage/cycle-family.log`
has SHA-256 `c51f8da1a51d6aaf6ba09c5494e2239ffdbaecaa48c0188fe325b093f0d51a2e`.

The separate `aloop` probe at 137 builds and passes independent
validation. The loop is refused as `FIXPOINT_BLOCK` and its caller as
`UNKNOWN_EXTERNAL`. The check reports zero accepted, validated or
uncovered rows. See `read-origin-stage/aloop-137/{emit,build,check}.log`.

### Second whole Guava OOM and activation design

The compact-predicate Guava replay builds the four model modules and
then fails in `Tv`. Lean exits 137, Lake exits 1, and the lane records
one OOM kill. The run takes 20,433.85 wall seconds and 20,375.79 CPU
seconds. The maximum process RSS is 18,334,868 KiB. The last Lean RSS
sample is 16,898,204 KiB and the largest cgroup sample is
17,179,693,056 bytes. Its last minute rises from 4,749,275,136
cgroup bytes to the limit. No sample sees more than seven Lean
threads. Only `Tv.setup.json` is present for this target. The
independent checker did not start. These observations leave the
allocation's exact command or export stage unresolved.

The replay command is the one in “Guava OOM and bounded predicate
certificates” with the recorded sampler and timing wrapper. Under
`build/C2-T1n/compact-predicates`, `whole-build.log` is 1,169 bytes
with SHA-256
`a8c160171ba82d4666d3f57e9e2b68c6097c8e9d5c1d134a4e1478627014d48f`.
The 551,429-byte `whole-build.memory.tsv` has SHA-256
`8b65f5fb635750da56ec22992018690af93e8fa7886f8bd8cb95cde64b3864b4`.
The re-emitted Guava on the static-read repair builds its 87-line
prefix and preserves its four model sources. Its only `Tv` diff
replaces 130 commands for static reads with eight, preserving all
384 theorem statements. See `read-origin-stage/guava-tv.diff`.

The next activation schedule constructs the selected rows from the
ordered set of reached ids and their exact method lookups. The
writer index already checks that the method list is strictly ordered
and that each lookup is its first match. A library lemma establishes
that filtering the document by the active ids equals looking up the
ordered active ids and retaining the hits. Both lists are ordered by
the same key and have the same members. That proof uses
`List.Pairwise.filterMap`, `List.mem_filterMap` and the unique-key
lemma of the ordered writer index. It does not reduce a document
filter.

Each reached-id record command combines its existing lookup with one
record's checked raw scans. Each reached-id part composes the three
output lists from its named record or child facts. A root command
links them to the document filter using the generic lemma. The
activation fixed-point, expected words and read coverage consume
those checked outputs. Closure membership and raw read coverage
use the reached-list parts and their named rows. The emitted active
lists are strictly ordered by the method writer's key order and each
positive membership has an ordered selection in that list.

The replaced inactive-leaf, part-word-scan and call-subset schedule
writes facts for all 62 Guava method leaves at most of the 384 roots.
The new schedule's reached-record producers are U2 or reached
records in U5, its id order and part folds are U3 and U4 over reached
ids, and its root link is U1. The order and point-selection
certificates for the document writer stay U2 and U3. A certificate
for a reached-id part reads at most that part and its immediate
checked children at all sizes.

`ReachedRows` proves this equality once for all three row mappers.
The checked root equations still feed `SelectedRows.prepareIndex`,
`PreparedReads` and the expected-word proof. A missing active id
contributes an empty row. A matching record supplies its raw row
even when it is a refused record, whose scan is empty. The
production activation test uses two method writer parts and two
active-id leaves, prepares an absent id, checks the closed active
set and validates the static read of a reached callee's outline.

The scratch production static-table package and focused Lean
activation test pass. Regeneration changes preparation lines in
1,748 `Tv.lean` goldens. Guava's same four model sources and 384
theorem statements compare equal. The saved full `Tv.lean` has
152,556 lines and 75,389 preparation commands, down from 341,758
lines and 169,990 commands in the compact-predicate replay. The
memory evidence for the new schedule comes from the standard
package build and check under `reached-row-stage/guava-{build,check}`.

The integrated emitter tests pass all 31 tests. The first tier
ends the smoke step at its wall limit while that step has used
327.5 CPU seconds and the host has a 7.94 one-minute load.
The unchanged smoke command,
`bin/achates diff --method all --affected --profile smoke`,
then passes 20,607 methods and 1,024,412 rows across 1,563 units.
See `reached-row-stage/{t0,smoke-warm}.log`. Guava's four model
modules build and its matching 87-line prefix elaborates. The
full `Tv` replay started on the new package.

The warmed tier's steps all finish and pass, including the
20,607 memoized smoke results. Together they use 250.1 judged CPU
seconds of the lane's 240-second share while the Guava and full
library builds run. The full library finishes all 398 jobs.
See `reached-row-stage/{t0-warm,library}.log`.

### Reached-row verification

The quiet tier and normal hook pass, at 129.2 and 120.9 judged
CPU seconds. Guava's Lean process resumes after the recorded
137.89-second pause. The commit is `accca82ce`. The checker
self-test passes 22 plants, 22 honest forms and its wrapper replay
checks. The separate 137-load `aloop` check passes with the same
refusals and zero accepted rows. The F = 1, 5 and 10 packages each
emit six expected-word commands and the independent checker
validates each package's sole theorem.

The 34-input family proves all 168 theorems and reports the
expected 98 uncovered rows. No member's `eq_def` is realized.
Its largest declaration is 74,328 heartbeats. The controlled
documents again check all seven shapes.

| Document | Theorems | Largest preparation | Largest theorem | Largest word certificate |
|---|---:|---:|---:|---:|
| Largest fixture, 68 methods | 44 | 47,885 | 107,218 | 8,936 |
| 200 methods | 182 | 10,760 | 25,611 | 3,970 |
| 230 methods | 212 | 10,760 | 25,604 | 3,970 |
| 270 methods | 252 | 10,760 | 25,604 | 3,970 |
| 470 methods | 452 | 10,760 | 25,611 | 3,970 |
| Value classes | 218 | 10,760 | 30,280 | 3,971 |
| One candidate | 251 | 10,760 | 30,288 | 3,970 |

The runners under `build/C2-T1n/reached-row-stage` use the previous
probe inputs, commands and assertions in fresh output directories.
`cycle-family.log` is 2,853 bytes with SHA-256
`d00a1bf5295cffece177e9f126f27c131d06fb561f0cf0a071221ae15b666831`.
`documents.log` is 753 bytes with SHA-256
`37b150242ab29fd42352b7bd8514d570123d1ac50531da605e1e9f47db1f27a7`.

### Cycle membership by the ordered source

The Guava checkpoint ended without a build exit or a `Tv.olean`.
Its last sample, at 18:50:09 UTC, has Lean PID 303909 at
2,807,652 KiB RSS and one previously recorded cgroup OOM kill.
The process is absent at resumption. The replay starts the same
build from the four completed model modules. It records the build
and the subsequent independent check separately under
`reached-row-stage/guava-replay-{build,check}`.
The interrupted `guava-build.memory.tsv` is 250,012 bytes, SHA-256
`6ed7a87e75a52ff1ada48e84b178ea7ae18bf96402ba0dd6b2ee5169a60063e6`.

The command audit still finds a Cartesian count in the negative
class-cycle branch. An unmarked superclass cycle is valid IR
(IR spec 2.6.1 and the validator-valid `m6-unmarked-cycle`
example). Its emitter currently prepares each member against
every cycle-list part. Only membership in the root list is read
by `PreparedClassChain.prepareBadMember` and `prepareBad`.

Sort the cycle's membership source by UTF-8 key and prepare its
existing ordered index. Use `achates_tv_reached_member` on that
source once per name. `ReachedRows.prepareMember` uses the
checked first-match equation, `List.mem_of_find?_eq_some`, and
`SourceContains.certifyMember` to publish the exact membership.
The key and membership commands are U2, and the joins are U3.
The cycle's traversal order still supplies the consecutive edges
to the subclass index. The generic closure proof uses the same
set of members independently of their list order.

The two-leaf ancestry regression passes with the ordered membership
facts, including exact subclass hits within the cycle and a miss
outside it. All `TvEmitterTest` cases pass. None of the `Tv.lean`
goldens emits the old class-cycle schedule. Re-emission of Guava after
the change matches all five module sources byte for byte.

The production probe combines IR spec 2.6.1's unmarked self-cycle
example with the golden scalar `spec.Arith#neg(I)I` method. The
checker refuses the method that requires a type from the cycle.
The emitter prepares the cycle via one ordered membership, the
package builds, and `tv-check` validates the one accepted theorem.
See `reached-row-stage/class-cycle-replay.log`.

The first three t0 attempts reach the Gradle wall limit without
reporting a test failure. The full Gradle test and install
invocation then completes, with the diagnostic log showing that
the interrupted CLI step had left incomplete Gradle test outputs.
The unchanged warm command and a quiet `make t0` pass, with
114.0 judged CPU seconds against the 240-second share. The Guava
pause intervals are recorded separately in
`reached-row-stage/guava-replay-pauses.tsv`.

### Inputs for the document-bound replay

The existing seed 20261116 packages give the entries for the six
boundary documents. The scratch `document-bounds-stage/bound-entries.py`
selects every record of each of the first eight or nine whole programs
from the first two five-program units. Extracting those entries with
`--closure` and checking them gives the following record and manifest
counts before the option A coverage gate.

| Compiler | Eight records | Eight accepted | Nine records | Nine accepted |
|---|---:|---:|---:|---:|
| ECJ | 488 | 488 | 551 | 551 |
| javac | 488 | 488 | 551 | 551 |
| kotlinc | 504 | 480 | 569 | 542 |

The pinned Commons IO jar's scan reports 3,100 methods. The combined
entry file appends those IDs to the original Guava entries. Extracting
the combined class path with Guava's required `failureaccess` jar adds
the same 90 Guava entries and closure records already present beyond
the architect's scan count. The combined input holds 18,646 methods,
including 16,653 refusals at extraction.
The combined manifest accepts 464 methods, so it exercises the
record cap independently of the theorem cap.

### Whole Guava replay and exact negative field targets

The reached-row Guava build ends with Lean exit 137, Lake exit 1,
and one cgroup OOM kill. It takes 21,723.72 wall seconds and
21,445.44 CPU seconds, with 266.92 seconds of recorded pauses
in its wall time. The maximum process RSS is 18,341,776 KiB.
The last live sample has 18,024,396 KiB of Lean RSS and
17,179,750,400 cgroup bytes. Only the setup file remains for
`Tv`. The checker did not start. The stage of Lean's final
allocation remains unobserved. The 1,173-byte
`reached-row-stage/guava-replay-build.log` has SHA-256
`48b09d94774e740bd55804a05a9085500319f1c4896a12c2bcc524ca7cab6d46`.
The 478,028-byte sampler has SHA-256
`996159ad21499f8332ec74202cec08087a4da5d67b444ea0ba55a100eb2f23eb`.

The remaining paired field-target folds check 79 target names
against every class in the Guava document. Every one of those
targets has a record and a direct child. Forty-eight records have
kind `abstract` and 31 have kind `class`. None names a predefined
ancestry root. `Sem.plainClass` admits the latter only if it has
no direct child, and `Sem.variantClass` requires kind `final`.
For a sealed record, `valueClassGuarded` already returns false.
These facts follow from `AchatesExec/Sem/Words.lean` and
`Tv/ValueLayout.lean`. `Sem.subclass`, in `Sem/State.lean`,
includes the own non-root record in the complete chain, and
an incomplete prefix accepts the equal name on its first step.

Use the target's own row as the checked counterexample in this
case. `field_target` reads the ordered selection and the prepared
equation for that row. From the exact selected record and a
false row, a library theorem derives the original `List.all`
result. A true row still needs the checked no-children fact to
use the existing childless rule. A missing record still uses
the existing absent-target proof. Final or predefined-root
targets with children keep the segment schedule. The emitter's
own-row branch is selected by the record and superclass
relationship, with no dependence on list length. It emits one
existing U2 command per target and uses no new declaration kind.

The new Guava output contains 63,460 preparation commands,
down from 75,389. It replaces 12,008 `fieldTargetRow` folds
with 79 additional `field_target` commands. The four model
sources and the 384 statements and coverage rows compare byte
for byte. The matching 87-line prefix elaborates. The focused
285-job proof-library build passes, including the false own
row of a class that has a child and the absent-target case.
All 31 emitter tests pass. Regeneration updates nine
`Tv.lean` goldens, all in preparation lines. The t0 preflight
passes with 158.0 judged CPU seconds of 240. The build and
checker logs for the new Guava replay are under
`field-target-stage/guava-{build,check}`.

### Keep numeric encodings with the sparse filter

The ordered source schedule still computes a checked numeric
`ActiveLeaf.recordCode` for each method key. The current emitter
uses ordered reached rows. It uses literal
keys and checked positions for lookup, activation and words.
The numeric keys serve the filtered `active_members_part`
command, which the previous selection schedule emitted.

The numeric filter is exercised by `SparseSelectedRowsTests`.
Have that test prepare codes for its three distinct records
explicitly, alongside its existing active codes. Leave the
filter's proof and its record and active encodings intact.
Remove the numeric encoding from the order-key command. The
order certificate retains the literal key and the checked
boundary comparisons. Each command still reads one record
or the same named parts. The generated source is byte-identical.

On the first Guava writer leaf, the probe
`field-target-stage/diagnostics/GuavaRecordCodes.lean` prepares only
the discarded equations, one per record under the default
count. It serializes 256 equations to a 425,320-byte module
in 67.96 wall seconds and 67.99 CPU seconds. Guava's writer
has 15,546 method records. The proof library's sole production
consumer of the numeric map is the filtered command in
`ProductionActivation.lean`, which is absent from Guava's
schedule. The previous field-target
replay ended at the session boundary. Its last sample had Lean
at 3,228,128 KiB RSS and the cgroup at 4,074,991,616 bytes.
The retry of that checkpoint ended by SIGTERM after 551.21
wall seconds so the exact package could be replayed with the
new ordered lookup. The checker had yet to start. The retry
record is `field-target-stage/replay-build.log`.

The identical 256-key prefix in
`field-target-stage/diagnostics/GuavaOrderKeys.lean` checks and
serializes in both builds. The previous command uses 93.49
CPU seconds and writes 591,720 bytes. The current one uses
1.19 CPU seconds and writes 376,848 bytes. The read-only
probe source has SHA-256
`b579a0bab4f978c89d6d35283bc8ce4f04d2b3cced4b3e28f981ced3ad2f8096`.
The elapsed measurements are in `GuavaOrderKeys.log` and
`GuavaOrderKeysCurrent.log`. These probes isolate one writer
leaf. Whole-document peak and coverage still come from the
production build and independent check.

Lean 4.34.1's `Meta/AppBuilder.lean` implements
`mkDecideProof` with a reflexive equation for `decide p`,
followed by `of_decide_eq_true`. The bridge checks therefore
continue to use the kernel's original comparisons.
`Elab/Frontend.lean` runs diagnostics before collecting
command lints and writing the module. `Environment.lean`
exports the kernel declarations, including private auxiliary
lemmas, through `mkModuleData` and `CompactedRegion.save`.
The prior Guava OOM logs show isolated late peaks.
The build directory held only the setup file, leaving the
allocation phase unresolved.

The focused `SourceSelectTests` and `SparseSelectedRowsTests`
build. Guava's 87-line prefix matches the production module and
elaborates on the smaller library. `make t0` passes in 29.4
wall seconds at 91.9 judged CPU seconds of 240. The ordinary
whole Guava build is running from the existing model modules.
The build and independent check each have their own
`field-target-stage/ordered-only-*` sampler and log.

The complete 398-job proof library build passes. The sealed
field fixture `javac/java/spec/ObjSealedField` validates all
five theorems with zero failures. The independent checker
self-test passes its 22 honest forms and 22 plants, including
the replay tests. See `ordered-only-library.log`,
`ordered-only-fixture-retry.log` and `ordered-only-self-test.log`.
The first fixture attempt started a second build of
`Tv/Tests.lean`. I stopped that duplicate by its sampled PID,
then ran the fixture through the completed library. The
production Guava build kept running. I moved the scratch
proofs to `field-target-stage/diagnostics` after their
checks so the independent checker sees the emitted package.

The ordered run's model modules and source are the same
emission as the field-target checkpoint. The boundary
recipe is staged in `document-bounds-stage/replay-boundaries.sh`.
It checks the staged seven manifests and their emitted
coverage before building the packages. It runs after the
whole Guava build and independent check pass.

### The Guava replay crosses the 16 GiB acceptance limit

The cgroup limit read 17,179,869,184 bytes at startup. It read
55,834,574,848 bytes when I checked it again at 08:21 UTC.
The worktree commands leave cgroup controls alone. The process
still has lane L's CPU affinity, cores 8 through 11.

The cgroup crossed 16 GiB at 07:09:54 UTC with one Lean process
and seven threads. It peaked at 22,998,056,960 bytes at 07:10:19.
Lean's sampled peak was 22,631,892 KiB. Both figures dropped to
about 3 GiB by 07:10:29. Concurrent checking appeared around
08:02, with 23 threads. The cgroup recorded zero OOM kills.
The transient peak fails the lane's acceptance regardless of
the final verdict. The running production build can still
give proof and checker results. The 4,201-byte
`field-target-stage/ordered-only-memory-events.tsv` has
SHA-256
`4e9c9fac75a51416592df335bd12156fa19ffae279627577c044e81c2338fb81`.

The previous failures leave only `Tv.setup.json`. The transient
here releases its memory while the same Lean process continues.
The records leave the allocating declaration unidentified.
The scratch `field-target-stage/diagnostics/mark-proof-phases.py`
inserts immediate stderr markers with original command line
numbers. Its 87-line prefix probe elaborates and prints the
source, writer-source and first order-key markers and the
end marker. Use it with the same emitted source to locate the
threshold crossing before choosing a schedule repair.

### Whole-document theorem failures and their reduced closure

The ordered-only whole build exits 1 after 19,919.62 wall
seconds and 19,928.86 CPU seconds. Eight public theorems each
reach the default 200,000 heartbeats at `whnf`. The default
count applies throughout. The build leaves `Tv.setup.json`;
the independent checker requires `Tv.olean` and did not start.
The ordinary build log is 3,691 bytes, SHA-256
`e4cee675fbc8ae60bd8a4e4e3065164c34fbaa431cb72e8a071626d4c60cfba1`.
Its 479,692-byte sampler has SHA-256
`11e289b71cddb99a6c05ae0d1325bddebcfa4971cc7e5f3cbeeb05b476b5ccbd`.

| Whole source line | Method | Reduced closure |
|---:|---|---|
| 126571 | `CacheStats.<init>(JJJJJJ)V` | Timeout |
| 126621 | `CacheStats.minus` | Timeout at forward call, body 7 |
| 126633 | `CacheStats.plus` | Timeout at forward store, body 21 |
| 127903 | `ImmutableIntArray.access$100` | Closes |
| 127959 | `ImmutableLongArray.access$100` | Closes |
| 128371 | `UnsignedComparator$1.<init>()V` | Closes |
| 128553 | `GetCheckedTypeValidatorHolder.<init>()V` | Closes |
| 128571 | `DoNothingRunnable.<init>(InterruptibleTask$1)V` | Timeout at forward return, body 1 |

The reduced document is an ordinary extraction with `--closure`
from the same Guava and failureaccess jars, using those eight
entries in `theorem-timeouts/entries.args`. All 12 method
records and seven class records agree field for field
with the whole document, in their original order. The manifest
accepts all 12. The reduced build's errors are at lines 1056,
1068, 1080 and 1116. It also exits 1.

The class-only memory projection keeps the original class
writer, superclass, class-word and class preparation commands
in their source order. It imports the same model and IR
modules. It omits method indexing and activation. The marker
probe now appends to a progress file and flushes it inside
each `run_cmd`, because Lean buffers the diagnostic console
stream. The first flushed markers on the class projection
are from the writer at production lines 62264–62276. This
probe measures the allocation in the class schedule. The
reduced closure's separate proof-parts probe measures entry
construction, each direction, and totality at the unchanged
default count to route the four remaining local failures.

### Directional reference entry certificates

The reduced closure profile keeps the original entry decoder,
heap relation and forward and backward walks. It runs one
direction per scratch command with Lean's ordinary count.
For `CacheStats.new`, entry construction takes 15,853 and
6,700 heartbeats, the bodies 150,019 and 133,151, and totality
28,307. Each direction fits on its own. Both `CacheStats`
callers try to construct the missing constructor certificate
during their walk and reach the limit there. The overload of
`DoNothingRunnable.new` uses 33,924 for its forward entry,
105,286 for its forward body, 33,921 for its backward entry,
23,536 for its backward body and 51,617 for totality. The
profile's counts exclude publication of the named proof.

Use two ordinary preparation commands for a nonrecursive
reference method's heap simulation. The entry decoder takes
the same six premises and constructs the same local facts.
In one-direction mode it keeps the single simulation goal
where it would otherwise open a conjunction. The rest of
the body walk stays the same. Each direction is an ordinary
auxiliary theorem keyed by its exact closed type. The second
command combines the named forward and backward certificates
with a library theorem of the original
`EntryHeapSimulations` type. The existing certificate cache
then supplies that same named theorem to the public reader
and to callers.

Place the two commands in dependency order just before the
method's coverage record. The method's own entry and body and
its checked callees are the only proof inputs. The commands
are U1, two per method with a theorem on this route.
The block path still takes its checked fixed-point facts.
The proof statements and manifest words are the original
ones. Lean's `Elab/Tactic/Basic.lean` exposes `Tactic.run`
for running the same tactic action on a goal in
`TermElabM`. The command uses that interface and the existing
`ReferenceCall.certificate` publication, with the same
default heartbeat count and range-free auxiliary lemma.

The 275-job tactic build passes. The unmodified package
launcher emits and builds all 12 theorems of the reduced
closure on the directional schedule. The method-table
probe has those same 12 lifted records, the same seven
classes, and 458 original Guava refusal records. Its 470
methods take two writer leaves. All 12 theorems build there
too. A separate extraction with 38 methods and 216 classes
preserves the same 12 accepted records and is in progress.
Both diagnostics use actual Guava records.

The emitter tests pass after regenerating the goldens.
The 1,143 changed files are all `Tv.lean`. The diff adds
13,568 directional command lines and their separators.
The independent check of the 12-method package is building
its proof library. The first two t0 runs reached their
180-second wall limit in Gradle with host loads 8.21 and
6.35. Neither reported a test failure. The unchanged
Gradle test and install command completed in the foreground
between those runs. The next gate preflight pauses the
running diagnostic Lean processes by their sampled PIDs.
Its pause record is `theorem-timeouts/directions-quiescence.tsv`.

The quiet preflight completed every step. Its cold smoke
exceeded the CPU share, so I repeated it with the warm
results. The warm preflight and commit hook both pass in
50.0 wall seconds each. The commit is `386a5a38b`.
The first untimed emitter suite failed only on the old
`OwnParamReadOnly` golden, then passed after regeneration.

The independent check of the reduced package reports
12 accepted, 12 validated, and zero uncovered. The
216-class document also builds all 12 theorems on the
same lifted records and accepted set. The full Guava
re-emission preserves the four model modules and all
384 public statements. It adds 606 directional commands.

The marked class projection builds through the last
exception fact at production line 125036 and exits zero.
Its peak is 3,751,432 KiB of process RSS. Its clock includes
the recorded gate pauses and overlap with the reduced
packages. The isolated class schedule leaves the larger
transient unidentified.

The next probe uses the ordinary production preparation
through the last scalar-entry command. It uses the saved
Guava IR and model modules, the same default count and
flushed markers every 100 commands and at the first use
of each kind. `flushed-preparation-phases.tsv` correlates
that marker with the single Lean process and cgroup memory.
The memory observer can stop the diagnostic by its saved
PID once the markers bracketing a repeat of the 16 GiB
crossing are recorded. The source and command outputs are
under `field-target-stage/diagnostics/GuavaPreparationFlushed.*`
and `field-target-stage/flushed-preparation-*`.

### Order certificates for adjacent long keys

In the exact Guava preamble, one transient reached 7,186,464
KiB of process RSS during the method-key merges. The marked
projection of original writer leaf 17 isolates a comparison at
original line 18008, a two-record merge of the 375- and
411-character `ImmutableBiMap#of` method IDs at ranks 4402 and
4403. The process was sampled at 6,074,440 KiB in that command.
All 256 records and their original merges finished in 335.35
wall seconds with peak RSS of 6,867,440 KiB. The diagnostic
uses the original IR, only that leaf's schedule and a flushed
marker before each command. These are actual Guava keys.

Pinned Lean's `Init/Data/List/Basic.lean` defines list order as
`List.Lex`. Its dependent decision procedure computes proof
terms as it recurses. `Init/Data/String/Basic.lean` defines
string order through `String.lt_iff`, which compares the
character lists, and proves `String.toList_append` and
`String.toList_singleton`. The scratch Boolean `List.lex`
comparison of this pair crossed the ordinary 200,000
heartbeats. Both literal append equations for the split
checked at the emitted recursion depth.

Use `List.Lex` constructors for the equal components of the
key tuple and take the first differing component. For that
string, compute the shared character prefix and split both
strings there. The kernel checks that each append of the
common prefix and its suffix gives the exact original string.
It checks either the order of the two first differing
characters or that the left suffix is empty and the right
suffix has a head. A theorem lifts that suffix order through
the common prefix. The proof yields exactly the existing
strict order, in both the order merges and the negative gaps.
The commands, parts, bounds and emitted source stay the same.
The selection tests exercise the prefix case and the gap
between distinct Greek characters.

The isolated before log is `field-target-stage/leaf17-memory.log`
(61 bytes, SHA-256
`a87dc3f0fccff6c4370faa7d6a919d14a826cefd59e60f0262648a20d9805562`).
Its marker and memory correlation is `leaf17-phases.tsv` (38,080
bytes, SHA-256
`23718d4c8a640c29e430ce16c3c08f0a2cd22bd3a77c3d0e185906dd00fccb1f`).
The after run uses the same leaf and markers with a distinct
progress file, `GuavaOrderLeaf17Suffix.progress`.

The revised leaf finishes all the same commands at
2,262,016 KiB peak process RSS, exit zero. Its recorded
wall and CPU seconds are 117.41 and 72.48, with overlap
from the proof library build and earlier preamble trace.
The log `field-target-stage/suffix-leaf17.log` is 59 bytes,
SHA-256
`edcf7a1d8a9c0b31ecfb9f417cdb46fb7590901ef7f792a5501b6f0df75d027f`.
The comparison uses the two scratch leaf files with
`scripts/lake.sh env`, the compiled Guava IR and model,
and lane L affinity. The sole source change between them
redirects the diagnostic marker to the second file.

The original marked preparation diagnostic was stopped by
its saved Lean PID at the marker for line 20146 to replace
it with the ordinary directional build on the repaired
library. It never reached the previous run's 16 GiB
crossing. Its sampler `flushed-preparation-phases.tsv` is
330,568 bytes, SHA-256
`4003d1029011fea7f68da9b2b83327ed579ac2e28713e8720bd63383210832b3`.
The whole-document limit and all 384 theorems still require
the replay.

### Replay checkpoint on 2026-11-25

The committed comparison at `9fe788d4a` passes the focused
285-job module build including `SourceSelectTests`, and
both the t0 preflight and normal commit hook passed, at
16.8 and 15.6 wall seconds. The initial full library
invocation was stopped by the saved `Tv/Tests.lean` PID to
build the exact committed production module in the time
left. That test module had run 3:59 wall and 4:31 CPU
seconds. Its Do tactic suggestion diagnostic also appears
in the previous completed library log. The complete
library tier on the committed comparison remains pending.

The 87-line prefix is byte-identical to the earlier
Guava prefix. It checks at 1,834,936 KiB process RSS with
the committed proof library. `Types`, `Consts`, `Funs` and
`Ir` build in `field-target-stage/directional-guava`, all
four source files byte-identical to the earlier production
package. The model-only run reports 87.72 wall seconds,
112.73 CPU seconds and 5,235,360 KiB maximum process RSS.
Its sampled cgroup peak is 9,466,015,744 bytes while the
focused library build overlaps. The ambient cgroup mount is
read-only and its limit still reads 55,834,574,848 bytes.

The eight-hour session timer starts at 02:51 UTC. The
whole-document build has taken several hours in this lane
and requires a fresh session. From the worktree root use
`taskset -c 8-11 bash build/C2-T1n/field-target-stage/replay-suffix-guava.sh`.
The staged launcher builds the exact directional package and
checks it against the full 15,546-method IR and its 384-entry
accepted set. It saves the head and ambient limit and uses
separate timers and cgroup samples for the build and checker.
There is no whole-document verdict on the repaired schedule.

The old option A draft conflicts with the directional
emitter change. A scratch three-way merge against the
old emitter at `2209a45cd` moved the class-name collection
before the bound while keeping reference-method collection
in its current location. The result
`document-bounds-stage/option-a-current.patch` passes
`git apply --check`. It is 9,344 bytes, SHA-256
`ca08b8216fa8b3214158597493f04e21f7d81ace4d341610f84214f77a531657`.
Apply and test it only after the whole Guava acceptance.

| Model and prefix log | Bytes | SHA-256 |
| --- | ---: | --- |
| `suffix-final-prefix.log` | 56 | `fa0f9e09dfbdb703af450757a60a6e5a083cdbc1b3176d71a1f1533c5cab57e1` |
| `suffix-guava-model.log` | 328 | `028e8400ed1ace9b4271b6e977d3883322aef191f2499949e33026dc773b978a` |
| `suffix-guava-model.memory.tsv` | 4,269 | `3a6990d9ae86527473d2779fc3d451c1d35c0c4274b2879717c4657e7faf9bb4` |

On the exact committed module the marked Guava leaf runs
again with exit zero, at 2,272,216 KiB peak RSS and 49.14
wall seconds. The log `suffix-final-leaf17.log` is 58 bytes,
SHA-256
`cfcda39ab4d8f7d1585e21704cb0d46721d7d199b33dda5a7bf3f433620c7f09`.
One diagnostic replay pointed at `theorem-timeouts/pkg`, the
saved baseline with zero directional commands. It reproduces
the four local timeouts at 1056, 1068, 1080 and 1116 and
gives no verdict about the directional source. The correct
reduced source is `theorem-timeouts/directional-package`,
which has 18 directional commands. See
`suffix-final-directional-build.log` for its recheck and
`theorem-timeouts/directional-check.log` for its existing
12/12 independent verdict before the key-order repair.

The correct directional reduced source then builds all 12
theorems on the committed key-order repair, exit zero.
The run takes 153.10 wall and 153.62 CPU seconds and peaks
at 2,934,604 KiB process RSS. Its log
`suffix-final-directional-build.log` is 271 bytes, SHA-256
`ec0e1c276c97c1e7bc34de556f0301bb46f3753ab85c57258ae15d7353b7c0c5`.
The independent replay on this revision still requires
the full library build. The earlier 12/12 checker result
is on the directional revision before the key-order repair.

### Whole Guava and the remaining public entry obligation

The exact directional package at `5a688977c` runs in the
foreground with the committed key-order repair. It starts
on cores 8–11 with a recorded cgroup limit of 17,179,869,184
bytes. The build reports 7,404.02 wall seconds, 7,423.55 CPU
seconds and 11,847,296 KiB maximum process RSS. The sampled
cgroup peak is 10,638,131,200 bytes, with zero OOM kills.
The ambient limit reads 55,834,574,848 bytes after exit.

The only error is the default 200,000-heartbeat timeout at
`Tv.lean:129711`, the public theorem for the overloaded
`InterruptibleTask$DoNothingRunnable` constructor. Both
directional commands finish. The checker has no `Tv.olean`
to read. The build log is 1,498 bytes, SHA-256
`6827ed333e1d9d5cb622f467f6dd45797d752d0668a1b92ededf96bde9548bf7`.
The 182,616-byte sampler has SHA-256
`d8efbb43c53fd8b1fde6408bc75f52e503d5aaba4d03157ae025a2fed3fcdd8f`.
Both are `field-target-stage/suffix-guava-build.*`.

`EntryGraph.build` still constructs reference entry totality
inside the public theorem. The reduced constructor's totality
probe uses 51,617 heartbeats there. Use the same checked
`EntryTotal` certificate and exact query as the scalar route.
The existing entry command already runs once per theorem (U1)
after its metadata, class rows and routes. It can publish the
totality proof for reference entries too. The reference entry
reader takes the named proof on documents with writer
preparation. Its handwritten-document path still builds the
same obligation directly. The checked proposition, emitter
schedule and resulting public theorem are the same. The
isolated subtotal identifies work still charged to the public
theorem. The whole-document replay decides whether moving that
work suffices for this timeout.

The focused library build passes `Tactic`, `PreparedReaderTests`
and `TotalEntryTests` (278 jobs). The unchanged 12-method
directional package builds all 12 theorems with the entry-total
reader (290 jobs). The full replay uses the same 384 statements
and preparation commands as the failed run. Run
`taskset -c 8-11 bash build/C2-T1n/guava-last-public/replay.sh`.
It uses distinct build and independent checker records under
`guava-last-public/whole-*`.

### Whole Guava acceptance with prepared totality

The foreground replay on `4966b7c4a` builds `Tv.olean` and
the independent checker reports `384 accepted, 384 validated,
0 uncovered`. The document holds 15,546 methods, 1,161 class
records, 1,245 prepared class names and two constants. The
same four model sources and all 384 public statements were used.
The host had switched the ambient memory limit to 52 GiB before
this replay. Both the measured process and cgroup peaks lie
below the acceptance threshold of 16 GiB. No OOM kill was
recorded. CPU affinity was cores 8–11 in both phases.

| Phase | Wall seconds | CPU seconds | Max process RSS (KiB) | Sampled cgroup peak (bytes) |
|---|---:|---:|---:|---:|
| `lake build Types Consts Funs Ir Tv` | 7,456.47 | 7,471.36 | 11,801,816 | 10,718,539,776 |
| `tv-check.sh` (includes its library build) | 8,331.62 | 8,498.33 | 8,692,636 | 8,666,574,848 |

Both phases exit zero. The first log reports `Built Tv` at
line 3. The checker verdict is at line 1286. The launcher and
records are under `build/C2-T1n/guava-last-public/`.

| Raw record | Bytes | SHA-256 |
|---|---:|---|
| `whole-build.log` | 277 | `00a58aba6a1bf658ce2b9ad0f1135976df22de74fc3780aef5c9b855c86cf861` |
| `whole-build.memory.tsv` | 186,815 | `c5ec952c525224d8f8944b00e667506a723a1a495753dbe642f5e7615b07d908` |
| `whole-check.log` | 132,123 | `cb1b5c3f18e01870446ecbbece6eed1706a16b40039b71942d168a3e2bf9858b` |
| `whole-check.memory.tsv` | 159,436 | `d3c8ddb5aff9530194f0e25f21267dfe4ddfe67f383e7dfd692a45bfa067a549` |

### Option A limits and boundary tests

The emitter now counts the methods that would receive a theorem
after propagating call coverage. It checks that count against 512,
the methods and constants lists independently against 16,384,
and the distinct names used by class preparation against 2,048.
It adds `document.size` to every accepted method of a document
over a bound and emits only its coverage records in `Tv`.

`TvEmitterTest` exercises each face and one past, including names
without class records and a 513-entry document whose ineligible
entries do not enter the theorem count. The full emitter test task
and CLI install passed. Fresh Guava emission with the limits
compares byte for byte in `Types`, `Consts`, `Funs`, `Ir` and `Tv`
against the package that the checker validated. The fixture
goldens have no diff from the limits.

The cold `make t0` reached its wall limit in Gradle without
reporting a failing test. The same Gradle test and install
command finished in isolation. The warmed `make t0` passed
at 149.7 judged CPU seconds of 240, with 15,642 equal Lean
golden modules and 8,621 passing smoke comparisons.

Run the staged real document probes with
`taskset -c 8-11 bash build/C2-T1n/document-bounds-stage/replay-boundaries.sh`.
It saves the emission, build and checker logs by shape under
`document-bounds-stage/option-a/`. The script builds the theorems
of the eight-program documents and runs the independent checker
on the one-past documents' uncovered records.

### Nullable arguments in directional preparation

The eight-program ECJ and javac cases on `9842e39b9` each
build all 488 theorems. Their wall times are 913.50 and 913.72
seconds, and their sampled cgroup peaks are 7,755,108,352 and
8,147,415,040 bytes. The kotlinc case has 504 method records
and 480 covered entries. Its build ends after 1,037.93 wall
seconds with 64 `expected a relational simulation` errors,
all in directional commands. The first is the forward proof
for `gen.G0000#nullableBang([I)I`, at `Tv.lean:34975`. Its
5,121-byte build log has SHA-256
`5806c1c7edb4e85863a2c48b3c0cacb4bb68b2e60d91c3468d7c8ee029386e85`.

`EntryGraph.nullableAdvance` changes the context by substitution
on each constructor branch of `Option`. The current `mapContext`
rebuilds the record with the default `singleDirection = false`.
That makes `finish` apply `And.intro` to a single simulation,
whose reduced proposition is itself a conjunction. Preserve the
entry mode through substitution, and have the direction command
walk every pending decoded branch, using the same shared callee
memo as the paired proof. The direction's proposition, the
entry decoder's checks and the command count are unchanged.

The first launcher also attempted independent replay on the
eight-program cases. I stopped its initial Lean process by its
sampled PID, then used `replay-boundaries.sh`, which checks the
one-past cases independently and measures the eight-program
cases' builds. After the Kotlin failure I ran the four one-past
inputs separately with `replay-one-past.sh`, the same script
starting at `ecj-9`.

The ordinary one-record package for `gen.G0007#nullableSafe([I)I`
reproduces the failure in both commands (lines 87 and 89).
The same generated source builds through `Tv` with the repair.
The reproduction, IR and manifest are under
`build/C2-T1n/nullable-direction/`. The full kotlinc face keeps
the original emission and can be replayed by
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/replay-boundary.sh`.
The repair's `make t0` passes.

The one-past theorem inputs build and pass `tv-check.sh`.
ECJ and javac each report 551 accepted and 551 uncovered.
Kotlinc reports 542 accepted and 542 uncovered among its 569
records. Each has zero validated theorems and no preparation
command. The checker takes 28.09, 28.76 and 31.17 wall seconds,
respectively, from the `check.log` of each package.

The independent record-bound probe combines Guava and Commons
IO. Its 18,646 method records include 464 accepted entries. It
emits 464 `document.size` coverage rows and zero preparation
commands. The build exits zero in 66.70 wall seconds and
114.47 CPU seconds. The independent checker exits zero in
268.22 wall seconds and 314.52 CPU seconds with `464 accepted,
0 validated, 464 uncovered`. Its initial replay overlaps the
focused nullable repair build and t0. The build and checker log
sizes and SHA-256 values under `option-a/guava-commons-io` are
507 bytes, `2bf231014db29a1278f64b2ab4df9befa250f07889f3566c5c24b3d3f347ed25`,
and 146,232 bytes, `250271ad60b29039c7be80d8ee1fe0883479834f23bfc7cd99bbc37530aa5244`.

The full kotlinc boundary replay starts from the existing model
modules on commit `2e60079f3`. Its build and memory records are
`nullable-direction/boundary-build.*`. The remaining generated
row uses the prior first unit's measured `P = 6` GiB to choose
`JOBS=2`, once the boundary replay has passed. Its launcher is
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/generated-30.sh`.

### Kotlin document boundary passes

`taskset -c 8-11 bash build/C2-T1n/nullable-direction/replay-boundary.sh`
completed in the foreground on `fc01a766d`. The unchanged
504-record Kotlin document builds all 480 theorems and produces
`Tv.olean`. No directional error recurs. The three eight-program
faces now build, with 488 ECJ, 488 javac and 480 kotlinc theorems.

| Wall seconds | CPU seconds | Max process RSS (KiB) | Sampled cgroup peak (bytes) |
|---:|---:|---:|---:|
| 1,051.66 | 1,058.04 | 6,806,384 | 5,882,990,592 |

The ambient cgroup limit was 52 GiB. The measured peak was below
the 16 GiB acceptance threshold, with zero OOM kills. The build
log reports `Built Tv` at line 3 and exit zero at line 5.
The 275-byte `boundary-build.log` has SHA-256
`98132acea6bf5bfe6018073cb095e8171ce9d767ff8eb2118d4b6007022a23bc`.
The 26,893-byte `boundary-build.memory.tsv` has SHA-256
`67e36560a69c237a6d1add580ebcacbecbe5c157324ae9cd1eb73fe8fe4fb67c`.

The golden diff against merged `main` covers 1,748 `Tv.lean`
files. It adds 406,146 preparation command lines and 388,212
blank lines with zero removed lines.

### Scalar join after an overwrite

The standard 30-unit row on `cffd96616` reached a proof failure
in `gen/ecj/s20261116/c0005`. The 1,842-byte
`nullable-direction/generated-30/reports/39eedf75a746e32cc510.log`
reports the same backward failure at lines 5, 7, 10 and 13 for
`gen.G0029#h0(I)J` and its three callers. The one-entry ECJ
extraction in `nullable-direction/g0029-join/` reproduces it at
line 153 of its unchanged `Tv.lean`. The scoped join `jp6`
inherits the loop interface's required `a`. Its model has no
free capture of that binding. One predecessor changes `a`,
and the first IR statement of the join overwrites it with
`l2i(load v0)`.

IR spec §3.3 evaluates the assignment's value before changing its
destination. `Sem.evalAssign` and the `.assign` case of the
interpreter implement that order. The local join therefore can
start with a `Sim` interface leaving out the inherited destination
when its first statement is a scalar assignment and a walk over
the whole right-hand side finds no read of that destination.
Use the existing expression reader for constants, local loads,
conversions, unary operations and binary operations. Unknown
expression shapes retain the inherited bindings. The join
builds its obligation and its proof from the same adjusted
interface. Its formal parameters still take their bindings
through the existing argument check. The assignment's proof
evaluates the RHS under `Sim` and reintroduces the destination
with the checked assigned value. Lean's `Expr.isAppOfArity`
checks both the constructor head and its argument count before
the assignment's fields are read.

The isolated theorem builds with this change. The scratch
`JoinOverwriteTest.lean` reduces the witness to a scalar mutual
loop, an enclosing local join and a branch that changes the
destination before the join overwrites it. It reports the same
failure on the current library at `/body/4` and passes on the
scratch library with the adjusted join interface. The generator
row continues against its original build so that its remaining
units use the same library digest.

### Scalar join input liveness

The next ECJ unit, `c0006`, fails on `gen.G0030#m0(IJI)J`.
The 1,243-byte `generated-30/reports/987bc739d1a40d0ae817.log`
reports the forward failure at line 5, before the `if` at
`/body/1/body/0/body/10`. Its SHA-256 is
`9c131c7f5f06e4e25f557d3c1a62acbf1cebd6de2ae5ca653e89df02e221c9ad`.
The one-entry extraction in `nullable-direction/g0030-join/`
reproduces it at the local join `jp2`. Both branches of its first
statement assign `s0` independently of its incoming value. A check
and a return follow. Keeping only the initial overwrite loses the
stale `s0` obligation and reaches a second stale obligation for
`a`, which this terminal statement array never reads.

Compute the incoming live names for the join's own IR statements.
A scalar assignment removes its destination from the tail's
requirements and adds its RHS reads. A divisor check adds its
reads. A scalar conditional joins both incoming sets and its
condition's reads. A return needs only the return expression.
Normal exit to the enclosing continuation and an unrecognized
statement retain all lexical bindings. IR spec §3.3 gives these
evaluation and control rules. The inference affects which
initial `Sim` assumptions the join asks for. Model captures and
formal parameters remain available, and the walk checks each
assignment, condition, return and jump using its existing rules.

Both one-entry theorems pass with that inference in the scratch
`Walk.olean`. The original row still uses its own build.

### Generated replay stopped for the verified repair

ECJ `c0007` also fails, at `gen.G0035#m0(ZJ)J`'s forward
join for the assignment to `a_1` at `/body/4/body/2`.
The 1,239-byte `generated-30/reports/a1fb50e8cc06010da5eb.log`
reports it at line 5 and has SHA-256
`3b8fb18c8e476a8b1b8329f5314434d054cefa325806de72eca81e1e6b7f14e7`.
The same liveness repair builds the one-entry extraction and
all four methods of the `G0029` caller closure in the scratch
library. The focused two-branch regression fails before the
repair and passes with it.

I stopped the original row through its recorded runner PID
after the ten ECJ units and the first javac unit had verdicts.
Eight units passed, three failed, and 19 had no verdict.
The stopped run exits 143. Its 1,025-byte `tv.log` has SHA-256
`6441e3040551ad23c1455f4feb4b82130509f5b61bc1ae30578ce453bf890ffa`.
Its differential run passed all 8,639 compared methods, with
zero mismatches across 1,734,978 rows. The 596-byte
`inventory.tsv` compares all 9,139 compiler, ID and verdict rows
with the six larger units and has SHA-256
`2c066e3112ed8380454519b34249aea4f217d90ca63820408d840fba1696579a`.

The integrated reader computes union of branch inputs and reads
on the join's own statement array. The existing kernel checks
establish the smaller `Sim` interface at each incoming edge.
The regression is in `PreparedPackedWalkTests.lean`. Rerun
the standard row with
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/generated-30.sh "$PWD/build/C2-T1n/nullable-direction/generated-30-liveness"`.
It writes a separate record. The largest sampled Lean worker
RSS of the stopped row was 6,432,744 KiB, or `P = 7` GiB
rounded up, which still gives two workers.

The integrated `PreparedPackedWalkTests` build passes all 277
jobs. The regular Lake build then checks all six theorems across
the reduced `G0029`, `G0030` and `G0035` packages. The three
packages retain their emitted theorem statements. `make t0`
passes before the normal commit hook.

### Join inputs across a switch and its block exit

The acceptance retry on `2f7e11e0d` passes every ECJ unit,
including the three original failures. The javac unit `c0006`
fails at `gen.G0034#m1(IJ)I`. The 1,273-byte
`generated-30-liveness/reports/26c66e93ae647c833f85.log` locates
the backward mismatch for `k0` at line 5. Its SHA-256 is
`759e1cf41247251e9d3e6fab2ea5d350a7683c3a4f33fc6f1045d9d4215ae13c`.
The two-method closure under `nullable-direction/g0034-switch/`
reproduces the failure at the join's opening switch. The selector
and scalar call read other locals. Each switch path either returns
or breaks the enclosing block. The suffix following that block
returns without reading the overwritten `k0`.

Carry separate input requirements for normal completion and for
each in-scope break. An enclosing `seq` supplies the requirements
of its tail. An enclosing block's label maps to the requirements
after the block, and a break uses that map. A switch includes
the selector's reads and the union of the cases and default.
Scalar calls read their arguments. An assignment of a call
result also removes its destination from the continuation's
requirements. A loop's normal completion or continue keeps
the lexical names required by its induction interface. Opaque
statements and unresolved control labels keep the lexical names.

IR spec §3.3 and §4 define the switch, call and break behavior.
`Sem.callNode` identifies call assignments and `finishCall`
keeps the caller's locals apart from the named destination.
`Sem.runStmt` returns a break completion, and the matching
block converts it to normal completion. Lean's
`Expr.rawNatLit?` reads literal label keys. The proof still
relates the original model to the original IR at each join.
The one-method parent and its callee build when the scratch
library uses these control transfers.

The full javac `c0006` source checks all 302 theorems against
the scratch library without re-emission. Its standalone Lean
command exits zero. The combined module regression keeps
the mutual loop and checks both the assigning conditional and
a switch with a break to its enclosing block. The current
library fails at the switch join, and the scratch library
checks both examples. The scratch checks overlapped the fixed
head's already-red generated row. The row's cgroup sampler
therefore includes both processes during that interval.

### Kotlin scalar kernel limit

The kotlinc `c0006` unit reaches a kernel deterministic timeout
at `gen.G0034#m1(IJ)I`, at `Tv.lean:24321`. The next
`achates_tv_checked` reports that the theorem is missing.
The 1,213-byte `generated-30-liveness/reports/31ad9815411bb8792040.log`
has SHA-256
`12597d9564273e87ec988b57965b6bb545ac4399c259f4d5ed55a8b99894858a`.
Both compiler records carry the same method ID. The Kotlin
method has 149 statements and 24 locals and uses its own
compiled control flow.

The ordinary two-method Kotlin extraction under
`nullable-direction/g0034-kernel/` reproduces the kernel timeout,
including with the checked switch liveness repair. A checked
auxiliary for the combined scalar body also fails. Two named
directions show the kernel timeout during publication of the
backward proof. In the same probe the small callee publishes
both directions successfully.

Lean's `Meta.mkAuxTheorem` closes a local proof over its
context and adds an ordinary auxiliary lemma. Its result is
the named lemma applied to the abstracted arguments. Naming
local join proofs synchronously reaches the default Meta count
in `isDefEq`. Naming the backward joins under default checking
still reaches the kernel limit on one such lemma and the
parent theorem. These are diagnostic scratch modules. The
published limits, statements and emitter rules are unchanged.

Naming only the method value, the reached callee proofs, the
checked block steps, and the individual arms were also tried
under `g0034-kernel/{named-method,named-callees,named-block-steps,named-arms}/`.
The combination of named switch arms, block steps and callee
proofs still fails the kernel check. The next diagnostic needs
to locate the costly conversion inside the backward proof's
failed local join or contextual step. The current branch keeps
the proven switch liveness change.

### Completed generated row on the scalar liveness repair

The foreground retry on `2f7e11e0d` completes all 30 units.
ECJ is 10/10, javac 9/10 and kotlinc 9/10. The two failures
are exactly the `G0034#m1(IJ)I` cases above. The generated row
reports 8,390 accepted and validated theorems from the passing
units. The 2,976-byte `generated-30-liveness/tv.log` has SHA-256
`84d368a487215c07a626aee9d8c1f6404e5b6dbf7bd23b945d14cef1a1f16742`.
The per-unit record `summary.tsv` is 2,709 bytes, SHA-256
`a2620228132c05f6754487d858c9c544fa3354362fa84838bb5d790b1da8eef4`.
The inventory still contains all 9,139 compiler, ID and
verdict rows of the original units.

The largest sampled unit RSS is 10,190,676 KiB at the failing
Kotlin unit, or 10 GiB rounded up. The cgroup peak is
17,241,444,352 bytes during the overlapping scratch diagnostic
at 01:20:19 UTC. The ambient limit was 52 GiB and no OOM kills
were recorded. The acceptance replay needs a clean memory
record after the remaining fix, with one worker from
`floor(14 / 10)` using the largest observed unit.

On the integrated switch repair, `PreparedPackedWalkTests`
passes all 277 build jobs. The regular Lake build checks
eight theorems across the reduced `G0029`, `G0030`, `G0035`
and javac `G0034` packages. `make t0` passes before the
normal commit hook.

### Kotlin backward proof at the call continuation

The named-join diagnostic maps the failed `_proof_1_11` to
`/body/5/body/1/else/2/then/0/then/0/then/0/else/1/then/0/then/0/then/1`
in the two-method Kotlin reproduction. It is the conditional
at source line 147, with lifted calls to `h0` on lines 148,
149 and 150 in the first arm. The annotation and kernel
messages are lines 3, 13 and 21–23 of
`g0034-kernel/joins-default-check/annotated-theorem.log`.
The log has 2,050 bytes and SHA-256
`d1ea7c546933316de57a23f829bcd095a76be73e54d9cab0f18efaef1f0187d0`.

The scratch runs reuse the unmodified two-method package.
Each compiles its own `Walk.olean` and places its library
directory first on the package's `LEAN_PATH`, then runs
ordinary Lean on the emitted `Tv.lean`. Under
`g0034-kernel/`, `shared-call-spines` extends the existing
model suffix sharing to call-headed binds. The
`abstract-call-locals` attempt uses the existing checked
`Sem.sim_locals` rule at assigned call exits. The
`fused-call-bind` attempt combines the three existing
backward rules for a call, packing and the result bind into
one generic lemma. All three runs exit 1 with the same
151-byte log (SHA-256
`300869c924cb3431d3acce80dfd80dcb02f7fa8fc824b265b23df629e6375576`)
and identify the kernel timeout at `Tv.lean:162:8`.

Closing individual call continuations with the reached
callee proofs named reports six auxiliary declaration type
mismatches before the same public theorem times out. Two
printed types show a model alias generalized as a parameter
in the expected type, while the proof type contains the
corresponding bind and its local suffix. See lines 9–111
and 116–212 of `named-call-continuations/theorem.log`
(14,759 bytes, SHA-256
`dd214025779b8c60ff6321e3bbdeb5da1e08b5f2fa9624106989591f98e827d0`).
Lean 4.34.1's `Lean/Meta/Closure.lean:62–96,168–176,285–306,457–460`
describes its default abstraction of local lets whose
values were not expanded by its type check. Its
`zetaDelta` argument substitutes let values into the type
and proof during closure. The kernel still checks the
resulting theorem with the normal default limits.

Expanding the local lets when closing both the call
continuations and local join proofs removes those auxiliary
errors. Its output still ends at the public theorem's
kernel timeout. See `expanded-call-and-join-proofs/theorem.log`
(1,723 bytes, SHA-256
`83491317bf1c4ed847a55f22c10a59402a1696f020a8c33e78fe736c26fba4e1`).
Several printed types in the earlier run contain successive
`Sem.Tv.next doc method []` frames between a lifted call and
its outer continuation. These frames also occur in the
unmodified walk at each last statement.

The repair uses the equation
`exec doc method state [stmt] k = after (runStmt doc method state stmt) k`.
In `Step.lean`, `exec_cons` produces `next doc method [] k`.
`next` passes abrupt completions directly to `k`, and
`exec_nil` gives exactly `k state .normal` for the normal
completion. Equality at each state and completion proves
the single-statement equation. The walk keeps the existing
outer continuation after applying it. The consumer checks
that the remaining list is literally empty and uses the
ordinary sequence rule for nonempty lists and the
`WithCalls` semantics. This is a library theorem over one
statement and the current continuation. It introduces no
generated command or additional document read.

The `empty-sequence` scratch module uses this rule at both
scalar statement entry points. Ordinary Lean on the
unmodified two-method Kotlin `Tv.lean` exits 0 with empty
output. The `empty-sequence-original-model` run also passes
with the original model expression at the semantic
transport. The integrated implementation keeps that
expression and shares the statement step at both entry points.

On the preceding switch repair, the 34-input cycle family
reports 168 checked theorems and 98 uncovered rows, with
74,330 as the largest declaration count. The runner
`nullable-direction/switch-cycle-family.py` exits 0. Its
2,893-byte `switch-cycle-family.log` has SHA-256
`921143075e09e0376b0bdc5bce7f3a8e53ad1a6c01532ac3ad0093805e6fd160`.

### Independent replay of the repaired javac unit

`taskset -c 8-11 bash build/C2-T1n/nullable-direction/verify-switch-unit.sh`
exits 0 on the switch repair `152df1daf`. It builds the
ordinary `Types Consts Funs Ir Tv` targets for the original
generated javac `c0006` and runs `scripts/tv-check.sh`
with its original IR and manifest. That check validates
302 of 302 accepted methods, with zero uncovered. The
statement listing and `check-proof-statements.sh --decide`
audit the same 302 accepted entries and `Sem.tv` theorems.
The axiom audit passes.

| Evidence in `g0034-switch/integrated-unit/` | Bytes | SHA-256 |
|---|---:|---|
| `check.log` | 117,572 | `28b985c56a0874c2068b34be319f80d29b54dd8af511e80d5cb43dbabd249229` |
| `statements.tsv` | 5,606,535 | `baa04fdbc28f1ec46eff0b9de1324d2c66076ca1e46d4eef8d5cda6f51e6bfbc` |
| `axioms.log` | 125 | `ece958fa2f33f988eb7826529e3935ec02dab1f1d14d751d76b8aca2275c22c8` |
| `audit.log` | 139 | `33b63952932cf950e93933373d27b1c6f6f025073387b828b9d9d608b8e66499` |

### Rebuilt Kotlin unit on the empty-continuation repair

On `af18b5fe0`, the ordinary Lake build of the two-method
reproduction completes all 290 jobs. Its last `Tv` job
takes 7.6 seconds. The current proof library and checker
also build through all 398 jobs, including
`PreparedPackedWalkTests` and the scalar and reference
walk regression module.

`taskset -c 8-11 bash build/C2-T1n/nullable-direction/verify-kotlin-unit.sh`
starts with the generated kotlinc `c0006`. The runner
records the committed `Walk.lean` digest
`1580ceeb3511cd843915729c5bcfd6f214ad5772cc28535d04eaaca2d90f7f09`.
The package has 312 methods and 297 theorem records. Its
ordinary Lake build exits 0 with `Tv` built in 731 seconds.
The 882-byte `g0034-kernel/integrated-unit/build.log` has
SHA-256
`1c9e15a28b538e36cd36253b633c1f3bdb6d1ca7da17ad8bb79f78c9f769759f`.

The Kotlin runner exits 0. The independent checker validates
297 of 297 accepted methods, with zero uncovered, and the
statement listing and `--decide` audit pass on all 297 public
statements. The axiom audit passes.

| Evidence in `g0034-kernel/integrated-unit/` | Bytes | SHA-256 |
|---|---:|---|
| `check.log` | 117,001 | `c79e75a41295039a7607b05c0381d0b00d448f3331d81b258433e3d314744b88` |
| `statements.tsv` | 5,836,886 | `05cb1c32351a07a8fdd3fc9fb2867013a69acf4880c3d56d7929f3ff563c48c7` |
| `axioms.log` | 125 | `e000b2f04d47ea458ea9285cdad641db77d044867fce0f30eb2506b66f25044e` |
| `audit.log` | 139 | `47fdd93e4c15bb784717dfe3471cd393109ede01775886d9c836dee0a9bb660e` |

The ordinary `scripts/tv-check.sh --self-test` exits 0.
It reports 22 plants and 22 honest forms. Its 437,294-byte
`empty-sequence-checker-self-test.log` has SHA-256
`296ac8f0531b848dd446ee1af3864de5f632c83057203540eabf18ba54fb59b9`.
The `aloop` probe at 137 keeps the byte-identical manifest.
The block member is rejected with `FIXPOINT_BLOCK`, its
caller is rejected, and its package has no `Tv` records.
The independent check exits 0 with zero accepted, validated
and uncovered. This run's 108,402-byte
`empty-sequence-aloop-137/check.log` has SHA-256
`167db4cac72341c309dbe27263a2ce179b6e206ee071d49d11a2afa79e676464`.

On `af18b5fe0`, `JOBS=1 bash scripts/tv-build.sh --fixtures 'document/*'`
with its package and report directories under
`nullable-direction/empty-sequence-fixture-*` finishes
eight packages, 30 accepted, 30 theorems and zero failures.
The 305-byte `empty-sequence-document-fixtures.log` has
SHA-256
`d33ac69985dc28da0721d7a8414ccaa777a23b42d87f8beef68ad8c64a0819bf`.

The original javac two-method reproduction also rebuilds on
`af18b5fe0`. The independent checker reports two accepted,
two validated and zero uncovered. The 108,443-byte
`empty-sequence-javac-check.log` has SHA-256
`1adf1943aee4dd6e0478cd622714e47545311a44ea74f35b609c47b933bb32ab`.

The current cycle family runs with
`taskset -c 8-11 python3 build/C2-T1n/nullable-direction/empty-sequence-cycle-family.py`.
All 34 inputs pass with 168 checked theorems and 98
uncovered rows. The largest declaration count is 74,289.
The family guard finds no realized member `eq_def`.
The 2,893-byte `empty-sequence-cycle-family.log` has SHA-256
`0c5a0ccb72a4452ddf262033198bd9759eacb1d673f363a260c4a172bfe6b662`.

The next acceptance is the clean 30-unit run on the
repaired head, alone in lane L with one worker. The
recorded runner is
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/generated-30.sh "$PWD/build/C2-T1n/nullable-direction/generated-30-final" 1`.
The earlier 30 units' wall times sum to 31,311 seconds,
which exceeds one eight-hour session at one worker.
The stock row publishes each memo after that unit passes and
checks the before and after library digests. If the next
session approaches its limit, preserve its reports, send
`TERM` to its recorded row PID, wait for the row to exit,
and resume on the same library and generator digests. Keep
the original measurements for each memoized unit.
The complete fixture suite, remaining impact checks,
prover, lane T gate and review follow.

### Clean generated replay on the merged branch

Both `Merge C2-T1zj` and `Merge C2-T1zi` are on main's
first-parent line. The merge at `fc3064e53` brings in
main through `4345a0cf6`. The proof and emitter sources
are the ones used for the repaired Kotlin check above.

```bash
taskset -c 8-11 bash build/C2-T1n/nullable-direction/generated-30.sh \
  "$PWD/build/C2-T1n/nullable-direction/generated-30-final" 1
```

The runner uses `gen-step.sh --count 50 --chunk 5 --seed 20261116`
and the stock generated `tv` row. The generator reports 8,639
passing differential methods from its memos, with zero mismatches.
The inventory compares
all 9,139 compiler, method ID and verdict rows against the six
original units. Each new unit has 294–316 method records and
uses the writer's part form. The library builds 398 jobs and
replays 20,537 declarations across 283 modules.

The row runs alone with one worker and samples combined Lean
RSS and cgroup memory every five seconds. The ambient cgroup
limit reads 52 GiB, and the acceptance compares the observed
peaks against 16 GiB. The stock worker's elapsed and CPU times
cover its build, independent check, statement listing and audits.
The memory table uses the separate Lean sampler. The stock RSS
poller occasionally loses a process as it exits.

The golden diff against main adds 406,146 preparation commands
and 388,212 blank lines in 1,748 `Tv.lean` files.

The foreground row exits zero near 10:44:15 UTC with 30 passing units,
8,989 accepted methods and 8,989 independently validated theorems.
Each statement listing and both audits pass. The ordinary Lake build
reuses the kotlinc `c0006` object from the isolated replay on the
same source. The row runs that unit's independent check and both audits.

At P = 9 GiB, the release run can use 4 workers.
The measured worker wall times project about 395 hours for
6,000 units at that concurrency. The row records unit timings.
An individual theorem's median requires a separate instrumented run.

The maximum sampled Lean RSS is 6,444,420 KiB. The sampled
cgroup peak is 9,215,770,624 bytes, with zero OOM kills.

| Unit | Result | Methods | Theorems | Wall s | CPU s | Lean RSS KiB | Cgroup bytes |
|---|---|---:|---:|---:|---:|---:|---:|
| ecj/c0000 | ok | 306 | 306 | 935.136 | 942.79 | 6427308 | 5143175168 |
| ecj/c0001 | ok | 301 | 301 | 912.069 | 919.62 | 6415748 | 5279772672 |
| ecj/c0002 | ok | 301 | 301 | 918.480 | 925.94 | 6415004 | 5405417472 |
| ecj/c0003 | ok | 303 | 303 | 916.866 | 924.29 | 6418372 | 5541228544 |
| ecj/c0004 | ok | 300 | 300 | 927.998 | 935.59 | 6408632 | 5660614656 |
| ecj/c0005 | ok | 294 | 294 | 945.976 | 953.65 | 6428496 | 5822009344 |
| ecj/c0006 | ok | 302 | 302 | 938.051 | 945.73 | 6420844 | 5943365632 |
| ecj/c0007 | ok | 305 | 305 | 937.409 | 945.26 | 6421796 | 6078418944 |
| ecj/c0008 | ok | 303 | 303 | 917.337 | 924.82 | 6414976 | 6211461120 |
| ecj/c0009 | ok | 298 | 298 | 921.089 | 928.57 | 6418096 | 6338281472 |
| javac/c0000 | ok | 306 | 306 | 954.104 | 962.02 | 6429624 | 6490664960 |
| javac/c0001 | ok | 301 | 301 | 916.699 | 924.19 | 6419944 | 6610395136 |
| javac/c0002 | ok | 301 | 301 | 919.813 | 927.25 | 6419332 | 6746226688 |
| javac/c0003 | ok | 303 | 303 | 919.322 | 926.74 | 6246320 | 6690930688 |
| javac/c0004 | ok | 300 | 300 | 932.665 | 940.26 | 6419008 | 7012020224 |
| javac/c0005 | ok | 294 | 294 | 951.980 | 959.77 | 6428948 | 7170506752 |
| javac/c0006 | ok | 302 | 302 | 945.188 | 952.95 | 6426408 | 7301836800 |
| javac/c0007 | ok | 305 | 305 | 940.652 | 948.30 | 6415028 | 7439585280 |
| javac/c0008 | ok | 303 | 303 | 921.733 | 929.14 | 6414372 | 7577284608 |
| javac/c0009 | ok | 298 | 298 | 923.307 | 930.74 | 6417488 | 7709954048 |
| kotlinc/c0000 | ok | 316 | 301 | 1069.989 | 1078.18 | 6444420 | 7889838080 |
| kotlinc/c0001 | ok | 311 | 296 | 1030.901 | 1038.82 | 6429024 | 8026816512 |
| kotlinc/c0002 | ok | 311 | 296 | 1033.649 | 1041.53 | 6420756 | 8170311680 |
| kotlinc/c0003 | ok | 313 | 298 | 1030.856 | 1038.67 | 6425744 | 8308383744 |
| kotlinc/c0004 | ok | 310 | 295 | 1048.125 | 1056.15 | 6426916 | 8465293312 |
| kotlinc/c0005 | ok | 304 | 289 | 1074.001 | 1082.14 | 6442452 | 8642826240 |
| kotlinc/c0006 | ok | 312 | 297 | 426.350 | 430.63 | 6443728 | 8793796608 |
| kotlinc/c0007 | ok | 315 | 300 | 1054.567 | 1062.54 | 6431144 | 8932470784 |
| kotlinc/c0008 | ok | 313 | 298 | 1035.628 | 1043.50 | 6425532 | 9066713088 |
| kotlinc/c0009 | ok | 308 | 293 | 1037.663 | 1045.44 | 6426216 | 9215770624 |

| Raw record | Bytes | SHA-256 |
|---|---:|---|
| `head` | 41 | `a6e8c9ca11420ebb76a65eaf6ddb2abfbd65239de3e83e9b5248b46711c7ce97` |
| `inventory.tsv` | 596 | `2c066e3112ed8380454519b34249aea4f217d90ca63820408d840fba1696579a` |
| `generator.log` | 3,752 | `b9989645f6535b0d7519cdb27657bced8b487239f1369e4bede565c40f91672c` |
| `tv.log` | 2,527 | `7f3a23e98354382bc7d9e069cbf5ca65d74ef6e239167a5167a1084c01e59856` |
| `tv.memory.tsv` | 709,202 | `47be9b69f1536723158fc4af19309bf0a6e44b9bf5862f34c936ba6b63bb6d4b` |
| `summary.tsv` | 2,658 | `b2f7694d49779aea96d1769073dfc04968894a6c6992dc220faab741bf2b7118` |

Run the unfiltered fixture acceptance on the settled library, using the grouped driver to preserve passing memos between sessions. Complete the remaining impact checks, then hand off to the prover for item 4 and repeat the dependent patch judge. The lane T gate and review follow.

`make t0` passed before the commit. The timing is in
`generated-30-final/t0.log`.

### Fixture replay on the settled library

`git merge main` on `0b38ecf0e` reports that the branch is current.
Main contains both C2-T1zj and C2-T1zi. The golden diff from main
still changes 1,748 `Tv.lean` files, adding 406,146 preparation
commands and 388,212 blank lines with no deletions.

```bash
taskset -c 8-11 bash build/C2-T1n/nullable-direction/replay-fixtures.sh
```

The driver uses two workers and 22 selectors that partition the
2,193 packages, followed by the unfiltered `bash scripts/tv-build.sh`.
Each group publishes its passing memos only after the stock build
and checker confirm a stable library digest. The first group replays
20,537 declarations across 283 modules, with 347 excluded unsafe or
partial declarations and 106 checked duplicate theorems.

The shallow commands `bash tests/fixtures/review/<set>/run.sh .`
pass for M3-T18, C2-T2c, C1-S4, M6-F2, M6-F4 and M6-F5. M3-T18
checks the pin table and its judge's plants. Its full patch control
still depends on the prover's model regeneration.

The following impact invocations reproduce the checkout-path failure
on this head. The runner passes `--deep` to `cd`. The logs are in
`build/C2-T1n/nullable-direction/final-impact/`.

| Invocation | Exit | Failing lines |
|---|---:|---|
| `bash tests/fixtures/review/M1-T6/run.sh --deep .` | 1 | Log 1–3, runner line 39, missing `/scripts/lake.sh` |
| `bash tests/fixtures/review/M8-T7-r9/run.sh --deep .` | 2 | Log 1–2, runner line 5 |
| `bash tests/fixtures/review/M12-T6a/run.sh --deep .` | 1 | Log 1–3, runner line 8, missing `/bin/achates` |
| `bash tests/fixtures/review/M12-T4/run.sh --deep .` | 1 | Log 1–3, runner line 55, missing `/scripts/lake.sh` |

The largest fixture document, `kotlinc/kotlin/spec/KtDataClass`,
passes the stock worker on this head with 44 accepted methods,
44 validated theorems and zero failures. Run
`bash scripts/tv-build.sh --fixtures kotlinc/kotlin/spec/KtDataClass`
with `JOBS=1` and the same `TV_OUT` as the grouped driver.
`fixtures/largest-fixture.log` is 305 bytes, SHA-256
`935e1e65f32954b2cdaddd3b772a24a50295eeb1ace328a6886c478507ac0c31`.

### Marker helper activation and read summaries

L40 allows a Kotlin marker helper to call another marker helper when
it supplies the required null marker. The checker can keep each helper
in the callable closure without giving it a public manifest entry.
An ordinary Kotlin default expression can form that chain. `TvEmitter`
currently schedules `ActivationSchedule.method` and `words` for every
eligible callable. The marker roots fall outside C2-T1zj's U5 pairs,
which count each public theorem and the records it reaches.

The scratch probe under `build/C2-T1n/nullable-direction/helper-count/`
uses the installed `achates.fixture.Compilers.compile` with `kotlinc`.
Set `f0(x: Int = 0): Int = x + 1`, then declare each `fi` with `f(i-1)()`
as its default and the same body. `entry()` calls the last function
with its default. Extract only `markerchain.MarkerChainKt#entry()I` with
`achates extract --compiler kotlinc --closure`. Run `achates check`,
then `achates lean --manifest` on each document. Count the emitted
`achates_tv_activation_reach` commands by the root argument and count
`achates_tv_words` with a `$default` root.

| Default helpers | Document methods | Public theorems | Public reach commands | Helper reach commands | Helper word commands |
|---:|---:|---:|---:|---:|---:|
| 2 | 5 | 3 | 4 | 4 | 2 |
| 5 | 11 | 6 | 10 | 25 | 5 |
| 7 | 15 | 8 | 14 | 49 | 7 |

Each helper has a distinct suffix of the chain, so caching the complete
active set still copies the suffix's reach facts for every helper.
The largest probe builds in the ordinary package and the independent
checker validates all eight accepted methods with zero uncovered.
`helper-count/7/verify.log` is 108,692 bytes, SHA-256
`57e8c39b26c01ce342b7e6f2bafda808bd0e29452fdecf01d114eba57d16accc`.

The repair removes helper-only expected words and scalar frames from
this schedule. Their public consumers are in `Tactic.lean`. Helper call
routing reads a merged result from the checked direct route rows.
Relational helper entries and call transport still need the exact
`Sem.reads` equation and constant coverage for their helper ID.
In particular, `Sem.reads` selects by original method-record order
before `eraseDups`. Concatenating the children's read lists would change
that order when children reach interleaved or shared records.

Prepare the helper summaries in the existing callee-first component
order. Each record contributes its checked direct-call and raw-read
rows once. Each outgoing edge contributes the already named summary
of its target. For an internal cycle, share the block's summary and
prove reach within that block. Separate the graph proof from the raw
read selection as follows.

- A generic saturation theorem proves that `Sem.activation` is closed
  under `callIndex` at `doc.methods.length`. If the next step can add
  a name, each previous step must have increased the list of exposed
  call rows. Their count is bounded by the number of records. The
  least-closed-set argument then composes a singleton's activation
  from its own ID and the activations of its direct callees.
- A read-free closure needs one shared condition. Its members have
  empty raw-read rows, and their outgoing edges stay in the closure.
  The generic theorem gives `reads doc id = []` for every member. A
  record's inclusion check and its outgoing-edge checks are U2 and U4.
- For a closure with reads, merge named child row streams by source
  order. Equal keys designate the same writer record. The checked
  merge uses its two input certificates and the document's existing
  strict order. It returns the filtered union, so the exact `reads`
  equation preserves source order and then uses the existing
  `eraseDups`. Share constant coverage along the same input folds.
  A merge is per edge or bounded block and consumes named proofs. Its
  command must leave the merged list symbolic to avoid reducing an
  entire transitive scope at each helper. Test the query and kernel
  costs where the relational walker consumes the resulting read list.

`ClosedReadGuard.lean`, `ActivationSaturation.lean`, and
`OrderedReadUnion.lean` under the probe directory all check through
`bash scripts/lake.sh env lean <file>`. They prove the closed read-free
case, the saturation with direct-callee and component composition, and
exact ordered union for filters of a strictly ordered source,
respectively. The component theorem uses paths from a bounded
block’s representative to its members and back. It reuses those
paths for every root within the block.
The pinned `Init/Data/List/Lemmas.lean` and `Sublist.lean` supply
`flatMap_eq_nil_iff`, `filter_filter`, `filter_sublist` and
`Sublist.eq_of_length_le`. The ordered-union prototype uses the
existing `SourceOrder.Key`, extends the merge to a fold of child
filters and proves the exact `Sem.reads` equation from the resulting
ordered record filter. The prototypes leave the fixture replay's
product sources intact.

The first baseline fixture group `ecj/java/ownership/*` passes.
It checks 171 packages with 296 accepted methods, 288 theorems,
eight `call.overlap` cases and zero failures. The stock command
publishes the group's memos. The runner is stopped by its saved
process group after that publication, while the next group is in
preparation. The overall invocation exits 143. The full unfiltered
summary is still pending. `fixtures/groups/01.log` is 557 bytes,
SHA-256 `a6f7946fd4dbeeb2cf6d9299389b12f9fe6663cc70ef0bc5b96c59fbd7b24388`.

The overlapping-static probe uses four default helpers. `aLeft`
and `mRight` both call `zLeaf`, and `tJoin` calls both. `aLeft`
reads `beta`, while `mRight` and `zLeaf` read `alpha`. The
original package validates all five public theorems. The scratch
composition checks `Sem.reads` for both `tJoin$default` and `entry`
as `[beta, alpha]`, by writer record order and with the shared
read appearing once. `helper-count/statics/verify.log` is 108,597
bytes, SHA-256
`72138d345ab5becff5d8c35e9f848967c0c08b3d071dac46878af11713ace302`.
The composed check is `helper-count/statics/Replayed.lean` with
`SharedHelperReadProofs.olean` on the package's `LEAN_PATH`.

### Callee summaries in the emitter and the reader

`TvEmitter` reuses its callee-first component order and keeps
all eligible helpers, including a helper without a public caller.
The public activation schedule stays per public theorem. Callee
summaries are prepared from the direct rows of the methods in a
helper closure, with each method and JDK row visited once. The
scope takes checked call rows and one path in each direction
between each block member and its representative, derived from
the internal edges. It merges already named child read summaries
in writer order, and folds proof of constant coverage from the
same child summaries and the component's own rows. The helper
entry publishes the exact read equation, constant coverage, and
route. The reference walker uses only that helper's exact read
keys for its membership proofs. Public entries retain their
existing prepared inventory.

| Emitted preparation | Command count |
|---|---|
| Active source and order for component members | U2 and U4, each method or fixed JDK inventory row in a helper closure once with the ordinary source order facts |
| `callee_read_scope` | U2, one per component in the closure. Within the command, direct records and edges give one set of local facts, and each outside child supplies its named result |
| `callee_read_entry` | U2, one per eligible marker record. It consumes its scope and publishes the exact entry equations |
| `activation_root`, `activation_reach`, `words`, and the scalar frame commands | U1/U5 on public theorem roots. The marker helper emits no separate rooted schedule |

The two-, five-, and seven-helper inputs now emit zero helper-root
reach commands. Their ordinary roots still emit 4, 10, and 14 reach
commands, and they emit 4, 10, and 14 callee scopes respectively
with 2, 5, and 7 helper entry commands. The output diff for the
five fixture packages with marker helpers changes preparation
lines only. Their coverage records and public statements compare
exactly. All other emitted modules for those packages compare
byte for byte.

The entry command materializes the concrete keys from the component's
ordered read-bearing rows and checks their equation. It shares that
materialization across helpers in the same component. The reader
needs the concrete list when it transports read-set membership
through a call. The component certificate still holds the symbolic
merge of its immediate children. The public entry uses its original
prepared membership inventory.

The focused library build through `AchatesProof.Tv.Tactic` succeeds.
The seven-helper chain, the overlapping-static package and the honest
M12-T5d recursive helper document all elaborate with the new schedule
and the ordinary declaration limits. The focused copies import
`AchatesProof.Tv.Tactic` directly while the full library builds.
The emitter's 183 tests pass. The fresh Guava emission matches all
five modules of the recorded passing package byte for byte.

Re-emission of all 30 generated packages preserves `Types`, `Consts`,
`Funs`, `Ir`, the public statements and the coverage records. All 20
ECJ and javac `Tv` modules match byte for byte. The ten Kotlin `Tv`
modules each have 15 eligible marker helpers and emit 245 fewer
preparation commands. The comparison is in
`helper-count/generated-emission.tsv`. The prior independent replay
belongs to the previous schedule. The Kotlin preparations need their
package replay after this repair.

The M12-T5d standalone recursive runner still stops at its helper
prefix count. Run `python3 -I tests/fixtures/review/M12-T5d/tools/rec.py . build/C2-T1n/nullable-direction/helper-count/recursive`.
Line 1 of `helper-count/recursive.log` lists the two expected helper
commands and reports the count failure. Its broader `^achates_tv_helper`
pattern also includes the existing helper-order preparations. The
honest package it wrote elaborates with the new callee scope. The set
remains with the reviewer.

The full library and checker build succeeds with 400 jobs. The five
changed fixture packages also elaborate in their focused copies with
the same default limits. Their stock package checks are the next
foreground run under `helper-count/verify-repair.sh`.

The first `make t0` reached its 180-second wall limit in the cold
Gradle step with no failed test. The tier's exact Gradle test and
install command then passed in the foreground. The first warmed tier
passed every check and ran over budget at 299.2 judged CPU seconds of
240 while the library and focused builds were active. After the load
fell, the tier passed in 35.1 seconds wall and 90.2 judged CPU seconds
of 240. See `helper-count/callee-t0*.log`. The promise check passes.

### Stock validation of the callee summaries

On `c541070da`, run
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/verify-repair.sh`.
The ordinary package build and independent check pass for the
seven-helper chain (8 theorems), the overlapping-static diamond (5),
and the honest recursive set package (4). Each has zero uncovered.
The independent checker self-test passes all 22 plants and 22 honest
forms. The stock `tv-build.sh` selector for the five changed Kotlin
fixture packages validates 103 of 103 accepted methods, with zero
failures or uncovered. The library replay checks 20,716 declarations
of 285 modules, excludes 349 unsafe or partial declarations, and
checks 106 duplicate theorems.

`bash tests/fixtures/review/M12-T5b/run.sh .` and its `--deep .`
invocation both pass on this head. `bash tests/fixtures/review/M12-T5d/run.sh .`
exits 1. In `helper-count/impact/M12-T5d-shallow.log`, lines 7–8
show that `14-helper-write-dropped.patch` no longer applies.
Lines 17–18 report the patch pin mismatch, and lines 25–38
report planted failures at the directional preparation commands.
All of the judged controls close. The review set owns those pins.

| Raw record under `helper-count` | Bytes | SHA-256 |
|---|---:|---|
| `verify-repair.tsv` | 768 | `a03400a9d0f826b0436ea5c9a527dc64ff4fbdc2eecd3e89174be37f39308c58` |
| `stock-self-test.log` | 437,294 | `c9b702ed537b99cd98a691425c3c5f58515cb15a646524ca1c1cee8f3d2a0d7a` |
| `changed-fixtures.log` | 307 | `b84d3bd6997e54f661a94ca196007ba46a9b0f204a059e121d173fde60cc926f` |
| `impact/M12-T5b-deep.log` | 14,627 | `201c208e76586dca8ebd4721ddfe69eda6679cbde909754f6f27f56f0e57b20e` |

The actual 2,193 built fixture packages still match exactly one
of the existing 22 selectors. `helper-count/replay-fixtures.sh`
uses that partition and then runs the unfiltered summary. It writes
reports under `helper-count/full-fixtures/` and preserves the
baseline run's reports.

`bash tests/fixtures/review/M12-T5d/run.sh --deep .` exits 1 on
`75831ddc7`. The 200-method controls and the padded class controls in
steps 8, 9, 10 and 12 pass. Step 7's twenty helper commands and six
callers close, and step 13's prefix-name controls and plants agree.
The red lines in `helper-count/impact/M12-T5d-deep.log` are the patch
and hash at 7–8 and 17–18, the direction-plant judge at 250,
the duplicate metadata diagnostic at 258–259, the recursive helper
prefix count at 272–273, and the stale mutant patch at 300–302.
The duplicate-table plant, copied into `helper-count/impact/duplicate-metadata/`
while its scratch package still existed, fails the stock `lake build Tv`
at preparation. `duplicate-metadata.log` lines 9–10 report
`tv.metadata.repeated_part` and `tv.metadata.unvisited`, followed
by `tv.metadata.unprepared` from the readers. The review set's judge
expects the helper command to report the diagnostic. The deep log
is 22,807 bytes, SHA-256
`949b6cf812eeb2690056e4cd0b23d5cea3812e39253ba9c38856603942ec7c68`.
The duplicate build log is 6,156 bytes, SHA-256
`dccbd9cbc3f62b0f651c03da5a661e6c623a733566bd39ee07c2c4a5e929cff7`.

The repaired full fixture runner starts on `75831ddc7` with
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/replay-fixtures.sh`.
Fresh emission of the existing eight-program Kotlin boundary preserves
all 480 public theorems and the other four model modules. It has 24
callee read entries. Its package and isolated build/check runner are
in `helper-count/kotlin-boundary/` and `helper-count/verify-kotlin-boundary.sh`.
Replay that package after the first fixture group publishes its memos.

The repaired first group publishes its 171 package memos on
`75831ddc7`. `ecj/java/ownership/*` reports 296 accepted methods,
288 validated theorems, eight `call.overlap` cases and zero
failures in 2,205 seconds. The summary matches the baseline group.
The foreground driver exits 143 after receiving `TERM` through its
recorded process group at the boundary, before group 02 runs proofs.
`helper-count/full-fixtures/groups/01.log` is 557 bytes, SHA-256
`f6f1bc0368198bf11e0f3d323b5a1136f4df0cdcc707a13df2d0fc1083ee6595`.
The saved passes can be read by a fresh invocation after the isolated
Kotlin boundary replay.

### Repaired Kotlin theorem-bound face

`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/verify-kotlin-boundary.sh`
completes on `d758a03ec`. The eight-program document has 504 records,
480 public theorems, and 24 callee read entries. Its stock build
produces `Tv.olean`. The independent check reports 480 accepted,
480 validated and zero uncovered. Both phases exit zero, and the
cgroup records zero OOM kills. The table reports the separate process
and cgroup measurements so the lane's 16 GiB check is explicit.

| Phase | Wall s | CPU s | Max process RSS KiB | Sampled cgroup peak bytes |
|---|---:|---:|---:|---:|
| Build | 1,038.83 | 1,057.63 | 6,587,652 | 7,822,204,928 |
| Checker | 633.86 | 639.46 | 4,385,332 | 5,582,913,536 |

| Raw record under `helper-count/kotlin-boundary` | Bytes | SHA-256 |
|---|---:|---|
| `repair-build.log` | 512 | `eb85f9efb7f51b0e5ec8d88c9ad99cc3268190e9caac6e645ce47f9a508eabd1` |
| `repair-build.memory.tsv` | 28,641 | `486a6c783fecb2b584847ea4bc6ffaea4f6e2afb2fdd3ff86abc8c0c376b0065` |
| `repair-check.log` | 122,314 | `42d92331960983a41977934a6effbe6a0554ceabb9e1f387d7d4d28d6e430c9a` |
| `repair-check.memory.tsv` | 12,576 | `6c23bcc1b2d34b7327ecfd7a3221de613466841d03ea9930f18cd0846038d947` |

Resume the grouped fixture sweep under `helper-count/full-fixtures/`
using `helper-count/replay-fixtures.sh`. Its original group 01 log
is preserved under `full-fixtures/first-pass/`.

### Fixture resumption and impact replay

On `cb6295aab`, the resumed fixture sweep reads all 171 passing
group 01 memos, still with 296 accepted, 288 validated and eight
`call.overlap` cases. Its fresh library replay succeeds. Group 02,
`assembler/*`, publishes all 101 passing memos, with 426 accepted
methods and 426 validated theorems, zero uncovered and zero failures.
It takes 1,798 seconds. `helper-count/full-fixtures/groups/02.log`
is 309 bytes, SHA-256
`0dae0d55a28bee90dc70e642257e2c4b9d1bd0a0934295f83969f057ca5c7be5`.
Group 03, `document/*`, publishes all eight package memos in
424 seconds, with 30 accepted methods, 30 validated theorems, zero
uncovered and zero failures. `helper-count/full-fixtures/groups/03.log`
is 305 bytes, SHA-256
`39f3e06c502add43434885b494d1122c93f92e5135c97964de3c5a231760ff2c`.
Group 04, `ecj/java/pitfall/*`, publishes all 69 package memos in
2,342 seconds, with 574 accepted methods, 574 validated theorems,
zero uncovered and zero failures. `helper-count/full-fixtures/groups/04.log`
is 308 bytes, SHA-256
`afa9bc100bd5c9abb0f96e9783b02b865670f09db42945a0e3f9c6df2f1a4b28`.

`bash tests/fixtures/review/C2-T1k/run.sh .` and its `--deep .`
invocation both pass on this head, including refusal of the
altered acceptance verdict and validation of the honest 2029 case.

Both `bash tests/fixtures/review/M12-S7/run.sh .` and
`bash tests/fixtures/review/M12-S7/run.sh --deep .` exit 1 in
`tools/judge.py`. The indicated plants fail during directional
preparation and the set expects those failures at public theorem
lines. See lines 24–25 and 42 of `impact/M12-S7-shallow.log` and
lines 36–39 and 104 of `impact/M12-S7-deep.log`. The deep run
builds all 53 loop-edge fixture theorems (lines 107–109).

| Raw record under `helper-count/impact` | Bytes | SHA-256 |
|---|---:|---|
| `M12-S7-shallow.log` | 2,140 | `c168e0743f417ca567c936d18801fad8b11e3e7be5d26e7078911eeb8dc27e20` |
| `M12-S7-deep.log` | 6,724 | `162ef69b2263dbd0abee45d1df2535f8208526040d231e738bef5a1870d21615` |

`bash tests/fixtures/review/M12-T7a/run.sh .` passes. The `--deep .`
invocation exits 1 with 17 failures. Lines 13–18 and 31–40 of
`helper-count/impact/M12-T7a-deep.log` report preparation failures
in the modified class packages. The controls at lines 20 and 41
change `Ir.lean`; `C-leaf-with-word` fails at the instance check
and `C-incomplete-chain` fails at its ordered preparation. The
words audit passes all 12,593 entries from 2,185 golden packages,
and all 52 theorems of the emitted Round4e package build.
The log is 8,612 bytes, SHA-256
`8376bfdb62d1b6593315495e6ed380f8bc2ff80444205994f66776a7858aab75`.

Both modes of `M12-T7b` and `M12-T7d` pass.

The ten Kotlin generator packages that changed after the full row
are replayed with its stock timed worker under
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/replay-kotlin-generated.sh`.
The worker receives the original unit descriptor, manifest and IR
alongside the re-emitted Lean package. It uses a separate report and
memo directory keyed by the current library's compiled objects.
Its ordinary build, independent check, listing and audits run with
one worker. The original 30-unit row and its records stay intact.
Kotlin `c0000` passes with 301 accepted and validated, zero
uncovered, and both audits passing. Its concurrent wall and CPU
times are 2,051.420 and 1,791.34 seconds. The stock RSS poll missed
the Lean grandchildren and reported 251,028 KiB. The Lean peak is
unavailable for that sample. The log `generated-replay/f39c7ef8d668b0377d6f.log`
is 117,800 bytes, SHA-256
`c121d2a195d14aec6ed19be1ee7040844056084678661284809b9235193ff0cb`.

Both modes of `C1-S4` and `M2-T3b` pass. `M5-F3a` passes
its shallow invocation and all 22 of its pre-mutation plants.
The concurrent `M5-F3a --deep .` mutation launch raised the combined
cgroup peak of the three foreground runs to 24,175,353,856 bytes.
The impact runner received `TERM` through its saved process group
during the 21-entry mutation step, with eight entries reported.
The interrupted set needs its isolated invocation. The fixture sweep
and Kotlin replay continue on the unchanged library.

Both modes of `M5-F4`, `M6-F2`, `M6-F4` and `M6-F5` pass.
`M1-T6`, `M8-T7-r9` and `M12-T6a` pass shallow and reproduce
the `--deep .` checkout-path failures listed above.

`bash tests/fixtures/review/M12-T4/run.sh .` exits 1. Lines 4–16
of `helper-count/impact/M12-T4-shallow.log` show the golden judge
refusing the preparation lines, and lines 18–22 show the same
refusal in the planted goldens' control. The other checks pass.
The log is 3,760 bytes, SHA-256
`6f3ae57bdf7e7a14aef1b166e6b1b51e53c10e4a8bcb98ea5254855bd6b0e138`.
Its `--deep .` invocation reproduces the checkout-path failure.

`bash tests/fixtures/review/M12-T5c/run.sh .` and
`bash tests/fixtures/review/M12-T5c/run.sh --deep .` exit 1.
The set recognizes the final theorem diagnostics for the plants
and rejects additional forward and backward preparation failures.
The first such line is 20 in both `impact/M12-T5c-shallow.log` and
`impact/M12-T5c-deep.log`. `tools/judge.py` is the failing step
at lines 61 and 188 respectively. The deep pin checks pass.

| Raw record under `helper-count/impact` | Bytes | SHA-256 |
|---|---:|---|
| `M12-T5c-shallow.log` | 5,741 | `41bfdc94d06df1f99397b1eabf702cc36c6f6ab4d0e87d69aa760ea4f120b008` |
| `M12-T5c-deep.log` | 18,866 | `f08a3cd259efef3e50184ef60d444cc0f82477d55fc505a144f1b9f6bb01dd7e` |

The checkpoint's `make t0` passes in 53.9 wall seconds with
214.0 judged CPU seconds of 240. See `helper-count/fixture-impact-t0.log`.
Continue the fixture groups and the changed Kotlin replay, then finish
the remaining impact sets before the prover and the lane T gate.

### Extended fixture and Kotlin replay

Group 05, `ecj/java/spec/[A-Ma-m]*`, publishes its 112 passing
package memos, with 1,078 accepted methods, 1,075 validated theorems,
three uncovered methods and zero failures in 3,598 seconds. The
uncovered kind totals are in `helper-count/full-fixtures/groups/05.log`
(565 bytes, SHA-256
`965b370314a744d55e3fc9cfd4dfcf706663e95d537a36d2987c2672fb9376a6`).
The first five groups total 461 packages and 2,393 validated theorems.
Group 06, `ecj/java/spec/[!A-Ma-m]*`, publishes all 132 package
memos in 3,199 seconds with 821 accepted and validated, zero
uncovered and zero failures. `helper-count/full-fixtures/groups/06.log`
is 309 bytes, SHA-256
`c9c1641b0ecb01e3dc65f45ece1aa4f6845ac73820af029f9c9e44e7e612b1c8`.
The first six groups total 593 packages and 3,214 validated theorems.

Both modes of `M12-T5a`, `M12-T7h` and `C2-T2c` pass. The deep
`C2-T2c` run builds 28 witnesses, passes all 28 controls and checks
all 19 plants. See lines 5, 7 and 9–28 of `impact/C2-T2c-deep.log`
(2,712 bytes, SHA-256
`d1ad5dbf396bcde9026cf0d722bd87188e95de4ca5400f226a9da96a1947d495`).
The shallow invocations for `M3-T18`, `M12-T7c`, `M12-T7e`,
`M12-T9` and `M12-T7g` also pass.

`bash tests/fixtures/review/C2-T1s/run.sh .` exits 1. The honest
257-record package validates its theorem. Line 14 of
`helper-count/impact/C2-T1s-shallow.log` reports the `methods-entry`
plant failing before the check. The plant changes the order of
the entries and the ordered read preparation reports `tv.order.key.lt`
and `tv.order.slice.unprepared` at lines 9–10 of
`build/c2-t1s-review.1vU9J0/g257/methods-entry.build.log`.

| Raw record | Bytes | SHA-256 |
|---|---:|---|
| `helper-count/impact/C2-T1s-shallow.log` | 1,020 | `17f19495e066ea9559e00889af5a685eded69ebcdfb4fa9a76b6c1799c5050d1` |
| `c2-t1s-review.1vU9J0/g257/methods-entry.build.log` | 2,511 | `8f5e06aa3ea1f1a9c10f113c05e544dbad3067b59a7d92741bd8bfc51eb6ed3b` |

The four Kotlin units after `c0000` pass the independent checker and
both audits, with zero uncovered and zero failures. The additional
five-second sampler attributes Lean RSS by the generated replay's
process group starting at `c0002`. The same table includes the
combined cgroup reading for the concurrent workload.

| Unit | Validated | Wall s | CPU s | Lean RSS KiB |
|---|---:|---:|---:|---:|
| `c0001` | 296 | 1,760.008 | 1,675.48 | unavailable |
| `c0002` | 296 | 1,807.636 | 1,728.24 | 6,425,276 |
| `c0003` | 298 | 1,735.117 | 1,669.72 | 6,434,520 |
| `c0004` | 295 | 1,817.927 | 1,750.04 | 6,436,256 |

### Fixture and Kotlin replay in the remaining lane time

The primary fixture driver continues in selector order. After the
impact runner exits, the remaining lane slot runs
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/replay-spare-slot.sh`
with one worker and the same fixture memo directory. It passes the
Kotlin review and pitfall groups. The driver receives `TERM` through
its saved process group after group 18 publishes the memos. The
replacement `replay-tricky-kotlin-subgroups.sh` divides the 42
existing `Kt*` packages from group 21 into selectors of 16, 11 and
15 packages. Each invocation uses the stock worker and publishes
passing memos after its stable library digest check.
After subgroup 21b publishes its memos, the five `KtW*` packages
run together for the time remaining. The primary driver publishes
group 09, then stops at the boundary. The last fixture invocation
on that side uses two workers for `javac/java/ownership/OwnA*`,
the 13 `OwnA*` packages of group 10.

| Group | Selector | Packages | Accepted | Validated | Failures | Wall s |
|---|---|---:|---:|---:|---:|---:|
| 07 | `ecj/java/tricky/*` | 73 | 544 | 543 | 0 | 2,206 |
| 08 | `ecj/public/*` | 104 | 102 | 102 | 0 | 1,873 |
| 22 | `kotlinc/review/*` | 16 | 200 | 199 | 0 | 2,074 |
| 18 | `kotlinc/kotlin/pitfall/*` | 63 | 541 | 541 | 0 | 3,752 |
| 21a | `kotlinc/kotlin/tricky/Kt[B-Pb-p]*` | 16 | 208 | 208 | 0 | 1,389 |

| Raw record under `helper-count/full-fixtures` | Bytes | SHA-256 |
|---|---:|---|
| `groups/07.log` | 488 | `7cf38c77285683d3a9898ec404c0aade04ec9dfe0c8ed78f94ba80706b03ee3a` |
| `groups/08.log` | 309 | `bf9fb81492724bf9bfd71ceefe0d65f8f9f138671c9feb1dc326f969c20cc9b8` |
| `spare/22.log` | 474 | `ff1509a69885d56f23db9a35163e495d445ae0dd0fcf8704e08ebbc5a5176e8e` |
| `spare/18.log` | 308 | `d258830762533a5afed90120a4ce09dbbe1ad9dad090054c827323949468d354` |
| `spare/21a.log` | 308 | `87173b9a0ce9f4249b7f504a8a842d4ca80a00f573e317169564d9eb9321328c` |

| Additional Kotlin unit | Validated | Wall s | CPU s | Lean RSS KiB |
|---|---:|---:|---:|---:|
| `c0005` | 289 | 1,773.730 | 1,719.78 | 6,449,452 |
| `c0006` | 297 | 1,788.020 | 1,722.47 | 6,457,084 |
| `c0007` | 300 | 1,700.558 | 1,647.50 | 6,435,620 |

#### Additional completed selectors

| Group | Selector | Packages | Accepted | Validated | Wall s |
|---|---|---:|---:|---:|---:|
| 09 | `ecj/review/*` | 76 | 616 | 609 | 2,627 |
| 21b | `kotlinc/kotlin/tricky/Kt[Q-Tq-t]*` | 11 | 58 | 58 | 922 |
| 21w | `kotlinc/kotlin/tricky/KtW*` | 5 | 30 | 30 | 489 |
| 10a | `javac/java/ownership/OwnA*` | 13 | 22 | 17 | 378 |

| Raw record under `helper-count/full-fixtures` | Bytes | SHA-256 |
|---|---:|---|
| `groups/09.log` | 556 | `74c524dd6cdcc4a120d7e47d1a5cdf3c1e9590bc9f252366e770d6852a2ab7a6` |
| `spare/21b.log` | 306 | `f5fa5ec931645f7c21fcc48717a81d05a5e40148126d2919cbdde990752a6296` |
| `spare/21w.log` | 305 | `112c6ef18aeb8558748425302aabb0ec75c47708735fd0fdd471720449f15269` |
| `spare/10a.log` | 554 | `e1a708489d9d6f7549f44a55235a66b2c5d5fa1ea9d35ac1079b9d5a91f47536` |

Kotlin `c0008` passes with 298 validated and both audits passing. It takes 1,716.786 wall seconds and 1,652.70 CPU seconds. The sampled Lean RSS is 6,429,396 KiB.

| Raw record under `helper-count` | Bytes | SHA-256 |
|---|---:|---|
| `generated-replay.log` | 647 | `ac6e6c8600f2e118cdf707fadc7bdcffc3d57e92810037d10cc36489bac4440a` |
| `generated-replay/memory.tsv` | 156,635 | `17e05020e878e217e8ef121f8b4e386df06c6c47b6abcc9280d2a6e78117cf33` |

The published fixture memos cover 970 packages, 5,546 accepted methods,
5,521 validated theorems and 25 uncovered methods with zero failures.
The changed Kotlin replay covers 9 units and 2,670 validated theorems.
The live drivers received `TERM` through their saved process groups before the
eight-hour session limit. The completed fixture groups and generated units retain
their passing memos. See `helper-count/session-cutoff-t0.log` for the passing
`make t0` at this checkpoint (42.2 wall seconds, 167.2 judged CPU seconds of 240).

Resume the grouped fixture sweep with group 10, reusing the completed memos, and
finish the full unfiltered summary.
Resume `replay-kotlin-generated.sh` at Kotlin `c0009`.
Finish the standalone deep runs for `M5-F3a`, `M12-T7g` and `C2-T1s`.
The prover regenerates item 4 before the dependent deep runs for `M12-T7c`,
`M12-T7e`, `M12-T9` and the `M3-T18` patch judge. The lane T gate and
review follow.

### Final-source fixture references

On `06d18f4a9`, `git merge main` reports that the branch is up to date.
Both C2-T1zj and C2-T1zi are on main's first-parent history. A zero-context
diff of `main...HEAD` over `tests/fixtures/expected` covers 1,748 `Tv.lean`
files with 405,908 `achates_tv_*` preparation commands and 387,974 blank
lines added. The diff has zero deletions and zero other added lines.

The 2,185 checked-in `Tv.lean` modules specify 12,593 accepted methods,
12,542 theorems and 51 uncovered methods. The eight document fixtures add
30 accepted methods and 30 theorems, for an unfiltered target of 2,193
packages, 12,623 accepted methods, 12,572 theorems and 51 uncovered methods.
The 21 uncovered-kind totals match the C2-T1d record after C2-T1k. The
stock worker checks the emitted package, its statement listing, its axioms
and its manifest words before it supplies a passing memo.

| Raw record under `helper-count` | Bytes | SHA-256 |
|---|---:|---|
| `final-golden-audit.tsv` | 3,096 | `eed0ae824c9ea02f80ff83ae1a4940d9b4634c2eb1ccb024d9c67e1a6970aaec` |
| `fixture-reference-counts.tsv` | 351 | `2e2d7c13365339567ec750b820b3c7e38e22db7bf505b59c229c04d485a4de40` |

### Remaining impact runs on the settled library

`taskset -c 8-11 bash tests/fixtures/review/M12-T7g/run.sh --deep .`
exits 0 after 488 seconds. The copy of the independent checker passes
the stale, missing, output and concurrent cases. Lines 17–20 record
the four concurrent checks, and line 21 records `M12-T7g review: ok`.
`helper-count/impact/M12-T7g-deep-resumed.log` is 3,074 bytes, SHA-256
`506b369c20bae3cd0e6d94e00b877f36512a9e670bf95b0b0972f9b21ddb837e`.

`taskset -c 8-11 bash tests/fixtures/review/C2-T1s/run.sh --deep .`
exits 1 after 1,971 seconds. The honest 257- and 600-record packages
each validate one theorem, and both program prints match their IR
projections (lines 22–23 and 26–27). The checker refuses the skipped
method and constant roots at `ir.term` (lines 31 and 39). The remaining
16 plants fail before the checker runs (lines 24–25, 28–30, 32–38 and
40–43). For example, the reordered method entry fails at
`tv.order.key.lt`, the missing method part and flattened constant list
reference missing writer names, and the repeated method and class roots
fail with kernel application type mismatches. The corresponding
`*.build.log` files under `build/c2-t1s-review.atgmBz` show these first
errors at line 9. The reviewer owns the set's expected failure stage.
`helper-count/impact/C2-T1s-deep-resumed.log` is 4,858 bytes, SHA-256
`613a2cfe90c5707efa349a1c2c63a0162a2ff73e4f0406d32f52d359b92eb13a`.

### Last Kotlin unit on the shared helper schedule

Run `taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/replay-kotlin-generated-c0009.sh`.
The scratch driver selects `c0009` from `replay-kotlin-generated.sh`
and calls the stock timed worker with the original unit metadata. The
worker builds the proof module, independently validates all 293 accepted
methods, and passes the listing and both audits. It takes 1,809.746 wall
seconds and 1,649.45 CPU seconds. The five-second sampler peaks at
6,429,544 KiB of Lean RSS in the worker's process group and 15,153,942,528
bytes in the cgroup shared with the fixture and impact runs, with zero OOM
kills. The worker log records the build at line 3 and the verdict and audits
at lines 1180–1183.

This completes all ten re-emitted Kotlin units, with 2,963 accepted and
validated methods and zero uncovered methods. With the unchanged ECJ and
javac outputs (3,013 theorems each), the settled schedule has 30 passing
generated units, 8,989 independently validated theorems and zero failed
units.

| Raw record under `helper-count` | Bytes | SHA-256 |
|---|---:|---|
| `generated-replay-c0009.log` | 105 | `825e76f1dc47f24553e393ebfed1c342d2f766a33b48166edb4e8e5a7f83b3c0` |
| `generated-replay-c0009-memory.tsv` | 12,356 | `be5ed8a7a93afe22bbb90a896272f08495d78436b91452e45f7bb47266904fa5` |
| `generated-replay/55df9ef8ed5d770c3ecf.log` | 117,365 | `0a0b4a6bf4c597942cfe166fe9b45e9a423887b6073155d4d4a3e1274fe` |

### Continued fixture replay on lane L

The fixture replay starts with group 10 using
`taskset -c 8-11 bash build/C2-T1n/nullable-direction/helper-count/replay-fixtures-remaining.sh`.
The scratch driver invokes the stock `tv-build.sh` for each selector with
one worker and keeps the existing package and memo directories. The
Kotlin fixture driver runs groups 17, 19, 20 and 21. Additional stock
single-worker invocations run groups 12–13 and 14–16 while the first
driver works through groups 10–11.

Group 10, `javac/java/ownership/*`, passes all 171 packages in 6,032
seconds with 296 accepted, 288 validated and zero failures. It reads 13
earlier memos and publishes 158 new ones. The passing memo total is
1,128 distinct packages, 5,820 accepted, 5,792 validated and 28 uncovered.
`helper-count/full-fixtures/groups/10.log` is 558 bytes, SHA-256
`a54c7e2cf21565f6dd47e05ca09a10c35e75b474d979d17b10b5179b0361c0e2`.

Groups 14 and 17 publish their passing memos in 4,412 and 6,827 seconds.
Group 14 (`javac/java/tricky/*`) passes 73 packages, with 544 accepted
and 543 validated. Group 17 (`kotlinc/kotlin/ownership/*`) passes 174
packages, with 325 accepted and 317 validated. The distinct totals are
1,375 passing packages, 6,689 accepted, 6,652 validated and 37 uncovered.

| Raw record under `helper-count/full-fixtures` | Bytes | SHA-256 |
|---|---:|---|
| `java-tricky-public-review/14.log` | 488 | `7cf38c77285683d3a9898ec404c0aade04ec9dfe0c8ed78f94ba80706b03ee3a` |
| `spare/17.log` | 557 | `e2153261d48676622fbbc15b00e8dd350bfcb83f02c0cf79a5194f13182f0766` |

The original driver retires after group 11 publishes its memos. Its lane
then runs the remaining Kotlin groups 20 and 21. The Kotlin fixture
driver running group 19 retires once that group publishes its memos.
Group 21 restarts with two workers after group 19 frees its lane slot.
The first group 21 invocation had emitted zero package verdicts when
it received `TERM` through its saved process group.

| Group | Selector | Packages | Accepted | Validated | Failures | Wall s |
|---|---|---:|---:|---:|---:|---:|
| 12 | `javac/java/spec/[A-Ma-m]*` | 112 | 1,078 | 1,075 | 0 | 7,158 |
| 11 | `javac/java/pitfall/*` | 70 | 575 | 575 | 0 | 3,911 |
| 15 | `javac/public/*` | 104 | 102 | 102 | 0 | 3,426 |
| 20 | `kotlinc/kotlin/spec/[!A-Ma-m]*` | 88 | 525 | 525 | 0 | 4,556 |
| 19 | `kotlinc/kotlin/spec/[A-Ma-m]*` | 115 | 1,180 | 1,177 | 0 | 7,552 |
| 13 | `javac/java/spec/[!A-Ma-m]*` | 132 | 821 | 821 | 0 | 6,250 |
| 16 | `javac/review/*` | 119 | 926 | 919 | 0 | 6,729 |
| 21 | `kotlinc/kotlin/tricky/*` | 110 | 1,023 | 1,022 | 0 | 2,504 |

| Raw record under `helper-count/full-fixtures` | Bytes | SHA-256 |
|---|---:|---|
| `java-spec/12.log` | 565 | `965b370314a744d55e3fc9cfd4dfcf706663e95d537a36d2987c2672fb9376a6` |
| `groups/11.log` | 308 | `009815f6bf44964f5cb2c0f8af9f5beb833302449df6ff456371f1992c2c9761` |
| `java-tricky-public-review/15.log` | 309 | `bf9fb81492724bf9bfd71ceefe0d65f8f9f138671c9feb1dc326f969c20cc9b8` |
| `kotlin-spec-tail/20.log` | 308 | `d7915fb4ab335f6c078999d30f6fbbff7d2a26e24567a895cc9e650dfc2012a5` |
| `spare/19.log` | 565 | `3df57c043e77b71a058ef58a85be6a0130ba063f311bf781ff59b72ad5e702df` |
| `java-spec/13.log` | 309 | `c9c1641b0ecb01e3dc65f45ece1aa4f6845ac73820af029f9c9e44e7e612b1c8` |
| `java-tricky-public-review/16.log` | 557 | `8fc53b24d1f706d0ecff1eb41fe392496b5ea9005368d9ccfd8cc5e18a71a0d8` |
| `kotlin-spec-tail/21.log` | 492 | `e56c59b597d077c8f385fc8c4be6d107187b3ccc3dc875ce3ccd78b2c3f16714` |

The completed groups cover all 2,193 distinct packages with 12,623
accepted methods, 12,572 validated theorems and 51 uncovered methods.
Group 21 reuses 32 earlier memos. The branch then runs `bash
scripts/tv-build.sh` unfiltered with `JOBS=3`, the same `TV_OUT`, and
`TV_REPORTS` pointing to `full-fixture-final-reports` under
`helper-count/full-fixtures`.

The unfiltered stock run exits 0 after 194 seconds. It replays 20,716
declarations over 285 library modules and reads all 2,193 passing memos.
Its totals match the group reports, and all 21 uncovered-kind counts
match C2-T1d with C2-T1k's four repaired packages. The failure table is
empty. `helper-count/full-fixtures/full-fixture-final.log` is 612 bytes,
SHA-256 `5105f61152f9a585f82736db857fca05be32488d1f5757b5666b0160ba4742c6`.

### Isolated M5-F3a and prover handoff

`taskset -c 8-11 bash tests/fixtures/review/M5-F3a/run.sh --deep .`
exits 0 after 1,108 seconds. The 22 pre-mutation variants pass and all
21 patches apply, compile and change their intended output. The dump
judge reports zero failures. The two differential catches and all 22
wrong patch versions pass their checks. See lines 47, 51–71, 103,
128–129 and 153–154 of `helper-count/impact/M5-F3a-deep-isolated.log`
(22,206 bytes, SHA-256
`8a63b984aa37b291a1a9bab80ba9ad38ccfbe19907ebc3c8435e3119d8a871fc`).

`taskset -c 8-11 make t0` exits 0 in 21.1 wall seconds, with 17.7
judged CPU seconds of 240. `helper-count/final-t0.log` is 2,578 bytes,
SHA-256 `65677de8e7f2075325168842eca2138f2b16e0e87574906a328a56fd08ca5ebe`.

Item 4 is next. The prover regenerates `lean/ProofRegression/Models/**`
on this branch and runs `make proofs`. The regenerated products are
inputs to the M12-T7c, M12-T7e and M12-T9 deep checks and the M3-T18
full patch judge. The lane T gate and review follow. The impact findings
in `STATUS.md` give the reviewer the commands and failing lines.

## Lane T patch judge and gate

The clean branch at `67c9fdc53` merged `main` through `bdf7e715b`
as `ac8e729a2`. The incoming changes were in planning, status and
measurement records. The acceptance inputs and commands kept the same
bytes. These runs use cores 0, 2, 4 and 6, with a 16 GiB cgroup limit.

### Full patch check after the prover's regeneration

`bin/achates mutate --targets all --check-patches --with-waiting`
exited 1 in 3,487.847 wall seconds and 8,907.096 CPU seconds.
It reported 110 Java patches that apply, compile and change fixture
output, five pinned `not applicable` entries, one pinned dump stop
and 19 Lean patches that apply and build. Zero patches were stale.

Run the same command with `--only lift-cf2-name-only --keep --scratch
<scratch>` to retain the dump-stop witness. This command exits 1.
Link `<scratch>/m/lift-cf2-name-only` as
`<jp>/lift-cf2-name-only`. The following M3-T18 judge command reads
the full check's stdout, stderr and exit against the reviewed pins.

```bash
review_set=tests/fixtures/review/M3-T18
record=build/C2-T1n-gate
python3 "$review_set/tools/checkpatches.py" "$record/check-patches.log" \
  "$record/check-patches.err" 1 . "$review_set" "$jp"
```

The judge exits 0. Its kept rerun verifies that
`kotlin.ContextParametersKt__ContextKt` has six methods of the name
`context` with distinct descriptors and that the mutant stops on
the index's pinned CF2 refusal.

```text
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)
```

`bash tests/fixtures/review/M3-T18/run.sh .` exits 0 with 116 patches
parsed, all 44 judge plants caught and zero failures.

| Raw record under `build/C2-T1n-gate` | Bytes | SHA-256 |
|---|---:|---|
| `check-patches.log` | 11,696 | `4ad9a3684fb7d8db5f2b26810e7bc4ad773ba97cb88a61211b08b490da4c292e` |
| `check-patches.err` | 83 | `66e2ffa5279551211332f052603b1c82d40ec97e8050483d112bcb75e4c3bfe9` |
| `check-patches-judge.log` | 425 | `92d323689f6d1ed373cad1916577d8be8c2c0b383e67edf4569cf91552290899` |

### Gate run 1 and the census repair

`setsid -w make gate </dev/null >build/gate-1.log 2>&1` exited 2
on `ac8e729a2`. The tier was within budget and stopped after a
test failure. The review runner was
`bash tests/fixtures/review/M8-T5n/run.sh .`, which exited 1.
Lines 3712–3756 of the log show the failure, including the reported
missing modules and the passing leaf, collision and configuration
controls.

```text
M8-T5n review: FAIL Census.lean:
Census.lean:37:0: error: 43 of 1047 modules a suite file may import are outside the import closure of AchatesProof.ScanTest, so the library's census does not measure them
M8-T5n review: FAILED
```

The gate log is 337,098 bytes, SHA-256
`146a838ff42d929f6ec82b317b890660933a700d02ed3b5208c491823ca788b1`.
Its table starts at line 3870.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.4      1.2
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.0      0.2
achates fixtures lint                        ok                  0.3   1796.4      0.5
achates fixtures build                       ok                  1.6   1796.0      2.3
achates fixtures list                        ok                  0.5   1794.3      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1793.8      0.8
semantics sentence citations                 ok                  0.1   1792.9      0.1
deep verdict judge self-test                 ok                  1.0   1792.7      1.2
make check-promise                           ok                  0.0   1791.7      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 58.8   1792.7     57.1
review fixtures: M8-T5n                      FAILED (1)         83.7   1571.3     41.4
gradle build                                 cancelled             -        -        -
proofs                                       cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  0.9   1793.8      0.9
licenses of the public fixtures (achates licenses check) ok                  3.5   1793.8      2.3
gradle daemons                               accounting            -        -    780.8
the gate's own shell                         accounting            -        -    332.9
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    228.6  took   1.5  cpu   0.9  factor 1.08
  at    250.2  took   1.6  cpu   0.9  factor 1.11
  at    271.9  took   1.7  cpu   0.9  factor 1.12
  at    293.7  took   1.6  cpu   0.9  factor 1.10
total FAILED wall=321.4 budget=600 limit=1800.0 C=1223.2 f=1.00 judged=1223.2 Q=4/1 S=2400.0
```

`Census.lean` reads the actual module headers to test the closure
and checks every module the suite's scan admits. All 43 omitted
modules are C2-T1n's own TV unit tests. `ScanTest` already imports
`AchatesProof.Tv.Tests`. Adding the missing imports to that test
module brings all 43 into the measured environment. The repair is
in C2-T1n's `lean/AchatesProof/Tv/**` paths.

The focused `bash tests/fixtures/review/M8-T5n/run.sh .` exits 0
after 696.247 wall seconds and 745.732 CPU seconds. Leaf, Census,
collide and BuildConfig all report `ok`. The 132-byte
`build/C2-T1n-gate/M8-T5n-repair.log` has SHA-256
`c3dcc81474af8804b26e4c4d793b05050e6776e05ebe02ef1ae0e1ac456ff26e`.

### Gate run 2

`setsid -w make gate </dev/null >build/gate-2.log 2>&1` exits 2
on `ac8e729a2` with the `Tv.Tests` import repair. M8-T5n passes
in the gate in 85.8 wall seconds. The proof suite, generated-code
build, Gradle build and quick differential run also pass.
The wall limit ends four steps. See the complete table in
`docs/reviews/C2-T1n.md`. The log is 379,179 bytes, SHA-256
`4d4f5451916a78d58a5536506dba9241c5b389df91d5793f141fb3af609a14e1`.
Line 3712 starts the table, lines 4190–4408 give its rows, and
line 4485 gives the verdict and host load. Lines 3713–4189 contain
the stopped steps' process diagnostics. The per-sample queue and
host load records are `build/C2-T1n-gate/gate-2-pool.tsv` and
`gate-2-load.tsv`.

## Round 1 handle repair

IR spec §2.2 permits a colon in a binary class name but requires a
nonempty class before the method id's `#` separator. A callee-read scope
now prefixes its first member with `#callee:`. This reserves an owner
spelling outside the method-id space while retaining the original member id
and node index. `ProductionActivation.install` keys its table by the
decoded Lean string. The read-source commands use that same table, so the
audit includes both `active` and `read` handles.

The first colon separates those two kinds, and the last colon separates the
owner from its decimal node index. Method activations use method ids and run
once per eligible method. Callee scopes use the first member of each
disjoint component or a single distinct reached external id. The
`ancestry:` family uses a class name from a disjoint cycle and the two
`class-type:` owners use fixed Boolean spellings. Those two families have
different prefixes and contain no `#`. Read-source owners are method ids.
The writer's record and metadata parts use fixed role prefixes with numeric
indices in the reserved `#` namespace. The one collision class in this
audit was the ordinary method activation against the callee-read scope.

`TvEmitterTest.calleeReadScopeAndPrefixedMethodHaveDistinctHandles` recreates
the review document in memory: `rv.M#t(I)I`, its marker helper, the helper's
caller, and `callee:rv.M#t(I)I`. It requires three covered theorems, both
handles, and uniqueness among the installed active handles.

Regenerating the five packages with `bin/achates lean --manifest=<golden-manifest> --out=<scratch> <golden-ir>`
matched each `Tv.lean` byte for byte after the substitution and matched
each sibling Lean golden byte for byte. Under
`tests/fixtures/expected/lean/kotlinc/` the changed lines were
`kotlin/spec/KtDataClass/Tv.lean` (48), `kotlin/spec/TvKtDefault/Tv.lean` (16),
`kotlin/tricky/KtDataCopy/Tv.lean` (36),
`kotlin/tricky/KtDefaultArgs/Tv.lean` (40), and
`review/M4/KRejects/Tv.lean` (12).

The focused command
`./gradlew -q -Pachates.t0=true :frontend:emit:test --tests 'achates.emit.TvEmitterTest' :frontend:cli:installDist`
exited 0 with all 35 fast `TvEmitterTest` cases passing.
The first `make t0` exited 2 at the 180 s wall limit in the cold Gradle
step without a test failure. Its Gradle command
`bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test`
exited 0 in 191 s. The warmed `make t0` exited 0 (`total ok wall=62.3`).
Its golden check reported `15642 equal, 0 package(s) missing (listed), 0 failure(s)`.

### Round 1 checks on `6f9fc90e9`

| Command | Exit | Wall (s) | Summary |
|---|---:|---:|---|
| `bash tests/fixtures/review/C2-T1n/run.sh --deep .` | 0 | 768 | `C2-T1n review: ok` |
| `bash scripts/proof-models.sh --check` | 0 | 5 | `proof-models: ok (9 model(s) match the emitter)` |
| `bash tests/fixtures/review/C1-S4/run.sh .` | 0 | 5 | `C1-S4 review fixtures: all ok` |
| `bash tests/fixtures/review/C1-S4/run.sh --deep .` | 0 | 17 | `C1-S4 review fixtures: all ok` |
| `bash tests/fixtures/review/C2-T1k/run.sh .` | 0 | 17 | `C2-T1k review: ok` |
| `bash tests/fixtures/review/C2-T1k/run.sh --deep .` | 0 | 129 | `C2-T1k review: ok` |
| `bash tests/fixtures/review/C2-T1n/run.sh .` | 0 | 8 | `C2-T1n review: ok` |
| `bash tests/fixtures/review/C2-T1s/run.sh .` | 0 | 33 | `C2-T1s review: ok` |
| `bash tests/fixtures/review/C2-T1s/run.sh --deep .` | 0 | 1505 | `C2-T1s review: ok` |
| `bash tests/fixtures/review/C2-T2c/run.sh .` | 0 | 0 | `C2-T2c review set: all ok` |
| `bash tests/fixtures/review/C2-T2c/run.sh --deep .` | 0 | 2819 | `C2-T2c review set: all ok` |
| `bash tests/fixtures/review/M12-S7/run.sh .` | 0 | 15 | `M12-S7: 0 failure(s)` |
| `bash tests/fixtures/review/M12-S7/run.sh --deep .` | 0 | 363 | `M12-S7: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T4/run.sh .` | 0 | 25 | `M12-T4 review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5a/run.sh .` | 0 | 14 | `M12-T5a: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5a/run.sh --deep .` | 0 | 127 | `M12-T5a: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5b/run.sh .` | 0 | 11 | `M12-T5b: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5b/run.sh --deep .` | 0 | 241 | `M12-T5b: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5c/run.sh .` | 0 | 24 | `M12-T5c: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5c/run.sh --deep .` | 0 | 171 | `M12-T5c: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5d/run.sh .` | 0 | 24 | `M12-T5d: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T5d/run.sh --deep .` | 0 | 2008 | `M12-T5d: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T6a/run.sh .` | 0 | 27 | `M12-T6a review: ok (8 plants)` |
| `bash tests/fixtures/review/M12-T7a/run.sh .` | 0 | 11 | `M12-T7a review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T7a/run.sh --deep .` | 0 | 590 | `M12-T7a review: 0 failure(s)` |
| `bash tests/fixtures/review/M12-T7b/run.sh .` | 0 | 6 | `M12-T7b review: ok` |
| `bash tests/fixtures/review/M12-T7b/run.sh --deep .` | 0 | 240 | `M12-T7b review: ok` |
| `bash tests/fixtures/review/M12-T7c/run.sh .` | 0 | 29 | `M12-T7c review: ok` |
| `bash tests/fixtures/review/M12-T7c/run.sh --deep .` | 0 | 2240 | `M12-T7c review: ok` |
| `bash tests/fixtures/review/M12-T7d/run.sh .` | 0 | 16 | `M12-T7d review: ok` |
| `bash tests/fixtures/review/M12-T7d/run.sh --deep .` | 0 | 201 | `M12-T7d review: ok` |
| `bash tests/fixtures/review/M12-T7e/run.sh .` | 0 | 14 | `M12-T7e review: ok` |
| `bash tests/fixtures/review/M12-T7e/run.sh --deep .` | 0 | 1686 | `M12-T7e review: ok` |
| `bash tests/fixtures/review/M12-T7g/run.sh .` | 0 | 21 | `M12-T7g review: ok` |
| `bash tests/fixtures/review/M12-T7g/run.sh --deep .` | 0 | 306 | `M12-T7g review: ok` |
| `bash tests/fixtures/review/M12-T7h/run.sh .` | 0 | 8 | `M12-T7h review: all checks passed` |
| `bash tests/fixtures/review/M12-T7h/run.sh --deep .` | 0 | 70 | `M12-T7h review: all checks passed` |
| `bash tests/fixtures/review/M12-T9/run.sh .` | 0 | 44 | `M12-T9 review: all checks passed` |
| `bash tests/fixtures/review/M12-T9/run.sh --deep .` | 0 | 1628 | `M12-T9 review: all checks passed` |
| `bash tests/fixtures/review/M1-T6/run.sh .` | 0 | 16 | `M1-T6 review fixtures: all ok` |
| `bash tests/fixtures/review/M2-T3b/run.sh .` | 0 | 14 | `M2-T3b review fixtures: all ok` |
| `bash tests/fixtures/review/M2-T3b/run.sh --deep .` | 0 | 176 | `M2-T3b review fixtures: all ok` |
| `bash tests/fixtures/review/M3-T18/run.sh .` | 0 | 0 | `M3-T18 review set: all ok` |
| `bash tests/fixtures/review/M3-T18/run.sh --deep .` | 0 | 6510 | `M3-T18 review set: all ok` |
| `bash tests/fixtures/review/M5-F3a/run.sh .` | 0 | 9 | `M5-F3a review set: all ok` |
| `bash tests/fixtures/review/M5-F3a/run.sh --deep .` | 0 | 1033 | `M5-F3a review set: all ok` |
| `bash tests/fixtures/review/M5-F4/run.sh .` | 0 | 5 | `M5-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M5-F4/run.sh --deep .` | 0 | 82 | `M5-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F2/run.sh .` | 0 | 11 | `M6-F2 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F2/run.sh --deep .` | 0 | 15 | `M6-F2 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F4/run.sh .` | 0 | 12 | `M6-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F4/run.sh --deep .` | 0 | 24 | `M6-F4 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F5/run.sh .` | 0 | 14 | `M6-F5 review fixtures: all ok` |
| `bash tests/fixtures/review/M6-F5/run.sh --deep .` | 0 | 40 | `M6-F5 review fixtures: all ok` |
| `bash tests/fixtures/review/M8-T7-r9/run.sh .` | 0 | 36 | `PASS: both names preserve the missing-witness refusal` |

- `PASS: handles: 5 handles, each installed once`
- `PASS: F1 the class callee:rv.M: 3 accepted, 3 validated, 0 uncovered`

Full logs are under `build/C2-T1n-round1/`.

## Round 2 lane T patch check and gate

The worktree at `cd9d12e15` was clean and already included `main`. The
run used cores 0, 2, 4 and 6 with a 16 GiB cgroup limit.

`bin/achates mutate --targets all --check-patches --with-waiting`
exited 1 in 3,476.591 wall seconds and 8,872.656 process CPU seconds
(Bash `time`, user plus system). All 135 outcomes match the preceding
run after removing their elapsed seconds. Of 116 Java patches, 110
changed fixture output and six match pinned exceptions. All 19 Lean
patches applied and built. Zero patches were newly stale.

The retained-witness rerun exited 1. The judge exited 0 with the
following commands, using an empty temporary directory outside the checkout
as `witness`.

```bash
bin/achates mutate --targets all --check-patches --with-waiting \
  --only lift-cf2-name-only --keep --scratch "$witness/scratch"
mkdir "$witness/jp"
ln -s "$witness/scratch/m/lift-cf2-name-only" "$witness/jp/lift-cf2-name-only"
python3 tests/fixtures/review/M3-T18/tools/checkpatches.py \
  build/C2-T1n-round2/check-patches.log build/C2-T1n-round2/check-patches.err \
  1 . tests/fixtures/review/M3-T18 "$witness/jp"
```

```text
ok   lift-cf2-name-only: the pinned dump stop; the mutant's dump run again stops at the index on kotlin.ContextParametersKt__ContextKt, whose 6 methods named context differ by descriptor (CF2 read on the name alone)
checkpatches: 116 of 116 entries printed, 6 fail the check (5 not applicable, 1 other); 19 of 19 lean-patch entries printed, 0 not `applies, builds`; exit 1, 1 snapshot line(s) on standard error; 0 failure(s)
```

| Raw record under `build/C2-T1n-round2` | Bytes | SHA-256 |
|---|---:|---|
| `check-patches.log` | 11,696 | `79c45d9cda998723f464aa7d3d5cb805b90492a8054cf224444a444b2f561c44` |
| `check-patches.err` | 83 | `89fc440f3d93c5672486ebc9cd5f3b594c94941d374099fd127eba02d8e5b637` |
| `patch-witness.log` | 104 | `008bfeffc0a774c4ff03d4bda86ab98f4e139de5caff76ff8aa8a450a2b2229b` |
| `check-patches-judge.log` | 425 | `92d323689f6d1ed373cad1916577d8be8c2c0b383e67edf4569cf91552290899` |

### Gate run 3

`setsid -w make gate </dev/null >build/gate-3.log 2>&1` exited 2 after 1,502.9 wall seconds.
All checks finished, with 198 executed passes and 29 memoized passes.
The judged CPU time was 5,328.5 seconds at factor 1.00, above the
2,400.0-second share. No set exceeded its cap and no step reached
the 1,800-second wall limit. The run counts under CLAUDE.md's
budget rule.

The full log is 5,231,939 bytes with SHA-256
`f0d13e0a7ec79e9150fd54f2a248745c8d8c6d63cc36fd846ca6c4aba900a9e2`. The table is on
lines 50,087 through 50,367.
The table is in `docs/reviews/C2-T1n.md` under the builder's
response to round 1. The sampled host load is in
`build/C2-T1n-round2/gate-load.tsv`.
