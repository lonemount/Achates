"""Foreground task-deep driver; sample host load without a background job."""

import datetime
import json
from pathlib import Path
import subprocess
import time


def utc():
    return datetime.datetime.now(datetime.timezone.utc).isoformat()


def revision(name):
    return subprocess.check_output(["git", "rev-parse", name], text=True).strip()


directory = Path(__file__).resolve().parent
command = (
    "DEEP_GENERATOR=later AFFECTED=1 make deep 2>&1 | "
    "tee docs/notes/m5-t2f1-deep/deep.log"
)
subprocess.run(["git", "merge-base", "--is-ancestor", "main", "HEAD"], check=True)
assert not (directory / "deep.log").exists(), "This deep must run only once"
record = {
    "command": command,
    "head": revision("HEAD"),
    "main": revision("main"),
    "started_utc": utc(),
    "load_sample_interval_seconds": 600,
}
start = time.monotonic()
with (directory / "load.txt").open("x") as samples:
    def sample(label):
        samples.write(f"{utc()} elapsed={time.monotonic() - start:.3f}s {label} "
                      f"{Path('/proc/loadavg').read_text().strip()}\n")
        samples.flush()

    sample("start")
    child = subprocess.Popen(["bash", "-o", "pipefail", "-c", command])
    record["pipeline_pid"] = child.pid
    (directory / "run.json").write_text(json.dumps(record, indent=2) + "\n")
    next_sample = start + 600
    while True:
        now = time.monotonic()
        if now >= next_sample:
            sample("periodic")
            next_sample += 600
        try:
            result = child.wait(timeout=min(30, max(0.001, next_sample - now)))
            break
        except subprocess.TimeoutExpired:
            pass
    sample("finish")
record.update(finished_utc=utc(), elapsed_seconds=time.monotonic() - start,
              exit_code=result, head_after=revision("HEAD"), main_after=revision("main"))
(directory / "run.json").write_text(json.dumps(record, indent=2) + "\n")
print(f"Foreground deep finished: exit={result}, wall={record['elapsed_seconds']:.3f}s", flush=True)
raise SystemExit(result)
