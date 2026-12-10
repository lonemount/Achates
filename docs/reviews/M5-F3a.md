status: approved

# Review: M5-F3a — the mutant catalog's `ir`, `lift` and "M3-mutkinds" entries (the reviewer step)

**Branch** `M5-F3a` at `fd18409b` (test-writer step `82b0484b`, `ab84791a`; builder step `fd18409b`; main `134af487`). Under review: the
21 patches `mutation/patches/<id>.patch` of M5-F3a, each against its unchanged entry in `mutation/catalog.toml` (`bug`, `spec`,
`component`, `caught_by`). Spec: `plan/M5-tasks.md`, "M5-F3a and M5-F3b" (the reviewer step: "checks each patch against its entry");
decision "M3-mutkinds" items 1, 4 and 5; `docs/ir-spec.md` 2.6, 3.2, 3.3, section 6 (L3, L6, L13, L15, L16, the operation table), section 9
rule 6, sections 10 to 10b (V-CONST-1, V-SWITCH-1, V-NN-1, V-DIV-1); `docs/ownership.md` sections 3, 4 ("Join", "Uses", "What makes a
binding stale", "Covering"), 5 (the statements, the move, the copy, "After every `assign z`"), 5.1 (rules 1, 3, 4), 6 (`params-borrowed`,
`fresh-allocations`, `access-paths`, `merge-paths`, `null-elements`) and 8 (`writes`, `returns.updated`). Not under review: the runner
(`mutation/RunCatalog.java`, unchanged), the entries' texts (the test writer's), the mutation score (M5-T5's).

The builder's request, as it was, is kept below the verdict ("The request").

**The property.** Each patch plants its entry's bug, in its entry's component, and changes nothing else: the reader, writer or validator
rule the entry names and no other; the lifter's one place (L3 for `istore`/`lstore`/`iinc` but not `astore`, L6 for a three-byte `iinc` but
not `wide`, L16 for the four ordered `if_icmp` but not `eq`/`ne` or `ifXX`, `iushr`/`lushr` only); for the checker, the verdicts and
`writes` that move are those the bug reaches, each in the bug's direction, and the boundary each entry draws holds (the two `ALIAS_RETURN`
clauses never both off for one return, a join of a borrowed and a moved binding at one path rejected under both; `NULLABLE_FIELD` kept by
the `NULL_ELEMENTS` entries; the nullable flag kept by the merge entry; W kept by the stale entries; the call-site summary kept by the
last-parameter entry). And each entry is caught by its suites through what its bug does.

## What was checked

**Each patch by text** against the product source and its entry (`review/M5-F3a/tools/patches5.py` restates the reading line by line):

| Entry | The patch | Reading |
|---|---|---|
| `ir-reader-long-const-wraps-32` | `IrReader.expr`, `const`: a `J` value through `(int) Long.parseLong`, spelled signed; `I` as before | the bug; the reader validates the text first (`IrReader.read`), so V-CONST-1 sees the text, not the record (the entry's comment line says otherwise; both pass) |
| `ir-reader-switch-key-sign-dropped` | the keys loop: `replaceFirst("^-", "")` then `Integer.parseUnsignedInt` | the bug; `-2147483648` keeps its bits (N2) |
| `ir-reader-field-final-from-nullable` | `FieldRecord`: the third argument `bool(f, "nullable")`; the class kind line untouched | the bug |
| `ir-writer-switch-keys-text-order` | `IrWriter.stmt`, switch: the keys of a case `map(String::valueOf).sorted()`, the cases by that first string | the bug (UTF-16 order of the text) |
| `ir-validator-nn1-adjacent-only` | `guard`: the loop stops after `index - 1` when the rule is V-NN-1 | V-NN-1 only; V-DIV-1, V-IDX-1, V-NEW-1 share `guard` and keep their search |
| `ir-validator-div1-kill-by-read` | `guard`: for V-DIV-1 alone, `reads(s, touched)` joins `writes(s)` | V-DIV-1 only; `reads` is every local place under the statement |
| `lift-no-freshness-store` | `store` (only `ISTORE`, `LSTORE` call it; `ASTORE` is `storeReference`) and `increment` lose `materializeReading` | L3 for the three; `astore`'s L3, L13's depth stores, L15's flush and the `dup` bound kept |
| `lift-iinc-immediate-unsigned` | `increment`: `insn.incr & 0xff` when the next instruction is 3 bytes on (`Code.offset` counts real instructions only) | three-byte `iinc` only; `wide iinc` (6 bytes) as before |
| `lift-icmp-operands-swapped` | `branch`: `ordered = op >= IF_ICMPLT` (161–164) swaps the two popped entries | the four ordered forms; `eq`/`ne` and `ifXX` as before |
| `lift-iushr-as-ishr` | the two `case` lines of the operation table | the bug |
| `own-off-alias-return-params-borrowed` | a scratch `moved` flag in `Binding` (a 3-argument constructor kept, `makeStale` keeps it), set by `move` on a binding with a rewritten path, **or-ed** at joins; `ret` reports ALIAS_RETURN only `&& b.moved()` | ALIAS_RETURN off unless the binding may have been moved |
| `own-off-alias-return-fresh-moved` | the same flag, **and-ed** at joins, set by `move` when every path of the binding is rooted at the moved root (or was set); `ret` reports only `&& !b.moved()` | ALIAS_RETURN off only for a binding definitely moved; the two conditions are complements in `b.moved()`, and the two flags differ only at joins: a return is switched off by at most one of them |
| `own-off-null-elements-return` | `ret`: the two `rep("NULL_ELEMENTS")` go, and the return's use passes the code `""`, which `use` skips | a returned null, Null or maybe-null; the use's AMBIGUOUS_PATH kept |
| `own-off-null-elements-store` | `storeElem`: the two `rep("NULL_ELEMENTS")` of a row store go | `storeField`'s NULLABLE_FIELD untouched |
| `own-off-null-elements-maybe-null-use` | `use`: a binding nullable, of one path, not stale, under the code NULL_ELEMENTS, is that `Ref` | not the NULLABLE_FIELD use of a field store; two paths still AMBIGUOUS_PATH and NULL_ELEMENTS |
| `own-off-ambiguous-path-merge` | `use`: a non-stale binding of two or more paths keeps its first path (and its nullable flag) | stale bindings as before; a maybe-null merge keeps NULL_ELEMENTS |
| `own-off-ambiguous-path-slot-write-stale` | the call's `mapAll(... makeStale)`, `killCovered`'s body and `move`'s covered staleness go | W kept (`writes.add`, `write(q)`, `write(slot)`); the move's rebinding and its index staleness kept |
| `own-off-ambiguous-path-index-assign-stale` | `killAfterAssign` returns the state | event 1 only |
| `own-summary-writes-store-readonly` | the scalar `storeElem` and `storeField` branches: `read(...)` for `write(...)` | the move and the copy keep `write(q)` |
| `own-summary-writes-last-param-readonly` | `OwnChecker.entry`: `writes.remove(last)` when two or more; `Returns(kind, writes)` is the same list | the summaries (`Judgement`, call sites) untouched |
| `own-summary-writes-move-readonly` | `copy`: `write(slot)` and `killCovered` go; `move`: `write(q)` and the covered staleness go | the entry's "and the paths that the slot covers are not ended"; scalar stores and call writes kept |

**The probes** (`review/M5-F3a`, gate part, about 22 CPU s): `tools/Plant5.java` plants each patch in a scratch copy of the files it
touches, compiles them against the install's jars, and with the planted classes first runs on `tools/F3aProbes.java` (61 checker probes,
42 lifter and IR probes) the pipeline of `achates fixtures` (`GoldenIr.extract`'s order: lift, write, check the bytes, emit the lifted
document), the checker alone, the reader and the writer, and the validator. I wrote the expected change of every probe under every patch
from the entry and the text before reading the table off; all 169 rows of `expected/plant.tsv` agree (the control's 61 verdicts whole, and
108 changes). The boundaries:
- ALIAS_RETURN: `retParam`, `retRow`, `retField`, `retAlias`, `Box3.self`, `Box3.getW` and `rowAfterMove` (a row read from the moved
  array after the move: a row of a parameter) accepted by params-borrowed only; `moveRet`, `storeRet`, `copyMoved`, `nestedMove` (moved
  into a fresh root, then that root into a parameter), `rowBeforeMove` (a row read before the move, rebound by it) and `movedBoth` (two
  moves at one slot joined) accepted by fresh-moved only. **The builder's join** (the request): `mixedJoin` and `mixedJoinRev` (one arm
  binds `m[0]`, the other allocates and moves into `m[0]`; both arm orders) and `loopMove` (borrowed before a loop, moved in its body) stay
  `ALIAS_RETURN` under both. `getPt` (a value class) accepted by every variant but the field-final reader.
- NULL_ELEMENTS: `retNull`, `retNullLocal`, `retMaybeParam`, `retMaybeFresh` accepted by -return only; `storeNull`, `storeNullLocal` by
  -store only (`storeMaybe`, a maybe-null row, stays: it is the use's); -maybe-null-use accepts `storeMaybe`, `useMaybe`, `useMaybeTested`
  (the `t == null` test is a use, section 11 example 8), `argMaybe`, `retMaybeFresh`, and turns `retMaybeParam` into ALIAS_RETURN;
  `fieldMaybe` and `fieldNull` stay NULLABLE_FIELD, `argNull` stays NULL_ELEMENTS (rule 1), `mergeMaybe` stays both.
- AMBIGUOUS_PATH: -merge accepts `ifJoin` (writes `b`: the first path of the join) and leaves `mergeMaybe` NULL_ELEMENTS; -slot-write-stale
  accepts `staleMove`, `staleCall` (a callee replaces the row: rule 4's second sentence, which `tests/fixtures/CATALOG.md` says no fixture
  has) and `staleCopy` (a value class copied into the slot), with W kept; `otherSlot` (`m[1]` against `m[0]`) and `samePath` accepted by
  all; -index-assign-stale accepts `idxInc` and `idxCall` (an `assign` from a call).
- writes: -store-readonly empties `writes` of every scalar writer (`aliasBoth` then has no ALIAS_ARGS) and keeps `put`, `reset`, `setP`,
  `otherSlot`; -last-param-readonly drops the last of `bothW`, `threeW`, `Box3.both` and `callBoth` and leaves `aliasBoth` ALIAS_ARGS (the
  call-site summary keeps both written); -move-readonly empties `put`, `reset`, `setP`, `replaceRow` and their caller `callPut`, and
  accepts `staleMove`, `staleCall` (`writes` `m` from the scalar store) and `staleCopy` (`writes` empty: the copy's write is gone).
- IR and lifter: the reader wraps `big`, `intMaxPlus1`, `lmax`, `lmin`, `addBig` (not `small`, `intConst`), in the reread document and in
  the Lean of the pipeline (the emitter reads the bytes again: `.ok 0#64` for `4294967296#64`); drops the signs of `swNeg`, `swNegs` and not
  `swMin`'s `-2147483648`; the field-final reader makes `Pt3`/`Seg3` owned (`Seg3.<init>`, `Holder3.<init>`, `setP` ALIAS_STORE, `getPt`
  ALIAS_RETURN). The writer orders `swText`, `swMulti`, `swNegs` as text and the lifter's own validation then refuses the document
  (V-SWITCH-1); `swNeg`, `swPos`, `swMin` keep their order. V-NN-1 reports `load0` and `lens` (two `alen`s after two checks) and not
  `alenOnly`; V-DIV-1 reports `divRead` (`a / b + (y = b)`) and not `divReadOther` (`y = a`) or `divPlain`. The lifter: `selfInc`,
  `storeOver`, `storeOverL` lose their temporary (`noPending`, and `refOver`'s `astore`, keep theirs); `dec1` adds 255 and `decM128` 128
  (`add127`, `addWide`, `subWide` as before); `lt`, `ge`, `gt`, `le` swap (`eq`, `ne`, `ltZero` as before); `ushr`, `lushr` become signed.

**The power of the probes** (`--deep 3`, `tools/power5.py`): sixteen wrong versions of the patches, each crossing a boundary its entry
draws, each changes the probes' table: the fresh-moved flag or-ed at joins (**the builder's first version**: `mixedJoin`,
`mixedJoinRev`, `loopMove` accepted), the borrowed flag and-ed, ALIAS_RETURN off for every return, the maybe-null use also for a field
store, the maybe-null return kept, the merge's nullable flag dropped, a call's covering kept, the first written parameter dropped, the move's
covering kept, a `wide iinc` masked, `if_icmpeq`/`ne` swapped, `iinc`'s L3 kept, the switch keys through `Integer.parseInt` (**the
builder's first version**: `swMin` aborts the read), the cases kept in their order, reads joined for every rule (`load0`'s V-NN-1 after a
`check.index`), the low 32 bits unsigned.

**Every fixture** (`--deep 1`): `RunCatalog --check-patches --with-waiting --keep --only <the 21>` (exit 0; each applies, compiles and
changes parts: 105, 23, 34, 20, 517, 15, 57, 87, 446, 89, 41, 14, 19, 10, 50, 51, 25, 19, 354, 54, 75, as the builder's record), then
`tools/dumps5.py` over the control and mutant dumps: every method that moves under a checker patch moves in the bug's direction (81, 26,
30, 13, 117, 105, 43, 18, 1512, 79, 143 methods over the compilers), no method loses ALIAS_RETURN under both entries, `returns.updated`
is `writes` in every manifest, and every part that an ir or lift patch changes holds the construct the bug reads in the control's document
(the writer's and the validator's parts are errors of V-SWITCH-1, V-NN-1, V-DIV-1). Every fixture each `caught_by` names exists and
changes, and every method named in its parentheses, but eleven (`expected/caught-by.txt`): four the entries name as staying
(`OwnJoinIndexOnly`, `OwnSamePathJoin`, `OwnPathStillValid`, `OwnParamWriteInPlace`), seven that the bug cannot reach (N2, N3).

**The two catches the record counts with no mismatch** (`--deep 2`; the request asks for them). `howCaught` in `RunCatalog` labels a
failing differential `mismatch` when its output has no summary line, and `diffMismatches` then reads 0 (N1).
- `lift-no-freshness-store`: with the mutant's CLI, `achates diff` stops before any run, `2 error(s) before any run`: the lifter's own
  validation refuses two reviewer fixtures (`review/M1-T1a/Fresh.java`, `review/M1-T1d/DeepDiv.java`, V-DIV-1: without L3 the assignment
  of the divisor's local stands between the check and its pending division). That is the bug, but an error, not a mismatch. Run alone with
  its fixture, `TrickyIncDec.selfInc` fails 8 rows of 8 (`selfInc(2)`: the JVM 6, the model 8).
- `ir-reader-long-const-wraps-32`: run alone with its fixture, `ConstLong.cPow32` fails its row (the JVM `4294967296`, the model `0`).
  The whole suite, as the runner runs it (`diff --method all --profile smoke --stop-at-first-mismatch`, the mutant's CLI, a scratch root
  and an empty memo, 13 min): it ends with its summary, `367 method(s) in 113 unit(s): 366 pass, 1 fail, ...; 19206 row(s), 8
  mismatch(es)`, the one failure `PitAddOverflowLong.addMax` (a named fixture: the JVM `9223372036854775807`, the model `-1`). So the
  record's 0 with no name is not reproduced, and what produced it (in the builder's run, with the controls' memo) is not established;
  the catch stands either way.
Both pins are `--deep 2` of the set (each must fail on a row that differs; with the unpatched CLIs both pass, so the check fails: seen).

**What else I tried that did not break it.** A row read before and after a move (both readings of the overlap of the two ALIAS_RETURN
rules, pinned); two moves at one slot joined; a move into a fresh root then into a parameter; a borrowed binding before a loop and a moved
one inside it; maybe-null with two paths under each NULL_ELEMENTS and AMBIGUOUS_PATH entry; a call that replaces a row before a use of the
old row; a value-class copy over a bound field; an `assign` from a call after a row read; three written parameters and the receiver as a
written parameter; a call of a two-writer callee with one argument twice; `-2147483648` as a key; a case with three keys out of text
order; negative keys only; a division whose dividend (not divisor) is read between; `alen` alone after a check; a pending `aload` before
an `astore`; a `wide iinc` both ways; comparisons with 0 (`ifXX`). The generated-program step of the long-constant mutant's differential
(`--method gen.none`): no error.

## Notes (no finding)

- **N1** (the runner, unchanged here; for M5-T5's `achates mutate`): `RunCatalog.howCaught` falls back to `mismatch` for a diff suite that
  exits 1 with no summary line, and `diffFailing` finds no name; an `achates diff` that stops at "N error(s) before any run" (an extraction
  error) is then recorded as a mismatch with 0. The builder's record says so and does not count it as a numeric disagreement; the
  catches stand (above).
- **N2** `ir-reader-switch-key-sign-dropped`: the entry's 32-bit conversion of `2147483648` is not defined by its text; the builder's
  `parseUnsignedInt` keeps the bits, so `Integer.MIN_VALUE` stays a key (the first version, `parseInt`, threw and aborted the dump: a
  failed check, not a catch). So `LookupSwitch.viaShift` ("Integer.MIN_VALUE is a key") does not change under the mutant: its only negative
  key is MIN. No 32-bit conversion can read it as positive; the caught_by names a method the bug cannot reach. The entry is caught by
  `LookupSwitch.unsortedScaled` (key `-400`).
- **N3** caught_by names the bug cannot reach: `PitHexLiteralSign.xorLongAllOnes` (`0xFFFFFFFFFFFFFFFFL` is `-1`, in the range of `I`);
  `LongDivRem`, `PitDivMinLong`, `TrickyIncDec` for V-DIV-1 (no read of the divisor's local between a `check.divisor` and its division);
  `IfIcmp.diffLess` (`a - b < 0` is `isub`, `iflt`) and `LoopInfiniteBounded` (`ifXX` only) for L16. Each entry is caught by other named
  fixtures (the record's table). For the test writer's next round.
- **N4** The four names that stay as the entries say (`expected/caught-by.txt`).
- **N5** `review/M3-T18` failed on this branch before this review (42 failures: "no pin", its check 4); `PIN_SETS` now holds `M5-F3a`, its
  `dumps.py` leaves the 21 to `tools/dumps5.py`, and its `reads` declares `frontend/ir/src/main/java` (the six ir patches are applied
  strictly there). `--prove-reads M3-T18` and `--prove-reads M5-F3a` pass.
- **N6** -null-elements-return also accepts `return c ? a : null` with `a` a parameter: the product reports only NULL_ELEMENTS there
  (ALIAS_RETURN is for a `Ref`), so the bug switches the method's one reason off; the entry's "a local that is ... maybe-null". Under
  -maybe-null-use the same method is ALIAS_RETURN.

## Fixtures filed

`tests/fixtures/review/M5-F3a/` (no headed fixture: drivers and helper programs only): `run.sh`, `reads`, `README.md`,
`tools/{patches5.py, F3aProbes.java, Plant5.java, probes5.py, dumps5.py, power5.py}`, `expected/{changed-lines.sha256, patches.tsv,
plant.tsv, caught-by.txt}`. `review/M3-T18`: `tools/patches.py` (`PIN_SETS`), `tools/dumps.py`, `README.md`, `reads`. Every check passes
against the branch.

## Gate

One foreground `make gate` on `fd18409b` plus this review's files (uncommitted, the set and the M3-T18 edits): **FAILED only over budget,
617.2/600 s, exit 2**; every step that finished passed, no review set over its CPU cap. Cut with `OVER BUDGET` rows: the quick
differential, review/M2-T3b, M4-T2b, M1-S1, M1-T6. No row for the other review sets (review/M5-F3a and M3-T18 among them), goldens,
JDK closure, check-roles, quick conformance, evidence and near-miss. Not rerun. Alone afterwards (load 23): review/M5-F3a all ok, 20.9
CPU s; review/M3-T18 all ok, 0.2 CPU s; `scripts/gate.sh --prove-reads M5-F3a` and `--prove-reads M3-T18` pass. The operator's merge
gate must be green.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  1.8        -        -
install the achates command                  ok                  0.2    597.5      0.4
achates fixtures lint                        ok                  0.7    595.9      0.8
achates fixtures build                       ok                  9.2    595.1      3.8
achates fixtures list                        ok                  3.8    585.8      1.3
no forbidden keyword in AchatesExec          ok                  0.1    581.3      0.0
mutation runner self-test                    ok                 10.7    581.0      4.3
make check-promise                           ok                  0.0    570.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    598.1      0.0
diff --profile quick, fixtures + generated   OVER BUDGET        19.4     19.2      8.0
review fixtures: M2-T3b                      OVER BUDGET       237.3    237.1     23.5
review fixtures: M4-T2b                      OVER BUDGET        19.2     19.1      1.7
gradle build                                 ok                 23.4    595.9      0.9
review fixtures: M1-S1                       OVER BUDGET       198.2    198.1     26.0
review fixtures: M1-T6                       OVER BUDGET         0.0      0.0      0.0
review fixtures: M3-D2spike                  ok                 66.6    374.5     37.5     1.00     37.5   425/32710ms
review fixtures: M3-R2                       ok                288.0    307.4     49.0     1.00     49.0   398/26846ms
review fixtures: M3-T4a                      ok                133.4    375.1     48.3     1.00     48.3   812/59395ms
build of generated code                      ok                355.9    375.4     68.9
determinism check (extract, lean twice, cmp) ok                174.8    375.3     36.2
coverage rule (achates coverage)             ok                  8.6    581.7      1.7
licenses of the public fixtures (achates licenses check) ok                 14.9    581.4      4.4
probe readings (quiet CPU 1.9): at s, took s, CPU s, factor
  at    224.9  took   4.7  cpu   1.9  factor 1.00
  at    249.6  took   4.0  cpu   1.9  factor 1.00
  at    273.7  took   4.1  cpu   1.8  factor 1.00
  at    297.8  took   5.0  cpu   2.0  factor 1.00
  at    322.8  took   4.8  cpu   2.0  factor 1.00
  at    347.8  took  13.5  cpu   2.2  factor 1.14
  at    381.4  took  20.6  cpu   2.1  factor 1.05
  at    422.0  took  19.8  cpu   2.0  factor 1.00
  at    462.3  took  24.5  cpu   2.2  factor 1.10
  at    506.9  took  24.5  cpu   2.3  factor 1.17
  at    551.4  took  19.8  cpu   2.5  factor 1.27
  at    591.3  took   5.0  cpu   2.0  factor 1.02
total                                        FAILED, over budget    617.2    600.0
```

## The request

The builder's request (`fd18409b`), as it was:

> Diff range: `main...M5-F3a`.
>
> M5-F3a reviewer step, `plan/M5-tasks.md` section "M5-F3a and M5-F3b".
> Review each of the 21 new `mutation/patches/<id>.patch` files against its
> unchanged `bug`, `spec` and `caught_by` in `mutation/catalog.toml`
> (test-writer commits `82b0484b`, `ab84791a`). Product sources are unchanged;
> these diffs apply only to the mutation runner's scratch modules.
>
> Implemented sections: PLAN §9.5 (planted bugs), decision "M3-mutkinds"
> items 1–4, `docs/ir-spec.md` §§3, 6 (L3, L6, L16 and the operation table),
> 9 rule 6 and 10–10c (V-NN-1 and V-DIV-1), and
> `docs/ownership.md` §§4, 5, 5.1, 6 and 8 (ALIAS_RETURN, NULL_ELEMENTS,
> AMBIGUOUS_PATH and parameter write summaries). The catalog gives the
> exact section for every entry.
>
> Patch boundaries and inspected APIs: `docs/notes/m5-f3a-patches.md`.
> Acceptance, patch-check, T0 and gate results: `docs/runs/M5.md`,
> "M5-F3a builder step" and "M5-F3a gate and final provenance refinement".
> In particular review the scratch-only provenance
> bit that separates the two ALIAS_RETURN clauses, the unsigned parser's
> MIN_VALUE boundary, and the separate W and covering-invalidation edits.
> The final provenance bits deliberately differ: may-moved OR at joins for
> borrowed-return suppression, definitely-moved AND for fresh-moved
> suppression. Exercise a join at the same parameter path where one branch
> borrows and the other allocates then moves; fresh-moved must retain
> ALIAS_RETURN. Details and the focused recheck are in the notes and runs.
>
> Acceptance: all 21 entries are caught against passing quick, smoke and
> evidence controls for all three components. The generated report labels
> long-constant narrowing and omitted store freshness `mismatch` with zero
> counted mismatches and no failing method name. Treat those as the runner's
> classifications, not established numeric disagreements; inspect those
> two rows in particular. The three write-summary entries are caught as
> heap violations. No classifier or comparison was changed in this task.
>
> Validation complete: final 21-id consolidation is exit 0, all 21 caught,
> 21 memoized and zero physical reruns. The single gate ended only over
> budget (604.7/600 s), every completed step ok; its full table and
> cancelled/unreported steps are in the run record, not rerun. The final
> fresh-moved refinement was checked and caught separately after that
> gate; product and runner code are unchanged. Final T0 passes 14.9/60 s.
> The operator's merge gate must be green.
