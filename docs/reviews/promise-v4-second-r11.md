status: findings for the person (promise v4, round 11, second opinion; no approval or rejection)

# M6-P1 — promise v4, second opinion, round 11

2026-10-14. Reviewed `fccadd30`, limited to `git diff ac629089 HEAD -- docs/promise/`, summary section 17, decision **M6-P1, round 11**, and M6-P1-f1's round-11 subsection with its named in-place amendments. The promise diff changes one paragraph of `assumptions.md` section 5. This is a review of the text and planned construction, not certification of the runner implementation.

**Independence.** I read my round-10 second opinion, the permitted architect/second-opinion STATUS lines and Needs-a-human entries, hash/date history only, the M6 plan and relevant task sections, PLAN §9/§11.7/§13, the ownership value/call rules, and the promise's relevant definitions and evidence clauses. Summary 17.1 supplied the other review's round-10 O5: idmapped mounts and overlays over user-controlled stores. Section 17 also supplied its prior outcome and the latent directory-link observation in 17.8; the permitted decision and STATUS entries repeated prior topics/outcomes. My own round-10 report and the requested meaning checklist, 15.7, contain earlier attributed topics. **I read no other review file, no other reviewer's probe source, no subject-bearing git history, and no round-11 result of the other reviewer.** In particular, no `build/p1-r*-review/` directory was opened. All new probe source is my own.

**Property.** Every execution covered by A must agree with its accepted method's model under the complete outcome relation. The image rule and its explanation must distinguish the protection it establishes from environmental obligations it leaves unchecked, without silently changing A or the eight-item account.

**Result.** The original S14 CIFS construction is refused, and N21 is answered in the evidence-JVM context. **S15 remains: the rule accepts members of section 17.1's class at the root, including a listed filesystem on a user-writable image; the text expressly leaves those unchecked, but also calls the class closed by construction.** This is a construction/description finding, not a new execution inside A with a wrong model result. I found no ninth independent intended change to v2's model claim.

## 1. S14, the rows and the installed pin

An independent transcription of S1–S5, given mount-table text and the judged paths, produced these results. These are checks of the written rule, not runs of the unmerged implementation.

| Construction | Result |
|---|---|
| This container's actual table and pinned-home paths | Accepted |
| S14's CIFS mount at `/opt`, with the home below it | S3 |
| CIFS as the root store, including `noperm` | S4 (type alone suffices) |
| Root types `nfs`, `nfs4`, `9p`, `virtiofs`, `fuse`, `fuseblk`, `fuse.sshfs`, `smb3`, `vfat`, `zfs`, `rootfs` | S4 |
| Root types `ext4`, `xfs`, `btrfs`, `tmpfs`, `overlay` | Accepted |
| Separate `ext4` at `/opt` | S3 |
| Root idmapped; same device idmapped at `/mnt/u` | S5 |
| Another device idmapped off the judged paths | Accepted |
| Unreadable/malformed table; zero/two root mounts | S1; S2 respectively |
| Root `ext4` on `/dev/loop0` backed by the user's image | **Accepted: S15** |
| Root `overlay` over the user's FUSE lower | **Accepted: S15's layer variant** |

The 28 text cases have assertions for their specified result; they are small synthetic inputs, not mounted filesystems or an expanded evidence population. The CIFS-root case's recorded table need not include `noperm`: S4 refuses either way. The positive pinned-image check independently walked the links component by component, retaining intermediate directories, and found:

| Measurement | Result |
|---|---|
| Home entries, including the home | 88 directories, 248 files, 205 links |
| Paths judged, including ancestors and link resolutions | 544 |
| Owner/mode/kind failures | None |
| Mount table | 50 mounts; exactly one at `/`, `overlay`, device `0:64` |
| Other mounts on judged paths; idmapped mounts | None; none |
| Devices of the judged entries | All `0:64` |
| Process | uid 1000, zero permitted/effective/inheritable/ambient capabilities; both maps `0 0 4294967295` |
| Namespace creation | Both `unshare -U true` and `unshare -m true` refused |

Thus I found no false refusal of the project's installed pin. The fresh root mount id is 942, rather than the architect's 964; the rule rightly does not pin that id. Before/after content digests of the installed home agree. That digest is an equality control, not the builder's canonical image-pin encoding.

Linux 6.14's `show_vfsmnt_opts` puts `idmapped` among the mount's own options; `show_mountinfo` prints the superblock's device number. `can_idmap_mount` requires administrative capability over the superblock's user namespace. These support the specified S5 field and the distinction between mounts of the root store and unrelated mounts. They do not reveal hidden layers or their writers. Sources: [mount reporting](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/proc_namespace.c), [mount idmapping](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/namespace.c).

## 2. S15 — moving user-changeable backing bytes to the root passes the rule

**Where:** section 5's image-protection claim and reworded routes; summary 17.1, 17.3, 17.4, 17.6–17.7; the round-11 plan's S2–S5 and justification for the root alone; decision round 11's class-closure claim.

**Concrete installation scenario.** Before the runner starts, an administrator/runtime installs a root filesystem from an ext4 image that remains writable by uid 1000. The image contains the pinned JDK with uid-0 directories/files, no group/other write bits, and the protected links. The runner runs as uid 1000 in the initial user namespace, without capabilities. Its view has one root mount and no other mount on a judged path. For example, the relevant mount-table row is:

```text
1 0 7:0 / / rw - ext4 /dev/loop0 rw
```

S1–S5 accept this row. The initial contents can pass the byte hash and the internal metadata can pass the entry rule. The user retains an ordinary writable descriptor/path to the backing image, on the host or through an off-path volume. Changing that file does not require `sudo`, a new mount, removal of the root, or an administrator acting during the run. Selecting the root initially is the administrator's action; writing its backing file afterward can be the user's.

**Measured primitive, not a mounted-JVM demonstration.** Under `build/p1-r11-second/`, I created an unmounted 8 MiB ext4 image as uid 1000, with `mkfs.ext4 -E root_owner=0:0`. `debugfs` installed `/payload` with uid/gid 0 and mode `0444`. Its initial nine data bytes were `before00\n`. `debugfs bmap /payload 0` identified data block 1618 at block size 1024. An ordinary `os.pwrite` to the user-owned image at that block changed the bytes to `after000\n`. A fresh `debugfs cat /payload` read the changed bytes; the entire `stat /payload` output, including uid, mode, timestamps and inode checksum, was unchanged. The host image itself remained uid 1000, mode `0644`.

This measures the independent write authority over the backing bytes. It does **not** measure cache coherence of an actively mounted ext4 image, execution of a modified JVM, or a resulting outcome mismatch. Mounting is unavailable here; directly altering a mounted filesystem can give inconsistent results. None of those limitations makes the backing file protected by its internal inode's mode. The rule's synthetic root-loop case accepts the relevant table without inspecting that authority.

The overlay variant is explicitly in 17.1 too: a root overlay whose lower store is served by the user can initially report uid-0 protected entries and pinned bytes. The same-user server can subsequently give other bytes. S4 sees `overlay`; S5 checks the overlay's device, not its layers. The read-only overlay permission check does not attest the server or prohibit changes through another view. Linux documents that changing underlying layers while mounted leaves overlay behavior undefined; that is a requirement on the environment, not something this check establishes. [Linux 6.14 overlay documentation](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/Documentation/filesystems/overlayfs.rst).

**What is already candid, and what is still wrong.** Section 5 now explicitly leaves the root's backing device/layers unchecked, and 17.4 marks these exact root cases **NOT CLAIMED**. I am not reporting a missing exception in that table. The inconsistency is between that deliberate boundary and the claim that the entire 17.1 class is closed by construction, or an unqualified reading of “checks that the image cannot change.” The root rule filters the class; it does not close it. The fact that a runtime chose a store does not imply that only an administrator can change its backing bytes.

This also answers the brief's request for a route among section 5's reworded routes that is the user's. The backing route above is one, despite being called “the system's.” The system controls the original configuration; the subsequent write authority may belong to the ordinary user. Unlike S14 last round, the draft now names the route. That is useful disclosure, but it is a residual environmental obligation, not a mechanically established protection.

**Needed disposition:** either establish the missing backing protection for admitted installations, or consistently describe a conditional guarantee and explicitly present the accepted user-writable-root cases among the obligations being approved. In the latter reading, remove the whole-class closure claim and qualify 17.7 item 5's shorthand that only root can change an admitted image. I do not prescribe an unimplementable walk of host layers: the draft correctly observes those paths are not visible here. No promise text is edited by this review.

## 3. Each kind's reason, the routes and N21

I checked the relevant Linux 6.14 permission paths, not merely the filesystem type strings:

| Kind | Assessment of the stated reason |
|---|---|
| `ext4` | File/directory inode operations use the VFS permission path and POSIX ACL machinery. No CIFS-like mode-bypass route found in the inspected code. This establishes access through the mounted inode, not backing-device integrity. |
| `xfs` | Likewise: the inspected file/directory operations fall through to the VFS permission check. Same backing qualification. |
| `btrfs` | `btrfs_permission` adds read-only refusals and then calls `generic_permission`. S5 uses the mount's superblock device number, not a guessed `stat` device identity for an individual subvolume. No subvolume bypass demonstrated. |
| `tmpfs` | Its regular inode operations use the generic permission path. `uid`, `gid`, `mode` initialize the root directory's own attributes; they are not CIFS-style fabricated ownership for every entry. No contrary route found. |
| `overlay` | `ovl_permission` checks the caller against the overlay inode, then the underlying operation using the mounter's credentials. This supports denial of a direct write through the protected overlay. It does not establish who can change a layer through another view: S15. |

Sources: [VFS permission dispatch](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/namei.c), [ext4 file operations](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/ext4/file.c), [ext4 directory operations](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/ext4/namei.c), [XFS inode operations](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/xfs/xfs_iops.c), [Btrfs permission](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/btrfs/inode.c), [tmpfs implementation](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/mm/shmem.c) and [mount-option documentation](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/Documentation/filesystems/tmpfs.rst), [overlay permission](https://kernel.googlesource.com/pub/scm/linux/kernel/git/torvalds/linux/+/v6.14/fs/overlayfs/inode.c). These reads do not certify every configuration of every kernel version.

The exclusions of separate mounts and unlisted root kinds are conservative. A correctly protected separate `/opt`, or a root on ZFS, can be refused without a false model claim; 17.7 now discloses that availability cost. A hash does not override S3 or S4. I found no additional false reason requiring another kind to be admitted.

The administrator's later grants/actions and external C-library route remain real limits. Removing `LD_PRELOAD`/`LD_LIBRARY_PATH` from the launch environment closes selection by those variables; it does not attest the external library files. I found no new contrary statement in that scoped explanation. S15 is the reason not to read “the system's” as “inaccessible to the user.”

**N21 is answered.** The debugger sentence now names writes to a frame or heap during the activation, matching the standing condition. A fresh control launched Java with the specified worker flags and only `LANG=C.UTF-8`, `TZ=UTC`; its uid-1000 parent read four bytes (`7f454c46`) from `/proc/<pid>/mem` using a read-only descriptor under `ptrace_scope=1`, then let it print `inc=6`. No memory was written. This confirms access survives disable-attach; as last round, it is not a measurement during the tiny `inc` activation. [Yama's documented relationship rule](https://docs.kernel.org/admin-guide/LSM/Yama.html) supports the caller/ancestor explanation, subject to the other access conditions.

The paragraph concerns the pinned evidence JVM. Generalizing “outside A whatever the launch” to every JVM would conflict with 15.7 item 5's first-way qualification: an agreeing execution on another JVM can remain covered even when its own execution breaks a standing condition imposed only on the pinned witness. Read in its evidence context, the revised sentence adds no such restriction. A read-only debugger, or one detached before entry, is no longer excluded merely for having reached the process.

## 4. Sections 17.6–17.7, validation and handoff

**17.6:** the diff changes the evidence construction and its explanation, not A's definition. S15 does not establish an in-A mismatch or a ninth independent meaning class. It prevents equating this construction with an unconditional immutable-image guarantee. A benign `inc(5)` on an otherwise admissible JVM does not change model meaning because its JDK sits on a separate protected mount; the new runner can simply refuse to generate fresh evidence there.

**17.7:** the checklist retains the provisional operator answers, eight-item list and other-JVM qualification, complete draft, prerequisite runner merge/recomputation, earlier answers and deferred census. The separate-mount and unlisted-root refusals are newly explicit. Item 2 names the backing route, but item 5's “no one but root can change it” needs the same qualification; otherwise the person is given a stronger description of accepted installations than S1–S5 establish. The person decides whether that residual obligation is acceptable. This report supplies neither approval nor rejection.

Scratch records: `build/p1-r11-second/probe.py`, `results.json`, `mountinfo.txt`, `user-root.img`, `ReadOnly.java`, `debugger.py`, `debugger-results.json`, `worker-maps.txt`, and the versioned kernel sources under `sources/`. API/spec observations are recorded here within reviewer paths. The complete filesystem probe took 0.389 wall s, including two content digests at 0.168 s each; Java compilation took 0.263 wall/0.435 child CPU s, and the worker control 0.032/0.037 s. No probe ran Achates or touched its store. The installed image was unchanged. No review set, fixture marker, gate, T1/T2 run, budget change or resource-limit change was added.

`make check-promise` fails exactly the three unapproved drafts (`assumptions.md`, `same-behavior.md`, `soundness.md`). Foreground `make t0`, using the container's own `ACHATES_CACHE`, passed: wall 4.3/180 s, judged CPU 4.7/120 s, f1.00, Q2/1; every step ok, Gradle memoized, no affected fixture/differential result. `git diff --check` is checked before committing; the ordinary hook runs T0 again.

The round-11 second-opinion step is complete. Parent M6-P1 remains in progress for disposition, any revision, the person's approval, runner merge and post-approval acceptance. The specific **no gate** instruction governs this session. No trusted implementation path changed, so no implementation review request is created. Nothing is pushed.
