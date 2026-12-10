# SV-Benchmarks as the adapter reads it (M4-T8b)

What was found by looking at the repository at the pinned commit (`4722a2aeea224f89669edb1d4eba8a9bb8324f4c`, 2026-10-05; `scripts/fetch-sv-benchmarks.sh`), and what the adapter did with it. Commands are at the end.

## 1. Layout

- `java/<set>/<Task>/<File>.java` and `java/<set>/<Task>.yml` beside it. 356 entries in `jbmc-regression` (177 tasks after the links and `.yml` files), 210 in `jpf-regression` (104 tasks), 40 tasks in `algorithms`. Every task but a handful is one file named `Main.java` with `public class Main` in the default package and `public static void main(String[] args)`.
- The `.yml` lists the properties and their expected verdicts: `valid-assert.prp` (the `assert` statements never fail) and `no-runtime-exception.prp`. The adapter copies the two verdicts into `SOURCE.md` as a hint.
- `java/common/org/sosy_lab/sv_benchmarks/Verifier.java` is the API: `assume(boolean)` (halts the process when false), `nondetBoolean|Byte|Char|Short|Int|Long|Float|Double()`, `nondetString()`, `nondetObject(Class, ObjectFactory)`. A task's `.yml` puts `../common/` on its source path; a task imports `org.sosy_lab.sv_benchmarks.Verifier` and nothing else of it (a few use `ObjectFactory`).
- License files: `java/jbmc-regression/LICENSE` (4-clause BSD, "license: 4-clause BSD" in each header), `java/jpf-regression/LICENSE.Apache-2.0.txt` (a **symbolic link** to `../../LICENSE.Apache-2.0.txt`, itself a link to `LICENSES/Apache-2.0.txt`: both outside `java/`), root `LICENSE.Apache-2.0.txt` (a link), `LICENSE.GPLv2.txt`, `LICENSE.GPLv3.txt`. `algorithms/` has no license file, so the nearest ancestor with one is the root, which has all three.
- So a checkout must hold `LICENSES/`, `.reuse/`, `debian/` and the root's files (`scripts/fetch-sv-benchmarks.sh`: `git sparse-checkout --cone` of `java`, `LICENSES`, `.reuse` and `debian`; the root's files come with the cone), and the adapter follows a link only while it stays inside the checkout.
- Several READMEs: the root's (a "License" section: "The programs are under different licenses, … Most of the programs are under an open-source license such as Apache 2.0 or GPL"), `java/README.md` (an SPDX header only) and `jpf-regression/README.txt` (where the programs come from).

## 2. What the rules give on this tree

Under promise v3 (M4-T8e; `docs/notes/promise-v3-summary.md` section 8.5), `bin/achates adapt --all-reasons` on the pinned commit (59.5 s (builder acceptance, 2026-10-06): the license rules for every program, and the two compiles of each of the 104 that pass):

| Set | Programs | Written | Skipped, the first reason |
|---|---|---|---|
| `jbmc-regression` | 177 | 0 | 173 `LICENSE_UNCLEAR` (the 4-clause BSD file matches no listed license), 4 `MULTI_FILE` |
| `jpf-regression` | 104 | **104** | none |
| `algorithms` | 40 | 0 | 36 `LICENSE_UNCLEAR` (the root's GPL files), 4 `MULTI_FILE` |

Every written program has `SPDX: Apache-2.0`, and each `SOURCE.md` has the record of what rule 3 read (`docs/fixture-format.md` section 13.3): the texts read (`README.md`, `java/README.md`, `java/jpf-regression/README.txt`, `.reuse/dep5`, `LICENSES/LicenseRef-in-text-file.txt`), and two statements let through:
- `README.md` line 51, "Most of the programs are under an open-source license such as Apache 2.0 or GPL.", read with the headings "Collection of Verification Tasks", "Repository Description", "License": a share of the tree, at its root;
- `.reuse/dep5`, the paragraph for `java/jpf-regression/` (`License: LicenseRef-in-text-file`): a `LicenseRef` that adds nothing.

No other statement of any README on the way, no paragraph of `.reuse/dep5` but that one, no header and no metadata of a program names anything but Apache-2.0. The sentence before it ("The programs are under different licenses, which are specified either via a file `LICENSE*.txt` …") names no license and is not read as one. The two sets that stay out stay out for rule 2, as before: the jpf headers are the NASA notice ("Symbolic Pathfinder (jpf-symbc) is licensed under the Apache License, Version 2.0 (the "License") …", with "All rights reserved" and "you may not use this file except in compliance with the License", which withhold nothing), whose exact-byte header reading names Apache-2.0 and nothing else; `Origin of the benchmark` lines name no license. The 104 each compile under `javac` and `ecj`, `achates licenses check` passes on them, and the output is the same on a second run. Their `entry` parameters: 36 with one `int`, 18 with two, 34 with none (the `_true` variants of the jpf pairs are the same program with the inputs written out), and 8 with a `float` or `double` (kept: the checker rejects `FLOAT`). Every one has at least one `assert`.

Under v1 (M4-T8b's run) none of the 321 was written: the root README's sentence about "most of the programs" read as naming the GPL for the tree, and skipped `jpf-regression` alone. That finding is closed by promise v3 (decision "M4-T8c").

## 3. Decisions that came from looking

- **One `Verifier` call, one parameter.** Almost every task calls `Verifier.nondetInt()` once or twice at the top of `main`; the calls in loops or in helper methods are skipped (`NONDET_REPEATED`) and no program of the jpf set needs them.
- **`assert` is rewritten, not left.** `javac`'s `assert` reads `$assertionsDisabled`, set by `Class.desiredAssertionStatus()` in `<clinit>`: not a behaviour the model has. The rewritten statement is the same on every run.
- **`Main` is renamed**, because the `feature` of a header must be unique across the fixtures and every task's class is `Main`.
- **A task with a second `.java` file is skipped** (`MULTI_FILE`): a fixture is one file (`docs/fixture-format.md` section 1).
- **The adapter does not judge the program.** It never writes `verdict`; the upstream `.yml` verdicts are in `SOURCE.md` and mean "some vector reaches an assertion failure" or "none does", which is not the same as accepted or rejected by the checker.

## 4. Commands

```
scripts/fetch-sv-benchmarks.sh                                   # build/upstream/sv-benchmarks at the pin (3 s): java/, LICENSES/, .reuse/, debian/ and the root
bin/achates adapt --out build/adapted --all-reasons              # 321 programs, 104 written, about 47 s
d=$(mktemp -d) && mkdir -p "$d/tests/fixtures/public" && cp -r build/adapted/jpf-regression "$d/tests/fixtures/public/" && bin/achates licenses check --root "$d"   # 104 ok, the record's check included
```

M4-T8e uses the eight exact-byte readings of decision M4-T8e, item 4, and the
closed grammar of item 6. Both README SPDX lines name Apache-2.0; the root's
line 51 alone is recorded as case 1. Every copied program has the three reviewed
header comments. The matching dep5 paragraph has Copyright value `unknown`
and LicenseRef-in-text-file, whose exact reviewed text adds nothing. Its License
field is on line 167. No prose parser decides this result.

The independent check passes all 104 directories (8.4 s with the install refresh).
The two rejected sets stop first at rule 2. Each written program compiled under
javac and ECJ during adaptation. No public fixture was copied into the repository;
that is M4-F2's test-writer step.
