"""Run the fresh whole acceptance in the foreground, recording its exact PID.
The unchanged round-2 timer provides comparable per-method/package evidence.
"""
import datetime, hashlib, json, os, pathlib, re, resource, subprocess, sys, time
root = pathlib.Path.cwd()
out = root/'build/m12-t5d-r4'
tag = sys.argv[1] if len(sys.argv) > 1 else 'whole'
if (len(sys.argv) not in [1, 2, 4] or
        (len(sys.argv) == 4 and sys.argv[2] != '--remaining-from') or
        not re.fullmatch(r'whole(?:-[a-z0-9]+)*', tag)):
    sys.exit('usage: whole.py [whole-RUN [--remaining-from whole-PREFIX]]')
paths = {name:out/(tag+'-'+name) for name in ['cache','packages','reports']}
for path in paths.values():
    if path.exists():
        raise RuntimeError('whole acceptance requires fresh directories: '+str(path))
fixture_glob = '*'
if len(sys.argv) == 4:
    prefix = sys.argv[3]
    if not re.fullmatch(r'whole(?:-[a-z0-9]+)*', prefix) or prefix == tag:
        raise RuntimeError('invalid prefix run')
    snapshot = out/'final-sources-containers.json'
    sources = json.loads(snapshot.read_text())
    for source in sources:
        if hashlib.sha256((root/source['path']).read_bytes()).hexdigest() != source['sha256']:
            raise RuntimeError('source changed since prefix: '+source['path'])
    units = sorted(str(p.relative_to(root/'tests/fixtures/expected/ir'))[:-8]
        for p in (root/'tests/fixtures/expected/ir').rglob('*.ir.json')
        if (root/'build/fixtures'/str(p.relative_to(root/'tests/fixtures/expected/ir'))[:-8]).is_dir())
    finished = {}
    for result in sorted((out/(prefix+'-reports')).glob('*.result')):
        verdict = result.read_text().splitlines()[0].split('\t')
        if verdict[0] not in ['ok', 'fail'] or verdict[1] not in units or verdict[1] in finished:
            raise RuntimeError('invalid prefix verdict: '+str(result))
        finished[verdict[1]] = verdict
    if not finished or set(finished) == set(units):
        raise RuntimeError('prefix must be nonempty and incomplete')
    if any(any(c in unit for c in '*?[]()|!\\') for unit in finished):
        raise RuntimeError('prefix path cannot be represented literally in the exclusion glob')
    # Bash [[ ... == pattern ]] supports extglob here; keep the original built,
    # golden, audit, cache-key and worker paths, selecting only unfinished units.
    fixture_glob = '!('+'|'.join(sorted(finished))+')'
    selection = dict(prefix=prefix, prefix_verdicts=finished,
        remaining=[u for u in units if u not in finished], total_packages=len(units),
        source_manifest_sha256=hashlib.sha256(snapshot.read_bytes()).hexdigest())
    (out/(tag+'-selection.json')).write_text(json.dumps(selection,indent=2)+'\n')
    print(f'whole continuation: {len(finished)} finished, {len(selection["remaining"])} remaining',flush=True)
command = ['taskset','-c','12-15','env',
    'TV_LAKE='+str(root/'docs/notes/m12-t5d-round2/timed-lake.sh'),
    'TV_CACHE='+str(paths['cache']), 'TV_OUT='+str(paths['packages']),
    'TV_REPORTS='+str(paths['reports']),str(root/'scripts/tv-build.sh'),'--fixtures',fixture_glob]
row = dict(command=command,started_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),
    cpu_scope='waited child processes; persistent Gradle daemon excluded',jobs=os.environ.get('JOBS','3 (script default)'))
a = resource.getrusage(resource.RUSAGE_CHILDREN)
t = time.monotonic()
with (out/(tag+'.log')).open('w') as log:
    child = subprocess.Popen(command,stdout=log,stderr=subprocess.STDOUT,start_new_session=True)
    (out/(tag+'-process.json')).write_text(json.dumps(dict(pid=child.pid,pgid=child.pid,command=command),indent=2)+'\n')
    print('whole foreground process '+str(child.pid),flush=True)
    row['exit'] = child.wait()
b = resource.getrusage(resource.RUSAGE_CHILDREN)
row.update(finished_utc=datetime.datetime.now(datetime.timezone.utc).isoformat(),wall_seconds=time.monotonic()-t,
    cpu_seconds=b.ru_utime+b.ru_stime-a.ru_utime-a.ru_stime)
(out/(tag+'.json')).write_text(json.dumps(row,indent=2)+'\n')
print(json.dumps(row),flush=True)
sys.exit(row['exit'])
