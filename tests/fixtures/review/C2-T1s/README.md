# C2-T1s review set: bounded document lists in the IR's Lean-term writer

The change: `IrLeanWriter` (frontend/ir) writes the document's methods and constants through `RecordWriter.records`, as it
wrote the classes, and `records` cuts a list of more than 256 part names into named lists of part names, level by level
(decision "C2-T1r", item 1).

**The property.** The writer writes no list of the document longer than `RecordWriter.LIMIT` (256): its methods, classes and
constants, the list of part names that `RecordWriter.records` joins, and each list of part names it adds. Joining the parts in
order gives the list written as one literal. A document whose lists are all within the bound is written byte for byte as
before. The validation check (`lean/AchatesProof/TvCheck`, unchanged) compares every constant the fresh writer writes, so a
package above the bound whose part differs from the fresh writer's, is missing, is in another order or is named twice is
refused (`ir.term`).

`run.sh [--deep] [<repo root>]`; the header of `run.sh` says what each part runs in the gate and under `--deep`.

| File | What it is |
|---|---|
| `run.sh` | the driver: documents, the cut alone, the kernel, the check |
| `tools/Docs.java` | builds the documents from the IR's records (`m`, `k`, `c`, `r`, `s`, `e`, `l`, `o`, `n` and the packages' `g`, `p`), writes the IR file, the writer's text and what each list holds; calls `RecordWriter.records` alone by reflection |
| `tools/check.py` | a reader of the writer's text from the decision's three forms; the reader's controls; the modules for the kernel (its `eval` form, for sizes `rfl` is not for, is not run by `run.sh`: 7.9 GB at 65,537 methods) |
| `tools/packages.py` | the plants of a package's `Ir.lean` and the judge of the check's answer |
| `expected/within.sha256` | SHA-256 of the text that main's writer (before the change) wrote for each document within the bound |

No file here carries the fixture marker: the documents are built by `tools/Docs.java`, and the judged results are the lines
of `run.sh`.

**The documents.** `<family><n>`: `m` n refused methods; `k` one method that reads n constants; `c` n classes without
fields; `r` n classes, one of n - 1 fields; `s` one method of n statements; `e` the same, the statements equal; `l` n locals;
`o` n outlines; `n` class, method and field names that imitate the writer's part names (`classes`, `methodsmethodspart0`,
`part0`). Sizes 0, 1, 255, 256, 257, 600 as each family allows, and 65,536, 65,537 for `m` and `r` (a document's methods,
classes and fields; no document has 0 methods: the writer refuses it, V-DOC-2). Until C2-T1zc `k`, `s`, `e`, `l` and `o` also
ran at 65,536 or 65,537 under `--deep` ("Sizes" below).

**`expected/within.sha256`.** Made once from main's writer (the merge base `ccda7e3a4`'s, unchanged on main through `aa8e01517`; `git show main:frontend/ir/src/main/java/achates/ir/IrLeanWriter.java`,
compiled alone and put before the installed jars on the class path of `Docs write`). A line changes only if a list within the
bound is written otherwise, which decision "C2-T1r", item 1 (d) forbids.

**The packages.** `g257`: 256 refused methods and one accepted. `p600`: 600 methods (three lifted, of which the checker accepts
one: the two that name the classes and read the constants return an array parameter, `ALIAS_RETURN`), 286 classes, 300
constants. (Until C2-T1zc also `q300`: one method of 65,537 statements, whose list of 257 part names was cut into two named
lists; "Sizes" below.) Each validates as the tool writes it; each plant changes `Ir.lean`, builds, and
is refused at `ir.term` (since C2-T1n with its record uncovered where `Tv.lean` as written stops: "C2-T1n" below).

## Sizes (C2-T1zc, reviewer, 2026-11-22)

**The instruction.** The person to the operator, 2026-11-21 about 18:02 -0800: "make sure all the generated test cases are
closer to real life code and don't go too extreme which wastes resources". Decision "C2-T1zb" makes it a rule (every generated
test input within the sizes real code reaches: a method of at most about 800 statements and 140 locals) and names this set:
`--deep`'s method lists of 65,536 and 65,537 statements, locals and outlines, past what a class file holds; part 2's cut keeps
the writer's second level. The set's reviewer made the change; no comparison, rule of a result or verdict of a kept input
changed.

**What went** (`--deep` only; the gate's part is what it was): the documents `k65536`, `k65537`, `s65536`, `s65537`, `e65537`,
`l65537` and `o65536` (one method of that many statements, locals or outlines), and the package `q300` with its plants
`statements-parent-order` and `statements-parent-skips` (a method of 65,537 statements).

**The purpose the set keeps, and where.**
- *The writer's second level of part names* (a list of more than 256 part names cut into named lists): part 2, `Docs levels`,
  calls `RecordWriter.records` for each kind up to 65,537 and 131,073 part names, with no document, and `tools/check.py levels`
  reads every level; part 3 proves a list of 257 and of 513 part names equal to its literal in the kernel.
- *A document with a second level:* `m65536`, `m65537`, `r65536`, `r65537`, `r65538` stay (methods, classes and fields are a
  document's lists, which the rule does not count as sizes).
- *The check refuses a changed part:* `g257` and `p600`'s sixteen plants, as before. What went with `q300` is the same refusal
  for a list of part names one level up; the check compares every constant the fresh writer writes, a named list of part
  names as any part, and no class file reaches that level in a method.

No check of the set needs a size above the envelope: a method list of more than 65,535 entries cannot come from a class file.

## C2-T1n (reviewer, 2026-11-27): a plant's `Tv.lean`

**What changed.** Until C2-T1n a plant changed `Ir.lean` only and `Tv.lean`'s theorem still closed on it, so the package built
and the check was asked. C2-T1n's library reads `Ir.doc`'s lists through the writer's parts and by their order (decision
"C2-T1r", item 1, "The source"; decision "C2-T1zj", every lookup by the list's order), in preparation lines the emitter writes
above the theorems (decision "C2-T1m", item 1 (a)). On a changed document those lines stop (`tv.order.key.lt` on a record named
twice, `Unknown constant` on a part gone, `tv.source.bound` on a moved cut), the package as written does not build, and
`run.sh` failed 1 plant in the gate's part and 16 under `--deep` with "the package does not build, so the check was not asked".
That is the branch doing what the decisions ask, and an old expectation of the set (a theorem that closes on a changed list).

**The repair, by the set's rule** (a plant builds, the check is asked, the check refuses at `ir.term`). The property is the
check's, whatever `Tv.lean` holds; the library is not trusted for it. `run.sh` builds each plant as written first. Where the
build stops in `Tv.lean` alone (every error a line of `Tv.lean`; `Types`, `Consts`, `Funs` and `Ir` built), `tools/packages.py
uncover` makes the author's next move: the record says `tv-covered: no` and `Tv.lean` holds no preparation line and no
theorem. That package builds. Without its comparison of `Ir.lean` the check would pass it as uncovered, exit 0, with its
summary line; the judge is unchanged (first refusal `<package> ir.term`, exit 1, no `ok` line, no summary line). Each `PASS`
line says which `Tv.lean` was judged and, for the uncovered form, the first error of the build as written. A plant that still
builds as written (`methods-root-skips`, `constants-root-skips` at C2-T1n) is judged as before; nothing pins which do.

**Its control** (`--deep`). `uncovered-control`, for each document: the honest package, `Ir.lean` as written, with its record
uncovered. The check passes it (`tv-check: 1 accepted, 0 validated, 1 uncovered`, exit 0), so a plant's refusal comes from its
`Ir.lean` and not from the uncovered `Tv.lean`.

**Cost.** The gate's part, with the plant built twice (as written, then uncovered): 42.6 CPU seconds (user + sys) on a quiet
lane, 2026-11-27, against the cap of 60 a set; the control stays under `--deep` for that reason. `--deep`: 44 `PASS` lines (2
honest, 2 controls, 18 plants of which 16 are judged with the record uncovered, and the documents', cut's and kernel's lines).
