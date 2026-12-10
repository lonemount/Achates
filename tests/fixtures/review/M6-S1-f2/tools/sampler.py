#!/usr/bin/env python3
"""sampler.py <case.sh> <root> [<case> <bound>]: run a case of tools/case.sh (default `burn`, bound 2 s; round 3 adds `cap`,
bound 10 s) as `<case> traced`, as this process's traced child, at an order a busy host can give, and print what was done on
stderr ("sampler: ..."). The case's stdout passes through; the exit status is case.sh's.

The order (F5): the probe sampler's reading does not finish until the set it should overlap has ended.
  - The burn block of the gate's self-test (`st_burn`, scripts/gate.sh) replaces the probe with a fake whose reading is
    `sleep 0.05` and prints a number. In its four tiers that run with no BG_PROBE_AFTER, only the sampler (probe_sampler, which
    probe_ensure starts right after the set) calls it. A set is judged by the readings in the sampler's log that overlap its
    run; the set itself is the calibrated burn and then `sleep 0.4`.
  - Each such `sleep 0.05` is held at its exec until the sampler that started it (its grandparent: the sampler's
    `$(probe_cpu_ms)` subshell is its parent) has ended, or for at most 2 s, and then let go. So the reading's line reaches
    the log only after the set has ended and been judged, as when the sampler is not scheduled for the 0.4 s that the set
    sleeps. On the branch at round 2, the sampler is ended by the tier's cleanup about 0.8 s after it started.
The order (F6, round 3): the same hold on the cap case (st_cap_over, scripts/gate.sh). Its set is a loop of 3,000,000 shell
iterations (3.9 s on lane S2), and its check needs the factor 1.00 that only a reading in the log when bg_end reads it gives.
The bound is 10 s, so that the reading is let go after the loop has ended (at rest) and before a set that waits for it, as
st_burn's does, would give up (its 20 s). A set process (a bash whose -c text has the loop of st_burn or st_cap_over) that
ends while a reading is held is printed: "set <pid> ended while reading <pid> was held". No line judges it; it shows the order.
How. A stub that waits for one line is started, seized (PTRACE_SEIZE with PTRACE_O_TRACEFORK, VFORK, CLONE and EXEC; Yama
ptrace_scope 1 lets an ancestor trace), told to go, and execs case.sh: every process of the case is traced from its birth, so
no reading is missed, whatever the load. Every stop but a hold is continued at once, signals are passed on, and a group stop
lets its process go stopped. A hold is a ptrace stop at the exec event; a signal sent meanwhile is delivered when it is let go.
"""
import ctypes, os, signal, subprocess, sys, time

case_sh, root = sys.argv[1], sys.argv[2]
CASE = sys.argv[3] if len(sys.argv) > 3 else "burn"
BOUND = float(sys.argv[4]) if len(sys.argv) > 4 else 2.0
libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
PTRACE_CONT, PTRACE_DETACH, PTRACE_SEIZE, PTRACE_INTERRUPT = 7, 17, 0x4206, 0x4207
OPTIONS = 2 | 4 | 8 | 0x10                   # PTRACE_O_TRACEFORK | TRACEVFORK | TRACECLONE | TRACEEXEC
FORKS, EVENT_EXEC, EVENT_STOP, WALL = (1, 2, 3), 4, 128, 0x40000000
GROUP_STOPS = (signal.SIGSTOP, signal.SIGTSTP, signal.SIGTTIN, signal.SIGTTOU)
t0 = time.monotonic()

def say(text):
    print("sampler: " + text, file=sys.stderr, flush=True)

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
            return f.read().split(b"\0")[:-1]
    except OSError:
        return []

def stat(p):
    try:
        with open(f"/proc/{p}/stat", "rb") as f:
            s = f.read()
    except OSError:
        return None
    return s[s.rindex(b")") + 2:].split(b" ")

def parent(p):
    s = stat(p)
    return int(s[1]) if s else 0

def gone(p):
    s = stat(p)
    return s is None or s[0] == b"Z"

def is_reading(a):                          # the fake probe of the burn block: `sleep 0.05`
    return len(a) == 2 and os.path.basename(a[0]) == b"sleep" and a[1] == b"0.05"

def is_set(a):                              # st_burn's or st_cap_over's set: bash -c '<the loop>...'
    return len(a) >= 3 and os.path.basename(a[0]) == b"bash" and a[1] == b"-c" \
        and (b"i < 400000;" in a[2] or b"i < 3000000;" in a[2])

stub = subprocess.Popen(["bash", "-c", 'read -r _ && exec bash "$0" "$1" "$2" traced', case_sh, root, CASE], stdin=subprocess.PIPE)
ptrace(PTRACE_SEIZE, stub.pid, OPTIONS)
traced, holds = {stub.pid}, {}              # holds: reading -> (sampler, since)
sets = set()                                # the pids of set processes (is_set at their exec)
held = 0
case_status = None
stub.stdin.write(b"go\n"); stub.stdin.close()

def event(pid, status):
    """One wait status of a tracee: continue it, hold it, or let it go."""
    global held
    if os.WIFEXITED(status) or os.WIFSIGNALED(status):
        traced.discard(pid)
        if pid in sets:
            sets.discard(pid)
            for reading in holds:
                say(f"set {pid} ended while reading {reading} was held, at {time.monotonic() - t0:.3f} s")
        return
    sig, ev = os.WSTOPSIG(status), status >> 16
    if ev in FORKS:
        quiet(PTRACE_CONT, pid)
    elif ev == EVENT_EXEC:
        if is_reading(argv(pid)):
            sampler = parent(parent(pid))
            holds[pid] = (sampler, time.monotonic()); held += 1
            say(f"reading {pid} (sleep 0.05) of sampler {sampler} held at its exec, at {time.monotonic() - t0:.3f} s")
        else:
            if is_set(argv(pid)):
                sets.add(pid)
            quiet(PTRACE_CONT, pid)
    elif ev == EVENT_STOP and pid not in traced:        # the first stop of a new tracee
        traced.add(pid); quiet(PTRACE_CONT, pid)
    elif ev == EVENT_STOP and sig in GROUP_STOPS:        # a group stop: let it go, it stays stopped
        quiet(PTRACE_DETACH, pid); traced.discard(pid)
    elif ev == EVENT_STOP:
        quiet(PTRACE_CONT, pid)
    else:                                               # a signal: pass it on
        quiet(PTRACE_CONT, pid, sig)

def release(now):
    for pid, (sampler, since) in list(holds.items()):
        ended = gone(sampler)
        if ended or now - since > BOUND:
            quiet(PTRACE_DETACH, pid); traced.discard(pid); del holds[pid]
            say(f"reading {pid} let go after {now - since:.3f} s ("
                + ("its sampler had ended" if ended else f"the bound of {BOUND:g} s") + ")")

def untrace_all():
    """Let every tracee go: a held reading at once, every other one interrupted, then detached at its next stop."""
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
    while case_status is None:
        release(time.monotonic())
        try:                                    # block while nothing is held: no timer is due then
            pid, status = os.waitpid(-1, WALL | (os.WNOHANG if holds else 0))
        except ChildProcessError:
            break
        if pid == 0:
            time.sleep(0.001)
            continue
        if pid == stub.pid and (os.WIFEXITED(status) or os.WIFSIGNALED(status)):
            case_status = status; traced.discard(pid)
        else:
            event(pid, status)
finally:
    untrace_all()
say(f"tracing ended: {held} readings held")
rc = os.waitstatus_to_exitcode(case_status) if case_status is not None else 1
sys.exit(rc if rc >= 0 else 128 - rc)
