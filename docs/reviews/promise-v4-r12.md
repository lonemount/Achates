status: reviewed, round 12 (promise package v4 after its wording-only revision at `HEAD`. The reviewer neither approves nor rejects. My round-11 F1 and O1 to O3 are placed as section 18 says. **One finding, F1 (wording; in the safe direction, not a soundness gap):** round 12 draws the line between what the check closes by construction and what it leaves to the system at what the runner *sees*. The rule's line is what it *judges*. The runner sees route 3's files, the mount off the way that 17.4's corrected row accepts, and, on a host with a loop root, the loop device's file. The rule judges none of them. So "Three routes it does not close, since it cannot see them" is false of route 3 on every machine, this container included. "No one but the administrator can change the image … through the store and the mounts that the runner sees" is false of route 2's own examples wherever their bytes lie behind a mount in the runner's view. The same words are in `soundness.md` sections 1 and 7, in the plan and in 18.3 and 18.6. Writing "judges" for "sees" repairs it. **No other finding.** With "of the pinned JVM", the debugger sentence is true and moves nothing across 18.5's list. The counter-file sentence is true: a write from a process that is not the JVM's ancestor changes what `java.lang.management` returns, and nothing else that the probe read, input arguments included. Route 3 covers, in kind, everything that an evidence-like JVM and its shell opened outside the home. 18.5 carries 15.7 whole, 18.6 is complete, and 18.7 holds. Four observations, none holding the round: O1, the kind sentence's "through every mount of the store"; O2, two untouched sentences of section 5 that still say more than the rule; O3, the worker's input pipe and the kernel's view of CPUs and memory; O4, 18.4's recommendation against its own reason)

# Promise package v4, round 12: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 12's revision, `a2057295`; round 11 read `f865f81a` at `fccadd30`, and rounds 1 to 10 as `promise-v4-r2.md` to `promise-v4-r11.md` list). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`: the brief asks for probes of seconds in `build/`. No probe ran `achates`, so none touched a store. None changed the installed image.

Read: my round 11 (`docs/reviews/promise-v4-r11.md`). Round 12's change: `git diff 64ce3fa4 HEAD -- docs/promise/` (`assumptions.md` section 5, *The controlled launch*: the check's sentence, the kind sentence, the new sentence on what the construction closes, the routes' sentence, the debugger sentence and the new counter-file sentence; `soundness.md` section 1's tool sentence and section 7's construction sentence), read word by word. `docs/notes/promise-v4-summary.md` section 18 and the round-12 marks in 15.7, 15.8 and 17.1 to 17.7. Decision "M6-P1, round 12". `plan/M6-tasks.md`'s amendments marked "round 12": part 3's note, part 4's check, round 10's note on part 4, the routes' label, route 2, route 3, the debugger row, round 11's class bullet, the `ext4` row, *Why the root's store alone*, *What the rule closes, and what it leaves*, and *What the runner does not close*. For the surrounding text: `assumptions.md` section 3 (*Nothing outside the JVMS*, *Another JVM*) and `main`'s v2 of it. On branch `M6-P1-f1` at `e52ef57b`, read only: `EvidenceJvm`, `BatchProcess`, `Worker`, `Harness` and `JvmVerifier`'s command lines and environment, and the census note's route rows.

Probes (the pinned JDK `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, under `build/p1-r12-review/`, git-ignored, seconds each; the JVMs in `env -i LANG=C.UTF-8 TZ=UTC`, the environment that `EvidenceJvm` builds, with the worker's options, started through the batch shell's line `/bin/sh -c 'ulimit -v "$0" 2>/dev/null; unset PWD; exec "$@"'`):
- `seen.py`: my round-11 reading of S1 to S5 (`rule.py`, copied). With it, what the runner's own user can see of each route that section 5 says it cannot see, and two tables that section 5 and 17.4 name. For (b) and F1.
- `perf/`: a JVM that prints `java.lang.management` reads and a fixed computation every 150 ms. Its counter file was overwritten during the run, once by its parent and once by a sibling, which also tried `/proc/<pid>/mem` and `/proc/<pid>/fd/0`. The same reads under the two flags of 18.4. For (d).
- `opens/`: `inotify` on 2,756 directories outside the home while the batch shell and the JVM run, and HotSpot's `os+container` log. For (d).

## 1. Round 11's items, against round 12's placement

| # (round 11) | Where section 18 says it went | Checked against the text |
|---|---|---|
| **F1** (the debugger sentence, read of any JVM, put outside A an execution that the first way keeps inside on another JVM) | 18.1; 18.2 row 1; 18.4 | **Placed, word for word.** Section 5 now reads "an execution of the pinned JVM during whose activation a debugger writes a frame or the heap is outside A whatever the launch (*Nothing outside the JVMS*, section 3; on another JVM, *Another JVM* says when)". That is the first of the two repairs I offered. The plan's debugger row says the same. The census note on `M6-P1-f1` keeps the old words ("An execution during whose activation a debugger writes …", line 1074). 18.7 says so and makes section 5 the statement |
| **O1** (`ext4`'s `nouid32` and the kinds' reason) | 18.2 row 3; 18.4 | **Placed.** The plan's `ext4` row names `nouid32` and gives the reason that I suggested: what the rule reads is what the kernel checks, through every mount of the store. Section 5's kind sentence says it in its own words. My suggested words carried a gap of their own, which round 12 inherits: an idmapped mount (O1 below) |
| **O2** (17.4's "changes nothing on the way" when the other store is what the root rests on) | 18.2 row 4; 18.4 | **Placed.** The row now reads "accepted: off the way; where that store holds what the root rests on …, it is route 2, the system's". The plan's route 2 names it. The plant stays as built. The row is true. It is also one of F1's cases: that mount is in the runner's view |
| **O3** (`/bin/sh` and glibc's data; the user's perf-data file) | 18.2 row 5; 18.4 | **Placed.** Route 3 names the C library's data and the shell. The counter file is named beside the debugger, with its path, its owner, "not a frame or the heap", and outside A on the pinned JVM. I offered `-XX:-UsePerfData` or a census row. The architect measured both flags and recommends `-XX:+PerfDisableSharedMem` for a later version. That is a better choice than mine (it keeps the counters; measured again in §3(d)). O4 is about the timing |

## 2. The property

Round 12 keeps round 11's property and states its limits. As I read the rule, the property is:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The evidence JVM and the tool's own JVM run the pinned JDK's image, checked by its bytes and by a rule. The rule judges the home, each directory above it and each step of a link's resolution, by what decides who can change each one. All of them are on the one store at the root of the runner's view, of a listed kind, with no other mount at a path that the rule judges and no idmapped mount of that store in the view. What the rule does not judge is left to the system, and the text says so: no more, and no less. A document that the claim is about is one that `achates extract` wrote on that image.**

Round 12's text puts the limit at what the runner *sees*. F1 is about that difference.

## 3. What I attacked, and what held

### (a) The debugger sentence, with "of the pinned JVM"

**True, and it moves nothing across 18.5's list.**
- **On the pinned JVM.** *Nothing outside the JVMS* binds the execution itself (15.7's qualification, carried into 18.5). So a debugger that writes a frame or the heap during the activation puts it outside A, whatever the launch. My round-11 `jdb` probe (`x = 99` at `return r`) is such an execution.
- **On another JVM, nothing is claimed.** The sentence points to *Another JVM*. There, item 5 (ii) keeps in A, by the first way, an agreeing execution in which an agent writes a frame. The second way asks *Nothing outside the JVMS* of the execution itself ("those stay conditions, as they are on the pinned JVM", `assumptions.md` line 248).
- **No narrowing, no widening.** The literal reading of round 11's sentence took item 5 (ii)'s case out of A. The repair gives it back and admits nothing new. 18.5's "Round 12 adds no item and changes none" holds for it.

### (b) What the text says the rule closes by construction, and what it leaves

**Two of section 5's sentences, and their short forms, claim more than the rule establishes (F1).** Section 5 says three things:
- the check is that "no one but the system's administrator can change the image … through the store and the mounts that the runner sees";
- "What this closes by construction is each way to change the image that the runner can see";
- "Three routes it does not close, since it cannot see them".

The rule does not judge everything that the runner sees. Route 3's files are in the runner's view, on the root's store, and unjudged in every machine's view, this container's included (measured). Two of route 2's own cases sit behind a mount in the view: 17.4's corrected row and the loop root. Through that mount the user changes an image that the rule accepts. §4 gives each case.

**I found no way for the tool's user to change an accepted image that the text neither refuses nor names.** I tried these:
- a root that the user chooses through a set-uid sandbox helper (`bwrap` in set-uid mode, `firejail`). A root that the user binds from their own files shows the user as owner and is refused. A FUSE root is refused by S4. An overlay over the user's bytes is route 2's "what they rest on, any of which can be bytes that the user writes";
- a device that the user may write through a group (route 2: "who may write that device");
- a binary with file capabilities, `sudo`, or the runtime's group (route 1: "what it lets the user do beyond the owners, the modes and the mounts");
- an idmapped mount of the root's store in another mount namespace. Only root makes it, so it is route 1, and the plan's new bullet names it;
- ACLs. The group bits that the rule reads are the mask, which bounds every named entry.

Each is refused or named. So nothing is missing from the list of what is left to the system. F1 is about how the text describes that list.

### (c) The kinds' reason as reworded, and 17.4's corrected row

- **The kind sentence** in section 5 says each listed kind has "the kernel check each access, through every mount of the store, against the owner and the mode that the mount shows, the ones that the runner reads". This is true of every mount without an idmap. The rule's S5 makes it true of every mount of the root's store in the runner's view. It is false of an idmapped mount of that store outside the view, which shows other owners, and against which the kernel checks through that mount (O1). 18.3 and the plan's new bullet say "through every mount that the runner sees", which is exact.
- **The plan's `ext4` row** is true by my round-11 reading of `fs/ext4/inode.c` (v6.14). Under `nouid32` each owner shows as its low 16 bits, and the kernel checks those. "A mount option changes what every mount of the store shows and checks alike" holds because a file system's options belong to the superblock. Of the per-mount attributes (`ro`, `nosuid`, `nodev`, `noexec`, the atime ones, the idmap), only the idmap changes the owners shown, and that is S5's business.
- **17.4's row** ("accepted: off the way; where that store holds what the root rests on …, it is route 2, the system's") is true. My rule accepts this container's table with that mount added (`seen.out`). As said above, the row is also F1's second case.

### (d) Route 3's additions, the counter-file sentence, and 18.4's recommendation

**The counter-file sentence is true, claim by claim** (`perf/`):

| Claim | Measured |
|---|---|
| "the JVM maps a file of its performance counters, `/tmp/hsperfdata_<user>/<pid>`" | It exists during the run and is gone at exit. Under `env -i`, `<user>` comes from `/etc/passwd`, which the JVM opens (`opens/`) |
| "which is the user's own, so any process of the same user can write it, whatever the system lets" | A sibling of the JVM, not its ancestor, under `ptrace_scope` 1, opened it for writing and wrote 32,768 bytes of `0xFF`. The same sibling was refused `/proc/<pid>/mem` (`Permission denied`). "Whatever the system lets" is right of the tracing rule. A security module or a private `/tmp` could still keep two processes apart, which only closes the route |
| "(measured: overwritten during a run, which ended as before)" | Again: the computation equals the control's on every line, and the exit status is 0 |
| "It holds the counters that the JVM's management interfaces read, not a frame or the heap" | After the write, `ClassLoadingMXBean.getLoadedClassCount()` went from 847 to 0, `getTotalLoadedClassCount()` from 847 to −2, `getUnloadedClassCount()` from 0 to −2, and `ThreadMXBean.getPeakThreadCount()` from 6 to −1. `getStartTime()`, `getUptime()`, `getThreadCount()`, `getInputArguments()` and `availableProcessors()` were unchanged. So the file is the JVM's state, read by methods of the JDK |
| "an execution of the pinned JVM during whose activation another process writes it is outside A by the same condition (a change of the JVM's state outside the JVMS)" | This reads *Nothing outside the JVMS* by its first clause ("nothing changes the classes it uses, or the JVM's state, outside the JVMS"), not by its colon's list alone ("no agent or debugger that writes a frame or the heap"). v2 has the same form ("…, or the JVM's state, outside the JVMS: no class redefinition …, and no agent or debugger …"). So on either reading v2 and v4 agree, and 18.5's "no change of v2's meaning" holds. On the reading that takes the colon as a definition, the sentence narrows A: the safe direction |
| "the runner does not close that route either" | True |

**The tool's own JVM** maps its own counter file too, since it runs with the defaults. The only management read in the tool's main code on `M6-P1-f1` is L38.4's `getInputArguments()` (`JvmVerifier.java` line 391). The write leaves it unchanged (measured above). So the file can neither hide an argument from L38.4 nor change a document.

**Route 3 holds in kind.** It names the C library "with the data that it reads (its locales, its character-set modules), the dynamic linker and the shell itself". Here is what the batch shell and the JVM opened outside the home (`opens/watch.out`; no open in the 0.5 s before the start):
- `libc`, `libm`, `libdl`, `libpthread`, `librt`, `ld-linux` and `/etc/ld.so.cache`;
- `/usr/lib/locale/C.utf8/*` (13 files), `locale-archive` and `/etc/locale.alias`;
- `gconv-modules.cache`;
- `/etc/nsswitch.conf` and `/etc/passwd`;
- `/usr/share/zoneinfo/Etc/UTC` (from `TZ=UTC`);
- `/usr/bin/dash`;
- the counter file and its directory.

Each but the last is root's, on `0:64`. The parenthetical names only two kinds of data. The user database, the time zone's file and the linker's cache are the C library's or the linker's data, which the sentence covers in kind. The built environment holds none of the variables that would choose them (`LOCPATH`, `GCONV_PATH`, `TZDIR`, `LD_*`): it is `LANG` and `TZ` only (`EvidenceJvm`). Two things reach the JVM that route 3 does not name, neither code nor the image (O3).

**18.4's recommendation holds as measured.** Under `-XX:-UsePerfData` and `-XX:+PerfDisableSharedMem` the public management reads equal the default's (`perf/flags.out`). With `-XX:+PerfDisableSharedMem` there is nothing to overwrite (`run.out`). Its reason against v4 is weaker than it reads (O4).

### (e) Sections 18.5 to 18.7 against the text

- **18.5** carries 15.7 whole. Its nine table rows are byte for byte 15.7's. Its opening paragraph differs only in the sentence on what it supersedes. "Round 12 adds no item and changes none" holds for F1's repair (§3(a)), S15's words (they describe the check, not A), O1's and O2's reasons, and the counter file (§3(d)).
- **18.6** is complete against 15.8, 16.7 and 17.7. Every item is there, round 9's S11 restated in round 12's words, and no item points to an earlier list. Two of its words bear on F1. Item 5's "so that no one but root can change it through the store and the mounts that the tool sees" carries it. Item 2's "options not taken: 16.9 (b), the dynamic linker's directories under the rule" shows that route 3 is a choice not to judge, not something unseen.
- **18.7** holds. No round-12 wording changes what `M6-P1-f1` builds or tests. Its rule, S1 to S5, plants, keys, stops and acceptance are as they were. So are its command lines (`Worker.java` line 44, `Harness.java` line 328) and its environment (`EvidenceJvm`: `LANG`, `TZ`). Its head is `e52ef57b`. Its census rows stand, and 18.7 names the debugger row's old words. F1's repair is words too and changes nothing that it builds or tests.

## 4. The finding

**F1 (round 12). The text draws the line between what the check closes and what it leaves at what the runner sees. The rule's line is what it judges, and the runner sees things that the rule does not judge.**

*Where.*
- `assumptions.md` section 5:
  - "it checks that no one but the system's administrator can change the image while the runner uses it, through the store and the mounts that the runner sees, …; what that store rests on, the runner does not see";
  - "What this closes by construction is each way to change the image that the runner can see";
  - "Three routes it does not close, since it cannot see them".
- `soundness.md` section 1: "as one that no one but the administrator can change through the store and the mounts that it sees". Section 7: "as one that no one but the administrator can change through the store and the mounts that the runner sees".
- The plan:
  - part 3's note ("through the store and the mounts that the runner sees");
  - part 4's check and round 10's note on it ("through the store and the mounts that the tool sees");
  - route 2 ("the rule accepts the root all the same, since it cannot see them");
  - *Why the root's store alone* ("which the rule cannot see");
  - *What the rule closes, and what it leaves* ("**Left to the system** (section 5's three routes), which the runner cannot see").
- The summary: 18.3 ("Left to the system, section 5's three routes, which the runner cannot see", with O2's mount among them) and 18.6, item 5.

*What the rule judges.* The rule reads the whole mount table. It judges:
- the paths of the home, the paths above it and each step of a link's resolution: their owners, modes and kinds;
- whether a mount sits at any of those paths (S3);
- the root's kind (S4);
- whether a mount of the root's store is idmapped (S5).

It judges nothing else in the view.

*Three cases where the runner sees what the rule does not judge.*
1. **Route 3, on every machine (measured here).** The C library, its data, the dynamic linker with its cache, and the shell are files in the runner's view. They are on the root's store (`0:64`), root's, in root `0755` directories. The runner's own user can `stat` each one (`seen.out`), and the evidence-like JVM and its shell open exactly these (`opens/`). The rule judges none: none is among its 544 paths. That is a choice. 16.9 (b) proposed judging them, and 18.6 lists it as an option not taken. So "since it cannot see them" is false of route 3. The census note on `M6-P1-f1` even measures them with `ldd`.
2. **17.4's corrected row (O2).** An idmapped mount of the store that holds the root overlay's layers, off the way, is a line of the table that the rule reads. S1 parses it. S5 reads its `idmapped` and passes it, since it belongs to another store. My rule accepts this container's table with that line added (`seen.out`). The user writes a lower layer's file through that mount, and the overlay shows the change at a judged path. So the image is changed *through a mount that the runner sees*. The change is a way that the runner can see, and the rule does not close it. 18.3 lists it among the routes "which the runner cannot see".
3. **Section 5's own example of route 2, an `ext4` root on a loop device whose file is the user's.** Take a file on a store that the view holds (`/home`, say). The table that the rule reads names the root's source (`/dev/loop0`) and the mount of `/home`. `/sys/block/loop0/loop/backing_file` is readable by any user and names the file, and `stat` gives its owner. My rule accepts such a table (`seen.out`). The user writes the file through `/home`, a mount that the runner sees. Here, `/sys/block` is in the view (the host's `sda`, `sdb`, `nvme0n1` and `loop0` to `loop7`, none attached). On a plain host the root's device node and the user's own groups are visible too ("who may write that device"). In this container, route 2's layers are named in the root's line (twelve `lowerdir` paths, the `upperdir` and the `workdir`), and none of them exists in the view. "Cannot see" is true here for route 2, and false for route 3.

*Why it matters.* S15 asked the text to say exactly what the check establishes, and nowhere more, and round 12 aimed to. The words that it puts in place of "cannot change" ("through the store and the mounts that the runner sees") still say more than the rule establishes, in two of the cases that the text itself names. The reason that it gives for leaving routes to the system ("since it cannot see them") turns the choice that 18.6 asks the person to confirm (16.9 (b), not taken) into an impossibility. The person approves the routes "as obligations … not as things that the check establishes" (18.6, item 5). The text should give the right reason.

*Not a soundness gap.* No execution moves across A's boundary, and the check is the same. This is a description stronger than the rule, the class of round 11's S15.

*Repair (wording; it changes nothing that `M6-P1-f1` builds or tests).*
- Write "judges" for "sees".
- The check: "that no one but the system's administrator can change the image while the runner uses it through the paths that the rule judges, on the root's store".
- The construction: "each way to change the image at the paths that the rule judges".
- The routes: "Three routes it does not close, since the rule does not judge them: some lie outside the runner's view (here, the overlay's layers), and some lie in it (the C library's files, a mount off the way, the file behind a loop device, which `/sys` names)".
- `soundness.md` sections 1 and 7, the plan's statements and 18.3/18.6 the same way.

*Options, for the person, beside the repair.* Two of the visible cases could be judged at no cost in the project's containers. One is to refuse any idmapped mount in the view, not only of the root's store; this container has none of its 50 mounts idmapped. The other is to refuse a root whose source is a loop device; here the root's source is `overlay`. Route 3's files could go under the rule (16.9 (b)). Each of these changes what `M6-P1-f1` builds, so none is round 12's.

## 5. The observations (none holding the round; for the person and the builder)

- **O1 (round 12). The kind sentence says "through every mount of the store".** Section 5 has each listed kind check each access "through every mount of the store, against the owner and the mode that the mount shows, the ones that the runner reads". An idmapped mount of the root's store outside the runner's view (route 1, which only root makes) shows other owners than the ones the runner reads, and the kernel checks those through it. So the apposition "the ones that the runner reads" is false of that mount. The words are mine from round 11 (O1), carried into the text. 18.3's "through every mount that the runner sees" is exact. Either the same words, or "of every mount of the store that has no idmap", would repair it.
- **O2 (round 12). Two sentences of section 5 that round 12 did not touch still say more than the rule.**
  - "which can choose only among images equal byte for byte that the runner cannot change": with an `ext4` root on the user's loop file, the runner's own user can write that file (F1, case 3). The reading rule that the plan's new bullet gives ("'cannot change' … mean this") is the plan's. The promise itself carries no such rule. "that pass the check" would say it.
  - The tests' sentence, "each route to another `java` or to an image that can change, and find the run unchanged or refused": the plan's plant "an `idmapped` mount of another store, off the way" is accepted. By 17.4's corrected row it is a route to an image that can change. "each route that the rule closes" would say it.
- **O3 (round 12). Two things reach the evidence JVM that the text does not name; neither is code or the image.**
  - *Its input pipe.* The sibling of §3(d) opened `/proc/<pid>/fd/0`, the JVM's standard input, for writing. That access is the kernel's read mode, which Yama does not restrict, and the same sibling was refused `/proc/<pid>/mem`. The worker reads one input line at a time and writes one outcome line (`BatchProcess`), with no request id. So another process of the user can add a line, and the runner would take its outcome for the row that it is on. The execution itself stays a JVMS execution of the activation on that line's input. What changes is which row the runner gives it, which is the harness's bookkeeping and like writing the store, the user's own. Not a finding. If the text names the counter file as a same-user way in, this is one too.
  - *The kernel's view of CPUs and memory.* HotSpot reads `/sys/fs/cgroup/cgroup.controllers`, `cpu.max`, `memory.max` and `memory.current` (logged), and takes the CPU affinity that the runner's caller sets. Under `taskset -c 8`, `availableProcessors()` returned 1 instead of 2 (measured). Neither is a file of the image nor code. Their place is item 6's family (a setting under which a JDK method returns otherwise), and no v0.1 model reads them.
- **O4 (round 12). 18.4's reason for not taking the flag in v4 points at `M6-P1-f1`.** It says "it moves every differential and conformance key, so every such result is recomputed once", and "A good time is the next change that recomputes the evidence anyway". That change is `M6-P1-f1`'s merge. It "recomputes once every differential, evidence, conformance and extraction result" (18.6, item 5), and it comes before v4 lands. The flag goes on two fixed command lines (`Worker.java` line 44, `Harness.java` line 328). Added there before that merge, it would add no recomputation of its own. Two costs remain:
  - a round on section 5's list ("and nothing else") and on the reference's options, which costs less before v4's approval than as a change of v5's meaning later;
  - a change to what `M6-P1-f1` builds and tests before its gate on lane T.

  Round 12's brief (wording only) rules out both, so the recommendation is in order. But "not for v4" rests on the brief and the gate's timing, not on the recomputation. The choice is the person's.

## 6. For the person

- **My round-11 items are placed** as section 18 says (§1): F1 word for word, O1 and O2 as reasons, O3 as route 3's words and a named counter file.
- **One finding, F1 (§4).** The text says that the check closes each way that the runner can see and leaves what it cannot see. The rule's line is what it judges. The runner sees route 3's files everywhere, and sometimes the mount through which route 2's bytes change. It is the safe direction and not a soundness gap. "Judges" for "sees" repairs it, in section 5, `soundness.md` sections 1 and 7, the plan and 18.3/18.6, and it changes nothing that the runner task builds or tests.
- **No other finding.** The debugger sentence is true and moves nothing (§3(a)). Every way that I found for the user to change an accepted image is refused or named (§3(b)). The kinds' reasons and 17.4's row are true, O1 aside (§3(c)). The counter-file sentence is true as measured, the tool's own counter file cannot change a document, and route 3 covers in kind what the JVM and its shell opened (§3(d)). 18.5, 18.6 and 18.7 match the text (§3(e)).
- **Four observations**, none holding the round: O1, the kind sentence's "every mount of the store"; O2, two untouched sentences; O3, the input pipe and the kernel's CPU and memory view; O4, the counter-file flag could ride on the runner task's merge, if you want it before v4.
- The disposition is yours. The second opinion of round 12 (`promise-v4-second-r12.md`) follows.

## Appendix: the probes

`build/p1-r12-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), each a few seconds. The JVMs ran in `env -i LANG=C.UTF-8 TZ=UTC` with `-Xmx512m -Xss1m -XX:+UseSerialGC -XX:TieredStopAtLevel=1 -Xshare:off -XX:+DisableAttachMechanism`, through the batch shell's line. No probe ran `achates`, and none changed the installed image.

**What the runner sees of each route, and two tables** (`seen.py`, `seen.out`; `rule.py` is my round-11 reading of S1 to S5):
```
judged paths 544 | this container: accepted (root overlay 0:64, 50 mounts)
route 3 (stat as uid 1000; none judged):
  /usr/lib/x86_64-linux-gnu/libc.so.6           reg uid0 755 dev 0:64
  /lib64/ld-linux-x86-64.so.2 -> /usr/lib/...    uid0 755 dev 0:64
  /usr/lib/locale/C.utf8/LC_CTYPE, locale-archive, gconv/gconv-modules.cache, /etc/ld.so.cache, /etc/passwd   uid0 644 dev 0:64
  /bin/sh -> /usr/bin/dash                       uid0 755 dev 0:64
route 2 (the root's line, which S1 parses whole):
  type overlay, source overlay, dev 0:64; 12 lowerdir, 1 upperdir, 1 workdir under /var/lib/containerd/...: not in this view
  /sys/block: loop0..loop7, nvme0n1, sda, sdb (no loop device attached)
route 1: own groups [1000]; /etc/fstab readable; /etc/sudoers not readable; no sudo
mounts off the way that the runner reads: /cache, /achates-run, /home/agent, /etc/resolv.conf, /etc/hostname, /etc/hosts,
  the repository (all ext4 8:2)
tables:
  ext4 root on /dev/loop0, its file on /home (8:2)                    accepted (root ext4 7:0, 4 mounts)
  this container + an idmapped mount of 8:2 at /mnt/x (17.4, O2)      accepted (root overlay 0:64, 51 mounts)
```

**The counter file** (`perf/Mgmt.java`; `run.out` written by the parent, `sib.out` by a sibling; one line before the write and one after):
```
before  loaded=847 total=847 unloaded=0 peak=6 live=6 args=[6 worker options] procs=2 g=6005667075115267264
writer pid 547, ppid 532 (the JVM's pid 534, its parent 532)          ptrace_scope 1
  /proc/534/mem: Permission denied
  /proc/534/fd/0: opened for write
  /tmp/hsperfdata_agent/534: opened for write, 32768 bytes of 0xFF written
after   loaded=0 total=-2 unloaded=-2 peak=-1 live=6 args=[unchanged] procs=2 g=-7973664203761177664 (= control) ; exit 0
start time and uptime unchanged in run.out; -XX:+PerfDisableSharedMem: no file, the same reads throughout
flags.out (line 3 of each run):
  default / -XX:-UsePerfData / -XX:+PerfDisableSharedMem:  loaded=847 total=847 unloaded=0 peak=6 live=6 procs=2 g=272436521972152640
```

**What the batch shell and the JVM open outside the home** (`opens/watch.py`, `inotify` `IN_OPEN` on 2,756 directories under `/etc`, `/usr`, `/tmp`, `/var`, `/run`, `/opt` without the home, and `/home/agent`; nothing opened in 0.5 s before the start; one open of the tool harness's own output file under `/tmp/claude-1000` dropped):
```
/etc/ld.so.cache (3)  /etc/locale.alias  /etc/nsswitch.conf  /etc/passwd (2)
/usr/bin/dash
/usr/lib/x86_64-linux-gnu/{ld-linux-x86-64.so.2 (2), libc.so.6 (2), libdl.so.2, libm.so.6, libpthread.so.0, librt.so.1}
/usr/lib/locale/C.utf8/{LC_ADDRESS ... LC_TIME, LC_MESSAGES/SYS_LC_MESSAGES} (13), /usr/lib/locale/locale-archive
/usr/lib/x86_64-linux-gnu/gconv/gconv-modules.cache
/usr/share/zoneinfo/Etc/UTC
/tmp/hsperfdata_agent (4), /tmp/hsperfdata_agent/<pid>
```
`-Xlog:os+container=trace` (`opens/container.log`): `/sys/fs/cgroup/cgroup.controllers` (2), `cpu.max` (2), `memory.max`, `memory.current`; "CPU Quota count based on quota/period: 2". `taskset -c 8`: `availableProcessors()` 1 (2 without it; this container allows CPUs 8 and 10).

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
