# M6-T4e: omit the unused post-call path reads

Builder-trusted, 2026-10-23, lane T. Initial head `ace0aeec8` is the
committed reviewer record required by the brief. Its F2 section 4 and
“Sets after the dry run” F1 (c) identify the two redundant reads. The
operator explicitly chooses omission, following the person's standing
answer in `person-standing-answers.md` (`8f20f80f`). Round 1's approval at
`1942372ed`, the dry run and both subsequent reviewer steps are retained.

## Reference and source reading

The [Lean reference on sequential computations](https://lean-lang.org/doc/reference/latest/Functors___-Monads-and--do--Notation/Syntax/)
describes `let x ← e` as sequencing the monadic computation, binding its
result. An unused binder does not itself justify dropping that computation.
The local `JResult.instMonad` in `lean/AchatesExec/Java/Result.lean`
propagates throw and div. `JField.loadField` and `storeField` in
`lean/AchatesExec/Java/Field.lean` test for null; on a present object a read
returns its projection and a write returns the updated object. This repair
relies on the checked ownership path and its stable intermediate references,
not on treating every unused monadic computation as harmless. The reviewer
explicitly established that the two reported reads are redundant on A.

Inspected `Translator.call`, `writeBack`, `descent`, `ascendReference`,
`ObjectTypes.nodeOnPath`, `PathCode` and `convert`, and naming's M4 write-back
and Closed class trees. Call results are still converted from the callee
parameter to the caller local before write-back. Sum-path reconstruction
still evaluates the captured indexes in path order, uses the current root
after earlier write-backs, preserves the maybe-null guard, and keeps its
internal getters, incompatible-arm behavior and exact variant conversions.

For a concrete path only its last parent is read after the call. The final
reference's declared type is obtained from the checked field/array types,
without loading its old value. A differing local view is still converted
back to that declared type. Parent reconstruction and the projected store
value's parentheses retain their earlier spelling; only the redundant reads
and their consumed temporary numbers disappear.

## Text and unit tests

`docs/naming.md`, Closed class trees / Paths through boundary nodes, removes
the reread and gives the resulting helper numbers, including an empty node
path (`view4`, `view5`) and a node-typed field (reconstruction begins at
`view7`). It specifies F2 (b)'s projected value without an extra argument
pair for the node-free store, with literal viaField, viaVariantField and
viaDeep examples. Source-line comments now cover the call and reconstruction.

`CallWriteBackTextTest` builds checked handwritten IR and pins the literal
call-to-return lines of those three concrete paths, plus the empty node
path and the nonempty node-typed-field path. It checks acceptance before
emission. The node-field test retains the getter inside reconstruction,
while the deep concrete path retains only its last-parent read. No fixture,
golden, reviewer reader or promise file is edited. The reviewer will add F2's
independent documents to check 7 as their committed stop record describes.

## Validation

The four requested focused tests pass (the node path, viaField, viaVariantField and viaDeep). The first full emit acceptance
passed 136 tests, exit 0, W43.883 s; adding the node-field test requires the
final acceptance recorded below. Raw local logs and timings are in
`build/m6-t4e-f2/`. The attempted `/usr/bin/time` wrapper was unavailable and
launched no Gradle command; subsequent timings use Python's monotonic clock.

Lane preflight: nproc 4, cpuset `0,2,4,6`. Main is still `25251b89c`, already
merged at `2423938bf`; no new merge or rule-5 cleanup is needed. No other
timed command is run beside this session's sequential foreground commands.
The once-only lane-T gate follows the code commit. Any red ends the session
with its owner recorded; no reviewer set or golden is repaired by this role.

Final acceptance `./gradlew -q :frontend:emit:test` **PASS**, exit 0,
W82.338 s: **137 tests, 0 failures/errors/skips**, including all five new
cases. The intervening run failed only the new test document's unsorted
class list (HH followed HS); the list was corrected to the IR's ascending
order, with no rule or comparison relaxed. Logs: `emit-final2.log/json`.

Required item-11 foreground root command before the code commit **PASS**,
exit 0, W165.406 s, no MutationNativeTraceTest stop. Final acceptance and
root outputs/timings are archived in the adjacent
`m6-t4e-writeback-repair/` directory. The normal hook still decides the
commit; no test, hook, cap or limit is bypassed.

Standalone `make t0` **PASS**, exit 0, wrapper W49.876 s. Its complete
output and result are archived beside the acceptance. The ordinary commit
hook runs T0 independently.

## Code commit and once-only gate: stopped for the reviewer

Repair committed at **`1df073a30ebbe76f0f27d289299d6f6ba8f27a7b`**.
The ordinary hook's T0 passed: W18.0/180 s, C29.2/f1.01,
judged28.7/240 CPU s, Q4/1; no native-trace stop. The tree was clean at the
gate's preflight. Main remained `25251b89c`, an ancestor of HEAD, so no new
merge or separate rule-5 cleanup was required.

Exactly one foreground `make gate`, 2026-10-23 14:21:49Z–14:28:55Z:
**RED, exit 2**, W425.3/1800 s (budget 600), C1295.1/f1.00 =
judged1295.1/2400 CPU s, Q4/1. Wrapper W426.085 s. This is a real check
failure, not a budget-only failure. No cap or wall-limit failure, no rerun.
Preflight: nproc 4, cpuset `0,2,4,6`, Q4/1, 7 GiB, no other timed work.
Load at start/end: 1.66 / 7.89 (raw samples are retained). The run finished before the first 600-second
sample. The gate itself cancelled three pending sets after the failure.

The failed row, copied from its table:

```text
review fixtures: M3-T4a                      FAILED (1)         28.2   1413.6     25.8
```

**Owner: reviewer, review/M3-T4a check 7**, as the brief requires. Exact
failing lines in the complete log:

- Line 2913, (h): documents/m6n / Reemit4 differs on Example1o, Example2,
  Paths and PathsK (2 same, 4 differ; Reemit3 still 6 same).
- Line 2926, (i): its old fourteen-example reading now sees 26 example
  lines, product writes 15 / Reemit4 writes 12 in its existing documents.
  The added F2 and node-field examples need the reviewer's new documents;
  the five module cases check their literal lines on the repaired product.
- Line 2935, power (j): `-Dalt=f1NoReread` now equals the product on Paths
  (same 1, differ 0); omission is now the chosen text, not an alternate bug.
- Line 2959: its pin still requires the sentence prescribing a full reread
  after the call, now intentionally removed from naming.

No reviewer reader, pin, document or fixture was edited or rerun. The
reviewer's committed F2 record already assigns Reemit4 and documents/m6n
to the following reviewer step. This session stops here, leaving the task
under Tasks in progress; **no Done line and no round-2 request**. Round 1's
approval and every intervening step in `docs/reviews/M6-T4e.md` stay intact.

Passed completed rows include the Gradle build, generated-code build,
conformance, determinism (2,038 IR / 2,038 manifests / 11,590 package files
identical in two runs), and quick differential (18,935/18,935 methods,
3,827,779 rows, all memoized, zero mismatches). C1-N1, M3-T6 and M5-T1-f1
were cancelled by the gate, not run again. The full gate's golden row and
later checks were not completed; standalone pre-commit T0 had passed its
affected-golden comparison. No committed fixture or golden was edited.

Full output: [gate.log.gz](m6-t4e-writeback-repair/gate.log.gz).
Exact table: [gate-table.txt](m6-t4e-writeback-repair/gate-table.txt).
Failure excerpt, JSON, load/preflight and hook output are in that directory.
The next authorized action is the reviewer's reader step; a green gate and
the round-2 request remain outstanding. The required root command and
ordinary hook still precede this stop-record commit.

Stop-record item-11 foreground root command **PASS**, exit 0, W0.598 s;
no MutationNativeTraceTest stop. The final record commit's normal T0 hook
still decides it. `run-entry.patch` is the exact gate-table/run entry for
triage to append to `docs/runs/M6.md` (the builder-trusted allowlist and
`docs/runs/README.md` reserve that file to triage); it is not applied here. The patch uses zero context (`git apply --unidiff-zero`) to keep the patch artifact free of trailing whitespace.
