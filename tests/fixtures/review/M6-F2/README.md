# Review set M6-F2

The reviewer's checks of M6-F2 (`docs/reviews/M6-F2.md`): the test writer's Kotlin ownership pairs (29 files under
`java/ownership/` and `kotlin/ownership/`, catalog sections 3.11 and 3.13 and the note "Notes on the M6-F2 files"), and the triage
step's goldens of the seven group-none files: `OwnKtCtorPropParam`, `OwnKtGetterArray` and `OwnKtVarProperty` in Java (javac,
ecj) and Kotlin, and the Kotlin `OwnExnThrowNonFresh` (ten builds, 40 goldens: IR, manifest, evidence result and a Lean package
of five modules each).

**The property.** For each group-none file, the header's verdicts, reasons and evidence kinds are what the texts give for its class
files under every compiler of its header; every golden (IR, manifest, Lean) and the evidence result say the same; a Kotlin file and
its Java twin say the same; the 22 files of groups N and D, which waited with no golden until their activations (M6-T3b's for D,
M6-T1c's for N), have no waiting line and every golden; and the catalog keeps every row it had, with a row for each new stem.
The goldens are checked against the texts and the class files, never against the tool.

| File | What it is |
|---|---|
| `run.sh` | The checks, run by the gate (`bash run.sh .`); `--deep` adds the regeneration with no cache and a deep-profile evidence run |
| `reads` | What the set reads (`docs/testing.md` section 7): the CLI, the waiting entries, the 30 fixtures it reads headers of, the seven's goldens, the catalog |
| `tools/headers8.py` | The goldens against the headers by `docs/fixture-format.md`'s rules (2 to 4, 6.1, 6.2, 8, 12.1): selectors and witnesses by `javap`, 3.2's comparison, the monitor details of 6.2, Funs/Main/Consts.lean; 31 plants. From `review/M6-F4`'s `headers7.py`; only the plants are new |
| `tools/scan8.py` | Every method record derived again from `javap` by `docs/ir-spec.md` section 7 (steps 1, 2, 4; 7.1), then the checker's S* over the pinned own reasons, under every compiler of the header; compared with the manifest and the IR as JSON; 40 plants. From `review/M6-F4`'s `scan7.py`. `--probe` judges a CLI manifest against `expected/probes.txt` |
| `tools/ir8.py` | The 12 lifted records lifted again from `javap -v` by L3, L10, L29, L30, L32, L33 and 2.5 (only those instructions; anything else is `not derived`), the class records by 2.6's class set; equal to the IR goldens as JSON values; the twins' IR equal but for compiler, lines, names and L29's tests; 107 plants |
| `tools/lean8.py` | The 50 Lean modules written again from the IR and manifest goldens by `docs/naming.md` ("The package", "The structures", "The bridge for objects", "The entry and the registry"); byte for byte; 115 plants |
| `tools/catalog8.py` | Sections 3.11 and 3.13 keep main's rows; the 17 rows of M6-F2 (M, Lang, group); the group-none rows' codes and the twins' headers; no waiting line for any of the 29 (a file's line or a directory's; D's removed by M6-T3b's activation, N's by M6-T1c's); every golden of the 29; `covers` against `docs/ownership.md` section 6; 23 plants |
| `tools/Share8.java` | The JVM oracle: by reflection and identity, each judged method of the nine builds of the three stems shares what its reason says; the probe's three copying classes are the controls |
| `expected/checker.tsv` | The checker's own reasons of the 12 rejected methods (ALIAS_STORE, ALIAS_RETURN with the statement's line), derived by hand per build |
| `expected/records.tsv` | The accepted records of the ten documents: none |
| `expected/probes.txt` | The verdicts of `probes/Probes8.kt`, written from the texts before the run |
| `probes/Probes8.kt` | A probe compiled and judged through the CLI in a scratch root; not a fixture of the suite (`run.sh` writes its header there) |

No file here carries the `// achates-fixture` marker as a judged fixture: the probe is compiled in a scratch root by check 6.

CPU: about 16 CPU s alone (`time`, load under 2), 20 with `--deep`. Not a timed set.

**M6-T3b-F2, step (4) (reviewer, 2026-10-21; decision "M6-T3b-F2", items 2 and 7).** `tools/scan8.py` gave every lifted method
outside its S\* its pinned own reasons and `UNKNOWN_EXTERNAL` for each analysed call outside S, the scope M6-T3a's sentence had. It
now follows `docs/ownership.md` 8, "Callees", as the decision gives it: a method with checker pins has exactly those, a method of S
outside S\* exactly the closure's `UNKNOWN_EXTERNAL`, and a lifted method of L40's marker form (a static `$default` whose last
parameter is `Object`, or an `<init>` whose last is `DefaultConstructorMarker`; javap without `-v` shows no `ACC_SYNTHETIC`) is
`not derived`, since the tool does not read the marker's case. No input here has a pinned method that calls a method outside S\*
or a lifted method of that form, so no result moved.

**Group D after its activation (the reviewer's step after M6-T3b's dry run, 2026-10-21; `docs/reviews/M6-T3b.md`, "Step after the
dry run", mismatch 4).** Check 5 pinned the state before M6-T3b's activation: group D's ten files waiting for M6-T3b with no golden.
The activation removes their lines and writes their goldens, by design (`plan/M6-tasks.md`, "Waiting fixtures": "Each group's last
activation commit writes its Done line and removes its lines"). `tools/catalog8.py` now holds group D to group none's rule: no
waiting line, and under every compiler of its header an IR, manifest, evidence and Lean golden (13 builds). Group N still waits for
M6-T1b, M6-T1e, M6-T1c, M6-T1d with no golden. The plants the activation made stale now use group N's lines and files. Five are
new: one group D line back, all ten back, a group D IR golden gone, a group D evidence result gone, and every group D golden gone
(the last three of those are the state before the activation). That makes 17 plants, all caught. `reads` declares the 13 builds'
goldens, since check 5 reads which exist; `scripts/gate.sh --prove-reads M6-F2` passes on the activated tree. On the branch before
the activation, check 5 is red (29 lines: the ten waiting lines and the missing goldens), as it must be. Checks 1 to 4, 6 and 7
still judge the seven group-none files only.

**Group N after its activation (the reviewer's step after M6-T1c's dry run, 2026-10-22; `docs/reviews/M6-T1c.md`, "Step after the
dry run").** Check 5 pinned group N before M6-T1c's activation: twelve files waiting for M6-T1b, M6-T1e, M6-T1c, M6-T1d with no
golden. The activation removes the lines and writes the goldens, by design (`plan/M6-tasks.md`, "Waiting fixtures"; the M6-S1
comment in `STATUS.md`'s section: "M6-T1c's activation commit removes them"). `tools/catalog8.py` now holds group N to the rule of
groups none and D: no waiting line, and under every compiler of its header an IR, manifest, evidence and Lean golden (18 builds).
It also counts a directory line over a file as the file's line (`docs/fixture-format.md` 3.1). The four plants that were anchored
on group N's lines now put their line first in the section, whichever lines are left in it. "A group-N waiting line dropped" is now
"a group-N waiting line back", and "a golden for a waiting file" is now "a group-N golden missing". Six plants are new: all twelve
group N lines back, a group N evidence result gone, a group N Lean package gone, every group N golden gone, the whole state before
the activation (the twelve lines back and no golden), and a directory line over `java/ownership/`. That makes 23 plants, all
caught. `reads` declares the 18 builds' goldens, since check 5 reads which exist; `scripts/gate.sh --prove-reads M6-F2` passes on
the activated copy. On the branch before the activation, check 5 is red (30 lines: the twelve lines and the 18 builds without
goldens), as it must be. Checks 1 to 4, 6 and 7 still judge the seven group-none files only.

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/lean8.py` writes the seven-module Main; a package holds the derived modules and `Ir.lean`, `Tv.lean` (not written here); its count is of the modules compared (50). Run alone on the branch: exit 0.

**M12-S4 (reviewer, 2026-11-12; the operator's word of 2026-11-11 for the reviewer's comparisons, pins, judges and power checks).** `--deep` check 8's pin: `70 module(s) in 10 package(s)` (50): the five modules and `Ir.lean` and `Tv.lean` of each package since M12-T4 (`1c894e1e0`), counted from the tree; no template.
