"""Foreground M6-T1b affected deep, with ten-minute host-load samples."""

import datetime
import json
import pathlib
import subprocess
import time


OUT = pathlib.Path("docs/notes/m6-t1b-deep")
COMMAND = (
    "DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 "
    "| tee docs/notes/m6-t1b-deep/deep.log"
)


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def git(*args):
    return subprocess.check_output(["git", *args], text=True).strip()


def sample(label):
    with (OUT / "load.txt").open("a") as log:
        log.write(f"{utc()}\t{label}\t{pathlib.Path('/proc/loadavg').read_text().strip()}\n")


assert subprocess.check_output(["nproc"], text=True).strip() == "4"
assert pathlib.Path("/sys/fs/cgroup/cpuset.cpus.effective").read_text().strip() == "0,2,4,6"
assert pathlib.Path("/sys/fs/cgroup/memory.max").read_text().strip() == "12884901888"
subprocess.run(["git", "merge-base", "--is-ancestor", "main", "HEAD"], check=True)
assert not git("status", "--porcelain"), "the deep starts on the committed, clean tree"
assert not (OUT / "deep.log").exists(), "the deep runs only once"
assert not (OUT / "load.txt").exists(), "keep the original load samples"

start = utc()
started = time.monotonic()
head = git("rev-parse", "HEAD")
main = git("rev-parse", "main")
sample("start")
print(f"M6-T1b deep: HEAD={head} main={main} start={start}", flush=True)
print(COMMAND, flush=True)
process = subprocess.Popen(["bash", "-o", "pipefail", "-c", COMMAND])
while True:
    try:
        result = process.wait(timeout=600)
        break
    except subprocess.TimeoutExpired:
        sample("600s")
sample("end")
record = {
    "command": COMMAND,
    "head": head,
    "main": main,
    "start_utc": start,
    "end_utc": utc(),
    "wall_s": round(time.monotonic() - started, 3),
    "exit": result,
    "nproc": 4,
    "cpuset": "0,2,4,6",
    "memory_max": 12884901888,
}
(OUT / "deep-result.json").write_text(json.dumps(record, indent=2) + "\n")
print(json.dumps(record), flush=True)
raise SystemExit(result)
