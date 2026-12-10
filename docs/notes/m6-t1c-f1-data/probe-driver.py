import json,os,pathlib,subprocess
root=pathlib.Path.cwd()
work=root/'build/m6-t1c-f1/probe'
(work/'tool').mkdir(parents=True,exist_ok=True)
(work/'classes').mkdir(exist_ok=True)
lib=root/'frontend/cli/build/install/achates/lib'
subprocess.run(['javac','-J-XX:TieredStopAtLevel=1','-J-XX:+UseSerialGC','-nowarn','-proc:none','-cp',str(lib/'*'),'-d',str(work/'tool'),'tests/fixtures/review/M6-T5/tools/Asm5.java'],check=True)
p=subprocess.run(['java','-XX:TieredStopAtLevel=1','-XX:+UseSerialGC','-XX:-UsePerfData','-cp',str(work/'tool')+os.pathsep+str(lib/'*'),'Asm5','tests/fixtures/review/M6-T1c/probes/TwoArgNoText.asm',str(work/'classes')],check=True,text=True,capture_output=True)
entries=p.stdout.splitlines()
stdlib=list(lib.glob('kotlin-stdlib-*.jar'))
assert len(stdlib)==1
classpath=str(work/'classes')+os.pathsep+str(stdlib[0])
base=['bin/achates','extract','--compiler','assembler','--classpath',classpath]
out=root/'docs/notes/m6-t1c-f1-data'
subprocess.run(base+['--out',str(out/'probe-direct.ir.json')]+['--entry='+e for e in entries],check=True)
caller='review.TwoArgNoText#callsCnn2Null([I)I'
subprocess.run(base+['--out',str(out/'probe-closure.ir.json'),'--closure','--entry='+caller],check=True)
direct={m['id']:m for m in json.loads((out/'probe-direct.ir.json').read_text())['methods']}
closure={m['id']:m for m in json.loads((out/'probe-closure.ir.json').read_text())['methods']}
assert len(direct)==5 and len(closure)==2
for name,callee in [('cnn2Null','checkNotNull'),('paramNull','checkNotNullParameter')]:
 m=direct['review.TwoArgNoText#'+name+'([I)V']
 assert m['refused']==[{'code':'UNKNOWN_EXTERNAL','detail':'kotlin.jvm.internal.Intrinsics#'+callee+'(Ljava/lang/Object;Ljava/lang/String;)V','at':2}],m
assert [s['k'] for s in direct['review.TwoArgNoText#cnn2Ldc([I)V']['body']]==['check.nonnull','return']
assert 'body' in direct['review.TwoArgNoText#plain([I)I']
assert closure['review.TwoArgNoText#cnn2Null([I)V']==direct['review.TwoArgNoText#cnn2Null([I)V']
assert closure[caller]['refused']==[{'code':'UNKNOWN_EXTERNAL','detail':'review.TwoArgNoText#cnn2Null([I)V','at':1}],closure[caller]
print('F1 CLI probes: 5 direct records and 2 closure records; exact UNKNOWN_EXTERNAL refusals, literal/plain controls lifted; both extractions exit 0')
