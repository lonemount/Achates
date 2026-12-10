# Review set M5-T1b: constants in `frontend/ir` and `frontend/own`

The reviewer's set of M5-T1b (rounds 1 and 2, 2026-10-09; the verdict is `docs/reviews/M5-T1b.md`). It judges the constant records, the
`static` place and the validator rules of M5 (`docs/ir-spec.md` 2.7, 3.1, 9 and 9a) and the checker's `statics` rule and
`extracted_constants` (`docs/ownership.md` sections 2, 4, 5, 5.1, 6 and 8, item 6), with the emitter's stop until M5-T1c, against
the text read a second time. No lifter writes a constant until M5-T1d, so every document here is written by hand.

**The property.** The validator accepts exactly the documents that 2.7, 3.1 and 9a make valid, and the writer gives their bytes as
section 9 says; the checker accepts a read of an extracted constant only where no accepted activation can write it, let it escape,
or hand it to a callee whose closure reads a reference static, and lists `extracted_constants` exactly when the activation can read a
static field, reachable or not.

`run.sh [--deep] [<repo root>]` exits 0 when every check passes. About 6 CPU s (the tools compile, one JVM, three runs of the CLI);
`--deep` adds the plants, about 30 CPU s. No file here carries the fixture marker: the set waits with the constants tasks
(`STATUS.md`, "Waiting fixtures") and is judged by `run.sh` alone. It compiles the M3-R2 set's tools (Json2, Canon2, Probes, Review,
Fuzz) with its own and runs `Review.probe` of that set on its documents.

| Tool | What it is |
|---|---|
| `tools/Probes5.java` | 190 hand-written documents with the verdict of the text, in the vocabulary of `../M3-R2/tools/Probes.java`: 2.7's two examples; each primitive type at both ends of its range, as a scalar and as a leaf, and one past each end; values that are not canonical (`-0`, `01`, `+1`, `1e2`, spaces, empty, `"null"`); wrong JSON kinds; the types 2.7 allows and eleven it does not; postorder in index order at three levels, siblings reversed, the root moved, a shared row, a DAG, an unreachable node, a child of the wrong type, of itself, later, past 2^63, ids that skip; a 255-dimensional constant 255 nodes deep; the 1,024 elements per declaring class with rows counted, per class and not per field; `constants` empty, duplicated, unread (beside a refused method), one name with three descriptors, the order of the triple component by component and by UTF-8 bytes (U+FF61 before U+1F600); a holder that has a class record too; a read in an outline only; the access types of 3.1 into V-ASG-1; V-STATIC-1 for every position but the whole value of an `assign` (arithmetic, return, condition, selector, argument, length, index, store, `check.nonnull`, `alen`, the array of an `elem`); `CLINIT_SIDE_EFFECT` with and without `at` and `detail`; field and class names at the edges of 2.6's rule (no exception for `<clinit>`); the `FINDING F1` probes and their three controls; round 2's eleven probes of the repair (a static and a local of one name: the local's load before its assignment is `ONLY V-USE-2`, also in an index; a local assigned on one arm, then the static read (valid) and the local loaded (`ONLY V-USE-2`); the static read at the head of a loop and in an outline before the local is assigned; a scalar static named like a local of type `[I`; a narrow parameter `z` copied beside a static `z` of type `B` (valid), and a copy that converts the static `z` (V-STATIC-1); a table static named like a parameter, with and without `check.nonnull` (V-NN-1)). |
| `tools/Own5.java` | 34 documents through `OwnChecker.check`, 52 pinned entries, each the text's: scalar, element and row reads (`ACCEPTED`, `extracted_constants`); `STATIC_ARRAY_WRITE` for a scalar store, a store through a copy of a row, a row replaced by a fresh array, at a call whose callee (or its callee, or itself recursively) writes the static-rooted argument; `ALIAS_RETURN` for the table and a row; `ALIAS_STORE` into a parameter's row, a fresh array and a field of an owned class; a fresh copy of the scalars accepted; a read-only helper given the table, and one table passed twice, accepted; `ALIAS_ARGS` when the callee's closure reads a reference static (another table, the same table, in an arm that never runs, in an outline, in a callee's callee), not when it reads a scalar static only, nor when the argument is a parameter; a written parameter beside a table argument; two tables joined (`AMBIGUOUS_PATH`) and one table in both arms (accepted); an index that reads the table's length, or whose local is assigned later (`AMBIGUOUS_PATH`); `extracted_constants` through chains in both orders of ids, a mutual recursion, an arm that never runs, and its absence where no static is read. |
| `tools/Review5.java` | The driver: 1 the probes; 2 the ownership documents; 3 the records (a valid document of records read back equal; ten invalid ones written and refused with the rule, by the validator and by `OwnChecker.check(Document)`; a store to a static place is no record; the schema resource's `store` takes an `elem` or a `field` place and no `static` one (F2); the access types of 3.1); 4 the consumers (the emitter stops naming M5-T1c; `achates check` lists `extracted_constants`; `achates lean` exits 2 with one line naming M5-T1c and writes no package; F1 through `achates check`). |
| `tools/Plants5.java` | `--deep`: 21 faults, one at a time, in copies of `ConstantValidation.java`, `IrValidator.java`, `Ir.java`, `MethodAnalysis.java`, `CallGraph.java`, `OwnChecker.java` and `Scan.java`, compiled against the install and put first on a child run's class path; each must make a `FAIL` line that the run with no plant does not make, and a plant whose text has left the source fails by itself. All 19 are caught on the branch at round 1. Round 2 adds two in the V-USE-2 walk: F1 undone (the place of any load that is not an `elem` or a `field` goes to `use`) and overdone (no load's place goes to `use`); all 21 are caught at round 2. Since M5-T2c (`8617a7ff`) the plant "the method's own reads only" finds its line with one paren fewer (the entry is built as `base`, the externals added after); moved at C1-S2-f3, its change the same, caught by 9 FAIL lines. |

**Findings of round 1** (each a `FAIL FINDING` line until it is fixed; the verdict has the detail; both fixed by `48e602db`, round 2):
- **F1.** The V-USE-2 walk of the validator takes the `name` member of any place of a `load` that is not an `elem` or a `field` as a
  local, so a static place whose field is named like a local that is not yet assigned is "a use of an unassigned local". `int[] t = R.t;`
  under `javac -g` is such a read; the document is refused (`achates check` exits 1, no manifest). Three probes, three controls (a name
  no local has, a local assigned before, a parameter), and the CLI check.
- **F2.** The JSON Schema resource (`achates/ir/achates-ir-0.1.schema.json` in the ir jar) lets a `store` name a `static` place, which
  3.1 and 3.3 forbid; before M5 its store took exactly `elem` and `field`. One check of section 3.

**What the set reads** (`reads`): the CLI's install (`cli`), `tests/fixtures/review/M3-R2/tools`, `lean/lakefile.toml` and
`lean/lean-toolchain` (check 4's `achates lean` finds the library by the first and copies the second into the package, since M5-T1c's
reviewer step; declared at C1-S2-f3), and, for `--deep`'s plants, the seven product sources named above. Nothing of `STATUS.md`,
`docs/` or `plan/`.

**`mutation-rebase/`** (not judged by `run.sh`): the three `java-patch` mutants that M5-T1b's `MethodAnalysis` made stale, re-based
by the reviewer for a builder to copy into `mutation/patches/` byte for byte: `own-off-alias-args` (context only),
`own-off-alias-store-params-borrowed` (`write(…, line)`), `own-off-alias-store-fresh-allocations` (`write(…, line)`, and the accepting
condition `pt.root().allocation() || movedSlots.contains(pt)`, so that a store rooted at `S(F)` keeps the rule `statics`' `ALIAS_STORE`).
`review/M3-T18` pins the last two and judges all three (its README, "Since M5-T1b").

**Since M5-T1c's reviewer step (2026-10-09; `docs/reviews/M5-T1c.md`, "Reviewer step").** M5-T1c replaces the emitter's stop with the
emission of constants (plan/M5-tasks.md: "A consumer that meets the node before its task (the emitter before M5-T1c) ends with M5-T9's
one line"). Check 4 now asks M5-T1c's form of the same document: the emitter's `Consts.lean` is docs/naming.md's text for the one record
(`Review5.CONSTS`, written by hand from "Extracted constants": `f_702e54_41_5b49_a0`, `⟨[1#32, 2#32, 3#32], by decide⟩`, the field
`Option.some` of it), `Funs` reads the table through `_root_.«#constants».f_702e54_41_5b49` with its checks and no root variable, and
`achates lean` exits 0 and writes the same `Consts.lean`. The count of checks is unchanged; the full judgement of the emitter is
review/M5-T1c's.

**M6-T1e reviewer step (2026-10-20).** Four plants of `tools/Plants5.java` are ported to the branch's text (KN4's write rule reports STATIC_ARRAY_WRITE in the one function `write(q)`, for a store and for a call's write; a table stored into a row or a field read as a fresh move); `--deep` sees all 21.
