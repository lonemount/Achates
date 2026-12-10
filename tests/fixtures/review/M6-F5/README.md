# Reviewer fixtures for M6-F5

The test writer's 21 files of "The coverage asks carried from M5 (M6-F5)" (`tests/fixtures/CATALOG.md`) and the triage step's goldens
of the 17 group-none files, since round 2 of `UnsupClassNameGrammar`'s two, and since M6-T1c's activation of `UnsupNelDetail`'s two
(`tests/fixtures/expected/{ir,manifest,lean,evidence}`).
The request and the verdict are `docs/reviews/M6-F5.md`.

**The property.** For each group-none file, the header's verdicts, reasons and evidence kinds are what the texts give for its class
files under every compiler of the header (`docs/ir-spec.md` 2.7, section 7 with 7.1 and 7.2, L38; `docs/ownership.md` sections 3 to 8;
`docs/naming.md`; `docs/fixture-format.md` 2 to 4, 6.1, 6.2, 7, 8, 12.1); every golden and evidence result says the same; a Kotlin
file and its Java twin say the same; `UnsupNelDetail` (group N) waited with no golden until M6-T1c's activation removed group N's
lines, and is judged like the others since; and the catalog keeps every row it had, with one entry
per stem that agrees with its files (CATALOG.md section 0). Round 2: `UnsupClassNameGrammar`'s verdicts are `docs/ownership.md`
section 3's class-name guard, applied before the type fixed point, and its row's group, its waiting lines and its goldens agree
(`plan/M6-tasks.md`, "Waiting lines at the switch" and R8; `docs/fixture-format.md` 3.1, `waiting-active`). Every check reads the
texts, the class files or the JVM, never the tool.

`run.sh [--deep] [<repo root>]` runs it (about 36 CPU s; `--deep` about 40 more). `reads` declares what it reads.

| File | What it is |
|---|---|
| `tools/headers9.py` | The goldens against the headers by the format's own rules: parts, selectors (javap; the `.asm` primary class is the first `.class`), 3.2's reason comparison, 6.1's kinds, 6.2's details (`static-write`, `static-read` against javap at the named offset and field, `shared-vs-copied`), Funs.lean's comment lines in naming.md's rule-3 spelling (`\u{85}`, `\u{fffd}`), Main.lean's registry, `ir_sha256`; 43 plants. |
| `tools/scan9.py` | Every method record derived again from `javap -c -p -s -l`: section 7's steps 1 and 2, step 3's type rows from an analysis of the verifier's types of its own (the stack-entry row, the `aload` row, the null `aaload`/`aastore` rows, `if_acmp`'s IDENTITY, L38's STATIC_ARRAY_WRITE flow), E2 items 1 to 3 (an `arraycopy` links only in a caller that steps 1 and 2 let through, by its operands' analysis types; the six range fills are blocked), 7.1's closure and M*, L38.1 to L38.5 (the whole initializer grammar and its count bound; the batch from `Batch9.java`), V-RSN-1's U+FFFD, then the checker's S* over `expected/checker.tsv`; the IR's `constants` against the JVM's records; the accepted records against `expected/records.tsv`; 264 plants. `--probe` judges a probe's manifest. |
| `tools/Batch9.java` | The JVM side of L38.4 and 2.7: each class with a static final field of 2.7's types defined alone from its bytes in a fresh loader under the platform loader, initialized on an 8 MiB thread, every such field read by a getter found by name and descriptor, the batch walked with one identity map (repeated identities and nulls continued past, roots propagated before any reason): per field its reasons or its record. |
| `tools/ir9.py` | The lifted bodies' JDK calls in 7.2's IR form (the JVM id, no `dispatch`, array arguments as loads of locals of one-dimensional primitive types, the null checks just before the call in parameter order with its line, no size or range check of the caller) and every static read in 2.7's form; the javac and ECJ goldens one document but for `compiler`; 102 plants. |
| `tools/lean9.py` | Types, Consts (the `«#constants»` names in hex, each node once in postorder, `by decide`), Bridge (`respond`/`respondOn` by the formats), Main and `JdkExternal_Template.lean` (7.2's D and U, sites sorted, naming.md's escapes) written again and compared byte for byte; Funs.lean up to its bodies: the `AchatesExec.Jdk.<Class>` imports in class-name order, the comments, the signatures (`(_ : _root_.Unit)` for a method with a call and no parameter), the JDK model names each function uses. Since round 2 also a package with class records: a structure and zero object only for a value or owned class of `names9.py`'s type classes, in naming.md's depth-first order, the formats in that order, `respondF` for a constructor, a constructor's `new («this» : …)`; 238 plants. |
| `tools/names9.py` | Round 2. `UnsupClassNameGrammar` (listing and Kotlin twin) derived again from javap through `scan9.py`'s reader: ir-spec 2.6's class set (rules 1 to 4) and records, which must be the IR's `classes`; section 3's value, owned and open classes with the class-name guard before the fixed point; each method's own `UNSUPPORTED_TYPE:<descriptor>` reasons (parameters, result, locals and constants from a small abstract run: `new`, a field read, a call result, a `null` typed by its place, L29's text entry), S*, section 8's closure reasons, `closed_world`; the accepted entries as pinned by hand; 10 plants (the guard off, after the fixed point, of any script; a reason moved or given a line; a closure reason on a method outside S; `closed_world`; three record changes). `--probe` judges `Probes9Names` against `expected/probes-names.txt` (4 plants, one of them a case-insensitive guard). |
| `tools/catalog9.py` | The rows of 3.14 and 3.15 as main had them (`expected/catalog-base.txt`), found by title; one entry row per M6-F5 stem with M6 and `written`, its group and language, the codes it names; the class-name file of the task's list; no waiting line (a file's own or a directory's) and every golden (IR, manifest, evidence, the five Lean modules) of every file, group N's too since M6-T1c's activation; the twins' headers; 18 plants, three of them round 1's F1 and F2 as `77d43a5ac` had them, five on `UnsupNelDetail`. `--routes`: F3's two repairs applied in memory, each judged clean, with 2 plants each. |
| `probes/Probes9.java`, `KtProbes9.kt`, `Probes9Asm.asm` | No marker: `run.sh` prepends a header in a scratch root and runs `fixtures build --root`, `extract --closure`, `check`. Pinned in `expected/probes-{javac,kotlinc,assembler}.txt` (25 records, 18 derived again by `scan9.py`). |
| `probes/Probes9Names.asm` | Round 2, the class-name guard: U+212A, U+017F, U+0130, U+0131 (naming.md rule 3's four letters), U+0663 after a letter, a digit first, a non-ASCII package segment, a default-package hyphen (refused); `$`, `_x$y`, `Outer$In` (accepted); a refused class two field levels down; the refused class as a result, a `new` local, a `null` constant, an array, `this`; a static method of it that names no type of it, and its caller (accepted). `expected/probes-names.txt`, 21 records written before the run. `--deep` step 9 runs the caller's differential in a scratch root whose `lean/` links to the checkout's. |

## Round 1 (2026-10-21, on `77d43a5ac`)

Steps 1 to 4 and 6 pass, with `--deep` too (every golden regenerated equal with no cache; 141 methods pass with an empty cache, the
deep profile and seed 7). Step 5 fails on the two findings of `docs/reviews/M6-F5.md`, round 1:
- **F1:** section 3.7 keeps `OwnStaticNonFinalRead`'s M5 row with Status `**dropped**`, beside the new M6 row of 3.16 (two entry rows
  for one stem; M5 against the files' `milestone: M6`; `dropped` for a file that exists and passes).
- **F2:** the M6-F5 section says the class name that the value format cannot spell "waits for M6-T1a's text", which
  `docs/ownership.md` section 3 holds on the branch; the task's file for it is not written.

`catalog9.py --repaired` and a temporary, uncommitted repair of the catalog (restored with `git checkout --`) show the set passes
once both are repaired: `scripts/gate.sh --prove-reads M6-F5` "passes with only what it declares".

## Before round 2 (2026-10-21, on `6f87b39bc`)

The test writer's `ee7ff9173` repairs both findings, and step 5's plain judge passes on it. Round 1's `--repaired` mode (in this set
as of `ec8a89a79`) is removed. It added a placeholder class-name row to a text that now has the real one, so the set was red on the
repaired branch. Three plants put back round 1's text instead: the M5 `dropped` row, the "waits for M6-T1a's text" sentence, and the
class-name row removed. All three are caught. `run.sh` passes on `6f87b39bc`, and so does `scripts/gate.sh --prove-reads M6-F5`.

## Round 2 (2026-10-22, on `187b7638f`)

Round 1's F1 and F2 are repaired as stated (the 3.7 row gone; the class-name file written from section 3, its headers and goldens
right, the "waits" sentence gone). The two new files are judged: `headers9.py`, `ir9.py` and `lean9.py` take them (lean9 learned
class packages), and `names9.py` derives them from the class files; `scan9.py`'s lifter derivation has no object instructions, so
its list stays the 17 files (its javap name patterns now read a hyphen and a quoted name). The class-name probe found nothing.

Step 5 fails on round 2's **F3**: `UnsupClassNameGrammar`'s row says group N and that its waiting lines "are the architect's to
add", while both files have goldens and evidence results (triage's `6f87b39bc`) and no line. With the goldens, the two lines are lint
error `waiting-active` (checked in a scratch root: exit 1, "a waiting entry never switches off a check that runs"; without them,
exit 0). `--routes` shows that either repair of F3 passes: (a) group none, goldens kept; (b) group N, the lines, no golden.
`scripts/gate.sh --prove-reads M6-F5` passes with route (a) applied to `CATALOG.md` for the run and restored with `git checkout --`.

## Main merged after F3's repair (2026-10-22, the merge of `62ba4d0b7`)

Run alone on the merge, step 5 had one FAIL: "plant changed nothing" for F2's sentence. That came from the branch, not from `main`:
the test writer's F3 repair (`16751569c`, route (a), decision "M6-F5-F3") rewrote the 3.16 sentence that the plant swaps
("(group N, from M6-T1a's text ...)" is now "(group none, ... decision "M6-F5-F3")"). `catalog9.py` now takes that sentence
whatever its parenthesis says, and puts round 1's "waits for M6-T1a's text" sentence in its place. The plant is caught again, and
no check changed. The plain judge passes on the branch by route (a) with no row edited, and both `--routes` stay clean. `run.sh`,
`--deep` and `scripts/gate.sh --prove-reads M6-F5` all pass. `main`'s catalog adds two more sections numbered 3.16 (M6-F7, M6-G4);
the set finds sections by title, so nothing else moved.

## After M6-T1c's activation (reviewer, 2026-10-22; M6-T1c, review/M6-F5 after the deep's red)

M6-T1c's activation (`bed3dc3de`), the last of group N, removed group N's 21 waiting lines, `UnsupNelDetail`'s two among them, and
triage wrote the two files' goldens and evidence results (`42052ceb3`). Step 5 had pinned the state before: the lines, and no golden.
On that tree it was red: both files "wait for None", both have "a golden for a file of group N", and two plants changed nothing.
The set now pins the activated state, as review/M6-F2's `catalog8.py` does (`ACTIVE`, with group N in it). By `plan/M6-tasks.md`
("Each group's last activation commit writes its Done line and removes its lines") and `docs/fixture-format.md` 3.1, the two files are
active fixtures of M6. Step 5 wants no waiting line for them, neither their own nor a directory line over them. It wants every golden
of every file, now the five Lean modules and not only `Funs.lean`. Route (b) of `--routes` is the row's `group N` in the activated
state. Round 2's (b), with the lines and no golden, is now one of its plants.

The two files are judged in every step, like the group-none files. `headers9.py` checks their manifest, evidence and Lean goldens
against the headers, including the U+FFFD of the checker's detail (V-RSN-1, `docs/ownership.md` 7). `scan9.py` derives their four
records from javap, with two hand pins in `expected/checker.tsv` (the callee's `ALIAS_RETURN`, section 5's `return load x`). `ir9.py`
and `lean9.py` check their IR and their Lean modules, and `--deep` regenerates and judges them. The stale plants are replaced. The new
ones put back a line of theirs as M6-S1 wrote it, add a directory line over `kotlin/spec/`, take away a manifest golden and a Lean
module, and restore the whole state before the activation (step 5, five plants). Three more give a golden another verdict: a manifest
ACCEPTED, a Kotlin evidence result ACCEPT, and N8's raw U+0085 (step 1). Every plant is caught. The record, with seven plants on real
files in a scratch root, is `docs/reviews/M6-T1c.md`, "review/M6-F5 after the deep's red".

**M12-T4 (reviewer, 2026-10-30): sets before the gate, the seven-module package.** M12-T4 changed every generated package from five modules to seven (docs/naming.md "The package": `Ir` and `Tv` new; `Main` imports `Ir` and has the `--sem print` and `--sem run` arms of "The IR semantics"). `tools/lean9.py` writes the seven-module Main; a package holds the derived modules, Funs and `Ir.lean`, `Tv.lean`; its count is of the modules compared (144); the deep check's `golden Lean` count is 200, was 144 (28 packages of seven and four templates, counted on the goldens). Run alone on the branch: exit 0.
