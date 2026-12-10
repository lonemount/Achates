"""Fixed paired package diagnostics for the whole-run increases.
Two repetitions, reversed source order; every package and theorem retained.
Only generated copies under build/ are instrumented; no options beyond the
whole run's identical sequential timer. Both versions use the same timer.
"""
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)
import hashlib, json, pathlib, re, resource, shutil, time

root = pathlib.Path.cwd()
out = root/'build/m12-t5d-r2/continuation/paired'
out.mkdir(parents=True, exist_ok=True)
source = out/'round1-source'
assert not source.exists(), 'paired diagnostic must start fresh'
source.mkdir()
archive = out/'round1-lean.tar'
with archive.open('wb') as stream:
    subprocess.run(['git', 'archive', '9e308dad6', 'lean'], stdout=stream, check=True)
subprocess.run(['tar', '-xf', str(archive), '-C', str(source)], check=True)
with (out/'library-round1.log').open('w') as stream:
    subprocess.run([str(root/'scripts/lake.sh'), '-C', str(source/'lean'), 'build', 'AchatesProof'],
        stdout=stream, stderr=subprocess.STDOUT, check=True)

units = [
    'javac/review/M2-T3b/Long',
    'ecj/java/spec/LocalsWide',
    'ecj/java/ownership/OwnJdkCopyOfFresh',
    'ecj/java/ownership/OwnJdkConstPackage',
    'assembler/review/M2-T1e/CallOrder',
    'ecj/java/spec/CallChain',
    'document/java/document/DocStaticTypes',
    'kotlinc/kotlin/tricky/KtDefaultArgs',
]
rows = []
for unit in units:
    for rep in range(2):
        for version in (['round1', 'round2'] if rep == 0 else ['round2', 'round1']):
            original = root/('build/m12-t5d-r1/all-acceptance-packages' if version == 'round1'
                else 'build/m12-t5d-r2/continuation/whole-packages')/unit
            pkg = out/'packages'/str(rep)/version/unit
            pkg.mkdir(parents=True)
            for name in ['Types.lean', 'Consts.lean', 'Funs.lean', 'Ir.lean', 'lean-toolchain']:
                shutil.copyfile(original/name, pkg/name)
            shutil.copyfile(original/'Tv.unmeasured.txt', pkg/'Tv.lean')
            library = source/'lean' if version == 'round1' else root/'lean'
            (pkg/'lakefile.toml').write_text('name = "tvpaired"\nleanOptions = { autoImplicit = false }\n'
                '[[require]]\nname = "Achates"\npath = '+json.dumps(str(library))+'\n'
                '[[lean_lib]]\nname = "Models"\nroots = ["Types", "Consts", "Funs", "Ir", "Tv"]\n')
            subprocess.run([sys.executable, 'docs/notes/m12-t5d-round2/instrument.py', str(pkg)], check=True)
            log = out/f'{unit.replace("/", "_")}-{rep}-{version}.log'
            started = time.monotonic()
            usage = resource.getrusage(resource.RUSAGE_CHILDREN)
            load = pathlib.Path('/proc/loadavg').read_text().strip()
            command = [str(root/'scripts/lake.sh'), '-C', str(pkg), 'build', 'Tv']
            with log.open('w') as stream:
                run = subprocess.run(command, stdout=stream, stderr=subprocess.STDOUT)
            end_usage = resource.getrusage(resource.RUSAGE_CHILDREN)
            output = log.read_text()
            ids = json.loads((pkg/'tv-timer-methods.json').read_text())
            costs = {int(i):float(s) for i,s in re.findall(r'tv-cost: (\d+) ([0-9.eE+-]+)', output)}
            helpers = [float(s) for s in re.findall(r'tv-helper-cost: \d+ ([0-9.eE+-]+)', output)]
            row = dict(package=unit, rep=rep, version=version, exit=run.returncode,
                wall_seconds=time.monotonic()-started,
                cpu_seconds=end_usage.ru_utime+end_usage.ru_stime-usage.ru_utime-usage.ru_stime,
                load=load, command=command,
                methods=[[json.loads(m), costs.get(i)] for i,m in enumerate(ids)],
                helper_seconds=sum(helpers), log=dict(path=str(log.relative_to(root)),
                    bytes=log.stat().st_size, sha256=hashlib.sha256(log.read_bytes()).hexdigest()))
            if not run.returncode and set(costs) == set(range(len(ids))):
                row['complete_seconds'] = sum(costs.values())+sum(helpers)
            rows.append(row)
            (out/'records.json').write_text(json.dumps(rows, ensure_ascii=False, indent=2)+'\n')
            print(json.dumps({k:row[k] for k in ['package','rep','version','exit','wall_seconds']}), flush=True)
            assert not run.returncode and 'complete_seconds' in row, str(log)
