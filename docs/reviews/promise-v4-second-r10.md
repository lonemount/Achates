status: findings for the person (promise v4, round 10, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 10

2026-10-14. Reviewed `d6ba8b77`, limited to `git diff bbc2d294 HEAD -- docs/promise/`, summary section 16, decision **M6-P1, round 10**, and M6-P1-f1's round-10 amendment with its in-place changes to parts 3 and 4. This reviews the promise and the planned construction, not the unmerged runner's implementation.

**Independence.** I read my round-9 second opinion, the permitted architect/second-opinion STATUS lines and Needs-a-human entries, hash/date history only, the M6 plan and relevant task sections, PLAN §9/§11.7/§13, the ownership value/call rules, and the changed promise clauses with their surrounding definitions. Summary 16 supplied the other review's round-9 F1 and O1–O4: link modes, compiler keys, the owners' view, dynamic libraries and debugger access. The decision and permitted STATUS lines repeated those topics and the prior outcomes. I read no other review file, no other reviewer's probe source, no commit subject, and no round-10 result of the other reviewer. The new scratch sources are my own; I did not open any `build/p1-r*-review/` directory.

**Property.** Every covered execution must agree with its accepted method's model under the complete outcome relation. The image checks must establish the protection they claim under the user's actual rights, and the explanations of those checks must preserve the existing boundaries of A and the eight-item account.

**Result.** S13 is answered by the rule by kind and its positive pinned-image plant. The extraction-origin, individual-key, tool-archive and eight-item notes are addressed as recorded below. I found **S14**, a filesystem-permission scenario that the new owners/store rule accepts without establishing protection, and **N21**, wording that overstates the debugger exclusion. No execution inside A with a wrong model result was found. These are findings for the person, neither approval nor rejection.

## 1. S13 answered: the ordinary installed links pass

A fresh read-only walk of the installed pin found:

| Check | Result |
|---|---|
| Kinds, counting the home | 88 directories, 248 regular files, 205 symbolic links |
| Owners; directory/file group or other write | All root; no such write bit |
| Installed links and their traversed targets/parents | Pass the revised ownership/mode conditions |
| Old mode rule applied to the link itself | 205 refusals |
| Java NOFOLLOW view of `legal/java.compiler/ADDITIONAL_LICENSE_INFO` | uid 0, mode 41471 decimal (`S_IFLNK | 0777`) |
| Java file-store type there | `overlay` |

The revised rule does not confuse a link's own mode with its target's. Its demand to judge every intermediate directory and link matters, including a component visited before `..`; an implementation that checks only the final normalized target would not implement the text. I found no further false refusal among the pin's entries. This is an independent metadata check, not a pass of the builder's code.

The sticky-directory refusal remains appropriately conservative. A scratch hard-link pair had the same inode, link count 2 and mode `0444` through both names after changing one: a second name is not a second set of permissions. The missing-end, loop, fifo, socket and device rows are explicit refusals. Their function-level plants remain the builder's acceptance work; I did not fabricate root-owned scratch entries or claim to exercise those plants here.

Both process maps were `0 0 4294967295`; real/effective/saved/filesystem uid was 1000, and permitted, effective, inheritable and ambient capabilities were zero. `unshare -U true` failed with `Operation not permitted`. No FUSE or CIFS mount was present and `/dev/fuse` was absent. The map and FUSE checks address the named mechanisms; they do not establish the general filesystem conclusion, as S14 shows.

## 2. S14 — a non-FUSE filesystem can display protective modes without enforcing them

**Where:** M6-P1-f1, amended at round 10, the directory/file rows and *The file store keeps its own record*; `assumptions.md` section 5's protection claim; summary 16.4, 16.6 and 16.7.

**Concrete scenario, inferred from primary documentation and source; not mounted here.** Before the run, an administrator mounts a writable SMB share at a root-protected path such as `/opt/review-jdk`. Its options include `nounix,uid=0,gid=0,file_mode=0755,dir_mode=0755,noperm,exec`; its mount credentials have server-side write permission. The user has no mount/unmount privilege. The share initially supplies the pinned home's relative paths and bytes. Legal-file links may be materialized as regular copies: the specified image hash follows links and hashes relative paths and readable contents, not inode kind.

The proposed checks see identity uid/gid maps, a uid-1000 process with no capability, root-owned `0755` files/directories, and store type `cifs`, which is not in the FUSE refusal. Nevertheless that user can open a file for writing through the existing mount: CIFS `noperm` bypasses client mode checks, while the server evaluates the mount credentials. The reported modes are mount-selected when Unix extensions are absent. [Linux CIFS documentation](https://docs.kernel.org/admin-guide/cifs/usage.html#cifs-vfs-mount-options).

This also follows directly from `cifs_permission`: under `CIFS_MOUNT_NO_PERM`, it returns success except for the execute-bit check. A write request does not reach `generic_permission`. [Linux CIFS permission implementation](https://github.com/torvalds/linux/blob/master/fs/smb/client/cifsfs.c).

After the hash check, the user can replace `bin/java` through the still-mounted directory, or change a file that a later JVM read uses. No administrator acts during the run, no mount is removed or replaced, and no C-library or debugger route is involved. Thus none of section 5's three stated exceptions describes this action. The earlier installation of the mount is a prerequisite, as installing `fusermount` is for the explicitly refused FUSE route; the subsequent write is the user's ordinary operation.

This is a gap in the proposed construction, not a demonstrated in-A mismatch or a failure attributed to unimplemented code. The scratch JSON records the rule's input tuple, not an actual CIFS measurement. The scenario is within this round's class: the modes being inspected do not decide who can change that entry. PLAN §9's runs on this container's `overlay` filesystem cannot establish the broader assertion.

**Needed:** define the filesystem/enforcement boundary of the rule and refuse unsupported cases, or explicitly state and account for the additional environmental obligation. A FUSE-only exclusion does not close this class. Adding only `noperm` to a blacklist would still need an argument about bytes changed through a remote server or another client. Any chosen narrowing or newly assigned responsibility belongs in 16.7; treating it silently as one of the existing three routes would leave the current words inaccurate. No promise edit is made by this review.

## 3. N21 — debugger “reaches” is broader than the standing condition

Section 5 now correctly distinguishes disabled HotSpot attach from operating-system debugging. However, it says that an execution a debugger **reaches** is outside A. Section 3's *Nothing outside the JVMS* prohibits changes during the activation, specifically a debugger that **writes a frame or the heap**. Read-only observation, or a debugger detached before entry, does not by itself violate that condition. `inc(5)` can still return 6 with all its conditions intact.

Measured control: a Java process launched with exactly the proposed worker flags and an environment containing only `LANG=C.UTF-8` and `TZ=UTC` waited for input, then evaluated `inc(5)`. Its uid-1000 parent opened `/proc/<pid>/mem` read-only and read four bytes from the Java executable's mapped header (`7f454c46`), then released it; it printed `inc=6`. No JVM memory was written. This establishes access despite disable-attach, including under this container's `ptrace_scope=1`; it is not a measurement of a debugger during the tiny `inc` activation. The corresponding specification scenario is a read-only inspection during an activation followed by normal completion.

The restriction to descendants at Yama mode 1 is a default relationship rule, with explicit exceptions; it does not remove a launching ancestor's access. The user can launch a runner under such an ancestor. Consequently a proposed check that merely refuses mode 0 would not establish absence of debugger access. The draft does already say that the runner does not close debugging. [Linux Yama documentation](https://docs.kernel.org/admin-guide/LSM/Yama.html).

Use the standing condition's **writes during the activation** wording when explaining the exclusion. Keep this paragraph about the pinned evidence JVM: generalized to all JVMs, it would also need the existing first-way qualification in section 3 and summary 15.7 item 5. That qualification can admit an agreeing execution on another JVM even when the standing condition is not imposed on that execution itself. I read the paragraph's evidence context as retaining that qualification, not as a deliberate ninth change of meaning.

## 4. The three unclosed routes, and the round-9 notes

The root-during-run and removable-mount exceptions are now explicit. A user actually removing a delegated mount can change path resolution, so those installations cannot support an unconditional assertion that the checked bytes remain fixed. Naming that exception is candid; it does not cover S14's ordinary write with the mount unchanged. This container's unconfigured `fstab`, absent FUSE tooling and refused namespace creation are local observations, not proofs about other installations.

The C-library and dynamic-linker wording acknowledges a real boundary: the worker mapped `ld-linux`, `libc`, `libm`, `libdl`, `libpthread` and `librt` outside the home, all root-owned with no group/other write here. The built environment removes the variable-selection route, not arbitrary changes to those external files. I found no false statement in the scoped claim that environment variables cannot select them for this clean launch. Other system resources also occur in the mappings, such as locale data; the paragraph does not claim a complete attestation of the operating system.

The requested disposition checks are:

| Round-9 point | Round-10 disposition |
|---|---|
| S13 and the installed image | Corrected by kind; positive acceptance test explicitly required; fresh census agrees |
| Extraction origin | Section 1 now distinguishes the prospective process/image check from retrospective document provenance; the byte-identical-document observation is retained |
| Each key by itself | Explicit callers and stores: `JvmRunner`; `DiffUnits`, `DiffCommand`, `EvidenceJudge`; both Harness keys; extraction unit/pack; javac, ECJ, kotlinc. Each has its own fixed-code assertion and red |
| Tool's archive | Section 1 and part 4 expressly allow the default archive and do not claim the evidence's clean command line/environment for the tool |
| Eight-item account | Item 8 still concerns production of the document; the every-command stop is operationally broader, not a new model relation |

For the archive distinction, a plain pinned-Java startup logged `java.lang.Object` from `shared objects file`; the worker's saved mappings contained no `.jsa`. This agrees with the new wording. The archive is omitted from the byte hash and covered by the permission rule, so the text must not be summarized as a hash attestation of every byte already mapped by the tool. I found no additional extraction-origin restriction beyond item 8 in the changed section 1.

Section 7's change from “another process” to `jcmd` is accurate for disable-attach. Its deferred fixture-initializer census remains explicitly necessary. The universal “no test meets” list must retain that qualification and the stated environmental boundaries; this review did not run that census.

The per-key requirement is answered in intent. My round-9 caution still applies to its replay: restoring a label only in a compile or extraction key needs a replay through that consumer; a worker-result replay alone cannot exercise it. Nothing here certifies the unmerged tests.

## 5. Sections 16.6 and 16.7, validation and handoff

I found no ninth independent intended change to v2's claim in this limited diff. The S13 repair, individual keys and explicit tool/evidence distinction implement or explain existing choices. S14 prevents treating the protection construction as established; N21 should be kept to the standing condition's actual scope so the eight-item account stays accurate. Section 16.7 carries the operator's provisional answers, rounds 9–10 choices, eight items with the other-JVM qualification, exact draft, prerequisite runner merge/recomputation, earlier answers and deferred matters. It is an approval checklist for the person, not an approval supplied here.

Scratch: `build/p1-r10-second/Probe.java`, `probes.py`, `results.json`, `worker-maps.txt`, `tool-default.txt`. The whole local probe script took about 0.66 wall s. Representative wall / child CPU seconds: Java compile 0.301/0.512; worker/access control 0.045/0.053; default-archive control 0.015/0.015; namespace refusal 0.001/0.001. Independent image walks and hashes took 0.218 and 0.207 wall s; hashes agreed before and after. The encoding is my equality control, not the builder's canonical pin encoding. The installed image was never modified.

No probe ran Achates or used its store; no shared cache was touched by probes. No new input count, budget or resource limit was introduced. Sources and API observations are recorded in this report within the reviewer's paths. No fixture marker, review set, gate, T1 or T2 run was added, following the specific brief. CIFS is a documented scenario, not a locally measured mount; no alternative JVM or implementation acceptance is claimed.

`make check-promise` fails exactly the three unapproved draft files (`assumptions.md`, `same-behavior.md`, `soundness.md`). Foreground `make t0` passed: wall 4.6/180 s, judged CPU 5.1/120 s, f1.00, Q2/1, every step ok, Gradle memoized and no affected fixture/differential result. `git diff --check` is checked before the commit; the ordinary hook runs T0 again.

The second-opinion step is complete. Parent M6-P1 remains in progress for disposition, any revision, the person's approval, runner merge and post-approval acceptance. The specific **no gate** instruction governs this session. No trusted implementation path was edited, so no implementation review request is created. Nothing is pushed.
