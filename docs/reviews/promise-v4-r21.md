status: reviewed, round 21 (promise package v4 after round 21's wording revision at `b41839f5`. The reviewer neither approves nor rejects. My round-20 F1, F2, O1, O2 and O3 are answered as section 27 says. **Two findings, neither a soundness gap in the text; no execution moves across A in the unsound direction by the text.** **F1, in the promise (*The JVM* against `soundness.md` section 1), with 20.5's item 8 and the plan's *The pin*:** *The JVM* now names the pinned JDK by its files, so another install or a writable copy that holds those files is the pinned build. I unpacked the release's own archive as this container's user and removed `lib/src.zip`: the runner's own hash is the pin, and an Achates from before the check writes there, byte for byte, the document that it writes on `/opt/java/openjdk` (measured). `soundness.md` section 1's example, in the sentence that round 21 rewrote, still sets "a writable copy of the pinned JDK" against "the pinned JDK" as two JVMs that a document cannot tell apart. 20.5's item 8, which 27.5 gives as B8's detail, counts "another … install" and "a writable copy" among the other JVMs. The plan's *The pin* says that "another install has another hash". The readings differ on such a document (a claim by *The JVM* and B8, none by the example and item 8) and on an execution there (the pinned JVM, or another JVM). Both are sound, and the runner refuses such a copy either way (C3, measured). **F2, in the list (B13):** "`achates` refuses that image until its `lib/src.zip` is removed" drops C3 and C5, which 27.3 keeps ("C3 decides the rest"). The release's archive unpacked by a user, with `lib/src.zip` removed, hashes to the pin and is still refused (measured, `JDK_IMAGE_WRITABLE`). **Held:** the definition's description of the pin (re-measured); the archive as published is another JVM by every sentence; the container image is this build by the archive exception, so B11 binds there; 27.4 against the runner's code (the identity enters keys only); nothing that M6-P1-f1 builds or tests changes, the pin's value among it; B12, B13's example, C2 and D5 as changed, the rest of 27.5 word for word; "Corrects v2" unchanged and right. Four observations.)

# Promise package v4, round 21: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (`b41839f5`, round 21's revision; round 20 read `bebe3c3d` at `10ec2089`). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`.

Probe JVMs ran with `ACHATES_CACHE` set to `build/p1-r21-review/scratch/cache`, and the runner's image check ran with its record store off (`JdkImage.recordStore(null)`). Two `achates extract` processes ran (main's code, built in this worktree before the check). Each had `ACHATES_CACHE` set to `build/p1-r21-review/doc/cache`. `extract` takes no `--cache` or `--no-cache` option. The hook's `make t0` runs with the container's own `ACHATES_CACHE`; I did not override it. I changed nothing on any branch and nothing in the installed image. I read `M6-P1-f1` at `c559a4aa`. Its head is now `d25228ab`, a reviewer commit that touches only `STATUS.md`, `docs/reviews/M6-P1-f1.md` and the review set `M6-P1-f1-p7`. I ran only `b41dd0fd`'s jars (`verify`, `jvmrun`, `value`), from round 19's `git archive` copy under `build/p1-r19-review/f1`. `JdkImage`, `Fingerprints`, `Harness` and `versions.toml` are the same at `c559a4aa` (`git diff --stat`).

**Read:**
- my round 20 (`docs/reviews/promise-v4-r20.md`);
- round 21's change to the promise (`git diff e8eee5f6 HEAD -- docs/promise/`):
  - `assumptions.md` section 3: *The JVM*, and standing condition 2's *With the default options and system properties*;
  - `soundness.md` section 1, *The JVM that `achates extract` runs on*;
- `docs/notes/promise-v4-summary.md`:
  - section 27 with its appendix;
  - the round-21 marks in 12.8, 13.5, 23.7, 24.9, 25.4 and 26.1 to 26.6;
  - 20.5's item 8, for B8's detail;
- decision "M6-P1, round 21", and its marks on decisions "M6-P1, round 19" (item 4) and "M6-P1, round 20" (items 1, 5 and 6);
- `plan/M6-tasks.md`'s two round-21 marks (*The pin*; part 7b's census row for the Lean identity);
- the rest of *The platform classes*, for what the archive exception hands it.

**Read on the runner task's branch, not changed** (`c559a4aa`):
- `versions.toml`'s `[java]`;
- `JdkImage`: `checked`, `hash`, `collect`, `pin`;
- `Fingerprints.leanIdentity`;
- `Harness.leanIdentity`, and every use of `leanId` in `Harness` and `Diff`.

**Probes** (`build/p1-r21-review/`), on the pinned JDK, in this container, one JVM at a time with `-XX:ActiveProcessorCount=1`:
- `img/Img.java`: the runner's `JdkImage.hash` and `JdkImage.checked` on images;
- `doc/`: main's `achates extract` on two images;
- `jsa/`: three copies of an image, each with one change;
- `id/`: `Fingerprints.leanIdentity` with two stand-ins for `lake`;
- `items.py`: 27.5 against 26.5, item by item.

## 1. Round 20's items, against round 21's answers

| # (round 20) | Where section 27 says it went | Checked |
|---|---|---|
| **F1** (the release's own Linux x64 image is the pinned JDK by the first sentence and another JVM by the last) | 27.2 rows 1, 2 and 9; 27.3; decision item 1 | **Answered.** The first sentence now names the files that the release's archive holds, but its `lib/src.zip`. The last sentence names the archive as published among the images with other bytes, and B13 and C2 say so. Re-measured: that archive without `lib/src.zip` hashes to the pin, and its `release` file is the install's byte for byte (`IMAGE_TYPE="JDK"`). The image is no longer "as the container installs it". B13's new consequence drops a check (F2) |
| **F2** (B13's example drops B5's conditions) | 27.2 row 3; decision item 2; 26.3 marked | **Answered.** B13's example keeps the execution's own conditions and "the rest of B5's second way", and its narrower clause names the JVM's steps. Read alone, it now puts outside A both the debugger's `inc(5)` = 100 (the second way asks *Nothing outside the JVMS*; no pinned execution in A returns 100) and the recorded `inc(5)` (*The Flight Recorder*) |
| **O1** (the line separator) | 27.2 row 6; 13.5 marked | **Answered.** It is gone from standing condition 2's list, and no other sentence of `docs/promise/` names it (grep). Each default still listed can differ from one machine to another |
| **O2** (B12's "runs out of stack") | 27.2 row 7 | **Answered.** B12 now says "needs more stack than its process can map" and "under every setting of the pinned JVM's compilers", the text's words |
| **O3** (`soundness.md` section 1's "or") | 27.2 row 8 | **Answered.** One example: "by a build of Achates from before that check, on the pinned release's build for another platform". The colon clause after it is F1 |

## 2. The property

> **"The pinned JDK" names one build by its files, and every sentence of the text, and of the notes that the list points to, puts each image on the same side: the pinned build or another JVM. What the text says of the pin is true of the runner's pin. No archive alone, and no reading, moves an execution across A in the unsafe direction. What 27.4 says a line in the Lean identity changes is what the runner's code does. Round 21 changes nothing that M6-P1-f1 builds or tests.**

For the list the person approves:

> **Each changed item of 27.5 says what the text says, no more and no less, and keeps every qualification that limits its scope. "Corrects v2" is marked exactly where the item changes what v2 says about methods accepted today.**

## 3. What I attacked, and what held

### (a) The image as *The JVM* now names it

**The description of the pin is true** (re-measured; `img/img.log`):
- `/opt/java/openjdk` hashes to `f1926dd8…`, the pin.
- The release's archive (checksum `ce79869e…`, the release's own) holds 542 entries, all `root/root`, none writable by group or others (`tar tv`).
- Unpacked, with `lib/src.zip` removed, it hashes to `f1926dd8…`.
- As published, it hashes to `41a7f4f4…`.

The `release` file of each is the install's byte for byte (`IMAGE_TYPE="JDK"`, `OS_NAME="Linux"`, `OS_ARCH="x86_64"`, `LIBC="gnu"`). So "the JDK image … with the files that the release's archive of that image holds but its `lib/src.zip`, … `[java]`'s `image` pins its bytes" is true of the runner's pin. The JRE image is excluded twice: it is not the JDK image, and its bytes differ (round 20).

**The archive as published is another JVM, by every sentence.** The first sentence no longer names it, and the last names it. B13 and C2 say the same. Both readings of my round-20 F1 were sound, and the one now taken is the bytes reading. That reading admits executions there by B5's first way, and gives a document written there no claim.

**The archive exception, by the archives that the JVM opens.**
- The container image differs from the files that the text names only in `lib/server/classes.jsa` (round 20, file by file). So by the new sentence it is "this build", and it hashes to the pin.
- On it, the standing conditions bind the execution itself, so B11 keeps out the classes that its re-dumped archive generated. That is the safe side of N44.
- The pinned JVM opens `lib/server/classes.jsa` by default and `classes_nocoops.jsa` without compressed oops. Both names end in `.jsa`, which the hash skips, and both files are archives.
- So for every archive that the JVM opens without an option, the text's "class-data-sharing archives" and the hash's `*.jsa` agree, and no archive alone moves such an image across. They part only on files that no JVM opens by default (O1). Read against the rest of *The platform classes*, one older sentence is now loose (O2).

**What "this build" leaves out: directories.**
- The hash skips directories (`collect`: `Files.isDirectory … continue`), and the text says "files".
- A copy with an extra empty `lib/ext` hashes to the pin, so it is this build. Its JVM does not start ("`<JAVA_HOME>/lib/ext exists, extensions mechanism no longer supported`"; `jsa/hash.log`).
- With no execution, nothing is claimed. The runner would record an error, never a pass. Harmless.

**The line separator's removal.** Nothing else in `docs/promise/` names it, and the list never named it. "A locale, a time zone, the working directory, the processors and the memory" are each set by the environment or the machine, so "they can differ from one machine to another" holds of each.

**`soundness.md` section 1's example** is now one example (round 20's O3). The colon clause that follows it in the same sentence is F1.

**An image that is the pinned one by one sentence and another JVM by another: F1.** *The JVM* now says how an image is this build: by its files, its archives aside. So any install of those files is the pinned build, whoever owns it and wherever it lies. Three places still read such an install as another JVM. I measured the case.

### (b) What 27.4 says a line in the Lean identity changes, and the runner task

**Where the identity goes** (`c559a4aa`). `leanId` enters three keys and nothing else:
- `Harness`'s result key (`resultKey(…, leanId, …)`);
- `Harness`'s value-vectors key (`.string("lean", leanId)`);
- `Diff`'s key (`.string("lean", config.leanId())`).

No outcome that the runner reads from a child and no stored value holds it. `leanIdentity` is the toolchain's text, `"; "`, and `lake --version`'s output stripped at its ends. So:
- "it changes the identity's text, and so the key, unless the strip removes it" is exact;
- "neither a key of its own nor a miss is guaranteed" is exact;
- "a run never takes a result stored under another identity, nor the line itself for a value" is exact.

"Never a wrong value" needs one more premise than 27.4 gives (O3).

**Nothing that M6-P1-f1 builds or tests changes.**
- The pin's value is the hash of the files that the text names (re-measured above). The code has one pin and skips `*.jsa`.
- The text now names the image type `JDK`. That is in the bytes already, through the `release` file, so the code needs no check of its own.
- The plan's two marks change no verdict. *The pin* keeps "another install, has another hash", which is false for an install of the pinned files (F1). That is the plan's prose: no code or test of the branch says it (grep at `c559a4aa`).

### (c) The list 27.5

**What changed** (`items.py`): against 26.5, exactly B12, B13, C2 and D5 differ. Every other item and heading is word for word.
- **B12**: the recursion is in the text's words (§1).
- **B13**:
  - the image, its archive exception (this project's container image named as one) and the release's other builds are as the text has them;
  - the example keeps B5's conditions; the narrower clause names the JVM's steps; "Corrects v2, both ways" is unchanged, and still right (round 20);
  - its first consequence drops a check (F2).
- **C2**: "the image unpacked from the release's archive as published, with its `lib/src.zip`, is refused". True by the hash alone.
- **D5**: forty-two reviews over twenty-one rounds. Right.
- 27.6: no new item of what changes v2's meaning. Right. The archive as published was already an image with other bytes by round 20's last sentence, and B5 and B8 carry what follows there.

**What the person confirms and 27.5 leaves out:** F1's consequence. An install of the pinned files that C3 refuses (a user's own unpack, say) is the pinned JDK for an execution. A document that an Achates from before the check wrote there keeps its claim by B8, while 20.5's item 8 says that it does not.

## 4. The findings

**F1 (round 21; the promise, wording, not a soundness gap). *The JVM* now names the pinned JDK by its files, so another install or a writable copy that holds them is the pinned build. `soundness.md` section 1's example, 20.5's item 8 and the plan's *The pin* still read such an install as another JVM.**

*Where.*
- `assumptions.md` section 3, *The JVM*: "The pinned JDK is one build: the JDK image for Linux on x64 of the release …, with the files that the release's archive of that image holds but its `lib/src.zip` (the JDK's sources). `[java]`'s `image` pins its bytes: a hash of each file of its home but its class-data-sharing archives, so an image whose files differ from this build's only in such an archive is this build". No owner, mode, place or check enters this.
- Against it:
  - `soundness.md` section 1, in the sentence that round 21 rewrote: "nothing in a document shows on which JVM it was written: one written on a writable copy of the pinned JDK, or on an image that `jlink` built from its modules, can equal byte for byte one written on the pinned JDK (measured)". The clause offers the writable copy, beside the `jlink` image, as a JVM other than the pinned JDK.
  - 20.5's item 8, which 27.5's preamble gives as B8's detail: "A **document that `achates extract` wrote running on another JVM** (another version, vendor or install, a `jlink` image of the pinned JDK, a writable copy)".
  - `plan/M6-tasks.md`, *The pin*: "Another platform's build, or another install, has another hash and is refused until a person adds its hash".
- With it: B8 ("a document that such an Achates extracted on the pinned JDK keeps it"), and B13 ("this project's container image is one").

*Measured* (`img/`, `doc/`):
```
build/p1-r20-review/rel/y/jdk-21.0.12.1+1   the release's archive (ce79869e…), unpacked by this container's user, lib/src.zip removed
  owner agent, mode 755/644; the release file the install's byte for byte
  JdkImage.hash      f1926dd87b4beb18…  = the pin
  JdkImage.checked   refused  JDK_IMAGE_WRITABLE … entry=store=S3 mount=/home/wenye/projects/codetrans/achates type=ext4
main's achates extract (built 2026-10-11, before the check), --compiler=javac --entry='p.Inc#inc(I)I', 1 method, 0 refused:
  JAVA_HOME=/opt/java/openjdk   f3e4b0239c72e96c…
  JAVA_HOME=<the copy above>    f3e4b0239c72e96c…   (the launcher takes JAVA_HOME: an invalid one is refused)
```

*What the two readings change.*
- *A document* that an Achates from before the check wrote on such a copy:
  - By *The JVM* and B8, it was written on the pinned JDK, and keeps its claim.
  - By the example and item 8, it was written on another JVM, and has none.
  - The first is sound: the JVM that ran had the pinned files. If the copy was changed while it ran, then it did not, by the same definition. The second drops a claim.
- *An execution* on such a copy:
  - By *The JVM*, it is on the pinned JVM, and the standing conditions bind it.
  - By item 8, it is on another JVM, and B5's first way also admits it where it agrees with a pinned execution in A.
  - Both are sound.
- *The tool*, from the runner task on, refuses the copy either way, by C3, not by the hash (measured). So "another install has another hash and is refused until a person adds its hash" is false for an install of the pinned files. Its hash is the pin already, and no pin makes C3 pass.

This was so under round 20's "whose bytes `[java]`'s `image` pins" too; I missed it there. Round 21's "with the files" and its archive sentence settle that the identity is by files, so the three places now contradict an explicit definition.

*Not a soundness gap.* Each reading is sound, and the runner refuses the copy either way.

*Repair (wording).*
- Say in *The JVM*, or in `soundness.md` section 1, that an image is the pinned build by its files alone, wherever it lies and whoever owns it.
- In `soundness.md` section 1:
  - keep the `jlink` image as the example (another JVM, the same document, measured);
  - say of the writable copy what holds: it is the pinned JDK while its files are the pinned ones, and nothing in a document shows whether they were while it ran.
- Mark 20.5's item 8 ("another install" and "a writable copy" are another JVM only where their files differ).
- Mark the plan's *The pin* (another install of the pinned files has the pin's hash, and C3 decides).

*Or, if the person meant the pinned JDK to be an image that also passes C3,* the definition would add C3's conditions. That is a change of meaning: an execution on a user's own install would move to *Another JVM*, wider by B0. So it is the person's to choose.

**F2 (round 21; the list, B13; not a soundness gap). B13's first consequence says that `achates` "refuses that image until its `lib/src.zip` is removed". That drops C3 (and C5), which 27.3 keeps. Read alone, it says that the release's archive, unpacked and with that file removed, is accepted. Unpacked by a user, it is still refused.**

*Where.*
- B13: "the image unpacked from the release's own archive for Linux on x64, as published, holds `lib/src.zip` too, so its bytes differ from the pin …; and `achates` refuses that image until its `lib/src.zip` is removed".
- Against it:
  - 27.3: "from the runner task on, `achates` refuses that image (C2); with its `lib/src.zip` removed it hashes to the pin, and C3 decides the rest";
  - C3: "otherwise it stops, whatever the hash. In practice a JDK in a user's directory, on a mount of its own, … is refused";
  - B13's own first "in practice": "refuses every other (but as C5 says)".

*Measured* (F1's table): the release's archive, unpacked by this container's user, with `lib/src.zip` removed, hashes to the pin and is refused (`JDK_IMAGE_WRITABLE`, its store not the root's). It is accepted after the removal only where C3 passes:
- unpacked by root, which gives `root/root` and the archive's modes, none writable by group or others, whether or not tar keeps the archive's owners;
- onto the root's store, of a listed kind, with nothing mounted on the way;
- with no idmapped mount of that store;
- by a runner in the system's own user namespace, without root rights.

That holds of this container's own install, not of a person's unpack in a home directory. And, as C5 says, a record that `achates` did not write can make it take the image as published.

*Repair (wording).* "… and `achates` refuses that image; with its `lib/src.zip` removed it hashes to the pin, and C3 decides the rest (but as C5 says)", as 27.3 has it.

*Also in B13.* "A pin of another platform's build in place of this one would contradict the text". Since round 21 names the files, that is true of a pin of any other image of the release too: the archive as published among them, as 27.9 says. B13's example is not wrong, but the person may read it as the only case.

## 5. The observations (not holding the round)

- **O1. "Class-data-sharing archives" by kind; the hash by name.** The text says the pin hashes "each file of its home but its class-data-sharing archives". `JdkImage` skips every name that ends in `.jsa`. On the pinned image the two coincide (`classes.jsa`, `classes_nocoops.jsa`). Elsewhere they part (`jsa/hash.log`):
  - A copy with a file `lib/server/notes.jsa` that is no archive hashes to the pin, so the runner takes it as pinned (C3 aside). Read by kind, its files differ in a file that is no archive, so the text makes it another JVM.
  - A copy with a real archive under another name (`lib/server/app.cds`, dumped by the pinned JVM) has the hash `a03a6f44…`. By round 21's new sentence it is "this build", since it differs only in such an archive. By the runner's hash it is another image, and refused.
  - No JVM opens either by default. `-Xlog:cds` shows `lib/server/classes.jsa` opened in both, and `app.cds` only under `-XX:SharedArchiveFile`. So no execution moves.
  - Fix: "but those whose names end in `.jsa` (its class-data-sharing archives)".
- **O2. *The platform classes*' "the pinned JDK's default archive".** "A run that uses the pinned JDK's default archive (the usual `-Xshare:auto`) uses that JDK's own classes" (from round 5).
  - Round 21 now says that the container image is this build, and hands the classes from its archive to this bullet. Read on the container, "the pinned JDK's default archive" is the one that the container dumped again. The sentence would then make that archive's generated classes "that JDK's own", against B11.
  - The bullet's own "a default archive dumped again at its default path … is not the JDK's own" decides it, so the text reaches the safe side. But the loose sentence reads to the unsafe side.
  - Fix: "the default archive that the pinned JDK installs", the second bullet's words.
- **O3. 27.4's "never a wrong value".**
  - Its reason: the identity holds the toolchain's text and the version line, so a run finds only what a run of the same identity stored. That is enough for a line in one run.
  - Lines of the children's own standard error in two runs can make two toolchains' identities one. The real `lake` writes one line after its version line, naming another version. A stand-in for that other `lake` writes the real version line before its own. Both give `leanprover/lean4:v4.34.1; Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)\nLake version 5.0.0-src+0000000 (Lean version 4.99.0)` (`id/id21.log`, `b41dd0fd`'s `Fingerprints.leanIdentity`).
  - No child is known to write another toolchain's version line, so this is harmless. But "never a wrong value" rests on that, not on the version line alone.
  - It also corrects my round-20 sentence "no added line can make one toolchain's identity equal another's": that holds for a line in one run only.
- **O4. 27.7's head.** `M6-P1-f1`'s head is now `d25228ab`, a reviewer commit on review records and the set `M6-P1-f1-p7` only. 27.7's account of the branch is unaffected.

## 6. For the person

- **My round-20 items are answered** as section 27 says (§1):
  - the image is named by the files of the release's archive, but its `lib/src.zip`;
  - B13's example keeps B5's conditions;
  - the line separator, B12's words and the example in `soundness.md` section 1 are fixed.
- **Two findings, neither a soundness gap:**
  - **F1, in the promise.** Round 21 makes "the pinned JDK" a matter of files alone, so a writable copy or another install of those files is the pinned JDK.
    - `soundness.md` section 1's example, 20.5's item 8 (B8's detail) and the plan's *The pin* still treat such a copy as another JVM.
    - Measured: the release's archive, unpacked by a user and without `lib/src.zip`, has the pin's hash. An old Achates writes there the same document, byte for byte, as on the installed JDK. The new Achates refuses it, by C3.
    - Say which you mean. By files, that document has a claim, and those three places need fixing. If the pinned JDK must also be an image that only root can change, that is a change of meaning, for you to choose.
  - **F2, in the list.** B13 says that `achates` refuses the release's archive "until its `lib/src.zip` is removed". That holds only where C3 also passes (root's files, on the root's store). Unpacked by a user, the archive is refused after the removal too (measured). Say it as 27.3 does.
- **What held:**
  - the pin's description, re-measured;
  - the archive as published, another JVM by every sentence;
  - the container image, the pinned build, where B11 binds;
  - 27.4, against the code;
  - nothing for the runner task;
  - B12, B13's example, C2 and D5 as changed, the rest of 27.5 word for word.
- **Four observations:** O1, the hash skips `*.jsa` by name where the text says "class-data-sharing archives"; O2, *The platform classes*' "the pinned JDK's default archive", now loose on the container image; O3, "never a wrong value" rests on no child writing another toolchain's version line; O4, the runner branch's head.
- The disposition is yours. The second opinion of round 21 (`promise-v4-second-r21.md`) follows, read independently of this.

## Appendix: the probes

All under `build/p1-r21-review/` (git-ignored), in this container, one JVM at a time, with `ACHATES_CACHE` set to a scratch directory under it. The release's archives are round 20's (`build/p1-r20-review/rel/`, each checked against its `.sha256.txt`). `y/` is the JDK archive unpacked without `lib/src.zip`; `x/` is the same archive as published.

**The image check** (`img/Img.java`, run against `b41dd0fd`'s `verify`, `jvmrun` and `value` jars, with `JdkImage.recordStore(null)`, so no record was read or written):
```
pin f1926dd87b4beb18eb3c966d6055d1f720842679ea335348f3f606884902c90e
/opt/java/openjdk                hash = pin                                checked = pin
rel/y (no lib/src.zip, agent's)  hash = pin                                refused JDK_IMAGE_WRITABLE (store S3: another mount)
rel/x (as published)             hash 41a7f4f466a633a5…                    refused JDK_IMAGE_WRITABLE (store S3: another mount)
```
The rule runs before the hash, so x is refused by C3 here before its hash is compared.

**The archive's entries** (`tar tvzf`): 542 entries, all `root/root`. 88 directories `drwxr-xr-x`, 205 links, 40 files `-r--r--r--`, 178 `-rw-r--r--` and 31 `-rwxr-xr-x`.

**The document** (`doc/`): `p.Inc#inc(I)I` (`return x + 1`), compiled by the pinned `javac`. It was extracted by `frontend/cli/build/install/achates/bin/achates extract --compiler=javac`, the CLI of this worktree, which is `main`'s code from before the check. `JAVA_HOME` was `/opt/java/openjdk`, then `rel/y`. Both documents: `f3e4b0239c72e96c…`.

**The archives by kind and by name** (`jsa/`; hard-link copies of `rel/y`, one change each; `hash.log`):
```
a: + lib/server/notes.jsa ("not an archive")                           hash = pin
b: + lib/server/app.cds (-Xshare:dump -XX:SharedArchiveFile=…)         hash a03a6f4433f18e3e…
c: + an empty lib/ext                                                  hash = pin; java -version: "<JAVA_HOME>/lib/ext exists, extensions mechanism no longer supported" (no JVM)
-Xlog:cds, default options: a and b open lib/server/classes.jsa; b opens app.cds only under -XX:SharedArchiveFile
```

**The Lean identity** (`id/`; round 19's `Id19` against `b41dd0fd`'s `Fingerprints`, with `shim/lake` first on `PATH`; both roots hold the same `lean/lean-toolchain`):
```
root-A: the real lake, then its own stderr line "Lake version 5.0.0-src+0000000 (Lean version 4.99.0)"
root-B: its own stderr line "Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)", then "Lake version 5.0.0-src+0000000 (Lean version 4.99.0)" on stdout
both:   leanprover/lean4:v4.34.1; Lake version 5.0.0-src+5045d00 (Lean version 4.34.1)\nLake version 5.0.0-src+0000000 (Lean version 4.99.0)
```

**The list** (`items.py`): 27.5 against 26.5, each item whole (B13's bullets and paragraph among it), word for word. Only B12, B13, C2 and D5 differ, plus 27.5's preamble.

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
