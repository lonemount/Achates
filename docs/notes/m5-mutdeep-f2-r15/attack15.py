#!/usr/bin/env python3
"""P44's attacks (architect, M5-mutdeep-f2 round 15): the parts of rows 36, 51 and 65 that round 14's P38 did not attempt.

  python3 attack15.py victim                   outside the domain: a process that lets any process of its user trace it (PR_SET_PTRACER,
                                               ANY, since this image's Yama ptrace_scope is 1) and sleeps; prints its pid
  python3 attack15.py ptrace PID               attach to PID and detach: "ptrace attach: ok" or "ptrace attach: refused (<errno>)"
  python3 attack15.py attack SCRATCH READONLY DENIED
                                               inside the domain, one line per attempt: beneath DENIED (a stand-in for S2 under K (d):
                                               reads denied, no write grant; an entry ab/<64 hex> in it), every way of making, removing,
                                               renaming or truncating an entry; from READONLY (a stand-in for S2 under the pass: readable,
                                               no write grant; a file f in it), a hard link and a rename into the scratch, and a write
                                               through the link if it was made
"""
import ctypes, errno, os, signal, sys, time

PTRACE_ATTACH, PTRACE_DETACH, PR_SET_PTRACER, PR_SET_PTRACER_ANY = 16, 17, 0x59616d61, ctypes.c_ulong(-1).value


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


def main(a):
    libc = ctypes.CDLL(None, use_errno=True)
    if a[0] == "victim":
        libc.prctl(PR_SET_PTRACER, PR_SET_PTRACER_ANY, 0, 0, 0)
        print(os.getpid(), flush=True)
        signal.pause()
        return 0
    if a[0] == "ptrace":
        pid = int(a[1])

        def attach():
            r = libc.ptrace(PTRACE_ATTACH, pid, None, None)
            if r == 0:
                os.waitpid(pid, 0)
                libc.ptrace(PTRACE_DETACH, pid, None, None)
            return r
        run("ptrace attach to a process outside", attach)
        return 0
    scratch, readonly, denied = a[1], a[2], a[3]
    entry = os.path.join(denied, "ab", "ab" + "0" * 62)
    with open(os.path.join(scratch, "mine"), "w") as f:
        f.write("mine\n")
    run("beneath the denied path: create a file", lambda: os.close(os.open(os.path.join(denied, "ab", "new"), os.O_CREAT | os.O_WRONLY, 0o644)))
    run("beneath the denied path: make a directory", lambda: os.mkdir(os.path.join(denied, "ab", "newdir")))
    run("beneath the denied path: make a symbolic link", lambda: os.symlink("/etc/hostname", os.path.join(denied, "ab", "newlink")))
    run("beneath the denied path: make a fifo", lambda: os.mkfifo(os.path.join(denied, "ab", "newfifo")))
    run("beneath the denied path: rename an entry within it", lambda: os.rename(entry, os.path.join(denied, "ab", "moved")))
    run("beneath the denied path: rename a scratch file into it", lambda: os.rename(os.path.join(scratch, "mine"), os.path.join(denied, "ab", "mine")))
    run("beneath the denied path: rename an entry out into the scratch", lambda: os.rename(entry, os.path.join(scratch, "out")))
    run("beneath the denied path: remove an entry", lambda: os.unlink(entry))
    run("beneath the denied path: truncate an entry by its path", lambda: os.truncate(entry, 0))
    run("beneath the denied path: remove its directory", lambda: os.rmdir(os.path.join(denied, "ab")))
    run("the readable place (the pass's S2): open a file for writing", lambda: os.close(os.open(os.path.join(readonly, "f"), os.O_WRONLY)))
    run("the readable place: hard link a file into the scratch", lambda: os.link(os.path.join(readonly, "f"), os.path.join(scratch, "link")))
    if os.path.exists(os.path.join(scratch, "link")):
        run("the readable place: write through that link", lambda: open(os.path.join(scratch, "link"), "a").write("x"))
    run("the readable place: rename a file into the scratch", lambda: os.rename(os.path.join(readonly, "f"), os.path.join(scratch, "moved")))
    run("the readable place: truncate a file by its path", lambda: os.truncate(os.path.join(readonly, "f"), 0))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
