#!/usr/bin/python3
"""premise.py <worker.sh> <runs> <scratch>: the daemon worker's premise, outside the supervisor.

Runs the generated worker as the case starts the stand-in daemon (arguments: its result file, the release file, the
Gradle daemon marker; environment PATH and LC_ALL only), creates the release file after 0.2 s so that it polls as in the
case, and reads its stat while it is a zombie (waitid WNOWAIT), before reaping it. Each run has RLIMIT_CPU of 1 s (hard
2 s): a burn that cannot end is ended by SIGXCPU and fails, whatever the host's load; a wall limit of 60 s stands behind it.

A run holds the premise when the worker exits 0, its report is `<pid> <times-us> <ticks>` with its own pid, the reported
ticks (utime+stime of its own /proc/<pid>/stat) are at least 2, and its zombie's utime+stime is at least the reported
ticks (the supervisor's final reading has what the worker reported). Prints one line per run and the summary
`premise holds in <k> of <runs>`; exits 0 unless the tool itself fails.

M12-S4, `premise.py --scripted <worker.sh> <runs> <scratch>`: the same judgement on a scripted tick reading, for the plants whose
escape depended on the host (a worker whose CPU before the burn already reaches 2 ticks holds the premise without any burn: alone
on a fast lane the plants one, after and second held in 8 of 8 runs, and were caught only under load). The worker's text is not
changed. Its shell is started with BASH_ENV naming a file that unsets BASHPID (which then is an ordinary variable) and sets it to
a path that leads `/proc/$BASHPID/stat` to a file of this tool, so the two readings the worker makes of its utime+stime are this
tool's: 0 ticks until the release, 1 tick from the release on, and 2 ticks once the worker's real utime+stime (the real /proc) has
reached 40 ticks. A worker that burns until it reads 2 is still burning then, long after its loop of 10,000 (about 3 ticks here):
it reports 2. One that stops at 1, reports before it burns, or does not burn reports 0 or 1 whatever the host's speed or load,
because the reading moves on the worker's own CPU time and not on the clock. The report's first field is the scripted BASHPID;
the zombie's real utime+stime must still be at least the reported ticks. RLIMIT_CPU is 2 s (hard 3) for these runs.
"""
import os, resource, signal, sys, tempfile, time

MARK = "org.gradle.launcher.daemon.bootstrap.GradleDaemon"


def stat_fields(pid):
    with open(f"/proc/{pid}/stat", "rb") as f:
        v = f.read().decode("latin-1")
    return v[v.rindex(")") + 2:].split()


def scripted_stat(fake, ticks):
    """the worker's reading: utime = ticks, stime = cutime = cstime = 0 (fields 11 to 14 after the command), written whole"""
    with open(os.path.join(fake, "stat.new"), "w") as f:
        f.write("1 (worker) R " + " ".join(["0"] * 10) + f" {ticks} 0 0 0" + " 0" * 30 + "\n")
    os.replace(os.path.join(fake, "stat.new"), os.path.join(fake, "stat"))


def one(worker, scratch, run, scripted=False):
    d = tempfile.mkdtemp(dir=scratch, prefix=f"run{run}.")
    out, rel = os.path.join(d, "out"), os.path.join(d, "release")
    env = {"PATH": "/usr/bin:/bin", "LC_ALL": "C"}
    fake = name = None
    if scripted:
        fake = os.path.join(os.path.realpath(d), "fake")
        os.mkdir(fake)
        name = ".." + fake          # /proc/$BASHPID/stat is <fake>/stat
        scripted_stat(fake, 0)
        with open(os.path.join(d, "env.sh"), "w") as f:
            f.write(f"unset BASHPID; BASHPID={name}\n")
        env["BASH_ENV"] = os.path.join(d, "env.sh")
    pid = os.fork()
    if pid == 0:
        try:
            resource.setrlimit(resource.RLIMIT_CPU, (2, 3) if scripted else (1, 2))
            os.execve("/usr/bin/bash", ["/usr/bin/bash", worker, out, rel, MARK], env)
        finally:
            os._exit(127)
    start = time.monotonic()
    released = False
    reading = 0
    while os.waitid(os.P_PID, pid, os.WEXITED | os.WNOHANG | os.WNOWAIT) is None:
        now = time.monotonic()
        if not released and now - start >= 0.2:
            if scripted:
                scripted_stat(fake, 1)
                reading = 1
            open(rel, "w").close()
            released = True
        if scripted and reading == 1:
            live = stat_fields(pid)
            if int(live[11]) + int(live[12]) >= 40:
                scripted_stat(fake, 2)
                reading = 2
        if now - start >= 60:
            os.kill(pid, signal.SIGKILL)
        time.sleep(0.005)
    fields = stat_fields(pid)
    u, s, cu, cs = (int(fields[i]) for i in (11, 12, 13, 14))
    with open(f"/proc/{pid}/schedstat") as f:
        rtime_us = int(f.read().split()[0]) // 1000
    _, status = os.waitpid(pid, 0)
    why = []
    if not os.WIFEXITED(status) or os.WEXITSTATUS(status) != 0:
        why.append(f"ended {'by signal ' + str(os.WTERMSIG(status)) if os.WIFSIGNALED(status) else 'with ' + str(os.WEXITSTATUS(status))}")
    report = open(out).read().split() if os.path.exists(out) else []
    ticks = None
    if scripted and len(report) == 3 and report[0] == name:
        report[0] = str(pid)        # the scripted BASHPID stands where the pid stood
    if len(report) != 3 or not all(x.isdigit() for x in report) or int(report[0]) != pid:
        why.append(f"report {report!r}")
    else:
        ticks = int(report[2])
        if ticks < 2:
            why.append(f"reported {ticks} ticks, below 2")
        if u + s < ticks:
            why.append(f"zombie utime+stime {u + s} below the reported {ticks}")
    print(f"{'ok' if not why else 'FAIL'} run={run} ticks={ticks} times-us={report[1] if len(report) == 3 else '-'} "
          f"rtime-us={rtime_us} zombie utime={u} stime={s} cutime={cu} cstime={cs}"
          + ("" if not why else ": " + "; ".join(why)), flush=True)
    return not why


def main():
    args = sys.argv[1:]
    scripted = args[:1] == ["--scripted"]
    if scripted:
        args = args[1:]
    worker, runs, scratch = args[0], int(args[1]), args[2]
    held = sum(one(worker, scratch, r, scripted) for r in range(1, runs + 1))
    print(f"premise holds in {held} of {runs}")


main()
