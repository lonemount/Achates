status: reviewed, round 11 (promise package v4 after its limited revision at `HEAD`, round 11's one class written in: the reviewer neither approves nor rejects; my round-10 observation **O5** is placed as the summary's sections 17.1 to 17.4 say. **One finding, F1 (wording; in the safe direction, not a soundness gap):** section 5's debugger sentence says "an execution during whose activation a debugger writes a frame or the heap is outside A whatever the launch"; read as written, of any execution, it contradicts section 3's first way, which asks *Nothing outside the JVMS* of the pinned witness only, so an agreeing execution on another JVM during which a debugger writes a frame is inside A (15.7, item 5 (ii), "an agent that writes a frame"). The sentence is true of the pinned JVM, the reading that 17.5 intends; a few words ("of the pinned JVM") repair it. It entered at round 10, and my round-10 review missed it. **No other finding.** The store rule (S1 to S5), as I read it independently, accepts the pinned image in this container: 544 judged paths, one `overlay` at `/`, no other mount among them, none of 50 mounts idmapped. I found no view of a store, made with the rights of the tool's user, that the rule accepts and whose owners, modes or bytes that user can change. No member of 17.1's class is accepted except the ones that 17.4 marks NOT CLAIMED, each the system's. Each kind's reason holds against the kernel's v6.14 source, with one inexact word (O1, ext4's `nouid32`). The reworded routes are true and each is the system's. 17.6 holds on F1's intended reading; 17.7 matches the text. Three observations, none holding the round: O1 `nouid32`; O2 17.4's "changes nothing on the way" for an idmapped mount of another store; O3 what the launch runs and maps outside the home besides the C library and the dynamic linker: `/bin/sh` and glibc's data, the system's, and the user's own perf-data file)

# Promise package v4, round 11: the reviewer's reading

**Reviewer**, 2026-10-14, on branch `M6-P1` at `HEAD` (round 11's limited revision, `f865f81a`; round 10 read `b4779692` at `d6ba8b77`, and rounds 1 to 9 as `promise-v4-r2.md` to `promise-v4-r10.md` list). I followed the promise-package section of `agents/reviewer.md`. The reviewer neither approves nor rejects; the person decides. I filed no fixture, ran no review set as a record and did not run `make gate`: the brief asks for probes of seconds in `build/`. No probe ran `achates`, so none touched a store, and none changed the installed image.

Read: my round 10 (`docs/reviews/promise-v4-r10.md`). Round 11's change: `git diff ac629089 HEAD -- docs/promise/`, the one hunk (`assumptions.md` section 5, *The controlled launch*: the store sentence, the three routes, the debugger sentence, the tests' sentence), read word by word. `docs/notes/promise-v4-summary.md` section 17 (17.1 to 17.9 and its appendix). Decision "M6-P1, round 11" (`docs/decisions.md`). `plan/M6-tasks.md`'s "M6-P1-f1, amended at round 11", with the in-place amendments that it names in "amended at round 10": the store bullet's pointer, the five routes not closed, the debugger row and the store plants. For the surrounding text: `assumptions.md` section 3 (*Another JVM* and its two ways, *Nothing outside the JVMS*), `unshared(p)` and `disjoint`'s writers, and the summary's 15.7 and 16.9.

Probes (the pinned JDK `openjdk 21.0.12.1`, Temurin `21.0.12.1+1`, under `build/p1-r11-review/`, git-ignored, seconds each, in `env -i LANG=C.UTF-8 TZ=UTC`; no `achates`, no change to the installed image):
- `rule.py`: my own reading of S1 to S5, written from the plan's table, not the architect's `store_rule.py`. It takes this container's `/proc/self/mountinfo` and the judged paths (the ancestors of the home's real path, the home walked without following links, and each step of each link's resolution). It also applies the rows to 15 tables derived from this container's own (`rows.py`). For (a) and (e).
- the container's posture: `ops/lib.sh`'s `set_run_args` and the lanes' arguments; `/dev`; the runtime's sockets; the JDK that Gradle and `java` resolve to. For (a).
- an evidence-like JVM (the worker's options from section 5's list), whose `/proc/<pid>/maps` gave the files that it maps outside the home, with their owners and stores; an overwrite of its perf-data file during a run. For (c) and O3.
- `jdb` writing a frame during `inc(5)`'s activation, for F1.
- the kernel's source at `v6.14` (`fs/ext4/inode.c`, `fs/overlayfs/inode.c`, `mm/shmem.c`, `fs/proc_namespace.c`), read for (b). The host runs `6.14.0-37-generic`.

## 1. Round 10's observation, against round 11's placement

| # (round 10) | Where 17.1 to 17.4 say it went | Checked against the text |
|---|---|---|
| **O5** (the owners check reads `uid_map`/`gid_map` and `FileStore.type()`. An **idmapped mount**, and an **overlay with a FUSE or bound lower**, show other owners or bytes while both pass. Blocked here three ways. 16.9 (a), every walked directory on the mount of `/`, closes it, or a sentence naming the no-mount precondition) | 17.1 (O5 with S14, one class); 17.2 rows 1 to 3; 17.3; 17.4's idmapped and overlay rows | **Placed.** `assumptions.md` section 5 now judges every entry on the one mount at `/`, with no other mount on the way "whatever its kind" (16.9 (a), S3). It names that mount's kinds (S4), refuses an idmapped mount of its store (S5), and names the precondition: the root "which only a process with the administrator's rights can replace", "a store mounted later can rest on bytes that the user changes". O5's on-the-way cases (an idmapped mount at the home; an overlay over FUSE at `lib/`) are refused by S3, and an idmapped root by S5. O5's overlay with a FUSE lower *at the root* is NOT CLAIMED as the system's. I agree: in the initial user namespace only root makes the root's overlay (§3(a)). Both of the options that I gave are taken: (a), and the sentence |

## 2. The property

Round 11 keeps round 10's property and makes its owners clause concrete:

> **Every execution that the text places inside A, on any JVM, agrees with the model's outcome by `same-behavior.md` section 3. The evidence JVM and the tool's own JVM run the pinned JDK's image, checked by its bytes and established, by a rule that judges each entry by what decides who can change it, to be one that a non-root, uncapable user cannot change, under a fixed command line and an environment that the runner builds. Every entry that the rule judges is on the one store at the root of the runner's view, of a kind whose owners and modes the kernel checks as the rule reads them, with no idmapped view of that store. A document that the claim is about is one that `achates extract` wrote on that image.**

The two ways and the eight items are unchanged (17.6). Round 11 changes only which views of a store the rule trusts to show the owners and modes that decide who changes the bytes.

## 3. What I attacked, and what held

### (a) The store rule: a view the user can change, a member of 17.1's class accepted, the pinned image refused

**The pinned image is accepted in the project's container.** I measured it independently (appendix). The table has 50 mounts and exactly one at `/`: id 930 here, against the architect's 964, so another container instance of the same shape. Its type is `overlay`, its own options `rw,relatime`, its device `0:64`. The 544 paths that the rule judges are `/`, `/opt`, `/opt/java`, the home's 541 entries with the home itself, and each step of the 205 links. No mount other than `/` has one of them as its mount point. No mount of `0:64` other than `/` exists. None of the 50 mounts is `idmapped`. `lstat` finds all 544 paths on `0:64`. The real path of the home is `/opt/java/openjdk`. Part 4's tool image is the same home: `JAVA_HOME=/opt/java/openjdk`, `java` resolves there, and no Gradle toolchain is configured. `ops/lib.sh`'s `set_run_args` mounts the repository, `/home/agent` and `/cache`. The lanes' `ACHATES_DOCKER_ARGS` (T, TL, L1, L2, S1, S2) set memory and CPUs only. So no lane puts a mount on the way, as 17.3 says.

**17.4's rows hold by my reading.** Of the 15 tables in `rows.py`, the accepted ones are this container's table, a root of `ext4`, an idmapped mount of another device off the way, and an escaped mount point off the way (`/opt/java\040x`). The others are refused, each by the row that 17.4 names:

| Table | Row |
|---|---|
| a root of `zfs`, of `fuse.sshfs`, of `cifs` | S4 |
| an idmapped root | S5 at `/` |
| the root's `0:64`, idmapped, at `/mnt/u` | S5 |
| `cifs` at `/opt` | S3 |
| a bind at the home; a file bound at `release`; a mount at `legal/java.base`, a link's end | S3 |
| two mounts at `/` | S2 |
| a line with no `-` | S1 |

These rows are my reading of the plan, not the builder's code.

**No route with the user's rights.** The rows close each way that a non-root, uncapable user in the initial user namespace has to put a view on the way. I read these from the tools' rules and the kernel's, not measured here, where every helper is absent:
- `fusermount` needs write access to its mount point. Every judged directory is root's with no group or other write, and a judged file is not writable either.
- `udisks` mounts under `/media` or `/run/media`.
- An `fstab` `user` entry is the administrator's grant, named as route 1.
- A mount in a user namespace that the user makes does not propagate back into the runner's view.
- The runner cannot be placed in a mount namespace that a user namespace of the user owns. Entering one, or entering the initial user namespace again, needs `CAP_SYS_ADMIN` there.
- An idmapped mount needs `CAP_SYS_ADMIN` over the store's user namespace (`can_idmap_mount`, which the architect read). For the root's store that namespace is the initial one.

So an entry on the root's store, of a listed kind, shown as root's with no group or other write, has bytes that only root changes. The exception is what root grants beyond it, which the text names (route 1).

**17.1's class.** Each member is refused where the runner can see it, or marked NOT CLAIMED as the system's where it cannot. That holds for an idmapped mount, at the root (S5), on the way (S3) or off the way of the root's store (S5). It holds for FUSE, the network stores and the stores whose options set their modes, at the root (S4) or on the way (S3), and for a listed kind on the user's bytes on the way (S3). The NOT CLAIMED ones are the root's device or layers, an idmapped mount in another namespace, and a mount made after the check. One more unseen case is the system's too: a runner chrooted into a directory that is a bind of the root's store does not see an idmapped mount of that store outside its root (`/proc/self/mountinfo` prints only mounts reachable from the process's root). Only root makes the chroot and the mount. A chroot into a plain directory shows no mount at `/`, and S2 refuses it. Nothing accepted is the user's.

### (b) The list and each kind's reason

I found no kind whose shown owners or modes do not decide who changes its bytes. All five keep, or show, an owner and a mode that the kernel checks on every access through the mount, and the rule reads exactly those.
- **`overlay`**: as stated. `ovl_permission` (`fs/overlayfs/inode.c`, v6.14) runs `generic_permission` on the overlay inode with the caller's credentials, then `inode_permission` on the real inode with the mounter's (`ovl_override_creds`, through the layer mount's idmap). A write to a lower file asks the mounter only to read it, for the copy-up, never to write the lower. So "checks each access against them with the caller's rights (and again on the layer, with its mounter's); a write copies the entry up" is accurate. A layer seen through an idmapped mount shows mapped owners. That is "what its layers rest on", route 2.
- **`tmpfs`**: as stated. `shmem_fill_super` gives the root inode `sbinfo->uid`, `gid` and `mode` and nothing else (`mm/shmem.c` 5113 to 5118). `tmpfs` allows idmapped mounts (`FS_ALLOW_IDMAP`, line 5349), so S5 matters for a `tmpfs` root and catches it.
- **`ext4`, `xfs`, `btrfs`**: "No mount option shows other owners or modes, or skips the check" is true of `xfs` and `btrfs`. It is inexact for `ext4`'s `nouid32`, which shows the low 16 bits of each owner. The kernel then checks what it shows, so the rule holds (O1).
- **`idmapped` in the table**: `show_vfsmnt_opts` (`fs/proc_namespace.c` 83 to 84) prints `,idmapped` among a mount's own options, unconditionally, as S5 reads it.

### (c) Section 5's reworded routes

The brief asks for a false statement, or a route among them that is the user's rather than the system's. **I found neither.**
- **Route 1**: "what its administrator does to the image during a run, and what it lets the user do beyond the owners, the modes and the mounts that the runner reads (`sudo`, or a mount on the way made after the check, which an `fstab` entry marked `user` allows)". The post-check mount routes that the user has are the administrator's grants: `fstab` `user`, `udisks` policy, `sudo`, membership of the runtime's group. `fusermount` cannot mount on a judged path (above), and an automount point on the way is an `autofs` mount at the check, which S3 refuses. Here `/etc/fstab` is unconfigured, no FUSE or `udisks` helper exists, and no runtime socket is in the view (`/var/run/docker.sock` and `/run/containerd/containerd.sock` absent). True, and the system's.
- **Route 2**: "what the store at the root rests on … the device that holds it and who may write that device, or an overlay's layers and what they rest on (a container's layers are directories of its host, which the runner does not see)". Here `/dev` holds no block device, and `/var/lib/containerd` and `/var/lib/docker` are absent from the view. The layers' directories are not seen. Their store is: seven binds of the host's `ext4` (`8:2`) show its paths (`/home/wenye/...`, `/var/lib/docker/containers/...`), each a subtree that the user cannot leave by `..`. True as worded, of the directories, and the system's (O2 for the one consequence).
- **Route 3**: "the C library and the dynamic linker, outside the home". These are mapped, root's, on `0:64`, in root `0755` directories: `libc`, `libm`, `libdl`, `libpthread`, `librt` and `ld-linux`, as round 9 measured. `/etc/ld.so.preload` is absent and `/etc/ld.so.cache` is root `0644`. True, and the system's. The launch also runs and maps other things outside the home (O3). The system's ones are like the C library. The user's one is a perf-data file, which holds counters and was measured harmless.

### (d) The debugger sentence, as reworded

- **"a process of the same user can trace the evidence JVM and write its frames or its heap where the system lets it (a system that lets a process trace only its own descendants still lets the runner's caller, or a debugger that started the runner)"**: true. The evidence JVM is a child of the runner and a descendant of its caller. Under `ptrace_scope` 1, Yama allows an ancestor, and the JVM is dumpable: it is not set-id and holds no capability (uid 1000 throughout, `CapEff` 0, measured). `/proc/<pid>/mem` and `process_vm_writev` go through the same check (read, not measured). Writing the JVM's own perf-data file needs no trace permission (O3); it is neither a frame nor the heap.
- **"an execution during whose activation a debugger writes a frame or the heap is outside A whatever the launch (*Nothing outside the JVMS*, section 3)"**: it now has the standing condition's own words ("While the activation runs … no agent or debugger that writes a frame or the heap"), which closes N21. **But read as written it narrows 15.7's item 5 (F1, §4).**

### (e) 17.6 and 17.7 against the text

- **17.6** ("Round 11 adds no item and changes none … moves no execution across A's boundary"): true of the store rule, the routes and the tests' sentence. They decide whether the runner starts, not what A is. For the debugger sentence it holds on the reading that 17.5 intends (the pinned evidence JVM) and fails on the literal one (F1). With F1's repair it holds without condition.
- **17.7**: item 2 matches the text. FUSE is in round 11's refused kinds. The removable volume is now refused by S3 and its route reworded. 16.9 (a) is taken with the kind and the idmapped views. N21's words are in. (b) and (c) are not taken. Item 3's eight items stand, with the qualification. Item 4's twenty-two reviews: 20 files exist and round 11 adds two. Item 5's "new at round 11" matches: the root's store, of a listed kind, and "only a change of the promise's text" (the text refuses any kind outside the list). No mismatch.

## 4. The finding

**F1 (round 11). The debugger sentence, read as written, puts outside A an execution that section 3 puts inside it on another JVM.** Section 5, *The controlled launch*: "…and an execution during whose activation a debugger writes a frame or the heap is outside A whatever the launch (*Nothing outside the JVMS*, section 3); the runner does not close that route."

On the pinned JVM this is true without exception. 15.7's qualification says so, and *Nothing outside the JVMS* binds the execution. On another JVM, section 3's *Another JVM* says that an execution satisfies A when "its own conditions hold" (A's entry conditions, the run conditions of A's words, *The Flight Recorder*) and one way holds. The first way: "The standing conditions … are conditions on that execution of the pinned JVM." *Nothing outside the JVMS* is a standing condition, not one of the execution's own. 15.7's item 5 (ii) states the consequence: on another JVM, the first way admits "an execution that breaks a standing condition that the first way asks of the pinned witness only: … an agent that writes a frame". Its qualification "must travel with any short form of this list". The sentence is such a short form, without it.

- **The scenario.**
  ```java
  static int inc(int x) {
      int r = x + 1;
      return r;
  }
  ```
  Take `inc(5)` on another JVM (a JDK 17, say). A debugger stops at `return r;` and sets `x = 99`: a frame write during the activation. The execution ends `ok 6`. The pinned JVM's `inc(5)`, with no debugger, satisfies A and ends `ok 6`. This execution's own conditions hold: no entry condition fails, `inc` has no reference parameter for a word's writer clause to bind, and no recording is on. So by the first way it is **inside A**, and the model's `ok 6` agrees with it. The sentence says it is **outside A "whatever the launch"**.
- **Measured on the pinned JDK**, standing in for the other JVM's run. `jdb` stops at `Inc:4` (`bci=4`). After `set x = 99`, `locals` shows `x = 99` and `r = 6`, and the program prints `inc(5)=6`. A debugger write to the heap outside every word's footprint behaves the same way. A write inside a footprint is outside A on every JVM by the word itself (`unshared(p)` and `disjoint` name "a JVMTI agent or a debugger").
- **The two readings.** The clause's subject is "an execution", which section 3 defines on any JVM ("On it, as on the pinned JVM, an execution is a run of the activation that the JVMS for SE 21 allows"). "Whatever the launch" reaches beyond the runner's own launch, to the user's deployments. That is the literal reading, and on it the sentence is false and narrows item 5 (ii). The paragraph's first clause names "the evidence JVM", and 17.5 says that "the paragraph stays about the pinned evidence JVM; on another JVM, item 5's qualification (15.7) applies as before". That is the reading on which it is true. The text does not carry the restriction into the clause that states A's boundary.
- **Not a soundness gap.** The literal reading claims less, never more, so no execution with a wrong model result enters A. But the text contradicts itself on that reading, and 17.6's "moves no execution across A's boundary" then fails for this sentence.
- **History.** "Outside A whatever the launch" entered at round 10 ("an execution that a debugger reaches is outside A whatever the launch"). My round-10 review checked the sentence against the pinned JVM only (`ptrace_scope`, *Nothing outside the JVMS*) and missed the other-JVM reading. Round 11's rewording kept the clause.
- **Repair** (wording, a few words; no change of meaning on the intended reading): "an execution **of the pinned JVM** during whose activation a debugger writes a frame or the heap is outside A whatever the launch (*Nothing outside the JVMS*, section 3; on another JVM, *Another JVM* says when)". Or "is outside A on the pinned JVM, whatever the launch".

## 5. The observations (none holding the round; for the person and the builder)

- **O1 (round 11). ext4's `nouid32` shows other owners than the store keeps; the rule holds anyway.** The plan's list (`ext4`: "No mount option shows other owners or modes, or skips the check") and decision item 3 say this. `fs/ext4/inode.c` (v6.14, `__ext4_iget`) reads `i_uid_high` only `if (!(test_opt(inode->i_sb, NO_UID32)))`. Under `nouid32` an entry stored with uid 65536 (low 16 bits 0) shows as uid 0, and an entry written back stores `fs_high2lowuid` with a high half of 0 (`ext4_fill_raw_inode`). The kernel checks the owner that it shows. Mount options are the superblock's, so every mount of the store shows and checks the same owner, and through none of them can the stored owner write a file that shows as root's. The stored owner returns only with a remount without the option (route 1) or through the device (route 2). The rule reads what the kernel checks, so it stays sound. The promise's own words ("keeps the owner and the mode of each entry itself and has the kernel check each access through the mount against them") are near enough. The plan's reason is better put as "the owner and the mode that the rule reads are the ones that the kernel checks, through every mount of the store".
- **O2 (round 11). 17.4's "changes nothing on the way" is false when the other store is what the root rests on.** The row "An idmapped mount … of another store, off the way: accepted: changes nothing on the way" fails when that store holds the root overlay's layers, or the file behind a loop device that holds the root. In this container the host's `ext4` (`8:2`) holds `/var/lib/docker/containers/…` (the binds' roots show it) and is in the view through seven binds. Whether the layers' `/var/lib/containerd` is on it too is not visible here. An idmapped mount of that store's root, mapping 0 to 1000, off the way, would let uid 1000 write a lower file that `/opt/java/openjdk` shows (a file not copied up is read from the lower). My rule, like the plan's, accepts that table (`rows.py`, "other dev idmapped at /mnt/x"). Only root makes such a mount (`CAP_SYS_ADMIN` over `8:2`'s user namespace, the initial one), so it is route 2 ("an overlay's layers and what they rest on"), the system's. Nothing changes in the text. The row's reason should read "the system's: what the root rests on" for that case.
- **O3 (round 11). The launch runs and maps more outside the home than "the C library and the dynamic linker".** One of these is the user's.
  - *The system's:* the shell that sets a batch's limit, `/bin/sh` → `/usr/bin/dash` (root `0755` on `0:64`), which runs before `java` and is not judged by the rule. glibc's locale data (`/usr/lib/locale/C.utf8/*`, `locale-archive`) and `gconv-modules.cache` are mapped into the evidence JVM. All are root's on the root store, in root `0755` directories (measured). They are the system's, like the C library, and route 3 could name them ("the C library, its data, the dynamic linker and the shell").
  - *The user's:* the JVM's perf-data file, `/tmp/hsperfdata_agent/<pid>`. It is the user's own (`0600`, in a `0755` directory of the user's) and mapped shared, because the fixed command line does not turn `UsePerfData` off. Any process of the user writes it with no trace permission, whatever `ptrace_scope` says. So the debugger sentence's "where the system lets it" is not the only gate on a same-user write into the evidence JVM's memory, though this one reaches neither a frame nor the heap.
  - *Measured:* a JVM computing a fixed value under the worker's options had all 32,768 bytes of its perf-data file overwritten with `0xFF`, 1.2 s into a 3 s run. Its output (`g=6004530937122920004`) and exit status (0) equal the control's. The file holds the counters that `jstat` and `java.lang.management` read. A write to it during the activation changes the JVM's state outside the JVMS, so on the pinned JVM it is outside A by *Nothing outside the JVMS*.
  - *Options for the person:* `-XX:-UsePerfData` on the fixed command line would remove the mapping. It is a change of section 5's "and nothing else" list, so a text change. Or the census note's route-3 row could record the file.

## 6. For the person

- **My round-10 O5 is placed** as 17.1 to 17.4 say (§1). Both options that I gave are taken: 16.9 (a) as S3, with S4's kinds and S5's idmapped views, and the no-mount precondition as a sentence.
- **One finding, F1 (§4).** The debugger sentence's "outside A whatever the launch", read as written, contradicts section 3's first way on another JVM (item 5 (ii)). It is the safe direction, not a soundness gap, and a few words repair it ("of the pinned JVM"). It dates from round 10.
- **No other finding.** The store rule accepts the pinned image in this container, measured independently: 544 paths, one `overlay` at `/`, nothing else on the way, nothing idmapped (§3(a)). I found no route with the tool user's rights to a view that the rule accepts and the user can change. Every member of 17.1's class that the rule accepts is one that 17.4 marks as the system's. The five kinds' reasons hold against the kernel's source, `nouid32` aside (O1, harmless). The reworded routes are true and each is the system's (§3(c)). 17.6 holds on the intended reading, and 17.7 matches the text (§3(e)).
- **Three observations**, none holding the round: O1 `ext4`'s `nouid32` and the reason's words; O2 17.4's "changes nothing on the way" when the other store is what the root rests on (route 2); O3 `/bin/sh` and glibc's data, the system's, and the user's own perf-data file, harmless as measured, which `-XX:-UsePerfData` would remove.
- The disposition is yours. The second opinion of round 11 (`promise-v4-second-r11.md`) follows.

## Appendix: the probes

`build/p1-r11-review/` (git-ignored), on the pinned JDK (`openjdk 21.0.12.1`, Temurin `21.0.12.1+1`), each about a second, in `env -i LANG=C.UTF-8 TZ=UTC`. No probe ran `achates`, and none changed the installed image.

**The mount table and the store rule** (`rule.py`, my reading of S1 to S5; `mountinfo.txt`):
```
home /opt/java/openjdk (real path)   judged paths 544   links 205
this container                       accepted (root overlay 0:64, 50 mounts)
mount points among judged paths      ['/']
idmapped anywhere                    []
mounts of the root's 0:64            [('930', '/')]
st_dev of the judged paths (lstat)   0:64 x 544
/, /opt, /opt/java, home             drwxr-xr-x root root
binds of the host's ext4 (8:2)       /cache, /achates-run (ro), /home/agent, /etc/resolv.conf, /etc/hostname, /etc/hosts,
                                     /home/wenye/projects/codetrans/achates   (roots /home/wenye/..., /var/lib/docker/containers/...)
```

**17.4's rows on 15 tables made from this one** (`rows.py`, `rows.out`):
```
this container                               accepted
root ext4                                    accepted
root zfs / fuse.sshfs / cifs                 refused S4
root idmapped                                refused S5: /
root dev idmapped at /mnt/u                  refused S5: /mnt/u
other dev idmapped at /mnt/x                 accepted        (O2)
cifs at /opt                                 refused S3: /opt (cifs)
bind at home                                 refused S3: /opt/java/openjdk (overlay)
file bind at release                         refused S3: /opt/java/openjdk/release (ext4)
mount at legal/java.base (a link end dir)    refused S3: /opt/java/openjdk/legal/java.base (ext4)
escaped /opt/java\040x (not on the way)      accepted
two at /                                     refused S2: 2 mounts at /
line without -                               refused S1
```

**The container's posture:**
```
ops/lib.sh set_run_args     -v $REPO:$REPO -v <home volume>:/home/agent -v $CACHE_VOLUME:/cache   (nothing at /opt)
lanes T TL L1 L2 S1 S2      --memory --cpus --cpuset-cpus only
JAVA_HOME ; java            /opt/java/openjdk ; /opt/java/openjdk/bin/java ; no Gradle toolchain
/dev                        core fd full mqueue null ptmx pts random shm stderr stdin stdout tty urandom zero (no block device)
docker.sock, containerd.sock, /var/lib/containerd, /var/lib/docker    absent
uid, groups                 1000, 1000 only; CapEff 0
```

**What an evidence-like JVM maps outside the home** (worker options from section 5's list, `maps/mapped.txt`; 7 files mapped in the home):
```
/usr/lib/x86_64-linux-gnu/{libc.so.6, ld-linux-x86-64.so.2}               root 0755, 0:64, dir root 0755
/usr/lib/x86_64-linux-gnu/{libm.so.6, libdl.so.2, libpthread.so.0, librt.so.1}   root 0644, 0:64
/usr/lib/locale/C.utf8/* (12), /usr/lib/locale/locale-archive              root 0644, 0:64
/usr/lib/x86_64-linux-gnu/gconv/gconv-modules.cache                        root 0644, 0:64
/tmp/hsperfdata_agent/<pid>                                                agent 0600, dir agent 0755   (O3)
/etc/ld.so.cache root 0644 ; /etc/ld.so.preload absent ; /bin/sh -> /usr/bin/dash root 0755, 0:64
perf-data overwrite         control: g=6004530937122920004 exit 0
                            32768 bytes of 0xFF written 1.2 s into a 3 s run: g=6004530937122920004 exit 0
```

**A debugger frame write during `inc(5)`'s activation** (`dbg/`, `javac -g`, `jdb`, F1):
```
Breakpoint hit: "thread=main", Inc.inc(), line=4 bci=4        4  return r;
 x = 99 = 99
Method arguments: x = 99    Local variables: r = 6
inc(5)=6
```

**The kernel's source at `v6.14`** (`ksrc/`):
```
fs/overlayfs/inode.c  ovl_permission: generic_permission(&nop_mnt_idmap, inode, mask) with the task's creds;
                      ovl_override_creds; a write to a lower-only, non-special file asks MAY_READ instead;
                      inode_permission(mnt_idmap(realpath.mnt), realinode, mask)
mm/shmem.c            5113-5118 root inode S_IFDIR|sbinfo->mode, i_uid = sbinfo->uid ; 5349 FS_ALLOW_IDMAP
fs/proc_namespace.c   83-84 if (is_idmapped_mnt(mnt)) seq_puts(m, ",idmapped");
fs/ext4/inode.c       __ext4_iget: i_uid = i_uid_low; if (!(test_opt(sb, NO_UID32))) i_uid |= i_uid_high << 16
                      ext4_fill_raw_inode, NO_UID32: i_uid_low = fs_high2lowuid(i_uid); i_uid_high = 0
```

`make check-promise` fails exactly the three draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`), as it must until the approval.
