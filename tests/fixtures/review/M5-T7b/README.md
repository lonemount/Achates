# Review set M5-T7b: the container change (`containers/`)

The reviewer's set for the security review of the two perimeter profiles and the person's trial run of `containers/check.sh`
(2026-10-09, about 11:00). The verdict, the reach of the change, the scoping and the `/proc` choice are in
the review file `M5-T7-container.md`.

## What run.sh checks

`run.sh [<repo root>]` (a gate set; Python only, well under a CPU second) judges the tree's `containers/apparmor-perimeter`
against 25 mount requests:

- **N1 to N12, must be allowed:** the two mount calls of the amendment's exact line
  `unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true` under util-linux
  2.39.3 (the image's: `mount("none", "/", NULL, MS_REC|MS_PRIVATE)` at `unshare.c:165`, then the proc mount at `unshare.c:1079`),
  every mount, umount and pivot_root of the check's helper (`containers/PolicyProbe.java`, `apparmor()`), and the forms the
  container README states (a file bind, the three read-only bind remounts).
- **X1 to X13, must stay refused:** the helper's sysfs probe, and the README's "no filesystem-type wildcard or blanket mount allow":
  recursive bind, move, read-write or superblock remount, shared propagation, tmpfs or proc without their flags, and overlay,
  cgroup2, mqueue, devpts and binfmt_misc mounts.

`tools/mounts.py` never reads the profile's rules. It reads the pinned parser's own expressions for the mount class
(`expected/exprs/<sha256 of the profile>.exprs`: Ubuntu noble's `apparmor_parser` 4.0.1, the host's version,
`--dump=rule-exprs`, compile only) and asks them what Linux 6.14's AppArmor asks them (`security/apparmor/lsm.c`
`apparmor_sb_mount`; `mount.c` `do_match_mnt`, `match_mnt_flags`, `profile_umount`, `build_pivotroot`; `path.c` appends `/` to a
directory's name except the root's). A request passes when an allow expression matches the whole query with the needed bit, and
no deny expression does.

**F1 is OPEN for the reviewed text only** (sha256 `5404f459…`): N1 is refused, because `-> /**` compiles to
`/[^/\x00][^\x00]*`, which needs a character after the `/`, and unshare changes the propagation of `/` itself. This is the
trial's `unshare: cannot change root filesystem propagation: Permission denied` (EACCES is AppArmor's; seccomp's refusals here
are EPERM). The gate stays green while the person decides; any other profile text must pass all 25 requests, and needs a pin.

The self-test runs first: the reviewed text fails exactly N1; `variants/fix-root.apparmor` (adds
`mount options=(rw,rprivate) -> /,`) and `variants/fix-anypath.apparmor` (`-> **`) pass everything; the plants
`plant-blanket` (`mount,`) and `plant-tmpfs-anyflags` fail exactly the refusals they open.

## Pins

A changed profile has no pin until someone with the parser makes one:

```
bash tests/fixtures/review/M5-T7b/tools/fetch-parser.sh build/aa-parser      # two Ubuntu packages, hashes checked; network
ACHATES_APPARMOR_PARSER=build/aa-parser bash tests/fixtures/review/M5-T7b/tools/pin.sh .
ACHATES_APPARMOR_PARSER=build/aa-parser bash tests/fixtures/review/M5-T7b/run.sh .   # also compares every pin with the parser
```

A builder who changes the profile cannot write here: with `ACHATES_APPARMOR_PARSER` set, `run.sh` judges a text without a pin
with the live parser, writes nothing, and still fails ("no pin") until the reviewer pins it in the next round. Without the
variable, the gate shows the same "no pin" failure, by design.

The pins were made with the parser on `abi/4.0` as the kernel features; `abi/3.0` gives the same mount lines for every variant.
A new pin is the reviewer's to read: the judge only says whether the requests pass.

## Evidence (not run by the gate)

- `expected/trial/achates-trial.txt` (sha256 `d92cefc0…`) and `expected/trial/container-trial.sh` (`860cd046…`): the person's
  trial output and the operator's script, copied from the main checkout's ignored `build/m5-t7a-trial/`.
- `probes/peer-stdin.sh` and `expected/peer-stdin.txt`: the volunteer of `check.sh --peer` ends at once when its stdin is
  `/dev/null` (as `docker run -d` without `-i` gives it), stays while its stdin is an open pipe, and the check's `--run` against
  the ended volunteer throws the trial's `NoSuchFileException` at `PolicyProbe.java:261`. The cause of the trial's peer error is
  the trial script, not the profiles.
