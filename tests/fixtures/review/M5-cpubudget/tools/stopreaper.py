# A helper of tools/reap.sh (not a fixture), check 13 (M5-cpubudget-f3, Z1's "never the tier's bash"; Z4 (d)).
#   python3 -I -S stopreaper.py <out dir> <command>...
# Runs <command> (the supervisor, as reap.sh starts it) as its child. When the tier's bash has written <out>/ready, it stops, with
# ptrace, the one JDK thread that waits for that bash (named "process reaper"), and writes <out>/go. The bash then exits 37 and stays a
# zombie, which the supervisor's main thread still samples (its Process says the bash is alive until that thread has waited for it).
# For one second (five samples) the bash must stay that zombie: no call of the supervisor's but the JDK's may take its exit status.
# Then the thread is let go, and this program exits with the supervisor's exit code, which must be the tier's 37. Without the stop,
# the JDK's thread, already in waitpid on the bash, takes its status at once, and a supervisor that reaps the bash shows nothing.
# Writes <out>/reaper: what it saw. The yama ptrace scope 1 lets a process trace its descendants: the supervisor is its child.
import ctypes, os, sys, time

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
libc.ptrace.restype = ctypes.c_long
PTRACE_DETACH, PTRACE_SEIZE, PTRACE_INTERRUPT, WALL = 17, 0x4206, 0x4207, 0x40000000
out, command = sys.argv[1], sys.argv[2:]


def report(line):
    with open(out + "/reaper", "a") as f:
        f.write(line + "\n")


def stat(pid):
    try:
        with open("/proc/%d/stat" % pid, "rb") as f:
            s = f.read()
    except OSError:
        return None
    return s[s.rindex(b")") + 2:].split()


def until(seconds, test):
    end = time.monotonic() + seconds
    while time.monotonic() < end:
        value = test()
        if value:
            return value
        time.sleep(0.01)
    return None


child = os.fork()
if child == 0:
    os.execv(command[0], command)
with open(out + "/jvm.pid", "w") as f:
    f.write("%d\n" % child)


def reaper():
    try:
        for tid in os.listdir("/proc/%d/task" % child):
            with open("/proc/%d/task/%s/comm" % (child, tid)) as f:
                if f.read().strip() == "process reaper":
                    return int(tid)
    except OSError:
        pass
    return None


tid = None
try:
    if not until(60, lambda: os.path.exists(out + "/ready")):
        report("no ready file in 60 s")
    else:
        tid = until(10, reaper)
        if tid is None:
            report("no thread named 'process reaper' in the supervisor")
        elif libc.ptrace(PTRACE_SEIZE, tid, None, None) != 0 or libc.ptrace(PTRACE_INTERRUPT, tid, None, None) != 0:
            report("ptrace: " + os.strerror(ctypes.get_errno()))
            tid = None
        else:
            os.waitpid(tid, WALL)
            report("process reaper stopped")
            with open(out + "/bash.pid") as f:
                bash = int(f.read().split()[0])
            start = stat(bash)[19]
            open(out + "/go", "w").close()
            if not until(30, lambda: (stat(bash) or [b"?"])[0] == b"Z"):
                report("the tier's bash did not end in 30 s")
            else:
                held = until(1.0, lambda: (lambda s: s is None or s[19] != start or s[0] != b"Z")(stat(bash)))
                report("the tier's bash taken from the zombie within 1 s" if held else "the tier's bash stayed a zombie 1 s")
finally:
    if tid is not None:
        libc.ptrace(PTRACE_DETACH, tid, None, None)
_, status = os.waitpid(child, 0)
rc = os.waitstatus_to_exitcode(status)
report("supervisor exit %d" % rc)
sys.exit(rc if rc >= 0 else 128 - rc)
