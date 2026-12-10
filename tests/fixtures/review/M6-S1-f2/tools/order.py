#!/usr/bin/env python3
"""order.py <case.sh> <root>: run tools/case.sh's orphan case (`orphan traced`) as this process's child, at an order a busy
host can give, and print what was done on stderr ("order: ..."). The case's stdout passes through; the exit status is case.sh's.

The order: hold.py's hold, and in addition each launcher of the tier outlives what it starts.
  - The supervisor JVM is stopped from the tier's start, before the daemon worker starts. It is continued when the daemon worker
    is a zombie or gone. Should a form of the case keep the daemon alive until the supervisor runs, it is continued when the
    case waits for it: no launcher held for 3 s and the daemon worker not seen running without a child (its burn after the
    release) for 3 s; and at the latest 10 s after the daemon worker started (hold.py's bound). On the branch at round 2 the
    daemon burned from about 0.5 s after it started and ended 2 to 4 s after it started, on lane L2.
  - Each direct child of the tier is held at its first fork until the forked process has ended (or for 0.3 s, should it wait for
    something), and then let go. In the branch's case these are the daemon's launcher, the two orphan sentinels' launchers
    (`/usr/bin/bash -c '... &' sentinel <file>`) and the plain workers' launcher. On lane L2, with no forcing, a sentinel's
    launcher reaped its sentinel in 0 to 3 of 300 runs at rest and in 19 to 128 of 300 beside 4 or 8 busy loops (tools/race.py;
    README, F3). A launcher that outlives its sentinel reaps it itself. The sentinel's /proc entry then goes although no
    supervisor pass reaped it.
How. The tier is traced (PTRACE_SEIZE with PTRACE_O_TRACEFORK; Yama ptrace_scope 1 lets an ancestor trace) from its start until
the daemon worker ended or 30 s. Its direct children are traced from their birth, so no launcher is missed, whatever its form.
Every other process that a traced one forks is let go at its first stop. Signals are passed on, and a group stop of a tracee
(the tier's own SIGSTOP at its end, processes_end) lets it go stopped. A hold is a ptrace stop at the fork event: the order in
which the launcher is descheduled after its fork() returns and before it goes on.
"""
import ctypes, os, signal, subprocess, sys, tempfile, time

case_sh, root = sys.argv[1], sys.argv[2]
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
PTRACE_CONT, PTRACE_DETACH, PTRACE_GETEVENTMSG, PTRACE_SEIZE, PTRACE_INTERRUPT = 7, 17, 0x4201, 0x4206, 0x4207
OPTIONS = 2 | 4 | 8                          # PTRACE_O_TRACEFORK | TRACEVFORK | TRACECLONE
FORKS, EVENT_STOP, WALL = (1, 2, 3), 128, 0x40000000

def say(text):
    print("order: " + text, file=sys.stderr, flush=True)
    if os.environ.get("ORDER_TRACE"):
        print("order-trace: %.3f %s" % (time.monotonic() - t0, text), file=sys.stderr, flush=True)

def ptrace(request, pid, data=0):
    if libc.ptrace(request, pid, None, ctypes.c_void_p(data)) == -1:
        raise OSError(ctypes.get_errno(), "ptrace %#x %d" % (request, pid))

def quiet(request, pid, data=0):            # a tracee may have been killed meanwhile
    try:
        ptrace(request, pid, data)
    except OSError:
        pass

def argv(p):
    try:
        with open(f"/proc/{p}/cmdline", "rb") as f:
            return f.read().split(b"\0")
    except OSError:
        return []

def stat(p):
    try:
        with open(f"/proc/{p}/stat", "rb") as f:
            s = f.read()
    except OSError:
        return None
    return s[s.rindex(b")") + 2:].split(b" ")

def gone(p):
    s = stat(p)
    return s is None or s[0] == b"Z"

def children(p):  # of every thread: the JVM forks the tier from a thread that is not its leader
    out = []
    try:
        tasks = os.listdir(f"/proc/{p}/task")
    except OSError:
        return out
    for t in tasks:
        try:
            with open(f"/proc/{p}/task/{t}/children", "rb") as f:
                out += [int(x) for x in f.read().split()]
        except OSError:
            pass
    return out

def tree(p):
    out, todo = [], [p]
    while todo:
        q = todo.pop()
        for c in children(q):
            out.append(c); todo.append(c)
    return out

scratch = tempfile.mkdtemp()
tier_sh = (scratch + "/orphans/tier.sh").encode()
worker, daemon_out = (scratch + "/orphans/worker.sh").encode(), (scratch + "/orphans/results/daemon").encode()

def is_tier(a):   # as hold.py: the supervisor's bash -c '. env; exec bash tier.sh --supervised ...', or the tier after the exec
    return len(a) > 4 and a[0] == b"/usr/bin/bash" and tier_sh in a[3:9] and (a[3] == b"-c" or a[4] == b"--supervised")

def is_daemon(a):
    return len(a) > 3 and a[1] == worker and a[2] == daemon_out

def find_in(pids, pred):
    for p in pids:
        if pred(argv(p)):
            return p
    return None

case = subprocess.Popen(["bash", case_sh, root, "orphan", "traced"], env=dict(os.environ, CASE_SCRATCH=scratch))
case_status = None
tier = jvm = None
traced, holds, forked = set(), {}, set()    # holds: launcher -> (child, since); forked: launchers whose first fork was held
state = {"jvm_held": False, "held": 0, "window": False}
t0 = time.monotonic()

def let_jvm_go(why):
    if state["jvm_held"]:
        os.kill(jvm, signal.SIGCONT); state["jvm_held"] = False
        say(f"supervisor continued after {time.monotonic() - t0:.3f} s ({why})")

def event(pid, status):
    """One wait status of a tracee (not case.sh): continue it, hold it, or let it go."""
    if os.WIFEXITED(status) or os.WIFSIGNALED(status):
        traced.discard(pid); return
    sig, ev = os.WSTOPSIG(status), status >> 16
    if ev in FORKS:
        msg = ctypes.c_ulong()
        quiet(PTRACE_GETEVENTMSG, pid, ctypes.addressof(msg))
        if state["window"] and pid != tier and pid not in forked:
            forked.add(pid); holds[pid] = (msg.value, time.monotonic())   # it stays in its fork-event stop
        else:
            quiet(PTRACE_CONT, pid)
    elif ev == EVENT_STOP and pid not in traced:       # the first stop of a child of a tracee
        s = stat(pid)
        if state["window"] and s is not None and int(s[1]) == tier:
            traced.add(pid); quiet(PTRACE_CONT, pid)
        else:
            quiet(PTRACE_DETACH, pid)
    elif ev == EVENT_STOP and sig != signal.SIGTRAP:   # a group stop: let it go, it stays stopped
        quiet(PTRACE_DETACH, pid); traced.discard(pid)
    elif ev == EVENT_STOP:
        quiet(PTRACE_CONT, pid)
    else:                                               # a signal: pass it on
        quiet(PTRACE_CONT, pid, sig)

def next_event(block):
    global case_status
    try:
        pid, status = os.waitpid(-1, WALL | (0 if block else os.WNOHANG))
    except ChildProcessError:
        return False
    if pid == 0:
        return False
    if pid == case.pid:
        case_status = status
    else:
        event(pid, status)
    return True

def untrace_all():
    """Let every tracee go: a held launcher at once (its stop is known), every other one interrupted, then detached at its
    next stop, a signal passed on."""
    for pid in list(holds):
        quiet(PTRACE_DETACH, pid); traced.discard(pid); del holds[pid]
    for pid in list(traced):
        try:
            ptrace(PTRACE_INTERRUPT, pid)
        except OSError:
            traced.discard(pid); continue
        while pid in traced:
            try:
                _, status = os.waitpid(pid, WALL)
            except ChildProcessError:
                traced.discard(pid); break
            if os.WIFEXITED(status) or os.WIFSIGNALED(status):
                traced.discard(pid); break
            sig, ev = os.WSTOPSIG(status), status >> 16
            quiet(PTRACE_DETACH, pid, 0 if ev else sig); traced.discard(pid)

try:
    end = time.monotonic() + 120
    while tier is None and time.monotonic() < end and case.poll() is None:
        tier = find_in(tree(case.pid), is_tier)
        if tier is None:
            time.sleep(0.0005)
    if tier is None:
        say("no tier"); sys.exit(case.wait() or 1)
    ptrace(PTRACE_SEIZE, tier, OPTIONS)
    traced.add(tier)
    s = stat(tier)
    jvm = int(s[1]) if s else 0
    if jvm <= 1:
        say("no parent of the tier"); untrace_all(); sys.exit(case.wait() or 1)
    t0 = time.monotonic()
    os.kill(jvm, signal.SIGSTOP); state["jvm_held"] = True
    daemon = find_in(tree(jvm), is_daemon)      # an adopted daemon worker is the JVM's child
    found = time.monotonic() if daemon else None
    active = found                              # the last hold released, or the last sample of the daemon burning
    say(f"supervisor {jvm} stopped at tier {tier}" + (" late: the daemon worker had started" if daemon else ""))
    state["window"] = True
    window_end, last_scan = time.monotonic() + 30, 0.0
    while case_status is None:
        now = time.monotonic()
        if now - last_scan > 0.01:
            last_scan = now
            if daemon is None:
                daemon = find_in(tree(jvm), is_daemon)
                if daemon is not None:
                    found = active = now
            elif (stat(daemon) or [b""])[0] == b"R" and not children(daemon):
                active = now
        ended = daemon is not None and gone(daemon)
        if found is not None and now - found > 10:
            let_jvm_go("the daemon worker still ran 10 s after it started")
        elif found is not None and not holds and now - active > 3:
            let_jvm_go("the case waits: no hold and no burn of the daemon worker for 3 s")
        for launcher, (child, since) in list(holds.items()):
            done = gone(child)
            if done or now - since > 0.3:
                name = argv(launcher)[3:4] or [b"?"]
                quiet(PTRACE_DETACH, launcher); traced.discard(launcher); del holds[launcher]
                state["held"] += 1; active = max(active or now, now)
                say(f"launcher {launcher} ({name[0].decode(errors='replace')}) held at its first fork until its child {child} "
                    + ("ended" if done else "had run 0.3 s, then let go"))
        if state["window"] and not holds and (ended or now > window_end):
            state["window"] = False
            untrace_all()
            say(f"tracing ended: {state['held']} launchers held")
        if ended or now > window_end:
            break
        if not next_event(False):
            time.sleep(0.001)
    say(f"daemon worker {daemon} " + ("ended" if daemon is not None and gone(daemon) else "did not end in 30 s"))
    let_jvm_go("the daemon worker ended" if daemon is not None and gone(daemon) else "the end of the hold")
    if state["window"]:
        state["window"] = False
        untrace_all()
        say(f"tracing ended with the case: {state['held']} launchers held")
finally:
    if jvm:
        try:
            os.kill(jvm, signal.SIGCONT)        # whatever happened above, the supervisor runs
        except OSError:
            pass
while case_status is None:                      # only case.sh is left to wait for
    if not next_event(True):
        break
subprocess.run(["rm", "-rf", scratch])
rc = os.waitstatus_to_exitcode(case_status) if case_status is not None else 1
sys.exit(rc if rc >= 0 else 128 - rc)
