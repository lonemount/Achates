"""Keep round 1 theorem timing unchanged; time helper commands separately."""
import json, pathlib, re, subprocess, sys
pkg = pathlib.Path(sys.argv[1])
subprocess.run([sys.executable, 'docs/notes/m12-t5d-round1/instrument.py', str(pkg)], check=True)
p = pkg / 'Tv.lean'
text = p.read_text()
source_lines = {line:n for n,line in enumerate((pkg/'Tv.unmeasured.txt').read_text().splitlines(),1) if line.startswith('achates_tv_helper ')}
helpers = []
lines = []
for n, line in enumerate(text.splitlines(), 1):
    if line.startswith('achates_tv_helper '):
        lines.append(f'tv_helper_cost {len(helpers)} in')
        helpers.append(dict(line=source_lines[line], timed_line=n+len(helpers)+1, command=line))
    lines.append(line)
p.write_text('\n'.join(lines)+'\n')
(pkg / 'tv-timer-helpers.json').write_text(json.dumps(helpers, ensure_ascii=False)+'\n')
if helpers:
    p = pkg / 'TvTimer.lean'
    text = p.read_text()
    p.write_text(text + text[text.index('elab '):].replace('tv_cost ', 'tv_helper_cost ').replace('tv-cost:', 'tv-helper-cost:'))
