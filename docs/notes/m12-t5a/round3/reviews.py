#!/usr/bin/env python3
# Run the specified reviewer inventory and proofs sequentially, never together.
from pathlib import Path
import json
import os
import subprocess
import sys

subprocess.run(["bash", os.path.join(Path(__file__).resolve().parents[4], "scripts/lake.sh"), "--root", Path(__file__).resolve().parents[4], "--check"]).returncode == 0 or sys.exit(1)
ROOT = Path(__file__).resolve().parents[4]
OUT = Path(__file__).parent
files = subprocess.run(['git', 'grep', '-l', '-w', 'Tv', '--', 'tests/fixtures/review'],
                       cwd=ROOT, check=True, text=True, capture_output=True).stdout.splitlines()
sets = sorted({f.split('/')[3] for f in files})
(OUT/'review-inventory.json').write_text(json.dumps(dict(files=files,sets=sets),indent=2)+'\n')
commands = [('review-M12-T5a', ['bash','tests/fixtures/review/M12-T5a/run.sh']),
            ('review-M12-T5a-deep', ['bash','tests/fixtures/review/M12-T5a/run.sh','--deep'])]
commands += [('review-'+name, ['bash','tests/fixtures/review/'+name+'/run.sh']) for name in sets if name!='M12-T5a']
commands += [('proofs', ['make','proofs'])]
records = []
for label, cmd in commands:
    subprocess.run(['python3',str(OUT/'run.py'),label,*cmd], cwd=ROOT)
    records.append(json.loads((OUT/(label+'-run.json')).read_text()))
    (OUT/'pre-gate-results.json').write_text(json.dumps(records,indent=2)+'\n')
(OUT/'pre-gate-table.md').write_text('| Check | Exit | Wall seconds | CPU seconds |\n|---|---:|---:|---:|\n'+
    ''.join(f"| `{r['command']}` | {r['exit']} | {r['wall']:.3f} | {r['cpu']:.3f} |\n" for r in records))
raise SystemExit(any(r['exit'] for r in records))
