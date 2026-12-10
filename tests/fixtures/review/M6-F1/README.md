# Review set M6-F1

The reviewer's checks of M6-F1 (`docs/reviews/M6-F1.md`): the test writer's part-1 files (`kotlin/tricky/KtBangBang`,
`KtLetApplyAlso`, `KtNamedArgs`; `kotlin/spec/UnsupCoroutine`, `UnsupKotlinLambda`, `UnsupKotlinStringTemplate`;
`java/spec/UnsupSwitchPattern`) and the triage step's goldens of the six group-none files (seven builds).

**The property.** For each file and each compiler of its header, the header's verdict, reasons and evidence kinds are what
the texts give for its class files, every golden (IR, manifest, Lean) and the evidence result say the same, and a group-none
file is judged; the group-N file waited with no golden until M6-T1c's activation, and from it on has no waiting line and every
golden. The goldens are checked against the texts and the class files, never against the tool.

| File | What it is |
|---|---|
| `run.sh` | The checks, run by the gate (`bash run.sh .`); `--deep` adds the regeneration with no cache and a deep-profile evidence run |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, the waiting entries, the seven fixtures and their goldens, the catalog and the coverage table |
| `tools/headers6.py` | The goldens against the headers by `docs/fixture-format.md`'s own rules (2 to 4, 6.1, 6.2, 8, 12.1), with 15 plants |
| `tools/scan6.py` | Every method record derived again from `javap` by `docs/ir-spec.md` section 7 (steps 1, 2, 4; 7.1; L19, L29, L31 to L33; 2.6), the accepted records and the call order against the pins, with 34 plants; `--probe` judges a CLI manifest against `expected/probes.txt` |
| `tools/facts6.py` | The class-file shapes the headers and prose rest on, read with `javap` |
| `tools/catalog6.py` | The catalog rows, `STATUS.md`'s waiting lines (a file's line or a directory's), each build's four goldens and the `covers` tokens of `plan/coverage.toml`; 13 plants |
| `expected/records.tsv` | The 20 accepted records (reads, writes, returns, callees, assumes), derived by hand from the source and `docs/ownership.md` |
| `expected/calls.txt` | The evaluation order of the named-argument calls, from the source |
| `expected/probes.txt` | The verdicts of `probes/Probes6.kt`, from the texts |
| `probes/Probes6.kt` | A probe compiled and judged through the CLI in a scratch root; not a fixture of the suite (its header exists for `fixtures build --root`) |

No file here carries the `// achates-fixture` marker as a judged fixture of the suite: the probe is compiled in a scratch root
by check 5, and the set has no `.java`, `.kt` or `.asm` under the set's root.

**M6-T3a-f2 (reviewer, 2026-10-20): 6.1's new row.** fixture-format.md 6.1 gained `OBJECT_METHOD` (evidence `none`, a cautious rule) on M6-T3a-f2. `tools/headers6.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `OBJECT_METHOD` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row and deciding `none` (taken), `monitor`, `static-read`, `shared-vs-copied` (refused) and `OBJECT_METHOD, ALIAS_STORE` (`monitor` only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M6-T3a-f2, sets before the gate").

**Group N after its activation (the reviewer's step after M6-T1c's dry run, 2026-10-22; `docs/reviews/M6-T1c.md`, "Step after the
dry run").** Check 4 pinned `KtBangBang` before M6-T1c's activation: a waiting line naming M6-T1b, M6-T1e, M6-T1c, M6-T1d, and no
golden. The activation removes the line and writes the goldens, by design (`plan/M6-tasks.md`, "Waiting fixtures": "Each group's
last activation commit writes its Done line and removes its lines"; the M6-S1 comment in `STATUS.md`'s section: "M6-T1c's
activation commit removes them"). `tools/catalog6.py` now holds group N to group none's rule: no waiting line, and under every
compiler of its header an IR, manifest, evidence and Lean golden. Two things it checks more than before: all four goldens of
every build, where it looked only for the manifest, and a directory line over a file, which holds the file as its own line does
(`docs/fixture-format.md` 3.1). It had no plants; it has 13 now, all caught: KtBangBang's line back, a line naming M6-T1c alone, a
line for a group-none file, a directory line over `kotlin/tricky/`, the catalog row marked group none, each of KtBangBang's four
goldens gone, all four gone, the whole state before the activation (the line back and no golden), and two group-none goldens
gone. `reads` declares KtBangBang's goldens, since check 4 reads which exist; `scripts/gate.sh --prove-reads M6-F1` passes on the
activated copy. On the branch before the activation, check 4 is red (the line and the four missing goldens), as it must be. Checks
1 to 3 and 5 are unchanged; checks 1 and 2 still judge the six group-none files only.

**M12-T10a (reviewer, 2026-10-30): 6.1's new row.** fixture-format.md 6.1 gained `CTOR_EARLY_STORE` (evidence `none`, a cautious rule; detail the storing constructor's id) on M12-T10a. `tools/headers6.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `CTOR_EARLY_STORE` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (22 rows) and deciding `CTOR_EARLY_STORE` and `CTOR_EARLY_STORE:<id>` with `none` (taken), with a witness, `monitor`, `static-read`, `shared-vs-copied` (refused), and `CTOR_EARLY_STORE, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code, so the set's output did not move; it passed alone on the branch (`tests/fixtures/review/M5-T1a/README.md`, "M12-T10a, sets before the gate").

**C2-T1w (reviewer, 2026-11-21): 6.1's new row.** fixture-format.md 6.1 gained `FIXPOINT_BLOCK` (evidence `none`, a cautious rule: a method with a function in a `mutual` block above the model-size bound, `docs/ownership.md` section 7) on C2-T1w. `tools/headers6.py`'s `EVIDENCE_OF` is a copy of 6.1 and gained that one row; before, it refused a bare `FIXPOINT_BLOCK` with `none`, which the text allows. A probe found the copy equal to the branch's 6.1 row for row (23 rows) and deciding `FIXPOINT_BLOCK`, `FIXPOINT_BLOCK:<detail>` and `FIXPOINT_BLOCK, UNKNOWN_EXTERNAL` with `none` (taken), with a witness, `monitor`, `static-write`, `static-read`, `shared-vs-copied` (refused), and `FIXPOINT_BLOCK, ALIAS_STORE` (`monitor` and a witness only) as the header parser does. No header here names the code yet (C2-T1x's fixtures will), so the set's output did not move; it passed alone on the branch before and after (`tests/fixtures/review/M5-T1a/README.md`, "C2-T1w, the set at the gate").
