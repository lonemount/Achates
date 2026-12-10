# C2-T1zh: C2-T1n's three stops at the five-program unit and guava's whole document (measurements for decision "C2-T1zh")

Architect, 2026-11-23, branch `C2-T1zh` from `a3f2910a2` (`Merge C2-T1zf`). Lane L (cores 8 to 11, every command under
`taskset -c 8-11`), this container 16 GB. C2-T1n was read at `f7c3b7cf5` (branch `C2-T1n`, not merged): its note's sections
"C2-T1zf resumption at five programs per unit", "Guava's whole-document inventory" and "Architect stops in the first
generated unit and Guava", its line in `STATUS.md`, and its files under `wt/C2-T1n/` (read only; the inputs used here were
copied into this worktree's `build/c2t1zh/`). No generated unit's `Tv` and no guava `Tv` was built here. The model modules
(`Types`, `Consts`, `Funs`, `Ir`) of one generated unit were built (5 s) to rerun C2-T1n's isolated listing reproduction.
No cost was measured; the walls below are what the commands printed.

## 1. The question

C2-T1n's two stops of 2026-11-23 (its STATUS line):
- **The statement listing.** The first five-program unit, `ecj/c0000` (306 methods, every one validated by the check), fails
  in the generated row's worker at `statement listing`: `scripts/check_statements.lean` exits 1, `maximum recursion depth
  reached in the code generator`, with `List.flattenTR` and `instOfNatNat` in the inline stack.
- **guava's whole document** (15,546 methods, 1,161 classes, 384 ACCEPTED). Its `Tv` stops at the default count in
  `achates_tv_select` (`Tv.lean:87`, `isDefEq`), and its class schedule writes cross products over the class set: 746,679
  commands and theorems for 384 theorems.

The brief asks first whether the listing's stop holds for every document above the writer's part threshold (256 records)
today, by C2-T1n's commands at the smallest shape that shows it, and what that means for `main`.

## 2. The listing's stop on `main`

**The commands.** `docs/notes/c2-t1zh/probe.sh <methods> [<statements>]` writes four classes `p.A0` to `p.A3` of small
static methods (`static int mK(int x) { return x + K; }`, or `<statements>` assignments `x = x * a + b;` then
`return x`), compiles them with the pinned `javac` (`/opt/java/openjdk/bin/javac`), and names every method as an entry
(`--closure`). Then the checkout's `achates extract`, `check` and `lean`, and `docs/notes/c2-t1zh/listing.sh`:
`bash scripts/lake.sh --root <checkout> -C <package> build Types Consts Funs Ir`, then C2-T1n's isolated listing command
with `Tv` left out (the words audit reads `Ir.doc` alone, and `Tv` needs the whole library built):

```sh
bash scripts/lake.sh --root "$root" -C "$pkg" env lean --run "$root/scripts/check_statements.lean" Types Consts Funs Ir \
  --manifest Ir.doc "$manifest" "$ir"
```

`docs/notes/c2-t1zh/unit.sh <unit dir> [<variant>]` copies a generated unit's `.achates-ir.json` and
`.achates-manifest.json`, writes the package with this checkout's `achates lean`, and runs `listing.sh`. With a variant it
first rewrites a copy of `Ir.lean`'s `doc` (`variant.py`; diagnostic only, not a document the writer writes). Every
command below was run once more from the committed scripts, in their committed form, on this branch's head before the
commit (the checkout's library: `AchatesProof.Templates` and `AchatesProof.TvCheck.Input` built by
`bash scripts/lake.sh --root "$PWD" -C "$PWD/lean" build AchatesProof.Templates AchatesProof.TvCheck.Input`).

**The documents of small methods** (every method ACCEPTED, no constant, four classes with no field):

| Probe | Records | Parts of the methods list | Listing | Entries, words equal | Wall |
|---|---:|---:|---|---|---:|
| `probe.sh 256` | 256 | none (one literal) | exit 0 | 256, all | 11 s |
| `probe.sh 257` | 257 | 2 | exit 0 | 257, all | 11 s |
| `probe.sh 520` | 520 | 3 | exit 0 | 520, all | 52 s |
| `probe.sh 1040` | 1,040 | 5 | exit 0 | 1,040, all | 354 s |
| `probe.sh 2080` | 2,080 | 9 | **exit 1**: `cannot audit … maximum recursion depth has been reached` | 0 | 16 s |
| `probe.sh 256 12` | 256 (12 assignments each) | none | exit 0 | 256, all | 15 s |

**The review set that guards this audit.** `review/M12-T7k` (`README.md`: the audit "must audit every honest manifest
against its `Ir.doc` at every size the emitter emits, under Lean's default recursion and heartbeat options") builds `Ir`
only and lists it. `bash tests/fixtures/review/M12-T7k/run.sh . --deep` on this head: `M12-T7k review: ok`, 186 s, 11
PASS, among them `methods300` (300 honest entries) and `methods600` (600), both in the part form, and `flat800` (one
method of 800 statements). Its documents carry no class field, no constant and no `Nat` numeral in a record (`gen_ir.py`).
No other set of `main` puts a document of more than 256 records through the listing: the sets that reach it (by
`check_statements`, `tv-build`, `generated-tv-sem` or `make proofs` in `run.sh` or `tools/`) are M8-T1b, M8-T3a, M8-T5j,
M8-T7-r9, M12-T6a, M12-T7c, M12-T7e, M12-T7f, M12-T7g, M12-T7i, M12-T7j, M12-T7k and M12-T9, and the fixture documents
hold at most 68 methods. `review/C2-T1s` (`p600`), `review/M12-T5b` and `review/M12-T5d` do not run the listing.

**The real unit.** `unit.sh wt/C2-T1n/build/gen/s20261116-n50/lean/ecj/c0000`: the copied IR's SHA-256 is
`6dd4d8245ef438d48038068d8ab57ea6221ce12a6e75466bcab19556921d8315` (its `ir_sha256`), the manifest's
`fc559ddd7728a6a7f4b13712902d85053cd5ec28c7c4dd5960dfeb189207e461`. This checkout's `achates lean` writes an `Ir.lean`
whose lines 1 to 1,043 (every record, part and the `doc`) are byte-equal to C2-T1n's; only `Ir.entries` differs, written by
C2-T1n's emitter. The document: 306 methods (two parts), 30 classes (35 fields, at most 2 a class), 10 constants.

| Variant (`unit.sh <dir> <variant>`) | Listing | Entries | Stderr's first lines |
|---|---|---:|---|
| as written | **exit 1** | 0 | `maximum recursion depth reached in the code generator` / `function inline stack:` / `List.flattenTR` / `instOfNatNat` / `...` |
| `flat`: the same 306 records as one literal list, no `List.flatten` | **exit 1** | 0 | the same, with `instOfNatNat` / `...` |
| `noconst`: `constants := []` | exit 0 | 306, words equal | |
| `noclasses`: `classes := []` | exit 0 | 306 (22 with other words: the classes decide them) | |
| `oneconst`: one constant of the ten | exit 0 | 306, words equal | |
| `onepart`: the first part only (256 records, classes and constants kept) | exit 0 | 306 (50 missing) | |

**What grows.** `wordsAudit` (`scripts/check_statements.lean`, lines 497 to 524) closes `Ir.doc` over its input
definitions' kernel values (`closeInputTerm`, lines 456 to 487) and compiles that one closed term by `Meta.evalExpr`
(line 511), in a `Core.Context` that sets no option. The pinned compiler's simplifier recurses once for each `let` of the
body it simplifies and for each nested inlining (`Lean/Compiler/LCNF/Simp/Main.lean`, line 218, `simp … :=
withIncRecDepth`; `Lean/Compiler/LCNF/Simp/SimpM.lean`, lines 146 to 170, the error and its inline stack), against the
context's `maxRecDepth`, which is 1,000 by default (`Lean/CoreM.lean`, line 224); the emitted modules' `maxRecDepth`
16384 does not reach this compilation. So the depth follows the document's term as a whole, not a list's length or the
part form: the `let`s of its nodes and the `Nat` numerals whose instance it inlines one inside another
(`docs/notes/c2-t1zh/numerals.py`: the unit's records hold 265 bare numerals and its constants 50; the small-method
documents none). `depth.py`'s nesting estimate does not tell the two apart (the unit's `doc` 287, the passing 520-record
document 268). Each of the classes, nine of the ten constants or the last 50 records takes the unit below the limit; 2,080
records of the smallest methods reach it with no numeral.

**The answer.** The stop does not hold for every document above the part threshold: on `main` the documents of 257, 520
and 1,040 small methods and `review/M12-T7k`'s 300 and 600 list, in the part form. It holds for every document whose
whole term passes the compiler's limit, parted or flat: the real 306-method unit of five programs, and 2,080 records of
the smallest methods, which every whole-library document of the measured class paths passes (guava 15,546 records,
jackson 10,650 methods, commons-io 3,100). It is no consequence of C2-T1s's parts, and none of C2-T1n's: the same `Ir.doc`
fails on `main`.

**What it means for `main`.**
- Its tiers are green on it today: no fixture document (at most 68 methods) and no review set reaches the limit, and
  `make proofs`' suite is small.
- A user's validation does not change: `scripts/tv-check.sh` does not run the listing.
- The listing refuses (exit 1, `cannot audit`), never a wrong verdict. It is a tool of the evidence
  (`docs/promise/evidence-assumptions.md`, section 2).
- The generated row's worker runs it (`scripts/generated-tv-sem.sh`, after the check), so the generated `tv` line of
  C2-T1l fails `statement listing` on units of this size, with five programs a unit or 25, whatever C2-T1n does. The
  repair is `main`'s, of `scripts/check_statements.lean`.
- `review/M12-T7k`'s honest documents do not reach the measure that fails: they carry no classes, constants or numerals.

## 3. guava's selection (C2-T1n's code at `f7c3b7cf5`)

- `lean/AchatesProof/Tv/SourceSelect.lean`, line 109: `private def keyByteLimit : Nat := 8000`, commented "A part with
  longer keys uses the general reduction path. The byte count bounds the work of preparing the shared numeric
  representation."
- `prepareCodes` (lines 119 to 145) returns `none` when a leaf's keys pass 8,000 UTF-8 bytes; `selectLeaf` returns `none`
  for a needle that passes it, and on a code collision ("collisions can use the general selection").
- `prepareLeaf` (lines 186 to 196) then proves the selection by `whnf` of `List.find?` over the leaf.
- `lean/AchatesProof/Tv/ActiveLeaf.lean`, line 82, holds the same constant.
- C2-T1n's measurement: guava's first two method leaves hold 19,953 and 21,208 key bytes (the ECJ unit's 6,298 and 1,219),
  and the first selection command times out at the default count in `isDefEq` (`Tv.lean:87`, reproduced in isolation).
  So the bounded proof is a case: real leaves of long names pass the constant.

## 4. The class side (C2-T1n's `TvEmitter` at `f7c3b7cf5`)

**What it schedules.**
- `ClassSchedule` (`frontend/emit/src/main/java/achates/emit/TvEmitter.java`, line 180).
- `prepare` (lines 218 to 250) collects the object types of the fields of every class record (`fieldTargets`), chains every
  record, every name and every field target, and schedules `subclasses(target)` for every name, every field target and
  every sealed tree's root.
- `subclasses` (lines 573 to 606) writes, for each name of the whole ancestry order, up to three commands
  (`class_node_member`, `subclass_prefix`, `subclass`).
- So the class side writes (targets) × (names) commands. In guava's document that is 500 targets over 1,245 names: 315,639
  `subclass` and 179,000 `subclass_prefix` commands of its 746,679 (C2-T1n's count). The ECJ unit writes 25,836 commands
  and theorems for 306 theorems.

**The class set is not bounded by the methods.** IR spec section 2.6, "The class set": the classes a method's types,
fields, `new` and `throw` name (rule 1), their superclasses (2), the object types of their fields (3), and every analysed
class whose `super` is a member of kind `class` (4), "rules 2 to 4 apply to it in turn". So one entry can bring a whole
hierarchy, and a document's classes grow with the class path, not with its methods.

**Real class sets** (`docs/notes/c2-t1zh/classes.py` on guava's whole-document IR, `wt/C2-T1n/…/guava/guava.ir.json`, SHA-256
`3f4e7ebbb19b26b2401cea83949668712775ab9285dedadc7c21389c9518182b`, C2-T1n's):
- 15,546 methods, 1,161 classes (459 final, 416 class, 220 abstract, 66 interface), 2 constants.
- 1,386 fields, at most 22 in a class, 329 object field types.
- 27 superclass names and 61 object field types without a record. Records and both: 1,242 names. C2-T1n's schedule counts
  1,245 ancestry names; it follows the JDK's chains too.
- The ECJ unit: 306 methods, 30 classes, 10 constants, 32 names.
- A document's classes are analysed classes of its class path, so at most the class files of its jars: guava 32.1.2 2,020;
  jackson-core, -databind and -annotations 221, 813 and 78, 1,112 in all; commons-io 2.15.1 339 (`unzip -Z1 <jar> | grep -c
  '\.class$'`, the jars from the read-only Gradle cache, the SHA-256 prefixes of `docs/notes/c2-t1zf.md`).
- The largest real document's class side is guava's whole document: 1,242 to 1,245 names.

## 5. Files

`docs/notes/c2-t1zh/` (committed; SHA-256):

| File | SHA-256 |
|---|---|
| `gen.py` | `66a1dec6cd462096fdda2509946bbe05bbb359b8ea75458bc1ffa027e0e2cba8` |
| `probe.sh` | `ab91f651910af98097fa8a210797f7a9ec3cf055966b52f4f1712149bcec9bde` |
| `listing.sh` | `d870b2353a91258fba8a93fb36aff31118dc56234a3f86c2aaa4a72c428d7261` |
| `unit.sh` | `8422d8406c7deb3697390b3a6e769960d55e005803ff0947541f59b0bc207af5` |
| `variant.py` | `5700b9a87f9d8361dec4cc5f8a65e543c12283d4b4544493c2b3a037dfbc6e76` |
| `numerals.py` | `18ddde525aa882ec982613a3e692119bad0d8e0ffaed702bd13a84397b2d39fb` |
| `depth.py` | `38fc8dc61ce1b88b92c401ec0f4999693a0f06119a18b95b2e8119d7620b2222` |
| `classes.py` | `b9a150bd29c70dc5f49aacb015936387c27d8452e8bb92c0bece1c558fb34f74` |

The data (packages, listings, logs) are under `build/c2t1zh/` and are not committed: each is rebuilt by its command in a
few seconds (the 1,040-record probe in about six minutes). `review/M12-T7k`'s evidence is under `build/m12-t7k-review.*`.
