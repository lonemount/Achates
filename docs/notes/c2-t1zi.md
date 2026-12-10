# C2-T1zi — Bounded compilation for the statement listing

## Design

Decision C2-T1zh, item 1, and C2-T1zi, items 1 and 2, in
`plan/C2-tasks.md` govern bounded compilation. Decision C2-T1zk, items 1
and 3, governs the preflight and binder repairs below. A compilation unit has at most
**U = 192 Lean expression nodes**, counting its type and value together, with
repeated occurrences counted each time. In pinned Lean v4.34.1, the LCNF
compiler uses `withAtLeastMaxRecDepth 8192` in `Lean/Compiler/LCNF/Main.lean`.
The listing's `maxRecDepth` option has its default value of 512, so that pass
uses 8,192, a numeric gap of 8,000 from U. The compiler also uses recursion
depth in its own passes and trusted helper inlining. The probe and real-document
runs exercise the unit bound with Lean's default recursion and heartbeat settings.

Keep rewritten subexpressions of at most 48 nodes in their parents. Each
larger subexpression becomes a reference to a definition in the audit's
environment once its children are available. The kernel checks the definition.
The audit marks it `noinline` to keep its body out of subsequent
compilations. Local variables are captured with Lean's
closure builder when a cut crosses a binder. Check the finished type and
value against U before calling the compiler.

The traversal substitutes the kernel values of input definitions and uses
`List.flattenTR` by the existing compiler-simp equality. The independent
residual-input scan checks each unit's value and type before compilation.
The last unit gives the entire document value to the existing manifest
comparison, in the same manifest order.

In pinned Lean v4.34.1, `Lean.Meta.Eval.evalExprCore` adds and compiles a
safe private definition with synchronous compilation. The audit uses the
same compiler settings to add several such definitions, and
`Lean.Meta.Closure.mkValueTypeClosure` supplies each definition's telescope.
Each compilation has its own starting heartbeat count and the default limit.
Only the final definition is evaluated as a `Sem.Ir.Doc`. The definitions
live in the audit's environment, which the ordinary listing never sees.

### Preflight fuel and binder traversal

`tvCompiledApart?` spends one unit of fuel just before the first inspection
of a name. The stack still visits both the type and value references in
their original order. Repeated pops reuse the earlier inspection. Fuel is
the environment's constant count plus one, which covers every distinct name
in a closure of kernel terms. If fuel reaches zero before a first inspection,
the walk refuses on that name with the existing reason text. The architect's
Guava probe counted 15,702 first inspections and 171,470 pushes. See
`docs/notes/c2-t1zk.md`, section 2.

Between compilations, `closeWordsTerm` matches and rebuilds expressions,
looks up constant origins and kernel values, checks the expansion set and
substitutes universe levels. Its binder steps allocate fresh local IDs,
extend the reader's local context, and instantiate and abstract expressions
with those locals. It uses `withLocalDeclNoLocalInstanceUpdate` for lambda
and forall binders and `LocalContext.mkLetDecl` under `withReader` for lets.
The latter preserves `nondep`, as `withLetDeclImp` does when it adds the local.
These are expression and context operations. `spendWordsNodes` only walks
expression constructors and subtracts from its node allowance. Both local
declaration paths omit the `isClass?` call that can reach `whnf` and read
the document-wide heartbeat count. The audit performs no instance search.
Type inference, definitional equality, closure construction, kernel checking
and compilation run within `compileWordsUnit`'s `withCurrHeartbeats`. See
the pinned Lean v4.34.1 APIs in `docs/notes/c2-t1zk.md`, section 3.

## Probes and five-program unit before C2-T1zk

Commands below run from this worktree. Logs are under `build/c2-t1zi/` and
the probe products are under `build/c2t1zh/`.

```sh
bash scripts/lake.sh --root "$PWD" -C "$PWD/lean" build AchatesProof.Templates AchatesProof.TvCheck.Input
bash docs/notes/c2-t1zh/probe.sh 256
bash docs/notes/c2-t1zh/probe.sh 257
bash docs/notes/c2-t1zh/probe.sh 520
bash docs/notes/c2-t1zh/probe.sh 2080
bash docs/notes/c2-t1zh/probe.sh 256 12
bash scripts/gen-step.sh --count 5 --chunk 5 --seed 20261116
sha256sum build/gen/s20261116-n5/lean/ecj/c0000/.achates-ir.json
bash docs/notes/c2-t1zh/unit.sh "$PWD/build/gen/s20261116-n5/lean/ecj/c0000"
```

The library build exits 0 with `Build completed successfully (34 jobs)`.
The generator exits 0 with `878 method(s) in 3 unit(s): 878 pass, 0 fail,
0 not modeled, 0 error(s); 175024 row(s), 0 mismatch(es)`. The ECJ unit's
IR SHA-256 is `6dd4d8245ef438d48038068d8ab57ea6221ce12a6e75466bcab19556921d8315`,
matching the 50-program run's first ECJ unit. Its manifest SHA-256 is
`fc559ddd7728a6a7f4b13712902d85053cd5ec28c7c4dd5960dfeb189207e461`.

| Probe or unit | Driver | Model build | Listing | Entries | Unequal | Missing | Parts |
|---|---:|---:|---:|---:|---:|---:|---:|
| `256` | 0 | 0 | 0 | 256 | 0 | 0 | 0 |
| `257` | 0 | 0 | 0 | 257 | 0 | 0 | 2 |
| `520` | 0 | 0 | 0 | 520 | 0 | 0 | 3 |
| ECJ `c0000` | 0 | 0 | 0 | 306 | 0 | 0 | 2 |

## Guava's whole-document inventory

Read-only inputs from the Gradle distribution under `/cache/gradle/wrapper/dists`:

| Jar | SHA-256 |
|---|---|
| `guava-32.1.2-jre.jar` | `bc65dea7cfd9e4dacf8419d8af0e741655857d27885bb35d943d7187fc3a8fce` |
| `failureaccess-1.0.1.jar` | `a171ee4c734dd2da837e4b16be9df4661afab72a41adaf31eb84dfdaf936ca26` |

Following C2-T1n's inventory, the Java 21 driver
`build/c2-t1zi/guava/GuavaEntries.java` enumerates `ClassPath.of` for
the Guava jar, in `classes()` order. For each class it writes the ids
in `Lifter.methods` order with `!method.hasNoCode()`.

```sh
trial="$PWD/build/c2-t1zi/guava"
guava=$(rg --files /cache/gradle/wrapper/dists -g guava-32.1.2-jre.jar)
dependency=$(rg --files /cache/gradle/wrapper/dists -g failureaccess-1.0.1.jar)
sha256sum "$guava" "$dependency"
/opt/java/openjdk/bin/java -cp 'frontend/cli/build/install/achates/lib/*' \
  "$trial/GuavaEntries.java" "$guava" >"$trial/entries.args"
sed 's/^/"--entry=/;s/$/"/' "$trial/entries.args" >"$trial/quoted.entries.args"
sha256sum "$trial/quoted.entries.args"
ACHATES_NO_REBUILD=1 bin/achates extract --classpath "$guava:$dependency" \
  --compiler javac --closure "@$trial/quoted.entries.args" --out "$trial/guava.ir.json"
ACHATES_NO_REBUILD=1 bin/achates check --out "$trial/guava.manifest.json" "$trial/guava.ir.json"
ACHATES_NO_REBUILD=1 bin/achates lean --lean-dir "$PWD/lean" --manifest "$trial/guava.manifest.json" \
  --out "$trial/pkg" "$trial/guava.ir.json"
bash docs/notes/c2-t1zh/listing.sh "$trial/pkg" "$trial/guava.manifest.json" "$trial/guava.ir.json"
```

The inventory exits 0 and hashes to
`ef9f825ff96c9b936564feb77a56942b33d3fbc7b294329d101163f1e2cfb07c`
after quoting its 15,544 lines (1,673,304 bytes). Extract, check and emit
each exit 0. The resulting 15,546-method IR (11,055,905 bytes) hashes to
`3f4e7ebbb19b26b2401cea83949668712775ab9285dedadc7c21389c9518182b`.
Both hashes match C2-T1n. Check reports `384 accepted, 15162 rejected`.
The listing driver builds only `Types Consts Funs Ir`.

### Stop in the existing preflight

The model build exits 0 with `Build completed successfully (36 jobs)`.
The built package's `Ir.lean` source is 10,097,389 bytes, SHA-256
`1a90992341c903af073016486002d3424f5c840694addaa1c946df658a1ffa71`.
The driver reports `listing rc=1 entries=0 unequal=0 missing=0 parts=61`.
Its own exit is 0 because it prints the listing exit and finishes with
`echo`. The listing fails before calling the bounded compiler.
The full `guava.log` is 2,268,776 bytes, SHA-256
`9bee388b1a73a575213d06dc23597dde65e17d16bb8bdf22af18fd42d0dd3186`.

```text
check_statements: manifest document Ir.doc cannot be audited: Sem.Ir.Reason.mk closure walk exhausted before every term was inspected, so its compiled code is not its term
```

I reproduced the refusal with main's script at `7ba1117a6` on the
same built model and manifest. Using a scratch path ending in
`scripts/check_statements.lean` keeps the ordinary listing route in
`scripts/lake.sh`.

```sh
base="$PWD/build/c2-t1zi/main/scripts"
trial="$PWD/build/c2-t1zi/guava"
mkdir -p "$base"
git show 7ba1117a6e8992150377b6e62b33ecdecb94e22d:scripts/check_statements.lean \
  >"$base/check_statements.lean"
bash scripts/lake.sh --root "$PWD" -C "$trial/pkg" env lean --run "$base/check_statements.lean" \
  Types Consts Funs Ir --manifest Ir.doc "$trial/guava.manifest.json" "$trial/guava.ir.json" \
  >"$trial/main-listing.txt" 2>"$trial/main-listing.err"
cmp "$trial/main-listing.err" "$trial/listing.err"
```

Main's listing exits 1. Both stdout files are empty. `cmp` exits 0.
Each stderr file is 172 bytes with SHA-256
`905f3486ca3013850dcbf8972f8e419b8f0bd0f591aefbeed72c554f5c9d890a`.

`wordsAuditPreflight` calls `tvCompiledApart?` before compilation.
The walk spends a unit of fuel on every pop, including names already
visited, even though the fuel is derived from the number of distinct
environment constants. It can therefore exhaust the budget on repeated
references in an honest document. Decision C2-T1zk authorizes the repair
described above under the person's approval of item 4.

## Acceptance at the stop

- The 2,080-method probe built its model (exit 0) and reached the listing.
  I stopped the probe driver by its process group when the Guava blocker was
  confirmed. The driver exited 143 with no listing verdict.
  `probe.sh 256 12` was next in that driver.
- The first `make proofs` and the fixture comparison used concurrent Lake
  builds of the checkout dependency. `make proofs` exited 2 after three
  missing `.olean` files (`SpecAttr`, `Runtime` and `Jdk`). I stopped
  the comparisons (exit 143) and retried `make proofs` without them. The
  retry built those modules and reached `ProofSupportAudit`. I stopped it
  at the Guava blocker (exit 143).
- The fixture selection is the 92 golden IRs with `.constants | length > 0`
  and the ten highest `.methods | length` (ties by path in C order), a union
  of 102. The inventory and selected paths are in
  `build/c2-t1zi/fixtures/{inventory,selection}.tsv`. The interrupted
  comparisons produced no verified result.
- The impact grep identified M8-T1b, M8-T3a, M8-T5j, M8-T7-r9, M12-T6a,
  M12-T7c, M12-T7e, M12-T7f, M12-T7g, M12-T7i, M12-T7j, M12-T7k and M12-T9.
  Their review runs, the review request and the gate are pending.

```sh
grep -lE 'check_statements|tv-build|generated-tv-sem|proofs\.sh|make proofs' \
  tests/fixtures/review/*/run.sh tests/fixtures/review/*/tools/*
```

C2-T1zk amended the resumption to rerun all acceptance probes after
the preflight and binder repairs, starting with the existing Guava
model and manifest. The fixture comparisons use the ordinary
`scripts/lake.sh` listing route for both scripts.

The implementation's first `make t0` exited 2 after its 180 s wall
limit. The deciding row was `gradle test (excluding deep, gate) OVER LIMIT`,
with no test failure reported. The prescribed recovery runs the same
Gradle command in the foreground before retrying `make t0`.

```sh
bash -c './gradlew -q -Pachates.t0=true "$0" :frontend:cli:installDist && rm -f frontend/cli/build/install/achates/.built && touch frontend/cli/build/install/.built' test
make t0
```

The foreground Gradle command exits 0. The `make t0` retry exits 0 with
`total ok wall=14.0 budget=60 limit=180.0 C=18.1 f=1.00 judged=18.1 Q=4/1 S=240.0`.

## Acceptance after C2-T1zk

`git merge main` exited 0 at `cf20a1188`, bringing in `27ac72fee`
(`Merge C2-T1zk`). Item 4's approval is recorded in `STATUS.md` on that
main revision. This run uses lane S1, cores 12–15 and 16 GB.

### Guava after the repairs

The acceptance rerun uses the IR, manifest and build from the inventory above.
The IR still has SHA-256
`3f4e7ebbb19b26b2401cea83949668712775ab9285dedadc7c21389c9518182b`.
The manifest has SHA-256
`3b445d1bcf448cbe16abfeee94ba6f2023d19ef444c71a98489230a9b69c93b3`.

```sh
trial="$PWD/build/c2-t1zi/guava"
bash docs/notes/c2-t1zh/listing.sh "$trial/pkg" "$trial/guava.manifest.json" "$trial/guava.ir.json"
```

The driver exits 0 and reports `model build rc=0`, with `Build completed
successfully (36 jobs)`. The package's build contains `Types.olean`,
`Consts.olean`, `Funs.olean` and `Ir.olean`. The listing reports
`listing rc=0 entries=384 unequal=0 missing=0 parts=61`. Its summary names
4 modules and 19,070 declarations, with zero refusals. Stderr is empty.
`build/c2-t1zi/guava/listing.txt` is 334,238 bytes, SHA-256
`e1671a06920bb657a3a87b21c17a3ae729f2d6555b3ccd148626bf652eb3802b`.

The listing buffers its records. To locate the long interval before it emits
them, I ran a scratch copy of the repaired script with stderr messages at
preflight, each call to `compileWordsUnit`, and the final compilation and
evaluation. The command was the same `scripts/lake.sh --root "$PWD" -C
"$trial/pkg" env lean --run` listing command from the preflight stop above,
with `build/c2-t1zi/diagnostic/scripts/check_statements.lean` and the same
model, manifest and IR. It reached `words diagnostic: root compiled` and
`words diagnostic: root evaluated` after 23,563 unit calls, including the
root. I stopped that copy at the start of the manifest audit (exit 143).
Its stderr was 542,066 bytes, SHA-256
`77f03ec9370a3e2e69e7d6e39607314d0524d5727534a7ca95f33b8346a19a61`.
The acceptance command above uses the ordinary script for the full manifest
audit. Each `Sem.expectedWords` call runs `Sem.activation`
twice, including through `Sem.reads`. `Sem.activation` performs one closure
round per method record, even after the reachable set stabilizes.

### Probes and five-program unit after the repairs

Each command uses the checkout's driver. It prints the driver, model build
and listing exits separately, plus all entries, unequal pairs, missing
methods and parts of the methods list.

| Command | Driver | Model build | Listing | Entries | Unequal | Missing | Parts |
|---|---:|---:|---:|---:|---:|---:|---:|
| `bash docs/notes/c2-t1zh/probe.sh 256` | 0 | 0 | 0 | 256 | 0 | 0 | 0 |
| `bash docs/notes/c2-t1zh/probe.sh 257` | 0 | 0 | 0 | 257 | 0 | 0 | 2 |
| `bash docs/notes/c2-t1zh/probe.sh 520` | 0 | 0 | 0 | 520 | 0 | 0 | 3 |
| `bash docs/notes/c2-t1zh/probe.sh 2080` | 0 | 0 | 0 | 2080 | 0 | 0 | 9 |
| `bash docs/notes/c2-t1zh/probe.sh 256 12` | 0 | 0 | 0 | 256 | 0 | 0 | 0 |
| `bash docs/notes/c2-t1zh/unit.sh "$PWD/build/gen/s20261116-n5/lean/ecj/c0000"` | 0 | 0 | 0 | 306 | 0 | 0 | 2 |

`sha256sum build/gen/s20261116-n5/lean/ecj/c0000/.achates-ir.json` exits 0
with `6dd4d8245ef438d48038068d8ab57ea6221ce12a6e75466bcab19556921d8315`.
`unit.sh` prints the same SHA-256 for its input copy and reports manifest
SHA-256 `fc559ddd7728a6a7f4b13712902d85053cd5ec28c7c4dd5960dfeb189207e461`.

### Proof suite

`make proofs` exits 0. The library builds 286 jobs and `ProofRegression`
builds 274. The kernel replays 57,973 declarations of 341 modules and checks
and drops 279 duplicate theorems. The last checks report `audit-axioms: ok`,
`check-proof-statements: ok (12 statements, 12 witnesses, 4 templates in
the doc; 54 ACCEPTED manifest entries audited, 54 Sem.tv theorems)`, and
`proofs: ok`. The log `build/c2-t1zi/proofs-repaired.log` is 917,780 bytes,
SHA-256 `95f5dcc2b3338db8866808db0a05fb07086ad40b2ee6bede2848177f76a4d8c4`.

### Fixture inventory after the repairs

```sh
fixtures="$PWD/build/c2-t1zi/fixtures"
git ls-files -z 'tests/fixtures/expected/ir/*.ir.json' |
  xargs -0 jq -r '[input_filename, (.methods | length), (.constants | length)] | @tsv' \
  >"$fixtures/inventory-repaired.tsv"
{
  awk -F '\t' '$3 > 0' "$fixtures/inventory-repaired.tsv"
  LC_ALL=C sort -t $'\t' -k2,2nr -k1,1 "$fixtures/inventory-repaired.tsv" | head -10
} | LC_ALL=C sort -u >"$fixtures/selection-repaired.tsv"
cmp "$fixtures/selection-repaired.tsv" "$fixtures/selection.tsv"
```

The inventory and sort exit 0. `cmp` exits 0 against the selection at the
earlier stop. Of 2,193 inventory rows, 92 have constants and the ten
most-recorded packages add ten distinct paths. The 102-row selection's
SHA-256 is `ebde0cf7e27f622fc3d44c2b6dffab52ff0167498e366b7a7a1362c502b26a72`.

For each selected golden IR, `ir`, pair it with the golden manifest at the
same relative path under `tests/fixtures/expected/manifest/`. Set `pkg` to a
scratch output directory and `mf` to the absolute manifest path. The driver
uses these commands and compares the complete listing streams.

```sh
mkdir -p "$fixtures/main/scripts"
git show 27ac72fee:scripts/check_statements.lean >"$fixtures/main/scripts/check_statements.lean"
ACHATES_NO_REBUILD=1 bin/achates lean --lean-dir "$PWD/lean" --manifest "$mf" --out "$pkg" "$ir"
bash scripts/lake.sh --root "$PWD" -C "$pkg" build Types Consts Funs Ir Tv
for revision in main branch; do
  lister="$fixtures/main/scripts/check_statements.lean"
  if [ "$revision" = branch ]; then lister="$PWD/scripts/check_statements.lean"; fi
  bash scripts/lake.sh --root "$PWD" -C "$pkg" env lean --run "$lister" Types Consts Funs Ir Tv \
    --manifest Ir.doc "$mf" "$PWD/$ir" >"$pkg/../$revision.txt" 2>"$pkg/../$revision.err"
done
cmp "$pkg/../main.txt" "$pkg/../branch.txt"
```

Both comparison batches exit 0. They report 74 and 28 packages, with both
listing exits and the `cmp` exit at 0 for each package. Comparing the
sorted paths from both logs with the sorted selection exits 0. Together
the 102 packages contain 797 entries and 4,649,068 listing bytes per
revision. The matching-path list has SHA-256
`ca6d1ba383926a9fbd5fa056e02cb82938f23be92ee158fc805e1e24ac75d338`.

### Impact selection and preflight records

The impact grep from the earlier stop exits 2 on 40 directory operands
and prints 17 matching files in 13 sets. Its stdout and stderr are in
`build/c2-t1zi/impact-files.txt` and `build/c2-t1zi/impact.stderr`.
The impact driver calls `tests/fixtures/review/<set>/run.sh .` and
`tests/fixtures/review/<set>/run.sh --deep .`.

For `M12-T7e`'s `compiled`, `initialize` and `unnamed` preflight cases, a
second invocation ran main's saved lister on the modules used by the branch's
deep run. The command was `bash scripts/lake.sh --root "$PWD" -C "$pkg" env
lean --run "$fixtures/main/scripts/check_statements.lean" Types Consts Funs
Ir Tv`, adding `--manifest Ir.doc <case-manifest> <words.ir.json>` for
`compiled` and `initialize`, and using the case's built `p-doc-compiled` or
`p-initialize` for `pkg`. Main exits 1 for all three, and each `cmp` of
the stdout and stderr against the branch exits 0. The deciding lines name
`Lean.Compiler.implementedByAttr` in the input module `Ir` for `compiled`
and `unnamed`, and `Lean.regularInitAttr` in `Tv` for `initialize`.

All 13 normal commands exit 0. Their deciding lines are below. The six
drivers whose interface accepts only a repository path treat `--deep` as
that path and report `cd: --: invalid option`.

| Set | `run.sh .` deciding line | `run.sh --deep .` for path-only drivers |
|---|---|---:|
| M12-T6a | `M12-T6a review: ok (8 plants)` | 1 |
| M12-T7c | `M12-T7c review: ok` | |
| M12-T7e | `M12-T7e review: ok` | |
| M12-T7f | `M12-T7f review: ok` | 1 |
| M12-T7g | `M12-T7g review: ok` | |
| M12-T7i | `M12-T7i review: ok (23 starts)` | |
| M12-T7j | `M12-T7j review: ok` | |
| M12-T7k | `M12-T7k review: ok` | |
| M12-T9 | `M12-T9 review: all checks passed` | |
| M8-T1b | `M8-T1b review: ok` | 1 |
| M8-T3a | `M8-T3a review: ok (583 JVM results from the four theorems, 4 statements pinned)` | 1 |
| M8-T5j | `M8-T5j review: ok` | 1 |
| M8-T7-r9 | `PASS: both names preserve the missing-witness refusal` | 2 |

The first `tests/fixtures/review/M12-T7e/run.sh --deep .` exits 1 with
`M12-T7e review: 3 FAIL`. The cgroup recorded one OOM kill during the
worker's cold Lean build. The two `w-honest` assertions had zero replay
calls and an empty result row, and `w-same` received empty argument records.
The other 35 cases pass, including the proof-workflow refusals at the source
scan, statement listing and statement-check stages. The same deep command
was run again with fewer concurrent jobs. It exits 0 with 37 PASS lines
and `M12-T7e review: ok`. `w-honest` audits two entries and two theorems
and stores a pass. `w-same` confirms that the validation check and the
listing receive the same manifest and IR.

| Set | `run.sh --deep .` exit | Deciding line |
|---|---:|---|
| M12-T7c | 0 | `M12-T7c review: ok` (35 PASS) |
| M12-T7e | 0 | `M12-T7e review: ok` (37 PASS on retry) |
| M12-T7g | 0 | `M12-T7g review: ok` (19 PASS) |
| M12-T7i | 0 | `M12-T7i review: ok (53 starts)` |
| M12-T7j | 0 | `M12-T7j review: ok` (10 PASS) |
| M12-T7k | 0 | `M12-T7k review: ok` (11 PASS, including `methods300` and `methods600`) |
| M12-T9 | 0 | `M12-T9 review: all checks passed` (89 checks, including `B-strict`, `B-census` and `B-stale`) |

### Commit check

`make t0` exits 0. The deciding line in `build/c2-t1zi/t0-repaired.log` is
`total ok wall=16.7 budget=60 limit=180.0 C=21.0 f=1.00 judged=21.0 Q=4/1 S=240.0`.
