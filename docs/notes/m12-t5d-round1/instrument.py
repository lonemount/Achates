import pathlib,re,json,hashlib,sys
pkg=pathlib.Path(sys.argv[1]);p=pkg/'Tv.lean';text=p.read_text()
if 'import TvTimer\n' in text: raise RuntimeError('a generated package was instrumented twice')
original=text
(pkg/'Tv.unmeasured.txt').write_text(original)
source=pathlib.Path('docs/notes/m12-t5a/check-stage.py').read_text()
timer=re.search("TIMER = '''(.*?)'''",source,re.S)[1]
(pkg/'TvTimer.lean').write_text(timer)
# Only timing commands and sequential elaboration, exactly as checkpoint 102.
text=text.replace('import AchatesProof\n','import AchatesProof\nimport TvTimer\n',1)
text=text.replace('-- Translation validation,','set_option Elab.async false\n\n-- Translation validation,',1)
lines=[];methods=[];method=None
for line in text.splitlines():
 if line.startswith('-- tv-method: '): method=line.removeprefix('-- tv-method: ')
 if line.startswith('theorem '):
  if method is None: raise RuntimeError('theorem without a method record')
  lines.append(f'tv_cost {len(methods)} in');methods.append(method)
 lines.append(line)
measured='\n'.join(lines)+'\n'
if [l for l in measured.splitlines() if l.startswith('theorem ')] != [l for l in original.splitlines() if l.startswith('theorem ')]:
 raise RuntimeError('timing instrumentation changed a theorem statement')
p.write_text(measured)
lf=pkg/'lakefile.toml';cfg=lf.read_text()
cfg=re.sub(r'^roots = \[', 'roots = ["TvTimer", ',cfg,flags=re.M);lf.write_text(cfg)
(pkg/'tv-timer-methods.json').write_text(json.dumps(methods,ensure_ascii=False)+'\n')
