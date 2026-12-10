#!/usr/bin/env python3
"""Compare all non-lambda compiled member signatures with the saved base jar.
Run from the root after compiling own. Supply the base jar and new classpath as
arguments, or use step 1's build paths. The base jar was saved before any edits,
after the rule-5 root build; its sources are main at afb69cb3.
"""
from pathlib import Path
import re,subprocess,zipfile,sys
before=sys.argv[1] if len(sys.argv)>1 else 'build/m6-t4bf1-step1/base/own.jar'
after=sys.argv[2] if len(sys.argv)>2 else 'frontend/own/build/classes/java/main'
with zipfile.ZipFile(before) as z:
 classes=sorted(n[:-6].replace('/','.') for n in z.namelist() if n.endswith('.class'))
def members(cp):
 text=subprocess.check_output(['javap','-classpath',cp,'-p','-s',*classes],text=True)
 out=set();owner=None;pending=None
 for line in text.split('\n'):
  if line and not line.startswith(' ') and line.endswith('{'):
   owner=re.search(r'(?:class|interface|enum)\s+(\S+)',line)[1]
  elif line.startswith('  ') and not line.startswith('    ') and line.strip().endswith(';'):
   pending=line.strip()
  elif 'descriptor:' in line and pending:
   if 'lambda$' not in pending:
    out.add(owner+'\t'+pending+'\t'+line.strip())
   pending=None
 return out
old,new=members(before),members(after)
missing=old-new
Path('build/m6-t4bf1-step1/members.tsv').write_text('\n'.join(sorted(old))+'\n')
print(len(classes),'base classes;',len(old),'base members;',len(missing),'missing or changed signatures')
for m in sorted(missing):print(m)
assert not missing
