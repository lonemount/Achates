# C2-T1zo: the covering set's shape resolved as the IR resolves each reference, and its numbers measured again

Architect, 2026-11-26, branch `C2-T1zo` from `90f65083a` (`Merge C2-T1zm`), lane S1 (cores 12 to 15), this container 16 GB. The record of decision "C2-T1zo". Scans and emission with no Lean build; no gate and no timed run. Raw outputs stay under `build/` (CLAUDE.md, raw evidence): each has its command, size and SHA-256 in section 6. The programs are in `docs/notes/c2-t1zo/`.

## 1. The scan again

- **Why again.** Decision "C2-T1zm"'s worktree and its caches are gone, so all 6,000 units were emitted again, by the same route.
- **The code.** C2-T1n's install, copied from the one C2-T1zn built from `git archive 06d18f4a9` (C2-T1n's head, unchanged since). It was copied to `build/C2-T1zo/install` and read only from there. Under `frontend/`, `generator/` and `scripts/`, `git diff --stat main 06d18f4a9` names only `TvEmitter.java` and its test, so this is decision "C2-T1zm"'s code: `main` with C2-T1n's emitter. `docs/notes/c2-t1zm/ShapeScan.java` is compiled against it unchanged.
- **The command.** `docs/notes/c2-t1zo/run-scan.sh <root> 20261116 9999`. It is C2-T1zm's script with this branch's paths: the sources once, then one JVM per compiler, beside each other.
- **The result.** Each compiler exits 0 with 2,000 units: ecj in 1,043 s, javac in 1,170 s, kotlinc in 5,091 s, most of it the Kotlin compiler on 9,999 sources. None of these is a cost record.
- **Checked against what was measured before.**
  - The first 200 ecj units are byte-equal to C2-T1zn's (`wt/C2-T1zn`, read only) in `.achates-ir.json`, `.achates-manifest.json`, `Tv.lean`, `Ir.lean` and `Funs.lean`: 1,000 files, 0 differ.
  - On this scan, column E (C2-T1zm's shape, kept in `docs/notes/c2-t1zo/shapes.py` unchanged for comparison) gives C2-T1zm's counts exactly:
    - shapes: ecj 122,875 (119,073 seen once) and javac 123,149 (119,398); kotlinc 129,543 (124,408);
    - covering set by `docs/notes/c2-t1zm/cover.py` itself (k = 2, 100 whole units): ecj 180,380 theorems in 514 documents (69.0% of the IR body bytes), javac 180,554 in 515 (70.3%), kotlinc 188,016 in 543 (68.5%), on `cover.py`'s input made from these rows (`asE-<compiler>.tsv`, column E in its column 5). With the whole units: 548,950 of 1,795,822 theorems in 1,572 documents.

## 2. Every lookup of `shapes.py` and `ShapeScan.java`, read against the IR, the emitter and the semantics

Readers cited:
- the IR: `frontend/ir/src/main/java/achates/ir/Ir.java` and `IrWriter.java`; `docs/ir-spec.md` 2.6 and 2.7;
- the emitter: `TvEmitter.java` at `06d18f4a9`, the classes `Kinds`, `ActivationSchedule` and `ClassSchedule`;
- the semantics: `lean/AchatesExec/Sem/State.lean` and `Sem/Words.lean`.

**`docs/notes/c2-t1zm/shapes.py`** (column E):

| # | Lookup | What the readers do | Verdict |
|---|---|---|---|
| L1 | `recs[m['id']]`: method records by `id` | `Call.target` is a method id. `Kinds.call` and `ActivationSchedule.method` follow it, and Lean's `findMethod` looks it up by exact id. | Right key, but in one map shared with classes and constants. |
| L2 | `recs.setdefault(c['name'], …)`: class records by `name` | `doc.classNamed` and Lean's `findClass` look up the dotted binary name; there is no name twice (V-CLS-1). | Right key, but in the same shared map. |
| L3 | `recs.setdefault(c['name'], …)`: constants by the bare field `name`, first record kept | `StaticPlace` carries a `FieldKey` (class, name, type). The emitter's `Kinds.place` records `s.key()` and `prepareConstant` looks the key up. Lean's `constantsAgree` reads only the constants whose key is in `reads doc id`. | **Wrong.** A method's `GRID` resolves to the document's first `GRID`, usually another program's (C2-T1zn's witness). |
| L4 | `refs`: every string of a record that equals a key of L1 to L3 | References are typed nodes (below). | **Wrong** in five ways: (a) a static read's `name` goes through L3; (b) a field's, local's or other value's string equal to a key would be taken as a reference (none is measured, none is excluded); (c) a class named only inside a type descriptor (`Lgen/G0000Obj;`) is never equal to a dotted name, so it is not reached, although `Kinds.ty` and 2.6 rule 1 read it; (d) a class's subclasses (2.6 rule 4, the leaf rule: a missing record is read as a fact) and a method's own class are not strings of the record, so they are not reached; (e) a constant's `class` string reaches its holder's record, which no reader reads through a constant (harmless: finer). |
| L5 | `man.get(key, '')`: manifest records by method id | The manifest is keyed by method id. | Right. |
| L6 | `Tv.lean` lines by a quoted method id (columns O and T, not the shape) | Commands name the method by its id. | Right for its purpose. |
| L7 | `-- tv-method:`, `-- tv-kinds:`, `-- tv-covered:`, `theorem`: by the current method marker | Written per method by `TvEmitter`. | Right. |
| L8 | `TOK.search(mid)`: the method's program token, replaced in every reached record | — | Right only if every reached record is of the method's program. Through L3 and L4 they were not: another program's `GRID` kept its digits. |
| L9 | `strip`: every `line` member dropped | `IrWriter` writes `line` only for a source line (statements and reasons); `Ir.lean`'s term has none. | Right. |

**`docs/notes/c2-t1zm/ShapeScan.java`** resolves no record; each of its lookups is the product route's own:

| # | Lookup | Verdict |
|---|---|---|
| S1 | The run directory `build/gen/s<seed>-n<count>` below the given root | Exact path; `gen-step.sh`'s layout. |
| S2 | `CommandStore.create(<cache>, null, root)` | A fresh memo store per scan; it holds emission keys only. |
| S3 | `GeneratedEntries.read(<run>/Generator.MANIFEST)` | The generator's entries by program, as the route reads them. |
| S4 | `DiffUnits.class.getDeclaredMethod("generated", List, PrintWriter, Path, String, GeneratedEntries)` | By name and exact parameter types; absent means an exception, never another method. |
| S5 | `new DiffUnits(root, 12, root/build/fixtures, [], seed, count, 5, store)` | The route's own constructor. Whatever it reads, its packages are byte-equal to C2-T1zn's, and E gives C2-T1zm's counts (section 1). |

The other programs that select with the shape had the same bare-string reach.
- `docs/notes/c2-t1zm/cover.py`'s callees are strings equal to a method id. Method ids occur only as call targets, so its counts agree with the resolved reach (section 4).
- C2-T1zn's scratch `SizeFirst.java` used `references` in the same way. It also skipped the whole units' programs when choosing, which `cover.py` does not (section 4).

## 3. The shape, corrected: column R of `docs/notes/c2-t1zo/shapes.py`

The shape of a method `m` with a theorem in document `D` is a SHA-256 over:
- the compiler;
- `m`'s IR record and manifest record;
- the closure of `m`'s references, each resolved in `D` as the readers below resolve it: per node, the record it resolves to, or the word `absent`. Nodes are written as `[kind, key]` in the order of that text.

`line` members are dropped. `m`'s program token is replaced by `G`. Nothing else is changed.

| Reference | Where the IR has it | Resolved | Readers |
|---|---|---|---|
| a method | `call.target`; the manifest's `callees` and `externals` | by exact id in `D.methods`, with its manifest record, then its own references | `Kinds.call` (`targets`), `ActivationSchedule.method`; Lean `findMethod` |
| a constant | `static` (`class`, `name`, `type`) | by its `FieldKey`, all three, in `D.constants` | `Kinds.place` (`reads`), `ActivationSchedule.reads` and `prepareConstant`; Lean `constantsAgree` over `reads doc id`; 2.7 |
| a class | `field.class`, `new.class`, `test.class`, `throw.class`; the classes inside every type descriptor: params, `ret`, locals, `const`, `newarray`, `multianewarray`, the static key's type, a field record's type, a constant node's type; and the class of each reached method's id | by exact dotted name in `D.classes` | `Kinds.ty` and `thrown`, `ClassSchedule.chain` and `exceptions`; Lean `findClass` and `classChain`, and `methodClass` (`Sem/Words.lean`, read by `Sem/Tv.lean`) for the method's own class; 2.6 rules 1 and 3 |
| from a class record | `super`; `permitted`; its fields' types | the same | `classChain`, `Kinds.ty` (sealed), `typingEdges`; 2.6 rules 2, 3 and 5 |
| the subclasses of a class that has a record | the records of `D` whose `super` names it | by exact name | 2.6 rule 4 and "What a reader takes from rule 4" (a missing subclass is read as a fact: the leaf rule) |

**Internal references stay in the record's own bytes and are not resolved outside it:**
- locals and parameters by name;
- loop and block ids and the targets of `break` and `continue`;
- outline ids;
- a constant's array node ids;
- a field's name inside its class record, whose chain is in the closure.

**Every member of every node kind is read by a table** (`EXPR`, `STMT`, `METHOD`, `PARAM`, `RET`, `LOCAL`, `CLASS`, `FIELD`, `CONST`, `CARRAY`, `MANIFEST` in `shapes.py`). A kind or member that no table names stops the program (exit 2), so a reference kind added to the IR later is not skipped unread. No run stopped: the tables name every kind and member of the 6,000 units.

**What the shape does not hold: the document around the method.** These reads are of a whole list, not of a record that a reference resolves to:
- `ClassSchedule.prepare`'s queries over every class record of `D`, with its `class_predicate`, `variants`, typing and decoders;
- `classFieldTargets(doc.classes())`;
- the writer sources and the positions in the ordered lists (`constant_ordered`, `select_ordered`, `class_position`);
- the superclass index;
- `document.size`;
- the classes of `D` under a class that has no record (`java.lang.Object`).

They hold other programs' records by construction, so a shape that held them would hold another program. As decision "C2-T1zm" item 1 says, the whole units and the covering documents' own builds are for them.

**Measured** (section 4): R is never finer than E where E is right. No E class holds two R shapes, in any compiler, although R reaches more (descriptor classes, subclasses, the method's own class); those records are fixed per program. R merges only the classes that L3 split.

## 4. The redundancy measured again (`curve.py`, `cover.py`, `compare.py`)

Commands: `shapes.py build/gen/s20261116-n9999/lean build/C2-T1zo/shapes-<c>.tsv <c>`, then `compare.py`, `curve.py` and `cover.py <tsv> <c> 5 --docs build/C2-T1zo/docs-<c>-R.tsv 1 2 3` (column 6 for E).

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| Method records; with a theorem | 601,947; 601,944 | 601,947; 601,944 | 621,945; 591,934 |
| **R: distinct shapes** (E) | **107,539** (122,875) | **107,813** (123,149) | **107,772** (129,543) |
| R: seen once (E) | 102,185 (119,073) | 102,510 (119,398) | 102,501 (124,408) |
| R: repeated shapes; the theorems they hold | 5,354; 499,759 (83.0%) | 5,303; 499,434 (83.0%) | 5,271; 489,433 (82.7%) |
| R: new shapes a unit over the last 200 units: mean (least, most) | 51.0 (43, 59) | 51.2 (43, 59) | 51.2 (43, 59) |
| R: units with no new shape | 0 | 0 | 0 |
| R: shapes seen 100 times or more; the unit where the last first appears | 278; 31 | 278; 31 | 247; 31 |
| R: shapes seen 10 times or more; the same | 1,172; 862 | 1,160; 862 | 1,129; 862 |
| R with more than one O; E with more than one O | 0; 0 | 0; 0 | 0; 0 |
| R classes holding more than one E (theorems): what E split by another program's first record | 2,516 (19,958): `gridSum`, `tableSum` | 2,516 (19,958): the same | 2,733 (29,957): with `companionValue` |
| E classes holding more than one R (theorems): what E merged | 0 | 0 | 1,376 (2,900): all `companionValue` |
| Theorems reaching a record of another program, by R | 0 | 0 | 0 |

**The curve by R: distinct shapes after the first N units.**

| N | 1 | 10 | 50 | 100 | 200 | 300 | 500 | 750 | 1,000 | 1,250 | 1,500 | 1,750 | 2,000 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| ecj | 177 | 944 | 3,642 | 6,783 | 12,706 | 18,466 | 29,487 | 42,878 | 56,076 | 69,066 | 81,976 | 94,768 | 107,539 |
| javac | 177 | 944 | 3,642 | 6,786 | 12,712 | 18,480 | 29,530 | 42,960 | 56,187 | 69,209 | 82,162 | 94,997 | 107,813 |
| kotlinc | 173 | 920 | 3,611 | 6,755 | 12,681 | 18,448 | 29,498 | 42,928 | 56,155 | 69,172 | 82,126 | 94,961 | 107,772 |

A straight line, as under E. The first 500 units of a compiler hold 27.4% of its shapes; the first 1,000 hold 52.1%.

**What E merged under kotlinc** (one case, `c0000`): `gen.G0003#companionValue(I)I` reads `gen.G0003Constants.BIAS:I` = 14, and `gen.G0004#companionValue(I)I` reads `gen.G0004Constants.BIAS:I` = −13. E resolved both `BIAS` names to the document's first, `gen.G0000Constants.BIAS` = −8. So the two methods had one E shape and two R shapes.

**The covering set** (`cover.py`, decision "C2-T1zm"'s rule, k = 2 and the first 100 units whole unless stated):

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| R: k = 1, 2, 3, no whole units: theorems built | 132,889; 138,201; 142,319 | 133,081; 138,365; 142,472 | 133,039; 138,292; 142,368 |
| R: k = 1, 2, 3, 100 whole units: theorems built | 154,908; 165,898; 169,634 | 155,097; 166,072; 169,797 | 154,586; 165,561; 169,286 |
| **R, k = 2, 100 whole:** documents; theorems in them and in the whole units; share of the theorems; of the IR body bytes; not built | **463**; 135,790 + 30,108; 27.56%; 64.5%; 436,046 | **463**; 135,964 + 30,108; 27.59%; 66.0%; 435,872 | **463**; 135,953 + 29,608; 27.97%; 64.2%; 426,373 |
| Shapes held fewer than min(k, times seen) times | 0 | 0 | 0 |
| E, k = 2, 100 whole (C2-T1zm): documents; theorems | 514; 180,380 | 515; 180,554 | 543; 188,016 |
| Whole-unit theorems whose shape the whole units hold once (chosen again, as C2-T1zm's rule does) | 6,124 | 6,130 | 6,130 |
| R, k = 2, the whole units' programs skipped (C2-T1zn's `SizeFirst.java` reading, not the rule): theorems; documents | 159,505; 441 | — | — |

In all, by R: 497,531 of 1,795,822 theorems (27.70%) in 1,389 documents and 300 whole units, 64.9% of the IR body bytes, and 1,298,291 not built. By C2-T1n's 1,614 worker hours for the whole row (decision "C2-T1zm"'s arithmetic): 447 to 1,047 worker hours, 45 to 105 hours at 10 units at once. Decision "C2-T1zm" had 548,950 theorems (30.57%, 69.2%) and 49 to 112 hours.

## 5. A covering document's check (`CoverEmit.java`, `check-cover.py`): the step C2-T1zn stopped at

Commands:
- `cover.py <tsv> <c> 5 [--units 200] --docs build/C2-T1zo/docs[200]-<c>-R.tsv 2`;
- `java -cp build/C2-T1zo/cover-classes:build/C2-T1zo/install/lib/* achates.cli.CoverEmit <root> <c> <docs> <out> <index>...`, with `CoverEmit.java` compiled against the install;
- `shapes.py <out> <tsv> <c>`;
- `check-cover.py <stock tsv> <cover tsv> <docs> [col]`.

The whole set's runs go through `run-cover-all.sh`.

**The first 200 units of each compiler**: the step C2-T1zn stopped at, by the decided rule, with the whole units' programs chosen again where their shape is held once.

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| Documents | 51 | 51 | 51 |
| Largest by IR body bytes: index; theorems; bytes | 34; 294; 1,222,040 | 34; 294; 1,301,655 | 34; 294; 1,412,313 |
| Theorems in the documents; equal to their stock R; differ; missing; extra | 14,692; 14,692; 0; 0; 0 | 14,701; 14,701; 0; 0; 0 | 14,701; 14,701; 0; 0; 0 |
| By E: differ | 1,130 (`gridSum`, `tableSum`) | — | — |

ecj's document 34 holds:
- the programs `gen.G0676` to `gen.G0695` of units `c0135` to `c0139`;
- 244 entries (SHA-256 of its entries field with a newline: `a6225cadf69a4349f9d83c73b7b0e04c28caede434f2942ff5bf2723ae6ce657`);
- 294 method records.

Its `.achates-ir.json` is 1,681,656 bytes, SHA-256 `27e6489c638f97a6b84eee3c02eea3b3dd9ccdf07f1b09d25df8eb1c46ae4d6d`; its `Tv.lean` is 1,314,586 bytes. All 294 R equal; by E 28 differ (`gridSum`, `tableSum` of its programs).

Under C2-T1zn's reading (whole units' programs skipped), the first 200 ecj units give 27 documents. Their largest, document 9 (19 programs, 240 entries, 287 theorems, 1,216,598 bytes), also has 287 of 287 equal by R, and 730 of the 7,658 theorems of the 27 differ by E. By E the same reading gives C2-T1zn's 27 documents, whose largest has 299 theorems and 1,145,295 bytes.

**The whole set:** every covering document of the three compilers.

| | ecj | javac | kotlinc |
|---|---:|---:|---:|
| Documents | 463 | 463 | 463 |
| Theorems; equal to their stock R; differ; missing; extra | 135,790; 135,790; 0; 0; 0 | 135,964; 135,964; 0; 0; 0 | 135,953; 135,953; 0; 0; 0 |
| Largest by IR body bytes: index; theorems; bytes | 456; 297; 1,377,261 | 458; 296; 1,445,812 | 431; 298; 1,543,227 |
| Most programs; entries; method records; class records; constants in one document | 24; 250; 300; 24; 32 | 24; 250; 300; 24; 32 | 24; 250; 300; 24; 34 |
| The stock units' most method records; class records; constants | 310; 30; 10 | 310; 30; 10 | 320; 30; 15 |
| The stock unit with the most IR body bytes: unit; bytes; theorems | `c1979`; 594,611; 302 | `c1979`; 618,579; 302 | `c1979`; 676,845; 297 |

The covering documents hold no method record without a theorem. A covering document's IR body bytes are up to 2.3 times the largest stock unit's: the drawn methods are the long ones.

## 6. Raw files (not committed)

| File | Bytes | SHA-256 |
|---|---:|---|
| `build/C2-T1zo/shapes-ecj.tsv` | 77,134,535 | `a6ae600af4e134eed455acc45dc40113a38919a827bfd46ab979a3bbbbbfe6b2` |
| `build/C2-T1zo/shapes-javac.tsv` | 78,340,869 | `9da69cf20a38838e68ef43199fdc001a8659c2c297944ff29ffb9f4814f2c0e4` |
| `build/C2-T1zo/shapes-kotlinc.tsv` | 86,615,160 | `338479a75b00581a4be13c831f72b2248ae3bbb8ea9693af4c4431a90e63d635` |
| `build/C2-T1zo/docs-ecj-R.tsv` | 2,370,181 | `5a536fe85a4dd6b7ad9dacd0f144677e8c07573c2b3c11d9fcbaaa33f47e9a5f` |
| `build/C2-T1zo/docs-javac-R.tsv` | 2,374,503 | `79beceb4a92967e3e172070913bf184946cf5df2e0bbcadefebf9685e208ff99` |
| `build/C2-T1zo/docs-kotlinc-R.tsv` | 2,374,325 | `8784d000a2d404d1d55063438b15f6a4a3d41b1d065ec592f07778665c153418` |
| `build/C2-T1zo/docs200-ecj-R.tsv` | 261,076 | `04cf4811e00236955eeb739b1953367973c1e75b7ee46b4467cc2b6348d7f3e8` |
| `build/C2-T1zo/docs200-javac-R.tsv` | 261,257 | `730a692c569fa8a01b1aa82c37eb3e0b39b8f9b4a3d42f6797d44d8177ee7bba` |
| `build/C2-T1zo/docs200-kotlinc-R.tsv` | 261,259 | `1a3962b2c5c2001bdcb178980923adc3b499a2b490e6c588b7cc350f992b6d6a` |
| `build/C2-T1zo/cover-all-ecj.tsv` | 16,714,461 | `348771dbda270d38b50e9fa52e6e98c14114e2796e6dda2265d272f3c7dba031` |
| `build/C2-T1zo/cover-all-javac.tsv` | 17,006,606 | `c477ef5fe7aa9e263e3622ae00b9bd808e416bd3732fb1e39114a621eba32a1e` |
| `build/C2-T1zo/cover-all-kotlinc.tsv` | 17,278,236 | `cba8e73ffe369b7e419fb58404ad77a305157afe1e624ef030afdace5c391582` |
| `build/C2-T1zo/check-cover-all-ecj.log` | 72,703 | `db47ed5e221c2013ed9957575c33d58ee12ca769ba9745ecd481468da72313f6` |
| `build/C2-T1zo/check-cover-all-javac.log` | 72,756 | `25001f41d40c4cb3ec6a63d5d4a8a1c89bc831799635627b48db01c68489ecfc` |
| `build/C2-T1zo/check-cover-all-kotlinc.log` | 72,778 | `8345b426812406853bd5259ae32654f8de072ed0559ef44aa3c43447d3d82f1c` |
| `build/C2-T1zo/check-cover-R.log` | 8,077 | `b6fcbbbf5862c719abd1388206ea384886161e57b95ea6fc1f8cc151531df449` |
| `build/C2-T1zo/check-cover-E.log` | 13,280 | `dbae9bef1199e99baff088af482805f5b2fd6cef1faa8f2dc0db74850569da0b` |
| `build/C2-T1zo/check-cover-R-javac.log` | 8,090 | `d277d1b5ee47c7f9c39562ffe6b6e83262684b240ce324ecc08f741db88bda1b` |
| `build/C2-T1zo/check-cover-R-kotlinc.log` | 8,092 | `2d6bce728671d49c3813e77a01429e5e61e0abdcf327f4129d76daeb0b97e395` |
| `build/C2-T1zo/scan/run.log` | 217 | `c5d72990eb62d028465ab1f31093c83845c1bcd5e5207397a40948cb198f2b35` |

Also under `build/C2-T1zo/`:
- the packages: `build/gen/s20261116-n9999` (the scan), `cover/` (the first 200 units' documents) and `cover-all/` (the whole set's);
- the logs: `compare-<c>.log`, `curve-<c>.log`, `cover-<c>-R.log`, `zmcover-*-ecj.log` (C2-T1zm's `cover.py` on these rows);
- the install copy and the compiled drivers.

Each is made again by the commands above.
