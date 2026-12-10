"""Each affected review set runs alone and in the foreground; retain all failures."""
import json, pathlib, subprocess, sys
root = pathlib.Path.cwd()
sets = (root/'build/m12-t5d-r2/review-sets.txt').read_text().splitlines()
results = []
for review in sets:
    if review.endswith('/M12-T5d'):
        continue
    name = 'review-' + pathlib.Path(review).name
    result = subprocess.run([sys.executable, 'docs/notes/m12-t5d-round2/run.py', name, 'bash', review+'/run.sh', '.'])
    results.append(json.loads((root/'build/m12-t5d-r2'/f'{name}.json').read_text()))
(root/'build/m12-t5d-r2/reviews.json').write_text(json.dumps(results,indent=2)+'\n')
print('Affected review sets:', len(results), 'runs,', sum(r['exit']!=0 for r in results), 'failed')
sys.exit(any(r['exit']!=0 for r in results))
