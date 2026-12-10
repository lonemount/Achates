#!/usr/bin/env python3
"""The fourth amendment's sweep of T1's red rows (architect, 2026-10-14).

Reads only the builder's committed T1 data under docs/notes/m5-mutdeep-f2-domain-data/
(stage14-T1-final-classification.log.gz and stage14-T1-opens.tsv.gz) and prints:
  1. every red row in one class of the amendment's J4 table (none left over);
  2. the real store's opens by layout and by process;
  3. the directory opens and checkout files beyond R1, by place and process.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-r4a/classify.py
The toolchain's home is printed as <toolchain-home> (read from $ELAN_HOME, never named here).
"""
import base64, collections, gzip, os, re, sys

DATA = 'docs/notes/m5-mutdeep-f2-domain-data/'
ROOT = 'file://' + os.path.abspath('.') + '/'
STORE = 'file:///cache/achates/'
HOME = os.environ.get('ELAN_HOME', '/nonexistent-toolchain-home').rstrip('/')
TOOLS = 'file://' + HOME + '/'
O_PATH = 0x200000


def red_rows():
    with gzip.open(DATA + 'stage14-T1-final-classification.log.gz', 'rt', errors='replace') as f:
        for line in f:
            p = line.rstrip('\n').split('\t')
            if p[0] == 'RED':
                yield p  # RED, class, pid, worker, call, flags, result, abs-uri, real-uri, command


def who(cmd):
    m = re.search(r"'(Gradle Test Executor \d)'", cmd)
    if m:
        return m.group(1)
    found = re.findall(r'(RunCatalog\.java|NativeDomain|DomainProbe|achates\.[a-z.]+\.[A-Z][A-Za-z]+)', cmd)
    return found[0] if found else 'other process'


def mask(u):
    return u.replace(TOOLS, '<toolchain-home>/').replace(ROOT, '<checkout>/')


def j4(p):
    call, flags, res, u = p[4], int(p[5]), int(p[6]), p[8]
    rel = u[len(ROOT):] if u.startswith(ROOT) else None
    if call.startswith('exec') and res < 0:
        return 'Q8 exec probe along PATH, the checkout\'s bin/' if rel is not None else 'Q7 exec probe along PATH, outside the checkout'
    if flags >= 0 and flags & O_PATH:
        return 'Q3 O_PATH handle'
    if u.startswith(STORE):
        return 'J3 the real store'
    if rel is not None and rel.startswith(('mutation/', 'conformance/cases/', 'frontend/cli/build/install/')):
        return 'Q1 bound by R1 (mutation/, conformance/cases/, the install)'
    if rel is not None and rel.startswith('frontend/cli/src/test/resources/'):
        return 'Q2 a test resource at its source path'
    if u.endswith('/'):
        return 'Q4 a directory opened, ' + ('in the checkout' if rel is not None else 'outside it')
    if rel is not None and (rel.startswith('tests/fixtures/') or rel == 'STATUS.md' or rel.startswith('lean/')):
        return 'Q5 a checkout file main\'s tests read'
    if rel == 'docs/testing.md':
        return 'T1 the plant'
    if rel is not None and rel.startswith('frontend/cli/some/'):
        return 'Q8 a relative probe against the working directory'
    if rel is None and (u.startswith(TOOLS) or u.startswith('file:///home/agent/')):
        return 'Q7 the host: ' + mask('/'.join(u.split('/')[:6]))
    return 'LEFT OVER: ' + mask(u)


def main():
    rows = list(red_rows())
    table = collections.Counter(j4(p) for p in rows)
    print('1. red rows by class (%d in all)' % len(rows))
    for k, v in sorted(table.items()):
        print('%6d  %s' % (v, k))
    left = sum(v for k, v in table.items() if k.startswith('LEFT'))
    print('left over: %d' % left)

    print('\n2. the real store: opens by layout and by process')
    layout, proc, distinct = collections.Counter(), collections.Counter(), set()
    for p in rows:
        if p[8].startswith(STORE):
            part = p[8][len(STORE):].split('/')[0]
            layout[part if part in ('compile', 'extract') else 'top-level <2hex>/<hex>'] += 1
            proc[who(p[9])] += 1
            distinct.add(p[8])
    for k, v in sorted(layout.items()):
        print('%6d  %s' % (v, k))
    for k, v in sorted(proc.items()):
        print('%6d  by %s' % (v, k))
    print('%6d  distinct paths' % len(distinct))

    print('\n3. directory opens and checkout files beyond R1, by place and process')
    places = collections.Counter()
    for p in rows:
        k = j4(p)
        if not (k.startswith('Q4') or k.startswith('Q5')) or p[8].startswith(STORE):
            continue
        u = p[8]
        if u.startswith(ROOT):
            parts = u[len(ROOT):].split('/')
            top = '/'.join(parts[:2]) if parts[0] in ('tests', 'lean', 'frontend', 'build') else parts[0]
            place = '<checkout>/' + top
        else:
            place = mask('/'.join(u.split('/')[:6]))
        places[(place, 'directory' if u.endswith('/') else 'file', who(p[9]))] += 1
    for (place, kind, by), v in sorted(places.items(), key=lambda x: -x[1]):
        print('%6d  %-40s %-9s %s' % (v, place, kind, by))
    return 1 if left else 0


if __name__ == '__main__':
    sys.exit(main())
