status: reviewed, round 13 (promise package v4 after round 13's revision at `HEAD`. The reviewer neither approves nor rejects. My round-12 F1 and O1 to O4 are placed as section 19 says; one leftover of F1 is in the summary only (O5). **Three findings, none a soundness gap; no execution moves across A's boundary.** **F1:** part 6's account says that any change of a judged entry through the file system, whoever makes it, moves the key, "since a write sets the file's modification and change times", and that what does not is one of the three routes. On `xfs`, a listed kind, a write through a file that root opened by its handle sets neither time (Linux 6.14 source). Route 1 is worded "what its administrator does to the image during a run", but with the record such a change between runs is carried into every later run, where the next process's hash used to catch it. **F2:** two sentences still claim byte equality for every pass: "images equal byte for byte that pass the check" (my round-12 words) and `soundness.md` section 1's "unless the store holds a record … that `achates` did not write", read as the only exception. With the record, a process that passes has read only the key. **F3 (cost, not the promise):** 19.4's projection (+8 %) came from a probe that runs the rule alone in every process. It leaves out two things: the key, which each process reads, and the miss that the set's own `--cache "$tmp/cache"` store makes in every run. A probe copy that does part 6 as the plan states it measures +29 % here (warm, three runs each). Scaled by `main`'s gate row that is 48 to 52 judged CPU s, so the acceptance's 48 is not shown to hold. **Held:** no record is read before the rule or taken for an image that the rule refuses. The worker's-input sentence is true. The kernel's view of the machine moves nothing across A (census re-run). 19.4's single-process numbers are reproduced in shape. 19.5 holds, 19.6 is complete but for one nit, and 19.7 holds. Five observations: O1, `lstat` against the `unix` view; O2, the worker's output and SIGQUIT; O3, the affinity during a run; O4, which store before the command line is parsed; O5, two leftovers)

# Promise package v4, round 13: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 13's revision, `e2c6e203`; round 12 read `a2057295` at `49e6ac71`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`. The probes ran a review set's script only to measure part 6's cost, on scratch copies and scratch stores. Every `achates` process of a probe ran with `ACHATES_CACHE` set to a scratch directory under `build/p1-r13-review/`, and every `--cache` that a command took was a scratch directory as well. No probe used the shared store (`/cache/achates`), changed the installed image, or changed branch `M6-P1-f1`, which I read only.

Read: my round 12 (`docs/reviews/promise-v4-r12.md`). Round 13's change: `git diff 9ced5384 HEAD -- docs/promise/`, read word by word. That is `assumptions.md` section 3's standing condition 2 example list and section 5's *The controlled launch*, and `soundness.md` sections 1 and 7. Also `docs/notes/promise-v4-summary.md` section 19, with the round-13 marks in 15.7, 18.3, 18.5 and 18.6; decision "M6-P1, round 13"; and `plan/M6-tasks.md`'s round-13 amendments in M6-P1-f1's sections, with "M6-P1-f1, amended at round 13: part 6", the C1 table's row, "Order" and the two "Commands" lines. On `M6-P1-f1` at `4356d2b8`, read only: `JdkImage` (the rule, the walk, the hash, `checkedTool`), `Main`, `LazyCommandLine`, `MemoCache`, `CacheKey`, `Worker`'s command line and its request loop, and each command's store option. On `main` at `6fa9d270`: `tests/fixtures/review/M5-T2c/run.sh` and `tools/rows.sh` (its tool processes, their options and their stores), and `scripts/gate.sh` (how a review set gets its store). Linux v6.14 from `git.kernel.org`: `fs/xfs/xfs_handle.c`, `fs/xfs/xfs_file.c`, `fs/xfs/xfs_exchrange.c`, `fs/inode.c`, `include/linux/fs.h`, `fs/ext4/ioctl.c`, and the `fs_flags` of `ext4`, `xfs`, `btrfs`, `tmpfs` and `overlay`.

Probes (the pinned JDK `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, in this container: Linux 6.14, cpus 8 and 10, a quota of 2, the root `overlay` on `0:56`, 50 mounts; the host's one-minute load was 3.8 to 7.9 during the runs). All are under `build/p1-r13-review/`:
- `main/` and `f1/`: `git archive` of `main` (`6fa9d270`) and of `4356d2b8`, each built with `./gradlew :frontend:cli:installDist`. `probe/cpu.py` gives the CPU of one `achates --version` under each set of options. For (d).
- `parts/Parts6.java`, in package `achates.verify` on `4356d2b8`'s jars: in a fresh JVM, the rule alone, the bytes read, the bytes hashed, and part 6's key built as the plan states it. Each runs under the set's options, the defaults and `-Xint`. For (d).
- `f1p6/`: `git archive` of `4356d2b8` with part 6 as the plan states it, **a probe for measurement only, not a build of part 6.** Its order is the rule; the key from that pass; the record in the store that the command names (`--cache`, else `ACHATES_CACHE`; none under `--no-cache`); and the hash on a miss, with the record written when it equals the pin. Each check is logged. `probe/set.sh` runs `review/M5-T2c`'s `run.sh` in a copy with its own scratch store and gives the CPU of the whole tree. For (d).
- `mmap/mm.py`: a shared writable mapping, and which writes move the key's fields. `mmap/Bt.java`: what the JDK's `unix` view gives against `lstat`. For (d).
- `pipes/`: a worker-like JVM under the worker's flags in the built environment. A sibling of it opens `/proc/<jvm>/fd/1`, sends SIGQUIT and sets every thread's affinity. For (c).
- `ksrc/`: the kernel files above. For (d).

## 1. Round 12's items, against round 13's placement

| # (round 12) | Where section 19 says it went | Checked against the text |
|---|---|---|
| **F1** ("sees" where the rule's line is what it judges) | 19.2 row 1; 19.3 | **Placed, in my words.** Section 5's check reads "through the paths that it judges, all on the store at the root of its view … what that store rests on, it does not judge". The construction reads "each way to change the image at the paths that the runner judges", ending "an idmapped mount of the root's store in its view". The routes are not closed "since it does not judge them: some lie outside the runner's view (a container's layers), and some in it (the C library's files; a mount, off the way, of the store that the root rests on; the file behind a loop device, which `/sys` names)". `soundness.md` section 1 ("through the paths that it judges") and section 7 ("that the runner judges") changed too. So did the plan's part 3 note, part 4's check, round 10's note, route 2, *Why the root's store alone* and *What the rule closes* ("each refused at the paths that the rule judges"), and the summary's 18.3 head, 18.5's round-9 line and 18.6's items 2 and 5. **One leftover**, in the summary only: 18.3's "Why it is not closed here" (O5). The construction's "at the paths" is my round-12 wording, and it is a word looser than the check's "through" (O5) |
| **O1** (the kind sentence's "through every mount of the store") | 19.2 row 2 | **Placed**, by the second of my two repairs: "through each mount of the store that has no idmap, against the owner and the mode that the store keeps, the ones that the runner reads". The plan's `ext4` row says the same. "That the store keeps" is new; §3(b) gives the reading under which it is exact |
| **O2** (two untouched sentences that said more) | 19.2 row 3 | **Placed, in my words**: "images equal byte for byte that pass the check", and "each route to another `java`, or to an image that can change, that the check closes". Part 6 makes the first inexact again (F2) |
| **O3** (the worker's input; the kernel's view of CPUs and memory) | 19.2 rows 4 and 5; 19.3 | **Placed.** (i) is a named route beside the store. (ii) is standing condition 2's "the processors and the memory that it may use", with a sentence in section 5. Route 3 reads "among them", with the user database, the time zone's file and the linker's cache. §3(c) attacks both |
| **O4** (the counter-file flag could ride on the runner task's merge) | 19.3; 19.6 item 2; 19.9 | **Placed.** The recommendation of 18.4 stands, and the person chooses. 19.3 adds that part 6 changes no command line, so the flag would still change section 5's list and the reference's options, with no recomputation of its own |

## 2. The property

Round 13 keeps round 12's property. Part 6 changes how the first check is met:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The evidence JVM and the tool's own JVM run the pinned JDK's image. Every process judges it again by the rule. Its bytes are hashed equal to the pin by a process of the runner, and since that hash nothing that the rule closes has changed them. What the rule does not judge, and what changes the bytes without moving the key, is left to the system, and the text says so: no more, and no less. A document that the claim is about is one that `achates extract` wrote on that image.**

F1 and F2 are about the last two sentences. F3 is about part 6's cost.

## 3. What I attacked, and what held

### (a) "Judges" for "sees"

**Held in the promise, but for the construction's "at" (O5).** I read section 5, `soundness.md` sections 1 and 7, the plan's M6-P1-f1 sections and the summary's sections 18 and 19 for every "see", "sees", "cannot see" and "view" that bears on the rule. The ones that remain are true:
- "a container's layers are directories of its host, which the runner does not see";
- "an idmapped mount of the root's store in its view";
- 18.3's "Closed by construction, each refused where the runner sees it", which says where each refusal holds, not what the rule closes;
- the plan's "through every mount that the runner sees", which is of the root's store. Every mount of it in the view passes S5 only without an idmap.

No sentence now claims less than the rule establishes. One sentence of the summary still says "cannot see" of what the view holds (O5).

### (b) The kind sentence and the two sentences of my O2

- **The kind sentence is exact if "the store" means the mounted file system.** The kernel checks each access through a mount without an idmap against the in-core inode's owner and mode, and that is what `lstat` shows the runner. Under `ext4`'s `nouid32`, the in-core owner is the on-disk owner's low 16 bits (`fs/ext4/inode.c`, my round-11 reading), and the plan's row says so. Read against the on-disk inode, "the owner … that the store keeps" and "the ones that the runner reads" can differ (an on-disk 65536 shows and checks as 0). The kernel still checks what the runner reads, so nothing that the rule accepts turns on it. Not a finding.
- **"Each route to another `java`, or to an image that can change, that the check closes"** is true. The tests' new clause for part 6 ("the record … taken only for an image that passes the second check, under the key that the process's own pass reads, and the bytes read again when any part of that key changes") is what the plan's plants test.
- **"Images equal byte for byte that pass the check"** is no longer true after part 6: F2.

### (c) The worker's input and the store; the kernel's view of the machine

- **The new sentence on the input and the store is true, claim by claim.** The worker reads one line, writes one, and takes the next line on its output as the reply to its current request (`Worker.request`: `lines.poll`). So a line that another process adds to its input is executed, and its outcome is taken for the runner's row. "None of these changes what an execution of the JVM is" holds: an added line's execution is a JVMS execution on that line's input. Each later row's execution is too, inside or outside A by its own conditions, even where the added call left a thread or a static behind. "A record of the check that the runner did not write can let it start an image that is not the pinned one" is true, and so is the pointer to `soundness.md` 6.3 and 1. **Two unnamed ways of the same class** (O2): the worker's *output*, which a sibling also opens through `/proc/<pid>/fd/1` (measured: it forged a row's outcome, and every later row moved by one), and SIGQUIT, which puts a thread dump into that output under the worker's flags, attach off included (measured: 97 lines).
- **The kernel's view, placed with standing condition 2's defaults, moves no execution across A.** Standing condition 2's "the processors and the memory that it may use" names defaults that "the run's environment and platform" already gave; that sentence is v4's ("from M6"), so v2's meaning does not change. Under the caller's affinity, the reference on that platform has the same affinity, so an initializer that reads `availableProcessors()` stays inside A, as one reading the time zone does. `-XX:ActiveProcessorCount=1` is an option, and is outside A where it changes such a method: the same value, two classes. Both are named as such, and no accepted execution's outcome reads it. I re-ran the round's census on `main` and on `M6-P1-f1`: `availableProcessors`, `maxMemory`, `freeMemory`, `totalMemory`, `ForkJoinPool`, `parallelStream`, `.parallel()`, `OperatingSystemMXBean`, `getTotalMemorySize` and `ActiveProcessorCount` appear in none of `frontend/jvmrun`, `value`, `verify` and `conformance`, nor in `lean/AchatesExec`. One measured word is short: the affinity is not only the caller's. Any process of the user can change it during a run (O3).

### (d) Part 6

**What held.**
- *No record is read before the rule, and none is taken for an image that the rule refuses.* The plan's order is the rule, then the key from that pass, then the record, then the bytes. `MemoCache`'s constructor reads nothing, and `get` reads one file. The rule's verdict is a function of what the key holds (each judged path's kind, owner and mode; the mount table) and of the process's rights and maps, which every process judges again. So a process that would be refused is refused before it reads the store. Equally, no key can belong to two states of which the rule accepts one and refuses the other. `CacheKey` sorts its inputs by name and length-prefixes every name and value, so keys that differ in an input never encode equally. The plan leaves to the builder how the judged paths are encoded within one input. No path holds a NUL, and the judged paths are root's.
- *A record that the runner wrote is taken only for the state that it hashed, but for what keeps the key.* The key's fields move on every change through the file system but those below. That includes a hard link made elsewhere, since times and link counts are the inode's; a swap of two entries; a new inode at a path; a remount; and a copy-up on the `overlay` root, since the root shows the layer's own times. The change time cannot be chosen: `utimensat` makes it now, and so does `ext4`'s boot-inode swap (`fs/ext4/ioctl.c`, lines 461 and 462), which moves the other two. Linux 6.14 gives `ext4`, `xfs`, `btrfs` and `tmpfs` multigrain times (`FS_MGTIME` in each `fs_flags`). An `overlay` takes its layers' times through `vfs_getattr`. So on this kernel a change after a read of the times gets a new change time, as the plan says.
- *What keeps the key and is named:* a write through a writable mapping into a page that is already dirty. Measured on `ext4` (`8:2`) and on the `overlay` root (`0:56`): the first write moved the key, the second changed the bytes with the key unchanged, and the next write after `msync` moved it again. That needs a write to a root-owned file, which is root's or a descriptor from before (route 1, as section 5 says). Also named: the store's device or what it rests on (route 2), and the clock set back.
- *What keeps the key and is not named in section 5:* on `xfs`, a write through a file that root opened by its handle, and on a kernel before 6.13, two changes within one tick (F1).
- *A record that the runner did not write* is named, with its consequence, in section 5 and in `soundness.md` section 1. MemoCache's first writer wins, so a planted record that is not the pin's makes every process hash, at a cost but no harm, and the plan's plant "a record that is not the pin's … is not taken" covers it.

**Section 5 against the plan's statement.** They agree on the order, the store, `--no-cache`, the record's standing and the tests. They differ on two points:
- the key's attributes: section 5 says "every attribute that `lstat` gives", the plan "every attribute that the `unix` view gives without following links". On the pinned JDK these are different sets (O1);
- what keeps the key: section 5's list leaves out the plan's same-tick case and its "raw write by root" (F1).

**19.4's single-process measurement: reproduced in shape.**
- This container runs about 1.6 times faster than the architect's for the hash and about twice as fast for the set. The ratios match.
- The hash is nearly all of the check. Its cost follows the tool JVM's compiler. The rule alone costs a few hundredths of a second.
- The bytes are 279,554,136 bytes in 451 leaves: the 246 regular files without the two archives, and the 205 links read through. 19.4's "265 MB (246 files)" is the same bytes, in MiB, counting files.

| `achates --version` (CPU s, median) | `main` | `4356d2b8` | 19.4 (`main` / `4356d2b8`) |
|---|---|---|---|
| the set's options (`-XX:TieredStopAtLevel=1`, …) | 0.150 | 1.602 | 0.261 / 2.469 |
| no options | 0.213 | 0.558 | 0.414 / 1.015 |
| `-Xint` | 0.214 | 59.75 | 0.355 / 95.228 |

**19.4's projection for the set: understated (F3).** The probe that made it ran the rule alone in every process. Part 6 as the plan states it also reads the key in every process, and misses wherever the store that a command names is fresh.

### (e) 19.5, 19.6 and 19.7 against the text

- **19.5** carries 18.5 whole: eight items, the qualification, and every round's "not changes of v2's meaning", with round 13's added. "Round 13 adds no item and changes none" holds:
  - "judges", the kind sentence and the two O2 sentences describe the check, not A;
  - the input and the store change what the evidence records;
  - the processors and the memory are v4's own examples of defaults that the platform already gave (§3(c));
  - part 6 is section 5's account of how the tests meet the words.
  - F1 to F3 change none of this. F1 and F2 are words about what a pass establishes, and F3 is a cost.
- **19.6** is complete. Item 5 states part 6's record and the store's standing, and item 4's "twenty-six reviews" counts rounds 1 to 13. One nit: item 2's round-13 list omits the counter file's "whatever tracing the system lets" (19.2 row 6), which 19.5's list has. Item 5's "what root does" is wider than section 5's route 1 ("during a run"), which F1 asks section 5 to match.
- **19.7 holds.** No round-13 wording changes what `M6-P1-f1` builds or tests beyond part 6:
  - the tests' O2 clause narrows the sentence to what the plants already assert (the plant "an idmapped mount of another store, off the way: accepted");
  - the kind sentence, the input sentence and the kernel sentence ask for no test;
  - the command lines (`Worker.java` line 44) and the environment are as they were.

## 4. The findings

**F1 (round 13; wording, not a soundness gap). Part 6's account says that every change of a judged entry through the file system moves the key, and that what does not is one of the three routes. On `xfs`, root changes a judged file's bytes through the file system with neither time moving. Route 1, as worded, covers what root does "during a run", while the record carries such a change across runs.**

*Where.*
- `assumptions.md` section 5: "That opens no route: a change of an entry through the file system, whoever makes it, moves the key, since a write sets the file's modification and change times, … ; what changes the bytes without moving the key (…) is a route of the three below, which changes the image after a check within one process too".
- Route 1, unchanged: "what its administrator does to the image during a run".
- The plan's *Why it is sound* ("A change through the file system, whoever makes it, moves the key: a write to a file sets its modification and change times; … So a later process takes as checked only bytes that no change through the file system has touched since a process of the runner hashed them equal to the pin").
- 19.4's *Why it is sound*; decision "M6-P1, round 13", item 7.

*The case (Linux 6.14 source, `ksrc/`).*
- `XFS_IOC_OPEN_BY_HANDLE` asks for `CAP_SYS_ADMIN` (`fs/xfs/xfs_handle.c`, line 245). It opens a regular file with `filp->f_mode |= FMODE_NOCMTIME` (line 299).
- `xfs`'s write path ends in `kiocb_modified` (`fs/xfs/xfs_file.c`, line 491), and `file_modified_flags` returns before any time is set when `FMODE_NOCMTIME` is on (`fs/inode.c`, line 2415).
- `XFS_IOC_EXCHANGE_RANGE` updates no time for such a file (`fs/xfs/xfs_exchrange.c`, lines 775 to 777).
- So root, on an `xfs` root, overwrites a judged file in place. The owner, mode, size, inode, link count, both times and the mount table all stay. The key does not move, and the next process takes the record.
- The plan names a second case that section 5 leaves out: two changes in one tick on a kernel before 6.13.

*Why it matters.* Before part 6 each process hashed the bytes, so a change between two runs, root's included, stopped the next process. With part 6, a change that keeps the key does not. The plan puts such a change under route 1 ("a raw write by root … route 1"; "Under the rule only root makes either change: route 1"). Section 5's route 1 is "what its administrator does to the image *during a run*", and its list of what keeps the key gives the clock under "what the system lets write beyond the owners and the modes", the user's clause. So the text says that the reuse "opens no route that section 5 does not already leave to the system". Its words for that route stop at the run, and the record does not. The person approves "what root does" (19.6, item 5), which is the wider statement. Section 5 should say the same.

*Not a soundness gap.* A change by root is the system's, as before. Whatever the evidence JVM runs on a changed image, the claim does not rest on it. A document written there is not one that the claim is about.

*Repair (wording; it changes nothing that `M6-P1-f1` builds or tests).*
- "since a write sets the file's modification and change times (but for what only root can do: on `xfs`, a write through a file that it opens by its handle sets neither, and before Linux 6.13 two changes within one tick can share them)";
- in the parenthetical list: "or a write by root that keeps the key";
- route 1: "what its administrator does to the image, during a run or, where the change keeps the key of the check's record, between runs";
- the plan's *Why it is sound* and 19.4 the same: "every change through the file system but those, by root, that set no time".

**F2 (round 13; wording, not a soundness gap). Two sentences still claim byte equality for every pass.**

*Where.* Section 5: "So the bytes decide which `java` runs, not `JAVA_HOME`, `PATH` or `-Djava.home` …, which can choose only among images equal byte for byte that pass the check". `soundness.md` section 1: "On any other image it stops and writes no document, unless the store holds a record of the check that `achates` did not write".

*Why they are false.* With part 6, a process that finds the record reads no byte. What it establishes is the rule and the key's equality with a state that a process once hashed. Two cases make "equal byte for byte" false of an image that passes:
- (i) a record that the runner did not write, which section 5 itself names two paragraphs later ("can let it start an image that is not the pinned one");
- (ii) a record that the runner did write, for bytes changed since by something that keeps the key: F1's case, the dirty mapping (measured: same key, other bytes, on both stores here), and route 2's store under the root.

Before part 6, (ii) needed the change after the hash in the same process. With part 6, it reaches every later process. `soundness.md` section 1's "unless" names only (i). Read as the only exception, it is false of (ii), and "with the routes that it leaves to the system", earlier in that sentence, is the only text that covers it. The first sentence is my round-12 O2 wording, made inexact by part 6.

*Repair.*
- Section 5: "which can choose only among images that pass the check: hashed equal to the pin by a process of the runner, and since then changed only by a route below, or passed by a record that the runner did not write";
- `soundness.md` section 1: "…, unless the store holds a record of the check that `achates` did not write, or the image changed, since a process of the tool hashed it, by a route that section 5 leaves to the system".

**F3 (round 13; cost, not the promise). 19.4's projection measures neither the key nor the misses that part 6 makes, and part 6 as stated measures +29 % here.**

*Where.* 19.4 ("*The projection, measured:* a scratch copy of `4356d2b8` in which each process does the rule alone … 35.9 CPU s on a cold store and 34.2 on a warm one, 8 % above `main`'s"); decision item 7 ("projected by a probe copy at 8 % above `main`'s own cost"); the plan's part 6, *The finding* ("the projection").

*What the projection's probe leaves out.*
- (1) **The key**, which part 6 reads in every process: each judged path's `unix` view without following links, a link's text, the mount table, the boot id and the hash of the checking jar. On `4356d2b8`'s code that is 0.036 CPU s beyond the rule under the set's options and 0.171 under `-Xint`, about as much as the rule itself (`parts.out`).
- (2) **The misses** that the plan's own store choice makes. The record lives in "the store that the command keeps its results in", and the set runs its two `achates evidence` commands with `--cache "$tmp/cache"`, a directory that `mktemp` makes in every run. So every run of the set hashes in full at least once, under `-XX:TieredStopAtLevel=1`: 1.49 CPU s here, about 2.1 at 19.4's speed.

*Measured* (`f1p6/`, part 6 as the plan states it; the same container and the same hour as `main`; `review/M5-T2c` all ok, 272 checks, in every run):

| `review/M5-T2c`, CPU s of the whole tree | cold store | warm store (three runs) |
|---|---|---|
| `main` | 18.1 | 16.9, 16.8, 16.7 |
| part 6 as stated (probe) | 23.2 (40 found, 2 hashed) | 21.9, 21.7, 21.6 (41 found, 1 hashed: the `$tmp/cache` store) |
| the rule alone (19.4's probe) | 20.0 | 18.6 |

So part 6 as stated is **+28 % cold and +29 % warm**. 19.4's form gives +11 % here (+8 % there).

*Why it matters.* The acceptance asks the next gate's row for at most 48 judged CPU s. `main`'s row in the gate is 37.4 to 39.9, and 29 % above it is 48.3 to 51.5. Taking instead the share of the hash in the branch's last gate (89 of 127.7 judged CPU s, against 173 of 206 at 19.4's speed), the row would be about 44. Either way the projection's margin is not shown, and on the first reading the row stops the gate.

The plan already asks the builder to probe the set before the gate, so the stop would show early. Nothing is unsound, and no cap, budget, share or limit is in question.

*Ways that move none of those* (for the architect and the builder; none is mine to choose):
- read each judged path's attributes once, for the rule and the key together. The rule reads each entry three times today: `BasicFileAttributes`, `unix:uid` and `unix:mode`;
- keep the record where every process of a run finds it, whichever store a command names for its results;
- give the acceptance a projection measured with part 6's own key and stores.

## 5. The observations (none holding the round; for the person and the builder)

- **O1. "Every attribute that `lstat` gives" against "every attribute that the `unix` view gives."** On the pinned JDK, `Files.readAttributes(p, "unix:*", NOFOLLOW_LINKS)` gives 20 names. Its `creationTime` is the birth time from `statx` (measured: a file whose modification time was set to 2001 shows its creation time as now), which `lstat` does not give. It has no `blocks` and no `blksize`, which `lstat` gives. The plan's plants generate the key from the view's own names, so the built key will be the view's, and section 5's "lstat" will not describe it. Neither difference carries bytes, and a new birth time comes only with a new inode. One wording in both places would do.
- **O2. The worker's output, and SIGQUIT** (`pipes/`). Section 5 names another process's writes to the worker's input and to the store. A sibling of the worker-flag JVM, not its ancestor, under `ptrace_scope` 1, also opened `/proc/<jvm>/fd/1` for writing and wrote one outcome line. The runner's side took it for row 2 (99 where the JVM gives 3), and each later row got the previous row's outcome. SIGQUIT from the same sibling put a thread dump of 97 lines into that pipe; the JVM went on, and `Worker.request` would take its first line as a reply. Same class as the named ones: what the evidence records, not an execution. "The worker's input or output, or a signal to it" would name them.
- **O3. The affinity is not only the caller's** (`pipes/`). Section 5 says that the caller's CPU affinity and the container's limits set the processors that the JVM may use. A sibling set all 13 threads of a running worker-flag JVM to one CPU, and `availableProcessors()` went from 2 to 1 between two calls. Setting the process's id alone changed nothing, since the launcher's thread is not Java's main. No model and no evidence-side code reads it (§3(c)). "Which the caller's CPU affinity, which any process of the user can change during a run, …" would be exact.
- **O4. Which store, before the command line is parsed.** Part 4's check runs first in `Main.main`, before picocli parses the arguments, and part 6 keeps it there. The plan puts the record in the command's store: "its `--cache`, else `ACHATES_CACHE`, else `MemoCache`'s default", none under `--no-cache`. On the branch, that default is `<root>/.achates-cache`, with the root from `--root` or the working directory's checkout, and `mutate` names its store `--memo`. So the check must find a command's store before the command is parsed. Picocli expands `@`-files, so a scan of the raw arguments can miss a `--no-cache` or a `--cache` written in one. Not soundness: every store is the user's, and a missed `--no-cache` reads one record. The plan could say how the check finds the store, with a plant for `--no-cache` in an `@`-file, and what the default is outside a checkout.
- **O5. Two leftovers of F1.**
  - 18.3's "Why it is not closed here": "Closing route 2 needs what the runner cannot see: the device under the root, a loop device's file and who may write it, …". 18.3's own round-13 note puts a loop device's file in the view ("which `/sys` names"). On a plain host the device node is in it too (my round-12 F1, case 3).
  - Section 5's construction sentence, "each way to change the image at the paths that the runner judges", is my round-12 wording. Route 2 changes the bytes *at* those paths, through what the store rests on. The check's sentence says "through the paths", which is exact.

## 6. For the person

- **My round-12 items are placed** as section 19 says (§1). F1 and both O2 sentences are in my words, O1 by my second repair, O3 as a named route and as the platform's defaults, and O4 is left to you. One leftover is in the summary (O5).
- **Three findings, none a soundness gap.** No execution moves across A, and the check refuses what it refused.
  - **F1:** part 6's reason ("a write sets the file's … times") is false on `xfs` for root, and route 1's "during a run" no longer covers root's changes that keep the key.
  - **F2:** "images equal byte for byte that pass the check" and `soundness.md` section 1's one "unless" claim more than a pass by the record establishes.
  - **F3:** part 6 as stated costs about +29 % on the set, not +8 %, so its acceptance's 48 is not shown to hold.
  - F1's and F2's repairs are words. F3's is the builder's and the architect's, and moves no cap.
- **No other finding.** No record is read before the rule or taken for an image that the rule refuses (§3(d)). The input and store sentence is true. The kernel's view moves nothing across A, and the census holds on both branches (§3(c)). 19.4's single-process numbers are reproduced (§3(d)). 19.5 holds, 19.6 is complete but for one nit, and 19.7 holds (§3(e)).
- **Five observations**, none holding the round: O1, `lstat` against the `unix` view; O2, the worker's output and SIGQUIT; O3, the affinity during a run; O4, which store before the parse; O5, two leftovers.
- The disposition is yours. The second opinion of round 13 (`promise-v4-second-r13.md`) follows.

## Appendix: the probes

`build/p1-r13-review/` (git-ignored), on the pinned JDK, in this container (cpus 8 and 10, a quota of 2; the host's one-minute load 3.8 to 7.9). Each `achates` process had `ACHATES_CACHE` under `build/p1-r13-review/`.

**One tool process** (`probe/cpu.py`: user plus system CPU of the child; median of 5, of 3 for `main` under `-Xint` and of 2 for `4356d2b8` under `-Xint`):
```
main  set opts (C1)   cpu median   0.150 (0.149 0.150 0.149 0.150 0.152)
main  defaults        cpu median   0.213 (0.211 0.216 0.209 0.213 0.225)
main  -Xint           cpu median   0.214 (0.214 0.217 0.212)
f1    set opts (C1)   cpu median   1.602 (1.615 1.602 1.600 1.597 1.603)
f1    defaults        cpu median   0.558 (0.532 0.547 0.582 0.560 0.558)
f1    -Xint           cpu median  59.750 (59.797 59.704)
f1p6  set opts (C1), warm store: 0.233 (first run 1.665: the miss)
(C1) = -XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData
```

**The check's parts, one fresh JVM each** (`parts/Parts6.java` on `4356d2b8`'s jars; the part's thread CPU s after the rule):
```
          rule    key (part 6, as the plan states it)   read 279,554,136 B (451 leaves)   read + SHA-256
C1        0.026   0.036  (544 paths, 264,980 chars of attributes, jar 45,762 B)   0.047   1.399
defaults  0.034   0.051                                                           0.049   0.198
-Xint     0.063   0.171                                                             -    59.403
```

**`review/M5-T2c`** (`probe/set.sh`: `run.sh .` in the copy, `ACHATES_NO_REBUILD=1`, its own scratch store; CPU of the tree by `wait4`; the probe's record log):
```
main m1-cold   cpu 18.1  wall 13.0          main m1-warm   16.9 / m1-warm2 16.8 / m1-warm3 16.7
f1p6 p1-cold   cpu 23.2  wall 16.7  40 found, 2 hashed (the first --version, defaults: 0.44 s; evidence --cache $tmp/cache, C1: 1.49 s)
f1p6 p1-warm   cpu 21.9 / p1-warm2 21.7 / p1-warm3 21.6   41 found (0.07 to 0.21 s each, mean 0.089), 1 hashed ($tmp/cache, 1.49 s)
f1p6 r1-cold   cpu 20.0  (the rule alone in every process, 19.4's form)      r1-warm2 18.6
all 272 checks ok in every run; the probe's records only in its scratch stores (none in /cache/achates)
```

**What keeps the key** (`mmap/mm.py`, a file of 8,192 bytes mapped shared and writable):
```
dir build/p1-r13-review/mmap (8:2) and /tmp (0:56), the same both times:
first write    key moved True
second write   key moved False  bytes changed True   <- same key, other bytes
after msync    key moved False; next write key moved True
```
`ksrc/` (Linux v6.14): `fs/xfs/xfs_handle.c:245` `if (!capable(CAP_SYS_ADMIN)) return -EPERM;`, `:299` `filp->f_mode |= FMODE_NOCMTIME;`. `fs/xfs/xfs_file.c:491` `return kiocb_modified(iocb);`. `fs/inode.c:2415` `if (unlikely(file->f_mode & FMODE_NOCMTIME)) return 0;`. `fs/xfs/xfs_exchrange.c:775-777` (no time update for such a file). `FS_MGTIME` in the `fs_flags` of `ext4` (`super.c:7380`), `xfs` (`xfs_super.c:2125`), `btrfs` (`super.c:2181`) and `tmpfs` (`mm/shmem.c:5349`), and not in `overlay`'s (`FS_USERNS_MOUNT`). `fs/ext4/ioctl.c:461-462` (the boot-inode swap makes the change time now).

**The `unix` view** (`mmap/Bt.java`, a file whose modification time `touch -d` set to 2001): 20 names, `creationTime` = now (the birth time; `stat` agrees), `lastModifiedTime` = 2001, no `blocks` and no `blksize` (`stat`: 8 blocks).

**The worker's pipes and affinity** (`pipes/pipes.py`, `pipes/Procs.java`; the JVM under `-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:off -XX:+DisableAttachMechanism`, `env` `LANG=C.UTF-8 TZ=UTC`):
```
row 1 -> outcome 1 = 2
sibling pid 27054 ppid 27040 wrote to /proc/27041/fd/1
row 2 -> outcome 2 = 99    (the runner reads one line for its row)
row 3 -> outcome 2 = 3
row 4 -> outcome 3 = 4      (SIGQUIT sent before row 4)
left on stdout: 97 lines; first: ['2026-10-14 14:07:19', 'Full thread dump OpenJDK 64-Bit Server VM (21.0.12.1+1-LTS mixed mode, emulated-client):']; exit 0
affinity: the process id alone set to [8]: availableProcessors 2 throughout; all 13 threads set to [8]: 2 2 2 2 2 1 1 1 1 1 1 1
```

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
