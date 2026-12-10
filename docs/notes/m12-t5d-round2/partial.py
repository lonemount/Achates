"""Record an interrupted run's successful prefix; never claim whole acceptance.
Usage: partial.py <run-directory> <compact-output-json>
Raw report evidence remains under build/ with its size and checksum.
"""
import hashlib, json, pathlib, sys

base, output = map(pathlib.Path, sys.argv[1:])
def evidence(path):
    return dict(path=str(path), bytes=path.stat().st_size,
                sha256=hashlib.sha256(path.read_bytes()).hexdigest())

rows, unfinished = [], []
for result in sorted((base/'whole-reports').glob('*.result')):
    lines = result.read_text().splitlines()
    if not lines:
        unfinished.append(str(result))
        continue
    fields = lines[0].split('\t')
    assert fields[0] == 'ok' and len(fields) == 4, (result, fields)
    files = [result, result.with_suffix('.log'), result.with_suffix('.listing'),
             result.with_suffix('.sources.tsv')]
    package = base/'whole-packages'/fields[1]
    files += [package/name for name in ['Tv.unmeasured.txt',
              'tv-timer-methods.json', 'tv-timer-helpers.json']]
    rows.append(dict(package=fields[1], accepted=int(fields[2]),
                     theorems=int(fields[3]), evidence=[evidence(p) for p in files]))
raw = base/'whole-prefix.json'
raw.write_text(json.dumps(rows, ensure_ascii=False)+'\n')
summary = json.loads((base/'whole-session.json').read_text())
summary.update(expected_packages=2192, completed_packages=len(rows),
    remaining_packages=2192-len(rows),
    accepted=sum(r['accepted'] for r in rows),
    audited_theorems=sum(r['theorems'] for r in rows),
    reported_failures=0, memoized=0, empty_result_files=unfinished,
    summary_line='interrupted before the script summary; completed prefix only',
    prefix_evidence=evidence(raw), whole_stdout=evidence(base/'whole.log'),
    evidence_command=['python3', 'docs/notes/m12-t5d-round2/partial.py',
                      str(base), str(output)])
output.write_text(json.dumps(summary, indent=2, ensure_ascii=False)+'\n')
print(f"incomplete: {len(rows)}/2192 packages, {summary['accepted']} accepted, "
      f"{summary['audited_theorems']} audited theorems, 0 reported failures; "
      f"{2192-len(rows)} packages remain")
