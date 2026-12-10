# Review set C1-S4: the goldens of step 4's and the second pass's fixtures

Reviewer step of C1-S4 (`plan/C1-tasks.md`, "Step 3 (reviewer)"): the goldens that triage's step 2 wrote for the 14 fixture files of the
test writer's sessions (19 builds: five Java files under javac and ECJ, four Kotlin twins, five assembler listings), under
`tests/fixtures/expected/{ir,lean,manifest,evidence}`. Verdict: `docs/reviews/C1-S4.md`.

## The property

For each of the 14 files and each compiler of its header, every golden (IR, manifest, Lean) and the evidence result are what the text gives
for the file's class files, and each header part's verdict, reasons and evidence kinds are the ones the text gives: `docs/ir-spec.md` 2.7
(the batch of every static final field and the sharing walk), section 7 "The type rows (step 3)", 7.2 E2 item 3 (an `arraycopy` whose operand
is a merge typed as `Object` does not link), L15 "Entry" (the block after the join refused at its first instruction), L38.1 to L38.4 (D1 to
D4: the class clauses, the writer scan "whatever owner that instruction names, reachable or not", the initializer grammar on every method
named `<clinit>`, the fresh loader); `docs/ownership.md` 5.2 `statics` (a static-derived reference stored is `ALIAS_STORE`, a table passed
to a callee whose closure reads a reference static is `ALIAS_ARGS`) and 8 (`extracted_constants`); `docs/fixture-format.md` 2 to 4, 6.1,
6.2, 8 and 12.1; `docs/naming.md` "Constants (M5)". A golden is checked against the text, not against the tool; a header that agrees with
the tool and not with the text is a finding.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: checks 1 to 5; `--deep` adds 6 and 7 |
| `tools/headers4.py` | the manifest, evidence and Lean goldens against the headers: the header's own rules (2 to 4), 3.2 on the reasons, 6.1's evidence table (MUTABLE_STATIC's choice, the witness rule), the evidence result's shape with its `monitor` detail (the part's witness, an activation, a check 6.1 names for the code) and `static-read` detail (SR1's clause, for (b) a writer of F's name and descriptor, SR2), Main's registry, Funs.lean's definitions and comment block regenerated from the IR and manifest goldens, Consts.lean's definitions regenerated from the IR golden's constants by naming.md; 12 plants in memory and six header vectors |
| `tools/records4.py`, `expected/records.tsv` | every method record (status, reasons with detail, offset and line, the `extracted_constants` word) and every constant of the 19 documents against pins derived by hand from the listings, the compiled bytecode (javap) and the text |
| `tools/facts4.py` | the class files of the 19 builds read with `javap -v -p` against the facts that make each verdict the text's: the exception-table entry of ChHolder's `<clinit>`, CsHolder's two methods named `<clinit>` and the `nop` of the second, WuHolder's and WswHolder's writers (and WswSub, which extends WswHolder and declares nothing), StaticJdkSuper's superclass, `getstatic A; putstatic B` in StaticTableUnreadAlias's initializer, the merge of `[I` and `[J` at the join of fromMerge and intoMerge with the arraycopy's offsets and lines, the two `aastore`s of a row of M and the calls with T first; 244 checks |
| `tools/Load.java` | L38.4 on the JVM alone: a scenario defines the named classes from their bytes in a fresh loader with the platform parent and initializes them; the four single holders initialize (so D4 is not why their reads are refused), LrA and LrB fail alone for want of the other and link together |
| `probes/Variants4.asm` | variants that separate the text's clause from any other cause (no marker: `run.sh` puts a header on a copy in a scratch root and drives the CLI on it): a second `<clinit>(I)V` of `return` alone is accepted, a one-way need refuses one class and links the other, a `putstatic` naming an unrelated class is a writer and SR1 (b) names it |
| `reads` | what the set reads (`scripts/review-reads.sh`): the CLI, `versions.toml`, `lean/lean-toolchain`, the 14 files with their IR, manifest and Lean goldens and evidence results |

## What held, and what was observed

- Every record, constant, evidence result and Lean module of the 19 builds is the text's; no existing golden or result moved
  (`git diff --diff-filter=MD main...HEAD -- tests/fixtures/expected` is empty); no `assumes` word is new (the ACCEPTED entries list
  `clinit_ok`, `extracted_constants`, `no_stack_overflow`, `no_oom` and the parameter words); `docs/promise/**` is untouched.
- `CLINIT_SIDE_EFFECT` and `MUTABLE_STATIC` carry no detail (V-RSN-3), so the IR golden alone does not say which clause refused a read; checks 3,
  4 and 5 tie each refusal to its clause from the bytecode, the JVM and a variant.
- The frame at the join of `c ? a : b` (an `int[]` and a `long[]`) spells the merge `class java/lang/Object` under javac and kotlinc and
  `class java/io/Serializable` under ECJ (JVMS 4.10.1.2: both are supertypes of every array). E2 item 3 reads step 3's analysis type, not the
  frame; both are "another reference" at L15, and the three compilers' goldens refuse the block at `iconst_0` alike.
- `wrapTwice` returns a fresh array that holds a row of M twice: the checker reports the two stores (`ALIAS_STORE`) and nothing at the return,
  as 5.2's table gives (a `return` is `ALIAS_RETURN` only for a path rooted at a parameter); the monitor's witness run reports checks 1 and 3,
  and 6.2 asks only that a check 6.1 names for the code (1 or 2) be among them.
- Cost: about 4.5 CPU s in the gate's form (one JVM at a time); `--deep` about 12 CPU s more.

**M6-T3a-f2 (reviewer, 2026-10-20): 6.1's new row.** fixture-format.md 6.1 gained `OBJECT_METHOD` (evidence `none`, a cautious rule) on M6-T3a-f2. `tools/headers4.py`'s `NONE_CODES` is a copy of 6.1 and gained that one row; before, it refused a bare `OBJECT_METHOD` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row and deciding `none` (taken), `monitor`, `static-read`, `shared-vs-copied` (refused) and `OBJECT_METHOD, ALIAS_STORE` (`monitor` only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M6-T3a-f2, sets before the gate").

**M12-T10a (reviewer, 2026-10-30): 6.1's new row.** fixture-format.md 6.1 gained `CTOR_EARLY_STORE` (evidence `none`, a cautious rule; detail the storing constructor's id) on M12-T10a. `tools/headers4.py`'s `NONE_CODES` is a copy of 6.1 and gained that one row; before, it refused a bare `CTOR_EARLY_STORE` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (22 rows) and deciding `CTOR_EARLY_STORE` and `CTOR_EARLY_STORE:<id>` with `none` (taken), with a witness, `monitor`, `static-read`, `shared-vs-copied` (refused), and `CTOR_EARLY_STORE, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M12-T10a, sets before the gate").

**C2-T1w (reviewer, 2026-11-21): 6.1's new row.** fixture-format.md 6.1 gained `FIXPOINT_BLOCK` (evidence `none`, a cautious rule: a method with a function in a `mutual` block above the model-size bound, `docs/ownership.md` section 7) on C2-T1w. `tools/headers4.py`'s `NONE_CODES` is a copy of 6.1 and gained that one row; before, it refused a bare `FIXPOINT_BLOCK` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (23 rows) and deciding `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:<detail>` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none` (taken), with a witness, `monitor`, `static-write`, `static-read`, `shared-vs-copied` (refused), and `FIXPOINT_BLOCK, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code yet (C2-T1x's fixtures will), so the set's output did not move; it passed alone on the branch before and after (`tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate").

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/headers4.py`'s `MODULES` is the seven files; the deep check's `golden Lean` count is 136, was 98 (19 packages of seven and the three templates, counted on the goldens). Run alone on the branch: exit 0.
