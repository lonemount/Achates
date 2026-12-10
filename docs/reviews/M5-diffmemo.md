status: approved

# Review: M5-diffmemo — round 2

**Branch** `M5-diffmemo` at `85759e38` (round 1's review `5b9a966a`, round 1's change `085bfdec`, base `07eef605`). Under review:
`git diff 5b9a966a..85759e38 -- frontend/diff docs/testing.md`, the change to `Diff.runMethod` and `ObjectDiffTest`. Spec as in round 1:
PLAN §10.3 item 1 and D8; `docs/testing.md` 2.2, "Memoized (D8)", as amended; `docs/fixture-format.md` 9.1 and 6.3.

The request (the builder's paragraph, kept as written):

> Round 2 repair (builder, 2026-10-09): `diff-result/5` hashes regenerated input
> lines before lookup for object parameters and receivers, closing F1/F2;
> scalar/array-only methods retain recipe lookup. The review set is unchanged
> and all its checks pass; all 50 differential tests pass; foreground T0 passes
> in 34.1/60 s. One foreground gate
> completed every reported check successfully but stopped only over budget
> (603.7/600 s), cutting M4-T3a, M4-T16d, M4-T4a and M3-T6. Not rerun per the
> session rule; the operator's merge gate must be green. Details and timings:
> `docs/notes/m5-diffmemo-r2.md`, `docs/runs/M5.md`. Round 1's report follows.

## The property

As in round 1: a memoized result is returned only when a fresh comparison of the same method, run now, would compare the same inputs. Round 2
splits the methods in two. A method whose parameters, with the receiver that `MethodId.parse` adds for an instance shape, have an object type
generates its inputs in the worker before the lookup, and the key hashes the lines (`diff-result/5`). For such a method the property holds
whatever the candidates depend on. Every other method keeps round 1's recipe key, so for it the inputs must be a function of the recipe.

## Verdict: approved (round 2)

F1 and F2 are closed. The set `tests/fixtures/review/M5-diffmemo/` runs on `85759e38` with checks 1 to 4 unchanged, and every check passes.
Checks 1 (a), 1 (b) and 2 (twice) each show the stored answer equal to a fresh run's (FAIL = FAIL): the hit now misses, because the lines differ.

**Filed in round 2: check 5** (`java/rd/V.java`, `tools/Memo.java`, `run.sh`, README). The instance method `rd.V#r(I)I` has an `int`
parameter and a receiver that `V.gen` builds from the worker's default time zone. Its only object input is the receiver, which the method id
does not spell. Steps: `TZ=UTC` (PASS, stored), then `TZ=Asia/Tokyo` on the same store, against an empty store.
- On `85759e38`: ok, FAIL = FAIL (lines `09eca8e66840` against `e77de356c8a8`).
- Power, by hand (2026-10-09, `build/rvdm3`): with `085bfdec`'s `Diff` ahead of the install, checks 1, 2 and 5 fail (5 checks). With round 2's
  `Diff` planted so that the split leaves out the receiver (`id.params().subList(1, ...)` for an instance shape that is not `<init>`), check 5
  alone fails: cached PASS against fresh FAIL. Checks 1 and 2 do not see that plant.
- `achates extract --closure` and `achates check` accept `rd.V#r(I)I` with the five methods of `rd.M` (6 of 6).
- `run.sh --power` (`085bfdec^`'s `Diff`) runs checks 1, 2 and 5: all pass.

### What I tried that did not break it

- **The split is complete.**
  - `ValueType` is sealed: `Prim`, `Array` and `Obj`. An `Array` whose leaf is an `Obj` is refused by its constructor ("the IR has no array
    of objects"), so no object hides inside an array type.
  - `MethodId.parse` adds the receiver for an instance shape. A constructor gets none: the worker runs it by `Constructor.newInstance` on the
    decoded arguments (`WorkerMain`, line 178), so no generated receiver exists. Its object return is an output.
  - The JVM side and the generator take the receiver from the same `id.params()` that the split reads.
- **The recipe path is pure.** For a method with no object type, `DiffInputs.lines` (scalar rows, or `arrayLines` with an empty object map),
  `ArrayInputs`, `InputGenerator`, `Rng.forStream`, `ScalarType` and `ValueCodec.encodeInput` read only their arguments.
  - I searched them for `Locale`, `String.format`/`formatted`, default-locale case changes, `System.getProperty`/`getenv`, clocks, unseeded
    or thread-local randoms, identity hashes and `HashMap`/`HashSet` iteration. Only `LinkedHashSet`/`LinkedHashMap` and one
    `toLowerCase(Locale.ROOT)` in an error message turned up.
  - The arguments are in the key: the method id, `run.wire()`, the pins, the ranges, the lengths, the nullable set, the profile and the seed.
- **The object key is a superset of the key before M5-diffmemo** (`diff-result/3` at `07eef605`). Every field of the old key is there,
  `inputs` among them. Round 2 adds `startup-ms`, `pins`, `ranges`, `lengths` and `nullable`, so an object method misses at least whenever it
  missed before.
- **Errors.** A generation error returns `ERROR` before the lookup, so a stored result cannot mask it; the builder's
  `changedObjectCandidatesMissAndFailedGenerationCannotHit` covers this. A recipe that throws leaves the key `null`: no lookup and no store.
  Generation then reads the same `unit.ranges` and fails as an error.
- **The text.** `docs/testing.md` 2.2 and the `Diff` comment describe the code as written. The round 1 note is marked historical.
- **Nothing else.** The branch touches no trusted path, golden or `docs/promise/**`, and adds no `assumes` word.

## Notes (not counted)

- **N4 — a hit changes the worker history that a later method's hook sees** (pre-existing; not this change).
  - *The mechanism.* A hit skips the JVM side's run of a method's body. That run can initialize classes (an `invokestatic`, a `new`), and
    `clinit_ok` allows any initializer that completes normally and writes nothing reachable from an argument. A later method of the unit
    builds its candidates in the same worker and loader (`JvmRunner`: one worker per classpath hash; generation "in the same loader as the
    calls").
  - *Shown in scratch* (`build/rvdm3/n4`, not filed). `rd.N#c(I)I` returns `G2.id(x)`; `G2.V = G1.K + 1` and `G1.K = G2.V + 1`, as in
    check 1 (a). `R.gen` sets `x = seed·G1.K`, and `rd.N#d(Lrd/R;)I` returns `r.x`. `achates extract --closure` and `achates check` accept
    all three methods (`c` assumes `clinit_ok`). Under the `oddbug` model:
    - `c` alone, stored;
    - then `c+d` twice on the same store: `c` hits, so `G1` initializes first, `K = 2`, and `d` is a computed PASS, then a **cached PASS**;
    - `c+d` on an empty store: `c`'s body initializes `G2` first, so `K = 1`, and `d` **FAILs, 30 mismatches**.
  - *Pre-existing.* `085bfdec^`'s `Diff` prints the same seven lines. In the CLI there is a second road with the same effect: the jvm-run memo,
    keyed on the lines, skips `c`'s JVM run even when the diff misses.
  - *Why it is not filed.* Each stored result is honest about the lines it compared, so round 2's key holds. What fails is that a run's
    results do not depend on the store: the round 1 property read as "a fresh run of the whole unit". This is the 6.3 deviation of round 1
    (a loader reused across methods whose results are not those of a fresh loader), seen through the memo. Filed, it would turn the gate red
    on `main` as well.
  - *For the architect.* A fresh loader per method's generation and calls would close the class-initialization part, not JVM-wide state.
    The alternative is to state the reading of 9.1/6.3 as a rule the harness enforces.
- **N1 to N3 of round 1 stand** (a symlinked classpath directory hashes as empty; `jdkIdentity` names version strings; environment-dependent JVM
  outcomes are outside both keys).
- **Cost** (the builder's measurements, not repeated): object hits still start a worker for generation. The warm smoke run takes 30.8 s,
  against 162.1 s for the line-keyed handoff, under different loads.

## Records

- **Set:** `tests/fixtures/review/M5-diffmemo/` (`reads`: `cli`), five checks. Alone on `85759e38`: all pass, 14.3 CPU s and 13.9 s of wall
  with the host's 1-minute load at 4.1 (round 1: 11 CPU s); 19 driver JVMs, one at a time; 60 s call timeouts, so not a timed set.
- **Gate:** not run by the reviewer. The builder's gate stopped only over budget (603.7/600 s; `docs/runs/M5.md`). The merge gate
  (`ops/merge`) must be green. Foreground `make t0` before this commit: see the commit message.

# Review: M5-diffmemo — the differential's memo key, made before the inputs (round 1)

**Branch** `M5-diffmemo` at `085bfdec` (base `07eef605`; one commit). Under review: `git diff main...M5-diffmemo -- frontend/diff`, the
change to `Diff.runMethod` and its test. The note `docs/notes/m5-diffmemo.md` and `docs/testing.md` 2.2 state the dependency claims I attack.
The task is untrusted, but its key decides when a comparison of the differential is skipped. So decision "M4-S3", item 6 (a key is a
guard, attacked with crafted inputs) asks for a reviewer step. Spec: PLAN §10.3 item 1 and D8 ("cached under a content hash of everything it
depends on"); `docs/testing.md` 2.2, "Memoized (D8)"; `docs/fixture-format.md` 9.1 (object inputs, the `gen(int)` hook) and 6.3 (isolation).

The request (the operator's prompt, 2026-10-09; there was no request file):

> Review M5-diffmemo (085bfdec; a one-off builder task, untrusted, but its key decides when a comparison of the differential is skipped, so
> decision 'M4-S3' rule 1 asks for a reviewer step on it). The change: achates diff now looks a memoized comparison up before generating the
> method's inputs, keyed on what the builder calls complete dependency keys. Your question: find a change to anything the comparison's result
> depends on (the method's bytecode or its callees', the generated inputs' seed, the input builder or codec, the JVM, the model's Lean package or
> AchatesExec, the profile, the harness) that still hits the old result. [...]

## The property

A memoized result is returned only when a fresh comparison of the same method, run now, would compare the same inputs. Before the change the
key hashed the input lines, after they were generated, so this held for the inputs whatever they depended on. The new key names the inputs'
recipe instead, so the inputs must be a function of what the key names. For an object parameter (or receiver) that means the candidates which
the worker JVM builds with the class's `gen(int)` hook or its default builder.

## Verdict: rejected (round 1), on two findings

Both are filed as checks in `tests/fixtures/review/M5-diffmemo/` (`run.sh`; README.md has the table). Both fail on `085bfdec`. Both pass with
`085bfdec^`'s `Diff.java` ahead of the install (`run.sh --power`), so they fail only because of the change. The driver `tools/Memo.java` runs
`Diff` as `achates diff` does, with `Sides.Real` from the install's jars: the product's worker JVMs and object input builder. An in-process
model stands in for the Lean package. Its `oddbug` form answers `x + 1` for an odd `x`: a model defect that only some inputs show. A stale hit
then shows as a PASS where a fresh run of the same state fails. The pipeline accepts every probe method: `achates extract --closure` and
`achates check` on `java/rd` give 5 accepted, 0 rejected. The hooks are not lifted, so fixtures of this shape reach the differential.

### F1 — the object inputs depend on the worker's history, which the key does not name (check 1)

`Sides.Real` keeps one runner per thread for a whole unit, and the runner keeps one worker JVM and one class loader per classpath. So every
method of a fixture builds its candidates in the JVM that the earlier methods' generation (and calls) left behind. The note lists what the
candidates depend on: the count, the seeds, the classpath, the shape, the JVM identity and the worker code. It leaves out what the worker
already holds.

- **(a) Class initialization order.** `rd.H1.K = H2.V + 1` and `rd.H2.V = H1.K + 1`, both `static final`. `P.gen(s)` sets `x = s·K` and
  `Q.gen(s)` sets `x = s·V`. Initializing `H1` first gives `K = 2`; initializing `H2` first gives `K = 1` (JLS 12.4.2). Each hook is
  deterministic in its seed in any one worker and passes the harness's rebuild check (`ObjectValues.to`, "object hook is not deterministic").
  - Run 1, `b` alone: `x = 2s`, PASS, stored.
  - Run 2, `a+b` on the same store: `a`'s generation initializes `H2` first, so `b`'s inputs would be `x = s`. `b` is a **cached PASS**.
  - A fresh run of `a+b`: **FAIL, 30 mismatches**, input lines `186e7f2b8893` against run 1's `36e36710eb4c`. The old key misses here and
    computes the FAIL.
- **(b) JVM-wide state, which no class loader holds.** `U.gen` calls `TimeZone.setDefault(Asia/Tokyo)` and returns `x = 2s`. `T.gen` sets
  `x = 2s + (the default zone's offset in hours)`.
  - `t` alone: PASS, stored.
  - `u+t` on the same store: `t` is a **cached PASS**.
  - A fresh run of `u+t`: **FAIL, 60 mismatches**.

*Reachable without a crafted run.* `achates diff --method <b>` followed by `--method all` does it. So does any run in which `a` hits and `b`
misses: the result stored for `b` then depends on what the store held for `a`. *Pre-existing part:* the shared loader already deviates
from 6.3. For a fixture with no non-final static field, 6.3 allows a reused loader only when the results equal a fresh loader's, and (a)
has only final statics. The line key made the memo agree with whatever inputs were generated; the recipe key returns results computed over
other inputs.

### F2 — the object inputs depend on the worker's environment, which the key does not name (check 2)

`Worker` starts the JVM with `new ProcessBuilder(command)`, which inherits the caller's whole environment: `TZ`, `LANG`/`LC_*`,
`JAVA_TOOL_OPTIONS`, `_JAVA_OPTIONS` (applied after the command line, so it overrides the fixed flags), `JDK_JAVA_OPTIONS`. The key's JDK part,
`Fingerprints.jdkIdentity`, is `Runtime.version()`, `java.vm.name` and `java.vm.version` only. `T.gen` reads the default time zone:

- `TZ=UTC`: PASS, stored.
- `TZ=Asia/Tokyo` on the same store: **cached PASS**. A fresh run in that environment: **FAIL, 60 mismatches**.
- `_JAVA_OPTIONS=-Duser.timezone=Asia/Tokyo` (with `TZ=UTC`) on the same store: **cached PASS**. A fresh run: **FAIL**.

*Reachable:* every agent container's store is `/cache/achates` (`ACHATES_CACHE`), shared by all worktrees, and the person's host may differ in
locale or time zone.

### What 9.1 says, and what the key needs

9.1: the hook "must be deterministic in `seed` and return a fresh, non-null object each time, sharing no mutable state with any earlier
result". The harness checks that within one worker, and every hook above passes. The new key needs more: hook output must be a function of
the seed, the classpath's bytes and the JDK identity. F1 and F2 are two kinds of state the worker carries beyond those: its history and its
environment. If the architect reads 9.1 as forbidding such hooks, that is a tightening of 9.1. A guard must then say no to them (decision
"M4-S3", item 6). The text alone does not do it. The checks accept a fresh run's `ERROR`, because an error is never stored.

### Repair directions (the builder's choice; with decision "M4-S3", item 6 in mind)

- **Complete by construction.** Keep the recipe key where the inputs are made in this JVM by pure code: methods with no object parameter or
  receiver. `DiffInputs.lines` with an empty object map is a function of its arguments and of the hashed modules. Key a method with an object
  parameter or receiver on its generated lines (or candidates), as before. The cost is the worker for those methods on every run; the builder
  measures how much of M5-t0warm's 162 s that is.
- **Narrowing, not closing.**
  - A fresh class loader per method fixes 1(a) but not 1(b).
  - A fresh worker JVM per method fixes both, at one JVM start per object method on a miss.
  - A cleared environment with fixed `-D` options fixes check 2 as filed. But the JVM still reads the host: `/etc/localtime` when `TZ` is
    unset, the working directory, `user.home`, `os.version`, the processor count.

  Each of these lists cases, and lesson 1 of decision "M4-S3" says such lists ended only when the design stopped listing. If one is chosen,
  the architect should state the remaining reading of 9.1 as a rule the harness enforces.

## Notes (not counted)

- **N1 — a symlinked classpath directory is hashed as empty** (pre-existing, `JvmRunner.classpathHash`). `Files.walk` without `FOLLOW_LINKS`
  does not descend into an entry that is a symlink to a directory, nor into a symlinked subdirectory. Shown in scratch: a changed hook behind
  a symlinked entry hits, where a real directory misses. Before the change the line key still caught hook changes there, though never the
  method's own bytecode. The CLI's units are directories that `fixtures build` and `gen` create, so no CLI path produces such an entry: not
  filed. `Hashes.code` has the same walk, for code sources that are directories (development runs only).
- **N2 — `jdkIdentity` names version strings, not the JDK's files.** With the line key, a JDK that changed the generated candidates under the
  same identity was caught; now only the identity stands for it. One example: a time-zone database update by TZUpdater keeps the version.
  This is the same class as F2. I did not construct a second JDK with the same identity.
- **N3 — environment-dependent JVM outcomes** are outside both the jvm-run key (unchanged, keyed on the lines) and the diff key, before and
  after the change. An example: `_JAVA_OPTIONS` overriding `-Xss`. Pre-existing, not this change.

## What I tried that did not break it

- **The recipe's encoding.** It is injective:
  - ranges and lengths go by position, with a size and `none`;
  - nullability is a sorted, length-prefixed set;
  - pins keep their order through `Hashes.lines`, and canonical lines hold no newline;
  - `CacheKey` sorts and length-prefixes names and values.

  Entries beyond the parameters only cause extra misses. `id.params()` comes from the method id and `RunShape.wire()`, which is lossless (the
  worker reads it back). `Profile.canonical()` has every field.
- **Code.** Every class on the generation and comparison path is in one of the five modules the tool hash covers:
  - `diff`: `DiffInputs`, `ArrayInputs`;
  - `verify`: `InputGenerator`, `Rng`, `ScalarType`;
  - `value`: `ValueCodec` and the value types;
  - `jvmrun`: `Worker`, `WorkerMain`, `ObjectInputs`, `ObjectValues`, `HeapMonitor`, `RunShape`;
  - `conformance`: `Verdict`, `BatchProcess`.

  The worker's own class path is three of them. Check 4 adds an entry to each module's jar and gets a miss each time, then a hit again with
  the unchanged jars. Its power, by hand: a planted `Diff` without `Verdict.class` in the tool hash lets the `conformance` change hit.
- **The classpath.** A changed hook at the same classpath misses (check 3). Its power: a planted `Diff` with a constant classpath hash lets
  it hit. The classpath hash covers every regular file of a directory, resources included.
- **The JVM and its flags.** The worker runs the CLI's own `java.home` with flags fixed in `jvmrun` (hashed).
- **Methods with scalar or array parameters only.** Their inputs are made in-process from the recipe alone, so the key is complete for them.
- **`--stop-at-first-mismatch`.** A result it stores is a complete run, identical to one without the option. A FAIL that stopped early is not
  stored.
- **The model side** is unchanged: the unit's Lean hash with its manifest and build settings, `RuntimeKey`, the Lean identity.
- **The builder's own tests** cover the profile, seed, runtime, Lean, JDK, both timeouts, package, bounds, nullability and pins: read, not
  repeated.

## Records

- **Set:** `tests/fixtures/review/M5-diffmemo/` (`reads`: `cli`). About 11 CPU s and 8 s of wall alone; 16 driver JVMs, one at a time. Calls
  get 60 s timeouts, so it is not a timed set. On `085bfdec`: 4 checks FAIL (1a, 1b and 2 twice), the guards (3, 4) pass. `--power`: all pass.
- **Gate:** not run (the request asks for `make t0`; foreground `make t0` ok, 7.8/60 s, before the commit). The set fails on the branch, so the merge gate (`ops/merge`) is red until F1 and F2
  are repaired.
- **Round 2** runs the set unchanged.
