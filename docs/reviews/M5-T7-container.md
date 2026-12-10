# M5-T7b: security review of the container change (M5-T7a) and the person's trial

status: rejected (round 1)

Reviewer, 2026-10-09. The request: `plan/M5.md`, task 7, item 2, and `plan/M5-tasks.md`, M5-T7b. Reviewed: `containers/` as
merged into `main` with M5-T7a (`5974cc1e`; unchanged since `39620cd8`), and the person's trial run of `containers/check.sh` on
2026-10-09 at about 11:00 (local time, after the merge). The output and the operator's script are copied into the set:
`tests/fixtures/review/M5-T7b/expected/trial/achates-trial.txt` (sha256 `d92cefc0…`) and `container-trial.sh` (`860cd046…`).
The trial container ran under `apparmor=achates-perimeter` and `seccomp=containers/seccomp-perimeter.json`, with the repository
read-only. The volunteer peer ran under `docker-default`, with `--pid=container:achates-trial`.

The files reviewed, by sha256:

| File | sha256 |
|---|---|
| `containers/apparmor-perimeter` | `5404f459d170e0671ba097cc83837a4ad0077a3a14f96da673c61ffd1b5c99f9` |
| `containers/seccomp-perimeter.json` | `e17cf1c9c5417c6abe125cb66595692a5ca0b87134fcf9b5b5087ae79edead07` |
| `containers/check.sh` | `96bffe543d09807185377908198566a2ec4654b1a9e78dc897dbfda5786e5e67` |
| `containers/PolicyProbe.java` | `eaa7194827f0396bc345ea83ae9b6cb9cf5ec79a2954ee501b04df5b50739e45` |

## The property

From `plan/M5.md`, task 7, item 1, and decision "M4-T10d", amendment item 7: the two profiles let an unprivileged process in the
container make the perimeter, and change nothing else. Concretely, the amendment's line
`unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true` exits 0, and the
launcher's mount forms are allowed. Every refusal that the defaults state still refuses as before.

## Verdict

**Rejected: it names what to change.** The seccomp profile holds: the trial confirms every refusal it keeps, and its delta is
what the amendment names (with `clone3`'s flags unfiltered, which classic seccomp cannot read, as the README says). The AppArmor profile keeps every refusal I could test offline, but it refuses the perimeter's
first step. That is finding **F1**, a one-line fix, and it is why the trial measured nothing after namespace creation.

Before the person decides, three more things need settling. They are below, with their costs:

- the `/proc` choice, which the kernel's rules make a real choice;
- which containers get the profiles;
- four conditions for installing them.

The trial's peer error is the trial script's, not the profiles'.

What to change, in order:
1. **Builder (M5-T7a's owner):** F1. Allow the propagation change of `/` itself: add `mount options=(rw,rprivate) -> /,` through
   the renderer (`RenderAppArmor.java`), and update the diff and the README. The set's `variants/fix-root.apparmor` passes all
   25 requests. Until the reviewer pins the new text in round 2, `tests/fixtures/review/M5-T7b/run.sh` fails with "no pin", in
   the builder's gate too, by design. With `ACHATES_APPARMOR_PARSER` set (the set's `tools/fetch-parser.sh`), it shows the
   builder the live judgement without writing anything.
2. **Person:** run the trial again with the fixed profile. Start the volunteer with `docker run -d -i …`, not `-d` alone (see
   "The trial, read"). The next measurement is the fresh `/proc` mount.
3. **Reviewer, round 2:** that trial's output, the new pin, and the `/proc` measurement. Then the person decides: install, or
   decline.

## The trial, read

- **Context.** Label `achates-perimeter (enforce)`. `CapEff`, `CapPrm` and `CapAmb` are 0, and `CapBnd` is `a80425fb` (Docker's
  default set: no `SYS_ADMIN`). `Seccomp: 2`.
- **Seccomp: 226 probes REFUSED, each with its predicted errno.** By ABI: amd64 69, i386 95, x32 62. EPERM comes from the
  default action and from the argument gaps (AF_VSOCK, personality, `unshare(CLONE_FILES)`). ENOSYS comes from runc's stub above
  syscall 456 (the three LSM calls, and syscall 50000).
- **AppArmor AF_ALG: 1 probe REFUSED.** `socketcall(AF_ALG)` through i386 got EACCES, with the AF_UNIX positive control passing.
  That makes 227 refusals in all.
- **i386 and x32.** The i386 thunk works and is released. x32's `getpid` control is `INACTIVE` (ENOSYS: this kernel does not
  dispatch x32), so the x32 refusals are refusals of the filter alone. That is what the README predicts.
- **The peer probe's `NoSuchFileException: /proc/48/attr/current` is the trial harness.** `container-trial.sh` step 3 starts the
  volunteer with `docker run -d … bash containers/check.sh --peer` and no `-i`, so its stdin is `/dev/null`. The volunteer prints
  `POLICY_PEER=` and then waits in `System.in.read()`, which returns at once at end of file, so it ends. The script's wait loop
  finds the line in `docker logs`, which still shows it for an exited container, and does not check that the container is still
  running.
  - `probes/peer-stdin.sh` (output in `expected/peer-stdin.txt`) measures this. With stdin `/dev/null`, the volunteer ends 433 ms
    after starting. With an open pipe it is still there 2 s later. The check's `--run` against the ended volunteer throws the
    trial's exception at the trial's line (`PolicyProbe.java:261`, called from `:419`).
  - The README's own command uses `-i` and keeps the terminal open. The fix is `docker run -d -i`.
  - The stack trace appears in the middle of the i386 lines only because `docker exec` merges stderr into stdout after the fact.
    `PolicyProbe.main` runs the peer step last.
  - Consequence: the cross-profile signal and ptrace refusals were **not measured**.
- **`unshare: cannot change root filesystem propagation: Permission denied`, twice, is F1.** util-linux 2.39.3 reaches
  `set_propagation` (`unshare.c:165`) only after `unshare(2)` and the uid and gid map writes. So **the user namespace was
  created**: that is the one perimeter fact the trial establishes. EACCES is AppArmor's (the seccomp refusals here are EPERM).
  - Both the exact line and the helper's `--apparmor` run stop at this first mount call.
  - Nothing after it was measured: the tmpfs root, bind, read-only remount, fresh proc, `pivot_root`, the old root's detach, the
    14 file-deny probes after the pivot, and the sysfs refusal.

## F1: the propagation change of `/` is refused

The fixture is `tests/fixtures/review/M5-T7b/run.sh`, request N1. It is OPEN for the reviewed text and FAIL for any other text that
still refuses N1.

- **The rule.** `mount options=(rw,rprivate) -> /**,` is the profile's only propagation rule. The pinned parser (Ubuntu noble's
  `apparmor_parser` 4.0.1, the host's version) compiles its mount point to `/[^/\x00][^\x00]*`. AppArmor's `/**` needs at least
  one character after the slash, so it matches every directory below the root but never `/`.
- **The request.** unshare's default propagation is `mount("none", "/", NULL, MS_REC|MS_PRIVATE, NULL)`. Linux 6.14 names the
  root `/`: `path.c` appends a slash to every directory except the root. The query is `\x07/\x00\x00\x00\x0f\x13`, and no
  expression matches it.
- **Why the builder's checks missed it.** The builder's validation compiled the profiles without loading them, and an agent
  container refuses namespaces, so nothing could run the line.
- **How the set judges it.** `tools/mounts.py` asks the parser's own expressions what the kernel asks them. It never reads the
  profile's rules.
- **The fix.** `variants/fix-root.apparmor` adds `mount options=(rw,rprivate) -> /,` and passes all 25 requests.
  `variants/fix-anypath.apparmor`, with `-> **`, also passes but allows the change on every path. Prefer `-> /,`: unshare
  changes only `/`. Keep the `/**` line only if 7c's launcher changes propagation below the root.

Every other request passes on the reviewed text:

- **Allowed:** the proc mount of `--mount-proc`, and every mount, umount and `pivot_root` of the check's helper (N2 to N9). Also
  the README's file bind and its three read-only bind remounts (N10 to N12).
- **Refused:** sysfs, recursive bind, overlay, tmpfs without `nosuid,nodev`, proc without `noexec`, move, read-write and
  superblock remounts, shared propagation, cgroup2, mqueue, devpts and binfmt_misc (X1 to X13).

## What a process in the container can reach that it could not before

1. **User namespaces, with every capability inside them.**
   - *What opens it.* Seccomp now allows `unshare` (masked to the eight namespace bits), `clone` and `clone3` with any flags, and
     `setns`. Docker's default allows those only with `CAP_SYS_ADMIN`. It also allows `mount`, `umount2` and `pivot_root`;
     Docker never allows `pivot_root`, even with `CAP_SYS_ADMIN`.
   - *It rests on seccomp alone.* Under the profile's `abi/3.0`, AppArmor does not mediate user namespace creation (README,
     "ABI resolution"). The host's restriction of unprivileged user namespaces does not apply to a confined profile of that ABI.
     The trial confirms that creation succeeds.
   - *What a process gains in its own user namespace.* It holds every capability over the namespaces it owns, and the profile's
     `capability,` grants them. That reaches kernel code which Docker's default keeps out:
     - *Networking in its own network namespace:* rtnetlink (veth, bridges, vxlan, routes), netfilter (`nf_tables` over
       `NETLINK_NETFILTER`: seccomp allows `socket(AF_NETLINK)` and AppArmor has `network,`), traffic-control qdiscs and
       classifiers, `AF_PACKET` and raw sockets, and xfrm. This is the largest class of recent Linux local privilege escalations,
       all reachable only with `CAP_NET_ADMIN` or `CAP_NET_RAW` in some user namespace: the `nf_tables` use-after-free
       CVE-2024-1086 (exploited in the wild), `cls_route4` CVE-2022-2588, `AF_PACKET` CVE-2020-14386. A patched kernel closes
       known bugs, not the class.
     - *Mounts:* tmpfs, proc, bind, remount, propagation, `pivot_root` and umount (bounded by AppArmor; see item 2).
     - *The other namespaces:* the code of the IPC, UTS, PID, cgroup and time namespaces, and the uid and gid maps.
     - *`clone3`:* it was ENOSYS before, so glibc fell back to `clone`. Classic seccomp cannot read its flags.
     `CLONE_INTO_CGROUP` needs a writable `cgroup.procs`, and the container's cgroupfs is read-only.
   - *What stays refused, inside a user namespace too (the trial):* keyrings, `bpf`, `perf_event_open`, `userfaultfd`,
     `io_uring`, kexec and modules, `open_by_handle_at`, `kcmp`, `pidfd_getfd`, `process_madvise`, AF_VSOCK and AF_ALG, and
     `sethostname` and `setdomainname`. These hold inside a namespace because Docker renders the filter once at container start
     from `CapBnd`, which lacks `SYS_ADMIN`; a namespace's capabilities do not change a BPF program.
   - *The mount API stays refused:* `fsopen`, `fsconfig`, `fsmount`, `fspick`, `open_tree`, `move_mount` and `mount_setattr` are
     all REFUSED in the trial. This matters: AppArmor's mount rules mediate only `mount(2)`.
   - *What does not change:*
     - no capability in the initial namespace;
     - DAC: the container runs as uid 1000, and a file owned by the global root is owned by no uid mapped into the namespace, so
       `CAP_DAC_OVERRIDE` there does not apply to it;
     - the container's own mounts: changing them needs `CAP_SYS_ADMIN` over its mount namespace;
     - propagation to the host: a mount namespace copied into a less privileged user namespace turns shared mounts into slaves.
2. **Mounts weaken AppArmor's path rules inside such a namespace.**
   - *How.* AppArmor matches a file rule on the path by which the file is reached. With `mount options=(rw,bind) /** -> /**` and
     a proc mount allowed at any path, a process in its own namespace can reach a file it can see under another path. So
     `docker-default`'s path denies no longer hold by themselves there: `@{PROC}/kcore`, `@{PROC}/sysrq-trigger`, the writes
     under `@{PROC}`, `/sys/firmware/**`, `/sys/devices/virtual/powercap/**` and `/sys/kernel/security/**`.
   - *What still holds them:*
     - DAC: `sysrq-trigger` is 0200 root, and `kcore` is 0400 root and also needs `CAP_SYS_RAWIO` in the initial namespace.
     - Docker's masks and read-only paths: in a child namespace they are locked, so a bind of `/proc/sysrq-trigger` stays
       read-only, a bind of a masked file shows `/dev/null`, and a non-recursive bind of `/proc` fails (EINVAL: locked
       children).
   - *Status.* Not measured: the trial stopped at F1. This is the cost of allowing mounts at all, which is why `docker-default`
     denies them; it is not a defect of these rules. It makes the `/proc` choice and condition (e) below load-bearing.
3. **Signal and ptrace peers are renamed.** Processes under `achates-perimeter` may signal and trace each other, but not
   `docker-default` processes, and the reverse. This is not a widening. Unmeasured (the harness).

## Which containers get the profiles

**Recommendation: only the containers that keep results.** That means 7c's builder and reviewer sessions, `ops/gate`'s container
(through `ops/sh`), and the merge gate's (`ops/merge` runs `ops/gate`). Every other agent session then runs under (B) and keeps
nothing.

- *Why.* Agent sessions run a model with permission prompts off and with network access; they can fetch and run arbitrary code.
  They are the processes best kept away from user namespaces. 7c's two sessions get the exposure because they build and judge
  the perimeter.
- *The cost.* A gate inside a session without the profiles computes every result, about 990 CPU s at M4's scale (decision
  "M4-T10d", evidence 6). Today's branch gates already end near the 600 s budget.

The conditions of the install:

- **(a) Set the variable per command, never in the shell's profile.** `set_run_args` (`ops/lib.sh:182`) appends the host's
  `ACHATES_DOCKER_ARGS` to every container it starts: the agents', `ops/sh`'s and the gates'. So set it only on the commands it
  is meant for, for example `ACHATES_DOCKER_ARGS='--security-opt apparmor=achates-perimeter --security-opt seccomp=/etc/achates/seccomp-perimeter.json' ops/gate M5-T7c`.
  The variable is split on whitespace, so a path with a space cannot be passed.
- **(b) Install the profile files from a reviewed commit to a root-owned host path, never from the main checkout.** Every
  container mounts the repository read-write at its own path (`ops/lib.sh:179`, `-v "$REPO:$REPO"`). The Docker client reads a
  `seccomp=<file>` profile at each `docker run`. The trial used `$repo/containers/seccomp-perimeter.json` of the main checkout.
  Installed that way, any agent session could rewrite the seccomp profile of every container started after it (for example
  `"defaultAction": "SCMP_ACT_ALLOW"`), and the AppArmor text that the person loads next.
  - Copy with `git show <approved commit>:containers/seccomp-perimeter.json` into a root-owned path, for example
    `/etc/achates/`, and the AppArmor profile likewise.
  - Check both against the hashes of the approving round. Today's are in the table above; F1's fix changes the AppArmor one.
  - Load AppArmor from the root-owned copy.
- **(c) The store is not protected by the scoping.** "Keeps nothing" is the product's rule (decision item 4), not a barrier. The
  cache, `ACHATES_CACHE=/cache/achates`, is one volume mounted read-write in every container (`ops/lib.sh:179`). So a process in
  any session can write the store, whichever containers have the profiles. The decision lists a hand edit of the store as
  outside the key (amendment, item 6), so this is within it.
  - If the person wants the scoping to protect the store too, the store needs its own volume: read-write only where results are
    kept, and read-only or absent elsewhere.
  - 7c fixes the store's path (amendment, item 2): a request to 7c to put it on a mount of its own.
- **(d) A container with the profiles runs as the image's uid 1000, never `--user 0`.** Item 2 makes DAC the wall for
  `sysrq-trigger` and `kcore` inside a namespace.
  - Under (U) below, a uid-0 container could mount a fresh proc at a path of its choice and write `sysrq-trigger`, which a
    mapped global root owns: a host reboot or crash.
  - Today's image runs as `agent` (`ops/image/Dockerfile`, `USER agent`), so this holds.
  - A refusal of euid 0 in `check.sh` would make it checked rather than assumed.

## The `/proc` choice

**The facts.**

- *What the toolchain needs.* Decision item 1 mounts "a /proc of its own PID namespace if the toolchain needs one". Lean finds
  itself through `/proc/self/exe` (M5-T7a's note: `libleanshared.so` contains the path).
- *What Docker masks.* Docker 29.5.2 masks 12 paths and every CPU's `thermal_throttle`, and makes 5 paths read-only
  (`daemon/pkg/oci/defaults.go` at `568f755e`). This container's mount table shows 13 mounts under `/proc` (the 5 read-only paths and 8 masks; `sched_debug` and `timer_stats` do not exist on 6.14), each locked once it is copied into a new user namespace.
- *What the kernel requires.* Linux 6.14 (`fs/namespace.c`, `mount_too_revealing` and `mnt_already_visible`, lines 5814 to 5876)
  allows a new proc mount in a mount namespace owned by a non-initial user namespace only if some proc mount there is fully
  visible: no locked child mount over anything but a permanently empty directory. Copying the container's mounts into the new
  namespace locks every one of them (`lock_mnt_tree`, lines 2347 to 2372). Docker's masks cover files and non-empty directories.
- *The prediction.* **With Docker's masks the fresh proc fails with EPERM.** This is unmeasured: the trial stopped at F1. The
  helper's step "fresh proc … Docker masks may block this" is where the second trial will show it. AppArmor allows the mount
  (N6); the kernel refuses it.
- *No way around through the container's own `/proc`.* A non-recursive bind fails (locked children), and the profile refuses a
  recursive one (X2). Either way it would show the container's processes. `/proc/<pid>/root` of a same-uid process outside the
  perimeter leads back to the container's root, which breaks "nothing else exists".

**The options, with their costs.**

- **(K) Keep the masks, and decline.** The fresh proc fails, so decision item 4 applies: no perimeter, no key, which is (B). With
  the masks kept and no (K2), the profiles buy nothing, so do not install them. Exposure: none. Cost: (B)'s, about 990 CPU s a
  gate at M4's scale. Or the person keeps `main`'s keys with their two gaps.
- **(K2) Keep the masks; the perimeter mounts no proc.** Instead it mounts a tmpfs at `/proc` holding fixed links, `self -> 1`
  and `1/exe -> <the executable>`: a function of the key. The profile already allows the tmpfs form.
  - *Cost:* it amends decision item 1 ("a /proc of its own PID namespace"), which is the architect's and the person's.
  - *Cost:* 7c must measure that every program the perimeter runs works with it. Lean is expected to read only `self/exe`.
    clang falls back to `argv[0]` when the link is absent. A JVM run whose answer is kept reads more of `/proc` (cgroup and
    memory sizing); unmeasured.
  - *Exposure:* none beyond the profiles. **Rank it first if 7c's measurement holds.**
- **(U) `--security-opt systempaths=unconfined`, only on the containers that get the profiles** (the amendment's own item 7). It
  removes all the masks and read-only paths in the whole container, not only inside the perimeter. The costs, path by path, for a
  uid-1000 container on Linux 6.14:
  - *Readable host-wide state:* `/proc/interrupts` and `/sys/devices/system/cpu/cpu*/thermal_throttle`. These are the side
    channels of Docker's advisory GHSA-6fw5-f8r9-fgfm, which matter if the host runs other sensitive work (input timing).
    Also `/proc/timer_list`.
  - *Readable, low value:* `/proc/keys` (only the caller's own keys), `/proc/acpi`, `/proc/asound` and `/proc/scsi`. Also
    `/sys/firmware` and `powercap`, which AppArmor denies by path; inside a namespace that deny is bypassable (item 2), and
    `energy_uj` is 0400 root since Linux 5.10.
  - *Absent on 6.14:* `/proc/sched_debug` and `/proc/timer_stats`. `/proc/latency_stats` exists only with `CONFIG_LATENCYTOP`.
  - *Writes:* `/proc/bus`, `/proc/fs`, `/proc/irq`, `/proc/sys` and `/proc/sysrq-trigger` become writable mounts. DAC (root-owned,
    uid 1000) and AppArmor's write denies remain. They hold for uid 1000; for uid 0, see condition (d).
  - Then the check would also do well to record that the path denies are bypassable inside the perimeter: a bind of a denied
    witness opened through the bound path, expected ALLOWED.
- **(N) Narrower: unmask `/proc` only.** This means an OCI runtime wrapper registered in the daemon that drops the `/proc` entries
  of `maskedPaths` and `readonlyPaths` for the chosen containers. It is host software in every container start, to be validated
  against runc 1.3.5, and it keeps only the `/sys` masks. Any `/proc` mask left defeats the fresh proc, so nothing lies between
  "no `/proc` masks" and "all of them". **Not recommended:** the cost is high and the gain is small.

**The ranking:** (K2) if 7c measures it to work; otherwise (U), scoped and under conditions (a) to (d). Never (U), and never the
profiles, on every container. If neither suits, decline: (B), or `main`'s keys with the two gaps.

## What I tried that did not break it

- **The seccomp JSON.** It equals Docker's `default.json` rule by rule, in order, except two changes: it removes the clone3 rule
  (`ENOSYS` without `CAP_SYS_ADMIN`), and it adds the two rules of the README. The `unshare` mask `2180906879` is the 32-bit
  complement of the eight namespace bits (`2114060416`). Higher bits make the kernel return EINVAL, and `CLONE_FILES` stays
  refused (trial). `defaultAction`, `defaultErrnoRet` and `archMap` are unchanged.
- **The AppArmor diff.** `apparmor-perimeter.diff` reproduces byte for byte from `baseline/docker-default`, and the baseline's
  `SHA256SUMS` hold. The parser gives the same mount expressions under `abi/3.0` and `abi/4.0` for every variant.
- **13 forms outside the README's list stay refused** by the compiled rules (X1 to X13). The plants `plant-blanket` (`mount,`)
  and `plant-tmpfs-anyflags` fail exactly the refusals they open, so the set has the power to see a widened profile.
- **The 226 seccomp refusals and AF_ALG behave as the README predicts**, including the ENOSYS ceiling and x32 refusals with no
  x32 dispatch.
- **User namespace creation under ABI 3.0 is unmediated**, as the README argues: the trial passed it.
- **The trial used these files.** `containers/` is unchanged since `39620cd8` (before the merge). The trial's stack lines
  (`PolicyProbe.java:261`, `:419`) are this text's.

## Notes (not findings)

- **N1. The host name.** Decision item 1 wants "a fixed host name". `sethostname` stays refused (capability-conditioned in the
  rendered filter), so a perimeter's new UTS namespace keeps the container's name. That is fixed by `ops/lib.sh`'s `--hostname
  achates`, not by the perimeter. The README says so; 7c should state it.
- **N2. A clearer peer error.** `check.sh` could report a missing peer process as `UNAVAILABLE` (the volunteer has ended) instead
  of an exception. It already fails closed: the JVM exits 1 and `failed=1`.

## Fixtures

`tests/fixtures/review/M5-T7b/` (README.md there):

- **`run.sh`**, a gate set (Python, about 0.1 s):
  - first, the self-test over `variants/`, which includes the reviewed text;
  - then the tree's `containers/apparmor-perimeter` against N1 to N12 and X1 to X13;
  - with `ACHATES_APPARMOR_PARSER`, a byte-for-byte comparison of every pin with the parser, and a live judgement of a text
    without a pin, which still fails.

  F1 is OPEN for the reviewed text only.
- **`tools/mounts.py`, `tools/pin.sh` and `tools/fetch-parser.sh`:** the judge, the pins, and the parser's two Ubuntu packages,
  with their hashes checked.
- **`probes/peer-stdin.sh` with `expected/peer-stdin.txt`, and `expected/trial/`:** the evidence above.

## Runs

`run.sh` alone: ok, F1 OPEN, 0.08 s. With the parser: every pin equals the parser's output. Power: the fixed variant passes as
the tree's profile; an edited text without a pin FAILs; with `OPEN` emptied, the reviewed text FAILs on N1.

**The gate** on `8bf3b505` (this branch with the set): one `make gate`, **FAILED only over budget, 611.4/600 s, exit 2**. The
host's 1-minute load was 11.8 at the start and 19.5 at the end, from other sessions; the probe's factor stayed at 1.00 to 1.07.
Every step that finished was ok, and no set was over its cap. Not rerun.

- *Cut over budget:* `review fixtures: M3-D2spike` (64.9 s), `M3-T12` (290.7 s), `conformance --profile quick` and
  `diff --profile quick`.
- *No row:* the Gradle build, the goldens, `make check-roles`, near-miss quick, evidence, and the other review sets, this
  set among them. It runs alone in 0.08 s, and in a scratch root that holds only `containers/apparmor-perimeter`.

```
tier gate: step                              result          seconds   budget      cpu   factor   judged     throttled
content hash of the checkout                 ok                  2.2        -        -
install the achates command                  ok                  1.0    595.5      0.4
achates fixtures lint                        ok                  2.2    589.3      0.9
achates fixtures build                       ok                  8.7    587.0      3.5
achates fixtures list                        ok                  4.2    578.1      1.3
no forbidden keyword in AchatesExec          ok                  0.0    573.8      0.0
mutation runner self-test                    ok                  9.3    573.6      4.0
make check-promise                           ok                  0.1    564.2      0.0
lake build AchatesExec AchatesProof conformance ok                 47.4    597.7     61.8
review fixtures: M3-D2spike                  OVER BUDGET        64.9     64.8     11.4
review fixtures: M1-S1                       ok                154.6    162.2     31.0     1.00     31.0     56/1527ms
review fixtures: M3-T12                      OVER BUDGET       290.7    288.5     15.9
review fixtures: M3-T3c                      ok                125.5    288.1     33.6     1.00     33.6     82/2578ms
build of generated code                      ok                243.1    288.7     72.1
conformance --profile quick                  OVER BUDGET         8.1      7.5      2.0
determinism check (extract, lean twice, cmp) ok                223.0    288.4     38.4
diff --profile quick, fixtures + generated   OVER BUDGET        46.1     45.4     15.5
coverage rule (achates coverage)             ok                  8.3    573.8      1.6
licenses of the public fixtures (achates licenses check) ok                 16.9    573.8      4.3
total                                        FAILED, over budget    611.4    600.0
```
