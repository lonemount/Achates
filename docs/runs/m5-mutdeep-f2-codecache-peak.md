# M5-mutdeep-f2: cold code-cache peak of K4 line 4, on three trees (triage, 2026-10-15/16)

Triage on branch `M5-mutdeep-f2` (head `3b1ab89a`). Asked by the builder's stop on Ч3's red
(`docs/notes/m5-mutdeep-f2-ch-acceptance-stop.md`, decision "C1-codecache", second occurrence). Product code, `mutation/`,
fixtures, flags, budgets and plan text are unchanged. No gate. Raw probe outputs: `docs/runs/m5-mutdeep-f2-codecache-peak/`.

## 1. The peak

### The command measured

Taken from the rerun's native record (`docs/notes/m5-mutdeep-f2-domain-data/K-d-m5-f2-ch-K-rerun.2kavm7Vm/`):
`commands.tsv` record 275 (cwd `K/T-B`, exit 1, W21.191 C29.165960) is K4 line 4, and `K4/line-4/{stdout,stderr,fill}` are its streams.

```
<tree>/frontend/cli/build/install/achates/bin/achates diff --method all --profile smoke \
  tests/fixtures/review/M3-T1c/Refusals.asm tests/fixtures/java/tricky/AlgoGcdIter.java tests/fixtures/kotlin/spec/CallPrivate.kt \
  tests/fixtures/java/ownership/OwnConstantArrayWritten.java tests/fixtures/java/pitfall/PitAddOverflowInt.java \
  tests/fixtures/java/spec/NamesPackageCapture.asm tests/fixtures/java/spec/SwitchNegKeys.java tests/fixtures/java/tricky/RecursionArray.java \
  tests/fixtures/public/jpf-regression/ExSymExeTestClassFieldsFalse/ExSymExeTestClassFieldsFalse.java \
  tests/fixtures/review/M3-D2spike/D2Shapes.java tests/fixtures/review/M3-T1a/Intrinsics.kt tests/fixtures/review/M3-T4b/Checks.java
```

Environment (`KSteps.command`, `RunCatalog.environmentForOwner`; the record does not store it, the code that built it is the source):
`PATH` (pinned Lean toolchain `bin`, JDK `bin`, system), `JAVA_HOME=/opt/java/openjdk`, `ELAN_HOME HOME XDG_CACHE_HOME XDG_CONFIG_HOME TMPDIR`
under a new owner directory, `GIT_CEILING_DIRECTORIES`, `ACHATES_CACHE` = a new empty store, `ACHATES_NO_REBUILD=1`, `LANG=LC_ALL=LC_CTYPE=en_US.UTF-8`,
and `JAVA_OPTS=-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData` (the listing's flags).

### Method

`docs/notes/c1-codecache.md` section 4, from `60c7a263` (`git show 60c7a263:docs/notes/c1-codecache.md`):
- `sample.sh` reads `jcmd <pid> Compiler.codecache` every 1.5 s for the command's JVM and every JVM below it, and keeps `Compiler.codelist` at each JVM's highest `used`; `max_used` is the JVM's own high-water mark. The copy here differs only in the output directory (`$CC_OUT/<label>` for `build/cc/<label>`).
- `attrib.sh` sizes the live nmethods by owner (a lower bound of their space; the share is of the code at the peak, not of the cache).
- The note runs each form once; so did I: one run per tree. The note's cold-store condition: a new empty store per run, never the shared one.
- Each tree: `git archive <commit>` into a new directory beneath `/var/tmp/ctriage-codecache.hocXMC1z`, `./gradlew :frontend:cli:installDist --no-daemon` there (`GRADLE_USER_HOME=/cache/gradle` as in the session; Gradle's build cache gave 22 of 93 tasks), `lake build` in its `lean/`, and the preparation K(d) does (`achates fixtures build --out build/fixtures --no-cache`, into its own prep store), then the command into `store2-<tree>`, a new empty store.
- Not done as K(d) did: the command ran directly under `env -i` (the environment above), without the `NativeDomain` read/write guard, so `jcmd` could attach. Nothing in the guard changes the JVM's flags. Not identical to K(d)'s run: K(d)'s `S-B` held what K4 lines 0 to 3 had written; mine is empty (more compiles, so the harder case).
- Host: 4 cores, 12 GiB, 1-minute load 5.5 (a), 6.8 (b), 7.7 (c) at the start of each run. Commands: `run.sh` (this directory), run as `run.sh a`, `run.sh b`, `run.sh c`.

### Numbers

Tool JVM = the CLI's JVM (`achates.cli.Main`), flags as listed (C1 alone, 49,152 KiB cache).

| tree | commit | tool JVM `max_used` | % of 49,152 KiB | filled (`full_count`) | kotlinc's share of live code at the peak | wall | exit | last line of the report |
|---|---|---:|---:|---|---:|---:|---:|---|
| (a) this branch | `f4e17d71` | **44,272 KiB** | **90.1 %** | no (0) | 89.1 % (24,420 of 27,414 KiB sized) | 164.0 s | 0 | `0 JVM timeout(s), 0 model timeout(s), 0 crash(es); 0 model row(s) not run; 0 failure(s) stopped batches` |
| (b) main | `60c7a263` | **44,245 KiB** | **90.0 %** | no (0) | 89.0 % (24,475 KiB) | 206.8 s | 0 | the same |
| (c) C1-codecache-f1 | `20eb0c66` | **24,215 KiB** | **49.3 %** | no (0) | none in this JVM (JDK 32.6 %, javac 23.2 %, the tool 22.9 %) | 161.0 s | 0 | the same |

- All three print `4353 method(s) in 31 unit(s): 4353 pass, 0 fail, 0 not modeled, 0 error(s); 197544 row(s), 0 mismatch(es); 0 memoized` (the line above the last), the same counts as A's K1 line 4 and K4 line 4's stopped report.
- (c) also starts its kotlinc server JVM (C1 alone, 131,072 KiB cache): `max_used` **45,295 KiB, 34.6 %**, `full_count` 0, kotlinc 89.5 % of its live code (25,419 KiB sized).
- The 90 `jvmrun` workers peaked at 4,939 KiB at most (10.0 %) on every tree.
- Timing of the peak in (a) and (b): the tool JVM climbs to its plateau in about 32 s (36,035 KiB at 17.5 s in (a); 44,142 KiB at 32.0 s), then the JVM frees cold code (38,820 then 18,663 KiB in (a) at 33.8 and 35.4 s) and settles near 20,000 KiB. Headroom at the peak: (a) 4,880 KiB, (b) 4,907 KiB. K(d)'s B-side run filled at 18.4 s into the command (49,150 of 49,152 KiB, `fill`), which is the same climb 14 s sooner on a quicker run; neither run of mine crossed the cap, which fits the note's reading of this band ("a fill on one run, a pass on the next").
- Reading of the numbers: this branch's command and main's read the same 90 %; `f4e17d71` adds nothing to the peak. K4 line 4's fill was the class's timing, not the branch. C1-codecache-f1 (c) takes the tool JVM down to 49 % and moves kotlinc to a server at 35 % of a larger cache. One run per tree: a single reading each, as the note takes.

Retained: `a|b|c/{commit,result-top.txt,samples-big-jvms.tsv,report-tail.txt,attrib-*.txt}`, `c/cross-diff-on-main-store.out`.

## 2. Order question: does f1's diff move a result key that step 3 reads from step 2's store?

(The person's question; this is the reading, not the order.) Read-only: the key sources of `60c7a263`, and runs in my own scratch stores. Nothing was written to `/cache/achates` or step 2's store.

**Sources.** `git diff 60c7a263 20eb0c66` changes, outside docs/tests/plan: `frontend/cli/.../Main.java` (an exception handler), `frontend/fixture/.../Compilers.java`, `KotlinCompileServer.java`, `KotlinServer.java` (+ test), `ops/lib.sh`, `ops/stop`, `scripts/gate-costs.tsv`. The code hashes in the keys:
- `Diff.toolHash`: the jars of `Diff`, `Verdict`, `ValueCodec`, `JvmRunner`, `HeapMonitor`, `InputGenerator` (diff, conformance, value, jvmrun, verify); the key also holds `HeapMonitor.codeHash()`, the class path hash, Lean ids, the JDK.
- `Harness.harnessCode`: `Harness`, `ValueCodec`, ASM `ClassWriter`. `EvidenceJudge.tool`: `MonitorRun`, ASM, `HeapMonitor`.
- `ExtractionMemo`: the anchors (ir, lift, structure, own, emit, ASM, Jackson) and six cli classes (`GoldenIr`, `Lifting`, `PackagePlan`, `DocumentDerivation`, `ExtractionMemo`, `NodeFailures`), not `Main`.
- Compile keys: compiler version, flags, class path names, stdlib hash, file name and source; f1's note and the diff leave all of them as they were.
- None of these hashes the `fixture` jar or `Main`.
- Two keys differ in kind:
  - the mutation verdict memo: `codeKey` hashes every file of the checkout (`git ls-files -co`) and the installed jars' contents, so any commit moves it, f1's or not;
  - the generator's memo: `GenRun.codeHash` reads the generator jar's raw bytes (entry times included), so a rebuild of the same sources moves it.

**Measured** (my own stores; main's tree `60c7a263` filled `store2-b` with this command; then f1's head `20eb0c66` ran on a copy):
- `diff` (the command above): **4,353 of 4,353 methods memoized**, 5.5 s wall, 197,544 rows, 0 mismatches; the copy gained **one** file, a `gen-manifest.json` entry (1.1 MB). The generator jar of each build has different bytes and equal contents (`diff -r` of the unzipped jars is empty; the three builds have three SHA-256s), so this one is the rebuild effect above, not f1.
- `conformance --ops all --profile quick`, main then f1 in one store: 125 operations, the second run `(memoized)` for the ones shown, store file count 9,343 before and after.
- `evidence <the 12 files>`, main then f1: 181 methods judged, 132 differential results read, 20 equal to the expected, store file count 9,617 before and after.

**Answer.** No. f1's diff moves no diff, conformance, evidence, extraction or compile result key. It moves the mutation verdict memo (with the CLI's installed jars), as every commit does, and step 3's tree is a later `main` anyway. The generator's one entry moves with any rebuild; it is cheap. I read keys for the commands I ran and the sources; I did not run `mutate` (no plant, no deep). If the person wants the mutation memo itself measured, it would take step 3's `mutate --check-planting --one-per-path --tier quick` on a worktree of main with and without f1 against a copy of step 2's store: a gate-sized run on the quiet cores, which I did not start.

## 3. K4 line 13 of the first full K(d): which side the record points to

From records only (`K-d-m5-f2-ch-K-full.hKMJF0yK/K4/line-13`, `K1/line-13`, `commands.tsv`, `K-times.tsv`, `ch-acceptance/K-*`).

The record fits host pressure, not code. Deep conformance on `f4e17d71` ran the same 125 operations as K1's A side (`K1/line-13`, same inputs) with the same CPU, 770.5 s against 765.2 s, but 291.8 s wall against 219.1 s, so the extra 73 s was waiting; the cgroup's `cpu.stat` over the window (13:01:42 to 15:02:30 PDT, before the 24 GiB raise at 15:32) shows 1,885 throttled periods of 65,822 and 0.92 s throttled in two hours, so the CPU quota did not cause it, and the load went from 0.38 to 6.24 on four cores at a mean use of 1.2 cores, a run queue made of tasks blocked on IO, which agrees with the operator's counters (memory.events `max` 57,833 at 12 GiB, IO pressure "full" 25 to 74 %, 222 GB written). The timeouts are 13 JVM rows (and one model row) in eight operations, each on a trivial instruction (`i2l` of -26396, `i2b` of 39279, `getfieldB` row 1, scattered inputs, no common value), each JVM operation's time rose by what its timeouts cost (about 16 to 37 s each; for example `castore` 1,078 to 23,438 ms with one timeout), and the other 117 operations sum to 619 s of JVM time on A and 611 s on B, so nothing else slowed; the stall hit a window of workers, not the code, whose rows A passed and which, in the rerun, completed K1 and K2 with zero timeouts. The builder retained cpu.stat and load but no `memory.events` or `io.pressure`, so the memory and IO side rests on the operator's observation; the records alone show only that waiting, not compute, added the time. The K0 phase of the first run (4,617 s) against the rerun's (3,888 s) with equal CPU (2,520 s against 2,478 s), and K2 (357 s against 292 s, CPU 816 against 800), say the same of the first window. Class: environmental, a host stall with the container at its memory limit; not a defect in the compared code; it is inconclusive (not a pass) for B's deep conformance, which the rerun never reached (K4 line 4 stopped it first), so no cold B deep-conformance reading exists on `f4e17d71` without timeouts. Nothing in the record points at the lifter, the runner or Ч.

## Scratch

`/var/tmp/ctriage-codecache.hocXMC1z` (three trees, installs, stores, samples) removed at the end of the session. `/tmp`, `/dev/shm` and `/dev/mqueue` untouched.
