# M4-S2: the evidence of the checkpoint (architect, 2026-10-06)

What decision "M4-S2" rests on. Everything ran in the agent container on branch `M4-S2` (`main` at `9bc42320`, `Merge M4-T1e`), with the tools on `main`. Scratch output went to `/tmp` and `build/` (git-ignored); nothing of it is committed. M4-S2 started under decision "M4-T10c" item 6 (on branch `M4-T10`): after `ops/finish M4-T1e`, with the part of the gate's reducer rule that reads M4-T10 left for a continuation.

## 1. The coverage table against the fixtures

**Builds.**
- `bin/achates fixtures build --with-waiting --out build/fixtures-ww`: 1,291 built (every waiting file and the review sets), 0 errors.
- `bin/achates fixtures build --out build/fixtures` (the gate's input): 992 built, 864 waiting parts, 0 errors.

**A scratch table first.** I copied `plan/coverage.toml` to `/tmp/cov.toml` and asked, beyond M4-plan's `[M4]`:
- under javac and ecj: `DUP2_X1`, `SWAP`, `DUP2`, `POP2`, `POP`, `DUP`; the 16 `rule:<name>@<verdict>` items of the eight rules that M4 adds with both verdicts; `rule:monitors@accept`, `@reject` and `rule:statics@accept`, `@reject`; the ten field operations as conformance stems;
- under kotlinc, as a sub-table: every opcode of `[M4]` and the six stack forms, `INVOKESTATIC`, the same rule items, the pitfall token and the reasons.

`bin/achates coverage --with-waiting --built build/fixtures-ww --milestone M4 --table /tmp/cov.toml`: 3,249 active judged parts counted (review sets do not count), 718 of 748 met. Missing:
- javac and ecj: `CHECKCAST`, `INSTANCEOF`, `SWAP`, `pitfall:defensive-copy`, and the two accepts I asked only as a probe (`rule:monitors@accept`, `rule:statics@accept`; `docs/ownership.md` section 6 says no M4 construct accepts them).
- kotlinc: `DUP_X1`, `DUP2_X1`, `SWAP`, `DUP2`, `INSTANCEOF`, `pitfall:defensive-copy`, `rule:records@accept`, `rule:records@reject`.
- the ten case files.

So every new rule item, both verdicts, is met by the test writer's waiting files under all three compilers, but `records` under kotlinc. `DUP2_X1` is met under javac and ecj.

**javac and ECJ, `SWAP` and `DUP2_X1`.** Two scratch files, compiled with the flags of `Compilers.flags` (`--release 21 -g -proc:none -encoding UTF-8`, and for ECJ the pinned jar of the installed CLI, `-nowarn -Xemacs`), read with `javap -c -p`. 48 methods in their class files:
- `ProbeStack.java`: a final class with `int`, `long`, `byte` and reference fields; `x.n = v`, `x.l = v`, `x.l++`, `++x.l`, `x.l += v`, `x.l <<= s`, `a.l = b.l = v` and `a[i].l = v` as values; `a[i] = v` and `a[i]++` on a `long[]`; `x.b += v`; a string field `+=`; a concatenation; `synchronized`; `instanceof`; `assert`; a throw with a message; constructor calls and an instance call.
- `ProbeSwap.java`: a string field and a string array element under `+=`, also as a value; `o.new Inner(3)`; a switch on an enum; `try`/`finally`; a concatenation of a `char`, a `String` and a `long`; `l = n = i`; `synchronized` around `n++`; a conditional of two references; `a + (b[i] += 2)` with a `long`.

Both compilers wrote the same stack forms: `dup2_x1` for each `long` field assigned or incremented as a value (eight methods, and `l = n = i`), `dup_x1` for the `int` and `byte` forms, `dup2` and `dup2_x2` for the array forms, `instanceof` for `instanceof`. **Neither wrote `swap`** in any of the 48. Concatenation is `invokedynamic` under both at release 21, so the `StringBuilder` code that once used `swap` is gone. `docs/fixture-format.md` section 7 already counts `swap` among the stack operations no compiler emits.

**The kotlinc probe.** One scratch file, `ProbeObj.kt`: 28 functions over six classes (`Box` with `var` fields of `Int`, `Long`, `IntArray`, `Byte`, `Boolean`; a value-like `Pt`; an interface `Shape` and its one implementation `Sq`; an exception class `MyExn`; an `object Counter`). It has `x.n++` and `x.l++` as values, in a member and at top level; `l += v`; a field of an array updated; `is`, `as`, `===`, `!==`, `== null`; `synchronized`; an interface call; constructors; throws with a message; and a static counter through the object. Compiled with the pinned `kotlin-compiler-embeddable` 2.4.20 and the flags of `Compilers.flags` (`-jvm-target 21 -no-stdlib -no-reflect -nowarn -module-name fixture`, the pinned `kotlin-stdlib` on the class path): 48 methods in its class files.
- kotlinc wrote `dup` 5 times, each after a `new`, and **no** `dup_x1`, `dup2_x1`, `dup2`, `dup_x2`, `dup2_x2` or `swap`. A member keeps `l++` through a local (`getfield`, `lstore`, `putfield`, `lload`). A top-level `x.n++` calls the accessors (`invokevirtual getN`, `setN`). An assignment is no expression in Kotlin.
- It wrote `instanceof` for `is`, `checkcast` for `as`, `if_acmpne` and `if_acmpeq` for `===` and `!==`, `monitorenter` and `monitorexit` for `synchronized`, `getstatic` for the object's instance, `invokeinterface`, `invokespecial`, `new`, `athrow`, and `ldc` of strings.

**The table as committed** (`plan/coverage.toml`: `[M4]` completed, `[M4.kotlin]` new):
- `bin/achates coverage --with-waiting --built build/fixtures-ww --milestone M4`: 709 of 725 met. The 16 missing are each the output of a task not yet merged:
  - `CHECKCAST` and `INSTANCEOF` under javac and ecj: M4-F5b (`UnsupCheckcast`, `UnsupInstanceof`, Java only);
  - `pitfall:defensive-copy` under javac and ecj: M4-F3, whose branch has three files that carry it (`PitObjDefensiveCopy.java` and `.kt`, `PitNullDefensiveCopy.java`);
  - the ten case files: M4-F7.
- `bin/achates coverage --built build/fixtures` (the gate's call): exit 0, 611 of 725 met, 114 of M4's own listed as pending.

## 2. The reducer's item 2

**The measure** (`docs/runs/M4.md`, "M4-genrun1"; a container of 4 cores, `cpu.max` 400000/100000, at low priority beside other sessions):
- wall: about 10 h in all (run 2 about 8 h to the session's cut, its end not logged; run 3, 2 h 05 min). M3-genrun took 6 h 07 min.
- run 3: 286 units in 7,496 s and 12,540.7 CPU s: **26.2 s of wall and 43.8 CPU s a unit** (1.67 cores used on average, at load 7.6 to 23.7). M3-genfast measured 42 CPU s a unit at full count before M4-T11d's settings, which M4-T11a measured at -22 % of a build on one chunk. Run 3's figure does not show that saving: CPU seconds grow under contention (section 4), and run 3 ran beside other sessions. It is a measure of the step as it ran, not of the settings.
- **At 1,200 units:** 52,560 CPU s, 14.6 CPU h. On four cores that the step has to itself, that is 3.65 h, the least the step can take; at run 3's rate, 8.7 h.

**The mark** is "over 2 hours at 4 cores" (decision "M4-decide", item 3). The step is over it whichever way it is read: 3.65 h with four free cores, 8.7 to 10 h as it ran.

**What item 2 can take.** Item 2 is one build per distinct definition or program across compilers: a module per program or per definition, built once by content (the emitter's layout, a trusted change). The ceiling is in `docs/notes/m3-s4-handoff.md` section 2, from M3's 1,200 `Funs.lean` files:
- 0 of 400 chunks are byte-identical between any two compilers, with or without comments;
- 54 % of the top-level blocks of javac's files appear verbatim in ecj's file of the same chunk, but they are the small ones: 25 % of the bytes;
- at about 45 CPU s per MB, the shared part is about a quarter of the ecj build, and ecj's files are 31 % of the bytes: **under 8 % of the step's builds**, before the finer layout's own cost (an import of `AchatesExec` and a C file per module);
- `Bridge` and `Main`, 14 % of a build, are per package and out of its reach (`docs/notes/lean-size-probe.md`).

**What the other measured levers can take.**
- D2's `partial_fixpoint` machinery: 21 % of the Lean step of `Funs` (pre-definitions and the kernel's check of 311 fixpoints in 533 definitions), which is about 18 of the 37 CPU s of a build: **about 10 % of a build**. A change there is a change of D2's form (decision "D2 sealed"), trusted, with the proofs of `AchatesProof`.
- A generic bridge entry in place of one instance per method: at most the 14 % of `Bridge` and `Main`, and a change of the runtime's bridge (trusted).

All three together are at most about 32 % of a build, which is about 27 % of a unit, since a build is about 37 of the 44 CPU s of a unit. That leaves about 32 CPU s a unit and 2.7 h at four free cores. **No combination of the levers measured so far brings the step under the mark.** Only what changes the binary that is tested would: the C optimization level of the differential's packages (`-O0` cut `clang` on `Funs.c` from 12.9 s to 1.8 s in M3-genfast). M3-genfast left that to the person, since the model the differential runs would no longer be the binary the gate builds, and a slower model times out where D13's 2 s is tight. The count, the chunk, the profile and the comparisons are not levers (`plan/M4-tasks.md`, M4-genrun1).

**What the step costs while it is long.** It is no gate step: no time budget names it (decision "M3-S4", item 4). It runs at low priority and resumes from its memoized units (M4-T11c), so a stop costs only the units that were running. In M4 it runs once more, as M4-genrun2, and M4 closes on it. The cost of "long" is the wall time to M4's close.

## 3. The merge gates since M4-plan

`ops/merge` takes its lock, merges `main` into the branch (a merge commit with no `Role:` trailer when the branch lacks `main`), runs `ops/gate` with the 600 s budget, runs the role and promise checks and merges. So the time from that merge commit to `Merge <task>` is the gate's wall time plus a few seconds, when one run was enough. When the branch already held `main`, there is no such commit, and the time from the branch's last commit is only an upper bound. A green gate cannot take more than 600 s, so a time over about 610 s from an `ops/merge` commit means more than one run (a red gate, triage, and `ops/merge` again).

Read with `git log --first-parent main` (UTC; "ops/merge" means the second parent is a merge of `main` with no trailer):

| Merge into `main` | Time to the merge | How read |
|---|---|---|
| M4-plan, 10-05 16:22 | 286 s | the agent's merge commit (it has a trailer): not the gate's |
| M4-S1, 16:41 | ≤ 333 s | branch's last commit |
| M4-T14, 16:57 | 735 s | ops/merge: more than one run |
| M4-T12, 17:09 | ≤ 191 s | branch's last commit |
| M4-T13, 17:32 | ≤ 228 s | branch's last commit |
| M4-R1, 19:03 | ≤ 2,973 s | branch's last commit |
| M4-T11a, 19:10 | 418 s | ops/merge |
| M4-T7, 19:55 | ≤ 1,062 s | branch's last commit |
| M4-decide, 20:01 | 345 s | ops/merge |
| M4-leaf, 20:57 | 916 s | ops/merge: more than one run |
| M4-T11d, 22:52 | ≤ 2,327 s | branch's last commit |
| M4-demo, 22:57 | 234 s | ops/merge |
| M4-T11c, 23:17 | ≤ 164 s | branch's last commit |
| M4-T16a, 23:29 | 377 s | ops/merge |
| M4-demo2, 23:58 | ≤ 1,291 s | branch's last commit |
| M4-F8, 10-06 00:02 | 208 s | ops/merge |
| M4-T8a, 00:36 | 303 s | ops/merge |
| M4-demo3, 00:40 | 249 s | ops/merge |
| M4-T8b, 01:38 | ≤ 990 s | branch's last commit |
| M4-demo4, 01:43 | 329 s | ops/merge |
| M4-T1a, 02:44 | 1,461 s | ops/merge: more than one run |
| M4-T3a, 03:04 | 321 s | ops/merge |
| M4-T16b, 08:20 | ≤ 3,356 s | branch's last commit |
| M4-t0cost, 08:48 | 379 s | ops/merge |
| M4-T8c, 09:39 | 179 s | ops/merge |
| M4-genrun1, 09:48 | 93 s | ops/merge |
| M4-F5a, 10:12 | 129 s | ops/merge |
| M4-T1d, 11:42 | ≤ 1,546 s | branch's last commit (the reviewer had merged `main`) |
| M4-F1a, 12:41 | ≤ 1,743 s | branch's last commit |
| M4-T16c, 14:13 | 165 s | ops/merge |
| M4-F1b, 14:21 | 165 s | ops/merge |
| **M4-T1e, 14:53** | **486 s** | ops/merge |

- **One single run over 450 s: M4-T1e's, about 480 s.** It is the first merge after a runtime change since M4-plan (ten field operations in `AchatesExec`), and under M3-T13d's keys, which `main` still has, a runtime change runs every differential, conformance and package-build result again (decision "M4-T10c", item 6). That is the case M4-T10 narrows for the differential and the package builds.
- **Its load is not readable here.** `ops/gate` writes `host load before: …` and `host load after: …` into `$HOME/.achates-logs/<task>/<stamp>-gate.log` on the host (decision "M4-decide", item 5). The container has no such directory. The shared memo store keeps each step's last time (`$ACHATES_CACHE/gate/cost/`), keyed by a hash of the step's name and overwritten by every gate, branch gates included, so it no longer holds M4-T1e's merge gate whole.
- The three times over 600 s from an `ops/merge` commit (M4-T14, M4-leaf, M4-T1a) and the upper bounds say nothing about the rule.

## 4. The review sets' CPU since M4-T12

M4-T12 (merged 10-05 17:09 UTC) prints the change of the container's `nr_throttled` and `throttled_usec` in each review set's row. Every `OVER CAP` on record since, on any branch (`git log -G "OVER CAP"` over `docs`, `STATUS.md` and the review sets of `main`, `M4-T10`, `M4-T15a`, `M4-T1c`, `M4-T2b`, `M4-T4a`, `M4-T8d` and `M4-F3`):

| Gate | Set | CPU s (cap 60) | factor | throttled while it ran |
|---|---|---|---|---|
| M4-T2b, gate run 1 (`9d0ce160`) | `M1-T6` | 62.6 (137.1 s of wall) | (not in the record) | (not in the record) |
| M4-T2b, gate run 2 (`e4f843ec`) | `M1-T6` | 60.3 (120.9 s) | 1.00 | 1,205 periods, 171,422 ms |
| M4-T15a round 2 (`9e467585`) | `M1-T6` | 64.7 | 1.00 | 1,310 periods, 188,426 ms |

The same set elsewhere: 34.7 CPU s in M4-T11d's gate (539 periods, 43,314 ms) and 36.8 CPU s in M4-T2b's `AFFECTED=1 make deep`.

**Alone,** as decision "M3-S4" item 5 says to read it first: `bash tests/fixtures/review/M1-T6/run.sh .`, once, in the foreground, at load 7.4 (1 min average):
- all ok, exit 0;
- 27.7 s of wall, 30.0 s user and 8.3 s system (38.3 CPU s, the set's processes and their children);
- the container's `usage_usec` rose by 39.7 s, `nr_throttled` by 26 and `throttled_usec` by 0.55 s.

So the set needs about 38 CPU s, and the three readings over the cap came while the container was throttled for most of the set's run. By item 5, step 3, the readings are the host's. No finding against the set, and no change of the set, the cap or the budget. The red runs stay red: each of those tasks' merge gates runs every step and must be green. The probe's factor read 1.00 in each, so it does not see this contention; the throttle columns do.

## 5. Findings addressed to the architect

- **M4-T1e: the catalog's conformance rows `obj-init` and `exn-classes` have no operation.** The IR drops an exception's constructor and message, and `Object.<init>` is no node (`docs/ir-spec.md` L33, L35), so the runtime has nothing to run on both sides. The chains are checked in `AchatesProof/Runtime.lean` against `Class.getSuperclass()`, and a new object's default values by `AchatesProof/Field.lean` and the differential (decision "M4-T1e", item 5). The ten field operations are the stems.
- **M4-F1a: the `monitor` evidence of an `ALIAS_ARGS` reject cannot pass.** `docs/fixture-format.md` 6.1 shows `ALIAS_ARGS` by check (1) or (4), and 6.2 turns (4) off for a rejected method. Check (1) is the forest of the judged method's arguments and result *after it returns*, and the sharing that `ALIAS_ARGS` rejects is inside the method, at a call. For example, `x.mul(x)` passes one object twice to a callee that writes it. When the call returns, the caller's arguments are still a forest. So no witness can make the evidence pass, and at the activation the 12 `ALIAS_ARGS` parts of M4-F1a's six files would be dropped under PLAN §11.8 (M4-T2a, "A fixture whose evidence cannot be had").
  - *What the sharing is.* The callee's precondition is that its arguments are pairwise disjoint (`same-behavior.md` 3.1, item 4). A call whose arguments overlap breaks it, and `call-sites` rejects such a call when the callee writes a place that it reaches through another argument (`docs/ownership.md` section 5.1, rule 3).
  - *What a run can show.* At the call's entry, an object reachable from two of its arguments. At the call's return, that object written. That is the rejected pattern happening, observed at the call. It is the structural kind of evidence that checks (1) to (3) already give the other two sharing codes, and the write ties it to the rule.
  - *Why not for an accepted method.* An accepted method may pass overlapping arguments to a callee that writes none of them (`x.dot(x)`; `fill(this, this.w)` where the callee writes `this.n` and reads `a[*]`). So the new check is the evidence's alone, and the differential's monitor of an accepted method does not run it.
  - *Why not another evidence kind.* `shared-vs-copied` needs a witness that chooses whether the same object is passed twice. The overlap is made inside the judged method, so no witness controls it. A change of 6.1's kind would also be a change of PLAN §9.4 (§11.6's route). The kind stays `monitor`; only the check that shows it is new.
- **M4-T1b: documents are rebuilt without `classes`** in `frontend/cli` (`IrRewrites` twice, `PackagePlan`), as on every open branch (`git grep "new Ir.Document(" <branch> -- frontend/cli/src/main` on `M4-T1c`, `M4-T2b`, `M4-T4a`, `M4-T15a`, `M4-T10`). `docs/notes/ir-spec-m4.md` section 8 gives the lifter's and the structurer's side to M4-T1c and M4-T2a, and the cli's to "an untrusted builder", which no task names. Until it is done, a document with class types fails V-CLS-2 and V-TYP-1 after the cli rewrites it, which would stop the activation. `Throw` as an `Ir.Stmt` is cosmetic and costs nothing, so it stays.
- **M4-t0cost: t0's `gradle test (tag fast)` breaks first on a commit to `frontend/cli`.** The cli's fast tests are 80 CPU s, and three of them take 47: `GeneratedArraysTest` 19 s, `LeanBuildTest` 17 s, `RunCommandTest` 11 s. On a busy host that is over the step's 55 s whatever else runs. The builder's two options, read against the tags of `build-logic` (`JavaModulePlugin`: `test` runs every test not tagged `deep`, `deepTest` the `deep` ones, and only `make deep` runs `deepTest`):
  - tagging them `deep` would take them out of the gate as well. The merge gate would then no longer test the cli's build and run commands, a weakening of the gate;
  - a tag that t0's step leaves out and the gate's `gradle build` keeps cuts the inner loop and leaves the gate as it is.

  The relative `--root` of `achates fixtures golden` (`IllegalArgumentException` in `FixturesCommand.Golden`) is a small cli bug beside it.
- **M4-T1a (codes), M4-T3a (verdicts) and M4-T16c (the leaf verdicts): where the texts differ from the catalog's plan.** The test writer derives every header from the texts, never from the catalog's plan columns. M4-F1a, M4-F1b and M4-F5a were written so, and M4-F3, F5b, F6 and F9 read the texts as amended. A header that the tool contradicts at the activation goes to M4-T2a's test-writer step. M4-T3a's list is partly superseded by decision "M4-leaf": a final method of a leaf class, and a leaf class through `invokevirtual`, are M4-F9's. Nothing here is the architect's to edit.
- **M4-F1b, point 3:** `tests/fixtures/kotlin/ownership/OwnNullFieldReadEarly.kt` has a waiting line and no file. kotlinc refuses the read before the assignment, and a `lateinit` read is another fixture (`UNKNOWN_EXTERNAL`). Of the 99 waiting lines that match no file today (`bin/achates fixtures lint`), it is the only one that no task will fill. The others are the files of M4-F3 (on its branch), M4-F5b, M4-F6 and M4-F9, and the review sets of M4-T4b and M4-T6.

## 6. `STATUS.md`

- **"Done this milestone" holds M3's 78 lines again, and three M4 lines twice** (M4-T13, M4-T12 and M4-T14, identical copies). `Merge M4-T3a` (`6a9e2908`) brought them back, as decision "M4-decide" item 6 describes for M4-T14's and M4-T11a's merges. They are 107,701 of the file's 323,012 bytes, which every session reads. M3's lines are in `git show 47978358:STATUS.md`.
- **"Last deep run"** has M3-genrun's line under M4-genrun1's, which already says "Before it: … M3-genrun".
- **"Needs a human"** holds four entries that are answered:
  - three that decision "M4-decide" item 5 closed, brought back by the same merge: the deep tier's generator step in M4, the Kotlin standard library's methods, and branch `M3-jvmcpu`;
  - one that decision "M4-leaf" answered: non-final classes as types.

## 7. Commands

```
bin/achates fixtures build --with-waiting --out build/fixtures-ww
bin/achates fixtures build --out build/fixtures
bin/achates coverage --with-waiting --built build/fixtures-ww --milestone M4 --table /tmp/cov.toml   # the scratch table
bin/achates coverage --with-waiting --built build/fixtures-ww --milestone M4                         # the committed table
bin/achates coverage                                                                                 # the gate's call
javac --release 21 -g -proc:none -encoding UTF-8 -d OUT ProbeStack.java                               # and ProbeSwap.java
java -jar frontend/cli/build/install/achates/lib/ecj-3.46.100.jar --release 21 -g -proc:none -encoding UTF-8 -nowarn -d OUT ProbeStack.java
java -cp "frontend/cli/build/install/achates/lib/*" org.jetbrains.kotlin.cli.jvm.K2JVMCompiler -jvm-target 21 -no-stdlib -no-reflect \
     -nowarn -module-name fixture -classpath frontend/cli/build/install/achates/lib/kotlin-stdlib-2.4.20.jar -d OUT ProbeObj.kt
javap -c -p OUT/p/*.class
git log --first-parent main --grep '^Merge M4' --format='%H %ct %s'                                   # then each merge's second parent
bash tests/fixtures/review/M1-T6/run.sh .                                                             # with /sys/fs/cgroup/cpu.stat before and after
```

## 8. The gate of this branch

`make gate` once, in the foreground, on `M4-S2` at `a756c5a7` (plan, decision, notes, `plan/coverage.toml` and `STATUS.md` only). Host load 11.7 at the start and 23.1 at the end (1 min averages). **ok, total 360.9 s of 600**: nothing failed, over budget, over cap or cancelled; 31 review sets memoized; probe factors 1.00 to 1.11. The steps that ran:

| step | s | CPU s |
|---|---:|---:|
| `lake build AchatesExec AchatesProof conformance` | 32.5 | 45.5 |
| `gradle build` | 13.7 | 0.8 |
| `golden IR and Lean of the fixtures` | 9.4 | 3.0 |
| `build of generated code` | 67.6 | 21.5 |
| `determinism check` | 82.1 | 19.8 |
| `diff --profile quick, fixtures + generated` | 24.9 | 10.7 |
| `evidence --all` | 23.9 | 8.6 |
| `conformance --profile quick` | 19.7 | 6.3 |
| `coverage rule (achates coverage)` | 4.7 | 1.5 |
| `licenses of the public fixtures` | 1.4 | 0.3 |
| review sets that ran: `M0-T5`, `M3-S1`, `M3-T12`, `M3-T1c`, `M3-T3b`, `M3-T3c`, `M3-T6`, `M4-T1e`, `M4-T3a` (`M3-T18` 0.1 s) | 36.4 to 91.9 each | 8.7 to 31.7 each, throttled 121 to 615 periods |

The log is `build/gate-m4-s2.log` (git-ignored).

## 9. The continuation: the gate's reducer rule with the host's loads (2026-10-07)

What decision "M4-S2, continuation" rests on. Branch `M4-S2` at `main` `b976acc4` (`Merge M4-replan10`).

**The source.** The operator gave the host's `ops/gate` logs since 2026-10-05: 79 runs, each with its total, its result and the host's 1-, 5- and 15-minute loads before and after (`ops/gate` reads `/proc/loadavg` before and after `make gate`). They are copied as given into `m4-s2-checkpoint/gate-loads.txt`. `m4-s2-checkpoint/merges.txt` holds `main`'s merge commits for the same days. `python3 docs/notes/m4-s2-checkpoint/read.py over` prints the table of 9.3, and `idle` the one of 9.1. The stamps are the host's local time (UTC−7): every green run ends within a second or two of its `Merge <task>` commit. `ops/merge` runs `ops/gate` after it has merged `main` into the branch, and a red gate stops the merge. Every run here is of a branch that then merged, at the time `ops/merge` gives, so each is a merge gate, red or green. After a red one, the next `ops/finish` runs the gate again, partly from the memo store. The host has four cores, and a merge gate's container has a quota of four (decision "M2-cores").

**The estimate of the mean load over a run.** Linux's averages decay with time constants of 60, 300 and 900 s. So a run of T seconds at a constant load n takes an average from L0 to L(T) = L0·e^(−T/τ) + n·(1 − e^(−T/τ)). `read.py` solves that for n with the 5-minute pair and with the 15-minute pair. The two agree within 3 for every run of 9.1 and 9.3, and within 1 for 12 of the 18. It is a mean, weighted towards the run's end, and not a profile.

### 9.1 What a gate puts on the load by itself

The three green merge gates that began on an idle host (a 15-minute load of 1.5 or less before):

| run (host time) | s | load before | load after | mean over the run (5 / 15 min) |
|---|---:|---|---|---|
| M4-plan/20261005-091856 | 212.0 | 1.57 1.01 1.27 | 8.65 4.93 2.77 | 8.7 / 8.4 |
| M4-T16c/20261006-071111 | 164.2 | 2.29 0.88 0.44 | 8.65 3.97 1.67 | 8.2 / 7.8 |
| M4-T6/20261007-094614 | 219.6 | 1.17 0.46 0.52 | 10.22 5.19 2.36 | 9.6 / 9.0 |

A gate alone puts the host at a load of about 8 to 10. The load counts runnable threads, and the gate runs Lean, clang, JVMs and review sets side by side on the four cores. M4-T15a's first run also began idle (2.26 0.80 0.33), but its mean was 15.4: other work came in while it ran.

### 9.2 Which load the rule reads

The rule is decision "M3-plan" item 4: a merge gate on `main` over 450 s at load 8 or less. It comes from decision "M2-plan2", item 5, where the case is a gate that goes over 450 s while the other containers take little of the host's four cores. The rule says "load 8" without saying which load.
- *The host's whole load while the gate runs* cannot be the reading. By 9.1 a gate alone is at 8 to 10, so a gate that runs long enough to matter never qualifies. On that reading the rule could not fire for the case it was written for.
- *The host's load from other work* is the reading taken here. It is read as the 1-minute load before the gate. The mean over the run, against 9.1's 8 to 10, tells whether other work came in during the run.

### 9.3 The merge gates over 450 s

Every run over 450 s (`read.py over`). A run cut at about 600 s ("FAILED, over budget") would have taken longer.

| run (host time) | s | result | load before | load after | mean (5 / 15 min) | the merge's change (non-test paths, `git diff` of the merge) |
|---|---:|---|---|---|---|---|
| M4-T14/20261005-094507 | 603.4 | over budget | 7.98 12.93 10.31 | 9.60 13.95 12.36 | 14.1 / 14.5 | `LeanBuild`, `scripts/build-generated.sh` |
| M4-leaf/20261005-134238 | 608.8 | over budget | 19.47 23.77 23.26 | 37.08 28.63 24.81 | 29.4 / 26.4 | plan only |
| M4-T11d/20261005-153135 | 611.9 | over budget | 13.32 11.26 10.37 | 32.66 26.10 18.25 | 28.3 / 26.3 | the packages' lakefile settings, `build-generated.sh` |
| M4-T11d/20261005-154321 | 563.9 | ok | 19.69 23.34 18.02 | 11.77 16.09 16.94 | 14.8 / 15.7 | (the same) |
| M4-T1a/20261005-192027 | 607.4 | over budget | 12.43 15.08 14.49 | 24.24 22.89 18.96 | 24.1 / 23.6 | the IR, the structurer, the checker, the emitter |
| M4-T1d/20261006-031226 | 602.2 | over budget | 9.72 7.12 6.70 | 15.23 14.08 10.54 | 15.2 / 14.6 | the checker, the IR |
| M4-T1e/20261006-074545 | 478.9 | ok | 8.64 11.45 9.14 | 8.16 11.68 10.47 | 11.7 / 12.4 | the runtime: `AchatesExec.lean`, `Java/Exn.lean`, `Java/Field.lean`; `AchatesProof` |
| M4-T15a/20261006-113449 | 602.5 | over budget | **2.26** 0.80 0.33 | 13.08 13.52 7.64 | 15.5 / 15.3 | the value codec (`frontend/value`), `WorkerMain`, conformance's `JavaValues` |
| M4-T15a/20261006-121127 | 602.8 | over budget | **7.04** 6.05 6.25 | 23.88 22.36 14.70 | 24.9 / 23.6 | (the same) |
| M4-T15a/20261006-122733 | 451.5 | ok | 15.77 14.02 13.03 | 8.78 15.93 15.05 | 16.5 / 18.2 | (the same) |
| M4-T17/20261006-140349 | 603.2 | over budget | **4.36** 10.43 10.32 | 22.94 21.39 15.89 | 23.1 / 21.7 | `build-logic`'s `JavaModulePlugin`, `scripts/gate.sh`, the cli |
| M4-T16d/20261006-141716 | 605.4 | over budget | 12.97 17.50 15.42 | 26.82 21.82 17.98 | 22.5 / 20.6 | the checker |
| M4-T15b/20261006-180142 | 601.2 | over budget | **2.72** 3.52 6.77 | 22.55 19.91 13.61 | 22.5 / 20.8 | `frontend/jvmrun` (`HeapMonitor`, `JvmRunner`), `frontend/diff`, `Verdict`, the cli, the checker |
| **M4-T4b/20261006-184636** | **508.7** | **ok** | **1.73** 8.69 9.86 | 8.05 9.63 9.99 | **9.8 / 10.2** | the runtime: `Bridge/Json.lean`; the emitter, the checker |
| M4-T8e/20261006-191605 | 602.7 | over budget | 13.96 18.92 14.04 | 14.27 16.62 15.15 | 16.3 / 16.3 | the public-program adapter and the license reader, `scripts/gate.sh` |

- **M4-T4b's merge gate meets the rule on any reading that can be met.** It was green in 508.7 s, so that is its whole time, and the 1-minute load at its start was 1.73. Its mean over the run, 9.8 and 10.2, is what a gate alone makes (9.1). Little else ran beside it.
- Four more merges had a first run that began at a 1-minute load of 8 or less and was cut at about 600 s: M4-T15a (2.26, then 7.04), M4-T15b (2.72), M4-T17 (4.36) and M4-T14 (7.98). In each, other work came in during the run (means of 14 to 25). Each merge's next run was green from the memo store.
- M4-T1e (478.9 s), M4-T11d (563.9 s) and M4-T1d (cut at 602.2 s) began over 8 (8.64, 19.69, 9.72). From their means, the other work while they ran was about 2 to 6.

### 9.4 What `main`'s keys ran again in those gates

These come from the keys (`docs/testing.md` section 8; `budget5.md` section 7) and the paths each merge changed. They are not measured: the step tables are in the same host logs, and the operator gave only the load lines.
- **A runtime change (M4-T4b, M4-T1e):** every differential result, every conformance result and every package build, since each key holds the whole runtime.
- **The comparison's code (M4-T15a, M4-T15b):** every differential result, because its key holds `Diff`, `Verdict`, the value codec and `JvmRunner`. Conformance ran again where the harness's code changed.
- **The packages' build (M4-T11d, M4-T14):** every package build, because its key holds the script and its lakefile. For M4-T11d, also every differential result, because its key holds the build settings.
- **A changed CLI (every merge above but M4-leaf and M4-T1e; the CLI's jars hold every module of `frontend/` that changed there):** the determinism check of every fixture, and every review set whose key holds the CLI's build.

In each case the key holds the file that changed. Some of the reruns had to happen: a change to the comparison's code can change any differential result. The rest are the cost of whole files. A runtime change reruns methods that use none of the changed definitions, and a CLI change reruns every set that holds the CLI's build, whatever modules the set drives.

### 9.5 What the reducer on record would cut

The reducer on record is the import closure, decision "M4-T10d" item 7 on branch `M4-T10`: a result keyed on the runtime modules that its package imports. The emitter would import only those modules, which is a trusted change. Today every generated module imports the root `AchatesExec` (4,960 `import AchatesExec` lines in `tests/fixtures/expected/lean`, five modules for each of the 992 packages; decision "M4-T10d", item 3). With that change made:
- **M4-T4b changed `Bridge/Json.lean`.** Every package has a `Bridge` module (992 of 992), and `Bridge.Serve` imports `Bridge.Json`, so the module is in every package's closure.
- **M4-T1e changed `Java/Exn.lean`.** `Java/Result.lean` imports it, `Java/Prim.lean` imports `Result`, and every operation module imports `Prim`, so it too is in every package's closure. `Java/Field.lean` was new and is in no other module's imports.

So the import closure would have cut neither gate: each changed a module that every package reaches. It cuts a change to a module that only some packages import, for example new modules for M5's task 2 (`AchatesExec/Jdk`), as long as that task leaves `Result`, `Prim`, `Exn` and the bridge alone. For the other merges of 9.3, the candidate on record is M3-S2's other one: a CLI keyed on the modules that a review set drives (decision "M3-S2", item 6). It makes finer a key that today holds a whole build. A change to the comparison's code reruns every differential result under any key. Ranking the candidates needs the step tables of 9.3's runs ("Needs a human").
