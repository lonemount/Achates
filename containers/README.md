# M5-T7a container profiles — ready for the person's trial

Both profiles and their diffs are derived from the **host's Docker CE 29.5.2**.
The operator supplied the remaining AppArmor rendering inputs on 2026-10-09;
the rendered baseline and namespace/mount profile now exist. Both compile
with AppArmor parser 4.0.1 without loading. The operator has confirmed the
host's runc and libseccomp versions; their captured sources and Ubuntu patches
match the probe baseline. The builder scope is complete. The person's full
trial check and M5-T7b review follow; M5-T7c still requires a passing full
check in its container. See "Check and its limits" and
`docs/notes/m5-t7a-container-baselines.md` for the hand-off.

## Source baseline

The operator supplied, 2026-10-09: Docker server 29.5.2;
`docker-ce` and `docker-ce-cli` `5:29.5.2-1~ubuntu.24.04~noble` from Docker's
apt repository; containerd.io 2.2.4-1, buildx 0.34.1-1 and rootless extras
29.5.2-1. The host is Linux Mint 22.2 (Ubuntu noble base), with AppArmor loaded
and Docker SecurityOptions `apparmor`, `seccomp,profile=builtin`, `cgroupns`.
These establish the source version, not the renderer's host-dependent inputs
or whether an already-loaded `docker-default` has been replaced since boot.

[Moby's Docker 29.5.2 tag](https://github.com/moby/moby/tree/docker-v29.5.2)
resolves to **568f755ebeb1ac9c6a8febbda6cd371ea0a9630b** (annotated tag object
b5c3467ddde0169d80aade06b47994dca8137fe6). All Moby files below are unchanged
bytes from that commit. `baseline/SHA256SUMS` records their hashes.

| Local baseline file | Path at that Moby commit |
|---|---|
| default.json | vendor/github.com/moby/profiles/seccomp/default.json |
| default_linux.go | vendor/github.com/moby/profiles/seccomp/default_linux.go |
| seccomp-renderer.go | vendor/github.com/moby/profiles/seccomp/seccomp_linux.go |
| seccomp-LICENSE | vendor/github.com/moby/profiles/seccomp/LICENSE |
| template.go | vendor/github.com/moby/profiles/apparmor/template.go |
| apparmor.go | vendor/github.com/moby/profiles/apparmor/apparmor.go |
| LICENSE | vendor/github.com/moby/profiles/apparmor/LICENSE |
| apparmor_default.go | daemon/apparmor_default.go |
| daemon-seccomp_linux.go | daemon/seccomp_linux.go |
| modules.txt | vendor/modules.txt |

The source module pins are seccomp **v0.2.3** and AppArmor **v0.2.1**.
`default_linux.go` is the builtin policy; `default.json` is its shipped
serialization for a custom Docker profile. `seccomp-renderer.go` applies its
capability, architecture and kernel conditions. It uses the **bounding**
capability set, not the effective set. The check reads CapBnd accordingly.

`baseline/syscall_64.tbl` and `syscall_32.tbl` are Linux v6.14's amd64/x32
and i386 syscall inventories,
from immutable commit **38fec10eb60d687e30c8c6b5420d86e8149f7557**,
paths `arch/x86/entry/syscalls/syscall_{64,32}.tbl`. This session's kernel is
6.14.0-37-generic. The inventories enumerate these finite ABIs; they make
no claim about future syscalls or a different architecture's kernel.

**Confirmed runtime baseline (operator, 2026-10-09):** Docker's noble package
`containerd.io_2.2.4-1~ubuntu.24.04~noble_amd64.deb` contains runc 1.3.5,
commit `488fc13e1f2d3d73ec36d829fdf2c98e47dc5ae8`. Its
`libcontainer/seccomp/patchbpf/enosys_linux.go` is captured unchanged beside
its license. The package's runc uses libseccomp dynamically; running that
binary here reports 2.5.5. The check uses libseccomp 2.5.5's `src/syscalls.csv`,
commit `f0b04ab0b4fc0bc2cde6da1f407b4a487fe6d78f`, beside its license. The
host's package is `libseccomp2:amd64 2.5.5-1ubuntu3.1`, and its default runtime
is runc `v1.3.5-0-g488fc13e` (spec 1.2.1), shipped inside containerd.io 2.2.4.
`baseline/host-facts.txt` records the outputs. Inspection of the matching
Ubuntu source archives found only two Python-binding packaging patches;
neither changes the native library or its syscall table. The original
archive's matrix equals the captured upstream matrix byte for byte.
`baseline/libseccomp-ubuntu-provenance.txt` records the source URLs, archive
and patch hashes, targets, and comparison. No probe expectation changes.

Runc prepends an ENOSYS stub above the largest libseccomp-resolvable syscall
in the rendered OCI rules for each ABI. Deriving that ceiling from the pinned
inputs gives amd64/i386 456 and x32 1073742371 (547 with the ABI bit). The check
asserts that the default and perimeter profiles have the **same** ceiling.
Consequently native/i386 LSM syscalls 459–461 and unknown syscall 50000 must
return ENOSYS under this runtime baseline. This is the renderer's actual
action, not an exception that accepts a different errno. Every lower refusal
keeps its precise Docker-derived expectation.

## Seccomp draft and reasons

Regenerate with `bash containers/render-seccomp.sh`. The unified delta is
`seccomp-perimeter.diff`. All other source rules and architecture mappings
are unchanged.

| Delta | Reason |
|---|---|
| Remove the no-CAP_SYS_ADMIN clone3 ENOSYS rule | An added allow cannot override the higher-priority errno action. |
| Add clone and clone3 allow | Create namespaces; clone's existing ordinary-thread rules remain. Ordinary clone was already allowed without namespace bits. Classic seccomp cannot inspect clone3's pointed-to structure; its allowance covers all flags the kernel accepts. |
| Add setns allow | Enter the newly created namespaces; kernel privilege checks remain. |
| Add mount, umount2 and pivot_root allow | Legacy mount interface and root switch needed for the empty root; AppArmor must restrict mount forms. No new mount API syscall is added. |
| Add masked unshare allow | Permit only NEWUSER, NEWNS, NEWPID, NEWNET, NEWUTS, NEWIPC, NEWCGROUP and NEWTIME bits. Low-32-bit forbidden mask 2180906879 is the complement of 2114060416. CLONE_FILES and CLONE_FS remain refused. |
| Comments and final newline | Record the rule's scope and make the JSON text newline-terminated. |

No capability-conditioned group is opened as a whole. `sethostname` and
`setdomainname` remain capability-conditioned: the future launcher must fix
its hostname through another reviewed change or avoid a corresponding
seccomp call. That requirement is not silently added to this task's delta.

## AppArmor profile and reasons

`RenderAppArmor.java` and `render-apparmor.sh` implement the pinned template's
host substitutions, name and own-peer replacement, and mount exception set.
The operator observed `abi/3.0`, `tunables/global` and `abstractions/base`
present, and dockerd's label `unconfined`. Regenerate with:

```
bash containers/render-apparmor.sh true true true unconfined
```

`baseline/docker-default` preserves the rendered source,
`baseline/apparmor-inputs.txt` its four renderer inputs, and
`baseline/host-facts.txt` the host observations. Include contents are still
resolved by the host parser; this is not a capture of a loaded policy.
`apparmor-perimeter.diff` records every source change.

The profile retains every explicit proc/sys denial and `deny network alg`,
renames only the container's own signal/ptrace peers, retains its daemon peer,
and replaces `deny mount` with specific allowances: recursive private
propagation (unshare's preparation), tmpfs with nosuid/nodev, fresh proc with
nosuid/nodev/noexec, nonrecursive binds, and specific read-only bind remount
flag combinations. It adds `pivot_root`; the default
already allows `umount`. No filesystem-type wildcard or blanket mount allow
is added. Paths cannot be limited to a future store yet; these are form
restrictions across container-visible paths. User namespace ownership and
kernel checks still matter.

| Source delta | Reason |
|---|---|
| Profile name and its signal/ptrace own-peer names | Give the trial a distinct profile; preserve the allowed daemon/runtime peers. |
| Replace `deny mount` with recursive-private propagation | `unshare` prepares the inherited mount tree without sharing subsequent mounts. |
| tmpfs and proc mount forms | Construct the empty root/scratch and fresh PID namespace proc with the stated security flags. |
| Nonrecursive bind and the three read-only bind remount forms | Supply explicit files/toolchains without carrying inherited submounts; retain the specified flags. |
| `pivot_root` | Switch into the empty root and then detach the inherited root under Docker's existing `umount` permission. |

**ABI resolution:** keep Docker's `abi <abi/3.0>,` unchanged. The
[3.0 ABI](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/profiles/apparmor.d/abi/3.0)
lacks `namespaces/mask/userns_create`. AppArmor 4.0.1's
[userns compiler](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/parser/userns.cc)
therefore ignores a `userns create` rule and warns; its
[policy compiler](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/parser/parser_regex.c)
does not mark that class as mediated. Linux 6.14's
[namespace permission check](https://github.com/torvalds/linux/blob/v6.14/security/apparmor/task.c)
allows an unmediated namespace class. No effective userns restriction is added
or removed by this source delta, and the ineffective draft line was removed.
Moving the whole profile to ABI 4.0 would change unrelated policy semantics.
This source reasoning is not a measurement of the host's distro kernel or
loaded policy; the exact trial unshare check must still succeed.

Syntax validation used Ubuntu's AppArmor package
`4.0.1really4.0.1-0ubuntu0.24.04.9`, unpacked below `build/m5-t7a/parser/`,
with its include tree and ABI 4.0 as an **offline kernel-feature target**.
That target lets the compiler see userns support while the profiles retain
their own ABI 3.0. It is not a captured host feature set. The parser identifies
itself as 4.0.1, matching the host's reported parser version. Both profiles
compile with warnings treated as errors, without load/cache access. On the
host, the equivalent read-only check against actual imports/features is:

```sh
bash containers/validate-apparmor.sh /sbin/apparmor_parser \
  /etc/apparmor.d /sys/kernel/security/apparmor/features
```

Package references, hashes and the offline command are in the task notes.
No host AppArmor policy or Docker options have been changed here.

## Check and its limits

`bash containers/check.sh --list` prints the inventory and the exact source
rule for each probe. It needs Java 21 (preview FFM), the pinned CLI install's
Jackson jars, Bash, unshare and sha256sum. Actual probing uses libc's syscall
entry via Java 21's Foreign Function API, never an LLM or a separate compiled
native helper. `bash containers/check.sh` is an observation run in the current
container and will return nonzero while any requirement is unavailable.

The syscall probes are **derived at run time** from the default JSON,
its active filters, pinned ABI tables and the runtime ENOSYS transformation.
For every default-refused syscall outside the namespace delta they submit invalid pointers,
fds or operation numbers; none submits a valid operation to the host. Actual
probes require zero effective, permitted and ambient capabilities, and set
no_new_privs. Argument-filter gaps cover AF_ALG, AF_VSOCK and personality;
CLONE_FILES tests the retained unshare refusal. Unknown syscall 50000 probes
the runtime's upper ENOSYS action. A matching errno is `REFUSED`; any unexpected
ENOSYS is `INCONCLUSIVE`, never a passing refusal. The running container's
combined policies can also refuse a call, so the result is not attribution to
seccomp alone.

Each explicit AppArmor file deny is tied to a synthetic matched path. A mapped
child namespace constructs an empty tmpfs root, mounts/detaches fresh proc,
checks bind and read-only remount, pivots and detaches the inherited root, then
tries forbidden opens. A permitted `/proc/1/control` verifies that DAC and
read-only mounts do not explain the refusals. Expected errno is EACCES; missing
paths, EROFS, failed setup or other errors do not pass. A sysfs mount is an
example of the remaining default mount refusal outside the exceptions.
These runtime mount/file tests have **not run successfully** here: the current
profiles refuse creation of the necessary namespaces.

The Java FFM helper exercises i386 via a fixed 31-byte `int 0x80` ABI thunk.
Java creates the thunk in RW memory and changes it to RX before invocation;
there is no writable executable mapping or external native compiler/helper.
`getpid` and `close(-1)` controls verify register/result handling. The i386
`socketcall` path has an AF_UNIX positive control and requires EACCES for
AF_ALG; Docker's seccomp actions are EPERM/ENOSYS, so native socket filtering
does not explain that EACCES result. This measurement passed here. x32
refusals are also exercised directly. An ENOSYS result for the allowed x32
getpid below its ceiling is reported as `INACTIVE`, never a passing refusal
or successful ABI dispatch; all retained x32 refusal probes still run and
must match their exact filter expectations.

Cross-profile signal/ptrace probes now use an unprivileged volunteer under
the host's **existing** `docker-default`, in the trial container's PID
namespace, with the same UID. No third profile is needed. The volunteer
consents to tracing via PR_SET_PTRACER_ANY and publishes an inert eight-byte
buffer. The check first measures signal 0 and a memory read against its own
same-profile child, then requires EACCES against the volunteer. It never
sends a real signal, attaches a tracer, or reads a nonvolunteering process.
AppArmor checks both profiles for these operations: these negatives measure
their combined cross-profile restriction, rather than attributing the error
solely to the perimeter's sender/tracer rule. The source diff preserves those
rules, and the same-profile controls verify the renamed own-peer permissions.
Missing peer, failed positive controls or mismatched errors remain failures.

For the person's later trial, start the volunteer in a separate host terminal
using the existing agent image (set these variables to its real names/paths):

```sh
docker run --rm -i --network none --pid=container:"$trial" \
  --cap-drop=ALL --security-opt=no-new-privileges --user "$uid:$gid" \
  --mount type=bind,src="$repo",dst=/work --workdir /work \
  "$image" bash containers/check.sh --peer
```

Do not supply the perimeter AppArmor profile to this volunteer; its label must
be `docker-default (enforce)`. Keep its terminal open after `POLICY_PEER=PID:ADDRESS`
appears. In the trial container, pass that value to the one check:

```sh
ACHATES_POLICY_PEER=PID:ADDRESS bash containers/check.sh
```

The check has not measured cross-profile refusals here, because all processes
here have the same Docker-default label. A standalone control run confirmed
that both operations succeed in that case and the probe correctly fails,
rather than misreporting them as refusals. The runtime baseline is finalized;
the person's full trial remains to be measured. The inventory comes
from explicit refusals, not the many rules granting ordinary access.

The exact amendment-item-7 `unshare ... --mount-proc ... true` is kept as a
separate probe. The helper without --mount-proc reports the individual mount
form that fails. Every setup failure remains a failure, not a preserved denial.

## Fresh proc and the person-owned choice

The pinned Lean toolchain v4.34.1 uses `/proc/self/exe`; the perimeter therefore
needs its own PID namespace's proc, rather than a bind of the container's proc.
Current Docker proc masks/read-only child mounts can trigger Linux's
`mount_too_revealing` visibility restriction in a less privileged mount
namespace. This remains unmeasured past namespace creation in this container.
The check identifies the fresh-proc failure separately when it gets that far.

M5-T7b must weigh keeping those masks (which can leave no perimeter and no key)
against the coarse `systempaths=unconfined` option (which removes Docker's
system-path protections throughout the container, including outside the future
perimeter). No such option has been selected or applied. A narrower option
needs separate runtime-version validation and an accounting of exposed paths.
Only the person loads the finished profile and starts the trial container;
M5-T7b and the person's later install/decline decision follow its output.

The syscall table is copied as interface metadata for probe enumeration, with
its kernel COPYING, GPL-2.0 text and Linux-syscall-note notices alongside it;
no kernel implementation is compiled or linked into the Java helper.
