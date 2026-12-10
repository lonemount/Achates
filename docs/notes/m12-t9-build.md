# M12-T9 build, part 1

Builder-trusted, 2026-11-12, lane L (cores 8 to 11), 16 GB, nothing timed.
Initial tree clean at `0174aa5e5`; merged `main` (`git merge --no-commit main`)
without conflicts, preserving the new task claim. Step 0 round 3 is approved.

The implementation follows sections 6, 11.9 and 12.10 of `m12-t9.md`, with
round 3 review observations O1 to O8. No limits, options or comparisons change.
The builder's script wiring follows this part in a separate session.

Merge validation: `make t0`, exit 0; total ok, wall 55.3 s, C=149.1,
f=1.18, judged=126.3, Q=4/1, S=240.0. Log under
`build/m12-t9-merge-t0.log` (untracked).

## Implementation and pinned API observations

Read the v4.34.1 sources `Lean/Replay.lean`, `Lean/Environment.lean`,
`Lean/Declaration.lean`, `Lean/Expr.lean`, `Lean/Level.lean`,
`Lean/Setup.lean`, `Lean/Data/KVMap.lean`, `Init/Prelude.lean`, and the
installed `include/lean/lean.h`. The implementation is safe Lean in
`TvCheck/Decode.lean` and `TvCheck/Replay.lean`.

- The replay takes a `Std.HashMap Name ConstantInfo` and a
  `Kernel.Environment`; it does not read options. Unsafe and partial constants
  are omitted. Its inductive block uses unchecked lookups, so the pre-check
  checks membership, kinds and constructor presence first. A quotient constant
  is refused, and the post-check verifies presence and kind of every safe
  nonpartial input constant.
- `Kernel.Environment` has a private constructor. The check uses the public
  `Environment.ofKernelEnv` on replay's result and carries decoded declaration
  membership separately in `Layout.origins`. It does not reconstruct a kernel
  environment by editing records. Statement checking, interpretation checking,
  Types comparison and theorem-module checking all use that membership map.
- `findWithExt` selects a root entry before checking the requested file.
  Resolution uses this order and checks the entry before the file (O7).
  N1 precedes every use of `modToFilePath`. N3 compares real paths, including
  the filesystem root as an ancestor. N4 checks every imported header at the
  default private import level; no package/model module is imported.
- On this ABI, objects have 8-byte headers; boxed scalars are odd words.
  Constructors hold pointer fields before scalar fields. Array and string
  capacities bound their storage; only logical elements are pointer fields.
  The walk checks all objects, including ignored extension objects, with
  backward pointers and the root last. The typed reader caches by address and
  expected type using separate typed maps, so it does not retain obsolete
  memo-table generations.
- `Level.zero` is a scalar. `Name` hashes and `Expr`/`Level` data are computed
  again. The suite reader compares those words and all decoded scalar fields;
  it also checks `constNames` against the decoded constants. It never reads
  `extraConstNames` or `entries` as typed values.
- Expression metadata in the honest build contains `DataValue.ofSyntax`.
  All six DataValue constructors are supported, including syntax, source
  information, substrings and preresolved names. These types have no hidden
  cached fields; their nested names, strings, integers, arrays and lists use
  the same checked reader. Other tags still refuse.
- `Int` uses the runtime integer ABI, not the ordinary inductive constructor
  layout: 32-bit signed values encoded in scalar words, or signed GMP bignums.
  Nat's scalar cutoff is 2^63; Int's cutoff is the signed 32-bit range.
  The suite control includes both signs, both cutoffs, 2^80, and syntax metadata.
- Multiple copies of a name are compared with the kept theorem's type,
  parameters and `all`, exactly as the toolchain's theorem duplicate rule
  does. Each other proof is replayed under a fresh `_achates_dup.<k>`, with a
  singleton `all`, and checked for presence before being dropped (O1/O3).
  Roots are sorted by `Name.toString`; import order is preserved (O2/O5).

No limit, heartbeat option, coverage rule or comparison rule was changed.
No cost measurements are taken, as directed; the design's measurements stand.

The legacy `checkModuleRoots` used `findSysroot`, which consults
`LEAN_SYSROOT`. It now takes the running executable's prefix too, and checks
N1 before its root tests. This makes its early refusals use the same pinned
entry as replay rather than an environment-selected directory.

During development, two read-only whole-build comparison attempts overlapped
a Lake rebuild and stopped when Lake replaced an `.olean` that the walk had
listed. These are incomplete probes, not decoder refusals of an honest file;
the final comparison is run on a stable build. Validation commands that build
shared outputs are serialized for the final acceptance.

## Self-test implementation and preliminary findings

The original 16 validation plants and their 16 honest forms passed with replay
connected. The replay-specific set then passed all 17 package variants:
`kernel`, `kernel-dep`, `library`, `forge`, `olean`, `bytes-a/b/c`, `escape`,
`shadow`, `beyond`, `dup-a/b/c-first/c-second/d`, and `newline`. Accepted duplicate
forms require exactly one proof checked and dropped. The N-level plants are
`quot`, `selfless`, `unadded` and N4. Suite sets cover honest input, `kernel`,
`forge`, `overlap` and `names`; the honest set also exercises all DataValue
forms, syntax/source fields and integer boundaries.

The first replay-specific run was killed at `dup-b` (exit 137): the fixed
16 GB cgroup reported one OOM kill. The parent had performed four import
comparisons and repeated direct package replays. The repair confines these
controls to generated `--run` workers under the same `build/` work directory.
The public CLI forms and validation checks are unchanged. The isolated run
passed without another OOM event; the memory limit was never raised. Each
worker runs in the foreground, records its output, and must exit 0. Duplicate
and N-level controls call the production replay helpers, including the exact
post-check and fresh-name replay.

`forge` uses the reviewer's `Fake.c3` layout, with the cached level-parameter
bit cleared. Its smallest dependent witness is
`def tvcheck.Plant.W.{u} : Type u := tvcheck.Plant.U.{0}`. The repaired check
refuses `W`. The `olean` plant refuses `tvcheck.Plant.value.tv` in `Tv` while
`Funs.lean` still holds the honest source. The newline plant uses a quoted Lean
identifier, with the component `bad\n\tok\ttvcheck.Plant#value(I)I`; its refusal
has `bad??ok?tvcheck.Plant#value(I)I` and neither stream has an `ok<TAB>` line.

The reproducible read-only probes are recorded in `m12-t9-build/`. Copy them
to `build/` before running, as in the final validation commands below. They are
not used by validation or by the gate. The comparison probe imports only its
own tool-built inputs, after decoding and checking their stored fields.

The package replay now reuses L for base roots already in L's checked header;
only additional toolchain roots are imported. Those known roots and their
closures have already passed N4. This avoids a second complete import of L
without changing N, its duplicate comparisons or any checking rule. The deep
worker's existing default of three jobs is unchanged; avoiding retained copies
matters to fitting that run in the assigned 16 GB.

## Quality bound: completing the shared suite

The first complete suite attempt was superseded after exceeding the gate's
unchanged 1,800-second wall limit (it was a standalone run, not a gate). It was
stopped by its recorded exact PID, 54621; no process-name matching was used.
Two implementation details were repaired, without changing a check:

- Raw object membership is a byte per eight-byte file slot. A pointer is valid
  only if it is a scalar, or its offset is aligned and its slot was marked by
  an earlier complete object. The root is still the last object. Typed reads
  re-read headers only at marked starts. Capacity, bounds, kinds, fields,
  reference counts and every pointer check are retained.
- The memo update consumes and pattern-matches the cache before updating its
  selected typed map. The previous separate projection/update retained the
  old map during insert. Inspection of Lake's generated C confirms that the
  selected map is moved into insert in the exclusive case, rather than
  incremented while the old cache is retained. Other typed maps are preserved.

The revised run passed on the exact shared definition's 310 roots:
`replay: ok: 57914 declarations of 340 modules replayed from the toolchain, 556 unsafe or partial not added, 279 duplicate theorems checked and dropped`.
It completed within the unchanged wall limit. No root or declaration was cut.

A raw layout check of all 341 checkout `.olean` files found 121 bignums; every
allocation word equals the absolute limb count (57 one-limb, 64 two-limb).
The suite decoder compares that word too, along with canonical sign/size and
the inline limb address. The metadata control covers both Nat and Int forms.

## Builder handoff (part 2)

The program entry is `lean/AchatesProof/TvCheck/Main.lean`, built by
`scripts/lake.sh build AchatesProof.TvCheck.Main` (the ordinary library target
also builds it). Start it in the checkout's environment:

```sh
scripts/lake.sh --root "$root" -C "$root/lean" env lean --run \
  "$root/lean/AchatesProof/TvCheck/Main.lean" --replay-modules M1 M2
```

The production suite roots are exactly `suite_modules "$root"` together with
`lean_modules "$root" AchatesProof`, from `scripts/proof-suite.sh`. The deep
worker uses `--replay-modules AchatesProof`. The existing package form is
unchanged: `--package DIR --manifest FILE --ir FILE`, and already replays before
item 3. Package replay succeeds silently before the method result lines.

`--replay-dir DIR` is accepted only before `--replay-modules`, at most once,
for self-tests. A directory run's success ends `, with --replay-dir`; production
callers must accept only a success line without this suffix. A directory run
writes no replay memo. Success counts are post-check counts; duplicate copies
were also checked under fresh names. Refusals are the forms in `docs/naming.md`:
package `refused<TAB><package><TAB>kernel<TAB><detail>`, suite
`replay: refused kernel: <detail>`, exit 1. Invalid CLI forms exit 2.

The builder still implements:

- `scripts/proofs.sh` step 5a, memoized by the listing key plus Main's source
  hash; its self-test calls that same function with a replay directory and
  verifies the plant refuses without a memo.
- `scripts/tv-build.sh`: once-per-run `AchatesProof` replay, accept only the
  unmarked success line, digest every checkout `.olean` plus Main before and
  after the run (review O9). A changed digest refuses the run.
- `scripts/tv-check.sh --self-test`: read the program's `kernel` plant refusal.
  Existing normal checks already include the replay.
- `docs/proof-regression.md`, the combined `make gate`, and the build review
  request. The final script-wiring acceptance includes step 5a's output in
  `make proofs`, both script self-tests, 543 tricky validations with equal
  digests, and the record in `docs/runs/M12.md`. No cost reruns are needed.

No change to `scripts/check-*.sh`, Lake configuration, `BuildConfig/`, the
promise package, limits, heartbeats or coverage rules is needed.

## Final acceptance, part 1

All commands ran in the foreground in this worktree, with the fixed 16 GB
limit and the original fixture harness's three jobs. The final code is the
slot/moved-cache implementation; no validation was omitted to obtain a pass.

| check | result |
|---|---|
| Build Main, InputTests and ReplayTests | exit 0 |
| Program `--self-test` | exit 0; original 16 plants and 16 honest forms, all 17 replay package variants, N-level controls and suite sets |
| Shared suite replay | exit 0; 57,914 declarations, 340 modules, 556 unsafe/partial omitted, 279 duplicate copies checked/dropped |
| Decode equals import, checkout | exit 0; all 341 `.olean` files, 59,013 constants |
| Legacy controls | old replay accepts `W`; theorem-only check accepts `kernel-dep`; package-first base accepts `library`; repaired check refuses each |
| `scripts/tv-build.sh --fixtures 'javac/*/tricky/*'` | exit 0; 73 packages, 544 accepted methods, 543 theorems, one uncovered method, 0 failures, 0 memoized |
| Decode equals import, selected fixture packages | exit 0; 365 `.olean` files, 14,381 constants |
| Final `make proofs` | exit 0; `proofs: ok`, `audit-axioms: ok`, statement check: 12 statements, 12 witnesses, 4 templates, 54 IR entries and 54 `Sem.tv` theorems |

The existing scripts are still M12-T7c's. This session exercised the package
replay through them and the suite replay directly. Step 5a, its memo and
script-level plant, the once-per-run deep replay and digests, and the combined
gate/review remain the builder's part. No review request is made for this
intermediate handoff.

Reproduce the shared suite and checkout comparison from the repository root:

```sh
scripts/lake.sh build AchatesProof.TvCheck.Main AchatesProof.TvCheck.InputTests AchatesProof.TvCheck.ReplayTests
scripts/lake.sh env lean --run AchatesProof/TvCheck/Main.lean --self-test
source scripts/proof-suite.sh
suite_modules "$PWD" > build/m12-t9-suite-modules.txt
lean_modules "$PWD" AchatesProof >> build/m12-t9-suite-modules.txt
mapfile -t replay_modules < build/m12-t9-suite-modules.txt
scripts/lake.sh env lean --run AchatesProof/TvCheck/Main.lean --replay-modules "${replay_modules[@]}"
cp docs/notes/m12-t9-build/decode-equals-import.lean build/m12-t9-decode-probe.lean
scripts/lake.sh env lean -R "$PWD" --run "$PWD/build/m12-t9-decode-probe.lean" "$PWD/lean/.lake/build/lib/lean"
scripts/tv-build.sh --fixtures 'javac/*/tricky/*'
make proofs
```

For the fixture comparison, form the same selection as `tv-build.sh`: sorted
`tests/fixtures/expected/ir/**/*.ir.json`, remove the `.ir.json` suffix, retain
units matching `javac/*/tricky/*` with an existing `build/fixtures/<unit>`
directory. Pass those 73 `build/tv-packages/<unit>/.lake/build/lib/lean`
directories to the same comparison probe. For legacy controls, copy
`legacy-controls.lean` to `build/` and pass checkout, the named plant directory
from a successful self-test, and `forge`, `kernel-dep` or `library` respectively.

Raw final evidence stays under `build/`; size and SHA-256 below. No raw log is
committed.

| log | bytes | SHA-256 |
|---|---:|---|
| `m12-t9-memo-build.log` | 541 | `fc18ab4f0ac6d79e93f6528920624f844315e15ee8d284e4b96dfe189a8016b8` |
| `m12-t9-self-test-accepted.log` | 2212 | `85eff046720f6c60726ffbede9f10fd121464d087a5ee307454feb85d50cca4d` |
| `m12-t9-suite-current.log` | 151 | `780c7f71c00996f455f1bdc9d812cad5934dc5ee2fdec3681c8e3c81bba4ab89` |
| `m12-t9-decode-equals-import-final.log` | 40389 | `e8ab6f5296322beba40b7c5e68a3abc3e0222eb2a369e70c9317855ee3afcc17` |
| `m12-t9-legacy-forge.log` | 23 | `f30039ebdbf0071181795f14d5a4c5a98d56470f2013d5da438fd8cc207bfc1c` |
| `m12-t9-legacy-dep.log` | 24 | `67f3cb1e84af4988c712c3ebddc9bf7187e3f4b520b252a407ace5d64be44eb5` |
| `m12-t9-legacy-library.log` | 25 | `7c922e7f5db3b43daff23fe0c13732caaf12e3159e932aa60aed465849aa2fe8` |
| `m12-t9-tricky.log` | 337 | `168c9da2a1bf8ef5f44a84f4918d11a12425416801c572d92a11cad8261554e2` |
| `m12-t9-decode-tricky.log` | 50882 | `5bfe0bd40a010a97517ef79a64a7a1a381887a31090af7c606096707f3d11056` |
| `m12-t9-proofs-final.log` | 100361 | `b0f4f102841256c1ffd3ec32f7363d758a3cd586ed25cc8a4de7444f1f77e862` |

Final t0's first attempt reached the unchanged 180-second limit in Gradle,
with no test failure reported: wall 180.7, C=327.1, f=1.00, judged=327.1,
Q=4/1, S=240.0, host load 7.11. Under the person's explicit cold-Gradle
instruction for this session, run t0's own command unchanged in the
foreground, then t0 again and the normal hook. Log: `build/m12-t9-final-t0.log`.

The unchanged foreground Gradle test/install command completed with exit 0
(no failure output). The following `make t0` passed: wall 11.4 s, C=13.5,
f=1.16, judged=11.6, Q=4/1, S=240.0. The normal commit hook runs t0 again.
The exact warm-up command was:

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

| final inner-loop log | bytes | SHA-256 |
|---|---:|---|
| `m12-t9-final-t0.log` | 1324 | `831f9e0cda1689366dfdd6ec5366b5720f98e70b73d13205cf3df908bd550a89` |
| `m12-t9-gradle-warm.log` | 0 | `e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855` |
| `m12-t9-warm-t0.log` | 2559 | `20743f9d3d2dc24f5fd17aeffc0485f88802c25b7b53d43b9b4bf25694ed7e66` |

Part 1 is complete. The trusted implementation diff starts at `dab865049`
(the merge of main). Part 2 and the combined gate/build review are the builder
handoff above; no branch was pushed.

## Builder wiring (part 2)

Builder, 2026-11-12, lane L (cores 8 to 11), 16 GB, nothing timed. The tree
was clean at `73c683c12` before the part was claimed.

`scripts/proofs.sh` now runs step 5a immediately after the suite build. One
function starts `TvCheck/Main.lean` in the checkout's Lake environment, accepts
only the complete unmarked `replay: ok` line in production, and prints
`proofs: FAIL: the replay` before a refusal. Its pass key is the existing
listing key plus the bytes of `Main.lean`; the key is removed before a real
run and written only after success. A `--replay-dir` run never reads, removes
or writes that memo. The script's self-test builds honest and skipped-kernel
modules under `build/`, calls that same function through `--replay-dir`, reads
the plant's `replay: refused kernel` line, and verifies that no memo exists.

`scripts/tv-build.sh` builds the replay program and replays `AchatesProof`
exactly once after a nonempty selection and before starting a package worker.
It accepts only the complete unmarked success line. A digest of every `.olean`
under the checkout's `lean/` plus `TvCheck/Main.lean` is taken after the build
and again after all workers; a missing or changed digest refuses the run. Its
self-test pins the replay before the first generator call and plants a changed
`.olean` to exercise the refusal. `scripts/tv-check.sh --self-test` now sends
the trusted program's retained `kernel` package through the wrapper and reads
both the rule name and `tvcheck.Plant.value.tv`. Normal starts already used
`scripts/lake.sh --root <root> -C <root>/lean env`, so section 3 required no
normal-route change.

Acceptance results:

- `scripts/proofs.sh --self-test`: exit 0; the plant was refused through step
  5a and no replay memo was written.
- `scripts/tv-build.sh --self-test`: exit 0; one replay preceded workers and a
  changed checkout digest was refused.
- `scripts/tv-check.sh --self-test`: exit 0; all trusted plants passed, then
  the wrapper accepted the honest package and passed through both
  `statement.term` and `kernel` refusals.
- `make proofs`: exit 0. Step 5a reported 57,914 declarations of 340 modules,
  556 unsafe or partial declarations not added, and 279 duplicate theorems
  checked and dropped. The following listing, axiom audit and statement check
  passed (54 `Sem.tv` theorems). An unchanged second run reported the replay
  memoized and passed.
- `scripts/tv-build.sh --fixtures 'javac/*/tricky/*'`: exit 0. Its one library
  replay reported 15,670 declarations of 214 modules, 323 unsafe or partial
  declarations not added and 106 duplicate theorems checked and dropped. The
  equal-digest run finished with 73 packages, 544 accepted methods, 543
  theorems, one uncovered method, zero failures and zero memoized packages.

No cost comparison was made; the task's existing design measurements stand.
Raw logs stay under `build/`:

| log | bytes | SHA-256 |
|---|---:|---|
| `m12-t9-proofs-self-test.log` | 21 | `069807e3147143e4f2d1d2ea7922b1932f4b8b3c98b2eba43e3aaa5a8d1410f0` |
| `m12-t9-tv-build-self-test.log` | 23 | `58236172009f1f567c19eec0eb262a7d95c1cb54142788198e01d71ec06f3a4f` |
| `m12-t9-tv-check-self-test.log` | 3,312 | `0e3f3afc14f69fb11333dacf8b3a7e4f68844f5e0ad502553242bbc4492a7a62` |
| `m12-t9-part2-proofs.log` | 100,614 | `aa0ddc30545313d14facc72b37a1bb2d799d8cf3bdba65f7c932c6e41758b1bc` |
| `m12-t9-part2-proofs-memo.log` | 100,521 | `9344afa6d2155b3a8baa3965d754a5c62e860341fcb2ca6d002e37e3aec13ad3` |
| `m12-t9-part2-tricky.log` | 488 | `bda0790897832a2070b5542ce8b479241d82d386529dcd16e7d4af4d5f50f6cc` |

Final `make t0` passed: wall 12.5 s, C=14.9, f=1.00, judged 14.9,
Q=4/1, S=240.0. Its log is `build/m12-t9-part2-t0.log` (2,559 bytes,
SHA-256 `60f04c934f2307020865f5746a73d8c8abf1a85f38eabf8b0a30faecab4397b6`).
The combined gate and the build review are next; no branch was pushed.

## Gate repair: DefinitionSafety's constructor-zero value

The first build gate on lane T (2026-11-12) refused
`Decode.lean:529` under the unchanged proof-library keyword rule: the explicit
constructor spelling `.«unsafe»` is a forbidden code word. The gate cancelled
its Gradle build after this failure; cancelled Test tasks are not separate
test findings. Gate table: wall 167.9 s, C=637.7, f=1.00, judged=637.7,
Q=4/1, S=2400.0; `build/gate-1.log`.

Inspected the pinned v4.34.1 source: `Lean/Declaration.lean:116–119`
declares DefinitionSafety's constructors in serialized order (unsafe, safe,
partial), deriving Inhabited. `Lean/Elab/Deriving/Inhabited.lean:142–149`
tries constructors in declaration order and keeps the first successful one.
Thus `(default : DefinitionSafety)` is exactly constructor zero. The decoder
uses that public instance for serialized tag zero; its existing range check
still rejects tags outside 0–2 and its other branches are unchanged.
`ReplayTests.lean` now checks that a definition with this safety value has
`ConstantInfo.isUnsafe = true`, so a changed default cannot silently change
the decoding. No keyword rule, comparison, replay rule or accepted input is
relaxed. The keyword check and the build of Main and ReplayTests both pass.
The repaired tree receives another gate as the task requires.

## Gate repair: include ReplayTests in the scan census

Gate 2 passed the keyword rule and all 44 Gradle Test tasks (42 executed,
two no-source), then failed M8-T5n's Census.lean: one of the 932 admitted
modules was absent from ScanTest's import closure,
`AchatesProof.TvCheck.ReplayTests`. The defect is in this task's trusted
`lean/AchatesProof/ScanTest.lean`, not the review fixture. Add its static
import, keeping the census and all comparisons unchanged. The gate cancelled
proofs, M12-T7c, M3-T4a and the generated-code build after the finding;
their results are not acceptance. Gate 2 was not stopped by its limit.

Gate 2: wall 1042.4 s, C=4023.8, f=1.00, judged=4023.8, Q=4/1,
S=2400.0; real failure, not over-budget-only. Log `build/gate-2.log`.
The required next gate follows the import repair and isolated census check.

The isolated unchanged reviewer command
`bash tests/fixtures/review/M8-T5n/run.sh` passes after the import: Leaf,
Census, collide and BuildConfig all `ok`, ending `M8-T5n review: ok`;
`build/m12-t9-census-repair.log`.

Raw gate evidence (not committed):

| command / log | bytes | SHA-256 |
|---|---:|---|
| `setsid -w make gate </dev/null >build/gate-1.log 2>&1; echo rc=$?` | 298,976 | `e6c4acb0ef10dc2d565afcf185819be7db703905d8fad151d50c0308484cd0c1` |
| `setsid -w make gate </dev/null >build/gate-2.log 2>&1; echo rc=$?` | 3,182,413 | `88778d50826d6c09200f509830607099edc79688248325d7cd43c7b458e6173a` |

## Gate session stop: M12-T7c exceeds its set cap

Builder-trusted, 2026-11-12, lane T (cores 0,2,4,6), 16 GB. Initial tree
clean at `108e58096`; local main (`860dcbf1e`) had no missing commits.
`make proofs` ran once before the gates and passed: wall 84.527 s,
user 75.791 s, sys 21.015 s; step 5a memoized, 54 Sem.tv theorems,
axiom and statement audits green. This result predates the two gate repairs.

All three gates ran alone, in the foreground, without a terminal:
`setsid -w make gate </dev/null >build/gate-<n>.log 2>&1; echo rc=$?`.
Each returned `rc=2`. Gates 1 and 2 found the owned defects and repairs
recorded above. Gate 3 passes the keyword rule and M8-T5n's census (all
four checks), and all 44 Gradle Test tasks (42 executed, two no-source).

**Remaining blocker:** `review fixtures: M12-T7c` ends
`M12-T7c review: ok`, with all seven cases PASS (honest, swap, relative,
usage, seam, records, phase), then is `OVER CAP`: 517.9 CPU seconds,
factor 1.07, judged 482.2 against the unchanged 60.0-second cap; wall
993.5 s, throttled 1504 periods / 512 ms. Its work is the real package
and wrapper wiring in `tests/fixtures/review/M12-T7c/run.sh`, documented
there as about 35 CPU seconds before this replay implementation. This
record does not attribute the extra cost to a particular function.

**Owners:** reviewer for the M12-T7c set; untrusted builder for its
`scripts/gate.sh` wiring/cap enforcement. Both paths are outside this
session's allowlist. The next owner must resolve the set's cost with the
cap unchanged, arranging any trusted replay performance follow-up that is
needed, then rerun the combined gate. No set, cap, budget, share, limit,
comparison or fixture was changed here. No fourth gate was run.

Gate 3 is a real cap failure, **not** over-budget-only and **not** a
wall-limit stop: total wall 1212.0 s, C=4722.8, f=1.00, judged=4722.8,
Q=4/1, S=2400.0. It cancelled proofs (in step 5a), M6-S1-f4 and the
generated-code build; those rows are not acceptance. No isolated
MutationNativeTraceTest stop was reported. The first-line status and every
section of `docs/reviews/M12-T9.md` remain unchanged; no build request is
eligible. The commit subject has no handoff marker.

The full gate tables below are the committed T1 evidence for this trusted
session; raw logs remain under build/. Reproduce each with the exact command
above. No raw log over 1 MB is committed.

### Gate 1

Log: `build/gate-1.log`, 298,976 bytes, SHA-256
`e6c4acb0ef10dc2d565afcf185819be7db703905d8fad151d50c0308484cd0c1`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.4   1796.5      0.5
achates fixtures build                       ok                  1.4   1796.1      2.2
achates fixtures list                        ok                  0.5   1794.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression FAILED (1)          0.7   1794.1      0.6
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
gradle build                                 cancelled             -        -        -
coverage rule (achates coverage)             ok                  0.9   1794.1      0.9
licenses of the public fixtures (achates licenses check) ok                  2.9   1794.1      2.3
gradle daemons                               accounting            -        -    477.1
the gate's own shell                         accounting            -        -    151.6
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=167.9 budget=600 limit=1800.0 C=637.7 f=1.00 judged=637.7 Q=4/1 S=2400.0
```

### Gate 2

Log: `build/gate-2.log`, 3,182,413 bytes, SHA-256
`88778d50826d6c09200f509830607099edc79688248325d7cd43c7b458e6173a`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.3      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.2   1797.0      0.3
achates fixtures lint                        ok                  0.4   1796.4      0.5
achates fixtures build                       ok                  1.4   1795.9      2.2
achates fixtures list                        ok                  0.6   1794.5      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.9   1793.9      0.6
semantics sentence citations                 ok                  0.2   1793.0      0.1
deep verdict judge self-test                 ok                  1.1   1792.7      1.2
make check-promise                           ok                  0.0   1791.5      0.0
lake build AchatesExec AchatesProof conformance ok                 32.4   1797.6     19.6
mutation runner self-test                    ok                 59.3   1792.7     56.0
review fixtures: M8-T5n                      FAILED (1)         75.4    838.4     40.9
gradle build                                 ok                826.0   1796.4      4.5
proofs                                       cancelled             -        -        -
review fixtures: M12-T5d                     ok                 47.4    886.0     24.0     1.12     21.4       90/33ms
review fixtures: M12-T7c                     cancelled             -        -        -
review fixtures: M3-T13a                     ok                 83.7    970.0     43.0     1.18     36.2      123/34ms
review fixtures: M3-T4a                      cancelled             -        -        -
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  1.1   1793.9      0.9
licenses of the public fixtures (achates licenses check) ok                  4.4   1793.9      2.3
gradle daemons                               accounting            -        -   1228.8
the gate's own shell                         accounting            -        -   2596.2
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.02
  at    223.5  took   1.4  cpu   0.9  factor 1.17
  at    245.0  took   2.5  cpu   1.0  factor 1.20
  at    268.1  took   1.8  cpu   0.8  factor 1.02
  at    290.0  took   2.0  cpu   1.0  factor 1.18
  at    312.0  took   2.8  cpu   1.1  factor 1.32
  at    334.9  took   3.0  cpu   1.0  factor 1.23
  at    358.0  took   2.6  cpu   1.0  factor 1.19
  at    380.7  took   2.2  cpu   1.0  factor 1.18
  at    403.0  took   3.2  cpu   0.9  factor 1.14
  at    426.2  took   2.6  cpu   0.9  factor 1.09
  at    448.9  took   1.6  cpu   1.0  factor 1.24
  at    470.5  took   2.1  cpu   1.0  factor 1.23
  at    492.7  took   1.3  cpu   0.9  factor 1.10
  at    514.1  took   1.9  cpu   0.9  factor 1.12
  at    536.0  took   1.5  cpu   0.9  factor 1.11
  at    557.6  took   1.8  cpu   1.0  factor 1.18
  at    579.5  took   1.8  cpu   1.0  factor 1.21
  at    601.4  took   1.5  cpu   0.9  factor 1.14
  at    623.0  took   1.4  cpu   0.9  factor 1.10
  at    644.4  took   1.7  cpu   0.9  factor 1.14
  at    666.1  took   1.5  cpu   0.9  factor 1.14
  at    687.7  took   2.1  cpu   1.0  factor 1.22
  at    709.9  took   1.6  cpu   0.9  factor 1.17
  at    731.6  took   1.9  cpu   0.9  factor 1.17
  at    753.5  took   1.6  cpu   1.0  factor 1.23
  at    775.2  took   1.7  cpu   1.0  factor 1.21
  at    796.9  took   1.6  cpu   1.0  factor 1.19
  at    818.6  took   1.6  cpu   0.9  factor 1.16
  at    840.2  took   2.0  cpu   1.0  factor 1.18
  at    862.3  took   1.5  cpu   1.0  factor 1.20
  at    883.9  took   1.9  cpu   1.0  factor 1.20
  at    905.8  took   1.8  cpu   1.0  factor 1.20
  at    927.7  took   1.5  cpu   0.9  factor 1.12
  at    949.2  took   1.8  cpu   1.0  factor 1.24
  at    971.1  took   1.2  cpu   0.9  factor 1.15
  at    992.4  took   1.5  cpu   1.0  factor 1.20
  at   1013.9  took   1.9  cpu   1.0  factor 1.19
  at   1035.8  took   1.3  cpu   0.9  factor 1.15
  at   1042.4  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=1042.4 budget=600 limit=1800.0 C=4023.8 f=1.00 judged=4023.8 Q=4/1 S=2400.0 (wall over the budget)
```

### Gate 3

Log: `build/gate-3.log`, 3,228,041 bytes, SHA-256
`afe4af2718292fd42e2179eecb14213d6e457bbb04011f000d3ea9555243a68e`.

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.7   1799.4      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.1   1797.1      0.2
achates fixtures lint                        ok                  0.4   1796.5      0.5
achates fixtures build                       ok                  1.2   1796.1      2.2
achates fixtures list                        ok                  0.5   1794.8      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.8   1794.2      0.6
semantics sentence citations                 ok                  0.2   1793.3      0.1
deep verdict judge self-test                 ok                  1.1   1793.1      1.3
make check-promise                           ok                  0.0   1791.9      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.6      0.1
mutation runner self-test                    ok                 46.7   1793.1     53.9
review fixtures: M12-T7c                     OVER CAP          993.5   1586.9    517.9     1.07    482.2    1504/512ms
gradle build                                 ok                750.5   1796.5      4.4
proofs                                       cancelled             -        -        -
review fixtures: M1-T6                       ok                 36.0    765.0     24.1     1.11     21.6       76/23ms
review fixtures: M2-T1a                      ok                 31.8    827.3     22.5
review fixtures: M2-T1e                      ok                 19.5    728.7     18.3
review fixtures: M2-T3b                      ok                 30.0    795.3     26.2     1.14     22.8       55/19ms
review fixtures: M3-T13a                     ok                 83.8   1045.8     43.4     1.10     39.5      120/44ms
review fixtures: M3-T4a                      ok                 56.5    884.1     33.7     1.10     30.5       79/24ms
review fixtures: M6-S1-f4                    cancelled             -        -        -
review fixtures: M8-T5n                      ok                 77.5    961.9     41.2     1.12     36.6      111/38ms
review fixtures: M8-T7-r9                    ok                 62.7    709.0     36.1     1.18     30.6       74/21ms
build of generated code                      cancelled             -        -        -
coverage rule (achates coverage)             ok                  0.9   1794.2      0.9
licenses of the public fixtures (achates licenses check) ok                  3.3   1794.2      2.3
gradle daemons                               accounting            -        -   1193.8
the gate's own shell                         accounting            -        -   2696.4
Q sources: cpuset=/sys/fs/cgroup/cpuset.cpus.effective (fallback /sys/devices/system/cpu/online); /sys/fs/cgroup/cpu.max=400000 100000
probe readings (quiet CPU 0.8): at s, took s, CPU s, factor
  at      0.0  took   0.5  cpu   0.8  factor 1.00
  at    213.1  took   1.4  cpu   0.9  factor 1.08
  at    234.5  took   1.8  cpu   0.9  factor 1.14
  at    256.3  took   1.8  cpu   0.9  factor 1.14
  at    278.2  took   1.6  cpu   0.9  factor 1.08
  at    299.9  took   1.9  cpu   0.9  factor 1.13
  at    321.9  took   1.7  cpu   0.9  factor 1.10
  at    343.6  took   1.9  cpu   0.9  factor 1.14
  at    365.6  took   1.8  cpu   0.9  factor 1.14
  at    387.5  took   1.3  cpu   0.9  factor 1.07
  at    408.9  took   1.2  cpu   0.9  factor 1.07
  at    430.2  took   1.4  cpu   0.9  factor 1.08
  at    451.6  took   1.6  cpu   0.9  factor 1.17
  at    473.3  took   1.3  cpu   0.9  factor 1.10
  at    494.7  took   1.5  cpu   0.9  factor 1.09
  at    516.2  took   1.5  cpu   0.9  factor 1.11
  at    537.7  took   1.8  cpu   1.0  factor 1.18
  at    559.6  took   1.4  cpu   1.0  factor 1.18
  at    581.0  took   1.3  cpu   0.9  factor 1.10
  at    602.4  took   1.5  cpu   0.9  factor 1.11
  at    624.0  took   1.6  cpu   0.9  factor 1.15
  at    645.7  took   1.7  cpu   0.9  factor 1.17
  at    667.4  took   1.6  cpu   0.9  factor 1.15
  at    689.1  took   1.7  cpu   1.0  factor 1.18
  at    710.9  took   1.5  cpu   0.9  factor 1.14
  at    732.4  took   1.6  cpu   1.0  factor 1.19
  at    754.1  took   1.5  cpu   0.9  factor 1.14
  at    775.7  took   1.1  cpu   0.9  factor 1.10
  at    796.8  took   1.4  cpu   0.9  factor 1.14
  at    818.3  took   1.5  cpu   1.0  factor 1.21
  at    839.8  took   2.0  cpu   1.0  factor 1.27
  at    861.9  took   1.7  cpu   1.0  factor 1.19
  at    883.7  took   1.5  cpu   0.9  factor 1.13
  at    905.2  took   1.4  cpu   0.9  factor 1.12
  at    926.7  took   1.5  cpu   0.9  factor 1.12
  at    948.3  took   1.4  cpu   0.9  factor 1.12
  at    969.8  took   1.5  cpu   0.9  factor 1.10
  at    991.3  took   1.5  cpu   0.9  factor 1.14
  at   1012.9  took   1.6  cpu   0.9  factor 1.14
  at   1034.6  took   2.6  cpu   1.0  factor 1.21
  at   1057.3  took   1.5  cpu   0.9  factor 1.11
  at   1078.8  took   1.5  cpu   0.9  factor 1.11
  at   1100.4  took   1.4  cpu   1.0  factor 1.20
  at   1121.9  took   1.8  cpu   1.0  factor 1.18
  at   1143.7  took   1.6  cpu   1.0  factor 1.18
  at   1165.4  took   1.7  cpu   1.0  factor 1.22
  at   1187.1  took   1.7  cpu   1.0  factor 1.19
  at   1212.0  took   0.5  cpu   0.8  factor 1.00
total FAILED wall=1212.0 budget=600 limit=1800.0 C=4722.8 f=1.00 judged=4722.8 Q=4/1 S=2400.0 (wall over the budget)
```

Proofs log: `build/proofs-gate-session.log`, 100,521 bytes, SHA-256
`9344afa6d2155b3a8baa3965d754a5c62e860341fcb2ca6d002e37e3aec13ad3`.

Final `make t0` passed before this stop commit: wall 10.7 s, C=13.1,
f=1.00, judged=13.1, Q=4/1, S=240.0. The normal commit hook runs it
again. Log `build/m12-t9-gate-stop-t0.log`, 2,559 bytes, SHA-256
`da0c6535e6012d831b9058470dc24f3a417afae12612ca8492d070df8dc63f67`.


## Combined gate after the set-cost repair (2026-11-12)

Builder-trusted; lane T (cores 0,2,4,6), 16 GB. Initial tree clean at
`1ec85568c`. Local `main` had 16 commits this branch lacked; `git merge main`
merged `457cb4d77` without conflicts in `db99d0d95`. No implementation,
fixture, comparison, time budget, CPU share or wall-clock limit changed in
this session. The only new tracked changes record this stop.

`make proofs` ran once, alone and in the foreground, with output in
`build/m12-t9-gate-proofs.log` (shell `time`, `setsid -w make proofs`, stdin
`/dev/null`). Exit 0; this run performed the fresh suite/library replay:

```text
replay: ok: 57914 declarations of 340 modules replayed from the toolchain, 556 unsafe or partial not added, 279 duplicate theorems checked and dropped
audit-axioms: ok
check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in the doc; 54 IR entries, 54 Sem.tv theorems)
proofs: ok
real	9m27.288s
user	9m20.342s
sys	0m18.814s
```

Then, alone and in the foreground, without a terminal:

```sh
setsid -w make gate </dev/null >build/gate-4.log 2>&1; echo rc=$?
```

Exit 2 (`make`); gate exit 1. This gate does **not** count: it is below its
budget and wall-clock limit but has a real failed review set. Its first
failure is the reviewer-owned `R3-dup` expectation, not a replay refusal:

```text
FAIL R3-dup expected names with copies, all one statement, some values that differ, some name in three modules, got:
       R3-dup names declared by two checkout modules: 128 (281 copies beyond the first, at most 10 copies of one name); not one statement by the toolchain's rule for two theorems: 2; with values that differ: 16; inside L's closure: 85, with values that differ: 10
```

**Owner: reviewer**, `tests/fixtures/review/M12-T9/run.sh:142–150` and
`tests/fixtures/review/M12-T9/tools/Round3.lean:165–189`. The probe reads the
checkout build’s module files and compares all declarations with duplicate
names, rather than just the production suite’s replay roots. It reports
two names that do not satisfy its condition that all copies are one theorem
statement. The output does not name those two declarations; this session
does not assign an unmeasured root cause. The fresh production suite replay
above passes, as does the gate’s `proofs` row. The next owner must diagnose
the census and its inputs without weakening the duplicate/replay rule.
No fixture edit or gate rerun was made.

The prior M12-T7c set-cap blocker is resolved in this gate: six cases PASS,
`M12-T7c review: ok`; CPU 32.8 s, factor 1.11, judged 29.6 s against its
unchanged 60 s cap. No set is over its cap. The failure cancels Gradle build,
M4-T16d and the generated-code build; they are not reported as passed.
There are 23 ok rows, one failed row, three cancelled rows and two
accounting rows. Host 1-minute load rose from 1.14 near the start to 12.55
during the run; minimum probe factor 1.00. No process was in state T at the
six-minute observation, so this is not M12-S4’s terminal/job-control stop.

The step-0 review file remains byte-for-byte unchanged, including its first
line `status: approved`; no build request or new review round is filed.
The prepared build request under `build/` was not installed. Stop for the
reviewer’s finding with a subject that has no handoff marker.

### Gate 4 table

```text
tier gate: step                              result          seconds    limit      cpu   factor   judged     throttled
lake preflight (scripts/lake.sh --check)     ok                  0.0   1799.4      0.0
lake callers (scripts/lake.sh --census)      ok                  0.8   1799.3      1.1
content hash of the checkout                 ok                  0.9        -        -
install the achates command                  ok                  0.2   1797.0      0.3
achates fixtures lint                        ok                  0.4   1796.3      0.5
achates fixtures build                       ok                  1.3   1795.9      2.3
achates fixtures list                        ok                  0.5   1794.6      0.7
no forbidden keyword in AchatesExec, AchatesProof, ProofRegression ok                  0.6   1794.0      0.6
semantics sentence citations                 ok                  0.2   1793.3      0.1
deep verdict judge self-test                 ok                  0.8   1793.1      1.1
make check-promise                           ok                  0.0   1792.2      0.0
lake build AchatesExec AchatesProof conformance ok                  0.1   1797.5      0.1
mutation runner self-test                    ok                 46.7   1793.1     52.7
review fixtures: M12-T9                      FAILED (1)         14.3   1389.8     13.7
gradle build                                 cancelled             -        -        -
proofs                                       ok                163.6   1594.3     89.7
review fixtures: M12-T7c                     ok                 61.5   1506.9     32.8     1.11     29.6     118/104ms
review fixtures: M2-T1e                      ok                  0.2   1420.8      0.1
review fixtures: M2-T3b                      ok                 24.0   1444.9     24.4     1.04     23.4       19/13ms
review fixtures: M3-T13a                     ok                 87.3   1594.3     41.5     1.07     38.7     159/132ms
review fixtures: M4-T16d                     cancelled             -        -        -
review fixtures: M8-T7-r5                    ok                 36.8   1420.4     30.2     1.05     28.7       24/21ms
review fixtures: M8-T7-r9                    ok                 40.1   1430.4     31.9     1.05     30.3       35/32ms
build of generated code                      cancelled             -        -        -
conformance --profile quick                  ok                  7.0   1383.3      3.7
coverage rule (achates coverage)             ok                  1.0   1794.0      0.9
licenses of the public fixtures (achates licenses check) ok                  3.6   1794.0      2.3
gradle daemons                               accounting            -        -    913.8
the gate's own shell                         accounting            -        -    373.8
total FAILED wall=432.6 budget=600 limit=1800.0 C=1619.6 f=1.00 judged=1619.6 Q=4/1 S=2400.0
```

Raw evidence stays under `build/` (not committed). Reproduce with the
commands above; the merge log is `git merge main`’s output.

| Log | Bytes | SHA-256 |
|---|---:|---|
| `build/m12-t9-gate-merge.log` | 5,357 | `d7f712346b39d428a363b68ed090a576997d40e39cf63723c960ac8cedf91900` |
| `build/m12-t9-gate-proofs.log` | 100,563 | `c295db0dd284fef4073624a5c023f27fe1650b82792c2c4d26e2abc824889d56` |
| `build/gate-4.log` | 448,531 | `8f69197f0cd61e87f68433ef4a5b7f7a41fed60eb5d1eed5614579a5e856be3a` |


### Commit checks for this stop

The first `make t0` reached its existing 180 s wall-clock limit in the
Gradle test/install step, with no test failure reported:

```text
total FAILED, wall-clock limit wall=180.4 limit=180 C=286.9 f=1.00 judged=286.9 Q=4/1 S=240.0 tier=t0 host-load=1.90
```

Applied the brief’s prescribed cold-Gradle cure. The warm-up script sources
`scripts/gradle-env.sh`, runs `achates_gradle_env "$PWD"`, copies
`scripts/gate.sh`’s exact `gradle_and_cli=(...)` line unchanged, and invokes
`"${gradle_and_cli[@]}" test`. Its actual Gradle test/install command is:

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

Ran it alone in the foreground: exit 0, 2.382 s wall, 0.669 user + 0.051 sys.
The next foreground `make t0` passed:

```text
total ok wall=10.0 budget=60 limit=180.0 C=12.0 f=1.00 judged=12.0 Q=4/1 S=240.0
```

Shell time: 10.564 s wall, 9.090 user + 4.740 sys. No test failure or
MutationNativeTraceTest stop was reported. Normal commit hook remains in use;
no bypass, changed limit, or further gate run. `git diff --check` passes,
and `docs/reviews/M12-T9.md` is byte-for-byte unchanged from the merged head.

| Inner-loop log | Bytes | SHA-256 |
|---|---:|---|
| `build/m12-t9-gate-final-t0.log` | 2,492 | `e5dcc9ac8f5f345723411845ff88edde662adf6af56b401fbca683a016b2bd26` |
| `build/m12-t9-gate-gradle-warm.log` | 42 | `4b78e1e20fa80120a048c577ac1794e529f5c5254b015c005fbe1e44e97c6c01` |
| `build/m12-t9-gate-warm-t0.log` | 2,596 | `b0ad81876ab4cf4db2b9ee722a34e60111bd1bd67a98f95ea90d398596208cf9` |

## Combined gate after R3-dup's input repair (2026-11-12)

Builder-trusted, lane T (cores 0,2,4,6), 16 GB, nothing timed beside either
command. Initial tree clean at `3f8529484`; local `main` (`457cb4d77`)
already contained (19 branch-only commits, zero missing), so no merge.
No implementation, fixture, comparison, time budget, share or limit changed.

`make proofs` once, foreground without a terminal:

```sh
{ time setsid -w make proofs; } </dev/null >build/m12-t9-gate5-proofs.log 2>&1
```

Exit 0; wall 78.747 s, user 73.964 s, sys 16.735 s (90.699 CPU s).
Suite/library replay memoized; generated models' validation checks passed.
`audit-axioms: ok`; `check-proof-statements: ok (12 statements, 12 witnesses,
4 templates in the doc; 54 IR entries, 54 Sem.tv theorems)`; `proofs: ok`.

Then one gate, foreground without a terminal:

```sh
setsid -w make gate </dev/null >build/gate-5.log 2>&1; echo rc=$?
```

Make rc 2, **over budget only: counts under CLAUDE.md and is not rerun**.
All 209 check rows ok, 21 memoized; two accounting rows. Every step
finished, no set over its cap, no failure or cancellation, nothing ended
by the limit. Wall 1546.7, C=5875.4, f=1.00, judged=5875.4 / S=2400,
Q=4/1, limit 1800. Gradle: `44 Test tasks: 42 executed, 2 no-source`.
Generated-code build passes. M12-T9: `all checks passed`, including the
repaired R3-dup census and its negative control; 16.3 CPU s, f=1.06,
judged 15.2 / cap 60. M12-T7c: ok, 33.1 CPU s, f=1.06, judged 31.0 / cap 60.
Proofs row `ok (memoized)`. Observed host 1-minute load 1.35 early,
20.75 during the final review sets; active new Java/Lean/javac processes
throughout, no observed state T. No M6-flake3 stop in this gate.

The complete table and probe readings are in `docs/reviews/M12-T9.md`,
"The build: review request". Its first line is now `status: requested`;
every earlier section is unchanged. The request records the property,
`main...M12-T9`, the implementation and wiring paths, the design's spec
sections, acceptance commands/results, and every plant's refusal point.

Raw evidence is not committed (the gate log exceeds 1 MB):

| Log | Bytes | SHA-256 |
|---|---:|---|
| `build/gate-5.log` | 4,226,764 | `bec02fc7d49b62a849064e214456cb8abeaeb1ebb62395d033c33500e8719283` |
| `build/m12-t9-gate5-proofs.log` | 100,566 | `4a51dbb3003f56442af693e106f9c25d8dd9a0b116bf0bdfebf3876a46336c4a` |

Final explicit `make t0` passes: wall 10.0 s, C=12.0, f=1.00,
judged 12.0 / S=240.0, Q=4/1, limit 180. No cold-Gradle recovery or
M6-flake3 stop. Command: `{ time setsid -w make t0; } </dev/null
>build/m12-t9-gate5-t0.log 2>&1`; exit 0. Raw log 2,621 bytes, SHA-256
`eef036fa144e7c15829c91de5f73c9a87fa4d2362e339ff8f995d53e291acc63`.
The normal commit hook enforces t0 again. Next: the build reviewer;
no branch is pushed and no merge is performed.


## Round 2 gate after the B1/B2 response (2026-11-13)

Builder-trusted, lane T (cores 0,2,4,6), 16 GB, nothing timed beside the
commands. Initial tree clean at `4620fb50a`; local `main` (`457cb4d77`)
already contained (22 branch-only commits, zero missing). The existing
build round 1 and its builder response are preserved byte for byte;
the review's first line is `status: requested (round 2)`, and this gate's
table is appended under the response. This session changes only that
review, this note and `STATUS.md`.

```sh
{ time setsid -w make proofs; } </dev/null >build/m12-t9-round2-proofs.log 2>&1
setsid -w make gate </dev/null >build/gate-6.log 2>&1; echo rc=$?
```

`make proofs` ran once: exit 0; wall 78.610 s, user 73.718 s, sys 16.877 s
(90.595 CPU s). Suite/library replay memoized; generated models validated;
`audit-axioms: ok`; `check-proof-statements: ok (12 statements, 12 witnesses,
4 templates in the doc; 54 IR entries, 54 Sem.tv theorems)`; `proofs: ok`.
The shell's `time` was used because `/usr/bin/time` is absent; an initial
attempt with that absent executable failed before starting `make`.

Gate 6 ran once: make rc 2, **counts under CLAUDE.md, over budget only**.
All 209 check rows ok (130 memoized), two accounting rows; all steps
finished, no set over its cap, no cancellation or wall-clock stop. Wall
792.5 s, C=2718.8, f=1.00, judged=2718.8 / S=2400.0, Q=4/1,
limit 1800.0. No rerun. The full table and probe readings are appended to
`docs/reviews/M12-T9.md`, “Gate for round 2”.

Deciding lines:

```text
44 Test tasks: 42 executed, 2 no-source
ok   B-built the worker builds the library (AchatesProof) before its first digest and the library replay
ok   B-memo after a run that failed because the library's build changed, the same command checks the package again (no pass is read from that run)
M12-T9 review: all checks passed
M12-T7c review: ok
M12-T6a review: ok (8 plants)
```

M12-T9: 41 checks pass; wall 74.2, CPU 48.4, f=1.07, judged 44.9 / cap 60.
M12-T7c: wall 64.0, CPU 33.5, f=1.09, judged 30.6 / cap 60. M12-T6a:
wall 64.5, CPU 29.1, f=1.09, judged 26.5 / cap 60. Generated-code build
passes. The B1/B2 response's separate self-test and real-tool B-stale
acceptance remain recorded in the review and `docs/notes/m12-t9.md` §13.
Observed host 1-minute load 0.80 before, up to 12.61 during, 2.10 after;
new Java/Lean processes throughout, no observed state T, no M6-flake3 stop.

Raw evidence stays under `build/` (the gate log exceeds 1 MB):

| Log | Bytes | SHA-256 |
|---|---:|---|
| `build/gate-6.log` | 3,491,518 | `bc6aefd7161d3e1dd0ab4d4789b459f4ebb52b3e5a240cd82b4de759d4179760` |
| `build/m12-t9-round2-proofs.log` | 100,566 | `da822b2e22a3cf200393def92e98ae418b5caea64e9264562a8ea6f8126378de` |

Final explicit `make t0` passes: exit 0, wall 10.3 s, C=12.2, f=1.00,
judged 12.2 / S=240.0, Q=4/1, limit 180.0. Command:

```sh
{ time setsid -w make t0; } </dev/null >build/m12-t9-round2-t0.log 2>&1
```

Raw log: 2,621 bytes, SHA-256
`1c6f4bd4f92283ae38b114a1b904236b9dede524ac8e5958010fcc3c106ad8e9`.
No cold-Gradle recovery or M6-flake3 stop. The normal commit hook enforces
t0 again. Next: the build reviewer, round 2's B1/B2 scope.
