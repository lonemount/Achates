#!/usr/bin/env python3
# Summarize the package/theorem records without committing raw build logs.
from pathlib import Path
import hashlib
import json
import statistics
import sys

ROOT = Path(__file__).resolve().parents[4]
selection = sys.argv[1]
records = json.loads((ROOT/f'build/m12-t5a/{selection}/records.json').read_text())
records.sort(key=lambda r: r['package'])
methods = []
for r in records:
    raw = (ROOT/r['log']).read_bytes()
    r['bytes'] = len(raw)
    r['sha256'] = hashlib.sha256(raw).hexdigest()
    methods.extend((r['package'], name, cost) for name, cost in r.pop('costs'))
methods.sort()
summary = dict(packages=len(records), packages_ok=sum(r['ok'] for r in records),
               methods=sum(r['methods'] for r in records), timed_methods=len(methods),
               sum_seconds=sum(m[2] for m in methods), median_seconds=statistics.median(m[2] for m in methods),
               slowest=dict(zip(('package','method','seconds'), max(methods,key=lambda m:m[2]))),
               failures=[r for r in records if not r['ok']])
# Exact package/id pairs: Kotlin top-level declarations use a *Kt class.
expected = {
    ('ecj/java/spec/TableSwitch', 'spec.TableSwitch#grouped(I)I'),
    ('javac/java/spec/TableSwitch', 'spec.TableSwitch#grouped(I)I'),
    ('kotlinc/kotlin/spec/TableSwitch', 'spec.TableSwitchKt#grouped(I)I'),
    ('ecj/java/tricky/SwitchFallthrough', 'tricky.SwitchFallthrough#emptyCases(I)I'),
    ('javac/java/tricky/SwitchFallthrough', 'tricky.SwitchFallthrough#emptyCases(I)I'),
    ('javac/review/M2-T1a/Switches', 'review.Switches#allSame(I)I'),
    ('javac/review/M2-T2a/SwitchBreaks', 'review.SwitchBreaks#breaksNextToDefault(II)I'),
    ('kotlinc/kotlin/tricky/KtWhenInt', 'tricky.KtWhenIntKt#daysIn(I)I'),
}
if selection == 'all':
    gaps = [dict(package=p,method=n,seconds=t) for p,n,t in methods if (p,n) in expected]
    assert len(gaps) == 8 and {(m['package'],m['method']) for m in gaps} == expected, gaps
    assert all(r['ok'] for r in records if any(r['package'] == p for p,_ in expected))
    summary['round2_eight'] = gaps
out = Path(__file__).parent
(out/f'{selection}-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
(out/f'{selection}-results.json').write_text(json.dumps(records,indent=2)+'\n')
(out/f'{selection}-methods.tsv').write_text('package\tmethod\tseconds\n'+''.join(f'{p}\t{n}\t{t:.6f}\n' for p,n,t in methods))
print(json.dumps(summary,indent=2))
