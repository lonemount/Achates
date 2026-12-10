# Reviewer set for M6-F6b (the four `lift` patches held from M6-F6)

The reviewer step of M6-F6b (`plan/M6-tasks.md`, M6-F6b, item 5): each patch under `mutation/patches/` against its entry in
`mutation/catalog.toml` (`bug`, `spec`, `caught_by`), by decision "M3-mutkinds", items 1, 4 and 5; every set alone. Verdict:
`docs/reviews/M6-F6b.md`.

**The property.** Each patch plants its entry's `bug` in `lift` and nothing else:
- `lift-kd2-marker-ctor-body-unchecked`: L38.3's companion production without its clause on the code of C's two constructors (their
  instructions and their exception tables); every clause on C's class and the two descriptors stay.
- `lift-kd3-marker-slot-read-allowed`: L40's marker form without its "never loaded" clause (every local instruction on s, and the
  two-slot ones on s−1); the flags, the name or constructor form and the last parameter's type stay.
- `lift-ks1-final-check-dropped`: 2.6.1's clause (d) alone; (a) to (c) and (e) stay.
- `lift-ks3-cast-without-must-analysis`: L36's tree cast without the must-analysis of KS3.3; the cast's own conditions (same tree,
  strictly below, accessible) and the translation stay.

A plant is judged against the text with the entry's one defect, method by method, never against the product's own output alone.

| File | What it is |
|---|---|
| `run.sh` | The driver the gate runs (no header: drivers carry none). Plants the four patches into variants of the install, runs the probes through each, compares with `expected/reading.txt`. `--deep`: the product's `mutate --check-patches --with-waiting --keep --only <the four>` and `tools/dumps6b.py`. About 25 CPU s (39 at a host load of 17 to 19); `--deep` about 7 CPU min. |
| `reads` | The declaration (`docs/testing.md` section 7). |
| `tools/Gen6b.java` | A helper program (no header): the probe classes of package `r6b`, written with ASM. |
| `tools/variant.py` | One CLI install per patch: the install's launcher and jars, its lift jar with the patched file's classes replaced (the same class names; the top class's bytes must differ). |
| `tools/lines.py` | The lines of a run (the IR's form of each method with its reasons, the manifest's status and reasons, the extracted constants, or the validation rule of an extract that wrote no document) and their comparison with the reading. |
| `tools/dumps6b.py` | `--deep`'s judge of the kept dumps (see below). |
| `expected/reading.txt` | The reviewer's reading, from the texts, written before the product ran on the probes: the control's lines in full, then each patch's changed lines only. |
| `expected/changed-lines.sha256`, `expected/patches.tsv` | The pins of the four patches' changed lines and counts, read by review/M3-T18's `tools/patches.py` (`PIN_SETS`). |

**The probes** (`tools/Gen6b.java`; the documents of `run.sh`):
- d0, KD2: `K1` is the production as L38.3 writes it. `K2` to `K7` change the code of C's constructors: the marker constructor writes
  `D.T[0]`, calls a static of C, has a handler, writes a static of D, throws; `C()` does more. `K8` to `K13` break clauses the patch
  keeps: not final, three constructors, the descriptors `(Marker)V` and `(I)V`, a superinterface, an instance field, a `<clinit>`.
  Under the patch `K2` to `K6` are extracted after C's code ran (K2's T is `42,2,3`), and `K7` stays `CLINIT_SIDE_EFFECT` (L38.4,
  initialization failed).
- d0, KD3: `M`'s static `$default` forms and `B`'s constructor forms, each with one local instruction on s (or s−1), their callers,
  and the two clauses the patch keeps (`ns$default` not synthetic, `str$default` with a `String` last). Under the patch the writers
  (`st`, `ii`, `lw`, `B(I,I,I,Marker)`) become marker methods and their callers are accepted; the readers (`rd`, `fw`, `B(J,Marker)`)
  lose the parameter's `UNSUPPORTED_TYPE` and are refused by step 3's `aload` row, "nothing to read".
- d0, KS1 and KS3, on closed `S`: `sl` (a test) and `c1` (a dominated cast) are accepted under every variant; `ti` and `c2` are refused
  for an identity comparison too, so under ks1 and ks3 the document stays valid and only their reasons show the plant (`ti` loses
  `UNSUPPORTED_INSN:instanceof`, `c2` loses `UNSUPPORTED_INSN:checkcast`).
- d1, KS1: the tests over `T` (a listed class of kind `class`), `U` (a listed abstract class with no list) and `W` (an open class one
  list down): under ks1 each document fails the lifter's own validation (V-SEAL-4), alone or together. `X` (its listed `XA` extends
  `Object`) fails (c), which the patch keeps: the same lines under every variant.
- d3, KS3: `bare`, `one` (the test on one route) and `sib` (after a test of the sibling `SB`; the JVM throws `ClassCastException`):
  under ks3 each fails the lifter's own validation (V-NARROW-1).

**`--deep`** (`tools/dumps6b.py`): `lift-kd2-marker-ctor-body-unchecked`, `lift-kd3-marker-slot-read-allowed` and
`lift-ks1-final-check-dropped` change no part and their dumps equal the control's file for file (review/M3-T18's
`expected/check-patches.tsv` pins them `not applicable`); `lift-ks3-cast-without-must-analysis` changes n > 0 parts, each the
lifter's own V-NARROW-1 at a method that the control refuses with `UNSUPPORTED_INSN:checkcast`, or a written document whose refused
methods lose only such reasons. At the review the three parts are review/M6-T4c's `SlotStale` (javac, ECJ) and `SlotStaleK` (kotlinc),
at `staleCast`. When a fixture comes to change the dump of one of the first three (M6-F4's part 2), this judge fails, and the
reviewer reads the change against the entry and the pin in `expected/check-patches.tsv` again.

**What a failure means.** A line that differs from the reading under the control: the product or the text moved (read the text
first). Under a patch: the patch plants more or less than its bug, or a trusted change moved what the bug reaches; a refreshed patch
whose changed lines differ also fails review/M3-T18's check 4 until the reviewer re-pins it here.

**Plants** (in scratch roots, not committed; `docs/reviews/M6-F6b.md`): a KD2 patch that also drops "C is ACC_FINAL" (K8 accepted: 5
FAIL lines); a KD3 patch that keeps a test of the slot itself (st, ii and B(I,I,I,Marker) stay refused: 30); a KS1 patch that also
drops (c)'s superclass test (`xl` fails V-SEAL-3: 3); a KS3 patch that refuses every tree cast (c1 refused: 18); two wrong reading
lines (12). Each is red. For `tools/dumps6b.py`, on copies of a kept run: a changed file under a not-applicable entry, another
validation rule, a refused method that loses another reason, and the runner's exit 0 are each red; a written document whose refused
method loses only its cast reason passes.
