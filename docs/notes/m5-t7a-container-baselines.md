# M5-T7a: baseline discovery and resume point

2026-10-09, builder, branch `M5-T7a`, base `f2c25899`.

The claim is committed at `63e66dd4`. **Implementation has not started:** the
host Docker server version and package provenance are unavailable in this
container. The user was asked for them during the session. There is no Docker
client or host daemon connection here. Neither `docker-default (enforce)` nor
`Seccomp: 2` identifies the version of either loaded policy. Do not substitute
the newest upstream defaults for the host's shipped defaults.

## What the current container establishes

`/proc/self/attr/current` reports `docker-default (enforce)`.
`/proc/self/status` reports zero effective, permitted and ambient capabilities,
`Seccomp: 2` and one seccomp filter. The kernel identifies itself as
`6.14.0-37-generic` on x86-64. These are observations of this session, not
identification of the Docker server or its package.

The exact check in decision "M4-T10d", amendment item 7, was run once:

```sh
unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true
```

Exit 1; stderr: `unshare: unshare failed: Operation not permitted`.
The failure occurs before a fresh `/proc` can be mounted. It does not measure
whether masks would be the next blocker after replacing the profiles.

The initial foreground `make t0` passed in 11.5/60 s; the claim's hook passed
in 8.9/60 s; the final foreground T0 passed in 9.4/60 s. No task acceptance or gate was run: there are no completed profiles
or default-derived probes to validate yet.

## Docker defaults must be captured, not inferred

Read the host-version source and any distro patches before constructing the
two profiles. Preserve the unmodified inputs beside their diffs and record
version, immutable source reference, SHA-256 and rendering choices.

For preliminary API inspection only, this session read Moby **v28.5.1**'s
[seccomp default](https://github.com/moby/moby/blob/v28.5.1/vendor/github.com/moby/profiles/seccomp/default.json),
[AppArmor template](https://github.com/moby/moby/blob/v28.5.1/vendor/github.com/moby/profiles/apparmor/template.go)
and [renderer](https://github.com/moby/moby/blob/v28.5.1/vendor/github.com/moby/profiles/apparmor/apparmor.go).
**v28.5.1 is not a known host version or an adopted baseline.**

In that inspected seccomp source, ordinary `clone` has a namespace-bit mask
and an architecture-dependent argument position. `clone3` has an explicit
`ENOSYS` rule without `CAP_SYS_ADMIN`; merely appending an allow rule would
leave that rule in place. A future diff must account for it explicitly.
`clone3` passes its flags through a structure pointer, unlike `clone`'s scalar
flags ([Linux syscall interface](https://man7.org/linux/man-pages/man2/clone.2.html)).
Do not claim that a classic seccomp argument comparison filters that structure.
The scope of any unconditional `clone3` allowance belongs in the explanation
of the diff and the M5-T7b review.

The inspected AppArmor renderer conditionally includes `tunables/global`
and `abstractions/base` based on their existence on the host. Without global
tunables it defines `@{PROC}` itself. It also reads the daemon's current
AppArmor label for the signal peer. Thus the source template and Docker version
alone do not specify the rendered `docker-default`. Record those host choices,
or obtain its actual rendered input. A renamed profile must rename its own
signal and ptrace peers while preserving the daemon peer.

The inspected template explicitly denies all mounts. Adding mount allows
while retaining that blanket denial cannot enable the intended mounts.
Replacing it needs both the precise allowed forms and default refusal for
other forms; preserve all other explicit denials.

## `/proc` assessment for M5-T7b

The pinned Lean version is `leanprover/lean4:v4.34.1`; its installed
`lib/lean/libleanshared.so` contains `/proc/self/exe`. The plan already states
that Lean locates itself through this path. This session has not run Lean
under an empty-root launcher, so it has not independently measured the minimal
toolchain mount set. Under the plan's perimeter, the existing container's proc
mount must not be carried into the root: a required proc mount is the fresh
PID namespace's proc filesystem.

The current mount table contains read-only children at `/proc/bus`, `/proc/fs`,
`/proc/irq`, `/proc/sys` and `/proc/sysrq-trigger`, plus masks at `/proc/acpi`,
`/proc/asound`, `/proc/interrupts`, `/proc/kcore`, `/proc/keys`,
`/proc/latency_stats`, `/proc/scsi` and `/proc/timer_list`.

Linux v6.14's
[mount visibility check](https://github.com/torvalds/linux/blob/v6.14/fs/namespace.c)
in `mount_too_revealing` / `mnt_already_visible` rejects certain user-namespace
mounts when the corresponding inherited filesystem is covered by locked child
mounts. A locked child covering a nonempty directory or a file makes the
inherited mount insufficiently visible. This explains why changing only
seccomp and AppArmor can still leave a proc-mount failure. Whether that happens
in the person's trial is **unmeasured** here.

Leave the choice to M5-T7b and the person, as the task requires. Keeping masks
can leave the perimeter unavailable; decision "M4-T10d" then requires no key.
Docker's `systempaths=unconfined` is the coarse option already named in the plan:
it also removes the container's masked/read-only system-path protection outside
the eventual perimeter. A runtime option overriding only the necessary proc
paths would need validation against the host's actual Docker/runc versions and
a separate accounting of each exposed path. No such option was selected or
applied, and no host policy was loaded.

## Exact next step

1. Obtain the Docker **server** version and package provenance from the person
   (`docker version --format '{{.Server.Version}}'`, plus package version for
   a distro build). Resolve its shipped policy sources and AppArmor rendering
   inputs; capture immutable baselines.
2. Draft `containers/seccomp-perimeter.json`, `containers/apparmor-perimeter`,
   their diffs and reasons, `containers/check.sh`, and `containers/README.md`
   against those inputs. The probe inventory must come from those defaults;
   missing/unsupported probes must not silently count as passing refusals.
3. Run `bash containers/check.sh --list`, show the current-container refusals,
   then run one foreground `make gate` and record it in `docs/runs/M5.md`.
   Follow the plan's over-budget rule without a second gate run.
4. Move M5-T7a to Done only after completing that builder scope. The person's
   trial with both profiles and M5-T7b's review follow it; M5-T7a must not load
   the host policies itself.

## Resume on the operator's Docker 29.5.2 facts (2026-10-09)

The version/provenance part of the earlier blocker is **resolved**. The user
supplied Docker CE server 29.5.2 and the Docker-repository noble package
versions, containerd 2.2.4, Linux Mint 22.2 and enabled AppArmor/seccomp/cgroupns.
Docker 29 now tags Moby as `docker-v29.5.2`, not `v29.5.2`. The annotated tag
resolves to commit `568f755ebeb1ac9c6a8febbda6cd371ea0a9630b`. The captured
unmodified sources, license notices, checksums and immutable references are in
`containers/baseline/` and `containers/README.md`. The vendored versions are
seccomp v0.2.3 and AppArmor v0.2.1. No distro-patch substitution is used.

The seccomp draft and unified diff are implemented. Its only syscall additions
are `clone`, `clone3`, `setns`, `mount`, `umount2`, `pivot_root` and a masked
`unshare` allowance for namespace bits alone. The explicit no-CAP_SYS_ADMIN
clone3 ENOSYS rule is removed, rather than shadowed. Its flags are indirect, so
classic seccomp cannot restrict them to a namespace-bit set. The draft says
this explicitly. All other JSON rules remain unchanged. The new mount APIs,
sethostname and setdomainname are not added. The pinned renderer filters on
CapBnd; zero effective capabilities do not mean zero CapBnd (this container has
`00000000a80425fb`). Probe selection follows the bounding set.

This exact version's AppArmor template introduces a specific AF_ALG denial and
pins ABI 3.0 if that host file exists. The renderer additionally needs the
presence of `tunables/global`, `abstractions/base`, and dockerd's current label.
Those **remaining host inputs were requested asynchronously during this
resume**; none was inferred from an enabled AppArmor module or from OS branding.
`RenderAppArmor.java` and its shell wrapper are a draft, not an adopted/rendered
profile. No `apparmor-perimeter` or its baseline/diff has been generated yet.

The ABI needs attention before adopting that draft. AppArmor's
[namespace restrictions documentation](https://gitlab.com/apparmor/apparmor/-/wikis/unprivileged_userns_restriction)
explains the feature-ABI migration. Inspection of its
[4.0.1 ABI 3.0](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/profiles/apparmor.d/abi/3.0)
and [ABI 4.0](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/profiles/apparmor.d/abi/4.0)
shows that the former lacks the latter's `namespaces.mask.userns_create`.
The Docker template itself explains why it retains 3.0: `network` under 4.0
excludes Unix sockets. Do not assume that adding a userns line under 3.0 takes
effect, or that upgrading the whole ABI changes only namespace permission.
The resume must resolve this and check the resulting profile with the host
parser without loading before the person's trial. Neither a profile load nor
a system-path option was executed by this session.

`containers/check.sh --list` now derives native refusal probes from the pinned
JSON and Linux 6.14's syscall table at
`38fec10eb60d687e30c8c6b5420d86e8149f7557`, applying the active native-architecture,
CapBnd and kernel filters. It also ties each of 14 explicit AppArmor file-deny
clauses to a synthetic-path witness, and exposes unavailable cross-profile and
compatibility measurements. Missing or unsupported measurements are not
passing refusals. Raw calls use Java 21's preview Foreign Function API (the
capture-state layout is `Linker.Option.captureStateLayout()`, not a method of
the Linker). They submit inert, invalid arguments and require zero permitted,
effective and ambient capabilities; no_new_privs is set before raw probing.

The full check is deliberately nonzero with incomplete coverage. In today's
container it observed 65 matching EPERM refusals; three LSM calls and syscall
50000 returned ENOSYS and are inconclusive. Both the exact unshare check and
the separate isolated mount/file helper stop at `Operation not permitted`.
The helper's tmpfs/bind/remount/proc/pivot/root-detach and AppArmor file probes
have therefore not run successfully. Proc masks are still a reviewer/person
choice, and their effect past namespace creation is still unmeasured.

### Next resume

1. Read the actual three presence inputs and daemon label from the person;
   render and preserve the precise Docker default. Resolve the ABI/userns
   feature issue while retaining all other semantics. Finish the AppArmor
   profile/diff and validate its syntax without loading it.
2. Bring the draft check to complete coverage: settle cross-profile peer and
   compatibility-ABI probes, independently attribute the AF_ALG refusal where
   needed, and resolve the unknown-syscall/LSM ENOSYS measurements against the
   actual libseccomp/runtime. A nonzero check must not authorize 7c.
3. Inspect all mount forms in the person's subsequent trial; failed setup or
   masked proc must not count as a passing AppArmor refusal. Take no proc-mask
   option here; report the options and costs to M5-T7b.
4. Re-run acceptance on the finished profiles, follow the gate rule and record
   the final result, then move M5-T7a to Done. The current task stays in progress.
   Its gate/timings are recorded in docs/runs/M5.md. Only then the person's trial
   and M5-T7b follow. No trusted path or fixture was changed.

Final validation of this partial resume: initial acceptance inventory 1.569 s;
final inventory passed in 198.177 s under host contention; current-container
check exited 1 in 1.638 s with the unavailable/inconclusive results above.
Foreground T0 passed 30.0/60 s and final T0 passed 54.4/60 s. One foreground gate
ended only over budget, 1032.2/600 s, exit 2; every completed step passed,
build-of-generated-code and determinism rows were cancelled, and the unreported
steps/full table are in docs/runs/M5.md. Not rerun. Source checksums and the
staged builder role-path check pass. The raw upstream exception notice retains
its final blank line and the unified diff retains context-space/tab prefixes;
Git's whitespace check consequently warns on those preserved artifacts. Edited
Java/shell sources and documentation pass the whitespace check separately.

## Resume with AppArmor host inputs (2026-10-09)

The preceding "Next resume" is superseded by this section. The operator
supplied all four AppArmor renderer inputs: ABI 3.0, tunables/global and
abstractions/base are present; dockerd is unconfined. ABI 4.0 is present too,
the host parser identifies itself as 4.0.1, and the kernel's feature-directory
names were supplied. The observations are captured in
`containers/baseline/host-facts.txt`; their limitations are explicit.

The pinned template is now rendered as `baseline/docker-default`, with its
four substitution inputs and SHA-256 beside it. `apparmor-perimeter` and its
unified diff exist. They preserve ABI 3.0, all network/file denials, runtime
signal peers and ptrace restrictions. The profile and its own peers are
renamed; only mount forms and pivot_root are added. Docker already grants
umount. Every source change and reason is in `containers/README.md`.

### Resolving the userns ABI issue without changing the whole ABI

AppArmor 4.0.1's [userns compiler](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/parser/userns.cc)
returns RULE_NOT_SUPPORTED, with a warning, when the policy/kernel feature
intersection lacks `namespaces/mask/userns_create`. Its
[policy compiler](https://gitlab.com/apparmor/apparmor/-/blob/v4.0.1/parser/parser_regex.c)
then does not insert the namespace class mediation marker. Linux 6.14's
[aa_profile_ns_perm](https://github.com/torvalds/linux/blob/v6.14/security/apparmor/task.c)
returns success when the profile does not mediate this class. Docker's ABI
3.0 therefore leaves namespace creation unmediated; writing `userns create`
under that ABI would add no effective permission. The draft's ineffective
line was removed; no ABI migration or new ABI file is needed. The person's
trial still measures the actual distro kernel and loaded policy.

### Non-loading syntax validation

The parser was not installed system-wide. These Ubuntu noble packages were
downloaded from `https://archive.ubuntu.com/ubuntu/pool/main/a/apparmor/` and
unpacked below this worktree's ignored `build/m5-t7a/parser/`:

| Artifact | SHA-256 |
|---|---|
| apparmor_4.0.1really4.0.1-0ubuntu0.24.04.9_amd64.deb | 59af23f557d666039708ec176aa056d2fd85125dabd452accf6d86f5c608fb74 |
| libapparmor1_4.0.1really4.0.1-0ubuntu0.24.04.9_amd64.deb | 75b570d7517e24c3693c4503b4691ac1fd82934d93faa91460309f22104c5617 |

The parser reports **4.0.1**, matching the host's reported version. Command:

```sh
LD_LIBRARY_PATH="$PWD/build/m5-t7a/parser/usr/lib/x86_64-linux-gnu" \
  bash containers/validate-apparmor.sh \
  build/m5-t7a/parser/sbin/apparmor_parser \
  build/m5-t7a/parser/etc/apparmor.d \
  build/m5-t7a/parser/etc/apparmor.d/abi/4.0
```

**Pass:** both profiles compile, warnings treated as errors, no kernel load
or policy cache access. ABI 4.0 here is an offline **kernel-feature target**;
the profiles themselves retain ABI 3.0. It lets the parser consider a kernel
with userns support without changing the policy ABI. This is syntax validation
with a matching parser version and package include tree, not an observation of
the host's import contents or feature values. The README gives the equivalent
non-loading command against the actual host inputs. No host profile was loaded
and no Docker system-path option was selected.

### Remaining probes are now executable

The check enumerates the active amd64, i386 and x32 rules from the pinned
Docker text and Linux syscall tables. i386 uses a fixed 31-byte ABI thunk
created through Java 21 FFM; its only instruction sequence marshals six
32-bit arguments and executes `int 0x80`, then sign-extends its result. Code
is RX before it is invoked; argument storage is RW. getpid and close(-1)
controls validate the bridge, and socketcall(AF_UNIX) checks the pointer
argument. No C, Python, compiler other than javac, or configurable code input
is used. The Linux table's original copyright/license notices are retained.

**Measured here:** i386 socketcall(AF_ALG) returns EACCES, with AF_UNIX allowed.
Docker's native socket EPERM cannot explain this result; AppArmor's retained
AF_ALG denial is independently exercised. x32 getpid returns ENOSYS below the
intended filter's ceiling, so no successful x32 dispatch is claimed; this is
reported as INACTIVE, separately from the x32 filter refusals, which still
run and must match exactly. No missing probe is counted as a passing refusal.

Cross-profile signal/ptrace no longer have a permanent unavailable stub.
`check.sh --peer` starts an unprivileged volunteer with Yama consent and an
inert eight-byte buffer; the person's trial can run it in a sidecar under
Docker's existing docker-default, sharing the trial's PID namespace. It needs
no third loaded profile and no privileged Docker option. The normal check
takes `ACHATES_POLICY_PEER=PID:ADDRESS`, verifies the peer's label/UID, checks
same-profile signal-0 and ptrace-read controls, then requires EACCES for those
operations against the sidecar. The tracing control child has an empty
environment. Missing peer/control failures keep the check nonzero.

`docs/notes/m5-t7a-probes/PeerControl.java` verifies the other direction of the
test: in today's Docker-default, both the control child and the volunteer
share that profile, so signal 0 and the consented read succeed, and both
negative probes correctly fail. This control passed. It is not a measurement
of cross-profile refusals; those belong to the person's subsequent trial.

### Runtime ENOSYS action: new host confirmation needed

The high syscall ENOSYS results were not unimplemented probes. Inspection
of runc found its extra filter stub, outside Docker's JSON:
[findLastSyscalls/generateEnosysStub](https://github.com/opencontainers/runc/blob/488fc13e1f2d3d73ec36d829fdf2c98e47dc5ae8/libcontainer/seccomp/patchbpf/enosys_linux.go).
Above the largest libseccomp-resolvable syscall named by the rendered OCI
rules, it returns ENOSYS. Runc skips unresolved names when finding the maximum.

Docker's package
`https://download.docker.com/linux/ubuntu/dists/noble/pool/stable/amd64/containerd.io_2.2.4-1~ubuntu.24.04~noble_amd64.deb`
was unpacked without installation (SHA-256
`3f861bbc8b1391ddc81cc4356de9c69c5fc0febcf3857b3f81e147d43e839b00`).
Its runc reports **1.3.5**, commit `488fc13e`, and links libseccomp dynamically.
Here that library is **2.5.5**, package `2.5.5-1ubuntu3.1`; this is not a host
library observation. The unchanged runc source, libseccomp 2.5.5 syscall
matrix from commit `f0b04ab0b4fc0bc2cde6da1f407b4a487fe6d78f`, both licenses and
hashes are captured in `containers/baseline/`.

With these inputs, both profiles have identical syscall ceilings: amd64/i386
456; x32 1073742371 (547 with its ABI bit). The check derives and asserts that
equality. Native/i386 LSM calls 459–461 and unknown syscall 50000 consequently
expect ENOSYS, sourced to the runtime stub, rather than EPERM sourced to the
untransformed JSON. The predicate remains exact errno equality, with no
fixture/verdict/ownership/differential comparison changed. Today's observation
run records **227 matching refusals**, including this exact runtime action
and the separate AF_ALG result. Namespace creation and mount/file tests remain
unavailable here; the missing separate-profile volunteer is also reported.

**Still required before Done:** actual host `runc --version` and
`dpkg-query -W libseccomp2`. These were requested asynchronously in this resume.
Containerd's package identifies shipped runc, but not a replaced host binary or
the dynamically selected host syscall matrix. Do not assume this container's
libseccomp identifies the host's. If the host differs, capture its matching
immutable matrix/runtime source and derive the ceiling again; do not accept
multiple errno values or infer a ceiling from probe results to make them pass.
The already supplied AppArmor facts are resolved, not requested again.

### Next resume

1. Read the two pending host runtime outputs; resolve their shipped library
   matrix/patches, validate the runtime transformation, and update the metadata.
2. Re-run `bash containers/check.sh --list` after any necessary runtime changes.
   The AppArmor renderer and non-loading validation are complete. The check's
   current-container refusals and peer controls have been observed; the actual
   namespace/mount/file and cross-profile negative tests belong to the person's
   later trial. No system-path option is taken by this builder.
3. Finish acceptance/gate bookkeeping, move M5-T7a to Done and commit only
   once the runtime baseline is identified. The user's authorized stopping rule
   otherwise keeps it under Tasks in progress, committed with this resume point.

### Final validation and stopping point of this resume

Acceptance `bash containers/check.sh --list` passed, **14.666 s**, enumerating
226 syscall refusal probes across the three ABIs, with source rules, plus the
AppArmor inventory. The final PeerControl compilation/run passed, **41.000 s**.
Both own-profile signal/read controls succeeded; the two same-profile negative
targets were correctly INCONCLUSIVE, and the underlying probe exited 1.
Linux's [two-sided AppArmor signal check](https://github.com/torvalds/linux/blob/v6.14/security/apparmor/ipc.c)
checks both sender and receiver. The volunteer's negative tests therefore
measure the combined restrictions, not independent attribution to the
perimeter alone; the README makes this explicit. Only the AF_ALG result was
independently attributed by the errno/ABI controls.

One foreground `make gate` ended **only over budget, 667.1/600 s, exit 2**.
Every completed step passed. Generated-code build and determinism have OVER
BUDGET rows. No final row for any review set, JDK closure, goldens, roles,
quick conformance/differential, near-miss or evidence. Observed host load reached
47.48. Budget unchanged, not rerun. Full table: `docs/runs/M5.md`.
Foreground `make t0` then passed **27.7/60 s**; no fixture/golden/differential
method is affected. Baseline hashes and edited-source whitespace checks pass.

No answer arrived to the pending host runtime request. The task remains under
Tasks in progress, with profiles, probes, metadata, notes and run results
committed. Neither profile was loaded, no system-path option was taken, and
no trusted/fixture/governance path was changed. The next session starts with
the host runtime identification above, not another AppArmor presence request.

## Final resume: runtime identified and builder hand-off (2026-10-09)

This section supersedes the previous resume's remaining host-input blocker.
The operator supplied the host's read-only outputs: runc **1.3.5**, commit
`v1.3.5-0-g488fc13e`, spec **1.2.1**, shipped inside containerd.io **2.2.4**;
libseccomp2:amd64 **2.5.5-1ubuntu3.1**. Docker's default runtime is that runc,
with cgroup v2 and systemd, containerd commit
`193637f7ee8ae5f5aa5248f49e7baa3e6164966e`, and init commit `de40ad0`.
These match the runtime and matrix captured in the previous resume.
`containers/baseline/host-facts.txt` now records the actual host observations.

### Ubuntu source-package verification

The [Ubuntu source publication](https://launchpad.net/ubuntu/+source/libseccomp/2.5.5-1ubuntu3.1)
identifies the original and Debian packaging archives. Both were downloaded
from Ubuntu's archive and extracted under ignored
`build/m5-t7a/libseccomp-source/`, without installing, building or executing
their contents. Their SHA-256 hashes match the publication:

| Archive | SHA-256 |
|---|---|
| libseccomp_2.5.5.orig.tar.gz | 248a2c8a4d9b9858aa6baf52712c34afefcf9c9e94b76dce02c1c9aa25fb3375 |
| libseccomp_2.5.5-1ubuntu3.1.debian.tar.xz | ee1e79bc46f18a992ac80f349fdd5cfa0b5f2f6b298473b587c7cf5af89a8df6 |

Inspection of `debian/patches/series` and both complete patches found only
Python-binding packaging changes to `src/python/setup.py` and
`src/python/Makefile.am`. Neither changes the native library or syscall
resolution. `debian/rules` does not replace or amend the syscall table.
The changelog for this revision records a no-change rebuild for build flags
on ppc64 and s390x. The original archive's `src/syscalls.csv` equals
`containers/baseline/libseccomp-syscalls.csv` byte for byte (`cmp`, exit 0).
The source/patch URLs, targets and hashes are preserved in
`containers/baseline/libseccomp-ubuntu-provenance.txt`, itself included in
`SHA256SUMS`.

The host baseline is therefore resolved. No profile, source-rule predicate,
syscall ceiling, probe count, input count or accepted errno changes. The
default/perimeter ceiling equality assertion remains in the inventory.

### Final validation and hand-off

Acceptance `bash containers/check.sh --list` passed, **exit 0, 8.788 s**,
with the finalized host baseline. The inventory lists the same 226 syscall
refusal probes and the AppArmor rule witnesses. Its output is captured at
ignored `build/m5-t7a/final-list.txt`. An initial attempt to use
`/usr/bin/time` could not launch the command because that binary is absent;
the measured acceptance used Bash's `time` keyword.

The full namespace/mount/file and cross-profile negative measurements belong
to the person's subsequent trial, as `plan/M5-tasks.md` M5-T7a requires.
The previous same-profile controls and 227 observed exact refusals remain
recorded above; a missing peer or failed setup still makes the full check
nonzero. The person uses the existing docker-default volunteer described
in `containers/README.md`, runs the check once with both trial profiles, and
provides its output to M5-T7b. The reviewer weighs the unresolved proc-mask
choice and the person decides whether to install the profiles thereafter.
No host policy was loaded and no system-path option was selected here.
M5-T7c may keep results only where the full check passes.

Both profiles regenerated byte for byte; non-loading AppArmor 4.0.1 syntax
validation passed again, as did all baseline SHA-256 checks. One foreground
gate ended **only over budget, 616.3/600 s, exit 2**; every completed step
passed. Cancelled with OVER BUDGET rows: generated-code build, determinism,
review sets M4-T3a, M3-T3b and M3-T1c. No final row for JDK closure, goldens,
roles, quick differential, near-miss, evidence or any other review set.
Observed host load reached 26.94. Budget unchanged, gate not rerun.
Foreground T0 passed **26.5/60 s**, exit 0; no affected fixture, golden or
differential method. Full tables are in the final M5-T7a section of
`docs/runs/M5.md` and the result is in `STATUS.md`. No trusted, fixture or
governance path is changed by this branch. M5-T7b is the separate security
review after the person's trial.
