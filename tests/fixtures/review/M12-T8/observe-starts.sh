#!/usr/bin/env bash
# Observe the check's own children, without changing its commands or environment.
bash scripts/lake.sh --check || exit 1
set -euo pipefail
python3 - "$@" <<'PY'
import os, pathlib, subprocess, sys, time
p = None if sys.argv[1:2] == ['--observe-pid'] else subprocess.Popen(['bash', 'scripts/tv-check.sh', *sys.argv[1:]])
root_pid = int(sys.argv[2]) if p is None else p.pid
seen = set()
while (pathlib.Path(f'/proc/{root_pid}').exists() if p is None else p.poll() is None):
    todo = [root_pid]
    while todo:
        pid = todo.pop()
        try:
            for children in pathlib.Path(f'/proc/{pid}/task').glob('*/children'):
                todo.extend(map(int, children.read_text().split()))
            args = pathlib.Path(f'/proc/{pid}/cmdline').read_bytes().split(b'\0')
            args = [a.decode(errors='replace') for a in args if a]
        except (OSError, ValueError):
            continue
        if not args or os.path.basename(args[0]) != 'lean':
            continue
        kind = next((os.path.basename(a) for a in args if a.endswith(('/stage1.lean', '/stage2.lean'))), None)
        if '-R' in args and '-o' in args and any('tv-check-self-test-' in a for a in args):
            kind = 'self-test compile'
        if kind and kind not in seen:
            seen.add(kind)
            print('observed Lean start:', kind, repr(args), file=sys.stderr, flush=True)
    time.sleep(0.05)
print('observed start kinds:', ', '.join(sorted(seen)), file=sys.stderr)
sys.exit(0 if p is None else p.returncode)
PY
