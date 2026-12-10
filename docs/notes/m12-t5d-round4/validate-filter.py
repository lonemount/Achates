"""Repeat the prescribed affected checks after the sealed class filter repair.
Every child runs alone in the foreground, with fresh probe directories.
"""
import json, pathlib, subprocess, sys
root = pathlib.Path.cwd()
found = subprocess.run(['rg','-l',r'Tv\.lean|tv-covered|achates_tv','tests/fixtures/review'],text=True,capture_output=True,check=True).stdout.splitlines()
sets = sorted({p.split('/')[3] for p in found}-{'M12-T5d','M12-T4'})
checks = [
    ('units', ['scripts/lake.sh','build','AchatesProof.Tv.Tests']),
    ('probes', ['python3','docs/notes/m12-t5d-round4/probes.py','probes-filter']),
    ('review-main', ['bash','tests/fixtures/review/M12-T5d/run.sh','.']),
    ('review-main-deep', ['bash','tests/fixtures/review/M12-T5d/run.sh','--deep','.']),
    ('review-M12-T4', ['bash','tests/fixtures/review/M12-T4/run.sh','.']),
] + [('review-'+name, ['bash',f'tests/fixtures/review/{name}/run.sh','.']) for name in sets] + [('proofs', ['make','proofs'])]
rows = []
for label, command in checks:
    label = 'filter-'+label
    print('Starting '+label,flush=True)
    result = subprocess.run([sys.executable,'docs/notes/m12-t5d-round4/run.py',label,*command])
    row = json.loads((root/f'build/m12-t5d-r4/{label}.json').read_text())
    lines = (root/f'build/m12-t5d-r4/{label}.log').read_text().splitlines()
    row['summary'] = lines[-1] if lines else '(empty output)'
    rows.append(row)
    (root/'build/m12-t5d-r4/filter-checks.json').write_text(json.dumps(rows,indent=2)+'\n')
    print(label+': '+row['summary'],flush=True)
    if result.returncode:
        print('Validation stopped at '+label,flush=True)
        sys.exit(result.returncode)
print(f"filter validation: {len(rows)} checks, 0 failures",flush=True)
