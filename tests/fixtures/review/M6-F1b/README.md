# Review fixtures: M6-F1b

The reviewer's set for M6-F1b, round 1 (`docs/reviews/M6-F1b.md`): the test writer's 37 M6 files (`expected/files.txt`;
`tests/fixtures/CATALOG.md`, "Notes on the M6-F1b files"), triage's goldens and evidence results of their 44 builds, and
builder-trusted's repair of F1 in `frontend/emit/src/main/java/achates/emit/Translator.java` (`be08993ef`).

**Property.** Each file's header (verdict, reasons, evidence kinds) is what the texts give for its class files under each
compiler (`docs/ir-spec.md`, `docs/ownership.md`, `docs/naming.md`, `docs/fixture-format.md`, `docs/promise/*.md`), every
golden and evidence result says the same, each file holds the construct its row names, and no existing golden or result
moved. A used narrow result of a JDK row is bound once to a fresh `bN` and then converted into its local (`docs/naming.md`,
"Objects, calls and exceptions (M4)", "Calls" case 2; "The numbers of the temporaries").

Run: `tests/fixtures/review/M6-F1b/run.sh [<repo root>]` (about 17 s wall, 28 CPU s alone on lane S1; nothing timed).

| Check | Tool | What it reads | Pins |
|---|---|---|---|
| 1 | `tools/headers1b.py` | headers of the 37 files; manifest, evidence, IR and Lean goldens of 44 builds; `javap -p -v` | 684 judged methods; 17 plants |
| 2 | `tools/scan1b.py` | `javap -c -p -s -l` and `-v` of the 21 builds of `expected/derived.txt`; the CLI's kotlin-stdlib jar | 377 records; 41 plants |
| 3 | `tools/assumes1b.py` | IR and manifest goldens of the 44 builds | 621 accepted entries; 10 plants |
| 4 | `probes/Probes1b.kt`, `tools/narrow1b.sh` | the CLI in a scratch root (`fixtures build --root`, `fixtures lean`) | `expected/probes1b.txt`; 2 plants |

## The tools

- **`headers1b.py`** is review/M6-F1's `headers6.py`, carried over and corrected where M6-F1's files never reached it: a
  descriptor selector with a return type (its regex took none), the implicit entry of format section 4 (every method of the
  primary class but `<init>`, `<clinit>`, synthetic and bridge methods, witnesses and the `gen` hook, flags from `javap -v`),
  `closed_world` and `in_range(p)` among the promise's words, a checker reason with `line` and no `at` (ownership 7: the checker
  never sets `at`), and a result's evidence `detail`. One `javap -p -v` per build.
- **`scan1b.py`** is review/M6-F1's `scan6.py` with three additions from the texts: the 43 admitted rows of naming.md's two
  tables (29 M5, 14 M6) link with no reason; `instanceof` of a class of a 2.6.1 tree (`PermittedSubclasses` read with
  `javap -v`) is 3.2.4's `test`; an `invokevirtual` of a platform class names the method that resolution finds up the
  superclasses (L34 step 2, 7.1: "the one method that L34 finds"). Shapes it does not derive (a `getstatic`, a step-3 shape
  with no earlier reason, a virtual call into an analysed class, L40 markers, KS2.5 delegations, checker reasons) are
  reported `not derived`, never guessed; `expected/derived.txt` lists the 18 files with none. Its plants touch lifter reasons
  only (those with `at`).
- **`assumes1b.py`** is new: ownership 8's `assumes` items 1 to 9 (promise `assumptions.md` 1 and 4: the receiver of an
  instance method is a reference parameter, that of a constructor is not; the marker has no word; `extracted_constants` and
  `closed_world` over the callee closure, N with fields and `permitted` to a fixpoint) and `hazards` (the method's own
  statements), compared exactly with each accepted manifest entry.
- **`narrow1b.sh`** prints the lines of each function of a `Funs.lean` that bind or convert a narrow call result.

## Check 4, read against the text

`expected/probes1b.txt` was written from the CLI's output after each line was read against naming.md: case 2 gives
`let bN ← callee args` and `let x := Java.ofByte bN` (`ofShort`, `ofBool`); "The numbers of the temporaries" gives `bN` one
counter per method over all its functions, in IR text order, a loop's body numbered where the statement stands, skipping a
spelling that a variable has; case 1 gives `let _ ←` for a dropped result.

| Function | Text gives | Pinned |
|---|---|---|
| `clashParam(b1: Int, x: Byte)` | parameter `b1` is a variable: `b2` | `let b2 ← …ubyteConstructor …; let t1 := …ofByte b2` |
| `clashLocal` (`val b1 = x * 2`) | local `b1`: `b2` | the same |
| `clashTwo(b1, b2, x)` | `b3` | `let b3 ← …ushortConstructor …; let t1 := …ofShort b3` |
| `mixZ` (`isPos(x)`, then `toUByte`) | the document call's `Z` result `b1`, the row's `b2` | both |
| `loopThenAfter` | loop body `b1`, then the method's `b2` | `loop0`: `b1`; method: `b2` |
| `twoInOne` | `b1`, `b2` left to right | both |
| `dropped` | case 1 | `let _ ← …ubyteConstructor …` |

The plants are the pre-repair form (`let t1 ← …; let t1 := ofByte t1`) and a binder that takes the parameter's spelling `b1`.

## Round 1 (2026-10-24): no finding

All four checks passed on `4904aee3a`. Besides them, read against the texts without a fixture of its own:

- The six headers the test writer changed after the first `evidence` run: `KtDataClass` `Seg.copy$default` `AMBIGUOUS_PATH`
  (ownership 4, "Join": `Ref((P(1))) ⊔ Ref((P(0), .a))` has two paths, and the call argument is a use); `KtDataCopy`'s
  `replaceA`, `replaceB`, `replaceNone`, `nestedCopy` `NULL_ELEMENTS` alone (5.0's argument row and 5.1 rule 1: a
  `const null` for an unflagged parameter; section 8, "Callees": a method outside S has exactly its own reasons); `loopCopy`
  `AMBIGUOUS_PATH` (the parameter's path joined with the call's fresh root at the loop head). Check 1's plants 8 and 9 are two
  of them.
- `KtCompanion` and `KtObjectSingleton`: L38.2's closing paragraph (a read of the companion field is `UNSUPPORTED_TYPE:LC;`)
  and L38.5's order (the descriptor clause before the class clauses: `INSTANCE` is `UNSUPPORTED_TYPE`, `base` of an `object`
  whose `<clinit>` is outside the grammar is `CLINIT_SIDE_EFFECT`).
- The seven step-3 records of `KtUnsignedRangeOutside` (type rows `UNSUPPORTED_INSN:checkcast`/`aload`, then step 4).
- `git diff --name-status --diff-filter=MDR main...M6-F1b -- tests/fixtures/expected` is empty: 360 files added, none moved.

**M12-T10a (reviewer, 2026-10-30): 6.1's new row.** fixture-format.md 6.1 gained `CTOR_EARLY_STORE` (evidence `none`, a cautious rule; detail the storing constructor's id) on M12-T10a. `tools/headers1b.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `CTOR_EARLY_STORE` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (22 rows) and deciding `CTOR_EARLY_STORE` and `CTOR_EARLY_STORE:<id>` with `none` (taken), with a witness, `monitor`, `static-read`, `shared-vs-copied` (refused), and `CTOR_EARLY_STORE, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M12-T10a, sets before the gate").

**C2-T1w (reviewer, 2026-11-21): 6.1's new row.** fixture-format.md 6.1 gained `FIXPOINT_BLOCK` (evidence `none`, a cautious rule: a method with a function in a `mutual` block above the model-size bound, `docs/ownership.md` section 7) on C2-T1w. `tools/headers1b.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `FIXPOINT_BLOCK` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (23 rows) and deciding `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:<detail>` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none` (taken), with a witness, `monitor`, `static-write`, `static-read`, `shared-vs-copied` (refused), and `FIXPOINT_BLOCK, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code yet (C2-T1x's fixtures will), so the set's output did not move; it passed alone on the branch before and after (`tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate").
