"""Compare a resolved file with Git's automatic merge of the same file.

Outside the conflict regions the resolved file must equal the automatic merge
byte for byte, in order. Inside each region, every nonblank line of both
sides must be present in the resolution (verbatim), or the script prints the
closest resolved line and a word-level diff so the change can be read.
"""
import difflib, re, sys

auto = open(sys.argv[1], encoding='utf-8').read().split('\n')
res = open(sys.argv[2], encoding='utf-8').read().split('\n')

# split the automatic merge into segments: ('text', lines) | ('conflict', ours, theirs)
segs = []
cur = []
i = 0
while i < len(auto):
    l = auto[i]
    if l.startswith('<<<<<<< '):
        segs.append(('text', cur)); cur = []
        ours, theirs = [], []
        i += 1
        while not auto[i].startswith('======='):
            ours.append(auto[i]); i += 1
        i += 1
        while not auto[i].startswith('>>>>>>> '):
            theirs.append(auto[i]); i += 1
        segs.append(('conflict', ours, theirs))
    else:
        cur.append(l)
    i += 1
segs.append(('text', cur))

# walk the resolved file: each text segment must occur verbatim, in order
pos = 0
regions = []
ok = True
for n, s in enumerate(segs):
    if s[0] == 'text':
        t = s[1]
        # find t at or after pos
        found = -1
        for start in range(pos, len(res) - len(t) + 1):
            if res[start:start + len(t)] == t:
                found = start; break
        if found < 0:
            # locate first mismatch for the report
            ok = False
            print(f'TEXT SEGMENT {n} NOT FOUND verbatim after resolved line {pos+1} ({len(t)} lines)')
            # try to find the first differing line
            for k, line in enumerate(t):
                if line not in res[pos:]:
                    print(f'  first segment line absent from the resolution: auto line text: {line[:200]!r}')
                    break
            break
        if n > 0:
            regions.append(res[pos:found])  # the resolution of the previous conflict
        if found != pos and n == 0:
            ok = False; print('resolved file does not start with the first segment')
        pos = found + len(t)
if pos != len(res):
    ok = False; print(f'resolved file has {len(res)-pos} trailing lines after the last segment')

confls = [s for s in segs if s[0] == 'conflict']
print(f'{len(confls)} conflict regions, {len(regions)} resolutions located; outside text verbatim and in order: {ok}')

def words(s): return re.findall(r'\S+|\s+', s)
for r, (c, region) in enumerate(zip(confls, regions), 1):
    _, ours, theirs = c
    print(f'\n== region {r}: ours {len(ours)} lines, theirs {len(theirs)} lines, resolution {len(region)} lines')
    for side, lines in (('ours', ours), ('theirs', theirs)):
        for line in lines:
            if not line.strip():
                continue
            if line in region:
                print(f'  {side}: present verbatim: {line[:70]!r}')
                continue
            best = max(region, key=lambda x: difflib.SequenceMatcher(None, x, line).ratio())
            ratio = difflib.SequenceMatcher(None, best, line).ratio()
            print(f'  {side}: CHANGED (closest resolved line, ratio {ratio:.3f}): {line[:70]!r}')
            sm = difflib.SequenceMatcher(None, words(line), words(best))
            for tag, i1, i2, j1, j2 in sm.get_opcodes():
                if tag != 'equal':
                    print(f'      {tag}: side={"".join(words(line)[i1:i2])!r} -> resolved={"".join(words(best)[j1:j2])!r}')
    # lines of the resolution that come from neither side
    for line in region:
        if line.strip() and line not in ours and line not in theirs:
            print(f'  resolution line from neither side verbatim: {line[:90]!r}')
