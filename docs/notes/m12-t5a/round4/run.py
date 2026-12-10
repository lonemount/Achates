#!/usr/bin/env python3
# Run one foreground check and retain its compact timing/log evidence.
from pathlib import Path
import hashlib
import json
import os
import resource
import shlex
import subprocess
import sys
import time

subprocess.run(["bash", os.path.join(Path(__file__).resolve().parents[4], "scripts/lake.sh"), "--root", Path(__file__).resolve().parents[4], "--check"]).returncode == 0 or sys.exit(1)
ROOT = Path(__file__).resolve().parents[4]
label, *command = sys.argv[1:]
out = ROOT/'build/m12-t5a/round4'
out.mkdir(parents=True, exist_ok=True)
log = out/(label+'.log')
load = Path('/proc/loadavg').read_text().strip()
start = time.monotonic()
cpu = resource.getrusage(resource.RUSAGE_CHILDREN)
with log.open('w') as stream:
    result = subprocess.run(command, cwd=ROOT, stdout=stream, stderr=subprocess.STDOUT)
end = resource.getrusage(resource.RUSAGE_CHILDREN)
data = log.read_bytes()
record = dict(command=shlex.join(command), exit=result.returncode, wall=time.monotonic()-start,
              cpu=end.ru_utime+end.ru_stime-cpu.ru_utime-cpu.ru_stime,
              peak_process_rss_kib=end.ru_maxrss, load=load,
              load_end=Path('/proc/loadavg').read_text().strip(),
              log=str(log.relative_to(ROOT)), bytes=len(data), sha256=hashlib.sha256(data).hexdigest())
(Path(__file__).parent/(label+'-run.json')).write_text(json.dumps(record, indent=2)+'\n')
text = data.decode(errors='replace')
lines = text.splitlines()
for i, line in enumerate(lines):
    if line.startswith('tier ') and ': step' in line:
        table = '\n'.join(lines[i:])
        (Path(__file__).parent/(label+'-table.md')).write_text('```text\n'+table+'\n```\n')
        break
print(json.dumps(record), flush=True)
raise SystemExit(result.returncode)
