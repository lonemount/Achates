status: reviewed, round 15 (promise package v4 after round 15's revision at `634e31d0`. The reviewer neither approves nor rejects. My round-14 F1, F2 and O1 to O4 are placed or routed as section 21 says. **Five findings, all wording, none a soundness gap; no execution moves across A.** **F1, in the promise:** the new signal sentence says that a signal that ends the JVM during a call "ends that call with no outcome, which is never a pass". It is false where the signal lands while the worker writes the line of a heap-checked call, after the outcome and the tab and before the monitor's findings. The runner then takes the outcome with no findings, so the differential run can pass the row, and it stores the result for later runs (measured). **F2 to F5 are in the list 21.4.** F2: four items claim more than the text. C2 and D1 drop the exceptions that B8 keeps ("but as C5 says"). C5's "two things" leaves out a change during a run that moves the key, which the text's new "unless" covers. B5's "exactly when" drops two conditions of the second way. F3: B8 claims less: it says that a document written by an Achates from before the check "has no claim", while the text excludes only documents written on another JVM. F4: A3 and B11 narrow v2 for methods accepted today, but neither is marked "Corrects v2", and B0's qualification does not reach A3. F5: three statements that are new in v4 have no item, among them "A node rests on the lifter alone … for a user's method nothing does". **Held:** the key sentence ("by root or by what the system lets", `XFS_IOC_SWAPEXT`) and the changed-image "unless"; the rest of 21.4 against the text, 20.5 and 20.6; 21.5; and 21.6 (round 15's wording changes nothing that the runner task builds or tests). Three observations: O1, the caller's resource limits and affinity reach the worker (measured); O2, my round-14 list of stores leaves out `ACHATES_CACHE`; O3, the runner branch moved)

# Promise package v4, round 15: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 15's revision, `634e31d0`; round 14 read `26b25334` at `0e1bd6c0`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

Every `achates` process of a probe ran with `ACHATES_CACHE` set to a scratch directory under `build/p1-r15-review/`. No probe used the shared store or changed the installed image. Nothing on branch `M6-P1-f1` was changed. I read it at `39788278` and ran it only as a `git archive` copy under `build/`. The branch has since moved to `489874c4`, where its reviewer step's verdict is written (O3).

**Read:**
- my round 14 (`docs/reviews/promise-v4-r14.md`);
- round 15's change, word by word: `git diff 56245b50 HEAD -- docs/promise/`, which is three sentences of `assumptions.md` section 5;
- `docs/notes/promise-v4-summary.md` section 21, the list 21.4 above all, and round 15's marks in 18.3, 19.4, 20.3, 20.5, 20.6 and 20.8;
- decision "M6-P1, round 15", with its marks on round 13's item 7 and round 14's items 3, 6 and 9;
- the plan's round-15 marks in part 6: *Why it is sound* twice, *What it adds*, *What a change between runs shows*, and *A refused run's store* twice;
- for 21.4, the text that it shortens: `assumptions.md` sections 1, 3, 5 and 6, `soundness.md` sections 1, 4, 5, 6.1 and 7, and `same-behavior.md` section 2; and `git diff main...M6-P1 -- docs/promise/` for what v4 adds.

**Read on `M6-P1-f1` at `39788278`, not changed:**
- `Worker` (`pump`, `request`), `WorkerMain.main` and `call`, `JvmRunner.run` and `worker`;
- `Diff`'s row loop, `Sides.Real.jvm`;
- `BatchProcess` (`run`, `attempt`, `MAX_FAILURES`), `Harness`'s JVM batches;
- `JdkImage.checked`, `MemoCache`'s default directory;
- the commands' first checks of the evidence's home (`DiffCommand`, `EvidenceCommand`, `ConformanceCommand`);
- the census note's "Round 14" sweep (`docs/notes/m6-p1-f1-launchers.md`);
- a `git grep` of the harness's main sources for reads of the processors or the memory.

Linux v6.14's `fs/xfs/xfs_ioctl.c` and `fs/xfs/xfs_bmap_util.c` again, from my round-14 copy.

**Probes** ran on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`) in this container: Linux 6.14, 2 processors (affinity {8, 10}), the worktree on `ext4` (`/dev/sda2`), and a one-minute load of 0.3 at the end. All are under `build/p1-r15-review/`:
- `f1/`: `git archive` of `39788278`, built with `./gradlew :frontend:cli:installDist` (37 s). Its product code is `dfba59a6`'s, which round 14 read: only two test files and notes differ.
- `cut/`: `Cut15`, a heap-checked call of `JvmRunner` on the copy's jars, and `run.sh`, which stops the runner, kills the worker and lets the runner go on. For F1.
- `cut/limits.sh`: the worker that the runner starts under a shell with lowered limits and one processor. For O1.

## 1. Round 14's items, against round 15's placement

| # (round 14) | Where section 21 says it went | Checked against the text |
|---|---|---|
| **F1** (a signal between two calls) | 21.2 row 1 | **Placed, in my words, with the runner's two records added.** Section 5: "A signal that ends the JVM during a call ends that call with no outcome, which is never a pass (the differential run records an error for the method, a conformance batch a crash), and the runner starts another JVM for the calls after it; one that ends the worker between two calls ends no execution." The marks are in 20.3's O2, 20.8 and round 14's item 6, and the list has it as 21.4 item C12. I checked the conformance half against `BatchProcess`: a crash row for the row in progress, then a new process for the rows after it. But the sentence is false at one boundary of a call (**F1** of this round) |
| **F2** (every store) | 21.2 row 2 | **Placed, in my words**, in 21.4 item C6, the plan's *What a change between runs shows*, 20.3's F1 and N24, and round 14's item 3. My own list of stores leaves one kind out (O2) |
| **O1** (leftovers that claim more) | 21.2 rows 3 and 4 | **Placed**, everywhere that I listed: 18.3's route 1 and its bold sentence; 20.3's F2 bullet; the plan's *Why it is sound* ("So, by a record that the runner wrote, …"); and "for an image that root installed". That last one is now "root's, or one that a route of section 5 lets the user make (route 2: …)" in the plan's *What it adds*, 19.4 and round 13's item 7, and 20.6 is marked as superseded. The list's new short forms carry new leftovers of the same class (**F2**) |
| **O2** (the lists of what keeps the key) | 21.2 row 5 | **Placed.** Section 5 has "by root or by what the system lets write beyond the owners and the modes", "for example", and `XFS_IOC_SWAPEXT`, and the plan's *Why it is sound* is marked the same. 21.4 item C6 has "for example" (§3(a)) |
| **O3** (in-process records go to the test JVM's store) | 21.3; 21.8, routed | **Routed as it says**: to the runner task's reviewer step, else to the operator at that task's merge. That step's verdict is now on the branch (O3) |
| **O4** (the branch moved) | 21.3 | Nothing to change |

## 2. The property

Round 15 keeps round 14's property and changes no clause of it:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The evidence JVM and the tool's own JVM run the pinned JDK's image. Every process judges it again by the rule. Its bytes are hashed equal to the pin by a process of the runner, and since that hash nothing that the rule closes has changed them. What the rule does not judge, and what changes the bytes without moving the key, is left to the system for as long as a record stands, and the text says so: no more, and no less. A document that the claim is about is one that `achates extract` wrote on that image. A refused run leaves no result and no record for the image that it refused.**

For the list that the person approves:

> **Each item of 21.4 says what the text says, no more and no less. It keeps every qualification that limits its scope, and it is marked "Corrects v2" exactly when it changes what v2 says about the methods that Achates accepts today.**

## 3. What I attacked, and what held

### (a) The three sentences of section 5

**What keeps the key: holds.**
- *The class.* "By root or by what the system lets write beyond the owners and the modes" is the sentence's own first clause ("Under the rule only root, or what the system lets write beyond the owners and the modes, changes a judged entry"). So the class now matches the rule.
- *`XFS_IOC_SWAPEXT`*, read again in Linux v6.14:
  - `xfs_ioc_swapext` (`fs/xfs/xfs_ioctl.c`, lines 929 to 981) asks only this of the call: a descriptor of each file, open for reading and writing and not for appending; neither file a swap file; both files of `xfs`, on one file system, and not one inode. It asks for no capability.
  - The dispatch (line 1307) adds only `mnt_want_write_file`.
  - `xfs_swap_extents` compares the caller's copy of the change and modification times with the file's (`fs/xfs/xfs_bmap_util.c`, lines 1621 to 1632) and sets neither.
  - "Asks only for a descriptor of each" is exact as a statement of the rights that it needs. Under the rule, a descriptor of a judged file open for writing is root's, or one that the system lets the user hold.
- *The list after the class.* It now reads "such a change; a write through a writable mapping made earlier, or with the clock set back; …". Dropping "by what the system lets" from the mapping and the clock narrows nothing: each item is a member of the class, and each is placed in a route.
- *No execution moves across A.* The sentence says what a pass of the check establishes, not what A is.

**The changed-image example's "unless": holds.**
- The two exceptions are `soundness.md` section 1's: a record that the runner did not write, and a change by a route since a process of the runner hashed the image.
- "A route below changed it" has no limit to changes that keep the key, which is right. It covers a change during a run as well, since a process checks each home only once (`JdkImage.checked`, which keeps each checked home in `CHECKED`, lines 109 and 126). That is the reading that F2 holds C5 to.
- An image whose bytes differ only in its class-data-sharing archives passes the check, so it is not one of "other bytes" in the sense of the example. The evidence's JVMs do not open an archive, and `soundness.md` section 1 says that the tool's JVM "may map the image's default archive".
- *No execution moves across A.* The sentence says which images the runner can start, and the claim is about documents that were written on the pinned JDK.

**The signal sentence: true but at one boundary.**
- *Between two calls* it ends no execution, as round 14 measured.
- *During an activation* the call ends with the runner's error, as round 14 measured. A kill that cuts the worker's line inside the outcome ends it the same way: the line is not canonical, and `JvmRunner` throws (measured below), which `Diff` records as the method's error.
- *A kill that cuts the line after the outcome's tab* leaves an outcome with no findings, which can pass (**F1**).
- The clause on the JVM's state is unchanged (v2's *Nothing outside the JVMS*, of the pinned JVM).
- *No execution moves across A*, F1 included: what F1 changes is what the evidence records.

### (b) The list 21.4

**Every item of 20.6 has a place in 21.4:**
- item 1 → B10 with B5, B11, and B8 with C2 and D1;
- item 2, round by round → C1 to C4, C8 to C12, C14, C15 and B12, and its options → C16;
- item 3 → B0, B9 and C13;
- item 4 → D5;
- item 5 → D1, C3 to C12 and C2;
- items 6 and 7 → D4 and D3.

20.5's eight items are B1 to B8, with the qualification as B0.

**Held against the text:**
- A1, A2, B1 to B4, B6, B7, B10 and B12; and the "Corrects v2" marks on B1 to B8, which match 20.5's eight items (B5 in both directions).
- C3, C4, C7, C9, C10, C11 and C13; C6 (my F2), but for O2; and C1, but for O1.
- C8's "the check holds only where …", which states a necessary condition, so it claims nothing more.
- C15. As far as the census and the code show, every command checks the evidence's home before it writes a store entry. `DiffCommand` checks at line 151 ("stop before extraction or generated units can write any store entry"), `EvidenceCommand` at line 125, `conformance --jdk` at line 129, and `jvm-run` before it reads or writes its store (`JvmRunner.run`, line 139). C15 says what the two plants check.
- C16, against 20.6 item 2's options; and D2 to D5. D5's thirty is rounds 1 to 15, two reviews each. D4 names the items that are marked as chosen under the person's instruction.
- MemoCache's default directory is `.achates-cache` (`MemoCache.DEFAULT_DIR`), as C6 says.

**What does not hold:**
- Four items claim more than the text (**F2**: C2, D1, C5, B5). C12's first sentence also counts the signal among the writes that change "not an execution", which its own last clause contradicts.
- B8 claims less (**F3**).
- Two items lack the mark "Corrects v2", and B0's reach stops short of A3 (**F4**).
- Three statements of the text have no item (**F5**).

**21.5 holds.** Round 15 adds no item to 20.5 and changes none. F4 is about 21.4's marks, not 20.5's count:
- A3's narrowing is round 3's, the person's own sentence for part (b), outside 20.5's rounds 4 to 14. Section 2 and 9.2 state it.
- B11's case is within 20.5's item 2, but 21.4's B2 hands it to B11.

### (c) The runner task

**21.6 holds. Round 15's wording changes nothing that `M6-P1-f1` builds or tests.**
- *The plan's marks are wording.* *Why it is sound* ("by a record that the runner wrote") and *What it adds* say what a record establishes. *What a change between runs shows* names every store. *A refused run's store* says "left", and its plants compare the store's final contents, as they did.
- *The sweep's new sentence* is the classification that the census note already makes since `3f7ae538` ("Round 14"; at `39788278`, lines 1411 to 1423: each test of a run that passes, or of a store that no image check writes, "No", its code kept).
- *The signal sentence's conformance half matches `BatchProcess`*, until the batch's fourth failure (F1, last paragraph).
- *The tests' sentence of section 5 is unchanged.*
- *21.6's numbers match the branch.* The gate on `c7749957` recorded at `39788278` has every check row ok and `review/M5-T2c` at 26.7 judged CPU s against 48 (`STATUS.md` line 3; the gate table's row 93).

F1's repair in words changes nothing that the runner task builds or tests. Its repair in code would change the runner task (F1, *Repair*).

## 4. The findings

**F1 (round 15; the promise, wording, not a soundness gap). "A signal that ends the JVM during a call ends that call with no outcome, which is never a pass" is false where the signal ends the worker while it writes the line of a heap-checked call, after the outcome and the tab and before the monitor's findings. The runner takes the outcome with no findings. The differential run can pass that row, and the runner stores the result, which later runs take.**

*Where.*
- Section 5, the new sentence.
- 21.4 item C12 ("ends that call with no outcome, never a pass"), and item C14 ("a killed worker …, which is recorded as a test that does not pass, never as a pass"). The container's out-of-memory killer is such a signal.
- 21.3's F1 and N27 bullet, decision "M6-P1, round 15", item 1, and the marks in 20.3's O2 and 20.8.

*How the line is written and read* (`39788278`).
- Every call of the differential run is heap-checked (`Sides.Real.jvm`, line 130).
- The worker answers a checked call with the outcome, and then a tab and the findings when there are any (`WorkerMain.call`). It prints the line and flushes it (lines 69 and 70). A line longer than the pipe holds goes in pieces: the worker waits on a full pipe until the runner reads.
- The runner's reader takes lines with `BufferedReader.readLine` (`Worker.pump`, line 62). That method returns what is left at the end of the stream as a line, newline or not.
- `JvmRunner.run` splits the reply at its first tab (line 161) and keeps what follows as the findings, so `outcome<TAB>` gives findings "". The outcome is canonical, so it is taken, and it is an `Ok`, so it is storable (line 165): the result goes into the store (lines 169 and 170).
- `Diff` passes a row when the two sides agree and the findings are empty (line 292).

*Measured* (`cut/`). The method `p.K.big([IIII)[I` spins, writes its unwritten parameter `a[0]` (the monitor's rule 4), and returns `n` ints. With `n` = 32,746, the outcome line is 65,535 bytes, so the outcome and its tab are 65,536 bytes, which is the pipe's whole capacity here. Four runs:

| run | what the runner recorded |
|---|---|
| uninterrupted | the outcome, and `rule 4: arg0[0] is 7 and was 0, and the summary says arg0 is not written` |
| the runner stopped (`kill -STOP`), then continued, with no kill | the same |
| the runner stopped; the worker's line filled the pipe; a sibling's `kill -KILL` of the worker; the runner continued | **the same outcome, findings `[]`** |
| the same into a fresh result store (`MemoCache`), then a later run of the same call | **`cached: true`, findings `[]`, no worker started**. The control's store returned its finding |

A kill whose cut falls inside the outcome (`n` = 32,760) ended the call with `JvmRunException: the worker wrote a line that is not an outcome …`, which is what the sentence says. The stop only fixes the moment: a stopped runner reads nothing, so the worker waits on a full pipe that holds exactly the outcome and its tab. Without it, the cut needs the signal between two writes of one line. A runner that reads slowly on a loaded host widens that window, since the worker then waits on a full pipe, as here.

*Which call.* The runner's call has not ended: it has no line yet. 21.3 sorts a kill as one "while it runs a call" or one "while it waits between two calls", and a worker that is writing its line is not waiting. If "call" is read instead as the method's call, which ended at its return, then the sentence's other half ("ends no execution") is true, but nothing in the sentence covers the cut. Either way, the record is a pass that the whole line fails.

*Not a soundness gap.*
- The claim does not rest on the evidence. Section 5 says so of a line and of a stored result ("changes what the evidence records for an accepted method, which the claim does not rest on").
- A cut line is "a line that the JVM did not write", in section 5's words.
- What it hides is the monitor's finding on an accepted method. A finding there would show a mistake of the checker, so the row should not pass.

*Repair.* Either form works:
- **(i) Words**, which change nothing that `M6-P1-f1` builds or tests: "… ends that call with no outcome, which is never a pass (…), but where it falls while the worker writes the line of a call under the heap-shape monitor, after the outcome and the tab before the monitor's findings: the runner then takes the outcome without them, a line that the JVM did not write (above), which the differential run can pass and store". The same in C12, C14, 21.3 and the decision item.
- **(ii) Code** (the runner task's, a change that it builds and tests): the runner takes a line only when its newline came, in `Worker.pump` and in `BatchProcess`'s reader. A cut line then ends the call with the runner's error, and the sentence stands. That changes `M6-P1-f1` after its gate. The choice is the person's.

*Two smaller points in the same sentence* (read from the code; both are never a pass):
- "The runner starts another JVM for the calls after it" holds for a conformance batch only until its fourth failure. After that (`BatchProcess.MAX_FAILURES` = 3, line 33), the rest are "not run" (line 130).
- A differential run under `--stop-at-first-mismatch` starts no further method after an error.

**F2 (round 15; the list 21.4, wording). Four short forms claim more than the text.**
- **C2:** "In practice only the pinned JDK runs, another image runs only after a person adds its hash." Under section 5's new "unless" and `soundness.md` section 1, a record that `achates` did not write lets another image run with no hash added, one that passes C3. A change by a route since the hash lets changed bytes run. B8 keeps the exceptions ("but as C5 says"); C2 does not.
- **D1:** "From then on `achates` refuses to extract, or to start an evidence JVM, on any image but the pinned one installed as C3 says." The same. In 20.6 item 5 the next sentence gave the exceptions; in 21.4 they are in C5, which D1 does not name.
- **C5:** "So two things can make `achates` take another image as the pinned one: a record that it did not write (C7), or a change since the hash that keeps the key (C6)." The text's second thing is any change by a route since a process hashed the image ("or a route below changed it since a process of the runner hashed it"; `soundness.md` section 1: "or the image changed, since a process of `achates` hashed it, by a route that …"). A process checks each home once (`JdkImage.checked`, lines 109 and 126; section 5: "before it starts the first of them"), and starts later JVMs from what is there then. So route 1's change during a run reaches that process whether or not it moves the key. C8 names the route, so the obligations are whole; C5's count is not.
- **B5:** "an execution is inside A exactly when … or this JVM's classes are the pinned ones by content, its steps mean what the JVMS for SE 21 says, and the other standing conditions hold on this execution". The text's second way also asks for two more things (*Another JVM*, *The second way*). The first: "where that JVMS leaves the JVM a choice, this JVM makes one that the pinned JVM can make". The second: `soundness.md` section 5, item 2's condition, which the text names beside the standing conditions, not among them ("The standing conditions but this bullet, and the condition that `soundness.md` section 5, item 2 states"). That item is A3. Two conditions dropped from an "exactly when" is the unsafe direction for a reader of the list alone. 20.5's item 5 had the same short form.
- *And C12's first sentence* counts the signal among what changes "not an execution", and its last clause then places a signal that changes the JVM's state outside A. The text keeps the two apart: "None of the writes changes what an execution of the JVM is", and the signal follows.

*Repair (wording).*
- C2 and D1: "but as C5 says".
- C5: "a record that it did not write (C7), or a change by a route since a process of `achates` hashed the image: one that keeps the key, which later processes take with the record (C6), or any change during the run of the process that hashed it (C8)".
- B5: add "where the JVMS leaves a choice, one that the pinned JVM can make", and A3's condition.
- C12: "… or write the store, which changes what the evidence records …; a signal: …".

**F3 (round 15; the list 21.4, wording, the safe direction). B8's "In practice a document extracted on another JDK, or by an Achates from before that check, has no claim" claims less than the text.**
- `soundness.md` section 1 makes the claim about "a document that `achates extract` wrote running on the pinned JDK", and says: "A document written on another JVM (by a build of Achates from before that check, say) is not one that the claim is about". The parenthetical gives a way in which a document can come to be written on another JVM. It does not exclude a document that such a build wrote on the pinned JDK, which is one that the claim is about. Nothing in a document shows which JVM wrote it, which is the text's next words.
- As worded, B8 tells the person that the approval takes the claim away from every document written before the runner task. That is not what the text says, and it is not what the person approves.

*Repair:* "a document extracted on another JDK (by an Achates from before that check, say) has no claim, and nothing in a document shows which JVM wrote it".

**F4 (round 15; the list 21.4, its marks). A3 and B11 change what v2 says about methods that Achates accepts today, in the narrower direction, and neither is marked "Corrects v2". B0's qualification does not reach A3.**

21.4's own rule: "**Corrects v2** marks an item that changes what the promise that you approved on 2026-10-05 says about the methods that Achates accepts today."
- **A3** is marked only "*New*". The summary's own section 2 says: "*Your sentence for part (b)* takes out of A executions that v2 covers. These are executions of a Kotlin build's method, the intrinsics' callers among them, in a JVM that runs another version of the library". 9.2 measured it: its items 2 and 3 (another version or a patched copy of the library; a class that the program, an agent or an option defined in one of its packages). (C) gave back item 1 only. Those are methods accepted today (M3's no-op intrinsics), and the merge extracts their documents again (D1).
- **B11** is not marked. v2 has no condition on how a platform class was made. v4 puts outside A an execution that depends on a class that a re-dumped default archive generated, and on this project's image a run takes four such classes (14.3). B2 says "a generated class from a default archive dumped again is B11's", so B2's mark no longer covers it.
- **B0** reaches "each 'outside A' below". A3's "outside A" is above, and on another JVM the first way asks A3's condition of the pinned execution only (*Another JVM*, *The first way*: "The standing conditions, and the condition that `soundness.md` section 5, item 2 states, are conditions on that execution of the pinned JVM").
- B9 ("B1 to B8 apply to every method that Achates accepts …; If you decline, … none of B lands") then reads as if the A group touched only M6's new rows.

*Repair (wording):*
- A3: "*New*, and **corrects v2, narrower**, for a Kotlin build's methods accepted today (9.2, items 2 and 3)".
- B11: "**Corrects v2, narrower** (with B2)".
- B0: "each 'outside A' of A3 and below".

**F5 (round 15; the list 21.4, completeness). Three statements that are new in v4, and that the person confirms with the text, have no item.**
- **`soundness.md` section 6.1, "A node rests on the lifter alone"**: "A class that the lifter marks as a node and that is not one is a mistake of trusted code …. For the project's own programs the golden IR and the verdicts of the fixtures that hold a closed hierarchy check it; for a user's method nothing does." A1's row rests on it, and A1 says nothing of it.
- **`assumptions.md` section 6, *Module access*:** what a module reads, exports or opens is not a condition of A (measured). 20.5 counts it among the "Not changes".
- **`assumptions.md` section 1, *As the JVM's class loaders read it*:** Achates reads every element of the class path as the pinned JVM's loaders do, or stops, but checks no jar's signature and no package's seal. A3's condition rests on it: `soundness.md` section 5, item 2 cites it for "each class that the pinned JVM's class loaders define from that class path, they define from a class file that Achates read".

The introduction says "Complete: you need no earlier list to read it". None of the earlier lists had these either, so 21.4 is complete against them, but not against the text. *Repair:* one item each, or a sentence in A1 for the first.

## 5. The observations (none holding the round; for the person and the builder)

- **O1. "Nothing in a user's shell", and what does reach the worker.** C1 says: "In practice nothing in a user's shell changes what the evidence runs."
  - *What reaches the worker.* The shell's CPU affinity reaches the worker, as section 5 says. So do its resource limits, which section 5 does not name. Measured (`cut/limits.sh`): a shell with `ulimit -s 4096`, `ulimit -n 4000` and `taskset -c 8` gave the worker JVM a 4 MiB stack limit, 4,000 open files and affinity {8}. The caller had 8 MiB, 524,288 and {8, 10}.
  - *What section 5's list leaves out.* Its list of what sets "the processors and the memory that it may use" ("the caller's CPU affinity and the container's limits") leaves out the caller's own limits. `ulimit -v` is one of them, and `BatchProcess` leaves it as it is for the JVM side ("a limit it may not set is left as it is"; `NO_ADDRESS_SPACE_LIMIT`).
  - *What I found them to do.* None of these changed a compared value of a completed execution: a low limit keeps a call from completing (a class not found, a JVM that does not start), which is C14's class.
  - *C14's harness clause.* C14's "nor any code of the harness in an evidence JVM, reads it" is not in the text. A `git grep` of the harness's main sources (`jvmrun`, `conformance`, `verify`, `value`) finds no read of the processors or the memory, so it is true of the harness's own code.
- **O2. My round-14 list of stores leaves one kind out.** C6, the plan's *What a change between runs shows* and decision "M6-P1, round 15", item 2 name "the shared store, each checkout's or working directory's `.achates-cache`, every directory that a command named with `--cache`". That was my round-14 repair's wording. It leaves out a directory that `ACHATES_CACHE` names other than the shared store: a user's own, or a test JVM's (my round-14 O3). "Every store that holds one" is exact, and decides.
- **O3. The runner branch moved.** `M6-P1-f1` is now at `489874c4`, where its reviewer step's verdict is written ("status: approved"). I read `39788278`, as the brief says. Of `489874c4` I read only that verdict's status line and a `grep` of it for the test JVM's store, which found nothing. So, as 21.8 routes it, round 14's O3 goes to the operator at that task's merge. F1's repair (ii), if the person takes it, would be a change to that branch after its approval.

## 6. For the person

- **My round-14 items are placed** as section 21 says (§1). F1, F2, O1 and O2 are placed in my words, and O3 and O4 are routed or need nothing.
- **Five findings, all wording.** No execution moves across A, and the check refuses what it refused.
  - **F1, in the promise:** a signal that kills the worker while it writes a heap-checked call's line, just after the outcome, makes the runner record the outcome with no heap-shape finding. The differential run can pass that row and stores it (measured). The text says that such a signal ends the call "with no outcome, which is never a pass". There are two repairs: words, or a small change of the runner task's line reading.
  - **F2 to F5, in your list (21.4):**
    - F2: four items say more than the text. C2 and D1 drop the exceptions that B8 keeps. C5's "two things" leaves out a change during a run. B5's "exactly when" drops two conditions.
    - F3: B8 says that a document written by an Achates from before the check has no claim, where the text excludes only documents written on another JVM.
    - F4: A3 and B11 correct v2 for methods accepted today and are not marked so.
    - F5: three statements of v4 have no item, among them that a node rests on the lifter alone and that nothing checks it for a user's method.
- **No other finding.**
  - The key sentence and the "unless" are exact, and `XFS_IOC_SWAPEXT` is as stated.
  - The rest of 21.4 matches the text, 20.5 and 20.6.
  - 21.5 and 21.6 hold: round 15's wording changes nothing that the runner task builds or tests.
- **Three observations**, none holding the round: O1, what does reach the worker from a shell; O2, my round-14 list of stores leaves out `ACHATES_CACHE`; O3, the runner branch moved.
- The disposition is yours. The second opinion of round 15 (`promise-v4-second-r15.md`) follows.

## Appendix: the probes

`build/p1-r15-review/` (git-ignored), on the pinned JDK, in this container. Each `achates` process had `ACHATES_CACHE` set to a scratch directory under `build/p1-r15-review/scratch/`.

**The cut line** (`cut/run.sh <n> <k> <ms> <label>`: `Cut15` runs `JvmRunner.run(cp, "p.K#big([IIII)[I", [], [input], 60000, heapCheck = true)` on the copy's jars. While the method spins for `ms`, the script does `kill -STOP` of the runner; after the method returns, `kill -KILL` of the worker from the shell; then `kill -CONT` of the runner):
```
n=32746 k=10 ms=0     (uninterrupted)
  row 0: outcome length 65535 … violations [rule 4: arg0[0] is 7 and was 0, and the summary says arg0 is not written]
n=32746 k=10 ms=3000  stop, no kill, continue
  row 0: outcome length 65535 … violations [rule 4: arg0[0] is 7 and was 0, …]
n=32746 k=10 ms=3000  stop, kill -KILL worker, continue
  row 0: outcome length 65535 … violations []
n=32760 k=10 ms=3000  stop, kill -KILL worker, continue    (the cut inside the outcome)
  call: JvmRunException: the worker wrote a line that is not an outcome of ([IIII)[I: syntax: unexpected end of line at column 65537
n=32700 k=10 ms=3000  stop, kill -KILL worker, continue    (the whole line, 65,517 bytes, fit in the pipe)
  row 0: outcome length 65443 … violations [rule 4: …]
```

**The cut, stored** (`STORE=<fresh dir> run.sh …`, then `cut/replay.sh`, the same call on the same store):
```
cut into store results-cut:        cached: false   violations []
later run on results-cut:          cached: true    violations []   workers started: 0
control into store results-full:   cached: false   violations [rule 4: …]
later run on results-full:         cached: true    violations [rule 4: …]   workers started: 0
```

**What a shell's limits give the worker** (`cut/limits.sh`: `ulimit -S -n 4000; ulimit -H -n 4000; ulimit -S -s 4096; exec taskset -c 8 java … Cut15`):
```
caller:      Max stack size 8388608   Max open files 524288 524288   affinity 8,10
worker JVM:  Max stack size 4194304   Max open files 4000 4000       affinity 8
```

`ksrc/` is round 14's copy (Linux v6.14): `fs/xfs/xfs_ioctl.c`, lines 929 to 981 (`xfs_ioc_swapext`) and 1307 to 1318 (the dispatch: `mnt_want_write_file`, no capability); `fs/xfs/xfs_bmap_util.c`, lines 1621 to 1632 (the times compared, none set).

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
