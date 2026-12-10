import json,re,subprocess
from pathlib import Path
root=Path('tests/fixtures/expected')
units=['kotlinc/kotlin/spec/KtDataClass','kotlinc/kotlin/spec/TvKtDefault',
       'kotlinc/kotlin/tricky/KtDataCopy','kotlinc/kotlin/tricky/KtDefaultArgs',
       'kotlinc/review/M4/KRejects']
def records(s):
    return {json.loads(m[1]):m[0] for m in re.finditer(r'\n-- tv-method: ("[^\n]*")\n.*?(?=\n-- tv-method:|\Z)',s,re.S)}
report={'base':'023077444','packages':[]}
expected=[]
for unit in units:
    base=root/'lean'/unit
    tv=(base/'Tv.lean').read_text(); ir=(base/'Ir.lean').read_text()
    oldtv=subprocess.check_output(['git','show','023077444:'+str(base/'Tv.lean')],text=True)
    oldir=subprocess.check_output(['git','show','023077444:'+str(base/'Ir.lean')],text=True)
    before,after=records(oldtv),records(tv)
    manifest=json.loads((root/'manifest'/(unit+'.manifest.json')).read_text())
    accepted={m['id'] for m in manifest['methods'] if m['status']=='ACCEPTED'}
    assert set(after)==accepted,(unit,set(after)^accepted)
    assert all(after[i]==before[i] for i in accepted),unit
    assert 'def ' not in tv and 'tvMetadata_' not in tv,unit
    h=ir.index('\ndef helpers :')
    assert oldir==ir[:h]+'\nend Ir\n',unit
    helpers=[json.loads(m) for m in re.findall(r', \[\(("[^\n]*"),',ir[h:])]
    assert set(helpers)==set(before)-accepted,unit
    callers=[i for i in after if 'call.marker' in after[i] and '-- tv-covered: yes' in after[i]]
    assert all('-- tv-covered: yes' in after[i] for i in accepted)
    report['packages'].append({'package':unit,'helpers':helpers,'covered_accepted':sorted(accepted),'covered_marker_callers':callers,'accepted_records_byte_identical':True})
    expected += [str(base/'Ir.lean'),str(base/'Tv.lean')]
changed=subprocess.check_output(['git','diff','023077444','--name-only','--','tests/fixtures/expected'],text=True).splitlines()
assert sorted(changed)==sorted(expected),changed
report['helper_rows']=sum(len(p['helpers']) for p in report['packages'])
report['covered_marker_callers']=sum(len(p['covered_marker_callers']) for p in report['packages'])
report['covered_accepted_in_five']=sum(len(p['covered_accepted']) for p in report['packages'])
alltv=list((root/'lean').rglob('Tv.lean'))
report['all_golden_packages']=len(alltv)
report['all_covered_accepted']=sum(p.read_text().count('-- tv-covered: yes') for p in alltv)
report['all_uncovered_accepted']=sum(p.read_text().count('-- tv-covered: no') for p in alltv)
assert report['helper_rows']==15 and report['covered_marker_callers']==21
assert report['all_covered_accepted']==12541
Path('docs/notes/m12-t5d-marker-helpers.json').write_text(json.dumps(report,indent=2)+'\n')
print({k:v for k,v in report.items() if k!='packages'})
for p in report['packages']:print(p['package'],len(p['helpers']),len(p['covered_accepted']),len(p['covered_marker_callers']))
