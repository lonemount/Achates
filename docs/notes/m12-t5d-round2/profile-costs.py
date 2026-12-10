"""Profile the repeatable small static-package increase, with all theorems retained."""
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)
import pathlib, shutil
root = pathlib.Path.cwd()
out = root/'build/m12-t5d-r2/continuation/paired'
unit = 'ecj/java/ownership/OwnJdkCopyOfFresh'
for version in ['round1', 'round2']:
    source = out/'packages/0'/version/unit
    pkg = out/'profiles-plain'/version
    pkg.mkdir(parents=True)
    for name in ['Types.lean','Consts.lean','Funs.lean','Ir.lean','TvTimer.lean','lean-toolchain','lakefile.toml']:
        shutil.copyfile(source/name, pkg/name)
    text = (source/'Tv.lean').read_text()
    text = text.replace('-- Translation validation,',
        'set_option profiler true\nset_option profiler.threshold 20\n\n-- Translation validation,', 1)
    (pkg/'Tv.lean').write_text(text)
    with (out/f'profile-plain-{version}.log').open('w') as stream:
        subprocess.run([str(root/'scripts/lake.sh'), '-C', str(pkg), 'build', 'Tv'],
            stdout=stream, stderr=subprocess.STDOUT, check=True)
    print(version+': full package profile passed', flush=True)
