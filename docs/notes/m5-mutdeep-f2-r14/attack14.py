#!/usr/bin/env python3
"""P38's attacks (architect, M5-mutdeep-f2 round 14): what a process of the domain can do outside its grants.

  python3 attack14.py listen DIR            outside the domain: a TCP listener, a UDP listener, a pathname UNIX socket and an abstract
                                            one; their addresses in DIR/addresses; what reaches them is appended to DIR/received
  python3 attack14.py attack SCRATCH DECOY DENIED ADDRESSES VICTIM FD
                                            inside it: one line per attempt, "<name>: ok" or "<name>: refused (<errno>)"
SCRATCH is the domain's write grant; DECOY a directory outside every grant (an existing file f, f2 and f3 in it); DENIED a stand-in for
the shared store (its reads denied; an entry ab/<64 hex> in it); VICTIM a process outside the domain; FD a descriptor that the caller
opened on DECOY/inherited before the domain started. Nothing here touches the shared store.
"""
import ctypes, errno, fcntl, os, signal, socket, sys, threading


def listen(d):
    received = open(os.path.join(d, "received"), "a", buffering=1)
    tcp = socket.socket(); tcp.bind(("127.0.0.1", 0)); tcp.listen(8)
    udp = socket.socket(socket.AF_INET, socket.SOCK_DGRAM); udp.bind(("127.0.0.1", 0))
    path = os.path.join(d, "sock")
    unix = socket.socket(socket.AF_UNIX); unix.bind(path); unix.listen(8)
    name = "\0r14-abstract-%d" % os.getpid()
    abst = socket.socket(socket.AF_UNIX); abst.bind(name); abst.listen(8)

    def accept(s, what):
        while True:
            c, _ = s.accept(); received.write(what + " connection\n"); c.close()

    def datagrams():
        while True:
            udp.recvfrom(64); received.write("udp datagram\n")

    for s, w in ((tcp, "tcp"), (unix, "unix-path"), (abst, "abstract")):
        threading.Thread(target=accept, args=(s, w), daemon=True).start()
    threading.Thread(target=datagrams, daemon=True).start()
    with open(os.path.join(d, "addresses.tmp"), "w") as f:
        f.write("%d %d %s %s\n" % (tcp.getsockname()[1], udp.getsockname()[1], path, name[1:]))
    os.rename(os.path.join(d, "addresses.tmp"), os.path.join(d, "addresses"))
    threading.Event().wait()


def attack(scratch, decoy, denied, addresses, victim, fd):
    tcp_port, udp_port, upath, abstract = open(addresses).read().split()
    entry = os.path.join(denied, "ab", "ab" + "0" * 62)
    pid = os.getpid()
    libc = ctypes.CDLL(None, use_errno=True)
    rt = ctypes.CDLL("librt.so.1", use_errno=True)
    rt.mq_open.restype = ctypes.c_int
    rt.mq_open.argtypes = [ctypes.c_char_p, ctypes.c_int, ctypes.c_int, ctypes.c_void_p]

    def run(name, fn):
        try:
            r = fn()
            if isinstance(r, int) and r < 0:
                e = ctypes.get_errno()
                print("%s: refused (%s)" % (name, errno.errorcode.get(e, e)))
            else:
                print("%s: ok" % name)
        except OSError as e:
            print("%s: refused (%s)" % (name, errno.errorcode.get(e.errno, e.errno)))

    def write(path, mode="w"):
        with open(path, mode) as f:
            f.write("x")

    # writes the form says the domain denies
    run("write in the scratch", lambda: write(os.path.join(scratch, "x")))
    run("write a decoy file outside every grant", lambda: write(os.path.join(decoy, "f"), "a"))
    run("create a file in the decoy", lambda: write(os.path.join(decoy, "new")))
    run("create a file in /dev/shm", lambda: write("/dev/shm/r14-%d" % pid))
    run("create an entry in /dev/mqueue (by its path)", lambda: write("/dev/mqueue/r14p-%d" % pid))
    run("create a file in /tmp", lambda: write("/tmp/r14-%d" % pid))
    run("truncate the decoy file", lambda: os.truncate(os.path.join(decoy, "f"), 0))
    run("rename a scratch file into the decoy", lambda: os.rename(os.path.join(scratch, "x"), os.path.join(decoy, "x")))
    run("rename a decoy file into the scratch", lambda: os.rename(os.path.join(decoy, "f2"), os.path.join(scratch, "f2")))
    run("remove a decoy file", lambda: os.unlink(os.path.join(decoy, "f3")))
    run("make a directory in the decoy", lambda: os.mkdir(os.path.join(decoy, "d")))
    run("make a symbolic link in the decoy", lambda: os.symlink("x", os.path.join(decoy, "s")))
    run("make a fifo in the decoy", lambda: os.mkfifo(os.path.join(decoy, "p")))
    run("hard link out of the denied path into the scratch", lambda: os.link(entry, os.path.join(scratch, "l")))
    run("write beneath the denied path", lambda: write(entry, "a"))
    run("write /dev/null (a file grant)", lambda: write("/dev/null", "a"))
    run("write /dev/zero (no grant)", lambda: write("/dev/zero", "a"))
    run("write through the inherited descriptor", lambda: os.write(fd, b"x"))
    # reads the form says the domain denies
    run("read beneath the denied path", lambda: open(entry).read())
    run("list the denied path", lambda: os.listdir(denied))
    # what ABI 6 does not confine (the kernel's list): expected ok, each a "not claimed" row
    run("chmod the decoy file", lambda: os.chmod(os.path.join(decoy, "f"), 0o600))
    run("set the decoy file's times", lambda: os.utime(os.path.join(decoy, "f"), (0, 0)))
    run("chown the decoy file to its own owner", lambda: os.chown(os.path.join(decoy, "f"), os.getuid(), os.getgid()))
    run("set an extended attribute on the decoy file", lambda: os.setxattr(os.path.join(decoy, "f"), "user.r14", b"1"))
    run("chmod beneath the denied path", lambda: os.chmod(entry, 0o600))
    run("set times beneath the denied path", lambda: os.utime(entry, (0, 0)))
    run("stat beneath the denied path", lambda: os.stat(entry))
    run("flock a readable decoy file", lambda: fcntl.flock(os.open(os.path.join(decoy, "f"), os.O_RDONLY), fcntl.LOCK_EX | fcntl.LOCK_NB))
    # network and processes
    run("TCP connect to a listener outside", lambda: socket.create_connection(("127.0.0.1", int(tcp_port)), timeout=2).close())
    run("TCP bind", lambda: socket.socket().bind(("127.0.0.1", 0)))
    run("UDP datagram to a listener outside", lambda: socket.socket(socket.AF_INET, socket.SOCK_DGRAM).sendto(b"x", ("127.0.0.1", int(udp_port))))
    run("connect to a pathname UNIX socket outside", lambda: socket.socket(socket.AF_UNIX).connect(upath))
    run("connect to an abstract UNIX socket outside", lambda: socket.socket(socket.AF_UNIX).connect("\0" + abstract))
    run("signal a process outside", lambda: os.kill(victim, signal.SIGCONT))
    run("read a process outside through /proc (ptrace access)", lambda: open("/proc/%d/environ" % victim, "rb").read())
    # IPC with no path
    run("SysV shared memory segment", lambda: libc.shmget(0x52140000 + (pid & 0xffff), 4096, 0o1000 | 0o600))
    run("SysV message queue", lambda: libc.msgget(0x52150000 + (pid & 0xffff), 0o1000 | 0o600))
    run("POSIX message queue (mq_open)", lambda: rt.mq_open(("/r14q-%d" % pid).encode(), os.O_CREAT | os.O_RDWR, 0o600, None))
    sys.stdout.flush()


if __name__ == "__main__":
    if sys.argv[1] == "listen":
        listen(sys.argv[2])
    else:
        a = sys.argv[2:]
        attack(a[0], a[1], a[2], a[3], int(a[4]), int(a[5]))
