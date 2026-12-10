#!/usr/bin/python3
"""slack.py <worker.sh> <daemon|plain> <release_delay_s> <runs> <scratch>: observation O1 of the review (README), not run
by run.sh. Runs the generated worker as the case starts the stand-in daemon, creates the release file after the given
delay, samples /proc/<pid>/stat every 0.2 s as GateSupervisor.daemonSample does (the row's sum of fields 14-17, utime +
stime + cutime + cstime), reads the zombie's stat before reaping it (WNOWAIT), and prints per run: the reported ticks
(utime+stime), the zombie's four fields, the first sample and the last live sample (sum, and whether it came after the
release). A row that lost the final reading holds at most that last live sample; when its children's ticks alone reach the
reported ticks (a long wait before the release: each `sleep .02` child adds CPU to cutime+cstime), the case's
`final >= daemon` would pass it."""
import os, sys, time
worker, kind, delay, runs, scratch = sys.argv[1], sys.argv[2], float(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
MARK = "org.gradle.launcher.daemon.bootstrap.GradleDaemon"
def fields(pid):
    with open(f"/proc/{pid}/stat") as f: v = f.read()
    return v[v.rindex(")") + 2:].split()
def ticks(fs, idx): return sum(int(fs[i]) for i in idx)
for r in range(runs):
    import tempfile; d = tempfile.mkdtemp(dir=scratch)
    out, rel = os.path.join(d, "out"), os.path.join(d, "release")
    argv = ["/usr/bin/bash", worker, out, rel] + ([MARK] if kind == "daemon" else [])
    pid = os.posix_spawn("/usr/bin/bash", argv, {"PATH": "/usr/bin:/bin", "LC_ALL": "C"})
    t0 = time.monotonic(); released = False; nxt = t0; first = None; last_live = None
    while True:
        now = time.monotonic()
        if not released and now - t0 >= delay: open(rel, "w").close(); released = True; trel = now
        st = os.waitid(os.P_PID, pid, os.WEXITED | os.WNOHANG | os.WNOWAIT)
        if st is not None: break
        if now >= nxt:
            fs = fields(pid)
            if fs[0] != "Z":
                v = ticks(fs, (11, 12, 13, 14)); last_live = (v, released)
                if first is None: first = v
            nxt = now + 0.2
        time.sleep(0.002)
    fs = fields(pid); zu, zs, zcu, zcs = (int(fs[i]) for i in (11, 12, 13, 14))
    os.waitpid(pid, 0)
    rpid, own_us, rt = open(out).read().split()
    print(f"run={r} report-ticks={rt} times-us={own_us} zombie u={zu} s={zs} cu={zcu} cs={zcs} "
          f"first={first} last-live={last_live} after-release-s={time.monotonic()-trel:.3f}", flush=True)
