# Review set M12-T7d: the zero values of a package's `Types` module

Review: `docs/reviews/M12-T7d.md`, round 1. Code under review: `lean/AchatesProof/TvCheck/Source.lean`
(`admittedTypeCommand`, `classZero`, `checkClassZero`, `elaborateSource`, `checkTypesDirectory`), `Stages.lean`
(`checkGoldenTypes`), `Main.lean` (`--check-types`).

**The property.** Beside its imports and the two commands `achates_class` and `achates_node`, a package's `Types`
module holds a definition only as a class's zero value: named `<C>.«#zero»`, of type `<C>.«#T»` that an earlier
`achates_class` command of the module declares, its value as the kernel holds it equal (`Expr.equal`, no reduction) to
the term the check builds itself from that class's structure, every field at its type's zero (`docs/ir-spec.md`
section 1; `docs/naming.md`, "The zero object"). Any other command, module documentation included, is refused by a
rule's name. Every `Types` module that the emitter writes is admitted.

`run.sh [--deep] [<repo root>]`; `CASES="<group> ..."` runs only the named groups. No file here carries the fixture
marker: every module is an input of a driver, judged against a verdict the driver's table gives. No timed assertion.

| File | What it is |
| --- | --- |
| `run.sh` | the driver: groups `source`, `corpus`, `package` (the gate's part) and `goldens`, `live`, `plants` (`--deep`) |
| `tools/Probe.lean` | each listed module through the checkout's `elaborateSource … true`, in the environment of the validation's stage 1 (its two imports); one line per module: `admitted <zero definitions> <constants>` or `refused <rule> <detail>` |
| `tools/cases.py` | 264 hand-written modules with their expected verdict and rule (52 honest forms, 212 plants), and the edits of an emitter-written package's `Types.lean` (`PACKAGE`) |
| `tools/goldens.py` | the set's own reading of an emitter-written `Types.lean`: the zero of each class derived from its field binders and compared with the text; one plant of a value and one of a name for each module; the judge |
| `inputs/classes.ir.json` | 25 class records (one sealed node with two variants): every primitive, arrays of every primitive to three dimensions, class and node references, nested and empty classes, the default package, fields named by the four forbidden words and `zero`, `T`, `mk`, `none`, classes named `…BitVec.ofNat`, `…Option.none`, `A` and `A.A` |
| `inputs/small.ir.json` | two class records (five fields, none), one method: the package of the plants |

**What is judged.**

- `source` (gate): the 264 hand-written modules; the emitter's `Types` of `inputs/classes.ir.json`, which must hold one
  zero for each class that is no node, each equal to this set's reading, and is admitted, its two plants refused; every
  16th golden `Types.lean` (137 files) with its plants. Honest forms: every field type, flags, nodes, names below
  names, names of the literals' own constants, and other spellings of the same kernel term (`h-twin-*`: a rooted name,
  parentheses, `BitVec.ofNat 32 0`, `0x0#32`, `none`, `false`, another field order), which the rule admits. Plants: a
  nonzero value of every field type, zero only after reduction (`256#8` … `18446744073709551616#64`, the numeral `0`,
  `BitVec.zero 32`, `Inhabited.default`, another zero's field), another name, another class's type, a class declared
  later or by `achates_node` or of the library, a type that Lean reads as another class's (`p-captured-type*`: only the
  comparison of the kernel type refuses it), every modifier, binder, `deriving`, `where`, termination clause, every
  value syntax outside the grammar, module documentation in every place, and 63 other commands.
- `corpus` (gate; two more with `--deep`): the program's `--check-types` exits 1 on a corpus with one nonzero value or
  one renamed zero, naming the rule, and on a corpus without a `Types.lean`; exits 0 with its count on an honest one.
- `package` (gate): the second opinion's round 2 plant (F10: `review.nonzero : review.Extra`, 37), appended to the
  emitter's package, built, refused by `types.command` through `scripts/tv-check.sh`.
- `goldens` (`--deep`): all 2,184 golden `Types.lean` admitted with the number of zero definitions this set reads in
  each (971 in 566 files), 380 plants of a value refused by `types.zero`, 566 of a name by `types.command`.
- `live` (`--deep`): the 25-class package built and validated (26 methods), then refused by `types.zero` with a
  nonzero `short` field and with a non-null three-dimensional array field.
- `plants` (`--deep`): on the two-class package: the honest form and the admitted form of F10 (`twin`) validate; F10's
  admitted form with 37, a nonzero `long`, `4294967296#32`, a non-null reference are refused by `types.zero`; module
  documentation and a renamed zero by `types.command`; `below` (a zero whose type, written without its root, is another
  class's inside its namespace) by `types.zero`, its rooted twin validated; `stale` (the honest `Types.lean` over a
  build with a nonzero zero) by `types.term`.

**Measure** (2026-11-13, branch at `e111b7086`, lane S1, load about 2): the gate's part 33 CPU seconds (source 16,
corpus 4, package 11), 26 s of wall clock; `--deep` 4 min 38 s without `stale`, which adds one validation.
