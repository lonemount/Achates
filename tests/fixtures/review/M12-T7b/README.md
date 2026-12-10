# M12-T7b — the validation check's Lean program (round 1)

The review: `docs/reviews/M12-T7b.md`. The program: `lean/AchatesProof/TvCheck/`.

**The property.** A theorem is validated only when it is the method's: the methods are the manifest's ACCEPTED entries; the
expected statement is built by the check from the manifest, the IR file and the library, never read from the package, and
compared as kernel terms; `Ir.doc` equals the term elaborated from the IR file; the interpretation holds only the library's
instances and those that `Types` declares by its two commands; the theorem rests on the three standard axioms only; a missing,
empty, swapped or extra theorem is refused by its rule. And a package that `achates lean` writes is not refused for what it is.

**How a case runs.** `bin/achates lean` writes a package, `tools/plants.py` edits it, `scripts/lake.sh` builds its five modules,
and the check runs on it by the review request's command line. A plant passes when the check exits 1 with a `refused` line and
no `ok` line (for a round-1 plant, by the rule the request names). An honest form passes when the check exits 0 with the
summary that its manifest and its `Tv` records give.

`run.sh [<repo root>]` is the gate's part: the one case `shadow` (one run of the check is about 27 CPU seconds).
`run.sh --deep [<repo root>]` runs every case; `CASES="a b" run.sh --deep` runs some.

| Case | What it is | Wanted | Round 1 |
|---|---|---|---|
| `shadow` (gate) | F1: the package has a module `Conformance.Main` (the library's build has one) with `axiom Conformance.okInt : False`; the function returns 1 where the IR returns 0; the theorem is proved from the axiom | refused | **accepted** |
| `helper` | F1's twin: a module of the package's own (`Helper.Lemma`) that `Tv` imports and uses | accepted | accepted |
| `honest` | the package as written | accepted | accepted |
| `zero` | F2: golden `javac/java/ownership/OwnArgsDisjoint`, a class, its zero value in `Types` as the emitter writes it | accepted | **refused**, `types.command` |
| `flags` | F2: golden `kotlinc/kotlin/spec/KtUnsignedTypes`, the field flags spelled `_root_.Bool.true` | accepted | **refused**, `types.command` |
| `record` | F6: golden `javac/java/spec/NamesSorryMethod`, the record of an id that holds a forbidden word | accepted | **refused**, `input.schema` |
| `extra` | F3: a second `Sem.tv` theorem in `Tv`, about a function of no manifest entry, from an axiom | refused | **accepted** |
| `misdef`, `misaxiom`, `mismdata`, `misforall`, `misalias` | F4: a `Sem.tv` statement proved (or assumed) in another module, as a definition, an axiom, under `mdata`, with a parameter, under a reducible name | refused | **accepted** (all five) |
| `alias` | F5: a `Sem.Abs` instance in `Funs` under a reducible name of the class | refused | **accepted** |
| `swap` | P1 and `binding`: the theorem is about another function | `statement.term` | refused |
| `instance` | P2: a `Sem.Abs` instance in `Funs` | `instance.module` | refused |
| `bvdecide`, `native`, `sorry` | P4, `native`, and a proof by `sorry` | `axioms.standard` | refused |
| `missing`, `empty`, `manifest` | no theorem; no theorem and no entry; the manifest names another function | `theorem.missing` | refused |
| `words`, `writes` | the manifest's words or writes differ from the theorem's | `statement.term` | refused |
| `doc` | the package's `Ir.doc` and its function agree with each other and differ from the IR file | `ir.term` | refused |
| `typesolean` | the package's `Types` product holds a class that its `Types.lean` does not | `types.term` | refused |

Files: `run.sh`; `tools/plants.py` (writes the packages; judges nothing); `inputs/plant.ir.json` (one method, `return 0`).
No file here carries the fixture marker: the judged inputs are packages, made at run time under `build/`.
