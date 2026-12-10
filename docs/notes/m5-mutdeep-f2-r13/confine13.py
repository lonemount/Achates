#!/usr/bin/env python3
"""P31's helper (architect, M5-mutdeep-f2 round 13): run a command in a Landlock domain (Linux, ABI 6 here).

  python3 confine13.py --write DIR[:DIR...] --deny-read PATH[:PATH...] -- COMMAND [ARG...]

Writes (create, write, truncate, remove, rename, link, make a directory or a special file) are allowed only beneath the
--write directories and /dev. Reads and execution are allowed everywhere except beneath each --deny-read path. Landlock
grants by hierarchy, so "everywhere but" is computed from the file system, not typed: every entry of / is granted, except
that an entry which is a denied path or one of its ancestors is not granted itself; its own entries are granted in turn,
by the same rule, down to the denied path, which is never granted. The grants are counted on standard error (their names
are not printed). The domain is inherited by every child and cannot be left. Exit 2 if the kernel refuses a step.
"""
import ctypes, os, sys

LANDLOCK_CREATE_RULESET_VERSION = 1
SYS_CREATE, SYS_ADD, SYS_RESTRICT = 444, 445, 446
PR_SET_NO_NEW_PRIVS = 38
EXECUTE, WRITE_FILE, READ_FILE, READ_DIR = 1 << 0, 1 << 1, 1 << 2, 1 << 3
REMOVE_DIR, REMOVE_FILE, MAKE_CHAR, MAKE_DIR, MAKE_REG = 1 << 4, 1 << 5, 1 << 6, 1 << 7, 1 << 8
MAKE_SOCK, MAKE_FIFO, MAKE_BLOCK, MAKE_SYM, REFER, TRUNCATE = 1 << 9, 1 << 10, 1 << 11, 1 << 12, 1 << 13, 1 << 14
READ = EXECUTE | READ_FILE | READ_DIR
WRITE = (WRITE_FILE | REMOVE_DIR | REMOVE_FILE | MAKE_CHAR | MAKE_DIR | MAKE_REG | MAKE_SOCK | MAKE_FIFO | MAKE_BLOCK
         | MAKE_SYM | REFER | TRUNCATE)


class Attr(ctypes.Structure):
    _fields_ = [("handled_access_fs", ctypes.c_uint64)]


class PathBeneath(ctypes.Structure):
    _pack_ = 1
    _fields_ = [("allowed_access", ctypes.c_uint64), ("parent_fd", ctypes.c_int32)]


def fail(what):
    print("confine13: " + what + ": errno " + str(ctypes.get_errno()), file=sys.stderr)
    sys.exit(2)


def main(argv):
    if "--" not in argv:
        print(__doc__, file=sys.stderr)
        return 2
    opts, command = argv[:argv.index("--")], argv[argv.index("--") + 1:]
    writes = opts[opts.index("--write") + 1].split(":") if "--write" in opts else []
    denied = [os.path.realpath(p) for p in opts[opts.index("--deny-read") + 1].split(":")] if "--deny-read" in opts else []
    libc = ctypes.CDLL(None, use_errno=True)
    abi = libc.syscall(SYS_CREATE, None, 0, LANDLOCK_CREATE_RULESET_VERSION)
    if abi < 3:
        fail("Landlock ABI %d (3 or more needed)" % abi)
    attr = Attr(READ | WRITE)
    fd = libc.syscall(SYS_CREATE, ctypes.byref(attr), ctypes.sizeof(attr), 0)
    if fd < 0:
        fail("create a ruleset")
    counts = {"read": 0, "write": 0, "withheld": 0}

    def grant(path, access, kind):
        try:
            pfd = os.open(path, os.O_PATH | os.O_CLOEXEC)
        except OSError:
            return
        if not os.path.isdir(path):
            access &= EXECUTE | WRITE_FILE | READ_FILE | TRUNCATE   # a file takes only the accesses of a file
        rule = PathBeneath(access, pfd)
        if libc.syscall(SYS_ADD, fd, 1, ctypes.byref(rule), 0) != 0:
            fail("add a rule")
        os.close(pfd)
        counts[kind] += 1

    def reads(directory):
        for name in sorted(os.listdir(directory)):
            path = os.path.join(directory, name)
            real = os.path.realpath(path)
            if real in denied:
                counts["withheld"] += 1
                continue
            if any(d.startswith(real.rstrip("/") + "/") for d in denied):
                if os.path.isdir(real):
                    reads(real)
                continue
            grant(path, READ, "read")

    reads("/")
    for w in writes + ["/dev"]:
        grant(w, READ | WRITE, "write")
    print("confine13: abi %d, %d read grant(s), %d write grant(s), %d path(s) withheld"
          % (abi, counts["read"], counts["write"], counts["withheld"]), file=sys.stderr)
    if libc.prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) != 0:
        fail("no_new_privs")
    if libc.syscall(SYS_RESTRICT, fd, 0) != 0:
        fail("restrict")
    sys.stderr.flush()
    os.execvp(command[0], command)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
