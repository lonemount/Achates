#!/usr/bin/env python3
"""M5-mutdeep-f2, the twelfth note to the fourth amendment (architect, 2026-10-14): the retained trace records, read only.

For each retained record of the tracer with Y1 (header trace/5) under docs/notes/m5-mutdeep-f2-domain-data, the rows
whose requested path names a numbered task directory /proc/<n>/... of a task that is not the caller's own process,
grouped by worker (0: the build, which T does not judge; w: a test worker's descendant), the entry, the outcome and the
row's type; and the rows the tracer could not name (the literal). The caller's own process is read from the record: n
is the caller's own when it is the caller's tid, or a tid of a row with the caller's command (its other threads: the
record has no thread-group column). Then the callers of post-R2 base T's rows, by command, and the 59 delegated copies
of post-R2 base T and T1. Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-procstate/records.py
"""
import base64, collections, glob, gzip, re, urllib.parse

ROOT = 'docs/notes/m5-mutdeep-f2-domain-data/'

def path(uri):
    return urllib.parse.unquote(uri[len('file://'):])

def rows_of(lines):
    return [x for x in (l.rstrip('\n').split('\t') for l in lines) if len(x) == 10 and not x[0].startswith('trace/')]

def others(rows):
    by_command = collections.defaultdict(set)
    for x in rows:
        by_command[x[7]].add(x[0])
    for x in rows:
        m = re.match(r'^/proc/(\d+)/(.*)$', path(x[5]))
        if m and m.group(1) != x[0] and m.group(1) not in by_command[x[7]]:
            yield x, m.group(2).split('/')[0]

def command(x):
    words = base64.b64decode(x[7]).decode('utf-8', 'replace').split('\0')
    return ' '.join(w for w in words if not w.startswith('-'))[-110:]

total = collections.Counter(); raced = []; records = 0
print('Per record: another task\'s numbered entries (worker, entry, outcome, type: count)')
for name in sorted(glob.glob(ROOT + '**/opens.tsv.gz', recursive=True)):
    with gzip.open(name, 'rt', encoding='utf-8', errors='surrogateescape') as f:
        if not f.readline().startswith('trace/5'):
            continue
        rows = rows_of(f)
    records += 1
    c = collections.Counter()
    for x, entry in others(rows):
        c[('w0' if x[1] == '0' else 'w', entry, 'opened' if not x[4].startswith('-') else 'refused', x[9])] += 1
        if x[9] == 'unnamed':
            raced.append((name[len(ROOT):], x[0], x[2], x[4], path(x[5]), path(x[6]), x[9], command(x)))
    total.update(c)
    print('  %s: %s' % (name[len(ROOT):], '; '.join('%s %s %s %s: %d' % (k + (v,)) for k, v in sorted(c.items()))))
print('All %d records: %s' % (records, '; '.join('%s %s %s %s: %d' % (k + (v,)) for k, v in sorted(total.items()))))
print('Rows of another task\'s entry the tracer did not name (type unnamed):')
for r in raced:
    print('  %s: pid %s %s result %s %s -> %s %s | %s' % r)

print('\nPost-R2 base T: callers of another task\'s entries, worker rows, by command (count, entry, outcome)')
with gzip.open(ROOT + 'j10-PostR2/base/opens.tsv.gz', 'rt', encoding='utf-8', errors='surrogateescape') as f:
    rows = rows_of(f)
callers = collections.Counter()
for x, entry in others(rows):
    if x[1] != '0':
        callers[(entry, 'opened' if not x[4].startswith('-') else 'refused ' + x[4], command(x))] += 1
for (entry, outcome, cmd), n in callers.most_common():
    print('  %5d %s %s | %s' % (n, entry, outcome, cmd))

print('\nPost-R2 base T and T1: the 59 delegated copies, rows of another task\'s entries (entry, outcome, type: count; by copy)')
for run in ('base', 'T1'):
    for d in sorted(glob.glob(ROOT + 'j10-PostR2/%s/opens.tsv.copies-*' % run)):
        c = collections.Counter(); where = collections.Counter()
        files = sorted(glob.glob(d + '/*.tsv'))
        for copy in files:
            with open(copy, encoding='utf-8', errors='surrogateescape') as f:
                for x, entry in others(rows_of(f)):
                    c[(entry, 'opened' if not x[4].startswith('-') else 'refused', x[9])] += 1
                    where[command(x)[-70:]] += 1
        print('  %s: %d copies; %s' % (run, len(files), '; '.join('%s %s %s: %d' % (k + (v,)) for k, v in sorted(c.items()))))
        for cmd, n in where.most_common():
            print('     %3d | %s' % (n, cmd))

print('\nPost-R2 base T and T1, worker rows by real path (as Pi2 reads it): every /proc/<n>/... with n not the caller\'s tid,')
print('  split by whether n is a tid of a row with the caller\'s command and whether n made a successful exec with it (its group\'s leader)')
for run in ('base', 'T1'):
    with gzip.open(ROOT + 'j10-PostR2/%s/opens.tsv.gz' % run, 'rt', encoding='utf-8', errors='surrogateescape') as f:
        rows = rows_of(f)
    by_command = collections.defaultdict(set); leaders = collections.defaultdict(set)
    for x in rows:
        by_command[x[7]].add(x[0])
        if x[2].startswith('exec') and not x[4].startswith('-'):
            leaders[x[7]].add(x[0])
    c = collections.Counter()
    for x in rows:
        m = re.match(r'^/proc/(\d+)/(.*)$', path(x[6]))
        if x[1] == '0' or not m or m.group(1) == x[0]:
            continue
        n = m.group(1)
        whose = 'its command\'s leader' if n in leaders[x[7]] else 'another thread of its command' if n in by_command[x[7]] else 'another process'
        c[(whose, m.group(2).split('/')[0], 'opened' if not x[4].startswith('-') else 'refused', x[9])] += 1
    print('  %s:' % run)
    for k, v in sorted(c.items()):
        print('    %5d %s, %s, %s, %s' % ((v,) + k))
