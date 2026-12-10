#!/usr/bin/env python3
"""hold.py <scratch>: an order of orphan_budget_self_test (scripts/gate-budget-test.sh, mode reading) that a busy host can give:
the supervisor JVM does not run while the adopted daemon worker lives. It finds the supervised tier (<scratch>/orphans/tier.sh,
before or after its exec), stops it, stops its parent (the GateSupervisor JVM), checks that the daemon worker has not started,
continues the tier, and continues the JVM when the daemon worker is a zombie or gone (or after 10 s, should a later form of the
case keep its daemon alive until it is seen). Prints what it did; "late" when the daemon had started before the hold."""
import os, signal, sys, time

scratch = sys.argv[1]
tier_sh = (scratch + "/orphans/tier.sh").encode()
worker, daemon_out = (scratch + "/orphans/worker.sh").encode(), (scratch + "/orphans/results/daemon").encode()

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

def is_tier(a):   # the supervisor's bash -c '. env; exec bash tier.sh --supervised ...' or the tier after that exec
    return len(a) > 4 and a[0] == b"/usr/bin/bash" and tier_sh in a[3:9] and (a[3] == b"-c" or a[4] == b"--supervised")

def is_daemon(a):
    return len(a) > 3 and a[1] == worker and a[2] == daemon_out

def find(pred, limit):
    end = time.monotonic() + limit
    while time.monotonic() < end:
        for e in os.scandir("/proc"):
            if e.name.isdigit() and pred(argv(e.name)):
                return int(e.name)
        time.sleep(0.0005)
    return None

def say(text):
    print("hold: " + text, file=sys.stderr, flush=True)

tier = find(is_tier, 120)
if tier is None:
    say("no tier in 120 s"); sys.exit(1)
os.kill(tier, signal.SIGSTOP)
s = stat(tier)
jvm = int(s[1]) if s else 0
if jvm <= 1:
    os.kill(tier, signal.SIGCONT); say("no parent of the tier"); sys.exit(1)
t0 = time.monotonic()
os.kill(jvm, signal.SIGSTOP)
try:
    early = find(is_daemon, 0)
    say(f"supervisor {jvm} stopped at tier {tier}" + (" late: the daemon worker had started" if early else ""))
    os.kill(tier, signal.SIGCONT)
    daemon = early or find(is_daemon, 30)
    if daemon is None:
        say("no daemon worker in 30 s")
    else:
        end, s = time.monotonic() + 10, None
        while time.monotonic() < end:
            s = stat(daemon)
            if s is None or s[0] == b"Z":
                break
            time.sleep(0.0005)
        say(f"daemon worker {daemon} " + ("still running after 10 s" if s is not None and s[0] != b"Z" else "ended"))
finally:
    os.kill(tier, signal.SIGCONT)
    os.kill(jvm, signal.SIGCONT)
    say(f"supervisor continued after {time.monotonic() - t0:.3f} s")
