#!/usr/bin/env python3
"""P49's tracer of file opens (architect, M5-mutdeep-f2 round 18; decision "M5-mutdeep-f2, round 18's form", item 3 (a)).

  python3 opens18.py --record FILE [--] COMMAND ARG...

Runs COMMAND and records every open(2), openat(2), openat2(2) and creat(2) of it and of every process and thread it makes, with the result
the kernel returned, and every execve(2) and execveat(2) that succeeded. This container has no strace and no compiler, so the tracer is
strace's own method in python with ctypes: the child asks to be traced (PTRACE_TRACEME), stops itself, installs a seccomp filter that
returns SECCOMP_RET_TRACE for exactly those six system calls and SECCOMP_RET_ALLOW for every other (so nothing else is slowed), and execs
the command; the tracer follows forks, vforks, clones and execs (PTRACE_O_TRACEFORK, ...VFORK, ...CLONE, ...EXEC, ...SECCOMP,
...EXITKILL), reads each traced call's number and arguments at its seccomp stop (PTRACE_GET_SYSCALL_INFO), the path from the process's
memory (/proc/<pid>/mem), and the result at the call's exit stop. The filter is inherited by every descendant, so a process the command
starts (a JVM, git, bash, python) is traced the same way; a Landlock domain a descendant installs (round 14's confine14.py) sits beside the
filter and its refusals show as the result EACCES.

Each line of FILE: <pid>\t<comm>\t<call>\t<mode>\t<result>\t<path>\t<real path>
  call    open | openat | openat2 | creat | exec
  mode    r, w or rw (the access mode), with +c for O_CREAT, +t for O_TRUNC, +d for O_DIRECTORY, +p for O_PATH; - for exec
  result  ok, or E<errno> (ENOENT 2, EACCES 13, ...)
  path    as the process gave it, made absolute against its working directory or the directory descriptor it named
  real    the path with symbolic links resolved (empty when it does not exist)
What it does not see: a file inherited as an open descriptor (no open happens), a read through a descriptor passed from outside, mmap of an
already open file, and a SIGSTOP sent to a traced process (the tracer swallows the initial stop of each new tracee and passes every other
signal through). Exit: the command's exit status (128 + n when a signal n ended it); 125 when the tracer itself cannot run.
"""
import ctypes, errno, os, signal, struct, sys

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
libc.prctl.restype = ctypes.c_int
libc.prctl.argtypes = [ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong]

PTRACE_TRACEME, PTRACE_CONT, PTRACE_SYSCALL, PTRACE_SETOPTIONS, PTRACE_GET_SYSCALL_INFO = 0, 7, 24, 0x4200, 0x420E
O_TRACESYSGOOD, O_TRACEFORK, O_TRACEVFORK, O_TRACECLONE, O_TRACEEXEC, O_TRACESECCOMP, O_EXITKILL = 1, 2, 4, 8, 0x10, 0x80, 0x100000
EVENT_FORK, EVENT_VFORK, EVENT_CLONE, EVENT_EXEC, EVENT_SECCOMP = 1, 2, 3, 4, 7
PR_SET_NO_NEW_PRIVS, PR_SET_SECCOMP, SECCOMP_MODE_FILTER = 38, 22, 2
WALL = 0x40000000
AUDIT_ARCH_X86_64 = 0xC000003E
SYSCALL_INFO_SIZE = 88
NR = {2: "open", 257: "openat", 437: "openat2", 85: "creat", 59: "exec", 322: "exec"}
AT_FDCWD = -100
O_WRONLY, O_RDWR, O_CREAT, O_TRUNC, O_DIRECTORY, O_PATH = 1, 2, 0o100, 0o1000, 0o200000, 0o10000000
PAGE = 4096


class sock_filter(ctypes.Structure):
    _fields_ = [("code", ctypes.c_uint16), ("jt", ctypes.c_uint8), ("jf", ctypes.c_uint8), ("k", ctypes.c_uint32)]


class sock_fprog(ctypes.Structure):
    _fields_ = [("len", ctypes.c_uint16), ("filter", ctypes.POINTER(sock_filter))]


def seccomp_program():
    """The BPF filter: on x86-64, the six calls return SECCOMP_RET_TRACE; everything else SECCOMP_RET_ALLOW."""
    LD_W_ABS, JEQ_K, RET_K = 0x20, 0x15, 0x06
    ALLOW, TRACE = 0x7FFF0000, 0x7FF00000
    nrs = sorted(NR)
    ins = [(LD_W_ABS, 0, 0, 4), (JEQ_K, 1, 0, AUDIT_ARCH_X86_64), (RET_K, 0, 0, ALLOW), (LD_W_ABS, 0, 0, 0)]
    for i, nr in enumerate(nrs):
        ins.append((JEQ_K, len(nrs) - i, 0, nr))
    ins.append((RET_K, 0, 0, ALLOW))
    ins.append((RET_K, 0, 0, TRACE))
    arr = (sock_filter * len(ins))(*[sock_filter(*x) for x in ins])
    return sock_fprog(len(ins), arr), arr


def child(cmd):
    if libc.ptrace(PTRACE_TRACEME, 0, None, None) != 0:
        os.write(2, b"opens18: PTRACE_TRACEME refused, errno %d\n" % ctypes.get_errno()); os._exit(125)
    os.kill(os.getpid(), signal.SIGSTOP)
    if libc.prctl(PR_SET_NO_NEW_PRIVS, 1, 0, 0, 0) != 0:
        os.write(2, b"opens18: PR_SET_NO_NEW_PRIVS refused, errno %d\n" % ctypes.get_errno()); os._exit(125)
    prog, keep = seccomp_program()
    if libc.prctl(PR_SET_SECCOMP, SECCOMP_MODE_FILTER, ctypes.addressof(prog), 0, 0) != 0:
        os.write(2, b"opens18: the seccomp filter was refused, errno %d\n" % ctypes.get_errno()); os._exit(125)
    try:
        os.execvp(cmd[0], cmd)
    except OSError as e:
        os.write(2, ("opens18: cannot run %s: %s\n" % (cmd[0], e)).encode()); os._exit(127)


class Tracer:
    def __init__(self, out):
        self.out = out
        self.mem = {}
        self.pending = {}
        self.known = set()

    def memfd(self, pid):
        fd = self.mem.get(pid)
        if fd is None:
            fd = os.open("/proc/%d/mem" % pid, os.O_RDONLY)
            self.mem[pid] = fd
        return fd

    def read_string(self, pid, addr):
        if addr == 0:
            return ""
        out = b""
        fd = self.memfd(pid)
        while len(out) < 4096:
            n = PAGE - (addr % PAGE)
            try:
                chunk = os.pread(fd, n, addr)
            except OSError:
                break
            if not chunk:
                break
            k = chunk.find(b"\0")
            if k >= 0:
                out += chunk[:k]
                break
            out += chunk
            addr += len(chunk)
        return out.decode("utf-8", "surrogateescape")

    def read_u64(self, pid, addr):
        try:
            return struct.unpack("<Q", os.pread(self.memfd(pid), 8, addr))[0]
        except OSError:
            return 0

    def absolute(self, pid, dfd, path):
        if path.startswith("/"):
            return os.path.normpath(path)
        dfd = ctypes.c_int(dfd & 0xFFFFFFFF).value   # the descriptor is an int in a 64-bit register
        try:
            base = os.readlink("/proc/%d/cwd" % pid) if dfd == AT_FDCWD else os.readlink("/proc/%d/fd/%d" % (pid, dfd))
        except OSError:
            base = "?"
        return os.path.normpath(os.path.join(base, path)) if path else base

    def comm(self, pid):
        try:
            with open("/proc/%d/comm" % pid) as f:
                return f.read().strip()
        except OSError:
            return "?"

    def mode(self, flags):
        m = {0: "r", O_WRONLY: "w", O_RDWR: "rw"}.get(flags & 3, "?")
        for bit, c in ((O_CREAT, "c"), (O_TRUNC, "t"), (O_DIRECTORY, "d"), (O_PATH, "p")):
            if flags & bit:
                m += "+" + c
        return m

    def record(self, pid, call, mode, result, path):
        try:
            real = os.path.realpath(path) if os.path.exists(path) else ""
        except OSError:
            real = ""
        self.out.write("%d\t%s\t%s\t%s\t%s\t%s\t%s\n" % (pid, self.comm(pid), call, mode, result, path, real))

    def at_seccomp(self, pid, info):
        nr = struct.unpack_from("<Q", info, 24)[0]
        args = struct.unpack_from("<6Q", info, 32)
        call = NR.get(nr)
        if call is None:
            return
        if nr == 2:
            dfd, path, flags = AT_FDCWD, args[0], args[1]
        elif nr == 257:
            dfd, path, flags = args[0], args[1], args[2]
        elif nr == 437:
            dfd, path, flags = args[0], args[1], self.read_u64(pid, args[2])
        elif nr == 85:
            dfd, path, flags = AT_FDCWD, args[0], O_WRONLY | O_CREAT | O_TRUNC
        elif nr == 59:
            dfd, path, flags = AT_FDCWD, args[0], None
        else:
            dfd, path, flags = args[0], args[1], None
        p = self.absolute(pid, dfd, self.read_string(pid, path))
        self.pending[pid] = (call, "-" if flags is None else self.mode(flags), p)

    def at_exit(self, pid, info):
        rval = struct.unpack_from("<q", info, 24)[0]
        call, mode, path = self.pending.pop(pid, (None, None, None))
        if call is None:
            return
        if call == "exec":
            return   # a failed exec (a successful one shows as an exec event and never reaches its exit stop)
        self.record(pid, call, mode, "ok" if rval >= 0 else "E%d" % -rval, path)

    def at_exec(self, pid):
        fd = self.mem.pop(pid, None)   # the process's memory is new after an exec: the descriptor held the old image
        if fd is not None:
            os.close(fd)
        call, mode, path = self.pending.pop(pid, (None, None, None))
        if call == "exec":
            self.record(pid, "exec", "-", "ok", path)

    def forget(self, pid):
        self.known.discard(pid)
        self.pending.pop(pid, None)
        fd = self.mem.pop(pid, None)
        if fd is not None:
            os.close(fd)

    def run(self, cmd):
        root = os.fork()
        if root == 0:
            child(cmd)
        _, st = os.waitpid(root, WALL)
        if not os.WIFSTOPPED(st):
            sys.stderr.write("opens18: the child did not stop\n"); return 125
        opts = O_TRACESYSGOOD | O_TRACEFORK | O_TRACEVFORK | O_TRACECLONE | O_TRACEEXEC | O_TRACESECCOMP | O_EXITKILL
        if libc.ptrace(PTRACE_SETOPTIONS, root, None, ctypes.c_void_p(opts)) != 0:
            sys.stderr.write("opens18: PTRACE_SETOPTIONS refused, errno %d\n" % ctypes.get_errno()); return 125
        self.known.add(root)
        libc.ptrace(PTRACE_CONT, root, None, None)
        info = ctypes.create_string_buffer(SYSCALL_INFO_SIZE)
        status = 125
        while self.known:
            try:
                pid, st = os.waitpid(-1, WALL)
            except ChildProcessError:
                break
            if os.WIFEXITED(st) or os.WIFSIGNALED(st):
                if pid == root:
                    status = os.WEXITSTATUS(st) if os.WIFEXITED(st) else 128 + os.WTERMSIG(st)
                self.forget(pid)
                continue
            if not os.WIFSTOPPED(st):
                continue
            sig, event = os.WSTOPSIG(st), st >> 16
            if pid not in self.known:
                self.known.add(pid)                      # a new fork, vfork or clone: its first stop is the attach's
                libc.ptrace(PTRACE_CONT, pid, None, None)
                continue
            if event == EVENT_SECCOMP or sig == (signal.SIGTRAP | 0x80):
                r = libc.ptrace(PTRACE_GET_SYSCALL_INFO, pid, ctypes.c_void_p(SYSCALL_INFO_SIZE), info)
                op = info.raw[0] if r >= 0 else -1
                if op == 3:
                    self.at_seccomp(pid, info.raw)
                    libc.ptrace(PTRACE_SYSCALL, pid, None, None)
                elif op == 1:
                    libc.ptrace(PTRACE_SYSCALL, pid, None, None)
                elif op == 2:
                    self.at_exit(pid, info.raw)
                    libc.ptrace(PTRACE_CONT, pid, None, None)
                else:
                    sys.stderr.write("opens18: PTRACE_GET_SYSCALL_INFO gave op %d at a syscall stop of %d\n" % (op, pid))
                    libc.ptrace(PTRACE_CONT, pid, None, None)
            elif event == EVENT_EXEC:
                self.at_exec(pid)
                libc.ptrace(PTRACE_CONT, pid, None, None)
            elif event in (EVENT_FORK, EVENT_VFORK, EVENT_CLONE):
                libc.ptrace(PTRACE_CONT, pid, None, None)
            elif sig == signal.SIGSTOP:
                libc.ptrace(PTRACE_CONT, pid, None, None)
            else:
                libc.ptrace(PTRACE_CONT, pid, None, ctypes.c_void_p(sig))
        return status


def main(argv):
    if len(argv) < 3 or argv[0] != "--record":
        sys.stderr.write(__doc__); return 125
    record = argv[1]
    cmd = argv[2:]
    if cmd and cmd[0] == "--":
        cmd = cmd[1:]
    if not cmd:
        sys.stderr.write("opens18: no command\n"); return 125
    with open(record, "w") as out:
        return Tracer(out).run(cmd)


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
