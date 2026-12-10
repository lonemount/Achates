# C2-T1zn covering set

## Size first stopped at shape verification

Lane S1, cores 12–15, cgroup memory limit 16 GiB. The sizing tree is
`git archive 06d18f4a9ccf71e8661aac1bbf3576e9d2005b38` extracted under
`build/C2-T1zn/C2-T1n`. Its CLI is built with
`./gradlew -q :frontend:cli:installDist`. Build `AchatesProof` and
`AchatesProof.TvCheck.Main` through the archive's `scripts/lake.sh`.

Compile the existing `docs/notes/c2-t1zm/ShapeScan.java` and the scratch
`build/C2-T1zn/SizeFirst.java` against the archived CLI's installed jars.
Run `achates.cli.ShapeScan <archive> 20261116 1000 5 <mode> <cache>`
first with mode `gen`, then with mode `ecj`. This emits the first 200 ecj
units at the measurement seed using the differential's generated-unit
route, with five programs per unit and no Lean build.

The sizing scan uses column E of the prior measurement, with full
SHA-256 digests. It credits the first 100 units whole, walks programs in
order for shapes held fewer than twice, includes their reached methods,
and closes a document before the next program would take it above 300
theorems. It ranks the resulting documents by total JSON IR body bytes.
It emits the largest via `GoldenIr.generated` with closure enabled, using
`GoldenIr.GeneratedClassPaths` for those program families and
`LeanPackage.write` for the package. It compares the emitted shapes with
their stock records before timing.

| Quantity | ecj result |
|---|---:|
| Stock units scanned | 200 |
| Stock theorems | 60,194 |
| Distinct stock shapes | 13,412 |
| Covering documents proposed from stock records after 100 whole units | 27 |
| Largest document, programs / selected entries / emitted theorems | 19 / 250 / 299 |
| Largest document, JSON IR body bytes | 1,145,295 |
| Largest document, shapes changed on emission | 36 |
| Stock `c0000`, theorems / JSON IR body bytes | 306 / 440,432 |

Column E uses the first constant record for each bare `name`
(`shapes.py` line 62). The IR identifies a constant by `FieldKey`, which
holds the declaring class, name and type. The selected methods below
retain their stock method records after removing `line`, their stock
manifest records, and their own `GRID` records. Their E digests change
because the first `GRID` record in the covering package belongs to
`gen.G0518`.

| Stock unit | Selected method | Its own `GRID` | First `GRID` expected by E |
|---|---|---|---|
| `c0103` | `gen.G0518#gridSum()J` | `gen.G0518`, `[[I`, value −48 | `gen.G0515`, `[[S`, value 69 |
| `c0104` | `gen.G0521#gridSum()J` | `gen.G0521`, `[[S`, value 95 | `gen.G0520`, `[[B`, value −113 |

Both expected owners are outside their respective selected methods'
programs, so each owner's digits survive E's normalization. Both shapes
occur once in the scan. Adding records to the 299-theorem package cannot
give it two different first `GRID` records. Across the 100 units after
the whole prefix, singleton shapes alone require 100 distinct first
`GRID` owners. A document can supply one such owner, so preserving just
these shapes would require at least 100 covering documents in place of
the proposed 27.

This triggers the task's stop for a shape that cannot be restored inside
its covering package. The sizing run ended before worker timing, so it
produced no covering-row hours or `A` and `F` estimates. The architect
owns the shape decision and its sizing assumptions. C2-T1l uses the
whole row under the task's fallback.

### Evidence

The archived library build exited 0 after 400 jobs. It printed an
`Error: index out of bounds` diagnostic as `info` at
`AchatesProof/Tv/Tests.lean:4583`, with backtraces. The C2-T1n trusted
builder owns that test.

The scan inputs are under the archive's `build/gen/s20261116-n1000/lean/ecj`.
The candidate is `build/sizing/ecj/cover` in the archive. The first record
and the matching field record can be inspected in each package with
`jq -c --arg owner gen.G0518 '[.constants[] | select(.name == "GRID")] | {indexed: .[0], own: map(select(.class == $owner))[0]}' .achates-ir.json`.
Use `gen.G0521` for the second witness. The scan and comparison logs are
under `build/C2-T1zn/`.

| File | Bytes | SHA-256 |
|---|---:|---|
| `SizeFirst.java` | 11,364 | `e68d81465e496a7e841272ff9507daa3360b8c38eac3dfa1dcc7da2ba4fd351d` |
| `sizing-scan.log` | 1,332 | `40fe70c1d14f468543a097feff35655ca87fe9e08e14f62dd4b45dc77f46c813` |
| `sizing-shapes.log` | 1,746 | `de83791534916d69ffd6bd3f2f2f8cc2d4849a50271701424ea388734954f0bc` |
| `constant-witness.log` | 2,064 | `b69600f57f7e7c3918d4911fdd1d894fd1181c90253d5f5f7e7537bd717cebed` |
| `archive-library.log` | 128,878 | `7461962a6ab3d2f9eb89856a81c7709b5aae26c3b6568d6e3ad24136b5a89e6a` |

## Corrected size-first run under C2-T1zo

The 2026-11-27 run used lane S1, cores 12–15, a 16 GiB cgroup and the
existing `git archive 06d18f4a9` tree under `build/C2-T1zn/C2-T1n`.
That is the emitter and library revision used to measure column R
in decision "C2-T1zo". The source delta to C2-T1n's review request
under the emitter and proof library was confined to the library's test
module.

Run `docs/notes/c2-t1zo/run-scan.sh <archive> 20261116 9999` with
`ShapeScan.java` compiled against the archived CLI's installed jars.
It emitted 2,000 units of five programs for each compiler. Three Java
processes populated the existing atomic per-source Kotlin compilation
cache for `G5700…G7099`, `G7100…G8499` and `G8500…G9998` through
`SourceSet.compile`, with separate scratch class directories. The scan
restored those class files in its normal compilation route.

The Java measurement driver implements column R and the choosing and
packing rules in decision "C2-T1zo". With 100 whole units it reproduced
all six document-plan checksums in the architect's record, including
the programs and entry IDs in each document.

| Compiler | Shapes in first 200 | Documents from first 200 | Shapes in full scan | Documents in full scan |
|---|---:|---:|---:|---:|
| ecj | 12,706 | 51 | 107,539 | 463 |
| javac | 12,712 | 51 | 107,813 | 463 |
| kotlinc | 12,681 | 51 | 107,772 | 463 |

`CoverEmit.java` regenerated kotlinc document 431 through
`GoldenIr.generated`. It had 23 programs, 241 entries and 298 theorem
records with 1,543,227 IR body bytes. All 298 emitted theorem shapes
agreed with their individual stock shapes from the same compiler, with
zero missing or extra. Kotlinc stock unit `c1979` had 297 theorems and
676,845 IR body bytes.

Run `bash build/C2-T1zn/run-sizing-r.sh` with the Java measurement
drivers and the archived CLI jars under `build/C2-T1zn/`. It checks
the planned entries before starting the stock `generated-tv-sem.sh
--worker tv` route. The archived library replay checked 20,716
declarations across 285 modules. Each package ran alone, with Bash
wall and CPU timing and one-second cgroup and Lean RSS samples.

| Package | Wall s | CPU s | Theorems validated | Peak anonymous bytes | Peak Lean RSS KiB | Peak cgroup bytes |
|---|---:|---:|---:|---:|---:|---:|
| kotlinc covering `d0431` | 1,899.302 | 1,938.015 | 298 | 5,211,439,104 | 6,630,652 | 16,741,343,232 |
| kotlinc stock `c1979` | 2,046.362 | 2,073.582 | 297 | 5,115,990,016 | 6,440,748 | 16,811,372,544 |

Both workers exited with an `ok` result. The build, independent
validation check, statement listing, axiom audit and statement audit
passed. The `oom_kill` counter stayed at zero. The covering worker's
before counter was taken during the launcher preflight, about 30 seconds
before its start, because the first attempt left the snapshot read-only.

The largest anonymous reading rounds up to `A = 5` GiB. The larger
RSS excess at the two peak RSS samples was 1,646,915,584 bytes, which
rounds up to `F = 2` GiB and agrees with the previous stock record for
the rounded shared-file allowance. The release lane therefore uses
`min(18, floor((52 − 2) / 5)) = 10` workers. At the measured wall
times, 1,389 covering documents and 300 whole units project 903 worker
hours, or about 90 hours at 10 at once. Against the decision's 1,614
whole-row worker hours this is 0.56, below the 0.75 stop point. Using
the paired largest stock unit as the per-unit denominator gives 0.265.
These are projections from the largest inputs, with the measured
times from this lane.

| Raw file under `build/C2-T1zn/sizing-r/` | Bytes | SHA-256 |
|---|---:|---|
| `reports/084f72e485639e5ccb06.log` | 116,111 | `67248f86aafd5f14f38d7aaa11c2eaf2c45d8ab6dd6600a113b30dab00c8ca46` |
| `reports/084f72e485639e5ccb06.listing` | 5,111,874 | `ba854c706528fef207841d61967071ad35b5814703266f5a9f846c68d1e2e26c` |
| `cover.memory.tsv` | 97,932 | `1cde91b5a14cef0604f86f30b3352635f93cb701698e1e01ccda33b339dce04b` |
| `reports/2468f18c794f7065a602.log` | 117,731 | `47b4a0a67bc81aa7f8f0cd80dedc6907d6d37b9201e83a08afffe3203adbd60a` |
| `reports/2468f18c794f7065a602.listing` | 5,737,810 | `d9527c612ba12324529225047a93958846d0c1ee9dfdd1f746bcf20cbff050c9` |
| `stock.memory.tsv` | 105,528 | `fba9752c5002c4d662e146f2f7351182ca23601770fa8e6497a7a5ca4e9ff75b` |

## Command and self-test

`JOBS=10 scripts/generated-tv-cover.sh` runs the row on the 56 GiB
release lane after `gen-step.sh` has written its state and stock units.
`--whole-units` defaults to 100. `--jobs` overrides `JOBS`, and the
command uses one worker when neither is set.

The CLI scans stock units in order, credits the whole prefix and packs
selected programs as specified by C2-T1zo. It keys the per-package
validation memos with the stock worker's package inputs and class path,
the Lean runtime and proof library, the tool versions, the installed
validation CLI and the worker's scripts. The independent check uses
that CLI's `validate-ir --lean-term` route. After validation it re-reads the passing packages and checks
their theorem IDs, counts and resolved records against the selection.
It checks the original stock package inputs again before reporting the
row as passing.

The installed command's self-test passed on the first 200 saved units
of each compiler at seed 20261116:

```bash
scripts/generated-tv-cover.sh --self-test \
  build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean
```

It checks the partition fingerprint over `(unit, method ID, full shape
digest)` and the architect's document-plan checksums. It reported
12,706 ecj, 12,712 javac and 12,681 kotlinc shapes, with 51 documents
for each compiler. The two focused CLI test classes passed with
`-Pachates.t0=true`. An earlier plain Gradle test command also scheduled
the gate-tagged `MutationHitsTest`. That test disables its own native
build, and this checkout had no conformance executable. The gate builds
that prerequisite on its own route.

The full t0 Gradle command also exposed that new `CacheKey`
construction inside the CLI enters the mutation harness's
instruction-comparison set. The covering command now uses the
differential's existing content fingerprinting for its input hashes.
The stock worker owns the memo and its publication.

An impact search for `generated-tv-cover|generated-tv-sem|achates.*--help`
over review runners and tools found M1-T1d's root-help probe for
`extract`. Its `run.sh .` passed.

The Java planner was also read over all 6,000 saved units. It matched
all three full document-plan checksums. Counting the selected theorem
occurrences and their stock IDs gives this inventory before validation:

| Compiler | Planned theorem builds | Distinct stock IDs selected | Stock IDs outside the selection | Repeated shapes outside the whole prefix scheduled in one document |
|---|---:|---:|---:|---:|
| ecj | 165,898 | 158,524 | 443,420 | 20 |
| javac | 166,072 | 158,692 | 443,252 | 21 |
| kotlinc | 165,561 | 158,181 | 433,753 | 21 |
| Total | 497,531 | 475,397 | 1,320,425 | 62 |

The measured choosing rule can select a stock ID again after crediting
its whole unit. The release summary counts each passing build and
counts unbuilt stock methods by ID. On this input, subtracting 497,531
builds from the stock total instead would credit 22,134 repeated IDs
against other methods. The check uses the task's `min(2, times seen)`
passing theorems per shape. The report gives the number of repeated
shapes outside the whole prefix whose validations share a document so
that its statement on omitted stock contexts matches the actual run.

`build/C2-T1zn/cover-contexts.log` (693 bytes, SHA-256
`d273999e8478ca8bda837ba2eb6461f3bb4a88e310f0e1d2446ddd30d28fc565`)
was produced by `achates.cli.AssessCoverPlan <stock lean dir> 2000`,
which reads `GeneratedTvCoverPlan` and counts planned occurrences, IDs
and distinct packages per shape. Only the two size-first workers ran
validation on the large scan.

## Round 1 repairs and replay

On branch `C2-T1zn`, based on `c369d87c9`, lane S1 (cores 12–15,
16 GiB), 2026-11-27 to 2026-11-28 UTC.

The reader keeps the measured R hash. A second digest parses the owning
program component only in class names, method IDs, field keys,
descriptors and Lean namespaces. It preserves names and literal
payloads in the records. For a reached marker helper it also includes the
callable declaration name from `OwnChecker.check` on the complete
document. `Checked.callable()` supplies that binding even when the public
manifest rejects the marker helper, with the checker’s overload and
constructor-family suffixes. The stock census compares the guarded
inputs across each R class. Emission and passing-package checks compare
them to that census.

Before selection, the command reads the saved seed, count and chunk,
checks the ordered source families against the generator manifest, and
compares the expected per-language entry list with every active
artifact. Every entry must have an IR method record, including refused
and explicitly uncovered entries. The command verifies the exact
canonical IR, checker manifest, and all five proof modules against the
current stock writer. Inputs read for these checks also determine the
package digest. The final check reads the active inventory, package
inputs and class paths again.

The worker receives a private directory with the original unit and
compiler names and captured package inputs. The wrapper checks the
stock-generated Lake configuration and the effective `Achates`
dependency against the prepared Lean directory. The pinned Lake
writes a version 1.2.0 lock with one path dependency for this package.
A snapshot can acquire the matching lock on its first build. The memo
base binds the resolution, package digest and prepared library. The
wrapper calculates the stock script’s memo path from that base, the
unit, class fingerprint and stock source hash, and seeds the private
store only with a previously verified receipt. A new receipt is
published by atomic rename after the package’s digest, resolution,
result count, exact listed validation declarations and guarded shapes
pass, and after the final live-input checks. The namespace is
`generated-tv-cover-v2`. The stock TV and semantics-differential
workers run their existing steps.

### Deciding lines

| Command | Exit | Result |
|---|---:|---|
| `./gradlew -q -Pachates.t0=true :frontend:cli:test --tests achates.cli.GeneratedTvCoverTest --tests achates.cli.CommandLoadingTest :frontend:cli:installDist` | 0 | Six tests passed. The added accounting test gives two passing occurrences in one package and refuses the omitted third stock ID. |
| `tests/fixtures/review/C2-T1zn/run.sh .` | 0 | Both compiled honest twins passed. The changed parameter reads and Kotlin helper binding were refused. The ordinary program rename and both FieldKey controls passed. |
| `tests/fixtures/review/C2-T1zn/run.sh --deep .` | 1 | The normal plants passed. The first deep control used a scratch library distinct from its packages’ configured dependency and a worker double that emitted no Lake lock or staged worker memo. Its first check failed and the driver exited before the remaining deep plants. The reviewer owns this harness. |
| `bin/achates evidence tests/fixtures/review/C2-T1zn` | 0 | `0 method(s) judged`. The set is executable command evidence. |
| `tests/fixtures/review/M1-T1d/run.sh .` | 0 | `M1-T1d review fixtures: all ok`. The impact search was `rg -n 'generated-tv-cover\|generated-tv-sem\|achates.*--help' tests/fixtures/review -g run.sh -g 'tools/**'`. |
| `scripts/generated-tv-cover.sh --self-test build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean` | 2 | ecj 12,706 and javac 12,712 shapes and 51 plans each matched. Kotlinc stopped in `c0000` at `gen.G0003#nullableLet([I)I`, R `810b602b62206bad9f6742cb3848eca9af3c63382979679cd0553be4cc4d7287`. Wall 45.935 s. |
| `scripts/gen-step.sh --count 50` | 0 | Seed 20261127, chunk five, 30 units. 8,624 passes, 8,624 memoized and 1,728,822 rows. Zero mismatches, timeouts and crashes. Wall 42.016 s. |
| `scripts/generated-tv-cover.sh --whole-units 2 --jobs 2` | 2 | ecj and javac each had 12 repeated shapes with omitted stock IDs and fewer than two planned package identities. The kotlinc census stopped at `c0002`, `gen.G0012#nullableLet([I)I`, R `c3b7b86f736e982a48b1fce1ea5502b8c61d543b386470965da9315cc9953d01`. No package was dispatched. Wall 16.709 s. |

The archive disagreement is visible with
`jq -c '.methods[] | select(.id | contains("#nullableLet("))' .achates-ir.json`
in the archived kotlinc `c0000`. The local name and its load and
assignment references include `_i_a__let_G0001_nullableLet_1` in
`G0001` and `_i_a__let_G0003_nullableLet_1` in `G0003`. Both have
the same null-arm constant, 8. The decided R substitution deletes
the distinguishing part of those local names. F1 requires preserving
those names and stopping on disagreement. Normalizing that compiler
local or changing the R partition needs an architect decision.

The size-first inputs are still the archived stock unit `c1979` and
covering document `d0431`. The strict check of the archive made
from `06d18f4a9` exited 1 at
`saved Tv.lean differs from the stock writer` for `c1979`. The
merged C2-T1n tree changed `TvEmitter.java` after that archive.
The saved-input shape comparison alone exited 0. It found 297 stock
theorems and 298 covering theorems, with zero changed guarded proof
inputs over the covering document’s five source units. These are
read-only checks of the prior size-first record. Neither largest
package was rebuilt on the stopped selection. The commands and driver
are recorded below.

The F5 preflight and final audit enforce distinct package identities
for a repeated shape whenever the selection leaves a stock ID of that
shape unbuilt. The plan still credits the prescribed whole prefix and
packs the same programs in generator order, with the same cap. The
previous full-scale plan’s 62 one-document repeated shapes counted
all repeated shapes occurring outside the prefix. The round 1 replay
on the 50-program row applies the narrower omitted-ID condition. The
architect needs to reconcile the packing rule and the promised
contexts before the covering row can proceed.

### Size-first and statement-listing replay commands

The local Java driver was compiled with
`javac -cp 'frontend/cli/build/install/achates/lib/*' -d build/C2-T1zn/repair/tools build/C2-T1zn/repair/SizeReplay.java`.
It reads the largest stock and covering packages and compares each
covering theorem ID to its stock unit, found by dividing its program
index by five. Its source is 1,714 bytes, SHA-256
`a5e77a1258a6cbabab79749e293cd1923216f1e0ed3617fe1c36db017b741e6a`.

```bash
java -cp 'build/C2-T1zn/repair/tools:frontend/cli/build/install/achates/lib/*' \
  achates.cli.SizeReplay build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean/kotlinc \
  build/C2-T1zn/sizing-r/packages/kotlinc/d0431
java -Dc2.archivedWriter=true \
  -cp 'build/C2-T1zn/repair/tools:frontend/cli/build/install/achates/lib/*' \
  achates.cli.SizeReplay build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean/kotlinc \
  build/C2-T1zn/sizing-r/packages/kotlinc/d0431
```

The first command exited 1 in 2.829 s at the canonical-writer
comparison. The second command compares guarded shapes in the archived
inputs. It exited 0 in 3.761 s with
`c1979: 297 theorems; d0431: 298 theorems, 0 changed proof inputs over 5 source units`.

`bash build/C2-T1zn/repair/listing-check.sh` exited 0. The names from
the `tv` rows of all 18 previous real worker listings matched the
declaration names in their packages' `Tv.lean`. The driver is 698 bytes,
SHA-256 `ba156c64039d258e35ec019727ac256874c9584a7233c5f82a52e48a42b1dc80`.

### Real-worker scalar replay

`bash build/C2-T1zn/repair/scalar.sh` used the reviewer’s three
compiled one-method programs in a scratch root on this worktree.
The scratch root pointed at this checkout’s real Lean library.
Acceptance and cache checks ran
`scripts/generated-tv-cover.sh --root <scratch> --whole-units 1 --jobs 2`;
the one-context case used `--whole-units 0`. The first honest run
replayed 20,716 declarations in 285 modules. During that replay the
scratch launcher was set up to reuse its receipt for later controls
only when the Lean sources, configuration and `.olean` fingerprint
matched. The package validations invoked the unchanged real stock
worker. The driver is 3,773 bytes, SHA-256
`223707734adcda80669ee3ad87cfd6c38f16a00eb6fd1aa85d13475957177b55`.
The scratch replay launcher is SHA-256
`ea3c8d521641f6d0bbaa9bee33309385aed473fc74c064774f097f9a3cad8e7f`.

| Control | Exit | Deciding output |
|---|---:|---|
| Interrupted rechunk from one program to two per chunk | 2 | `generated chunk entries differ from the active inventory` in ecj `c0000`. |
| Two passing planned occurrences in one document | 1 | Each compiler had one repeated shape with an omitted ID and fewer than two planned contexts. No package was dispatched. |
| Unsampled stock unit with its theorem and marker truncated | 2 | `saved Tv.lean differs from the stock writer` in javac `c0002`. |
| Same unsampled unit with a changed `Funs.lean` | 2 | `saved Funs.lean differs from the stock writer` in javac `c0002`. |
| Cold honest run | 0 | Six real workers passed. Each compiler validated two occurrences of one stock ID and left two IDs unbuilt. Wall 481.800 s. |
| Warm honest run | 0 | Six `ok-memoized` receipts and the same counts. Wall 3.825 s. |
| Warm run with a stale Lake lock | 1 | `invalid package Lake resolution` for javac `c0000`. The other five workers reused their passes. Wall 4.005 s. |
| Live model rewritten during a cold worker build | 2 | The Lake launcher saw a private package path and changed the live javac `c0000` instead. The package check reported `package inputs changed` and the initially empty shared memo namespace remained empty. Wall 104.392 s. |
| Retry with the changed model left in place | 2 | `saved Funs.lean differs from the stock writer` in javac `c0000` before dispatch. Wall 0.613 s. |
| Retry after restoring the honest model | 0 | All six real workers rebuilt and passed. Wall 95.953 s. |

The scalar driver exited 0 after checking those results, the private
path witness, the still-empty cache after the live rewrite, and the six
warm receipts. Its log is 5,947 bytes, SHA-256
`27ed3665672a775eb0d9d45121234bf87f7341c979ca94826ba7f856cafa55c8`.

The normal review set exited 0 on the final build with 24 passing
controls. The final deep run reproduced the first scratch-control stop
with exit 1. `make gate` remains due on lane T after the F1 and F5
decisions.

### T0

The tier’s Gradle warmup command exited 0 in the foreground.

```bash
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
make t0
```

`make t0` exited 0. The table ended with
`total ok wall=19.6 budget=60 limit=180.0 C=24.5 f=1.00 judged=24.5 Q=4/1 S=240.0`.

## C2-T1zp resume

The worktree started clean at `35c987004` on lane S1 (cores 12–15,
16 GiB). Merge `8451e4692` brought in decision C2-T1zp. The root
Gradle warm-up from `scripts/gate.sh` exited 0 before T0.

R1 escapes percent signs and substitutes the owning program token in
record keys, values that identify names, and emitted proof text. The
record serializer keeps the payload of an IR const, the value of a
constant record, and the elements of a constant array. The same
replacement is used in the guard's reached helper bindings and proof
inputs. The emitted input reader uses the writer's method record and
model headers and the TV command's method and activation IDs. It decodes
the three UTF-8 components of constant declaration names before the
replacement and keeps the array-node suffix. For a stock or newly
emitted covering package, the guard reads the modules after the writer
comparison. For a passing package, it reads the modules bound to that
same verified digest.

Rule Q credits each whole unit once per shape. Within a covering
document a shape accrues an identity on its first occurrence. A
program whose closure would repeat a shape still short of two identities
starts the next document. The plan and passing-package checks both
require the minimum number of theorem occurrences and require distinct
identities for every repeated shape that occurs outside the whole
units. Only the separate stock-ID count decides how many stock theorems
were built at least once. The memo namespace is `generated-tv-cover-v3`.

### Round 2 review and scalar replay

`tests/fixtures/review/C2-T1zn/run.sh .` exited 0 with 24 passing
controls. The log is `build/C2-T1zn/round2/review.log` (1,295 bytes,
SHA-256 `6b329401795f6e386180debc3208020fe5b6d0392f6ed789c7e9cd25fd81914c`).
Decision C2-T1zp assigns the deep driver to the reviewer.

`bash build/C2-T1zn/round2/scalar.sh` exited 0. It used the same compiled
scalar programs and stock worker as the first replay. It reused the
prepared library's replay only after matching the library fingerprint
and used a fresh covering store. The driver updates the zero-whole
control to expect two documents per compiler and checks the v3 namespace
after the coordinated rewrite.

| Control | Exit | Wall | Result |
|---|---:|---:|---|
| Interrupted rechunk | 2 | 0.901 s | ecj `c0000` had different entries from the active inventory. |
| Split contexts, zero whole units | 0 | 106.721 s | Two covering documents passed per compiler, with zero theorem or identity shortfalls. |
| Truncated unsampled TV | 2 | 0.778 s | javac `c0002`'s saved `Tv.lean` differs from the writer. |
| Changed unsampled model | 2 | 0.774 s | javac `c0002`'s saved `Funs.lean` differs from the writer. |
| Cold honest replay, one whole unit | 0 | 67.853 s | Six workers passed. Per compiler, two occurrences of one stock ID passed and two stock IDs remained unbuilt. |
| Warm honest replay | 0 | 3.764 s | Six verified memo hits. |
| Stale Lake lock | 1 | 3.799 s | javac `c0000` had an invalid package resolution. Five workers reused their verified passes. |
| Live rewrite during a cold build | 2 | 99.328 s | The worker started from a private path. The live digest check refused the rewrite and the fresh v3 store stayed empty. |
| Retry the changed model | 2 | 1.664 s | The stock writer comparison refused javac `c0000` before dispatch. |
| Retry the restored model | 0 | 106.311 s | All six real workers passed. |

Driver `build/C2-T1zn/round2/scalar.sh` (4,080 bytes, SHA-256
`5fe14a1e0e693951db628d82021d87715662ab7b828067e0b6528c068c1d0df2`).
Log `build/C2-T1zn/round2/scalar.log` (7,277 bytes, SHA-256
`e9133b9dda4301ace679cb413a602740e5ff796e9bac84ec177e6cf1c5b716f2`).

### Archived partition and plans

The first 200 units of each compiler at seed 20261116 reproduced the
previous R partition in both directions. The comparison used
`GeneratedTvShapes` from `35c987004` for R and the repaired reader for
R1. Every theorem ID in either census appeared in the other, every
class mapped to exactly one class in the other partition, and each R
checksum matched the previous self-test. The 53 document plans for
each compiler, including program order, entries, theorem counts and
body bytes, matched the rule Q TSV checksums in the architect's note.

The archived kotlinc writer used `active:callee:` in `Tv.lean` where
the merged writer emits `active:#callee:`. The separate writer check
used the archived emitter JAR for kotlinc and the current writer for
ecj and javac. Both routes compared all five modules byte for byte.
The live covering command continues to require the current writer's
output.

The final focused Gradle run passed 5 `GeneratedTvCoverTest` tests and
3 `CommandLoadingTest` tests with zero failures. The covering tests
include a different model inside one shape, two occurrences in one
whole unit, and a plan and receipt with all stock IDs in one package.

The public self-test exited 0 in 67.797 s wall with the following
result lines.

```text
ecj: 12,706 shapes, 53 documents, partition and document plans match
javac: 12,712 shapes, 53 documents, partition and document plans match
kotlinc: 12,681 shapes, 53 documents, partition and document plans match
```

The three verified partition fingerprints and rule Q plan checksums
are in `build/C2-T1zn/round2/verified-partitions.log` (711 bytes,
SHA-256 `855508ac76be719162617dd9815183ff882072cd4ab58006439e383c0bf086a2`).

The final root Gradle warm-up and `make t0` both exited 0. T0 ended
with `total ok wall=25.7 budget=60 limit=180.0 C=28.0 f=1.00 judged=28.0 Q=4/1 S=240.0`.

### Acceptance and gate handoff

The 50-program generator and covering acceptance both exited 0 on
seed 20261128. All 6 whole units and 15 covering documents passed.
All three coverage checks ended with zero theorem and package
identity shortfalls. [Acceptance record](../runs/C2.md#c2-t1zn-acceptance-under-decision-c2-t1zp)

The next step is the gate on lane T. After the acceptance, both
`Cpus_allowed_list` and `cpuset.cpus.effective` still showed `12-15`.
`taskset -c 0,2,4,6 true` exited 1 with `Invalid argument`.

## Round 3 repairs

The round 2 verdict was `813a84907`. This worktree started clean
on lane T (cores `0,2,4,6`, cgroup memory limit 16 GiB). `git rev-list
--left-right --count HEAD...main` returned `15 0`.

For F6, the active census reads the same canonical generated Lake
configuration and lock as the worker before crediting each package's
shapes. The stock record carries the real dependency path and any
lock bytes. The final stock check rereads every route. If the census
saw a lock, its bytes must still match. If it saw no lock, Lake may
have created one for the same prepared library. The worker verifies
its own live lock and the private snapshot's resolution.

For F7, after the worker checks its snapshot, exact declarations and
listing, it rechecks the live package, compiler class path and
prepared library. It atomically moves the verified private receipt
into the shared store before cleaning its stage or printing `ok`.
The key binds the package bytes, declaration set, resolved library,
prepared validation inputs, compiler classes and Kotlin standard
library where used. A retry checks the census and its current inputs
before staging a receipt for the stock worker. The final state,
inventory, library and coverage checks decide the row.

The root Gradle warm-up below exited 0 in 2.38 s. The first command
wrapper tried `/usr/bin/time` and exited 127 because the executable
was absent. The rerun used Bash `time -p`.

```bash
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/achates/.built' test
```

`./gradlew -q -Pachates.t0=true :frontend:cli:test --tests achates.cli.GeneratedTvCoverTest --tests achates.cli.CommandLoadingTest :frontend:cli:installDist`
exited 0 in 5.04 s. `GeneratedTvCoverTest` ran six tests and
`CommandLoadingTest` ran three, with zero failures or errors. The new
test checks the active census and final stock recheck for an omitted
package with a first-build lock, a changed existing lock, a malformed
lock, missing or different dependencies, and each of the three
configuration variants named in F6.

`bash tests/fixtures/review/C2-T1zn/run.sh .` first exited 1 when its
Java controls could not compile against the changed planning API
(`incompatible types: boolean cannot be converted to Path`). The
repair preserved the existing writer-check entry point and gave the
active census a separate entry point. After rebuilding the CLI, the
same command exited 0 in 3.10 s with all 30 controls passing.

`bash tests/fixtures/review/C2-T1zn/run.sh --deep .` exited 0 in
1,354.18 s with all 47 controls passing, including the two previously
failing controls and the live-rewrite checks.

```text
PASS an interrupted row preserves the verified covering document on resume
PASS a changed Lake dependency cannot reuse the passing whole-unit memo
PASS a stale Lake dependency in the omitted third unit cannot disappear from the census
PASS fresh stock worker rejects the same stale Lake dependency
PASS a live rewrite during the selected stock build stops the row
PASS no passing memo for the changed package is published
PASS retrying the failing model cannot use the interrupted run's memo
PASS restoring the honest model rebuilds the changed package
```

Both prefix lengths reported `invalid package Lake resolution` at
javac `c0002/lake-manifest.json`. The interrupted run printed
`cover/ecj/s7-n3/d0000  ok  14.524  15.75  146576` and the resume
printed `cover/ecj/s7-n3/d0000  ok-memoized  0.015  0.02  6508`
(tab-separated in the reports).

| Log under `build/C2-T1zn/round3/` | Bytes | SHA-256 |
|---|---:|---|
| `review.log` | 1,774 | `18e243bc32b292c31fbc27b92e113b865fce45d50a71504bd6cc96b417e879f9` |
| `review-deep.log` | 2,948 | `a48780766def884775c7764dc036f0c2fd7802cd505b50bc4f9090aba15c6e30` |

The root Gradle warm-up on the repair exited 0 in 177.86 s. The
first `make t0` exited 2 at its 180 s wall limit. Gradle finished
`ok` in 173.0 s and the fixture golden step was `OVER LIMIT`. Host
load was 1.72 and there was no test failure. The second `make t0`
exited 0 and recorded the line below.

```text
total ok wall=12.8 budget=60 limit=180.0 C=15.3 f=1.00 judged=15.3 Q=4/1 S=240.0
```
Resume in a lane T session, run the gate once, and record its
disposition before updating the round 2 request.

The acceptance record's `make t0` exited 0 with
`total ok wall=24.4 budget=60 limit=180.0 C=26.7 f=1.00 judged=26.7 Q=4/1 S=240.0`.

### Round 3 acceptance

The repair is `beb35fa07`. Its pre-commit hook exited 0 and printed
`total ok wall=12.6 budget=60 limit=180.0 C=15.2 f=1.00 judged=15.2 Q=4/1 S=240.0`.

`bin/achates evidence tests/fixtures/review/C2-T1zn` exited 0 in 0.38 s.
It reported `0 method(s) judged`. The executable reviewer controls
supply the command evidence.

`bash build/C2-T1zn/round3/scalar.sh` exited 0 in 1,044.64 s. The
replay reran the stock workers and the prepared library replay. The
last two assertions required an ecj memo hit and a fresh javac pass
after the rewritten model was restored.

| Scalar control | Exit | Wall | Result |
|---|---:|---:|---|
| Interrupted rechunk | 2 | 0.412 s | `generated chunk entries differ from the active inventory` at ecj `c0000`. |
| Split contexts | 0 | 226.529 s | Two covering documents per compiler and zero final coverage shortfalls. |
| Truncated stock theorem | 2 | 0.348 s | `saved Tv.lean differs from the stock writer`. |
| Stale stock model | 2 | 0.346 s | `saved Funs.lean differs from the stock writer`. |
| Cold one-unit prefix | 0 | 210.869 s | Six passes and two unbuilt stock IDs per compiler. |
| Warm one-unit prefix | 0 | 181.809 s | Six `ok-memoized` results. |
| Stale Lake lock | 2 | 0.333 s | `invalid package Lake resolution` at javac `c0000`. |
| Live rewrite | 2 | 225.748 s | `package inputs changed` at javac `c0000`. A passing ecj receipt was present and a receipt for the changed javac package was absent. |
| Retry with changed model | 2 | 0.336 s | `saved Funs.lean differs from the stock writer`. |
| Retry with restored model | 0 | 195.236 s | `gen/ecj/s7/c0000` was `ok-memoized`. `gen/javac/s7/c0000` was `ok`. |

Driver `build/C2-T1zn/round3/scalar.sh` (4,374 bytes, SHA-256
`2d19c129f8a67614ec5bb990aa84faa9b281686673d41a658fe6f97933dd211b`).
Log `build/C2-T1zn/round3/scalar.log` (6,412 bytes, SHA-256
`51bf61ba46b40d03848f238a444717f418f16568ddcb6de5b408bb11dde42697`).

`scripts/generated-tv-cover.sh --self-test build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean`
exited 0 in 39.33 s.

```text
ecj: 12,706 shapes, 53 documents, partition and document plans match
javac: 12,712 shapes, 53 documents, partition and document plans match
kotlinc: 12,681 shapes, 53 documents, partition and document plans match
```

Log `build/C2-T1zn/round3/self-test.log` (244 bytes, SHA-256
`e12cce921b156804b354bd8f544686af000db757b93698f20937d5ee984cb629`).

The 50-program generator and TV row both exited 0. The generator
reported 8,648 passes and zero mismatches, all from keyed results.
All 21 TV packages passed. The final row counted 5,153 theorem
occurrences, with zero theorem or package identity shortfalls for
each compiler. [Commands, timings and counts](../runs/C2.md#c2-t1zn-round-3-acceptance-on-lane-t)

`setsid -w make gate </dev/null >build/gate-2.log 2>&1; echo rc=$?`
ran once on lane T and printed `rc=2`. All 228 check rows were `ok`.
The sole failure was the aggregate CPU budget. This run counts under
`CLAUDE.md`. [Table, load, timing and raw-log checksum](../runs/C2.md#c2-t1zn-round-3-gate-on-lane-t)

```text
total FAILED, over budget wall=1313.7 budget=600 limit=1800.0 C=4651.7 f=1.00 judged=4651.7 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```

Before committing the request, the root Gradle warm-up exited 0 in
0.56 s and `make t0` exited 0 with this verdict.

```text
total ok wall=11.7 budget=60 limit=180.0 C=14.3 f=1.00 judged=14.3 Q=4/1 S=240.0
```

## Round 4 repair and replay

The worktree was clean at entry. `git merge main` exited 0 and made
`d027420ee`, bringing in `18a09f35e` (`Merge C2-T1x`). The run used lane T
on cores `0,2,4,6` with a 16 GiB cgroup limit.

The active census, worker and final count use the same Lake transition.
Each observation validates the generated configuration and any live lock
against the prepared library. The first valid lock becomes the baseline for
later byte comparisons. The worker carries this state from entry through
memo lookup and checkpointing, then returns it with the receipt. The final
stock recheck forwards any newly observed lock to the count. Whole units and
covering documents both use the worker and final count path.

The merged-tree warm-up below exited 0 in 2.50 s.

```bash
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
```

`./gradlew -q -Pachates.t0=true :frontend:cli:test --tests achates.cli.GeneratedTvCoverTest --tests achates.cli.CommandLoadingTest :frontend:cli:installDist`
exited 0 in 5.83 s. The XML reports show seven and three tests respectively,
with zero failures, errors or skips. The new covering-document test accepts a
matching first lock at final count and refuses removal or a byte change once
the lock has been observed.

`bash tests/fixtures/review/C2-T1zn/run.sh .` exited 0 in 3.22 s with all 32
controls passing.

```text
PASS final count accepts the matching first lock after a whole unit passed
PASS final count refuses a first lock pointing to an unavailable library
```

`bash tests/fixtures/review/C2-T1zn/run.sh --deep .` exited 0 in 1,609.91 s
with all 52 controls passing. The four lines that failed across round 3's
normal and deep runs now pass.

```text
PASS final count accepts the matching first lock after a whole unit passed
PASS first Lake build of the live unit preserves its successful snapshot validation
PASS the successful snapshot with the matching first lock has a reusable receipt
```

The original stale-lock, interruption and live-rewrite controls passed.
The unchanged ecj whole unit reused its checkpoint and the restored javac
unit rebuilt.

| Log under `build/C2-T1zn/round4/` | Bytes | SHA-256 |
|---|---:|---|
| `review.log` | 1,922 | `ea1b2a7fa708f4bded114ad4a82761ef4202cf5012fae59f17502ac95a281d2b` |
| `review-deep.log` | 3,338 | `ef75caf457a230cfa41fd5d44a9016218d7da3245923ef67dc25d3d500805ece` |

The same root Gradle warm-up on the repair exited 0 in 178.79 s.
`make t0` exited 0 in 14.61 s.

```text
total ok wall=14.1 budget=60 limit=180.0 C=16.9 f=1.00 judged=16.9 Q=4/1 S=240.0
```

### Round 4 acceptance

The repair commit `8fe4475f1` passed its pre-commit hook.

```text
total ok wall=12.8 budget=60 limit=180.0 C=15.4 f=1.00 judged=15.4 Q=4/1 S=240.0
```

`bin/achates evidence tests/fixtures/review/C2-T1zn` exited 0 in 0.41 s.
It reported `0 method(s) judged`. The executable reviewer controls
judge the command.

`bash build/C2-T1zn/round4/scalar.sh` exited 0 in 1,080.39 s. It used
the previous scalar driver with its scratch directory moved to round 4.

| Scalar control | Exit | Wall (s) | Result |
|---|---:|---:|---|
| Interrupted rechunk | 2 | 0.422 | `generated chunk entries differ from the active inventory` at ecj `c0000`. |
| Split contexts | 0 | 236.886 | Two covering documents per compiler and zero final coverage shortfalls. |
| Truncated stock theorem | 2 | 0.347 | `saved Tv.lean differs from the stock writer`. |
| Stale stock model | 2 | 0.356 | `saved Funs.lean differs from the stock writer`. |
| Cold one-unit prefix | 0 | 217.378 | Six package passes and two unbuilt stock IDs per compiler. |
| Warm one-unit prefix | 0 | 184.389 | Six `ok-memoized` results. |
| Stale Lake lock | 2 | 0.337 | `invalid package Lake resolution` at javac `c0000`. |
| Live rewrite | 2 | 236.985 | `package inputs changed` at javac `c0000`. The ecj receipt was present and the changed javac receipt was absent. |
| Retry with changed model | 2 | 0.356 | `saved Funs.lean differs from the stock writer`. |
| Retry with restored model | 0 | 200.147 | `gen/ecj/s7/c0000` was `ok-memoized` and `gen/javac/s7/c0000` was `ok`. |

`scripts/generated-tv-cover.sh --self-test build/C2-T1zn/C2-T1n/build/gen/s20261116-n9999/lean`
exited 0 in 40.07 s.

```text
ecj: 12,706 shapes, 53 documents, partition and document plans match
javac: 12,712 shapes, 53 documents, partition and document plans match
kotlinc: 12,681 shapes, 53 documents, partition and document plans match
```

| Log or driver under `build/C2-T1zn/round4/` | Bytes | SHA-256 |
|---|---:|---|
| `evidence.log` | 265 | `43705ef29af32abeea5c4d8a74f002d372470c7a74f0ac40e2d6567b739a3a03` |
| `scalar.sh` | 4,374 | `dd7160c885efe300fd1582de65c9afe4a6e0b3e9d430d16d79487093aee0324b` |
| `scalar.log` | 6,414 | `5a0930ec5bb96f5f7a40fb7e808c29ac37056a879144258125cc57571a13f8c4` |
| `self-test.log` | 244 | `c1956237275dbf8f8f64aa9fff73ce0a7a4d4f9c27740a3b3fa52e8b6e6ced53` |

`scripts/gen-step.sh --count 50` and `JOBS=2 scripts/generated-tv-cover.sh --whole-units 2`
both exited 0. The row passed all 21 packages and counted 5,153 validated
theorem occurrences, with zero theorem or package identity shortfalls for
each compiler. [Counts, timings and logs](../runs/C2.md#c2-t1zn-round-4-acceptance-on-lane-t)

`setsid -w make gate </dev/null >build/gate-3.log 2>&1; echo rc=$?`
ran once and printed `rc=2`. All 229 checks finished `ok`. The
aggregate CPU budget was the sole failure, so the gate counts under
`CLAUDE.md`. [Step table, host load, failing lines and raw log checksum](../runs/C2.md#c2-t1zn-round-4-gate-on-lane-t)

```text
total FAILED, over budget wall=1545.9 budget=600 limit=1800.0 C=5545.3 f=1.00 judged=5545.3 Q=4/1 S=2400.0 (wall over the budget)
make: *** [Makefile:22: gate] Error 1
```

Before the round 4 request commit, the same root Gradle warm-up
exited 0 in 0.63 s and `make t0` exited 0 in 12.48 s.

```text
total ok wall=11.9 budget=60 limit=180.0 C=14.2 f=1.00 judged=14.2 Q=4/1 S=240.0
```

## Gate after approval

The 2026-11-29 lane T gate ran once on the clean round 4 approval head
`adf5e423f`, which already contained `main` at `18a09f35e`. All 229 checks
finished `ok`, including all 35 C2-T1zn controls. The gate returned 2 solely
for the aggregate CPU budget (2,538.9 judged CPU s of 2,400.0). Every set
stayed within its cap and every step finished before the wall-clock limit,
so the gate counts under `CLAUDE.md`. The operator can take the branch
through `ops/finish C2-T1zn` for C2-T1l line 3. [Lane T gate record](../runs/C2.md#c2-t1zn)
