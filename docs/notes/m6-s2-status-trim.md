# M6-S2: the status trim, how it was done

Decision "M6-S2, the status trim" states the rule and the record. This note keeps the procedure so that a later hand-off repeats it.

## Steps

1. `git log --first-parent --format=%s main | grep '^Merge ' | sed 's/^Merge //' | sort -u > build/s2/merged.txt` (the merged tasks); `git worktree list` (the open branches: a task with a merge and an open worktree keeps its lines).
2. Read every entry of "Blockers", "Findings", "Failures under triage" and "Needs a human" by its head and tail (`awk 'NR>=a && NR<=b && /^- / { n=length($0); print NR, substr($0,1,80), "...", substr($0, n-330) }'`), decide each (marked answered, closed, resolved, repaired or done; or its task merged and nothing still asked), and put the line numbers of the entries to move into `ENTRIES` below.
3. Run the script; it writes `build/s2/STATUS.new.md` and `build/s2/archive.md` and prints `multiset equal: True` (every old line is in exactly one of the two files, less the comment lines the move adds and the archive's own header), the sizes and the moved entries' first words. Read the moved entries' list against the decisions of step 2, then copy the two files into place.
4. Check the readers again (decision item 5): `status_claim <task>` on the new file, `ops/status`'s awk, `review_milestone .` and `review_status key .` (`scripts/gate.sh`), then the gate.

## The script (as run at M6-S2; `ENTRIES` are line numbers of `STATUS.md` before the claim line was inserted, hence `OFF`)

```python
import re, sys, collections
SRC = 'STATUS.md'
text = open(SRC, encoding='utf-8').read()
lines = text[:-1].split('\n')
merged = set(open('build/s2/merged.txt').read().split('\n')) - {''}
wts = set(sys.argv[1].split())            # the open worktrees' branch names
OFF = 1                                   # lines inserted above the entries since they were numbered
ENTRIES = {7882, 7891}                    # the entries to move, by the line number of their "- " line
ENTRIES = {n + OFF for n in ENTRIES}
ID = re.compile(r'^[ \t]*(?:[-*+][ \t]+)?(?:\*\*|__|`|\*|_)*([A-Za-z0-9][A-Za-z0-9_-]*)')
TASK = re.compile(r'^(M[0-9]+|C[0-9]+)(-|$)')
TASK_SECS = ('Tasks in progress', 'Done this milestone')
ENTRY_SECS = ('Blockers', 'Findings', 'Failures under triage', 'Needs a human')
WHOLE = ('Earlier branch validation',)
NOTE = {s: '<!-- <task> (<date>): ' + t + ' are in `plan/M<n>-status-archive.md`, under this heading, byte for byte (decision "<name>"). -->'
        for s, t in [(h, 'the lines of the tasks merged on `main` before <task> (a `Merge <task>` commit on its first-parent line)') for h in TASK_SECS]
        + [('Earlier branch validation', "the whole section's lines")]
        + [(h, 'the entries marked answered, closed, resolved, repaired or done, or of a merged task and asking nothing still open,') for h in ENTRY_SECS]}
secs = []; cur = [None, []]; secs.append(cur)
for i, l in enumerate(lines, 1):
    if l.startswith('## '): cur = [l[3:].strip(), []]; secs.append(cur)
    else: cur[1].append((i, l))
def blocks(body, kind):
    out = []; fence = False; b = None
    for i, l in body:
        if l.startswith('```'):
            fence = not fence
            if b is None: b = ['(pre)', i, []]; out.append(b)
            b[2].append((i, l)); continue
        top = (not fence) and l != '' and l[0] not in ' \t'
        start = None
        if top:
            if l.startswith('<!--'): start = '(comment)'
            elif kind == 'task':
                m = ID.match(l)
                if m and TASK.match(m.group(1)): start = m.group(1)
            else: start = 'entry'
        if start: b = [start, i, []]; out.append(b)
        elif b is None: b = ['(pre)', i, []]; out.append(b)
        b[2].append((i, l))
    return out
new = []; arch = []; added = []
arch_head = ['# STATUS.md archive, M<n>', '', '<the header: when, by which decision, the rule; the lines are byte for byte in their order>', '']
arch += arch_head
for heading, body in secs:
    if heading is not None: new.append('## ' + heading)
    if heading in TASK_SECS + ENTRY_SECS + WHOLE:
        kind = 'task' if heading in TASK_SECS else 'entry'
        moved = []; kept = []
        if heading in WHOLE: moved = body[:]
        else:
            for bid, start, ls in blocks(body, kind):
                if kind == 'task': go = bid not in ('(pre)', '(comment)') and bid in merged and bid not in wts
                else: go = bid == 'entry' and start in ENTRIES
                (moved if go else kept).extend(ls)
        k = [l for _, l in kept]
        pos = 1 if k and k[0] == '' else 0
        k.insert(pos, NOTE[heading]); added.append(NOTE[heading])
        new += k
        arch.append('## ' + heading); arch += [l for _, l in moved]
        print(heading, 'moved', len(moved), 'kept', len(kept))
        if kind == 'entry': print([(i, l[:70]) for i, l in moved if l.startswith('- ')])
    else: new += [l for _, l in body]
new_text = '\n'.join(new) + '\n'; arch_text = '\n'.join(arch) + '\n'
open('build/s2/STATUS.new.md', 'w', encoding='utf-8').write(new_text)
open('build/s2/archive.md', 'w', encoding='utf-8').write(arch_text)
c_orig = collections.Counter(lines)
c_new = collections.Counter(new); c_new.subtract(collections.Counter(added))
c_arch = collections.Counter(arch); c_arch.subtract(collections.Counter(arch_head))
c_arch.subtract(collections.Counter('## ' + h for h, _ in secs if h in TASK_SECS + ENTRY_SECS + WHOLE))
print('multiset equal:', c_orig == c_new + c_arch)
print('sizes: before', len(text.encode()), 'after', len(new_text.encode()), 'archive', len(arch_text.encode()))
```

The multiset check holds line order within each file by construction (lines are copied in their order); it does not prove the order, so a reader of the archive compares a moved task's first and last lines with `git show <old>:STATUS.md` when order matters.
