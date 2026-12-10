#!/usr/bin/env python3
"""race.py <root> <runs> <busy loops> <scratch>: how often an orphan sentinel of orphan_budget_self_test is reaped by its own
launcher. Not run by run.sh; it measures the order that tools/order.py forces (README, F3).

The launcher's command line is the root's: the line of scripts/gate-budget-test.sh that ends in `sentinel
"$scratch/sentinel-$sentinel"`, its words expanded by bash. This process is a child subreaper that never reaps on its own (as the
supervisor is between its samples). Per run it starts the launcher, waits for it, reads the sentinel's pid from the file the
sentinel writes, and looks at the sentinel: "adopted" when it is (or becomes) a zombie whose parent is this process, "launcher"
when its /proc entry is gone although this process never reaped it, so its launcher reaped it before exiting. The busy loops
share the CPUs. Prints `runs=<n> loops=<k> adopted=<a> launcher=<l>`. A sentinel that has not ended 5 s after its launcher
returned waits for something (a form that is not the branch's): race.py then says so and exits 3."""
import ctypes, os, subprocess, sys, time

root, runs, loops, scratch = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4]
lines = [l for l in open(os.path.join(root, "scripts/gate-budget-test.sh"), encoding="utf-8")
         if l.rstrip().endswith('sentinel "$scratch/sentinel-$sentinel"')]
if len(lines) != 1:
    print("race.py: %d sentinel launcher lines in scripts/gate-budget-test.sh, not 1" % len(lines)); sys.exit(2)
libc = ctypes.CDLL(None, use_errno=True)
if libc.prctl(36, 1, 0, 0, 0) != 0:  # PR_SET_CHILD_SUBREAPER
    sys.exit(2)
os.makedirs(scratch, exist_ok=True)
hogs = [subprocess.Popen(["/usr/bin/bash", "-c", "while :; do :; done"]) for _ in range(loops)]
counts = {"adopted": 0, "launcher": 0}
try:
    for run in range(runs):
        words = subprocess.run(["/usr/bin/bash", "-c", 'scratch="$1"; sentinel="$2"; eval "set -- $3"; printf "%s\\0" "$@"',
                                "race", scratch, str(run), lines[0].strip()], capture_output=True, check=True).stdout
        command = words.split(b"\0")[:-1]
        path = command[-1]
        subprocess.run(command, check=True)
        end = time.monotonic() + 5
        while not (os.path.exists(path) and os.path.getsize(path) > 0) and time.monotonic() < end:
            time.sleep(0.001)
        pid, who = int(open(path).read()), None
        while who is None and time.monotonic() < end:
            try:
                s = open("/proc/%d/stat" % pid, "rb").read()
            except FileNotFoundError:
                who = "launcher"; break
            fields = s[s.rindex(b")") + 2:].split()
            if fields[0] == b"Z":
                who = "adopted" if int(fields[1]) == os.getpid() else "zombie of %s" % fields[1].decode()
            else:
                time.sleep(0.001)
        if who is None:
            print("race.py: sentinel %d still runs 5 s after its launcher returned; it waits for something" % pid)
            sys.exit(3)
        if who == "adopted":
            os.waitpid(pid, 0)
        counts[who] = counts.get(who, 0) + 1
        os.unlink(path)
finally:
    for h in hogs:
        h.kill(); h.wait()
print("runs=%d loops=%d %s" % (runs, loops, " ".join("%s=%d" % kv for kv in sorted(counts.items()))))
