# The check of this checkout before Lake or Lean starts here (scripts/lake.sh --check; decision "M8-T5b", round 11): the first command of the file.
import os, subprocess, sys
subprocess.run(["bash", os.path.join(os.getcwd(), "scripts/lake.sh"), "--root", os.getcwd(), "--check"]).returncode == 0 or sys.exit(1)
import json, pathlib, subprocess
base=pathlib.Path('build/m6-t1e-item4b')
for doc in ['b03-narrow-maybe-null','b03c-nonnull-maybe-null']:
    d=(base/'b03'/f'{doc}.ir.json').resolve()
    out=(base/'b03-models'/doc).resolve()
    out.mkdir(parents=True, exist_ok=True)
    def run(*cmd,cwd=None):
        subprocess.run(cmd, cwd=cwd, check=True)
    run('bin/achates','check','--out',str(out/'m.json'),str(d))
    run('bin/achates','lean','--manifest',str(out/'m.json'),'--out',str(out/'pkg'),str(d))
    run('lake','build',cwd=out/'pkg')
    (out/'in.ndjson').write_text(''.join(json.dumps({'v':'achates-value/0.1','args':[{'n':7,'w':[1]},k]})+'\n' for k in [0,1]))
    with (out/'out.ndjson').open('w') as result:
        subprocess.run(['bin/achates','run','--ir',str(d),'--lean-exe',str(out/'pkg/.lake/build/bin/main'),'--method','r.Use#t(Lr/A;I)I','--inputs',str(out/'in.ndjson')],stdout=result,check=True)
    got=[json.loads(x) for x in (out/'out.ndjson').read_text().split('\n') if x]
    print(doc,got,flush=True)
    assert got[1]['ok'] == 7
    if doc.startswith('b03-'): assert got[0]['ok'] == -1
    else: assert got[0]['throw'] == 'java.lang.NullPointerException'
