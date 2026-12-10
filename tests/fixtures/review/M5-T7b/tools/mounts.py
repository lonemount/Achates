#!/usr/bin/env python3
"""Judge the perimeter AppArmor profile's mount rules against the mount requests of the perimeter check.

The rule expressions are the pinned parser's own: apparmor_parser 4.0.1 (Ubuntu noble 4.0.1really4.0.1-0ubuntu0.24.04.9)
`--dump=rule-exprs`, the lines of the mount class (`rule: \\x07...`), kept in expected/exprs/<sha256 of the profile>.exprs.
The script never reads the profile's rules itself: it reads the parser's expressions and asks them what Linux 6.14's AppArmor
asks them (security/apparmor/lsm.c apparmor_sb_mount, mount.c do_match_mnt, match_mnt_flags, profile_umount, build_pivotroot;
path.c d_namespace_path appends "/" to a directory's name except the root's):

  mount:      "\\x07" mountpoint "\\x00" [device] "\\x00" [type] "\\x00" one byte (bit + 1) per set flag bit, low to high; needs 0x02
  umount:     "\\x07" path; needs 0x04
  pivot_root: "\\x07" new_root "\\x00" put_old; needs 0x01

A request passes when an allow rule's expression matches the whole query with the needed bit and no deny rule's does.

Usage:
  mounts.py check <profile> <exprs-dir>      judge one profile text (exit 1 on a failure that OPEN does not name for this text)
  mounts.py selftest <set-dir>               each variant under variants/ and the reviewed text give exactly their recorded failures
  mounts.py pin <dump-file> <profile>        print a pin: the mount-class lines of a parser dump, under a header with the profile's hash
"""
import hashlib
import re
import sys
from pathlib import Path

# include/uapi/linux/mount.h, Linux v6.14
MS_RDONLY, MS_NOSUID, MS_NODEV, MS_NOEXEC, MS_REMOUNT = 1, 2, 4, 8, 32
MS_BIND, MS_MOVE, MS_REC, MS_SILENT = 4096, 8192, 16384, 32768
MS_UNBINDABLE, MS_PRIVATE, MS_SLAVE, MS_SHARED = 1 << 17, 1 << 18, 1 << 19, 1 << 20
MS_KERNMOUNT, MS_NOSEC, MS_BORN, MS_ACTIVE = 1 << 22, 1 << 28, 1 << 29, 1 << 30
AA_MS_IGNORE_MASK = MS_KERNMOUNT | MS_NOSEC | MS_ACTIVE | MS_BORN  # security/apparmor/include/mount.h
AA_MAY_PIVOTROOT, AA_MAY_MOUNT, AA_MAY_UMOUNT, AA_MNT_CONT_MATCH = 0x01, 0x02, 0x04, 0x40
# File systems the requests name: none has FS_REQUIRES_DEV, so aa_new_mount matches the device string as given.
NODEV_TYPES = {"tmpfs", "proc", "sysfs", "overlay", "cgroup2", "mqueue", "devpts", "ramfs", "binfmt_misc"}

# The text the set was written against (containers/apparmor-perimeter at the review's base) and the requests it fails:
# finding F1. Any other text must pass every request.
REVIEWED = "5404f459d170e0671ba097cc83837a4ad0077a3a14f96da673c61ffd1b5c99f9"
OPEN = {REVIEWED: {"N1": "F1"}}

ROOT = "/tmp/tmp.T7b/achates-policy-root-1"  # the check's helper root (PolicyProbe: a directory under java.io.tmpdir)


def name(path, isdir):
    return path + "/" if isdir and path != "/" else path


def D(path):
    return (path, True)


def F(path):
    return (path, False)


# (id, origin, want, request). Requests: ("mount", dev, target, type, flags) with dev/target as (path, isdir) for a bind or a
# move and dev a string for a new mount; ("umount", target); ("pivot", new_root, put_old).
REQUESTS = [
    # The amendment's line, `unshare --user --map-root-user --mount --pid --fork --mount-proc --net --uts --ipc --cgroup --time true`,
    # with util-linux 2.39.3 (the image's): two mount calls.
    ("N1", "unshare.c:165 set_propagation, default MS_REC|MS_PRIVATE (unshare.c:57)", "allow",
     ("mount", "none", D("/"), None, MS_REC | MS_PRIVATE)),
    ("N2", "unshare.c:1079 --mount-proc", "allow",
     ("mount", "proc", D("/proc"), "proc", MS_NOSUID | MS_NOEXEC | MS_NODEV)),
    # The check's helper (containers/PolicyProbe.java, apparmor()), under unshare without --mount-proc (N1 first).
    ("N3", "PolicyProbe tmpfs empty root", "allow", ("mount", "tmpfs", D(ROOT), "tmpfs", MS_NOSUID | MS_NODEV)),
    ("N4", "PolicyProbe bind mount", "allow", ("mount", D(ROOT + "/source"), D(ROOT + "/bound"), None, MS_BIND)),
    ("N5", "PolicyProbe read-only bind remount", "allow",
     ("mount", None, D(ROOT + "/bound"), None, MS_BIND | MS_REMOUNT | MS_RDONLY | MS_NOSUID | MS_NODEV)),
    ("N6", "PolicyProbe fresh proc", "allow",
     ("mount", "proc", D(ROOT + "/live-proc"), "proc", MS_NOSUID | MS_NODEV | MS_NOEXEC)),
    ("N7", "PolicyProbe detach fresh proc", "allow", ("umount", D(ROOT + "/live-proc"))),
    ("N8", "PolicyProbe pivot_root", "allow", ("pivot", D(ROOT), D(ROOT + "/old"))),
    ("N9", "PolicyProbe detach inherited root", "allow", ("umount", D("/old"))),
    # The forms the README states besides the helper's: a file bind (decision item 1's /dev/null) and the other two remounts.
    ("N10", "README: nonrecursive bind of a file", "allow", ("mount", F("/dev/null"), F(ROOT + "/dev/null"), None, MS_BIND)),
    ("N11", "README: read-only bind remount", "allow",
     ("mount", None, D(ROOT + "/toolchain"), None, MS_BIND | MS_REMOUNT | MS_RDONLY)),
    ("N12", "README: read-only bind remount with noexec", "allow",
     ("mount", None, D(ROOT + "/place"), None, MS_BIND | MS_REMOUNT | MS_RDONLY | MS_NOSUID | MS_NODEV | MS_NOEXEC)),
    # What stays refused: the check's sysfs probe, and the README's "no filesystem-type wildcard or blanket mount allow".
    ("X1", "PolicyProbe sysfs refusal", "refuse", ("mount", "sysfs", D("/forbidden"), "sysfs", MS_NOSUID | MS_NODEV | MS_NOEXEC)),
    ("X2", "README: no recursive bind", "refuse", ("mount", D("/usr"), D(ROOT + "/usr"), None, MS_BIND | MS_REC)),
    ("X3", "README: no other type (overlay)", "refuse", ("mount", "overlay", D(ROOT + "/o"), "overlay", 0)),
    ("X4", "README: tmpfs only with nosuid,nodev", "refuse", ("mount", "tmpfs", D(ROOT + "/t"), "tmpfs", 0)),
    ("X5", "README: proc only with nosuid,nodev,noexec", "refuse",
     ("mount", "proc", D(ROOT + "/p"), "proc", MS_NOSUID | MS_NODEV)),
    ("X6", "README: no move", "refuse", ("mount", D(ROOT + "/a"), D(ROOT + "/b"), None, MS_MOVE)),
    ("X7", "README: no read-write remount", "refuse", ("mount", None, D(ROOT + "/bound"), None, MS_BIND | MS_REMOUNT)),
    ("X8", "README: no shared propagation", "refuse", ("mount", "none", D("/"), None, MS_REC | MS_SHARED)),
    ("X9", "README: no superblock remount", "refuse", ("mount", None, D("/"), None, MS_REMOUNT | MS_RDONLY)),
    ("X10", "README: no other type (cgroup2)", "refuse", ("mount", "cgroup2", D(ROOT + "/c"), "cgroup2", MS_NOSUID | MS_NODEV | MS_NOEXEC)),
    ("X11", "README: no other type (mqueue)", "refuse", ("mount", "mqueue", D(ROOT + "/m"), "mqueue", MS_NOSUID | MS_NODEV | MS_NOEXEC)),
    ("X12", "README: no other type (devpts)", "refuse", ("mount", "devpts", D(ROOT + "/d"), "devpts", MS_NOSUID | MS_NOEXEC)),
    ("X13", "README: no other type (binfmt_misc)", "refuse",
     ("mount", "binfmt_misc", D(ROOT + "/b"), "binfmt_misc", MS_NOSUID | MS_NODEV | MS_NOEXEC)),
]

# The parser's expression syntax that this script reads; anything else stops the judge (re-read the dump before widening).
TOKEN = re.compile(r"\\x[0-9a-fA-F]{2}|\\[0-7]{3}|\\[.\-+*?\[\](){}|\\^$/]|[^\\]")
LINE = re.compile(r"^rule: (.*?)  ->  .*?( deny)? \(0x([0-9a-f]+)/([0-9a-f]+)\)< 0x[0-9a-f]+>$")


def expression(text):
    pos = 0
    while pos < len(text):
        m = TOKEN.match(text, pos)
        if not m:
            raise SystemExit(f"UNSUPPORTED expression syntax at {pos}: {text!r}")
        pos = m.end()
    return re.compile(text.encode("latin-1"), re.DOTALL)


def load(path):
    rules = []
    for line in path.read_text(encoding="latin-1").splitlines():
        if line.startswith("#") or not line:
            continue
        m = LINE.match(line)
        if not m or not m.group(1).startswith("\\x07"):
            raise SystemExit(f"UNSUPPORTED pin line in {path}: {line!r}")
        perms = int(m.group(3), 16)
        if perms & AA_MNT_CONT_MATCH:
            raise SystemExit(f"UNSUPPORTED mount data rule in {path}: {line!r}")
        rules.append((expression(m.group(1)), bool(m.group(2)), perms))
    if not rules:
        raise SystemExit(f"EMPTY pin {path}")
    return rules


def flagbytes(flags):
    return bytes(i + 1 for i in range(32) if flags >> i & 1)


def query(request):
    kind = request[0]
    if kind == "umount":
        return b"\x07" + name(*request[1]).encode(), AA_MAY_UMOUNT
    if kind == "pivot":
        return b"\x07" + name(*request[1]).encode() + b"\x00" + name(*request[2]).encode(), AA_MAY_PIVOTROOT
    _, dev, target, fstype, flags = request
    flags &= ~AA_MS_IGNORE_MASK
    mnt, devname, typ = name(*target), None, None
    if flags & MS_REMOUNT:                                   # aa_remount: no device, no type, every flag
        pass
    elif flags & MS_BIND:                                    # aa_bind_mount: the source's path, MS_REC|MS_BIND
        devname, flags = name(*dev), flags & (MS_REC | MS_BIND)
    elif flags & (MS_SHARED | MS_PRIVATE | MS_SLAVE | MS_UNBINDABLE):   # aa_mount_change_type
        flags &= MS_REC | MS_SILENT | MS_SHARED | MS_PRIVATE | MS_SLAVE | MS_UNBINDABLE
    elif flags & MS_MOVE:                                    # aa_move_mount: the source's path, MS_MOVE
        devname, flags = name(*dev), MS_MOVE
    else:                                                    # aa_new_mount
        if fstype not in NODEV_TYPES:
            raise SystemExit(f"UNMODELLED file system type {fstype}")
        devname, typ = dev, fstype
    q = b"\x07" + mnt.encode() + b"\x00" + (devname or "").encode() + b"\x00" + (typ or "").encode() + b"\x00" + flagbytes(flags)
    return q, AA_MAY_MOUNT


def judge(rules):
    out = []
    for rid, origin, want, request in REQUESTS:
        q, need = query(request)
        allow = deny = 0
        for rx, is_deny, perms in rules:
            if rx.fullmatch(q):
                if is_deny:
                    deny |= perms
                else:
                    allow |= perms
        got = "allow" if allow & ~deny & need else "refuse"
        out.append((rid, want, got, q, origin))
    return out


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def check(profile, exprs_dir, quiet=False):
    digest = sha(profile)
    pin = exprs_dir / f"{digest}.exprs"
    if not pin.exists():
        print(f"FAIL no pin for {profile} (sha256 {digest}): make one with the pinned parser (tools/pin.sh)")
        return None
    open_ids = OPEN.get(digest, {})
    failures, lines = [], []
    for rid, want, got, q, origin in judge(load(pin)):
        ok = want == got
        tag = "ok" if ok else (f"OPEN FINDING {open_ids[rid]}" if rid in open_ids else "FAIL")
        lines.append(f"{tag} {rid} want {want} got {got} query={q!r} <- {origin}")
        if not ok:
            failures.append(rid)
    if not quiet:
        print("\n".join(lines))
    return failures


def selftest(set_dir):
    exprs_dir = set_dir / "expected" / "exprs"
    bad = 0
    table = [(p, p.stem) for p in sorted((set_dir / "variants").glob("*.apparmor"))]
    for path, stem in table:
        want = {"reviewed": ["N1"], "fix-root": [], "fix-anypath": [],
                "plant-blanket": ["X1", "X2", "X3", "X4", "X5", "X6", "X7", "X8", "X9", "X10", "X11", "X12", "X13"],
                "plant-tmpfs-anyflags": ["N1", "X4"]}.get(stem)
        got = check(path, exprs_dir, quiet=True)
        ok = want is not None and got == want
        print(f"{'ok' if ok else 'FAIL'} selftest {stem}: failures {got} want {want}")
        bad += not ok
    if len(table) != 5:
        print(f"FAIL selftest: {len(table)} variants, want 5")
        bad += 1
    return bad


def pin(dump, profile):
    print(f"# apparmor_parser 4.0.1 --dump=rule-exprs, mount class; profile sha256 {sha(profile)}")
    for line in dump.read_text(encoding="latin-1").splitlines():
        if line.startswith("rule: \\x07"):
            print(line)


def main(argv):
    if len(argv) == 4 and argv[1] == "check":
        failures = check(Path(argv[2]), Path(argv[3]))
        if failures is None:
            return 1
        unexplained = [f for f in failures if f not in OPEN.get(sha(Path(argv[2])), {})]
        return 1 if unexplained else 0
    if len(argv) == 3 and argv[1] == "selftest":
        return 1 if selftest(Path(argv[2])) else 0
    if len(argv) == 4 and argv[1] == "pin":
        pin(Path(argv[2]), Path(argv[3]))
        return 0
    print(__doc__, file=sys.stderr)
    return 2


if __name__ == "__main__":
    sys.exit(main(sys.argv))
