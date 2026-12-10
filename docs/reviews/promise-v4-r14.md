status: reviewed, round 14 (promise package v4 after round 14's revision at `HEAD`. The reviewer neither approves nor rejects. My round-13 F1, F2 and O1 to O5 are placed as section 20 says, and F3 is recorded as it says; leftovers of F1 and F2 remain in the summary and the plan (O1). **Two findings, both wording, neither a soundness gap; no execution moves across A.** **F1:** the new signal sentence says "a signal that ends the JVM ends the run, which is never a pass". The runner checks for each row that its worker is alive and starts another when it is not, so a signal that ends the worker between two rows ends no execution, and the run goes on and can pass (measured: a sibling's `kill -KILL` between two calls, then the next call answered on a second worker). During an activation the call ends with the runner's error, which is what the sentence means. **F2:** 20.6 item 5 states N24's obligation as removing "the record (clean the store)". Part 6 writes a record into whichever store a command keeps its results in, so any number of stores hold a record of one state (measured: ten in this worktree's `build/` now, and each later process that names one takes its record without hashing). Cleaning one store leaves the others. The promise's own words, per record, are exact. **Held:** F1's and F2's sentences in the promise; route 1 between runs; the signal clause's placement, which is v2's *Nothing outside the JVMS*; the key's attributes, the affinity and "through the paths". *A refused run's store* holds: measured on a scratch copy of `dfba59a6`, the refused run's store equals the reference path for path (directories too) and byte for byte, for both plants. No further write into that store passes, the refused run cannot reach the reference, and the sweep misses no member that I found. The decision keeps the stop's intent, and part 6's order is unchanged. 20.5 holds, 20.6 is complete but for F2 and two lists (O1, O2), and 20.7 holds. Four observations: O1, leftovers that claim more; O2, the lists of what keeps the key, with `XFS_IOC_SWAPEXT`; O3, in-process callers' records go to the test JVM's store, here the shared one; O4, the runner branch moved during this review)

# Promise package v4, round 14: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 14's revision, `26b25334`; round 13 read `e2c6e203` at `d2f9103f`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`. Every `achates` process of a probe ran with `ACHATES_CACHE` set to a fresh scratch directory under `build/p1-r14-review/`. No probe used the shared store (`/cache/achates`) or changed the installed image. Nothing on branch `M6-P1-f1` was changed: I read it at `dfba59a6`, and ran it only as a `git archive` copy under `build/`. The branch moved to `3f7ae538` during this review (O4).

Read: my round 13 (`docs/reviews/promise-v4-r13.md`). Round 14's change, word by word: `git diff 0c985558 HEAD -- docs/promise/`, which is `assumptions.md` section 5's *The controlled launch* and `soundness.md` section 1. Also `docs/notes/promise-v4-summary.md` section 20, with the round-14 marks in 18.3 and 19.4; decision "M6-P1, round 14", with its marks on round 13's items 3, 5 and 7; and `plan/M6-tasks.md`'s round-14 amendments. In the plan those are round 8's stop, route 1 where rounds 9 to 12 state it, part 4's stop, and in part 6 the projection, *Why it is sound*, *What a change between runs shows*, the plants' preamble, the new bullet *A refused run's store* and the acceptance. Then the C1 table's row, the summary table, "Order" and "Commands".

On `M6-P1-f1` at `dfba59a6`, read only:
- `JdkImage` (`checkedTool`, `checked`, `checkWithRecord`, `writableRecords`, `recordKey`), `ImageStoreOptions`, `MemoCache`, `EvidenceJvm.command`;
- `ImageRoutesTest` (its `refused` helper, its callers and `environment`) and `ImmutableRoutesTest` (`refused`, `aHomeOfLinksIsRefused`, `Parent`);
- `JvmRunner.run` and `worker`, `Worker.request`, `WorkerMain.main`, `Diff`'s method loop and its handling of a dead worker, `ConformanceCommand`'s store, and the build's test environment (`JavaModulePlugin`);
- a `git grep` of every module's tests, of the review sets and of `scripts/` for assertions on a store's files.

Linux v6.14 from `git.kernel.org`: `fs/xfs/xfs_bmap_util.c`, `fs/xfs/xfs_ioctl.c`, `fs/ext4/move_extent.c` and `fs/ext4/ioctl.c`.

Probes ran on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`) in this container: Linux 6.14, 2 processors, the worktree on `ext4` (`/dev/sda2`), a one-minute load of 8.5 at the start. All are under `build/p1-r14-review/`:
- `f1/`: `git archive` of `dfba59a6`, built with `./gradlew :frontend:cli:installDist` (36 s). For (c), and for F1 and F2.
- `c/`: the CLI plant's refused command and its reference (`--version`), each into a fresh scratch store, with `ImageRoutesTest.environment`'s variables; `cpu.py` gives the CPU of one `--version`. For (c) and F2.
- `lib/`: `Parent14`, which is `ImmutableRoutesTest.Parent`'s `home` mode and the plan's "mode that calls only the tool's check", on `dfba59a6`'s jars, with a home of links to the pinned home. For (c).
- `sig/`: `Sig14`, `JvmRunner` on `dfba59a6`'s jars, and a separate `kill -KILL` of its worker between two calls and during an activation. For (b) and F1.
- `moveext/`: `EXT4_IOC_MOVE_EXT` on two files of mine on `ext4`. For (a).
- `ksrc/`: the kernel files above. For (a).

## 1. Round 13's items, against round 14's placement

| # (round 13) | Where section 20 says it went | Checked against the text |
|---|---|---|
| **F1** (a change by root that keeps the key; route 1 "during a run") | 20.2 row 1 | **Placed, in my words.** Section 5 now reads: "a change through the file system moves the key, …; but not a change, only root's, that leaves the times as they were (on `xfs`, a write through a file that root opens by its handle sets neither time; on a kernel before Linux 6.13, a change within the same clock tick as the one before can leave them equal)". The list of what keeps the key begins "such a change by root". The record "reaches each later process that takes the record, until the key moves or the record is removed, so those routes hold between runs as well as during one". Route 1 reads "what its administrator does to the image, during a run or, where the change keeps the key of the check's record (above), between runs". The plan's *Why it is sound* is marked, and so is route 1 where rounds 9, 10, 11 and 12 state it (four places). 19.4's *Why it is sound* and decision "M6-P1, round 13", item 7, are marked too. **One leftover**, in 18.3 (O1) |
| **F2** (byte equality for every pass) | 20.2 row 2 | **Placed, in my words.** Section 5: "images that pass the check: ones that a process of the runner hashed equal to the pin and that only a route below has changed since, or ones that a record that the runner did not write lets pass". `soundness.md` section 1: "unless the store holds a record of the check that `achates` did not write, or the image changed, since a process of `achates` hashed it, by a route that `assumptions.md` section 5 leaves to the system". **Leftovers of the same class** remain in the summary and the plan (O1) |
| **F3** (the projection) | 20.1; 20.2 row 9; 20.8 | **Recorded as it says.** The plan's projection and the acceptance's "8 %" are marked, with my +28 % cold and +29 % warm and the builder's 45.67 and 43.89 CPU s raw on lane S. 19.4 is marked, and decision item 8 records it. 20.8 sets the numbers side by side and leaves the three ways to the next round. The acceptance's 48 does not move, and no cap, budget, share or limit is in question |
| **O1** (`lstat` against the `unix` view) | 20.2 row 5 | **Placed**: "every attribute that the JDK's `unix` view gives of each entry that it judges, read without following a link (its birth time among them), but the time of the last access" |
| **O2** (the worker's output; SIGQUIT) | 20.2 row 6 | **Placed**: the input "or its output", "`/proc/<pid>/fd/0` and `/proc/<pid>/fd/1`, measured", SIGQUIT's dump, and "or a line that the JVM did not write". The signal clause beside it is new text (§3(b); F1) |
| **O3** (the affinity during a run) | 20.2 row 7 | **Placed**, with my measurement |
| **O4** (which store before the parse) | 20.3; decision item 7 | **Read, measured and not changed**, as 20.3 says. The architect's probe matches picocli's default: `@`-files are expanded, so a `--no-cache` or a `--cache` written in one is seen. `mutate`'s `--memo` is not read there |
| **O5** (two leftovers of round 12's F1) | 20.2 row 8 | **Placed**: the construction sentence says "through the paths", and 18.3's paragraph is reworded and marked |
| The nit of my 3(e) (19.6 item 2) | 20.2 row 11 | **Placed**: 20.6 item 2 names "whatever tracing the system lets" |

## 2. The property

Round 14 keeps round 13's property and adds one clause, from the new plant bullet:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The evidence JVM and the tool's own JVM run the pinned JDK's image. Every process judges it again by the rule. Its bytes are hashed equal to the pin by a process of the runner, and since that hash nothing that the rule closes has changed them. What the rule does not judge, and what changes the bytes without moving the key, is left to the system for as long as a record stands, and the text says so: no more, and no less. A document that the claim is about is one that `achates extract` wrote on that image. A refused run leaves no result and no record for the image that it refused.**

F1 is about the signal sentence beside the property. F2 is about the obligation of its fifth sentence, as the person is asked to approve it.

## 3. What I attacked, and what held

### (a) F1's and F2's words

**Held in the promise.**
- *Section 5's new sentences are true.* The `xfs` case is my round-13 source reading. The tick case before Linux 6.13 is the plan's own, and 6.14's multigrain times (`FS_MGTIME` in `ext4`, `xfs`, `btrfs` and `tmpfs`) close it from 6.13 on.
- *Other changes that keep the key.* I looked for further changes of a judged file's bytes through the file system that set no time:
  - `XFS_IOC_SWAPEXT`, `xfs_fsr`'s ioctl, keeps the key. It asks for a descriptor of each file opened for reading and writing, and for no capability (`fs/xfs/xfs_ioctl.c`, lines 939 and 948). The two files must have the same size (`fs/xfs/xfs_bmap_util.c`, line 1602). Its one check of the times compares the caller's copy with the file's (line 1621). It then swaps the two files' data (line 1650) and commits (line 1711). Nothing in that file sets a time. So on `xfs`, whoever holds a read-write descriptor of a judged file can swap its bytes with another file's of the same size, and every field of the key stays. Under the rule that is root, or what the system lets. This is a member of the class that section 5 names ("a change, only root's, that leaves the times as they were"), though not one of its two examples (O2).
  - `EXT4_IOC_MOVE_EXT`, `ext4`'s online defragmentation, sets no time either (`fs/ext4/move_extent.c` has no call that does). But it keeps the bytes: it saves the original's data and writes it into the new blocks (lines 253 to 255). Measured on two files of mine on this `ext4`: two blocks moved, and the bytes and every attribute of the key stayed. So it is not a case.
- *Route 1 "between runs" is exact.* A change between runs that moves the key is hashed by the next process and refused. Only one that keeps the key reaches a later process, and that is what route 1 now names. Route 2 has no time in its words, and route 3 lies outside what is hashed.
- *F2's two sentences are exact.* Every pass is one of three kinds. In the first, this process hashed the bytes. In the second, an earlier process of the runner hashed them under the same key, and since then only a route has changed them. In the third, a record that the runner did not write let the image pass. The first two are "ones that a process of the runner hashed equal to the pin and that only a route below has changed since", and the third is the other half. `soundness.md` section 1's "unless" names both halves.
- *No sentence of the promise now claims less* than the record establishes. Sentences of the summary and the plan that still claim more are listed under O1.

### (b) The worker's output, a signal, and O1, O3, O5

- *The output and SIGQUIT sentences are true*, by my round-13 measurements (a forged row through `/proc/<pid>/fd/1`; a 97-line dump into that pipe with the attach mechanism off).
- *The signal clause moves no execution across A.* It reads: "an execution of the pinned JVM during whose activation a signal changes the JVM's state outside the JVMS is outside A by the debugger's condition". Those are *Nothing outside the JVMS*'s own words; v2 has "nothing changes … the JVM's state, outside the JVMS". The clause is limited to the pinned JVM, as the debugger and counter-file sentences are since round 11, so it asks nothing new of another JVM. A signal that the JVM itself raises in its own implementation changes its state as the JVMS allows, so the clause does not reach it. A signal of neither kind changes no execution, as 20.8 says. 20.5's account (no item, the placement by v2's words) holds.
- *"A signal that ends the JVM ends the run, which is never a pass"*: false where the signal lands between two rows (**F1**).
- *O1:* the built key is the view's (its plants generate the attributes from the view's own names), and the text now says so.
- *O3:* the affinity sentence carries my measurement as I made it ("each thread").
- *O5:* "through the paths" is exact.

### (c) *A refused run's store*

**Measured, on the scratch copy of `dfba59a6`.** Each run went into a fresh scratch store and was listed with every path (`find -printf '%y %P %s'`):

| run | exit | what the store holds |
|---|---|---|
| CLI plant: `conformance --root <copy> --jdk <jlink image> --ops jdk_math_abs_i --profile smoke` | 2, no output, `JDK_IMAGE_WRITABLE … store=S3` | `jdk-image-check/`, `jdk-image-check/32/`, and one file `jdk-image-check/32/329d8f…8c4c` of 64 bytes, the pin |
| its reference: `--version`, same launcher and environment | 0 | the same three paths; the file byte-equal |
| library plant: `Parent14 home <home of links>` (the tool's check, then the selected home) | 2, `JDK_IMAGE_WRITABLE … store=S3` | the same three paths and the same file |
| its reference: `Parent14 tool` (the tool's check only) | 0 | the same; byte-equal |

So the amended form is green on the branch for both plants. That holds whether "path for path" counts the directories or not. (Both homes are refused by S3 here, since this worktree is on an `ext4` mount of its own; the plants need only the refusal.)

**What a refused run could write and still pass: nothing in the compared store.**
- The reference has to hold exactly one file, whose bytes are the pin. So a result entry, a record for the refused home, or any other record is a path that the reference does not have, and the stores differ.
- A fault in the code that the refused run and the reference share, one that wrote more than the tool's record into every store, fails the reference's own clause, "exactly one file".
- A record for the refused home needs the pin's bytes, since a hash that differs is never written. So only the library plant can show its absence: its home of links reads the pinned files. Run the rule after the hash and the record, and that plant's store holds two records and fails. The conformance plant's `jlink` image differs from the pin, so no record of it can be written under any order. That plant shows that no result entry is written.

**A reference that the plant's own run could make equal: none.** The reference is written into a fresh store, which the refused run never names. Its one record is keyed by the tool's own state (the code that checks, the pin, the home, the attributes, the mount table, the boot), which the refused run cannot change.

**Outside the compared store.** The amended plants compare one store, as the old ones did. In these two plants nothing of the refused run's own goes elsewhere. `ConformanceCommand` keeps its results under the same choice that `ImageStoreOptions` makes for the record (`--cache`, else `ACHATES_CACHE`, else the root's default; `ConformanceCommand.java` line 167). The library plant's `JvmRunner` keeps no results. A write into another store would pass the amended plants, as it passed the old.

**The sweep.** A `git grep` of every module's tests found assertions on a store's files only in the modules that the task touches:
- `ImageRoutesTest.refused`, which nine tests call: the seven worker routes and the one-byte change, all under `--no-cache` with the tool's own check refusing, and the conformance plant;
- `ImmutableRoutesTest.refused`, called by `s11TwoStarts`, where the tool runs from the copy and refuses itself, and by `aHomeOfLinksIsRefused`;
- `HarnessTest` (lines 176, 203 and 274), `DiffTest` 346, `EvidenceJudgeTest` 358, `ExtractionMemoTest` 192, `ImageStoreOptionsTest` 25, `ImageStoreProcessTest` 29, 34 and 42, `ImageRecordTest` 177 and `MemoCacheTest` 104.

The in-process ones cannot see the record in their store (O3). No review set and no script asserts on a whole store's files: `review/M3-T6` and `review/M4-T6` look at `diff/` and `evidence/`, `review/M5-F3b-f2` at `mutation/`, and `gate.sh`'s proofs of the keys compare report rows. So the sweep misses no member that I found.

**The stop's intent is kept.** The tool's record in a refused run is what `--version` writes (measured equal). It is about the image that passed. Only a check of that image reads it, under that image's own state. Nothing from the refused run can be returned as evidence.

**Part 6's order is unchanged.** The plan's order bullet is untouched by round 14. At `dfba59a6` the code is in that order: the process's rights, the rule (`walkImage`), the key, the store opened, the record read, the hash, and the record written on equality (`JdkImage.java`, lines 117 to 249).

### (d) 20.5, 20.6 and 20.7 against the text

- **20.5 holds.** Round 14 adds no item and changes none. F1's and F2's words are about what a pass establishes and for how long. The signal clause is v2's *Nothing outside the JVMS*, limited to the pinned JVM. My F1 changes no placement.
- **20.6 is complete but for F2, and for two lists in item 5 that read as whole lists** (O1, O2). Item 4's "twenty-eight reviews" counts rounds 1 to 14, two each.
- **20.7 holds.** No round-14 wording but the bullet changes what `M6-P1-f1` builds or tests:
  - the stops' marks read the old stops by the bullet;
  - for part 4's own stop the refused image is the tool's, so nothing at all is written there, as before;
  - the tests' sentence of section 5 is unchanged;
  - the bullet is green on `dfba59a6` as measured above.

## 4. The findings

**F1 (round 14; wording, not a soundness gap). "A signal that ends the JVM ends the run, which is never a pass" is false where the signal ends the worker between two rows: the runner starts another worker, and the run goes on.**

*Where.*
- Section 5: "None of the writes changes what an execution of the JVM is; a signal that ends the JVM ends the run, which is never a pass, and …".
- 20.3's O2 ("One that ends the JVM ends the run, which is never a pass").
- 20.8 ("an end of the run, which is no pass").
- Decision "M6-P1, round 14", item 6.

*The case* (`sig/`, `dfba59a6`'s jars).
- `JvmRunner.run` asks `worker(…)` for each row (line 152). That method starts a new worker when the old one is not alive (line 219).
- A separate process sent `kill -KILL` to the worker after one call and before the next. The next call answered `{"v":"achates-value/0.1","ok":2,"post":[]}` on a second worker.
- The same holds between two rows of one call, and between the batches of a method under `--stop-at-first-mismatch`. The run that the signal fell in continues, and can pass.
- During an activation the sentence holds as meant. The same kill 0.7 s into a two-second call ended the call with `JvmRunException: the worker JVM died (exit 137)` (`Worker.java`, lines 153 to 155), which `Diff` turns into the method's error, never a pass.

*Not a soundness gap.* A signal between rows ends no execution, and each later row runs whole on a fresh JVM. Nothing moves across A, and no pass is wrong.

*Repair (wording; it changes nothing that `M6-P1-f1` builds or tests).* "a signal that ends the JVM during a call ends that call with no outcome, which is never a pass (between two calls it ends no execution, and the runner starts another worker)". 20.3, 20.8 and the decision item the same.

**F2 (round 14; the list that the person approves, not the promise). N24's obligation in 20.6 item 5 names one record and one store, while each store that a command names holds its own record of the same state.**

*Where.*
- 20.6 item 5: "the machine must let nothing change the image's bytes without moving the key; or whoever makes such a change must remove the record (clean the store), so that the next process reads the bytes again".
- 20.3's N24 ("or whoever makes such a change removes the record").
- Decision "M6-P1, round 14", item 3.
- The plan's round-14 mark in *What a change between runs shows* ("or removing the record after one").

*The case.* Part 6 keeps the record "in the store that the command keeps its results in": its `--cache`, else `ACHATES_CACHE`, else the checkout's or the working directory's default.
- Every process that hashes writes one into the store that it names, so one state of the image has a record in as many stores as were used.
- Measured: ten stores in this worktree's `build/` hold one now: round 13's second opinion's probe stores and mine. In each, the record is the same file at the same path.
- Each later process that names one of them takes its record without hashing: `--version` cost 0.284 and 0.286 CPU s on two stores that held one, against 1.714 on a fresh store (and 0.283 on that store the second time).
- So after a change that keeps the key, removing the record from one store ("clean the store") leaves every other store's record. The next process that names one of those stores takes the changed bytes as checked.
- On these machines stores are many and the users' own: the shared one, each checkout's `.achates-cache`, the scratch stores that tests and probes keep under `build/`, and any directory that a `--cache` names.

*The promise's words are exact.* Section 5 says "each later process that takes the record, until the key moves or the record is removed", which reads per record.

*Repair (wording).* "or whoever makes such a change must remove every record of that state, in every store that holds one (the shared store, each checkout's and working directory's default, and every directory that a command named with `--cache`), so that the next process, whichever store it names, reads the bytes again". 20.3, the decision item and the plan's mark the same. Since any directory of a user can be a store, item 5 might also say that the first form, a machine that changes no bytes without moving the key, is the one that an administrator can keep.

## 5. The observations (none holding the round; for the person and the builder)

- **O1. Sentences in the summary and the plan that still claim more than a pass establishes** (leftovers of my round-13 F1 and F2).
  - *18.3's "Left to the system".* It says "what root does to the image during a run", and then, in bold, "So the check holds where the system lets the user through none of these, and the text claims nothing more". It is not marked for round 14's route 1, yet 20.6 item 5 cites 18.3 for "What the check does not establish". Item 5 itself says "between runs", so nothing approved is short.
  - *20.3's F2 bullet* says that a pass establishes "a key equal to one under which a process of the runner once hashed the bytes equal to the pin". A planted record establishes no such thing. Its next sentence and the text are exact.
  - *The plan's* Why it is sound: "So a later process takes as checked only bytes that … a process of the runner hashed equal to the pin". That holds only of records that the runner wrote. The next bullet (*What it adds, and says*) makes the exception.
  - *"For an image that root installed"* (20.6 item 5; decision "M6-P1, round 13", item 7) and the plan's "such an image is root's, so this needs both an install by root and a write to the store that is not the runner's". On a root that the rule accepts and whose store rests on bytes that the user writes (route 2: the `ext4` root on a loop device whose file is the user's), the user can make an image that passes the rule without root, and plant its record. Item 5 names route 2's power elsewhere, so nothing is hidden from the person; the parenthetical narrows.
- **O2. The lists of what keeps the key.** Section 5's parenthetical gives two examples of a class ("a change, only root's, that leaves the times as they were"). 20.6 item 5's "(by root: on `xfs` a write through a file that it opens by its handle, two changes within one clock tick …, a write through a mapping held from before, the clock set back; or …)" reads as the whole list. A further member on `xfs` needs no capability, only a read-write descriptor: `XFS_IOC_SWAPEXT` (§3(a); source only, since this container has no `xfs`). Also, section 5's "only root's" is narrower than its own first clause, "only root, or what the system lets write beyond the owners and the modes". A write descriptor that the system leaves to a user's process makes the same changes. "For example" in item 5, and "only root's, or what the system lets", would be exact.
- **O3. In-process callers send the record to the test JVM's store.** `JdkImage` picks its record store once per JVM, from that JVM's environment (its static initializer); only `Main` sets it again. So in a module test, an in-process caller's tool record goes to the test JVM's `ACHATES_CACHE`. No module's test task sets that (`JavaModulePlugin` sets `ACHATES_DEEP_RECORD` only), so in these containers it is the shared store. The shared store holds three such records, written today between 14:56 and 15:04 UTC by the runner branch's code. I cannot tell whether the hook's `make t0`, which may write there, or module tests wrote them.
  - For the sweep: every in-process assertion on a test's own store (`HarnessTest`, `DiffTest`, `EvidenceJudgeTest`, `ExtractionMemoTest`) is of the kind where the record cannot reach that store, for this reason.
  - For the runner task's reviewer step: module tests write the tool's record into the shared store, where the briefs ask every `achates` run of a test to use a scratch one. The records are authentic, and nothing in them is wrong.
- **O4. The runner branch moved during this review.** `3f7ae538` (15:00:02 UTC, "M6: jvmrun: name the tool record in refused-store plants") is the builder's round-14 line. I read `dfba59a6`, as the brief says, and nothing of `3f7ae538` but its list of files. Its reviewer step on lane L reads it.

## 6. For the person

- **My round-13 items are placed** as section 20 says (§1): F1 and F2 in my words, O1 to O3 and O5 placed, O4 read and measured, and F3 recorded with the 48 unchanged. Leftovers of F1 and F2 remain in the summary and the plan (O1).
- **Two findings, both wording.** No execution moves across A, and the check refuses what it refused.
  - **F1:** the new signal sentence says that a signal that ends the JVM ends the run. Between two rows it ends no execution, and the runner goes on with another worker (measured).
  - **F2:** item 5's obligation for a record's life says "remove the record (clean the store)". Each store that a command names holds its own record of the same state (measured: ten here), so the obligation must cover every store.
  - Both repairs are words, and neither changes what `M6-P1-f1` builds or tests.
- **No other finding.**
  - F1's and F2's sentences in the promise are exact, and route 1 between runs is exact (§3(a)).
  - The signal clause is v2's words and moves no execution (§3(b)).
  - *A refused run's store* holds. It is green on `dfba59a6` for both plants, no further write into the store passes it, the refused run cannot reach its reference, and the sweep misses no member that I found. The decision keeps the stop's intent, and part 6's order is unchanged (§3(c)).
  - 20.5 holds, 20.6 is complete but for F2 and two lists, and 20.7 holds (§3(d)).
- **Four observations**, none holding the round: O1, leftovers that claim more; O2, the lists of what keeps the key; O3, in-process records go to the test JVM's store; O4, the runner branch moved.
- The disposition is yours. The second opinion of round 14 (`promise-v4-second-r14.md`) follows.

## Appendix: the probes

`build/p1-r14-review/` (git-ignored), on the pinned JDK, in this container (2 processors; the worktree on `ext4` `/dev/sda2`; the one-minute load 8.5 at the start). Each `achates` process had a fresh `ACHATES_CACHE` under `build/p1-r14-review/`.

**The refused run's store and its reference** (`c/run.sh`: `env -i PATH HOME JAVA_HOME=/opt/java/openjdk LANG=C.UTF-8 TZ=UTC ACHATES_NO_REBUILD=1 ACHATES_CACHE=<fresh>` in the copy; the `jlink` image built as `ImageRoutesTest.setup` builds it):
```
refused   exit 2 out=0B err=JDK_IMAGE_WRITABLE home=…/c/image entry=store=S3 mount=/home/wenye/projects/codetrans/achates type=ext4
reference exit 0 out=14B
store-refused and store-reference, each:
  d  4096 | d jdk-image-check 4096 | d jdk-image-check/32 4096
  f jdk-image-check/32/329d8f31ec871a01e0e8e9ada8cc739ee1775d17b956030f58c92a0357588c4c 64
records byte-equal; the record = f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e = versions.toml [java] image
lib/ (Parent14 on dfba59a6's jars, -Xmx512m -XX:TieredStopAtLevel=1 -XX:+UseSerialGC):
  home exit 2 JDK_IMAGE_WRITABLE home=…/lib/links-home entry=store=S3 …   tool exit 0
  store-home and store-tool: the same three paths and the same file; byte-equal
```

**One store each** (`c/cpu.py`: user plus system CPU of one `--version` under the set's options `-XX:ActiveProcessorCount=1 -XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData`):
```
c/store-reference   cpu 0.286 s   (holds a record: taken)
c/store-refused     cpu 0.284 s   (holds a record: taken)
c/store-fresh1      cpu 1.714 s   (fresh: hashed, record written)
c/store-fresh1      cpu 0.283 s   (taken)
stores under this worktree's build/ holding a record: 10 (4 of round 13's second opinion, 6 of this review)
```

**A signal between two calls and during one** (`sig/Sig14.java`; `p.K#inc(I)I`, and `p.K#slow(I)I`, which spins two seconds; `kill -KILL` from a separate process):
```
between calls:
  call 1 inc: [{"v":"achates-value/0.1","ok":2,"post":[]}] workers=1
  sibling: kill -KILL 2952 -> 0
  call 2 inc: [{"v":"achates-value/0.1","ok":2,"post":[]}] workers=2
during an activation:
  sibling: kill -KILL 2983 -> 0
  call slow: JvmRunException: the worker JVM died (exit 137); the method may have called System.exit
  next call inc: [{"v":"achates-value/0.1","ok":2,"post":[]}] workers=2
```

**`EXT4_IOC_MOVE_EXT`** (`moveext/mx.py`, two files of 8,192 bytes of mine, `A…` and `B…`, on `ext4` `/dev/sda2`):
```
ioctl ok, moved_len 2
bytes before b'AAAA' after b'AAAA' changed False
dev, ino, mode, nlink, uid, gid, size, mtime_ns, ctime_ns, btime: all the same
```

`ksrc/` (Linux v6.14): `fs/xfs/xfs_ioctl.c:939,948` (`FMODE_WRITE` and `FMODE_READ` on both descriptors, no capability), `:1307` (`case XFS_IOC_SWAPEXT`). `fs/xfs/xfs_bmap_util.c:1602` (both sizes equal the length), `:1621` (the caller's copy of the times compared with the file's), `:1650` (`xfs_swap_extent_forks`), `:1711` (commit); no `ichgtime`, `set_ctime`, `set_mtime` or `file_modified` in the file. `fs/ext4/move_extent.c:253-255` ("Save the data in original inode blocks … write out the saved data in new original inode blocks"); no time set in the file. `fs/ext4/ioctl.c:1335-1348` (read and write on the original, write on the donor).

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
