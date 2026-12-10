# Review set M4-F2: the goldens of the first mined public programs

Reviewer step of M4-F2 (`plan/M4-tasks.md`): the goldens of the 104 `jpf-regression` programs under `tests/fixtures/public/` are the
approved pipeline's output, and each evidence result follows its header. Verdict: `docs/reviews/M4-F2.md`.

## The property

For every public fixture and each of its compilers (javac, ECJ), the IR golden holds exactly the records of the run that
`docs/ir-spec.md` 7.1 gives for the header's entries (the judged methods and their closure), each refused record with exactly the
reasons of section 7 (steps 1 to 4: code, detail, `at`, `line`, in the order of V-RSN-2), and every other record lifted. A judged
method's manifest reasons are its refusal's, so this holds each judged `REJECT` part's codes to the text, not only to the tool.
The header judges every method of the primary class but the constructors (`docs/fixture-format.md` 13.2).

The rest of the property is read by older sets, which walk every golden and so take the public ones too: the manifests
(`review/M3-T3c`, `review/M4-T2a`'s `goldens4.py`), the Lean packages in full (`review/M3-T4a`, check 7), the evidence results
against the headers (`review/M3-T6`'s `results.py`). `review/M1-S1` and `review/M2-T6a` judge M1's and M2's records only, and their
fixture lists leave `tests/fixtures/public` out; this set reads the refusals of the M3 and M4 records they leave.

## Files

| File | What it is |
|---|---|
| `run.sh` | the gate's entry: compiles the tool against the CLI install's ASM and Jackson jars, builds missing class files, runs checks 1 to 3 |
| `tools/Refusals2.java` | the second reading of section 7 and 7.1 (no product code), its planted goldens (`-Dplant=1`) and three other readings (`-Dalt=noSaw`, `assertModeled`, `noCalleeUe`) |
| `reads` | what the set reads (`scripts/review-reads.sh`): the CLI, the public fixtures, their IR goldens; regenerate the `fixture` lines with the `grep` in its comment when public programs are added |

No file here carries the `// achates-fixture` marker: the set judges the public fixtures, it adds none.

## Checks

**Since the M5-T1d reviewer step** a `getstatic` is read by L38 (`review/M1-S1/tools/Statics5.java`, compiled beside Refusals2 and named in `reads`): the generic row when L38.1 does not link it, a stage's row (`MUTABLE_STATIC`, `FLOAT`, `UNSUPPORTED_TYPE`, `CLINIT_SIDE_EFFECT`) when one refuses it, the walk's rows or none when D's batch is extracted. The public goldens hold 118 `MUTABLE_STATIC` reads and 744 unlinked ones.


1. `Refusals2` on every public fixture: the records and refusals of each IR golden byte for byte, and 13.2. At this review: 208
   documents, 676 records (464 refused, 212 lifted), 0 undecided. The rows that fired are printed (FLOAT of every kind, `getstatic`,
   `ldc`, `new`, `instanceof`, `INVOKEDYNAMIC`, `MUTABLE_STATIC`, `STATIC_ARRAY_WRITE`, `UNKNOWN_EXTERNAL` with and without a record).
2. Power: one error planted in a copy of each golden, in memory (a reason dropped, an `at` or a `line` moved, a detail changed, two
   reasons swapped, a refused record given a body, a record dropped), and a method part left out of each header that has two or
   more: 1,648 of 1,648 reported.
3. Power of the documents: three readings that differ in one sentence each (L38's `STATIC_ARRAY_WRITE` never reported; `AssertionError`
   taken as a predefined class, L31 and L35; no `UNKNOWN_EXTERNAL` for a callee of the run that is not in `M*`, 7.1) each disagree
   with the goldens (8, 208 and 208 documents).

What the reader does not decide is printed as `undecided` and fails the set: L19 (d) (a narrow argument of a caller that steps 1 to 3
do not refuse), which no public program reaches today. About 5 CPU s alone.
