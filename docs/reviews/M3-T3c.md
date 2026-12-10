status: approved

# Review: M3-T3c — the checker in the pipeline (reviewer step)

**Author of the change:** builder, 2026-10-04 (then the test-writer step, no fixture changed). **Diff range:** `main...M3-T3c` (round 2: the fix `ddc56e1`, `LeanCommand.java`, `Manifests.java`, `LeanCommandTest.java`, `docs/testing.md`, `docs/notes/m3-t3c.md`). **Round 1: rejected (F1). Round 2: approved** (below). **Request:** `plan/M3-tasks.md`, M3-T3c, "Reviewer step of the final state: the manifests against `docs/ownership.md` and the headers; `docs/reviews/M3-T3c.md`"; and the operator's addition: bring the review sets `M3-T4a`, `M2-S1` and `M3-D2spike`, red since `achates lean` requires `--manifest`, to the new CLI without weakening a check.

| Path | Content |
|---|---|
| `frontend/cli/.../CheckCommand.java`, `Manifests.java` | `achates check IR --out M` (validate, `OwnChecker.check`, the checker's bytes; exit 0/1/2); what `achates lean` reads of a manifest before it emits: `schema`, `ir_sha256` against the SHA-256 of the IR file's bytes, the method ids in the document's order. |
| `frontend/cli/.../LeanCommand.java` | `--manifest` required; `Manifests.require` before the emitter; exit 2 "written for another document". |
| `frontend/cli/.../GoldenIr.java`, `FixturesCommand.java`, `DiffUnits.java`, `PackagePlan.java` | The checker between the lifter and the emitter in `extract` (the manifest of the bytes written), the manifest goldens compared and written by `fixtures golden`, written beside the IR by `fixtures ir`; the manifest in the hash of each diff unit; the pack's document checked. |
| `frontend/affected/.../Affected.java`, `scripts/determinism.sh`, `docs/testing.md`, `docs/notes/m3-t3c.md` | `frontend/own`, the two CLI files and the manifest goldens known to `affected`; the determinism line counts manifests; the notes. |
| `tests/fixtures/expected/manifest/<compiler>/<stem>.manifest.json` | 532 new goldens (202 javac, 160 ecj, 134 kotlinc, 36 assembler), 4,150 entries (3,887 accepted, 263 rejected). No IR or Lean golden changed. |

Spec read: `docs/ownership.md` sections 7 and 8 (the reasons, the manifest: members, order, `assumes`, `hazards`, callees and the closure, the form, the digest), section 9 (what the emitter owes, for the `lean` sentence); `docs/promise/soundness.md` section 1 (a manifest speaks only of the document it was computed from); `docs/fixture-format.md` sections 2, 3.2, 4 and 8; `docs/naming.md` "Names" and "Overloads"; decision "M3-T9c" item 9; `plan/M3-tasks.md` M3-T3c. No `docs/promise/**` file changes, no golden of IR or Lean changes, no `assumes` word is new.

## The property

Every manifest golden is the manifest that `docs/ownership.md` section 8 gives for the bytes of its IR golden, and `achates lean` runs only with the manifest of the very document it is given: its `ir_sha256` is the SHA-256 of the IR file as it is on disk, its entries are the document's methods in the document's order, and its `lean` names are the names the emitter writes. No fixture header contradicts an entry (`docs/fixture-format.md` 3.2).

## Fixtures filed: `tests/fixtures/review/M3-T3c/` (README there)

The judge is not the product: `tools/Manifests3c.java` is compiled with the kit's `Json.java` (`docs/notes/ir-spec-check-m3`) and the prototype checker `OwnCheck.java` of `docs/notes/ownership-v1` (the M3-T3a author's literal reading of the text, approved with M3-T3a and found equal to the product on 119 + 8,000 methods in the M3-T3b review), and nothing of `frontend/own`, `frontend/emit` or `frontend/cli`. `tools/headers.py` reads the headers from the format text, with no product code. `run.sh` (in the gate; about 20 CPU s alone on the gate's C1 JVMs, 27 s of wall at host load 4):

1. Every IR golden has a manifest and the other way round; each `ir_sha256` is `sha256sum` of its document (532 pairs).
2. Every manifest written again from its IR golden: the prototype's verdicts and closure, `reads`, `writes`, `returns`, `assumes` in the order of section 8, `externals`, `callees` by the bytes of the ids, `hazards` from every statement reachable or not, the reasons of a refused method copied with `detail`, `at` and `line`, the `lean` name the Lean golden's own `def` lines give (and `docs/naming.md`'s plain-name rule where the id is plain), the digest, the form. **532 documents, 4,150 entries, byte for byte.** The quoted (`«end».«fun».f`, `p.«NoInitNest$Inner».g`), rewritten (`spec.So_rry.f`, `ax_iom.im_plemented_by.f`) and overloaded (`review.LeanNames.f_I_I`, `kotlin.internal.ProgressionUtilKt.mod_II_I`) names included.
3. Every header against its manifests, resolved here: **4,078 entries judged (3,846 `ACCEPT`, 232 `REJECT`), 0 contradictions**, the test writer's count; the 532 (fixture, compiler) pairs resolve to the same ids and verdicts as the harness (`fixtures list --json`).
4. Power: ten planted faults in copies of manifests (an `assumes` word dropped, a hazard dropped, a callee dropped, `updated` unlike `writes`, a refused reason's line changed, the compact form broken, a `lean` name changed, a status flipped, the digest changed, a read invented) are each reported by check 2; a flipped header verdict is reported by check 3.
5. The CLI on the goldens: `achates check <IR golden>` writes the golden byte for byte, and `achates lean --manifest <manifest golden>` on the same document writes the Lean golden byte for byte (round 2: the checker's `lean` name and the emitter's agree on every accepted entry) (six documents across the four compilers; all 532 with `--deep`; the `--out` directory is made), exit 1 and no file for an invalid document, exit 2 for a missing one; `achates lean` without `--manifest` is a usage error that writes nothing; the manifest of the same fixture under the other compiler (equal ids, other bytes), a document that gained one byte, the same JSON re-indented, the methods reversed, one dropped, one repeated, another schema, the IR file as the manifest, a text that is not JSON, the digest in upper case: each exit 2 with no module written; `check` then `lean` gives the Lean golden.
6. `docs/ownership.md` section 8, `lean`: "It is the name the emitter writes, and `achates lean` fails when they differ (M3-T3c)". A manifest with the right digest and ids whose accepted entry has another `lean` name, or none, or one that is not a string, must be refused with no module written; so must one whose lifter-refused method is flipped to `ACCEPTED` with a `lean` name (the emitter writes no model of it). **Failed on the branch in round 1 (F1); passes since `ddc56e1`.**

## Findings

**F1 (fixture: check 6 of `run.sh`; the reason for the round-1 `rejected`; fixed in round 2).** `achates lean` accepts a manifest whose `lean` member is not the name the emitter writes. `Manifests.require` reads `schema`, `ir_sha256` and the ids and nothing else, so a manifest of `spec/Arith` (right digest, right ids) with `"lean": "spec.Arith.add_"` for `spec.Arith#add(II)I`, or with the member deleted, exits 0 and writes the package. Section 8 says, of the `lean` member, that `achates lean` fails when the name differs, and names M3-T3c; `docs/notes/m3-t3c.md` records the choice to check the digest only. The plan's bullet names the digest, the text names both, and the text is the spec I was asked to judge against. The fix is small: for each `ACCEPTED` entry, compare `lean` with the function name the emitter gives the method (the `Emitted` names, or `FunctionNames`), and refuse with exit 2 when they differ or the member is missing; a `REJECTED` entry has none. The fixture asks for exit 2 and no `Funs.lean`; it does not pin the message.

**Notes, no fixture (not this task's spec):**
- N1. `achates lean` reads no verdict: a manifest with an entry's `status` flipped to `REJECTED` (the members kept) is accepted and the method is emitted. Section 9 gives the emitter the resolution of each `ACCEPTED` method from M3-T4b; what `lean` does with a `REJECTED` entry is M3-T4b's reviewer's question, not M3-T3c's. Recorded so that it is asked.
- N2. `docs/testing.md` line 102 and the paragraph above it still show `achates lean ir.json --out pkg` without `--manifest` (the "repeat by hand" recipe of the differential). A builder's path; the builder of this task could add `achates check` to the recipe.
- N3. `docs/ownership.md` section 8 says a reader of another `schema` "fails and names both": the message names the expected string and not the one met (`not a manifest: schema is not "achates-manifest/0.1"`). Cosmetic.

## The three sets brought to the new CLI (the operator's scope change)

`M2-S1/tools/Live.java` (the live check of `EcjShapes.java` under javac and ECJ), `M3-T4a/run.sh` check 3 (30 generated programs through `extract --closure` and `lean`), `M3-D2spike/run.sh` check 4 (`D2Shapes.java` through `extract --closure`, `lean` and `lake build`): each now runs `achates check IR --out M` after `extract` and passes `--manifest M` to `lean`; the failure branches print the check's log too; the comments, READMEs and `reads` comments say so. Each judges what it judged before (the package the product writes against the second emitter, the JVM and the goldens) and one thing more: that the document passes the checker and `lean` takes its manifest. Nothing is dropped and no comparison is loosened. The `reads` declarations already hold `cli` (the manifest is written beside the document, outside the checkout) and need no new entry. Alone, in the gate's mode: `M2-S1` ok, 16.1 CPU s; `M3-T4a` ok, 23.9 CPU s; `M3-D2spike` ok, 29.9 CPU s (each about half a CPU second more than before: one `check` JVM per document).

## What was tried that did not break the change

The digest is of the file as read, not of a rewrite: a trailing byte, a re-indentation of the same JSON and the other compiler's document of the same fixture (equal ids) are each refused. The ids are a list compared in order: reversed, dropped and repeated entries are refused. The schema is compared exactly; an IR file or a non-JSON text as the manifest is refused before the digest is read; an upper-case digest is refused (section 8: lower-case digits). `achates check` on the golden files on disk gives the committed bytes, which the golden step computed in memory (the digest is of the bytes written); twice the same. The prototype checker agrees with every one of the 4,150 entries, the `assumes` order (`nonnull`, `unshared`, `disjoint` pairs, `in_range`, the three constants), the hazard words in their order, the callees by bytes, and the refused reasons copied with `at`; the emitter's `def` names agree with every `lean` member. The 4,078 header parts agree with the entries, and my resolution of the parts (selectors, descriptors, the `-*`/`$*` wildcard, the implicit entry without `<init>`, `gen(I)` and the witnesses) agrees with the harness's on every built pair.

## Gate of this round

`make t0` ok on the commit (7.3 s). `make gate` once, on the committed tree with the set and this verdict in it, at a host load of 13 to 28 (probe factors 1.00 to 1.05): **FAILED at 440.7 s on one step, `review fixtures: M3-T3c` (check 6, F1: exit 1 at 80.7 s, 18.0 CPU s), every other step that finished ok, none over budget, none `OVER CAP`**; `make check-roles` was cancelled by the failure and passes alone afterwards (18.5 s). The three migrated sets in the gate: `M2-S1` ok (44.7 s, 16.5 CPU s), `M3-D2spike` ok (60.7 s, 30.9 CPU s), `M3-T4a` ok (87.2 s, 24.8 CPU s). Not rerun (one gate per round; the merge gate decides after the fix). Log `build/gate-logs/m3-t3c-review.txt` (git-ignored).

```
tier gate: step                              result          seconds   budget      cpu   factor   judged
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.3    598.7      0.3
achates fixtures lint                        ok                  0.7    597.8      0.7
achates fixtures build                       ok                  1.3    597.0      1.6
achates fixtures list                        ok                  0.8    595.7      0.8
no forbidden keyword in AchatesExec          ok                  0.0    594.8      0.0
mutation runner self-test                    ok                  2.4    594.8      3.0
make check-promise                           ok                  0.0    592.3      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1    599.0      0.0
gradle build                                 ok (memoized)       0.0        -        -
golden IR and Lean of the fixtures           ok                 48.0    219.6      5.8
review fixtures: M3-T3c                      FAILED (1)         80.7    248.3     18.0
make check-roles                             cancelled             -        -        -
review fixtures: M1-S1                       ok                115.7    367.4     32.2     1.00     32.2
review fixtures: M1-T1d                      ok                 37.2    501.0     19.3     1.00     19.3
review fixtures: M2-S1                       ok                 44.7    371.1     16.5     1.00     16.5
review fixtures: M2-T1d                      ok                117.8    493.5     29.5     1.00     29.5
review fixtures: M2-T1e                      ok                105.9    477.5     23.3     1.00     23.3
review fixtures: M2-T3b                      ok                110.8    479.1     39.4     1.00     39.4
review fixtures: M2-T6a                      ok                 31.6    251.4     12.3     1.00     12.2
review fixtures: M3-D2spike                  ok                 60.7    561.8     30.9     1.00     30.9
review fixtures: M3-R2                       ok                 68.7    562.4     26.7     1.00     26.7
review fixtures: M3-S1                       ok                 54.8    230.4     17.6     1.02     17.2
review fixtures: M3-T12                      ok                 84.3    562.0     15.0     1.00     15.0
review fixtures: M3-T13a                     ok                119.7    438.1     18.1     1.00     18.1
review fixtures: M3-T3a                      ok                 49.6    225.2     23.8     1.02     23.3
review fixtures: M3-T3b                      ok                126.7    375.4     33.3     1.00     33.3
review fixtures: M3-T4a                      ok                 87.2    317.9     24.8     1.00     24.8
build of generated code                      ok                 34.2    562.5     10.2
conformance --profile quick                  ok                 24.3    462.7      4.9
determinism check (extract, lean twice, cmp) ok                100.6    325.9     11.1
diff --profile quick, fixtures + generated   ok                 48.7    528.2     15.7
coverage rule (achates coverage)             ok                  1.5    594.8      1.1
evidence --all                               skipped (M3)          -        -        -
```

## Gate of round 2 (builder)

`make gate` once on `ddc56e1`: **ok, 508.6 s of 600, every step ok**, probe factors 1.00 to 1.08. `review fixtures: M3-T3c` ok (54.3 s, 18.0 CPU s); the migrated sets `M3-D2spike` (106.0 s) and `M3-T4a` (60.6 s) ok. `make t0` ok (58.8 s on the third run: the first two were OVER BUDGET on `diff --affected`, the unit hashes having changed with the CLI). Log `build/gate-logs/m3-t3c-r2.txt` (git-ignored).

## Round 2 (reviewer): the fix of F1

**What changed** (`ddc56e1`, read from the diff): `LeanCommand` runs `Manifests.requireLeanNames(manifestBytes, emitted.methods())` after the emitter has run and before `LeanPackage.write`; for each entry whose `status` is the string `ACCEPTED` it looks up the emitter's name for the id (`Emitted.Method.leanName()`, the joined components the emitter also writes as the `def`), and refuses (exit 2, "nothing is emitted") when the emitter wrote no model of that method, when `lean` is missing or not a string, or when the strings differ. A `REJECTED` entry is not read. Two module tests, the `docs/testing.md` recipe with `achates check` and `--manifest` (N2 of round 1, done), the notes.

**The set on the fix** (`tests/fixtures/review/M3-T3c/run.sh`, in the foreground, 23.5 s of wall, about 22 CPU s on the gate's C1 JVMs): **0 failed; check 6 passes** (the planted name `spec.Arith.add_` and the deleted member are each exit 2 with no `Funs.lean`). Checks 1 to 5 unchanged in outcome (532 manifests byte for byte, 0 header contradictions, ten plants and the flipped verdict reported, every edited manifest refused).

**Probes the fix calls for**, each now a check of the set (rows 5 and 6 above), so they stay caught:
- The fix makes `achates lean` refuse whenever the checker's name rule (`frontend/own`, `FunctionNames`) and the emitter's (`LeanNames`) disagree, so every genuine manifest must still pass: **all 532 manifest goldens, given with their IR golden to `achates lean --manifest`, exit 0 and write the Lean golden byte for byte** (scratch run under `build/review-probes/m3-t3c-r2`, 3 min 27 s of wall on four JVMs; the gate part of the set does the six samples, `--deep` all 532). The quoted (`«end».«fun».f`), rewritten (`So_rry`) and overloaded (`f_I_I`, `mod_II_I`) names are among them; the 3,887 accepted entries agree.
- A `lean` member that is `null`, or a number: refused ("has no lean member"), no module. A quoted variant of the right name (`«spec».Arith.add` for the emitter's `spec.Arith.add`): refused, the bytes differ. Filed: the `null` case.
- A lifter-refused method (`spec.UnsupClassLiteral#classHash(I)I`, `REJECTED` with the lifter's `UNSUPPORTED_INSN` reasons) flipped to `ACCEPTED` with a `lean` name: refused ("the emitter writes no model of it"), no module. Filed.
- `--split-files` with the right manifest is still the M1 refusal (exit 2 before any name is compared); not this task's.

**Note N1, extended (no fixture, not this task's spec).** An entry whose `status` is a third word (`"accepted"` in lower case) with a wrong `lean` name is skipped by the name check and the document is emitted (exit 0). Section 8 gives `status` the two words and no rule for a reader that meets another; `achates lean` reads no verdict, by the round-1 note. Among the 532 goldens there is no entry the checker alone rejected (every `REJECTED` entry is a lifter refusal, `refused` in the IR), so a flipped checker verdict could not be probed on a golden. For M3-T4b's reviewer, when the emitter starts reading the manifest's per-method facts (section 9): a `status` that is neither word, and a `REJECTED` entry of a lifted method, should each fail there.

**Verdict: approved.** The sentence of section 8 under review holds on the branch for every well-formed manifest: the name the emitter writes is compared with the `lean` member of every accepted entry before a file is written, and the comparison is of the whole string. No golden changed, no `docs/promise/**` file changed, no `assumes` word is new. The set gained four checks (about 4 CPU s in the gate part, 22 in all, under the 60 CPU s cap); the gate was not rerun this round (the request: no gate unless the set cannot judge the fix; the builder's round-2 gate on `ddc56e1` is above). The merge gate decides. **Next: `ops/finish M3-T3c`.**
