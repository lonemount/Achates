# M7-P1: promise v5, the sentence check. Splits v4 (commit V4) and v5 (the working tree) into sentences and lists what v5 removes, adds, or
# rewrites only in a reference; writes build/m7p1-sentences.md. Run from the repository root: python3 -I docs/notes/promise-v5-sentences.py
import re, subprocess, pathlib, collections
V4 = '90d0a0fc1'  # the v4 package
def v4(f): return subprocess.run(['git','show',f'{V4}:docs/promise/{f}'],capture_output=True,text=True,check=True).stdout
def v5(f): return pathlib.Path('docs/promise',f).read_text()
def sents(t):
    t=re.sub(r'`[^`]*`', lambda m: m.group(0).replace('. ','.\x00'), t)   # keep code spans whole
    out=[]
    for line in t.split('\n'):
        line=line.strip()
        if not line or line.startswith('|---'): continue
        for s in re.split(r'(?<=[.!?])\s+(?=[A-Z*`"(\[])', line):
            s=s.replace('\x00',' ').strip()
            if s: out.append(s)
    return out
old=collections.Counter(); new=collections.Counter()
for f in ['soundness.md','assumptions.md','same-behavior.md']: old.update(sents(v4(f)))
for f in ['soundness.md','assumptions.md','same-behavior.md','evidence-assumptions.md']: new.update(sents(v5(f)))
removed=old-new; added=new-old
# pair added/removed sentences that differ only by a reference rewrite
def norm(s): return re.sub(r'(`(?:soundness|assumptions|same-behavior|evidence-assumptions)\.md` )?(?:sections?|§)? ?\d[\d.]*(?:\s*\([^)]*\))?', '§', s)
pairs=[]; rem_left=collections.Counter(removed); add_left=collections.Counter(added)
for a in list(add_left):
    for r in list(rem_left):
        if rem_left[r] and add_left[a] and norm(a)==norm(r):
            k=min(rem_left[r],add_left[a]); pairs.append((r,a,k)); rem_left[r]-=k; add_left[a]-=k
            if not add_left[a]: break
with open('build/m7p1-sentences.md','w') as o:
    o.write(f"v4 sentences {sum(old.values())}, v5 sentences {sum(new.values())}, unchanged {sum((old&new).values())}\n")
    o.write(f"reference-only rewrites (paired): {sum(k for _,_,k in pairs)}\n\n## removed (v4 only, not a reference rewrite): {sum(rem_left.values())}\n")
    for s,k in rem_left.items():
        if k: o.write(f"- ({k}) {s}\n")
    o.write(f"\n## added (v5 only, not a reference rewrite): {sum(add_left.values())}\n")
    for s,k in add_left.items():
        if k: o.write(f"- ({k}) {s}\n")
    o.write("\n## reference rewrites\n")
    for r,a,k in pairs: o.write(f"- ({k}) OLD: {r}\n  NEW: {a}\n")
print(open('build/m7p1-sentences.md').read()[:400])
