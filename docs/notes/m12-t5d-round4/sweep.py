"""Run the other review sets naming Tv.lean, tv-covered or achates_tv, alone.
M12-T5d normal/deep and M12-T4 are run separately before this sweep.
"""
import json, pathlib, subprocess, sys
root = pathlib.Path.cwd()
found = subprocess.run(['rg','-l',r'Tv\.lean|tv-covered|achates_tv','tests/fixtures/review'],text=True,capture_output=True,check=True).stdout.splitlines()
sets = sorted({p.split('/')[3] for p in found}-{'M12-T5d','M12-T4'})
rows = []
for name in sets:
    label = 'review-'+name
    result = subprocess.run([sys.executable,'docs/notes/m12-t5d-round4/run.py',label,'bash',f'tests/fixtures/review/{name}/run.sh','.'])
    row = json.loads((root/f'build/m12-t5d-r4/{label}.json').read_text())
    lines = (root/f'build/m12-t5d-r4/{label}.log').read_text().splitlines()
    row['summary'] = lines[-1] if lines else '(empty output)'
    rows.append(row)
    (root/'build/m12-t5d-r4/sweep.json').write_text(json.dumps(rows,indent=2)+'\n')
    print(name+': '+row['summary'],flush=True)
print(f"review sweep: {len(rows)} sets, {sum(r['exit'] != 0 for r in rows)} failure(s)",flush=True)
sys.exit(any(r['exit'] != 0 for r in rows))
