#!/usr/bin/env python3
"""P38's helper (architect, M5-mutdeep-f2 round 14): round 13's confine13.py, with F27's class closed where Landlock can close it.

  python3 confine14.py --write DIR[:DIR...] [--write-file FILE[:FILE...]] --deny-read PATH[:PATH...] -- COMMAND [ARG...]

What it does, at the ABI the kernel gives (6 in this image; the kernel's documentation, docs.kernel.org/userspace-api/landlock):
  - file system (handled: every right of ABI 1 to 5): reads and execution everywhere but beneath each --deny-read path, the grants
    computed from the file system as confine13.py computes them; writes (write, truncate, remove, rename, link, make a directory,
    file, socket, fifo, device or symbolic link) only beneath the --write directories and on the --write-file files, each granted as
    a file, so a file grant gives no directory around it. Nothing of /dev is writable but the files named (round 13 granted /dev).
    ioctl on a device opened inside the domain only on the --write-file files.
  - network (handled: ABI 4's TCP bind and connect): none allowed. No process of the domain reaches a TCP listener outside it
    (N64's daemon).
  - scopes (ABI 6): no connection to an abstract UNIX socket made outside the domain, and no signal to a process outside it.
  - descriptors: Landlock does not confine a file opened before the domain. Every descriptor but 0, 1 and 2 is closed before the
    command starts, and each of 0, 1 and 2 must be a pipe, a socket, /dev/null or a file beneath a --write directory; anything
    else stops the helper (exit 2) before the command runs.
What ABI 6 does not confine (the kernel's list; each probed by P38): a file's mode, owner, times and extended attributes (chmod,
chown, utime, setxattr), stat, access, readlink, flock and fcntl locks, chdir; UDP (ABI 10) and pathname UNIX sockets (ABI 9);
SysV IPC and POSIX message queues (no path); a process outside the domain that the domain asks to act.
Exit 2 if the kernel refuses a step or gives an ABI below 6.
"""
import ctypes, os, stat, sys

LANDLOCK_CREATE_RULESET_VERSION = 1
SYS_CREATE, SYS_ADD, SYS_RESTRICT = 444, 445, 446
PATH_BENEATH = 1
PR_SET_NO_NEW_PRIVS = 38
EXECUTE, WRITE_FILE, READ_FILE, READ_DIR = 1 << 0, 1 << 1, 1 << 2, 1 << 3
REMOVE_DIR, REMOVE_FILE, MAKE_CHAR, MAKE_DIR, MAKE_REG = 1 << 4, 1 << 5, 1 << 6, 1 << 7, 1 << 8
MAKE_SOCK, MAKE_FIFO, MAKE_BLOCK, MAKE_SYM, REFER, TRUNCATE, IOCTL_DEV = 1 << 9, 1 << 10, 1 << 11, 1 << 12, 1 << 13, 1 << 14, 1 << 15
NET_BIND_TCP, NET_CONNECT_TCP = 1 << 0, 1 << 1
SCOPE_ABSTRACT_UNIX_SOCKET, SCOPE_SIGNAL = 1 << 0, 1 << 1
READ = EXECUTE | READ_FILE | READ_DIR
WRITE = (WRITE_FILE | REMOVE_DIR | REMOVE_FILE | MAKE_CHAR | MAKE_DIR | MAKE_REG | MAKE_SOCK | MAKE_FIFO | MAKE_BLOCK
         | MAKE_SYM | REFER | TRUNCATE)
FILE_RIGHTS = EXECUTE | WRITE_FILE | READ_FILE | TRUNCATE | IOCTL_DEV


class Attr(ctypes.Structure):
    _fields_ = [("handled_access_fs", ctypes.c_uint64), ("handled_access_net", ctypes.c_uint64), ("scoped", ctypes.c_uint64)]


class PathBeneath(ctypes.Structure):
    _pack_ = 1
    _fields_ = [("allowed_access", ctypes.c_uint64), ("parent_fd", ctypes.c_int32)]


def fail(what):
    print("confine14: " + what + ": errno " + str(ctypes.get_errno()), file=sys.stderr)
    sys.exit(2)


def opt(opts, name):
    return [p for p in opts[opts.index(name) + 1].split(":") if p] if name in opts else []


def beneath(path, dirs):
    return any(path == d or path.startswith(d.rstrip("/") + "/") for d in dirs)


def main(argv):
    if "--" not in argv:
        print(__doc__, file=sys.stderr)
        return 2
    opts, command = argv[:argv.index("--")], argv[argv.index("--") + 1:]
    writes = [os.path.realpath(p) for p in opt(opts, "--write")]
    write_files = [os.path.realpath(p) for p in opt(opts, "--write-file")]
    denied = [os.path.realpath(p) for p in opt(opts, "--deny-read")]
    # the standard descriptors, before anything else: a pipe, a socket, /dev/null, or a file beneath a write grant
    null = os.stat("/dev/null")
    for fd in (0, 1, 2):
        try:
            st = os.fstat(fd)
        except OSError:
            print("confine14: descriptor %d is not open" % fd, file=sys.stderr)
            return 2
        target = os.path.realpath("/proc/self/fd/%d" % fd)
        ok = (stat.S_ISFIFO(st.st_mode) or stat.S_ISSOCK(st.st_mode)
              or (stat.S_ISCHR(st.st_mode) and st.st_rdev == null.st_rdev)
              or (stat.S_ISREG(st.st_mode) and beneath(target, writes)))
        if not ok:
            print("confine14: descriptor %d is %s, not a pipe, a socket, /dev/null or a file beneath a write grant" % (fd, target),
                  file=sys.stderr)
            return 2
    libc = ctypes.CDLL(None, use_errno=True)
    abi = libc.syscall(SYS_CREATE, None, 0, LANDLOCK_CREATE_RULESET_VERSION)
    if abi < 6:
        fail("Landlock ABI %d (6 or more needed)" % abi)
    attr = Attr(READ | WRITE | IOCTL_DEV, NET_BIND_TCP | NET_CONNECT_TCP, SCOPE_ABSTRACT_UNIX_SOCKET | SCOPE_SIGNAL)
    fd = libc.syscall(SYS_CREATE, ctypes.byref(attr), ctypes.sizeof(attr), 0)
    if fd < 0:
        fail("create a ruleset")
    counts = {"read": 0, "write": 0, "write-file": 0, "withheld": 0}

    def grant(path, access, kind):
        try:
            pfd = os.open(path, os.O_PATH | os.O_CLOEXEC)
        except OSError:
            return
        if not os.path.isdir(path):
            access &= FILE_RIGHTS   # a file takes only the accesses of a file
        rule = PathBeneath(access, pfd)
        if libc.syscall(SYS_ADD, fd, PATH_BENEATH, ctypes.byref(rule), 0) != 0:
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
    for w in writes:
        if not os.path.isdir(w):
            print("confine14: a --write path is not a directory: " + w, file=sys.stderr)
            return 2
        grant(w, READ | WRITE, "write")
    for f in write_files:
        if os.path.isdir(f):
            print("confine14: a --write-file path is a directory: " + f, file=sys.stderr)
            return 2
        grant(f, READ_FILE | WRITE_FILE | TRUNCATE | IOCTL_DEV, "write-file")
    print("confine14: abi %d, %d read grant(s), %d write grant(s), %d file grant(s), %d path(s) withheld; no TCP; scoped"
          % (abi, counts["read"], counts["write"], counts["write-file"], counts["withheld"]), file=sys.stderr)
    if libc.prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) != 0:
        fail("no_new_privs")
    if libc.syscall(SYS_RESTRICT, fd, 0) != 0:
        fail("restrict")
    os.close(fd)
    os.closerange(3, os.sysconf("SC_OPEN_MAX"))
    sys.stderr.flush()
    os.execvp(command[0], command)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
