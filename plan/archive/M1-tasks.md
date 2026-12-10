# M1 tasks — walking skeleton: straight-line int/long, end to end

Written by the architect on 2026-09-30 (branch `M1-plan`) from `plan/M1.md`, PLAN §3–§12, `STATUS.md` (M0's "Findings" and "Needs a human"), `docs/runs/M0.md`, D0–D3 and the M0 reviews. The goal, scope, acceptance and "Done when" of `plan/M1.md` still apply. This file splits the work, assigns roles, and orders it. The reasons for each split are in `docs/decisions.md`, entry "M1-plan".

**Ids.** `M1-T<k>` is task k of `plan/M1.md`; a letter (`M1-T1a`, `M1-T1b`) marks a split. Task 10 is new in `plan/M1.md` (the M0-F2 format gaps and the coverage rule). `M1-F<k>` are the test-writer tasks in `plan/M1.md` order (F5 is new). `M1-S<k>` are the milestone-close steps.

**Every task:**
- Claim it under "Tasks in progress" in `STATUS.md` when you start. Do not edit the task list (decision "STATUS task list").
- Run `make t0` before each commit (the hook does), and `make gate` before you say done or request review. Run each acceptance line from the repository root, in a fresh shell, inside the agent image.
- Write what you learned about an API or spec to a new `docs/notes/<topic>.md`, one file per topic, so parallel branches do not conflict.
- A branch that changes `frontend/{lift,structure,own,emit,kotlin}`, `lean/AchatesExec*` or `tests/fixtures/expected/` is reviewed before it merges (`ops/finish`). A trusted task whose change lies elsewhere (M1-T1a) requests review by writing `docs/reviews/<task>.md` with `status: requested`.
- **Gate steps.** `scripts/gate.sh` names the steps that do not exist yet as `skip "<name>" M<n>`. The table below says which task replaces which line. Replace only your own lines. Add new steps next to them, and update the matching row of `docs/testing.md` §7 in the same commit. If a merge conflicts on neighbouring lines, keep both sides' steps.
- **Scope.** M1 covers static methods over `int`/`long`, `boolean` parameters and returns (D10), with no branches, calls, fields or arrays. Anything else is refused per method with a reason code, never lifted partly, and never an error that stops the other methods. Every class also has a constructor that calls `Object.<init>`, which is outside M1.
- **Compilers.** Only `javac` is wired in M1. ECJ and `kotlinc` come with M2-T4. A fixture that lists `ecj` is built with `javac` only, and the output names ECJ as `skipped (M2)`.

| `scripts/gate.sh` line | Replaced by |
|---|---|
| t0 `goldens of affected fixtures` (M1) | M1-T2b (all fixtures), narrowed to affected ones by M1-T7c |
| t0 `achates diff --affected --profile smoke` (M1) | M1-T7c |
| gate `build of generated code` (M1) | M1-T6b |
| gate `determinism check` (M1) | M1-T2b (`extract`), M1-T6b adds `lean` |
| gate `conformance --profile quick` (M1) | M1-T5b, with the value-vector round trip |
| gate `diff --profile quick, fixtures + generated` (M2) | M1-T7b: `plan/M1.md`'s acceptance needs it in M1 (monitor off until M3) |
| gate `coverage rule` (M3) | M1-T10c, for the milestones `plan/coverage.toml` lists |
| gate `evidence --all` (M3) | stays: M3-T6 |
| new: fixture header lint and fixture build (gate and t0) | M1-T10b |
| new: goldens (gate) | M1-T2b (IR), M1-T6b (Lean) |
| new: `lake build AchatesProof` (gate) | M1-T6b |
| deep `conformance --profile deep` (M1) | M1-T5b |
| deep `generator at scale` (M1) | M1-T7b |
| deep `AFFECTED=1` note | M1-T7c |

## What differs from `plan/M1.md`

- **M1-T1 splits.** `docs/ir-spec.md` is the trusted builder's (PLAN §11.2; `agents/paths.toml` denies it to the builder). T1a (builder-trusted) writes the spec and T1b (builder) the records and validator.
- **M1-T4 splits; `Bridge/Json.lean` stays in `AchatesExec`.** PLAN §5 places it at `lean/AchatesExec/Bridge/Json.lean`, and D7 says generated `Bridge`/`Main` import only `AchatesExec`, so moving it out would be a PLAN change. T4a (builder) writes `docs/value-format.md`, the Java codec and the test vectors. T4b (builder-trusted, reviewed) writes the Lean bridge.
- **The CLI wiring of trusted libraries is the builder's.** The trusted builder may not edit `frontend/cli`. The lifter and emitter each get a builder task that wires the subcommand, the goldens and the gate steps: T2b and T6b.
- **M1-T5 splits.** T5a writes the conformance case format first, so the test writer can start M1-F1 on day one. T5b builds the harness.
- **M1-T7 splits** into T7a (`jvm-run`), T7b (`run`, `diff`) and T7c (`affected`). `bin/achates` moves to T1b, so every later acceptance line can call `achates`.
- **M1-T9** writes `docs/testing.md` only. `docs/runs/M1.md` is triage's (M1-S1, M1-S2).
- **New M1-T10a/b/c** close M0-F2's 17 fixture-format gaps before any fixture or the evidence runner depends on them, then add the header parser, the fixture build and the coverage rule. **New M1-F5:** the test writer re-checks the new format against its own gaps.
- **Coverage requirements are data.** `plan/coverage.toml` (architect) lists what the coverage rule requires per milestone. `plan/M1.md`'s "Done when" needs it for M1.
- **Goldens of new fixtures** are committed by M1-S1 in one reviewed diff. Until then, a fixture of the current milestone may lack its golden (M1-T2b).
- **New M1-T1c and M1-T1d** (added 2026-09-30, decision "IR expression depth", after M1-T2's round-1 review). An expression in the IR is at most 64 deep, and the lifter stores deeper subtrees in temporaries. M1-T1c (builder) adds the validator's rule V-SYN-4 and fixes two `frontend/ir` defects. M1-T1d (builder-trusted) then writes the rule into `docs/ir-spec.md`. M1-T2 round 2 implements the lifter's side, and M1-T6 brings its tests and documents in line with the rule.

## Summary

"Can run at the same time as" lists the tasks with no dependency on this one either way. RUNBOOK §2's limit decides how many actually run: at most two builder, builder-trusted or test-writer sessions at once in M1. Reviews and triage run alongside them. The order that respects the limit is under "Order" below.

| Id | Tag | Role | Depends on (merged) | Can run at the same time as |
|---|---|---|---|---|
| M1-T1a | trusted | builder-trusted | — | T3, T4a, T4b, T5a, T5b, T8, T10a, T10b, F1–F5 |
| M1-T1b | untrusted | builder | T1a | T3, T4a, T4b, T5a, T5b, T8, T10a, T10b, F1–F5 |
| M1-T1c | untrusted | builder | T1b | every task except T1d and T2 round 2 |
| M1-T1d | trusted | builder-trusted | T1c (the order is forced: see the task) | every task except T1c and T2 round 2 |
| M1-T2 | trusted | builder-trusted | T1b; round 2: T1d | T3, T4a, T4b, T5a, T5b, T6, T7a, T8, T10a, T10b, F1–F5 |
| M1-T2b | untrusted | builder | T2, T10b | T3, T4a, T4b, T5a, T5b, T6, T7a, T8, F1–F5 |
| M1-T3 | trusted | builder-trusted | — | T1a, T1b, T2, T2b, T4a, T5a, T7a, T8, T10a, T10b, F1, F2, F3, F5 |
| M1-T4a | untrusted | builder | — | T1a, T1b, T2, T2b, T3, T5a, T10a, T10b, F1–F5 |
| M1-T4b | trusted | builder-trusted | T3, T4a | T1a, T1b, T2, T2b, T5a, T7a, T8, T10a, T10b, F1–F5 |
| M1-T5a | untrusted | builder | — | T1a, T1b, T2, T2b, T3, T4a, T4b, T6, T6b, T7a, T7b, T8, T10a, T10b, F2–F5 |
| M1-T5b | untrusted | builder | T3, T4b, T5a, T8 | T1a, T1b, T2, T2b, T6, T6b, T7a, T7b, T10a, T10b, F1–F5 |
| M1-T6 | trusted | builder-trusted | T1b, T3, T4b | T2, T2b, T5a, T5b, T7a, T8, T10a, T10b, F1–F5 |
| M1-T6b | untrusted | builder | T2b, T6 | T5a, T5b, T7a, T8, F1–F5 |
| M1-T7a | untrusted | builder | T1b, T4a | T2, T2b, T3, T4b, T5a, T5b, T6, T6b, T8, T10a, T10b, F1–F5 |
| M1-T7b | untrusted | builder | T6b, T7a, T8 | T5a, T5b, F1–F5 |
| M1-T7c | untrusted | builder | T5b, T7b | T10c, F1–F5 |
| M1-T8 | untrusted | builder | T4a | T1a, T1b, T2, T2b, T3, T4b, T5a, T6, T6b, T7a, T10a, T10b, F1–F5 |
| M1-T9 | untrusted | builder | T7c | T10c, F1–F5 |
| M1-T10a | untrusted | builder | — | T1a, T1b, T2, T3, T4a, T4b, T5a, T5b, T6, T7a, T8, F1, F4 |
| M1-T10b | untrusted | builder | T10a | T1a, T1b, T2, T3, T4a, T4b, T5a, T5b, T6, T7a, T8, F1, F4, F5 |
| M1-T10c | untrusted | builder | T10b, F1, F2, F3 (so after T5b and T7b, which those merge after) | T7c, T9, F4, F5 |
| M1-F1 | untrusted | test-writer | T5a; merges after T5b | every task except T5a and T10c |
| M1-F2 | untrusted | test-writer | T10a, T10b; merges after T7b | every task except T10a, T10b and T10c |
| M1-F3 | untrusted | test-writer | T10a, T10b; merges after T7b | every task except T10a, T10b and T10c |
| M1-F4 | untrusted | test-writer | T3 | every task except T3 |
| M1-F5 | untrusted | test-writer | T10a | every task except T10a |
| M1-S1 | untrusted | triage | every task above | — |
| M1-S2 | untrusted | triage | S1 | — |
| M1-S3 | untrusted | architect | S2 | — (first step of `M2-plan`) |

Tracks, for orientation: **IR and lifter** T1a → T1b → T2 (round 1) → T1c → T1d → T2 (round 2) → T2b. **Runtime** T3 → T4b → T6 (T6 also needs T1b). **Formats** T4a, T5a, T10a → T10b. **Harness** T8, T7a → T5b; then T2b + T6 → T6b → T7b → T7c → T9. **Test writer** F1 after T5a; F2, F3 after T10b; F4 after T3; F5 after T10a. **Close** T10c after F1–F3, then S1 → S2 → S3.

---

## M1-T1a · [trusted] · builder-trusted — `docs/ir-spec.md`, schema `achates-ir/0.1`

Read PLAN §1.2, §3.1, §3.3, §4 (D10, D12), §6.1–§6.3, §7 ("Other reason codes"), and `docs/value-format.md` §3.

- Write `docs/ir-spec.md`, the authority for `achates-ir/0.1`. PLAN §6.1's example is only an illustration. It covers:
  - the document (the schema string, one entry per method);
  - the method: id `pkg.Class#name(desc)`, the compiler, parameters and return with `nullable`/`unsigned` flags (false for Java, D12), locals with type and debug name, body, source lines;
  - types, places, expressions, statements, the explicit checks of PLAN §6.1, and metadata.
- **The M1 subset, exactly.** It includes:
  - int and long constants;
  - local loads and stores;
  - the int/long arithmetic, bitwise, shift and `i2l`/`l2i` operations;
  - the D10 boundary conversions: `Z` parameters enter the body as `JInt` through `Java.ofBool`, and a `Z` return leaves through `Java.toBool`;
  - `check.divisor` before `idiv irem ldiv lrem`;
  - `return`.
- **Later constructs:** name them and reserve their keys: fields, arrays, calls, `if`, `switch`, `loop`, `break`, `continue`, `throw`, and the other three checks. The milestone that adds a construct fixes its shape in this file. A change that makes a valid M1 document invalid, or changes its meaning, changes the schema version.
- **Order of effects.** Statement order is the order in which the JVM executes effects and checks. An expression has no effect. Say which nodes can throw, and require that no throw can move ahead of an earlier one. For example, in `a / b + c / d` the check of `b` comes before the check of `d`.
- **Methods outside the subset.** Say how the IR records a method the lifter refuses: no partial body, but a record with a reason code (`UNSUPPORTED_INSN:<op>` and the others of PLAN §7), the bytecode offset and the source line. Refusal is per method. The M2 structurer and the M3 checker report through the same record.
- **Canonical bytes.** Key order; which numbers are strings (PLAN §6.1 spells longs as decimal strings; say whether ints are too); no floats; whitespace; a final `\n`. `achates extract` run twice must give identical bytes (PLAN §1.2).
- **Validator rules** for M1-T1b: the static conditions a valid document meets. For example: every local is declared once with one type; operand widths match the operation; every division is preceded by its `check.divisor` on the same operand; `Z` appears only at boundaries; ids are well formed.
- **Examples:** one JSON example per M1 node kind. Add the IR of `add(II)I`, of a method with two divisions, and of a method with a `boolean` parameter and return. Write them from the JVMS, not from a fixture. M1-T1b turns them into tests.
- Request review in `docs/reviews/M1-T1a.md` (`status: requested`). This path is outside the reviewed paths, so the file is what triggers the review. The reviewer's question: can a lifter that follows this spec produce IR whose meaning differs from the bytecode (an exception thrown in the wrong order, the wrong width, a boolean read as a full int)?

Acceptance:
```
grep -q 'achates-ir/0.1' docs/ir-spec.md && grep -q '^status: requested' docs/reviews/M1-T1a.md
make gate
```

## M1-T1b · [untrusted] · builder — IR records, JSON, validator, `validate-ir`, `bin/achates`

Read `docs/ir-spec.md` (M1-T1a), PLAN §1.2, §6.1, §6.5, `docs/notes/gradle-layout.md`.

- `frontend/ir`:
  - Java records and sealed interfaces for every node `docs/ir-spec.md` defines. Reserved nodes may wait for their milestone.
  - A Jackson reader, and a writer that produces the spec's canonical bytes.
  - A JSON Schema for `achates-ir/0.1` as a resource. Where the schema and the spec differ, the spec wins; a test checks every spec example against both.
- **Validator:** the schema plus the spec's semantic rules. Each error names the method id and a JSON pointer.
- `achates validate-ir <ir.json>`: exits 0 when the document is valid; otherwise it prints the errors and exits non-zero.
- `bin/achates`, moved here from M1-T7: a launcher that runs the CLI from `./gradlew -q :frontend:cli:installDist` and rebuilds it when it is stale. It works from any directory in the checkout. `ops/image/achates-run-agent` already puts `bin/` on PATH.
- `fast` tests:
  - every example in `docs/ir-spec.md` parses, validates and re-serializes to identical bytes;
  - one invalid document per validator rule fails with that rule's message.

  Keep the examples as files under `frontend/ir/src/test/resources/ir/{valid,invalid}/`.

Acceptance:
```
./gradlew -q :frontend:ir:test
for f in frontend/ir/src/test/resources/ir/valid/*.json; do achates validate-ir "$f" || echo "FAIL $f"; done      # prints no FAIL
for f in frontend/ir/src/test/resources/ir/invalid/*.json; do ! achates validate-ir "$f" >/dev/null 2>&1 || echo "FAIL $f"; done
make gate
```

## M1-T1c · [untrusted] · builder — `frontend/ir`: the depth rule V-SYN-4 and two defects

Read decision "IR expression depth" in `docs/decisions.md`. Items 1, 2 and 4 are the rule. This task implements it before `docs/ir-spec.md` states it (see "Order" below), so until M1-T1d merges, the decision is the authority. Also read `git show M1-T2:docs/notes/ir-deep-trees.md` (the four defects, measured), `git show M1-T2:tests/fixtures/review/M1-T2/Deep.java`, and `docs/ir-spec.md` sections 9 and 10.

- **V-SYN-4:**
  - (a) Every statement's `value` or `divisor` has depth at most 64 (depth as the decision defines it). Report one error for each deeper one, at that member's pointer.
  - (b) The reader refuses a text whose objects and arrays nest deeper than 256 levels. It reports V-SYN-4 alone, with method `-`, the way V-SYN-1 is reported, and reads no further. Jackson's streaming limit may do the check, as long as the caller gets a V-SYN-4 error and never an exception.
  - `achates validate-ir` reports V-SYN-4 as it reports V-SYN-1.
  - The JSON Schema cannot state a depth, so V-SYN-4 is not one of the shape rules in `InvalidDocumentsTest`.
- **Defect 2.** A `JsonProcessingException` without a location gives an error without a position, never a `NullPointerException`.
- **Defect 4.** A JSON pointer is built when an error is reported, not at every step, so memory is linear in the depth.
- **Defects 1 and 3** are closed by the bound. Jackson's limit becomes 256, and because (b) stops the text first, the reader, `IrReader` and the validator recurse at most 256 levels. Records built in memory can be deeper than any valid document. For those, `IrWriter.write` and any other walk over `Ir` records either handle any depth without recursion, or check the depth first without recursing and throw a documented exception that names V-SYN-4 and the method. No input gives a `StackOverflowError`. Write down which you chose in a new `docs/notes/ir-depth.md`.
- **Fast tests:**
  - depth 64 is valid, and 65 is V-SYN-4 at the right pointer: in `assign`, in `check.divisor` and in `return`; deep on the left and on the right of a `binop`; a chain of `unop` or `conv`;
  - a text nested exactly 256 levels is read and judged by the other rules; 257 levels is V-SYN-4 alone; 100,000 nested `[` is V-SYN-4, in time linear in the input and in bounded memory;
  - M1-T2's round-1 case: a document whose `return` is 1,000 and 30,000 deep, as records and as text, gives V-SYN-4 or the documented exception, never another exception;
  - the validator at the bound, on a thread with a small stack (for example 256 KiB), to show the margin.
- **Order: this task merges before M1-T1d.** No role may commit both `docs/ir-spec.md` and `frontend/ir/**` (`agents/paths.toml`). The fast tests pin the table of section 10: 27 rules, 44 patches, one invalid file for each rule. M1-T1d adds the V-SYN-4 row, without a patch, after this task. So write the tests that are tied to the spec so that they pass both with today's table and with the row added. One way: write V-SYN-4's cases by hand, as V-SYN-1's byte-level cases are. Then check that every rule of the table has a file, and that every file's rule is a rule of the table or V-SYN-4. Once the row is in, that second check is equality again.
- Nothing on main writes an expression deeper than 14 (`docs/notes/ir-depth-lean.md`), so enforcing the rule before the spec states it breaks nothing.

Acceptance:
```
./gradlew -q :frontend:ir:test
head -c 100000 /dev/zero | tr '\0' '[' > /tmp/m1-deep.json && ! achates validate-ir /tmp/m1-deep.json > /tmp/m1-deep.out 2>&1 && grep -q ': V-SYN-4 ' /tmp/m1-deep.out
make gate
```

## M1-T1d · [trusted] · builder-trusted — `docs/ir-spec.md`: the depth rule

Read decision "IR expression depth", `docs/ir-spec.md`, `git show M1-T2:docs/reviews/M1-T2.md`, and what M1-T1c built (`docs/notes/ir-depth.md`). Start after M1-T1c has merged.

- Write items 1 to 5 of the decision into the spec:
  - section 3: a new 3.4 "Depth", with the definition and N = 64;
  - section 6: a new L13 after L12 (item 3). It says where the stores go relative to L4's check, and why they are sound (L3's reason for an earlier store);
  - section 9: the reader's bound of 256 levels (item 4 (b)), next to "a reader accepts any document…";
  - section 10: the V-SYN-4 row, after V-SYN-3. Write its "Violation" cell as prose with no backticks: M1-T1a's `Canon.java` and `frontend/ir`'s `SpecDoc` read every backticked span in that column as a patch. The sentence after the table names V-SYN-1 and V-SYN-4 as the rules whose violations are files;
  - section 0: the exception to the versioning rule, and why (item 5).
- **Do not edit L3 or section 2.5.** M1-T2 changed both on its branch, and in round 2 it rewrites its own L3 sentence to name L13. L13 says that its temporaries are named and counted with L3's.
- No new example in section 11: the examples are test resources of `frontend/ir` and of the M1-T1a review.
- Request review in `docs/reviews/M1-T1d.md` (`status: requested`). The reviewer's questions:
  - Can a lifter that follows L13 write IR whose meaning differs from the bytecode? For example, a store that moves across a check, that reads a local after it changed, or that V-DIV-1 does not see.
  - Can a valid document be one that a reader refuses? The bound is 70 levels against 256.
  - Can a method still be refused, or make the tool fail, because of its depth?

Acceptance:
```
grep -q 'V-SYN-4' docs/ir-spec.md && grep -q '^status: requested' docs/reviews/M1-T1d.md
./gradlew -q :frontend:ir:test && bash tests/fixtures/review/M1-T1a/run.sh .
make gate
```

## M1-T2 · [trusted] · builder-trusted — ASM lifter

Read PLAN §3.1, §3.3, §4 (D5, D10), §6.1; `docs/ir-spec.md`; JVMS §2.11, §4.10.1 (StackMapTable) and §6.5 for each M1 instruction; the ASM user guide (tree and analysis packages).

- `frontend/lift`, the first trusted Gradle module. It needs only `build.gradle.kts`, the slot M0-T2 left.
- **Stack elimination** into the IR, keeping the JVM's order of effects and checks (`docs/ir-spec.md`). Every stack instruction of PLAN §3.1 (`pop` … `swap`) is eliminated generically. Test the ones `javac` emits in straight-line code (`dup`, `dup2`) on compiled classes. Test the others on classes assembled with ASM's `ClassWriter` inside the unit tests.
- **Types:** the types of locals and stack slots come from `Analyzer` with `SimpleVerifier`, cross-checked against the StackMapTable wherever a frame exists. A disagreement refuses the method.
  - M1's straight-line methods have no frames, so test the cross-check directly on a compiled class with branches. M2 relies on it.
  - A slot reused for another type is another local (`LocalsSlotReuse` in the catalog).
  - Names come from the LocalVariableTable (`-g`), with fallback names when it is absent.
- `check.divisor` before every `idiv irem ldiv lrem`; `Java.ofBool`/`Java.toBool` at `Z` boundaries (D10).
- **Refusal:** everything outside the M1 subset is refused per method, with the record, reason code and offset that `docs/ir-spec.md` defines. That includes branches, calls (also `Object.<init>` in constructors), fields, arrays, handlers, `float`/`double`, `jsr`/`ret` and `invokedynamic`. Never partial IR.
- **Metadata:** the method id and the source lines. The compiler is given by the caller, never guessed.
- **API:** an entry point the CLI (M1-T2b) calls, from a classpath and entry ids to an IR document. The output is deterministic.
- `fast` tests on classes compiled from the module's own test sources, not fixtures: every M1 instruction; two divisions in one expression; `boolean` in and out; `wide` loads, stores and `iinc` (`i += 200` compiles to `iinc_w`); slot reuse; refused methods.
- Request review. `plan/M1.md`'s question for the reviewer: which operand values make the lifter's type reconstruction wrong?

Acceptance:
```
./gradlew -q :frontend:lift:test
make gate
```

### M1-T2 round 2 (decision "IR expression depth")

Round 1 was rejected on `Deep.java` `sum1000` (`docs/reviews/M1-T2.md`). The fix is the depth rule: the lifter stores subtrees so that no expression is deeper than 64. It is not a `frontend/ir` that reads trees of any depth. Round 2 starts after M1-T1d has merged. Its steps, in order:

1. **Reviewer, on branch `M1-T2`, before the builder's work.** `Deep.java` and `CopyBound.java` pin shapes written before L13: `sum500` and `sum1000` as one `return` of a left-nested chain, and `CopyBound` trees 128 and 129 deep. Bring `tools/Drive.java`'s `deep` and `copybound` modes and `README.md` in line with the spec on main (L13, V-SYN-4), so that the gate on the branch judges the new lifter by the amended spec. This follows a change of the spec, not a disagreement between builder and reviewer. Commit without a verdict; `docs/reviews/M1-T2.md` stays `rejected (round 1)`.
2. **Builder-trusted:**
   - merge main (M1-T1c's `frontend/ir`, M1-T1d's spec);
   - implement L13 in the translator;
   - in `docs/ir-spec.md`, rewrite your own L3 sentence, "exactly L3, plus one earlier store", so that it names the store of that paragraph and those of L13. Drop "`javac` does not reach the bound", which the review found false (`CopyBound.java`);
   - tests:
     - every expression in every document the lifter writes is at most 64 deep, the document is valid, and it agrees with the JVM: random programs, `DeepTest` up to 30,000 terms, and an assembled chain of about 65,000 `ineg`;
     - L13's stores come before L4's check when the divisor is the deep operand;
     - `whenTheIrModuleAcceptsTheDepthTheLifterLiftsIt` is replaced;
   - in `docs/notes/ir-deep-trees.md`, say which of its proposals the decision took;
   - in `STATUS.md`, remove the "Blockers" line on `frontend/ir` and the review's round-1 "Findings" line on it: the decision and M1-T1c close both;
   - run `make gate`, then write `status: requested (round 2)` in `docs/reviews/M1-T2.md`.
3. **Reviewer, round 2.**

Acceptance: as above, and `tests/fixtures/review/M1-T2/run.sh` passes.

## M1-T2b · [untrusted] · builder — `achates extract`, golden IR, determinism

Read PLAN §6.5, §9.1 (check 5), §10.3, §11.6 ("Updating a golden"); `docs/fixture-format.md`; the fixture listing of M1-T10b.

- **`achates extract --classpath <dirs|jars> --entry '<Class#method(desc)>'... [--closure] [--unstructured] --out ir.json`** (PLAN §6.5):
  - takes the compiler as an option or from M1-T10b's build directory, never by guessing;
  - validates its output with M1-T1b's validator before writing it;
  - `--closure` and `--unstructured` fail with "from M2".
- **Golden IR:**
  - For every active fixture (M1-T10b's milestone rule) and each built compiler, extract the judged methods and compare them with the golden under `tests/fixtures/expected/`. Choose the layout and document it in `docs/testing.md` §3.
  - A difference fails the step.
  - A missing golden fails for a fixture of an earlier milestone. For a fixture of the current milestone it is listed without failing, until that milestone's S1 step commits the goldens (decision M1-plan).
  - `--update` writes goldens. Triage uses it (M1-S1), and so does a trusted task whose change is meant to alter goldens (the reviewer confirms, PLAN §11.6).
- **Determinism check:** extract every active fixture twice and `cmp` the results (PLAN §1.2).
- Gate and t0 steps as in the table at the top.

Acceptance:
```
d=$(mktemp -d) && printf 'package p;\npublic class A { public static int add(int a, int b) { return a + b; } public static long q(long a, long b) { return a / b; } }\n' > "$d/A.java" \
  && javac -g --release 21 -d "$d" "$d/A.java" \
  && achates extract --classpath "$d" --entry 'p.A#add(II)I' --entry 'p.A#q(JJ)J' --out /tmp/m1-a.json \
  && achates extract --classpath "$d" --entry 'p.A#add(II)I' --entry 'p.A#q(JJ)J' --out /tmp/m1-b.json \
  && cmp /tmp/m1-a.json /tmp/m1-b.json && achates validate-ir /tmp/m1-a.json
make gate
```

## M1-T3 · [trusted] · builder-trusted — `AchatesExec`: int/long operations, booleans, `JResult`, `JExn`

Read PLAN §1.4, §4 (D1, D2, D7, D10, D11), §8; D1, D2 and D3 in `docs/decisions.md`; `docs/notes/lean-bitvec.md`, `partial-fixpoint.md`, `jstep.md`; `docs/reviews/M0-T4.md`, `M0-T5.md`.

- Modules under `lean/AchatesExec/Java/` (PLAN §5: `Prim`, `Conv`, `Bool`, `Result`, `Exn`; `Array` and `Obj` come in M3 and M4). Each one is imported by `lean/AchatesExec.lean`; the review fixture `tests/fixtures/review/M0-T3b/RootImportsAllModules.lean` checks this in the gate.
- **Scalars** per D1: `JInt := BitVec 32`, `JLong := BitVec 64`. `JByte`, `JShort` and `JChar` may be defined as types only; their operations and `i2b`/`i2s`/`i2c` come with M3-T2 and M3's exhaustive conformance.
- **Operations**, following D1's four rules (mask shift counts; test the divisor first; conversions as compositions; the "never use" list):
  - int: `iadd isub imul ineg idiv irem`, `iand ior ixor`, `ishl ishr iushr`;
  - long: `ladd lsub lmul lneg ldiv lrem`, `land lor lxor`, `lshl lshr lushr` (long shifts take an int count);
  - `i2l`, `l2i`, and whatever `iinc` needs beyond `iadd` of a sign-extended constant.
  - Division and remainder throw `ArithmeticException` through `JResult`. How `check.divisor` and the division appear in the emitted Lean is fixed with the emitter (M1-T6) in `docs/naming.md`; proofs must be able to see the check (PLAN §6.1).
- `Java.ofBool : Bool → JInt` (0 or 1) and `Java.toBool : JInt → Bool` (the low bit), per D10.
- **`JResult`** from D2: `ok | throw | div`, `Monad`, `LawfulMonad`, and the `Lean.Order` instances with `div` at the bottom. It must compile under the package option `autoImplicit = false`. `Spikes/D2.lean` does not (101 errors); declare `universe u` and `variable {α : Type u}` as `D3.lean` does (D3, "What follows").
- **`JExn`** per D11: the class name plus the superclass chain, and the twelve predefined JDK exception classes with their chains. M1 throws only `ArithmeticException`. The constructors and the conformance of the chains come in M4.
- **The silent fallback bottom** (D2 "What follows"; `tests/fixtures/review/M0-T5/Fallback.lean`). Add a module under `lean/AchatesProof/` with two things:
  - `spin_div`: a loop over `AchatesExec`'s `JResult` that never ends is provably `div`;
  - a reusable check in the style of the fixture's `#assert_uses`, which fails when a `partial_fixpoint` definition's elaborated value does not use `JResult`'s `CCPO` instance.

  M1 emits no loops. M2-T3 runs the check on every generated loop, and M1-T6b builds `AchatesProof` in the gate.
- `AchatesExec` holds definitions only (D7). Value checks belong in `AchatesProof`, or wait for conformance (M1-T5b).
- **`docs/naming.md`**, a new file, section "Runtime": each definition's Lean name and type, one line each, with the JVMS instruction it implements. The test writer may not read `lean/AchatesExec`, so this section is its reference for conformance (M1-F1) and for mutant entries (M1-F4). M1-T6 adds the generated-code sections.
- Request review.

Acceptance:
```
cd lean && lake build AchatesExec && lake build AchatesProof
bash scripts/exec-keywords.sh && grep -q 'ofBool' docs/naming.md
make gate
```

## M1-T4a · [untrusted] · builder — value format for M1, Java codec, test vectors

Read PLAN §4 (D9, D10, D11, D13), §9.2; `docs/value-format.md`; D1's rule that "threw" is out of band (`docs/notes/lean-bitvec.md`).

- **Fill `docs/value-format.md`** for `int`, `long`, `boolean`, exception classes and outcome lines:
  - confirm or change the spellings in section 3;
  - settle the open items of section 1 (how the method id travels, per line or per call), section 6 for M1 (no written parameters), section 7 (`StackOverflowError`/`OutOfMemoryError`) and section 8 (the keys for `div` and `timeout`, and how "both diverge" is recorded);
  - an outcome kind is never a value of the result type.
- **Java codec** in a module the runners, the generator and the conformance harness can all use (for example `frontend/value`):
  - decoding is type-directed;
  - a value out of range is an error, never wrapped;
  - equal values are written as identical bytes.
- **Test vectors** in `tests/values/achates-value-0.1.ndjson`: typed lines, valid and invalid. They cover the edge values of each M1 type (0, ±1, `MIN`, `MAX`, and for `long` 2^53 ± 1), each outcome kind, and each documented error. The Lean bridge (M1-T4b) must pass the same file; M1-T5b runs that round trip in the gate.
- Record the version and any change to a fixed item in `docs/decisions.md` (`docs/value-format.md` §10).

Acceptance (the codec's tests read every vector: valid lines round-trip byte for byte, invalid lines fail with the documented error):
```
./gradlew -q test && test -s tests/values/achates-value-0.1.ndjson
make gate
```
In `docs/value-format.md`, no item of sections 1, 3, 7 or 8 that M1 uses is still marked open.

## M1-T4b · [trusted] · builder-trusted — `lean/AchatesExec/Bridge/Json.lean`

Read `docs/value-format.md` (M1-T4a), PLAN §4 (D7, D9), §5; decision M1-plan (why the bridge stays in `AchatesExec`).

- A reader and a writer for the M1 part of `docs/value-format.md`:
  - decode an input line against the method's parameter types (`JInt`, `JLong`, `Bool`);
  - encode an outcome (`JResult` of the return type) as `ok`, `throw` (the class name from `JExn`) or `div`;
  - out-of-range values and malformed lines are errors, never wrapped or guessed;
  - the output is canonical.
- **Imports `Init` (and `Std` if needed) only, not the `Lean` package.** Its JSON library would link the compiler into every model executable and put a large library into the trusted base; the value subset is small.
- Imported by `lean/AchatesExec.lean`.
- **Checks:**
  - a few `#guard`s over vectors, in `AchatesProof`;
  - a scratch executable outside the repository (as D1 did) that round-trips every valid line of `tests/values/achates-value-0.1.ndjson` byte for byte and rejects every invalid one; record the run in `docs/notes/value-bridge.md`.

  M1-T5b puts the same round trip in the gate.
- Request review.

Acceptance:
```
cd lean && lake build AchatesExec && lake build AchatesProof
make gate
```

## M1-T5a · [untrusted] · builder — conformance case format

Read PLAN §9.2, §10.2; `tests/fixtures/CATALOG.md` §6; `docs/value-format.md` §3 (values in case files use its spelling).

- **`docs/conformance-format.md`**, how a case file `conformance/cases/<stem>.<ext>` gives:
  - the operation (a JVM mnemonic, or `ofBool`/`toBool`);
  - the operand types;
  - the edge values;
  - the exhaustive domains (per operand);
  - explicit corner rows;
  - immediate operands (values encoded in the instruction, such as `iinc`'s constant), kept apart from stack operands.

  It also says which parts each profile uses (PLAN §10.2). A case file holds no expected results, because the JVM computes them. An unknown stem, operation or type is an error.
- A reader for the format, and `achates conformance --check-cases [files]`, which lints case files. M1-F1 runs it.
- Test with case files under the module's test resources, not under `conformance/cases/` (the test writer's).

Acceptance:
```
test -s docs/conformance-format.md && ./gradlew -q test && achates conformance --check-cases
make gate
```

## M1-T5b · [untrusted] · builder — conformance harness

Read PLAN §9.2, §10.2, §10.3, D1, D8, D13; `docs/conformance-format.md`, `docs/naming.md` ("Runtime"); `docs/reviews/M0-T4.md` (question 5 and "One limit").

- **Ground truth:** a JVM program runs each operation with the instruction itself, never a Java re-implementation of the rule:
  - compiled Java where the language has the operation;
  - a class generated with ASM where it has none, for example `toBool` of values other than 0 and 1 (JVMS `ireturn` narrows in a `boolean` method), or `iinc` with each immediate delta.

  Ground truth is cached per JDK version, operation and input set (PLAN §10.3 item 2).
- **Lean side:** `lean/Conformance/Main.lean` with a `lean_exe` in `lean/lakefile.toml`, built natively. It runs in batches, reads and writes `docs/value-format.md` through `Bridge/Json.lean`, and maps each operation to its `AchatesExec` definition by `docs/naming.md`.
- **Comparator:** row by row. "Threw" is its own field. A checksum may be printed as well, never instead of the rows: a fold cannot be injective (`docs/reviews/M0-T4.md`).
- **Model-side wall time** per case, from the first run, kept in the result. M7 then has measured numbers (`docs/reviews/M0-T4.md`, question 5).
- **Profiles** (PLAN §10.2):
  - smoke: the edge values and corner rows of the case files;
  - quick: adds the exhaustive domains and 200 random rows per operation, with a fixed seed;
  - deep: 100k random rows per operation, with varied seeds.

  Random operands come from M1-T8's input generator and are drawn both from the edge lists and from uniform 32- and 64-bit values (D1, "What follows").
- **Timeouts** per D13 on both sides. A timeout is never a pass.
- **`achates conformance --ops all|<op> [--jdk] --profile smoke|quick|deep`**, memoized (D8). The key covers the case file, the `AchatesExec` sources, the input set, the profile, and the JDK and Lean versions. `--affected` comes with M1-T7c.
- **Value vectors:** a mode of the Lean runner that round-trips `tests/values/achates-value-0.1.ndjson`; it runs in the gate with conformance.
- An operation with no case file yet is listed, not failed. Until M1-F1's case files land, test with your own under the test resources.
- Gate and deep steps as in the table at the top.

Acceptance:
```
achates conformance --ops all --profile quick      # 0 mismatches over the case files on main
make gate && make gate                              # the second run ≤ 30 s
```
Also, in a scratch copy outside the worktree, change the count mask of `Java.ishl` to 63. `achates conformance --ops ishl --profile smoke` must then report mismatches, which shows the harness can fail. Record it in the task's STATUS line.

## M1-T6 · [trusted] · builder-trusted — emitter for straight-line code

Read PLAN §4 (D2, D7, D10), §6.3; `docs/ir-spec.md`, `docs/naming.md` ("Runtime"); D2, D3 (item 4 and "What follows"); `docs/reviews/M0-T5.md` (`Fallback.lean`) and `docs/reviews/M0-T6.md`; decision M1-plan (join points).

- `frontend/emit`, from IR (M1-T1b's records) to Lean, per PLAN §6.3:
  - `Funs.lean`;
  - `Bridge.lean`;
  - `Main.lean`: a registry from method id to decoding the arguments, calling the method and encoding the outcome, through `Bridge/Json.lean`;
  - `Types.lean` and `Consts.lean`, empty in M1;
  - no `JdkExternal_Template.lean` in M1. When one exists, a user copy is never overwritten.
- `docs/naming.md`: generated names (`Class.method`, an overload suffix from the descriptor, and `Class.method.loop<id>` reserved for M2), the module layout, and the registry protocol `achates run` (M1-T7b) uses.
- **Carried from M0:**
  - every emitted function's result type is written as `JResult (…)`: never a `def` synonym, never a product of results (`Fallback.lean`);
  - `let` for total steps and `←` only for fallible ones, never `← pure` or `← .ok` (the second `jstep` shape in the M0-T6 review);
  - `set_option maxRecDepth` in generated files (D2, D3);
  - generated modules import only `AchatesExec`, and contain no theorem, no `decide`/`simp` obligation, and none of `sorry`, `axiom`, `implemented_by`, `unsafe` (D7).
- **Deterministic:** the same IR gives the same bytes. Methods the IR records as refused are not emitted, and the output lists them.
- **Tests:**
  - unit tests on the IR examples of `docs/ir-spec.md`, and on M1-T2's output if it is on main;
  - one test builds the generated code against `lean/` in a scratch Lake package and runs one method, including one that throws.
- Request review. `plan/M1.md`'s reviewer scope includes the emitter.
- **Depth (decision "IR expression depth", added after the review request), before M1-T6 merges.** No emitter code changes. The emitter validates its input, so V-SYN-4 reaches it through M1-T1c, and it does not need the bound to be correct. Its tests and documents change:
  - `ScaleTest` builds an expression 900 deep and a chain of 600 divisions, which V-SYN-4 refuses. Make both trees at most 64 deep, spreading the divisions over statements.
  - In `docs/naming.md` "Generated code", say that `maxRecDepth 16384` is for long bodies, and that expressions are at most 64 deep, which Lean elaborates at its default option (`docs/notes/ir-depth-lean.md`).
  - Update `docs/notes/emitter.md` "Limits".
  - Remove M1-T6's "Findings" line on the `frontend/ir` `NullPointerException`: M1-T1c closes it.

  These changes hold before and after M1-T1c merges. If the reviewer has already given a verdict, the reviewer confirms them: `frontend/emit` is a reviewed path.

Acceptance:
```
./gradlew -q :frontend:emit:test
make gate
```

## M1-T6b · [untrusted] · builder — `achates lean`, golden Lean, build of generated code

Read PLAN §6.3, §6.5, §9.1 (check 5), D7, D8; `docs/naming.md`; M1-T2b's golden layout.

- **`achates lean <ir.json> [--manifest <m.json>] --out <dir> [--split-files]`.** M1 has no checker, so without `--manifest` it emits every method the IR does not record as refused, and says so. M3-T4 makes the manifest required (`plan/M3.md`, "Carried").
- **Generated package:** for the active fixtures under each built compiler, one Lake package under the build directory. It requires `Achates` from `lean/` and builds `Main` natively; `achates run` (M1-T7b) uses that executable. Use lake's incremental build, and memoize the rest (D8).
- **Gate steps:**
  - "build of generated code", with a check that generated files import only `AchatesExec` and contain none of `sorry`, `axiom`, `implemented_by`, `unsafe`;
  - `achates lean` run twice and compared, added to the determinism step;
  - golden Lean next to golden IR, with the same missing-golden rule;
  - `lake build AchatesProof`, for M1-T3's order-instance checks.
- **t0:** golden Lean joins M1-T2b's goldens step.

Acceptance (with the scratch class of M1-T2b):
```
achates lean /tmp/m1-a.json --out /tmp/m1-l1 && achates lean /tmp/m1-a.json --out /tmp/m1-l2 && diff -r /tmp/m1-l1 /tmp/m1-l2
make gate
```

## M1-T7a · [untrusted] · builder — `achates jvm-run`, warm NDJSON server

Read PLAN §6.5, §9.2, §10.3 (items 2 and 6), D13; `docs/value-format.md`.

- `frontend/jvmrun`: `achates jvm-run --classpath <...> --method <id> --inputs in.ndjson [--timeout ms]` writes one outcome line per input line (`docs/value-format.md`).
  - A warm server JVM is reused across calls: one per classpath content hash, with a fresh class loader per class set.
  - M1 has static methods only. Instance methods and Objenesis come in M3–M4. `--heap-check` fails with "from M3".
- **D13:** a per-call timeout, 2 s by default. A call past it is reported as a timeout, and the server recovers: a stuck thread cannot be stopped, so restart the worker.
- `StackOverflowError` and `OutOfMemoryError` are handled as `docs/value-format.md` §7 says.
- **Cached ground truth** (PLAN §10.3 item 2), keyed by the class-file hash, method id, input set and JDK version.
- `fast` tests on compiled test classes: `int`, `long` and `boolean` methods; `ArithmeticException`; a loop that never ends (timeout); a `StackOverflowError`.

Acceptance:
```
./gradlew -q :frontend:jvmrun:test
```
Also: on the scratch class of M1-T2b, with an input file of three lines in the `docs/value-format.md` spelling, `achates jvm-run` prints three outcome lines, one of them the `ArithmeticException` of `q` with a zero divisor. Then `make gate`.

## M1-T7b · [untrusted] · builder — `achates run`, memoized `achates diff`

Read PLAN §6.5, §9.2, §10.1–§10.3, D8, D13; `docs/naming.md` (registry); `docs/value-format.md`.

- **`achates run --lean-exe <exe> --method <id> --inputs in.ndjson [--timeout ms]`:** the generated `Main` (M1-T6b), run in batches with a per-call timeout (D13). The output format is the same as `jvm-run`'s. A timed-out call must not hide the outcomes of the rest of the batch.
- **`achates diff --method <id|all> --profile smoke|quick|deep`** runs the model and the JVM on the same inputs and compares them:
  - **what:** every judged `ACCEPT` method of the active fixtures under each built compiler, plus the generated programs;
  - **inputs:** from M1-T8's type-directed generator, edge values first, plus the method's pinned regression inputs from `corpora/` when present;
  - **comparison:** jvm-run against run, row by row: return value, updated parameters (none in M1), exception class. `docs/promise/same-behavior.md` is a draft until M3 and changes nothing here;
  - **timeouts:** a timeout is a mismatch. A JVM timeout paired with a model `div` is recorded as "both diverge", also a mismatch to investigate (D13).
- **Report:** each mismatch with its input, and the model's and the JVM's wall time per method.
- **Memoized** (D8). The key covers the class-file hash, the generated Lean hash, the `AchatesExec` sources, the input set, the profile, and the JDK and Lean versions.
- **Generated seed set:** `achates gen` (M1-T8) with a fixed seed and about 50 programs, compiled with `javac`, diffed alongside the fixtures.
- Gate and deep steps as in the table at the top. The monitor stays off until M3-T5.

Acceptance:
```
achates diff --method all --profile quick          # 0 mismatches: fixtures on main + generated seed set
make gate && make gate                              # the second run ≤ 30 s
```
Also, in a scratch copy outside the worktree, make `Java.iadd` subtract. `achates diff` must then report mismatches on a method that adds. Record it in the task's STATUS line.

## M1-T7c · [untrusted] · builder — `achates affected`

Read PLAN §10.3 (item 3), §10.4, §6.5.

- **`achates affected --since <git-rev>`** prints what a change can affect:
  - the fixtures and generated programs whose results can change: regenerate IR and Lean for all fixtures, and select those whose IR, Lean or used runtime definitions changed (PLAN §10.3 item 3);
  - the conformance operations whose `AchatesExec` definitions changed.
- `achates diff --affected` and `achates conformance --affected` use it.
- **Steps:**
  - t0: `achates diff --affected --profile smoke`, and goldens of affected fixtures only;
  - deep: `AFFECTED=1` limits the tier;
  - `make t0` stays under 60 s from a fresh container (M0-T7's rule).

Acceptance:
```
achates affected --since HEAD~1
make t0 && make gate
```
Also, a scratch commit that changes one `AchatesExec` definition lists that operation and the fixtures that use it, and nothing else. Record it in the task's STATUS line.

## M1-T8 · [untrusted] · builder — generator v0 and type-directed inputs

Read PLAN §9.3 (item 2), §10.2; `docs/value-format.md`; D1 (operand grids).

- `generator/` (settings include it once it has a build file): `achates gen --seed <n> --count <k> --lang java --out <dir>`.
  - It writes random static methods: straight-line expressions over `int`/`long` parameters and constants, including division and remainder (so some inputs throw), shifts with any count, `i2l`/`l2i`, and the chained assignments that give `dup`/`dup2`.
  - The output compiles with `javac`, and the same seed gives the same bytes.
  - `--lang kotlin` fails with "from M2"; `--near-miss` fails with "from M4".
- **Feature histogram:** a report and a JSON file. There are no zero bins for M1's opcodes (`plan/coverage.toml` `[M1]`).
- **Type-directed input generator** in `frontend/verify`, used by `diff` and conformance. Per type (`int`, `long`, `boolean`) it gives the edge values first, then seeded random values up to the profile's counts (PLAN §10.2). Edge values: 0, ±1, ±2, powers of two and their neighbours, `MIN`, `MAX` and their neighbours, 31/32/33/63/64. D1's operand lists are a good floor.
- `fast` tests: the same seed gives the same bytes; every generated program compiles; the histogram has no zero bin.

Acceptance:
```
achates gen --seed 1 --count 50 --lang java --out /tmp/m1-g1 && achates gen --seed 1 --count 50 --lang java --out /tmp/m1-g2 && diff -r /tmp/m1-g1 /tmp/m1-g2
make gate
```

## M1-T9 · [untrusted] · builder — `docs/testing.md`, checks 1, 2 and 5

Read PLAN §9, §10; `docs/testing.md`; what M1-T2b, T5b, T6b, T7b and T7c built.

- For checks 1 (conformance), 2 (differential) and 5 (build and snapshots), write the command, the inputs, the pass condition, the output files and how to read a failure. Also fill "Oracles" for those three checks.
- Bring the §7 table to what the tiers run at the end of M1.
- `docs/runs/M1.md` is triage's (M1-S1, M1-S2).

Acceptance: every command in the three check sections runs as written. Then `make gate`.

## M1-T10a · [untrusted] · builder — fixture format v2: close M0-F2's 17 gaps

Read the `M0-F2:` lines under "Findings" in `STATUS.md`; `docs/fixture-format.md`; PLAN §3.3, §6.3, §6.4, §7, §9.2–§9.4, §11.6; `tests/fixtures/CATALOG.md`; `plan/coverage.toml`.

- For each gap, change `docs/fixture-format.md` so the format states what the evidence runner, the differential harness and the coverage rule need, or states that the form is an error. Remove each `M0-F2:` line from "Findings" once it is resolved. A gap that needs a promise-package or PLAN change stays, rewritten to say so. When the last gap is gone, remove the introductory `M0-F2:` line and the pointer line above it.
- Constraints:
  - **Never weaken PLAN §9.4** (§11.6): every reason code whose kind needs evidence other than `none` still needs that kind's passing evidence, attributed to the method it rejects.
  - **Milestone:** a field saying when a fixture becomes active. The gate runs fixtures whose milestone is at most the current one, read from the `**Milestone:**` line of `STATUS.md` or from a source you name, and lists the others.
  - **Coverage link:** a field naming the constructs an entry covers, with the tokens `plan/coverage.toml` uses (`pitfall:<name>`, `corner:<name>`, later `tricky:` and ownership rules). M1-T10c matches them.
  - **Code-to-evidence map:** one exhaustive table for every reason code of PLAN §7. A code not in it is an error. `docs/ownership.md` (M3–M4) takes the table over or points to it.
  - **Constructors, object inputs:** follow PLAN §6.3 (`this` is a written parameter) and §9.2 (inputs satisfy the manifest's assumptions). Where the answer is a comparison rule or an assumption word, point at `docs/promise/same-behavior.md` or `assumptions.md`, and file the item under "Needs a human" for the M3 promise draft (M3-T9) instead of deciding it.
  - **Input bounds:** a way to bound a fixture's inputs without changing the bytecode under test. Bounds are declared in the header, and a timeout stays a mismatch (D13).
  - **`.asm`:** state which `ACCEPT` uses and which listing features (final, abstract or interface classes, a superclass, other `ldc` constants) the format allows. The assembler is `plan/M2.md` task 7. The path `tests/fixtures/asm/` needs `agents/paths.toml` to give it to the test writer ("Needs a human").
  - **Before `achates evidence` exists:** state what lets a fixture into the suite in M1–M2: header lint, build under the wired compilers, extraction, goldens, and for `ACCEPT` the differential run. M3-T5 adds the monitor, and M3-T6 adds `achates evidence`, which rechecks every fixture.
  - **Compilers not yet wired** are listed as skipped with their milestone, never dropped silently.
- `docs/decisions.md`: an entry "Fixture format v2" with the answer to each gap in one line, and the date.
- `CATALOG.md` is the test writer's; M1-F5 and the fixture tasks bring it in line.

Acceptance:
```
grep -q '^## Fixture format v2' docs/decisions.md
grep '^- M0-F2' STATUS.md          # prints only the gaps that stay, each saying why
make gate
```

## M1-T10b · [untrusted] · builder — fixture header parser, lint and build

Read `docs/fixture-format.md` (v2), PLAN §6.4, §9.3.

- A parser for every field and rule of `docs/fixture-format.md`. Errors are reported as `<file>:<line>: <rule>`, and files are discovered as its section 1 says.
- **Commands:**
  - `achates fixtures lint [paths]`;
  - `achates fixtures build --out build/fixtures`: one directory per compiler (`build/fixtures/javac/…`), `javac --release 21 -g` from the pinned JDK, only active fixtures (milestone rule), with unwired compilers listed as `skipped (M2)`;
  - `achates fixtures list --json`: the fixtures and their entries, for M1-T2b, M1-T7b and M1-T10c.
- The lint and the build are steps in both the gate and t0.
- Test with fixture-shaped files under the module's test resources, never under `tests/fixtures/`: builders may not write fixtures.

Acceptance:
```
achates fixtures lint && achates fixtures build --out build/fixtures && achates fixtures list --json >/dev/null
make gate
```

## M1-T10c · [untrusted] · builder — coverage rule

Read PLAN §9.3 ("Coverage rule"), `plan/coverage.toml`, `docs/fixture-format.md` (v2).

- `achates coverage [--milestone M<n>]`, and the gate step, check every table of `plan/coverage.toml` up to the current milestone:
  - every listed opcode occurs in a judged method of an active fixture, under each listed compiler;
  - every listed descriptor feature and every listed construct token is covered;
  - every listed conformance operation has a case file.

  It prints what is missing and fails if anything is.
- A missing item is the test writer's. List it under "Findings" in `STATUS.md`; do not write fixtures.

Acceptance:
```
achates coverage --milestone M1
make gate
```

## M1-F1 · [untrusted] · test-writer — conformance cases

Read `docs/conformance-format.md` (M1-T5a), `docs/naming.md` ("Runtime"), PLAN §8, §9.2, §10.2, D10, JVMS §6.5 for each instruction, `CATALOG.md` §6. Do not read `lean/AchatesExec`.

- For every M1 operation, write the edge list, the exhaustive small-domain spec and the JVMS corner cases:
  - int: `iadd isub imul ineg idiv irem`, `iand ior ixor`, `ishl ishr iushr`;
  - long: `ladd lsub lmul lneg ldiv lrem`, `land lor lxor`, `lshl lshr lushr`;
  - `i2l`, `l2i`, `iinc`, and `ofBool`/`toBool` (D10).
- Corner cases to include:
  - `MIN / -1` and `MIN % -1`;
  - division and remainder by zero, also with a zero dividend;
  - shift counts 32, 33, 63, 64, 65, negative counts, and `MIN`/`MAX` as counts;
  - negative and `MIN` operands of shifts;
  - `i2l` of `MIN`; `l2i` of values above 2^31 and below −2^31;
  - the boolean boundary for values other than 0 and 1;
  - `iinc` deltas at the ends of both immediate ranges.
- No expected results: the JVM computes them. D1's operand lists (`docs/decisions.md` D1, evidence 2) are inputs you may reuse.
- Update the status column of `CATALOG.md` §6.

Acceptance:
```
achates conformance --check-cases
make gate
```
The branch merges after M1-T5b. The gate then runs the cases, and a mismatch is a finding for `STATUS.md`, never an edit to make it pass.

## M1-F2 · [untrusted] · test-writer — JVMS fixtures, `tests/fixtures/java/spec/`

Read `docs/fixture-format.md` (v2), `CATALOG.md`, PLAN §3.1, §8, §9.3, D10, the JVMS. Do not read `frontend/{lift,structure,own,emit,kotlin}` or `lean/AchatesExec`.

- One fixture per M1 instruction group and operand type, using the catalog's section 1.1–1.6 and 1.10 entries marked M1:
  - constants: `iconst_*`, `bipush`, `sipush` and `ldc` for int; `lconst_*` and `ldc2_w` for long; inlined `static final` compile-time constants;
  - locals: int, long and mixed locals, slot reuse, `wide` forms, `iinc` deltas;
  - int and long arithmetic, including division and remainder;
  - bitwise operations, and shifts with variable and constant counts;
  - `i2l`, `l2i`;
  - `boolean` parameters and returns, and `boolean` `&`, `|`, `^`;
  - the stack instructions straight-line code produces (`dup`, `dup2`);
  - `ireturn`, `lreturn`.
- **Scope:** static methods with no branch and no call. Some entries marked M1 need a branch or a call in Java: `StackPop` needs a discarded call result, and in `ConvBoolInt` both `x != 0` and `b ? 1 : 0` compile to branches. Move those to M2 in `CATALOG.md`.
- Java only. `compilers` lists `javac` and `ecj` unless one cannot compile the construct; ECJ runs from M2. The Kotlin twins come in M2, with `kotlinc`.
- Name the constructs each fixture covers in the header field format v2 defines, with `plan/coverage.toml`'s tokens.
- Verdict and evidence come from the rule text, never from the tool.

Acceptance:
```
achates fixtures lint tests/fixtures/java/spec && achates fixtures build --out build/fixtures
make gate
```
The branch merges after M1-T7b, when the gate diffs every fixture.

## M1-F3 · [untrusted] · test-writer — pitfall fixtures, `tests/fixtures/java/pitfall/`

Read as for M1-F2.

- For int and long, the pitfalls PLAN §9.3 and `plan/M1.md` name, using the catalog's section 5 entries marked M1:
  - overflow: `MAX + 1`, `MIN - 1`, products, `-MIN`, `iinc` at `MAX`;
  - shift masking, including a long count for an int shift and the other way round, and `>>>` against `>>` on negative values;
  - division rounding;
  - `%` with negative operands;
  - `MIN / -1`, `MIN % -1`, and division by zero;
  - the sign of hex literals;
  - sign extension from int to long, and truncation from long to int.
- **Scope:** as in M1-F2. `PitBoolFromInt` and the loop-counter half of `PitIncOverflowInt` need a branch; move them to M2 in `CATALOG.md`. Keep loop-free inputs small enough for D13's 2 s timeout. Loop bounds are an M2 matter (`plan/M2.md`, "Carried").
- Name the covered constructs with `plan/coverage.toml`'s tokens. Java only, as in M1-F2.

Acceptance:
```
achates fixtures lint tests/fixtures/java/pitfall && achates fixtures build --out build/fixtures
make gate
```
The branch merges after M1-T7b.

## M1-F4 · [untrusted] · test-writer — first `mutation/catalog.toml` entries

Read `docs/naming.md` ("Runtime"), PLAN §9.5, the JVMS. Do not read `lean/AchatesExec`.

- **Entries** for M1's Lean definitions: at least the three `plan/M1.md` names (a wrong shift mask, `MIN / -1` throwing, `l2i` sign-extending), and any others you choose. Each entry says which suite and case should catch it.
- **Schema** (M5-T5's harness reads it; a change needs a decision entry):
  ```toml
  [[mutant]]
  id = "rt-..."              # unique, lower-case, dash-separated
  component = "runtime"      # runtime | lift | structure | emit | checker | summaries
  target = "Java.ishl"       # a name listed in docs/naming.md, or <Class>#<method> for Java components
  kind = "replace-def"       # replace the whole definition named by target
  replacement = """…"""      # the complete new definition, with the signature docs/naming.md gives
  jvms = "§6.5 ishl"         # the rule the mutant breaks
  caught_by = "conformance:ishl"   # the suite and case that should catch it
  ```
- Check that each replacement, renamed, compiles in a scratch file outside the repository that imports `AchatesExec`. M1-S1 applies each entry and records whether it is caught.

Acceptance:
```
test "$(grep -c '^\[\[mutant\]\]' mutation/catalog.toml)" -ge 3
make gate
```

## M1-F5 · [untrusted] · test-writer — re-check the fixture format against M0-F2's gaps

Read `docs/fixture-format.md` (v2, after M1-T10a), the "Fixture format v2" entry in `docs/decisions.md`, your M0-F2 lines (`git log -p STATUS.md` if M1-T10a removed them).

- Redraft the M0-F2 trial headers against format v2. For each of the 17 gaps, decide whether it is closed.
- File each gap that is still open under "Findings" as `M1-F5: <gap>: <what is still missing>`, or file one line saying that all are closed.
- Bring `CATALOG.md` in line with v2 (paths, fields, the milestone moves of M1-F2 and M1-F3 if they have not landed).

Acceptance:
```
grep -q 'M1-F5' STATUS.md && make gate
```

## M1-S1 · [untrusted] · triage — goldens and a full gate (RUNBOOK Day 11's `M1-check`)

After every task above has merged. On a fresh branch from main (`ops/agent -d triage M1-S1 start`):
- **Goldens:** write the golden IR and Lean of every M1 fixture (`--update`, M1-T2b and M1-T6b). This task intends that change: they are the first goldens. Commit them, and request review in `docs/reviews/M1-S1.md` (`status: requested`). The reviewer reads the lifter's and the emitter's output on every fixture.
- **Gate:** run `make gate` twice. Write both tables to `docs/runs/M1.md` (`docs/runs/README.md`). File any failure under "Failures under triage".
- **Mutants:** apply each M1-F4 entry in a scratch copy outside the worktree, and run `achates conformance --ops <op>` (smoke, then quick). Record each one as caught, survived, or "does not compile" in `docs/runs/M1.md`. A survivor is a finding for the test writer (PLAN §9.5).

Acceptance: `docs/runs/M1.md` has both gate tables and one line per mutant. Every active fixture has its goldens. `docs/reviews/M1-S1.md` says `status: requested`.

## M1-S2 · [untrusted] · triage — acceptance record (RUNBOOK Day 12's `M1-runs`)

Run it with `ops/agent triage M1-S2 runs`.
- Run `plan/M1.md`'s acceptance block on main and add the entry to `docs/runs/M1.md`.
- Check each "Done when" item with its evidence. For "every M1 operation has conformance cases", use `achates coverage --milestone M1`.
- Update the "Last gate" line.

Acceptance: `docs/runs/M1.md` lists every acceptance command and every "Done when" item with a result.

## M1-S3 · architect — hand-off

At the start of `M2-plan`, read `docs/runs/M1.md` and `STATUS.md`.
- If every "Done when" item is met, set the milestone to M2 and list any operation whose conformance cases are still missing (`plan/M1.md`, "Hand-off").
- Otherwise, list what is missing under "Blockers".

Acceptance: `STATUS.md` says `**Milestone:** M2`, with M1's leftovers listed or none.

**Done at `M2-plan` (2026-10-01), differently.** Every "Done when" item is met, and no M1 operation lacks conformance cases. But setting the line to M2 turns the gate red (M1-S2's trial, `docs/runs/M1.md`). The switch is therefore M2-S1 in `plan/M2-tasks.md`, after ECJ is wired and its goldens of M1's fixtures are reviewed (decision "M2-plan", item 1). The M1-T1c acceptance grep above was `'^V-SYN-4 '` until then; `validate-ir` prints `<file>: <rule> …`.

---

## Order

RUNBOOK §4's Day entries for M1 assume nine tasks. This file replaces them (RUNBOOK §6, "Changing the plan part way through").

**Rule:** at most two builder, builder-trusted or test-writer sessions at once (RUNBOOK §2; decision M0-decide). When a slot frees, start the first task in this list whose dependencies are merged:

1. M1-T1a, M1-T3: the heads of the two trusted chains.
2. M1-T1b; M1-T5a (short; it unblocks M1-F1); M1-T10a (it unblocks the fixtures).
3. M1-T4a, M1-T2, M1-F1, M1-T10b, M1-T4b.
4. M1-F2, M1-F3, M1-T8, M1-T7a, M1-T6, M1-F4, M1-F5.
5. M1-T2b, M1-T5b, M1-T6b, M1-T7b, M1-T7c, M1-T10c, M1-T9.
6. M1-S1, M1-S2.

**Inserted on 2026-09-30** (decision "IR expression depth"): M1-T1c, then M1-T1d, then M1-T2 round 2 (the reviewer's step first). They are on the longest chain, so each takes the first free slot once it is ready. M1-T6's depth follow-up is part of M1-T6 and takes no slot of its own.

The longest chain is T1a → T1b → T2 (round 1) → T1c → T1d → T2 (round 2) → T2b → T6b → T7b → T7c → S1 → S2, with T3 → T4b → T6 joining it at T6b. Keep a slot on that chain whenever one of its tasks is ready.

**Merges.** Trusted branches (T1a, T1d, T2, T3, T4b, T6) and the goldens branch (S1) go through `ops/finish`, which runs the review rounds. M1-T1c merges before M1-T1d starts (see M1-T1c, "Order"). The fixture branches merge after the implementation they test, as the table says: F1 after T5b; F2 and F3 after T7b. Merge M1-T10c after F1–F3.

**Commands:**
```
ops/agent -d builder-trusted M1-T1a start ; ops/agent -d builder-trusted M1-T3 start
ops/agent -d builder M1-T1b start          # after ops/finish M1-T1a
ops/agent -d builder M1-T1c start ; ops/finish -d M1-T1c
ops/agent -d builder-trusted M1-T1d start  # after ops/finish M1-T1c; then ops/finish M1-T1d (review of the spec edit)
ops/agent -d reviewer M1-T2 "Do step 1 of 'M1-T2 round 2' in plan/M1-tasks.md"    # after ops/finish M1-T1d
ops/agent -d builder-trusted M1-T2 start   # step 2 of round 2; then ops/finish M1-T2 (review round 2)
ops/agent -d test-writer M1-F1 start       # after ops/finish M1-T5a
ops/agent -d triage M1-S1 start            # then ops/finish M1-S1 (review of the goldens)
ops/agent triage M1-S2 runs ; ops/finish M1-S2
```
Every other task: `ops/agent -d <role> <id> start`, then `ops/finish -d <id>`.

## Reviewer scope

- `plan/M1.md` names the lifter (T2), the runtime definitions (T3) and the emitter (T6).
- This plan adds the IR spec (T1a) and its depth rule (T1d), the Lean bridge (T4b) and the first goldens (S1).
- Adversarial questions:
  - which operand values make the lifter's type reconstruction wrong;
  - which definition disagrees with the JVMS on a value not in the edge list;
  - can an exception be thrown in a different order than on the JVM;
  - can the bridge print one outcome as another.

## Carried to later milestones

- `plan/M2.md` "Carried": loop bounds, the per-loop instance check, `do` join points, Kotlin twins, the assembler (task 7).
- `plan/M3.md` "Carried": the manifest becomes required, array index tests, evidence under format v2.
- `plan/M5.md` "Carried": the mutant schema.
- `plan/M8.md` "Carried": `mvcgen` against `jstep`, and what `jstep` must learn.
