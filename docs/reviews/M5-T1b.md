status: approved
diff range: main...M5-T1b

# Review: M5-T1b, round 2 (approved); the M5-F3a patch rebases of `684e314d` checked, approval stands

**Branch** `M5-T1b` at `48e602db`; repair range `375c8dbc..48e602db`. The trusted part is two lines, one in each of
`frontend/ir/.../IrValidator.java` (the `load` case of the V-USE-2 walk, line 2643) and `achates-ir-0.1.schema.json` (`store`'s
`place`). No other trusted file changed since round 1's `57eb323a`. The repair changed no fixture, golden, `docs/ownership.md`,
`docs/ir-spec.md` or `docs/promise/**` line, and no `assumes` word is new.

**The property** (round 1's, narrowed to the repair). V-USE-2 is a rule about locals: every load of a local reads one that is
assigned on every path to it (`docs/ir-spec.md` section 10, V-USE-2). A `static` place's `name` is a field's name (3.1, 9a), so it plays
no part in that rule. The schema's `store` takes an `elem` or a `field` place and no `static` one (3.1, 3.3; section 0: the text wins).

**F1: closed.** The walk now passes a load's place to `use` only when its `k` is `local`. The three `FINDING F1` probes and the CLI line
pass, and round 2's probes below aim at what the repair could have broken. **F2: closed.** The resource's `store` is again
`elemPlace | fieldPlace`. Review5's records check reads it from the ir jar, and it passes.

## The M5-F3a patch rebases (after the merge of main, `684e314d`): the approval stands

**Scope.** Branch `M5-T1b` at `684e314d`, which merges main `c6e77bce` (M5-T8) and re-bases five `mutation/patches/` files of M5-F3a that
the branch's `MethodAnalysis.java` had made stale. The trusted diff `main...M5-T1b -- frontend/ lean/` is round 2's (`48e602db` is the last
trusted commit: `git log -1 -- frontend/own frontend/ir`); no trusted file, golden, fixture, `docs/promise/**` line or `assumes` word
changed since. The patches are builder files; this step checks each against its catalog entry and re-pins what moved.

**The property** (`review/M5-F3a`'s, at the two places M5-T1b touched). Each patch plants exactly its entry's `bug` and changes nothing
else. M5-T1b's checker adds the frozen root `S(F)` (`docs/ownership.md` section 4): `write(p, line)` reports `STATIC_ARRAY_WRITE` for a
frozen root (section 6, "statics": a store through any descendant of S(F), and a callee's summary write to a static-rooted argument), and
the return's condition gains `|| b.path().root().frozen()` (a static-derived array returned is `ALIAS_RETURN`). A re-based patch must
keep both: the entries' bugs speak of parameters (`params-borrowed`, `fresh-allocations`, `writes`), and a parameter is never frozen.

**Each patch against its entry.**
- `own-off-alias-return-params-borrowed`: the return condition `((parameter && b.moved()) || frozen)`. The `Binding` changes (the `moved`
  flag, `||` at joins, set where a move rewrites a path) are byte for byte the reviewed ones; the frozen clause is as the product has it;
  the move's `killed.moved() || rewritten` as before. The entry's bug whole (a parameter-rooted return accepted unless moved), the other
  clause (a moved fresh array still rejects) and the S(F) clause as before.
- `own-off-alias-return-fresh-moved`: `((parameter && !b.moved()) || frozen)`; `&&` at joins and the all-paths rewrite as reviewed. The
  bug whole (a definitely moved fresh array returned is accepted), a parameter's own reference still rejects, S(F) as before. A fresh row
  moved into a frozen table's slot and returned keeps `ALIAS_RETURN` by the frozen clause (and `STATIC_ARRAY_WRITE` at the store).
- `own-off-null-elements-return`: hunk position and one context line only (the return condition, as context). Changed lines, pin and
  count unchanged; its text reading passed before this step.
- `own-summary-writes-store-readonly`: at the scalar element store and the scalar field store, `if (root frozen) write(slot, line) else
  read(slot)`. For every parameter-rooted (or fresh) slot this is the reviewed `read` for `write`: the bug whole (W loses the scalar
  stores; the move and the copy as before). For a frozen root the product's call stays, so `STATIC_ARRAY_WRITE` is reported as before.
  Note: at the element store the checker reports `STATIC_ARRAY_WRITE` once more before the scalar/row split (`storeElem`, the line
  `if (ba.isRef() && ba.path().root().frozen())`), so a plain `read` would have kept the verdict there too; at the field store a frozen
  base is unreachable in valid IR (S(F) is an array constant, 2.7; a `field` base is a local of class type). The builder's clause is
  therefore not needed for the verdicts but is the exact "every other check as before", and I take it.
- `own-summary-writes-move-readonly`: in `copy` and `move`, `if (root frozen) write(q, line)` for `write(q, line)`, `State out = st` for
  `killCovered`, and the move's `Binding killed = b`. The bug whole (no `write(q)` for a parameter's slot, no covered path ended; the
  rebinding and the scalar stores as before); a frozen slot keeps its report. Counts 4 added / 4 deleted (was 2 / 4): the two retained
  calls are now added lines.

**What I changed in `tests/fixtures/review/M5-F3a/`** (my paths; no comparison loosened).
- `tools/patches5.py`: the four readings (`RET` is now the product's condition with the frozen clause; `ret_gated`, `frozen_else`).
- `expected/changed-lines.sha256`: the four pins, by `review/M3-T18`'s rule (sha256 of the + and - lines); `own-off-null-elements-return`
  unchanged. `expected/patches.tsv`: move-readonly 4 / 4. `review/M3-T18` reads these (`PIN_SETS`) and passes; no other set pins them
  (`grep -rl` of the five ids under `tests/fixtures/review/`: M5-F3a only).
- `tools/Statics5.java` (new helper, no header): one hand-written IR document (2.7 constants `p.T.A:[I`, `p.T.R:[[I`; the lifter extracts
  no constant before M5-T1d) of eleven methods at the S(F) boundary: `retTable`, `retRow` (`ALIAS_RETURN`), `moveRet` (a fresh row moved
  into the table and returned: `ALIAS_RETURN STATIC_ARRAY_WRITE`), `put`, `aliasPut`, `both` (`STATIC_ARRAY_WRITE`), `fill`/`callFill`
  and `putRow`/`callPutRow` (the table given to a callee that writes by a scalar store or a move: `STATIC_ARRAY_WRITE` at the call), `sum`
  (`ACCEPT`). Every verdict was derived from `docs/ownership.md` section 6 before the run; the product gives each of them.
- `tools/Plant5.java --statics <file>` runs the control's and each planted checker alone on it (`stat.manifest.json`); `tools/probes5.py`
  adds the `stat` rows; `expected/plant.tsv` pins them: 185 rows (169 before, none removed, 16 added): the eleven control verdicts, the
  V-NN-1 mutant's error on the document (its bug: only the statement just before), and four changes, all the bugs' reach through the
  summary: under `store-readonly`, `fill` loses `a` from `writes` and `callFill` turns `REJECT STATIC_ARRAY_WRITE -> ACCEPT`; under
  `move-readonly`, `putRow` and `callPutRow` likewise. **The two `ALIAS_RETURN` mutants change no static verdict**, and no other mutant does.
- `tools/power5.py` (`--deep` 3): two wrong re-bases, `w-pb-frozen` and `w-fm-frozen` (the frozen clause gated by `moved` too); the static
  rows see both (`retTable`, `retRow`; `moveRet`). `w-pb-all` re-targeted to the new line. 18 wrong versions, all seen.
- `run.sh`, `README.md`: the new step and tool.

**Runs** (host 1-minute load 15 to 23, 4 visible cores, quota 2; no gate, as asked).
- `tests/fixtures/review/M5-F3a/run.sh .` alone: before the re-pin, `patches5` 8 FAIL (the builder's eight) and `probes5` 16 new `stat`
  rows unpinned; after: **all ok**, 21 patches read, 22 variants, 185 table lines; 29.2 s wall, 20.9 user + 1.3 sys CPU s.
- `tools/power5.py` alone with the step-2 artefacts: **18 wrong versions, 0 failure(s)**, 30.1 s wall, 16.7 CPU s.
- `tests/fixtures/review/M3-T18/run.sh .` alone (the pins' reader): **all ok**, 38 entries, 0 failures.
- No `make gate` and no `--deep 1/2` (RunCatalog dumps): not asked; the builder's scoped `--check-patches` of the five is in
  `docs/runs/M5.md`, "M5-T1b: M5-F3a mutation rebases".

**Verdict: round 2's approval stands** (`status: approved`). The trusted diff is unchanged since `48e602db`; the five re-based patches plant
their entries' bugs with the borrowed/moved boundaries and every other check as before, now pinned at the S(F) boundary too. Next: the
builder-trusted's one `AFFECTED=1 make deep` on M5-T1c (which contains this branch), then the merge gate.

## Round 2: fixtures filed (`tests/fixtures/review/M5-T1b/`)

- `tools/Probes5.java`, `round2()`: eleven probes (190 in all), each with the verdict of the text:
  - a static `y` read, then the local `y` loaded before its assignment: `ONLY V-USE-2`, which is one error, for the local alone;
  - the same local in an index, beside a static `y` table: V-USE-2;
  - a local `t` assigned on one arm of an `if`, then the static `t` read after the join (valid), and the local `t` loaded there
    (`ONLY V-USE-2`);
  - the static `y` read at the head of a `loop` whose body assigns the local `y` later (valid); the static `y` read in an outline before
    the body assigns the local `y` (valid);
  - a scalar static `t` read before a local `t` of type `[I` is assigned (valid);
  - a narrow parameter `z:B` copied beside a static `z` of type `B` (valid: V-BOOL-1 (a) is about loads of the parameter), and a copy
    statement that converts the static `z` instead (V-STATIC-1; see N6);
  - a table static `a` beside a parameter `a:[I`, with `check.nonnull` of the local that holds it (valid) and without it (V-NN-1).
  - `Probes5` gained its own `only`. Without it, the statically imported `Probes.only` of M3-R2 files the probe in M3-R2's list, where
    this set never runs it.
- `tools/Plants5.java`: two plants in the V-USE-2 walk. **F1 undone** (round 1's code: the place of any load that is not an `elem` or a
  `field` goes to `use`) is caught by 9 new FAIL lines: the three FINDING F1 probes and six of round 2's (both `ONLY` controls, the join,
  the loop, the outline and the `[I` local). **F1 overdone** (no load's place goes to `use`) is caught by 3 new lines: both `ONLY`
  controls and the index probe. **21 of 21 plants caught.**
- `README.md` and `run.sh`'s header are updated to round 2.

Against the branch: `run.sh .` ok (11 checks), `run.sh --deep .` ok (12 checks, 21/21 plants), and `scripts/gate.sh --prove-reads M5-T1b`
passes with only what the set declares (`reads` unchanged).

## What I tried in round 2 that did not break it

- **Every other reader of a place's `name` in the validator.** `localName` (V-CALL-3 receivers, V-NN-1 guards on `alen` and `field`
  bases, V-IDX-1, V-NEW-1's `reads`) requires `k == local`. V-BOOL-1 (a) at a load reads `localName`. V-ASG-1 and the definite-assignment
  transfer read an `assign`'s `local` member. Only V-BOOL-1 (c)'s copy check reads `name` without the kind (N6). `loads` meets a
  `static` place only as a load's whole place (V-STATIC-1 refuses it anywhere else), and a static place has no sub-expression to walk.
- **The checker.** `Ir.StaticPlace` holds a `FieldKey`, no name. `Exprs.mentionsPlace` is `false` for it. `MethodAnalysis` binds
  `Root.frozen(key)`. No name is looked up as a local, so a static named like a parameter or a local cannot borrow that binding. Round
  1's Own5 documents (52 entries) pass unchanged.
- **Old sets that probe the validator with static places, run alone:** M3-R2 ok (12 checks, 78 s wall), M4-T1a ok (30 checks, 5 s),
  M5-T1a ok (165 checks, 27 s).
- **Trial merge with `main` at `b9d9eabb` (Merge M5-T2b):** `git merge-tree` writes a tree with no conflict. The only new Java on
  `main`, `review/M5-T2b/tools/Jdk2b.java`, has no switch over `Ir.Place`.

## Notes (round 2; no fixture verdict)

- **N6.** V-BOOL-1 (c)'s copy check (`IrValidator.copy`, line 1538) reads the copy's `load` place's `name` without its `k`. The
  document `p.R#a(B)I { w := ofByte(load static p.R.z:B) }`, with a parameter `z:B`, gets V-HEAP-1, V-STATIC-1 and V-TYPE-1, but not
  V-BOOL-1, though (c) is broken: the copy converts no load of the parameter. The document is refused either way. The same holds since M3
  for a `field` place named `z`, so it predates this diff. "A validator ... reports every violation it finds" (section 10's preamble) does
  not ask for every rule. The probe pins V-STATIC-1 only. For whoever next amends V-BOOL-1.

## Before the merge (unchanged from round 1): the mutation patches

`MethodAnalysis.java` is unchanged since round 1, so the three re-based patches in `mutation-rebase/` still stand, and none is installed
yet (STATUS, "Needs a human"). This round, `review/M3-T18/run.sh .` on the branch printed `FAIL tools/patches.py` (17 entries, 8
failures, all from the three stale patches). With the three copied into the worktree's `mutation/patches/`, the run passed (17 entries,
0 failures). Afterwards I restored `mutation/patches/` with `git checkout`, and nothing of it is committed.

The approval covers the trusted diff; that red set is outside it, and builder-trusted's paths cannot reach `mutation/patches/**`.
The merge waits for a builder to install the three files byte for byte. After that, `review/M3-T18` passes and the operator's merge
gate, which runs it, can be green.

## Runs (round 2)

- **`review/M5-T1b` alone:** 190 probes, 34 documents, 11 ok, 6.6 CPU s user (8.3 s wall). `--deep`: 12 ok, 21/21 plants, 31.1 CPU s
  user (52.3 s wall, load 11.6). `--prove-reads`: ok, 17.0 s.
- **Other sets alone** (wall seconds at a 1-minute load of 11 to 14): M3-R2 78, M4-T1a 5, M5-T1a 27, M4-T4b 43, M2-T1a 33, M3-T3b
  36: all ok. M3-T18: FAIL as above; ok with the re-based patches.
- **`make gate`, once** (reviewer, on `48e602db` with this round's set changes in the worktree, started at a 1-minute load of 13.9):
  **FAILED only over budget, 604.8/600 s, exit 2.** Every step that finished passed:
  - install, lint, build, list, forbidden keyword, mutation self-test, check-promise, lake build;
  - the generated code's build;
  - the quick differential (fixtures + generated), coverage and licenses;
  - the review sets M2-T2b (29.3 judged CPU s), M3-R2 (47.6), M3-T12 (17.8), M3-T3c (33.4), M3-T4a (48.7) and M4-T3a (24.7), each
    under its cap, probe factor 1.03 to 1.22.

  Cut at the budget (OVER BUDGET): the determinism check, review/M4-T4b, review/M2-T1a and review/M3-T3b. The last three pass alone
  (above). No row: the Gradle build, the goldens, check-roles, conformance, evidence, near-miss and the other review sets, including
  `review/M3-T18` (red until the builder step) and `review/M5-T1b` (ok alone). Not rerun (decision "M2-over-budget"). The operator's
  merge gate must be green.

```text
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  3.0        -        -
install the achates command                  ok                  0.5    595.9      0.4
achates fixtures lint                        ok                  1.1    593.4      0.9
achates fixtures build                       ok                  4.4    592.3      3.7
achates fixtures list                        ok                  2.9    587.8      1.3
no forbidden keyword in AchatesExec          ok                  0.0    584.6      0.0
mutation runner self-test                    ok                  9.8    584.6      4.8
make check-promise                           ok                  0.7    574.6      0.0
lake build AchatesExec AchatesProof conformance ok                  0.2    596.9      0.0
determinism check (extract, lean twice, cmp) OVER BUDGET       205.3    205.1     40.7
review fixtures: M4-T4b                      OVER BUDGET        65.5     65.3     19.3
review fixtures: M2-T1a                      OVER BUDGET        63.7     63.6     26.9
review fixtures: M3-T3b                      OVER BUDGET        22.2     22.0      1.2
review fixtures: M2-T2b                      ok                130.3    223.3     32.7     1.11     29.3         0/0ms
review fixtures: M3-R2                       ok                129.8    353.6     49.4     1.03     47.6         0/0ms
review fixtures: M3-T12                      ok                198.2    262.2     19.8     1.10     17.8         0/0ms
review fixtures: M3-T3c                      ok                 90.5    353.0     34.7     1.03     33.4         0/0ms
review fixtures: M3-T4a                      ok                148.6    354.2     50.6     1.03     48.7         0/0ms
review fixtures: M4-T3a                      ok                 69.4     91.9     26.4     1.06     24.7         0/0ms
build of generated code                      ok                123.5    354.5     73.7
diff --profile quick, fixtures + generated   ok                164.7    230.5    148.9
coverage rule (achates coverage)             ok                  9.9    584.8      1.7
licenses of the public fixtures (achates licenses check) ok                 16.4    584.7      4.4
total                                        FAILED, over budget    604.8    600.0
```

## The request (round 2, builder-trusted)

Repair range: `375c8dbc..M5-T1b`. F1 checks definite assignment only for
`local` loads; static field names are independent of local names. F2 removes
`staticPlace` from the schema's store alternatives (IR 3.1, 3.3 and 9a).
All unchanged M5-T1b checks pass, including 179 probes, 52 ownership entries
and 19 plants; 159 IR and 409 ownership tests pass; all goldens are unchanged.
T0 passed, 49.9/60 s, with 2,571 affected smoke methods and zero mismatches/errors.
One foreground gate ended only over budget, 605.1/600 s, every completed step
passed; the full table and cancelled checks are in `docs/notes/m5-t1b-round2.md`.
The three reviewer-supplied mutation rebases still need the separate builder
step: `mutation/patches/**` is outside this role. Original task acceptance
remains incomplete pending that step and affected deep; no fixture is edited.

# Review: M5-T1b, reviewer step and round 1 (rejected)

**Branch** `M5-T1b` at `57eb323a`: the records `1ca70fc6`, the implementation `a36f06e1`, the request `57eb323a`; base `58194ec0`.
The trusted diff touches `frontend/ir` (records, reader, writer, validator, `ConstantValidation`, the schema resource), `frontend/own`
(`Root`, `Scan`, `Summary`, `CallGraph`, `MethodAnalysis`, `OwnChecker`, `Exprs`), one guard in `frontend/emit` (`LeanEmitter`), one
arm in `frontend/lift` (`ClassSet`), the place switches of four test interpreters, and two lines of `docs/ir-spec.md` (9a's sentence
and 10c's unknown-place patch, `static` → `global`). No fixture, golden, `docs/ownership.md` or `docs/promise/**` line changed, and no
`assumes` word is new (`extracted_constants` is the approved word, item 6 of ownership section 8).

**The property.** The validator accepts exactly the documents that `docs/ir-spec.md` 2.7, 3.1 and 9a (over sections 9 to 10c) make
valid, and the writer gives their section-9 bytes; the checker accepts a read of an extracted constant only where no accepted
activation can write it, let a static-derived reference into another tree or the result, or hand it to a callee whose closure reads a
reference static, and lists `extracted_constants` exactly when the activation can read a static field, reachable or not; a consumer
that meets constants before its task stops and names it (`plan/M5-tasks.md`, M5-T1b; "Task 1: the design", D5's record).

## The reviewer step: the sets brought to `StaticPlace`

The builder's gate stopped at `review/M2-T2b` (it compiles `M2-T1d/tools/Blocks.java`, whose exhaustive switch over `Ir.Place` had no
arm for the new node). I ran every one of the 66 sets alone, one after the other, on the branch (`run.sh .`, no gate memo). Nothing is
judged more loosely; each change throws, prints, or asks the verdict of the M5 text:

| Set | Change | Alone |
|---|---|---|
| `M2-T1d` (`tools/Blocks.java`, compiled by M2-T1d, M2-T1e, M2-T2a, M2-T2b, M2-T3b, M3-S1) | `place` prints `static(class, name, descriptor)`. No check of M1 to M3 reads it: the interpreter casts a load's place to a local and Relift2 refuses `getstatic`, so a form that holds one fails | all six ok |
| `M3-T3b` (`tools/Judge.java`) | `place` throws on a static place ("a construct of M5 reaches a test written for M3"), as on a field place; `show` throws on a root `S(F)`, which has no index and would print as `A0` | ok |
| `M3-T4a` (`tools/CheckerFacts.java`) | `root` throws on `S(F)` for the same reason (it compiled, but would have read a constant root as the first allocation) | ok |
| `M3-R2` (`tools/Probes.java`, `tools/Canon2.java`) | The probe that pinned the reserved place `static` as V-KIND-1 now gives the same document M5's verdict (no `type` member: V-SYN-2), and a new probe keeps V-KIND-1 for the unknown kind `global` there. `Canon2` writes `constants` (compact, after `classes`), its records and nodes, and the static place's member order | ok, 461 probes |
| `M4-T1a` (`tools/Probes4.java`) | The two reserved-`static` probes keep their places with `global` (V-KIND-1); two new probes give a complete static place M5's verdicts (a store: V-STATIC-1; the base of a field: V-FIELD-1) | ok, 316 probes |
| `M3-T18` (`tools/patches.py`, `expected/changed-lines.sha256`) | Not a place switch: M5-T1b's `MethodAnalysis` made three mutation patches stale. See "The mutation patches" below | ok with the re-based patches; **red on the branch until a builder installs them** |

The other 60 sets passed alone unchanged. The table of the run (wall seconds at the host's load) is under "Runs".

### The mutation patches (a builder's step is needed before the merge)

`mutation/patches/own-off-alias-store-params-borrowed.patch`, `own-off-alias-store-fresh-allocations.patch` and `own-off-alias-args.patch`
no longer apply (`review/M3-T18`, "stale"): `write` takes the statement's line since `a36f06e1`, the fresh-root test reads
`allocation()`, and the frozen-argument loop moved the context of `independence`. `mutation/patches/**` is a `builder` path, so I
re-based the three in scratch and put them in `tests/fixtures/review/M5-T1b/mutation-rebase/` for a builder to copy into
`mutation/patches/` byte for byte:
- `own-off-alias-args`: context only (its changed lines are the reviewed ones).
- The two ALIAS_STORE mutants: the accepting branch writes `write(ba.path().plus(PathStep.index(index)), line)`. And the fresh mutant's
  condition becomes `pt.root().allocation() || movedSlots.contains(pt)`. The old `!pt.root().parameter() || …` would now also accept a
  store of a reference rooted at `S(F)`, which is the rule `statics`' ALIAS_STORE and no part of either entry's `bug` (M3-T18's property:
  "changes nothing else").

`review/M3-T18/tools/patches.py` now checks the two conditions over the root's kind (`parameter()`, `allocation()`, `frozen()`) and the
moved slot: on a parameter's or an allocation's path exactly one accepts, and on a static-rooted path that is no moved slot neither does.
The old fresh condition, a fresh condition without the moved slot, and a borrowed condition that accepts `S(F)` each fail that check. I
re-pinned the two changed patches. With the three installed, `patches.py` passes (17 entries, 0 failures); each mutant compiles; and both
ALIAS_STORE mutants leave every verdict of the M5-T1b set's ownership documents as the product gives it (the table stored into a row,
a field and a fresh array is still ALIAS_STORE under each). `review/M4-F4`, which pins `own-off-alias-args`, passed with them installed.
They are not committed (role paths); the worktree's `mutation/patches/` is `HEAD`'s again.

`review/M3-T18 --deep` with the three installed: every entry applies, compiles and changes a part (RunCatalog `--check-patches`), and
`tools/Attribution.java` gives its pinned table under the control and both mutants. `tools/dumps.py` failed on one method, from a gap
that predates M5-T1b: M4-R2's `review/M4/ShareStores#nested` (`c.b.w = c.m[0] = new int[2]`, added after the reader's last change)
holds on line 70 a first move into `c.m[0]` and the field store `c.b.w := t3`. The field store is the one rejected `ALIAS_STORE`, and
neither mutant touches field stores by design. The reader took the reason for the element's by its line. A reason on a line that also
holds a field store now counts as the field's when both mutants leave the method as it was; nothing else changed. The `affected` deep
tier skips `--deep` review checks, which is why no run had shown it.

## Round 1: fixtures filed

**`tests/fixtures/review/M5-T1b/`** (new; README; no file carries the fixture marker: the set waits with the constants tasks and is
judged by `run.sh`). It compiles the M3-R2 set's tools with its own.

- `tools/Probes5.java`: 179 documents with the verdict of the text, through M3-R2's `Review.probe`: the validator, then, for a valid one,
  the reader, the writer against `Canon2`, and the round trip. They cover:
  - 2.7's examples; every primitive type at both ends of its range and one past each end, as a scalar and as a leaf;
  - non-canonical values, wrong JSON kinds, the eleven types 2.7 does not allow;
  - postorder (three levels, siblings reversed, a moved root, a shared row, a DAG, an unreachable, self, later, huge or skipped id);
  - 255 dimensions, flat; the 1,024 elements per declaring class with rows counted (1023 leaves + 2 rows is V-CST-4), per class and not
    per field;
  - `constants` empty, duplicated, or unread beside a refused method; one name with three descriptors; the triple compared component by
    component (`(p.A, z)` before `(p.AB, a)`) and by UTF-8 bytes (U+FF61 before U+1F600, in class and field names);
  - a holder with its own class record; a read in an outline only; reordered members, white space, an escaped name, duplicate members,
    `0.0`/`1e0`/`00` ids;
  - access types into V-ASG-1; V-STATIC-1 in every position other than the whole value of an `assign`; V-NN-1 for a local that holds a
    table;
  - `CLINIT_SIDE_EFFECT` with and without `at`/`detail`; names at the edges of 2.6's rule.
- `tools/Own5.java`: 34 documents through `OwnChecker.check`, 52 pinned entries (verdict and codes; `reads`, `writes`, `assumes`).
  They cover:
  - `STATIC_ARRAY_WRITE` for a scalar store, a store through a copy of a row, and a row replaced by a fresh array. Also at a call whose
    callee writes the static-rooted argument, directly, through a callee's callee, or recursively; with a written parameter beside it;
  - `ALIAS_RETURN` for the table and a row; `ALIAS_STORE` into a parameter's row, a fresh array, and an owned class's field. A fresh copy
    of the scalars is accepted;
  - read-only helpers (accepted, one table passed twice included);
  - `ALIAS_ARGS` for a callee closure that reads a reference static: another table, the same one, in a ⊥ arm, in an outline, through a
    callee. Not for a scalar-only closure, nor for a parameter argument;
  - joins and stale index paths (`AMBIGUOUS_PATH`, including `alen` of a table in an index);
  - `extracted_constants` through call chains in both id orders, a mutual recursion, and a ⊥ arm; absent where nothing reads a static.
- `tools/Review5.java`: the driver, with four parts:
  - records: a valid document of records reads back equal; ten invalid ones are written and refused with the rule, by the validator
    and by `OwnChecker.check(Document)`; a store record refuses a static place; the access types of 3.1;
  - the schema resource's `store` (F2);
  - the emitter stops naming M5-T1c;
  - the CLI: `check` lists `extracted_constants`, and `lean` exits 2 with one line naming M5-T1c and writes no package. F1 through
    `check`.
- `tools/Plants5.java` (`run.sh --deep`): 19 single faults in copies of seven product sources, each compiled and run first on the class
  path of a child run. **All 19 are caught.** The faults are:
  - UTF-16 order; no unread-record check; C's range; no postorder check; V-CST-4 per field, and without rows; V-STATIC-1 off; narrow
    access types;
  - the two STATIC_ARRAY_WRITE stores off; the call's STATIC_ARRAY_WRITE off; ALIAS_ARGS off, and also for scalar reads;
    ALIAS_RETURN for `S(F)` off; M4's fresh test in a row store and in a field store; a table bound to `A(0)`;
  - static reads not propagated; the method's own reads only; no read scanned.
- `mutation-rebase/`: the three re-based patches (above).

## Findings

**F1 (rejects): the validator refuses a valid document whose static field is named like an unassigned local.** The V-USE-2 walk
(`IrValidator`, the `load` case near line 2641) passes the place of every `load` that is not an `elem` or a `field` to `use`. `use` reads
the place's `name` member as a local. A `static` place's `name` is the field's name, so `assign t (load static R.t [I)`, where `t` is a
local not yet assigned, reports `V-USE-2 … "t" is not assigned on every path that reaches this use`. 3.1 and 9a give the document no
error. Under `javac -g`, `static final int[] t = {4, 5}; static int a(int i) { int[] t = R.t; return t[i]; }` lifts to exactly this
once M5-T1d lifts `getstatic`, since the lifter names locals from the LocalVariableTable. `achates check` then exits 1 and writes no
manifest. That is a whole run refused for a valid program: no unsoundness, but a trusted rule that disagrees with the text.
- Fixture: three `FINDING F1` probes (a scalar into its own name; a table into its own name, then indexed; a local that a later
  statement assigns), three controls that pass (a name no local has; a local assigned before; a parameter), and the CLI line.
- With a one-line repair in a scratch copy (pass the place to `use` only when its `k` is `local`), every probe of the set passes.

**F2 (rejects): the schema resource lets a `store` name a `static` place.** `achates-ir-0.1.schema.json`'s `store` now takes
`elemPlace | fieldPlace | staticPlace` (the diff added the third). 3.1 says store and checks cannot name a static place, and 3.3's
`store` row says its place is an `elem` or a `field`; before M5 the schema's store took exactly those two. Section 0 says that the
schema implements the text, and that where they disagree the text is right. Fixture: the check of `Review5`'s records part reads the
resource from the ir jar.

**Outside the trusted diff, before the merge:** the three stale mutation patches (above). A builder installs
`tests/fixtures/review/M5-T1b/mutation-rebase/*.patch`, and `review/M3-T18` passes.

## What I tried that did not break it

- **Validator.** Duplicates; unread records; UTF-16 versus UTF-8 order; tuple versus concatenated order. Every scalar width at and past
  its bounds; non-canonical spellings. Cycles, sharing, DAGs, self and forward references, unreachable nodes, huge ids (validated before
  the walk, no recursion); 255 flat dimensions. Exact element counts with rows, per class. Class-array and 256-dimension descriptors
  (V-TYP-1, no crash). Static places in every non-assign position and as an operand. Names at every forbidden character, and
  supplementary characters.
- **Writer.** Every valid probe's bytes equal `Canon2`'s (the constants member is compact after `classes`), and they read back equal.
- **Checker.** Each rule of `statics` and its bounds (above, 52 entries). Static reads in dead code, outlines and SCCs, for both
  ALIAS_ARGS and `extracted_constants`. The `S(F)` root kept distinct from `A(0)` and `P(k)` (the record's equality includes the key).
  The emitter cannot meet a frozen root: it stops on any document with constants.
- **Consumers.** The CLI's `lean` (exit 2, one line, no package), `check`, and the emitter's guard. No production consumer uses the M4
  node walker. `ClassSet` keeps a constant's holder out of the object class set.

## Notes (no fixture, no verdict)

- **N1.** 9a's first sentence makes a wrong JSON kind V-SYN-2. Its V-CST-2 row lists "write a JSON number instead of a string" among
  V-CST-2's violations. The product says V-SYN-2. The set asks only that the document be refused. A text question for M5-T11 or the
  architect.
- **N2.** `alen` of a table inside a path's index makes the path stale (`AMBIGUOUS_PATH`, ownership section 4: only `Ref((P(k)))`).
  The length of `S(F)` never changes either, so this costs coverage only. Pinned as the text says.
- **N3.** Rule (3) of the heap monitor (`frontend/jvmrun`) is not builder-trusted's. The checker refuses every static-derived result
  (`ALIAS_RETURN`), which makes the monitor's walk of statics a check of the fixtures, not of this diff.
- **N4.** `CallRanges` (lift) does not yet know that a narrow static read is in range (V-CST-2 makes it so). That is M5-T1d's (coverage).
- **N5.** An invalid name in a static *place* is reported as V-CST-1 at the place. The text names no rule for it; any refusal is right.

## Runs (round 1)

- **Every set alone** (the reviewer step; `run.sh .` one after the other on the branch with the step's set changes, 1-minute load 6
  to 23; wall seconds): M0-T3b 5, M0-T4 11, M0-T5 26, M0-T6 25, M1-S1 33, M1-S2 15, M1-T1a 23, M1-T1d 43, M1-T2 29, M1-T3 14, M1-T4b 48,
  M1-T6 61, M2-S1 19, M2-T1a 48, M2-T1c 14, M2-T1d 33, M2-T1e 23, M2-T2a 19, M2-T2b 30, M2-T3a 23, M2-T3b 46, M2-T6a 40, M3-D2spike 37,
  M3-R2 50, M3-S1 24, M3-T11 42, M3-T12 107, M3-T13a 38, M3-T16b 51, M3-T1a 80, M3-T1c 42, M3-T2 18, M3-T3a 30, M3-T3b 48, M3-T3c 57,
  M3-T4a 91, M3-T6 31, M4 14, M4-F2 10, M4-F4 22, M4-T15a 15, M4-T15b 11, M4-T16b 8, M4-T16c 22, M4-T16d 39, M4-T1a 6, M4-T1c 12,
  M4-T1d 25, M4-T1e 11, M4-T2a 23, M4-T2b 35, M4-T3a 25, M4-T3b 9, M4-T4a 38, M4-T4b 34, M4-T6 14, M4-T8e 39, M5-diffmemo 17, M5-F4 13,
  M5-t0warm 8, M5-T1a 32, M5-T1-f2 18, M5-T2a 48, M5-T2d 8: **all ok**. M3-T18 FAILED (the stale patches); with the re-based patches
  installed, its gate part ok (17 entries, 0 failures). M4-F4 and the sets after it ran with them installed. M3-T4b has no `run.sh`.
- **`review/M3-T18 --deep`** with the re-based patches: RunCatalog `--check-patches` 17 entries apply, compile and change parts (9 min 52 s
  wall, 12 min 19 s CPU, load 10). `dumps.py` before its fix: 2 FAIL (`ShareStores#nested` under javac and ECJ); after: 0. Attribution: 10 ok.
- **`review/M5-T1b`** alone: 9 ok and 5 `FAIL FINDING` lines (F1 four, F2 one), 6.3 CPU s user, 10.6 s wall. `--deep`: 19 of 19 plants
  caught, 28 CPU s. `scripts/gate.sh --prove-reads M5-T1b`: in a copy with only what the set declares it prints the same lines (the F1
  and F2 findings), 17.5 s.
- **On the branch as committed** (old patches): `review/M3-T18` fails with 8 lines, all of them the three stale patches against the
  re-pin and the new judge; `review/M5-T1b` fails by F1 and F2. Both by design until round 2.
- **`make gate`, once** (reviewer, on `2f6b673d`, started at a 1-minute load of about 8): **FAILED only over budget, 607.0/600 s,
  exit 2**. Every step that finished passed: install, lint, build, list, forbidden keyword, mutation self-test, check-promise, the lake
  build, the build of generated code, coverage, licenses, and the review sets M2-T2b (31.5 judged CPU s), M3-R2 (50.5), M3-T12 (19.3),
  M3-T3c (34.4) and M3-T4a (50.2), each under its cap, probe factor 1.00 to 1.09.
  - Cut at the budget (OVER BUDGET): the quick differential, determinism, review/M4-T3a, review/M4-T4b and review/M2-T1a.
  - No row: the goldens, check-roles, conformance, evidence, near-miss and the other review sets. That includes `review/M3-T18` and
    `review/M5-T1b`, which fail by design (above); every other set passed alone.
  - Not rerun (decision "M2-over-budget"). The operator's merge gate must be green, after round 2.

## The request (round 1, builder-trusted, kept as written)

M5-T1b implements validated extracted-constant records and frozen ownership.
Records-only handoff: `1ca70fc6`. Implementation: `a36f06e1`. Branch base:
`58194ec0` (main advanced during this session). Acceptance remains incomplete;
M5-T1b is in Tasks in progress, not Done.

Spec implemented: PLAN section 6 (contracts), section 7 (ownership);
docs/ir-spec.md 2.7, 3.1, 7
(CLINIT_SIDE_EFFECT), 9 (canonical bytes), 9a (V-CST-1–4 and V-STATIC-1);
docs/ownership.md 2, 5, 5.1, 6 (`statics` and result freshness), 8
(extracted_constants). The schema, reader and writer carry exact field triples
and flat postorder trees. Frozen roots reject writes and escapes, while static
read sets include dead code and outlines and propagate over call SCCs.

Validation: 159 IR tests and 409 ownership tests pass; the new emitter guard
passes. Full foreground Gradle preparation and the gate's full Gradle build
pass. All 1,690 IR documents, 1,690 manifests and 8,450 Lean modules equal.
CLI check accepts a scalar constant; CLI lean exits 2 with exactly one line
naming M5-T1c and creates no package. Implementation T0 passed 33.1/60 s,
commit hook 37.0/60 s. Raw tables and spec reading:
`docs/notes/m5-t1b-constants.md`.

Reviewer step needed before acceptance can finish: the one gate failed at
`tests/fixtures/review/M2-T1d/tools/Blocks.java:271`, compiled by M2-T2b,
because its exhaustive Place switch lacks StaticPlace. Read-only inspection
also found `tests/fixtures/review/M3-T3b/tools/Judge.java:479` incomplete;
that set was not reached. Extend/refuse the new node in these historical
consumers without changing existing verdicts or comparisons, and validate
changed sets individually. The builder cannot edit reviewer-owned fixtures.
Gate ended FAILED (1), 359.3/600 s; cancelled and unstarted checks are recorded
in the note. Affected deep has not run because its fresh gate prerequisite
hits this blocker. Resume it once after the reviewer step, using base
58194ec0 and recording the plan's 9,999-program scale exclusion as NOT RUN.
No passing whole gate or completed acceptance is claimed.

Boundaries: lifting/extraction and fixture activation stay with M5-T1d;
constant emission stays with M5-T1c (the current emitter refuses it explicitly).
HeapMonitor is outside this role; the checker conservatively rejects returned
static tables/rows. No fixture source, expected golden, runtime or promise
word changed. The old module tests and the section 10c unknown-place example
now use `global` for the reserved-kind rejection because M5-T1a defines static.
