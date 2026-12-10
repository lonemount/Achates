"""Fresh, sequential final-source F2/F3 probes; all builds use default heartbeats."""
import json, pathlib, re, shutil, subprocess, sys
base = pathlib.Path('build/m12-t5d-r2')
runner = 'docs/notes/m12-t5d-round2/run.py'
tag = sys.argv[1] if len(sys.argv)>1 else 'final'
def run(name, *cmd):
    subprocess.run([sys.executable, runner, name, *map(str,cmd)],check=True)
def copy(src, dst):
    assert not dst.exists(), dst
    shutil.copytree(src,dst,ignore=shutil.ignore_patterns('.lake','Profile*.lean','Metadata.lean','Inspect.lean','Chars.lean'))
for leg in ('before','after'):
    package=base/(tag+'-four-'+leg)
    copy(base/('four-'+leg), package)
    run(tag+'-four-'+leg, 'scripts/lake.sh','-C',package,'build','Tv')
    log=(base/(tag+'-four-'+leg+'.log')).read_text()
    assert log.count('depends on axioms: [propext, Classical.choice, Quot.sound]') == 4
before=json.loads((base/(tag+'-four-before.json')).read_text())
after=json.loads((base/(tag+'-four-after.json')).read_text())
assert before['wall_seconds'] <= 1.25*after['wall_seconds'], (before,after)
print('F3 build wall ratio:', before['wall_seconds']/after['wall_seconds'],flush=True)
for name, src in [('marker-default-'+tag,base/'markers/pkg'),('marker23-default-'+tag,base/'marker23/pkg')]:
    package=base/name
    copy(src,package)
    run(name,'scripts/lake.sh','-C',package,'build','Tv')
    expected=6 if name.startswith('marker-default') else 23
    log=(base/(name+'.log')).read_text()
    assert log.count('depends on axioms: [propext, Classical.choice, Quot.sound]') == expected
package=base/('marker-timed-'+tag)
copy(base/'markers/pkg',package)
subprocess.run([sys.executable,'docs/notes/m12-t5d-round2/instrument.py',str(package)],check=True)
run('marker-timed-'+tag,'scripts/lake.sh','-C',package,'build','Tv')
methods=json.loads((package/'tv-timer-methods.json').read_text())
times={int(i):float(t) for i,t in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)',(base/('marker-timed-'+tag+'.log')).read_text())}
assert len(times)==6
for i,method in enumerate(methods):
    if 'Same(' in method: assert times[i]<6,(method,times[i])
print('F2: 6/6 and 23/23 standard-axiom closures; repeated-helper callers below 6 seconds',flush=True)
