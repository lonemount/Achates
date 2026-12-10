"""Run one command in the foreground; keep raw output under build/.
Usage: run.py <name> <command> [args...]. All commands run on S1.
"""
import datetime, json, pathlib, resource, subprocess, sys, time
name, *command = sys.argv[1:]
out = pathlib.Path('build/m12-t5d-r2')
out.mkdir(parents=True, exist_ok=True)
start = datetime.datetime.now(datetime.timezone.utc).isoformat()
a = resource.getrusage(resource.RUSAGE_CHILDREN)
t = time.monotonic()
with (out / (name + '.log')).open('w') as log:
    result = subprocess.run(['taskset', '-c', '12-15', *command], stdout=log, stderr=subprocess.STDOUT)
b = resource.getrusage(resource.RUSAGE_CHILDREN)
row = dict(cpu_scope="waited child processes; persistent Gradle daemon excluded", name=name, command=['taskset','-c','12-15',*command], started_utc=start,
    exit=result.returncode, wall_seconds=time.monotonic()-t,
    cpu_seconds=b.ru_utime+b.ru_stime-a.ru_utime-a.ru_stime)
(out / (name + '.json')).write_text(json.dumps(row, indent=2)+'\n')
print(json.dumps(row), flush=True)
sys.exit(result.returncode)
