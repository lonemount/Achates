# A helper of tools/reap.sh (not a fixture): processes that the gate's supervisor adopts while the tier runs (M5-cpubudget-f3,
# Z1 and Z2). Every process below but the burst's launcher is an orphan at once (a double fork), so its parent is the nearest
# subreaper: the supervisor under test. Each names itself `m5cbr-<kind>` (its comm), so tools/reap-tier.sh can count them.
#   python3 -I -S reap.py burst <n>                       n orphans; each sleeps 0 to 300 ms (by its index), then exits
#   python3 -I -S reap.py churn <seconds> <rate>         orphans at <rate> a second for <seconds>; each sleeps 0 to 100 ms, exits
#   python3 -I -S reap.py late <k>                        an orphan that leaves k zombies of its own, runs 1 s, then exits: the k
#                                                         are adopted as zombies, a second after they ended
#   python3 -I -S reap.py twice                           an orphan that is a child subreaper (prctl 36): its child forks two
#                                                         grandchildren and exits unreaped; one grandchild ends at 0.3 s, unreaped,
#                                                         the other at 1.5 s; the subreaper exits at 0.8 s, so both re-parent a
#                                                         second time, to the supervisor (one as a zombie, one running)
#   python3 -I -S reap.py hold <k> <release>              an orphan that keeps k zombies of its own until <release> exists
#   python3 -I -S reap.py daemon <out> <release> <class>  an orphan run as a Gradle daemon (its arguments name the class): it runs
#                                                         0.6 s or more before <release>, then burns 0.3 CPU s, writes its own
#                                                         CPU in ticks (utime + stime of /proc/self/stat) to <out>, and exits
#   python3 -I -S reap.py leader <out> <release> <class>  the same daemon, but its main thread leaves (pthread_exit) after 0.6 s
#                                                         and a second thread waits for <release>, burns and writes <out>: the
#                                                         process then reads Z with two tasks until the second thread ends
# <out> also gets `<pid> <start time>` in <out>.pid as soon as the process runs.
import ctypes, os, sys, threading, time

libc = ctypes.CDLL(None, use_errno=True)


def name(n):
    with open("/proc/self/comm", "w") as f:
        f.write(n)


def orphan(body):
    pid = os.fork()
    if pid == 0:
        try:
            if os.fork() == 0:
                try:
                    body()
                finally:
                    os._exit(0)
        finally:
            os._exit(0)
    os.waitpid(pid, 0)


def wait_for(path):
    while not os.path.exists(path):
        time.sleep(0.01)


def ticks():
    with open("/proc/self/stat", "rb") as f:
        s = f.read()
    fields = s[s.rindex(b")") + 2:].split()
    return int(fields[11]) + int(fields[12])


def started(out):
    with open("/proc/self/stat", "rb") as f:
        s = f.read()
    with open(out + ".pid.tmp", "w") as f:
        f.write("%d %s\n" % (os.getpid(), s[s.rindex(b")") + 2:].split()[19].decode()))
    os.rename(out + ".pid.tmp", out + ".pid")


def burn_and_report(out, release):
    wait_for(release)
    t = time.thread_time()
    while time.thread_time() - t < 0.3:
        pass
    own = ticks()
    with open(out + ".tmp", "w") as f:
        f.write("%d\n" % own)
    os.rename(out + ".tmp", out)


kind = sys.argv[1]
if kind == "burst":
    def one(i):
        def body():
            name("m5cbr-burst")
            time.sleep((i * 37 % 301) / 1000)
        return body
    for i in range(int(sys.argv[2])):
        orphan(one(i))
elif kind == "churn":
    def one(i):
        def body():
            name("m5cbr-churn")
            time.sleep((i * 37 % 101) / 1000)
        return body
    begin, rate, i = time.monotonic(), float(sys.argv[3]), 0
    while time.monotonic() - begin < float(sys.argv[2]):
        orphan(one(i))
        i += 1
        delay = begin + i / rate - time.monotonic()
        if delay > 0:
            time.sleep(delay)
elif kind == "late":
    def late():
        name("m5cbr-late")
        for _ in range(int(sys.argv[2])):
            if os.fork() == 0:
                os._exit(0)
        time.sleep(1.0)
    orphan(late)
elif kind == "twice":
    def sub():
        name("m5cbr-sub")
        if libc.prctl(36, 1, 0, 0, 0) != 0:
            raise OSError(ctypes.get_errno(), "PR_SET_CHILD_SUBREAPER")
        if os.fork() == 0:
            for life in (0.3, 1.5):
                if os.fork() == 0:
                    name("m5cbr-twice")
                    time.sleep(life)
                    os._exit(0)
            os._exit(0)
        time.sleep(0.8)
    orphan(sub)
elif kind == "hold":
    def hold():
        name("m5cbr-hold")
        with open(sys.argv[3] + ".pid", "w") as f:
            f.write("%d\n" % os.getpid())
        for _ in range(int(sys.argv[2])):
            if os.fork() == 0:
                name("m5cbr-held")
                os._exit(0)
        wait_for(sys.argv[3])
    orphan(hold)
elif kind == "daemon":
    def daemon():
        name("m5cbr-daemon")
        started(sys.argv[2])
        time.sleep(0.6)
        burn_and_report(sys.argv[2], sys.argv[3])
    orphan(daemon)
elif kind == "leader":
    def leader():
        name("m5cbr-leader")
        started(sys.argv[2])
        threading.Thread(target=burn_and_report, args=(sys.argv[2], sys.argv[3])).start()
        time.sleep(0.6)
        # ctypes releases the GIL around the call; the second thread goes on, and the process ends with it
        libc.pthread_exit(None)
    orphan(leader)
else:
    sys.exit("reap.py: unknown kind " + kind)
