#!/usr/bin/env python3
"""M5-mutdeep-f2, the ninth note to the fourth amendment: two traced runs whose rows depend on state the first leaves.

Runs the worktree's install (`fixtures build` of a stand-in root holding FixturesCommandTest's fixture and one more) under
the built tracer (mutation/'s classes, compiled into the scratch as mutation/test-reads.sh compiles them). ACHATES_CACHE is
one fixed path beneath a private scratch in /var/tmp; ACHATES_CACHE_BELOW is unset. The runs:
  A  cold: a new empty store;
  B  cold again: A's store moved aside (a rename), a new empty store at the same path;
  C  warm: B's store left in place (the form of the builder's pair);
  D  cold with two plants after the build: a read of <store>/plant-T3 (never made), and a read of one keyed entry that
     the run made and B's rows never opened read-only;
  S1, S2  each from the same seeded copy (A's end state copied into place);
  P1, P2  an open of /proc/self/ns/net, whose row is a literal holding the kernel's numbers; the process prints its own
          pid and the descriptor the open returned.
Store rows are (call, flags, refused or opened, path beneath the store). Rule F: in a store that was empty at the
run's start, a component that the run made (a successful row names it or a path beneath it) and that the store's listing
after the run does not hold, while its parent is the store's root or is held, is that run's temporary: the outermost
component of the path that the run made and removed. In every row of that run it is replaced by <temporary>; the
components beneath it, and everything else, are kept. Prints only summaries; the scratch is left beneath /var/tmp."""
import os, re, shutil, subprocess, sys, tempfile, time, urllib.parse
from collections import Counter

REPO = os.path.abspath(os.path.join(os.path.dirname(__file__), '..', '..', '..'))
INSTALL = os.path.join(REPO, 'frontend/cli/build/install/achates/bin/achates')
FIXTURE = ("// achates-fixture\n// source: jvm-spec\n// feature: {name}\n// compilers: javac\n// milestone: M1\n"
           "// verdict: ACCEPT\n// evidence: diff+monitor\n\npackage spec;\n\npublic final class {name} {{\n"
           "    static int add(int a, int b) {{ return a + b; }}\n}}\n")
TOKEN = '<temporary>'


def run(cmd, **kw):
    return subprocess.run(cmd, check=True, capture_output=True, text=True, **kw)


def listing(store):
    """Every entry beneath the store, relative, by lstat (links not followed)."""
    found = set()
    for top, dirs, files in os.walk(store, followlinks=False):
        for name in dirs + files:
            found.add(os.path.relpath(os.path.join(top, name), store))
    return found


def rows(record, prefix):
    """Rows of the record whose real path lies beneath prefix: (call, flags, refused|opened, relative path)."""
    out = set()
    with open(record, encoding='utf-8') as f:
        for line in f:
            fields = line.rstrip('\n').split('\t')
            if len(fields) != 10 or not fields[0].isdigit():
                continue
            real = os.fsdecode(urllib.parse.unquote_to_bytes(urllib.parse.urlparse(fields[6]).path)).rstrip('/')
            if real == prefix.rstrip('/') or real.startswith(prefix):
                rel = real[len(prefix):] if real.startswith(prefix) else '.'
                out.add((fields[2], fields[3], 'refused' if int(fields[4]) < 0 else 'opened', rel))
    return out


def temporaries(store_rows, end):
    made = set()
    for call, flags, state, rel in store_rows:
        if state == 'opened' and rel != '.':
            parts = rel.split('/')
            for i in range(len(parts)):
                made.add('/'.join(parts[:i + 1]))
    return {p for p in made if p not in end and ('/' not in p or p.rsplit('/', 1)[0] in end)}


def project(store_rows, temp):
    out = set()
    for call, flags, state, rel in store_rows:
        parts = rel.split('/')
        out.add((call, flags, state, '/'.join(TOKEN if '/'.join(parts[:i + 1]) in temp else parts[i]
                                              for i in range(len(parts)))))
    return out


def groups(rs):
    return sorted(Counter((c, f, s) for c, f, s, _ in rs).items())


def show(title, base, plant):
    removed, added = base - plant, plant - base
    print(f'{title}: base={len(base)} plant={len(plant)} removed={len(removed)} added={len(added)}')
    for (c, f, s), n in groups(removed):
        print(f'  REMOVED {c} {f} {s} {n}')
    for (c, f, s), n in groups(added):
        print(f'  ADDED   {c} {f} {s} {n}')
    return removed, added


def shape(name):
    return re.sub(r'[0-9]+', 'N', name)


def main():
    if not os.access(INSTALL, os.X_OK):
        sys.exit(f'STOP: no install at {INSTALL}')
    scratch = tempfile.mkdtemp(prefix='m5-f2-state.', dir='/var/tmp')
    print(f'scratch {scratch}')
    classes = os.path.join(scratch, 'classes')
    os.mkdir(classes)
    run(['javac', '--enable-preview', '--release', '21', '-d', classes] +
        [os.path.join(REPO, 'mutation', n) for n in
         ('NativeDomain.java', 'NativeTrace.java', 'TraceRecord.java', 'TraceKinds.java', 'TestReads.java')])
    root = os.path.join(scratch, 'root')
    os.makedirs(os.path.join(root, 'tests/fixtures/java/spec'))
    with open(os.path.join(root, 'STATUS.md'), 'w') as f:
        f.write('**Milestone:** M1 (plan)\n')
    for name in ('Arith', 'Other'):
        with open(os.path.join(root, 'tests/fixtures/java/spec', name + '.java'), 'w') as f:
            f.write(FIXTURE.format(name=name))
    store = os.path.join(scratch, 'store')
    work = os.path.join(scratch, 'work')
    os.mkdir(work)
    env = {k: v for k, v in os.environ.items() if k not in ('ACHATES_CACHE_BELOW',)}
    env['ACHATES_CACHE'] = store
    results = {}

    def fresh(previous):
        if os.path.exists(store):
            os.rename(store, store + '.' + previous)
        os.mkdir(store)
        assert listing(store) == set()

    def traced(name, script):
        record = os.path.join(scratch, name + '.tsv')
        start = time.monotonic()
        p = subprocess.run(['java', '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData',
                            '--class-path', classes, 'NativeTrace', '--record', record, '--', '/bin/sh', '-c', script],
                           cwd=work, env=env, capture_output=True, text=True)
        wall = time.monotonic() - start
        if p.returncode != 0:
            print(p.stdout[-2000:], p.stderr[-2000:])
            sys.exit(f'STOP: run {name} exit {p.returncode}')
        end = listing(store)
        with open(os.path.join(scratch, name + '.end'), 'w') as f:
            f.write(''.join(e + '\n' for e in sorted(end)))
        rs = rows(record, store + '/')
        temp = temporaries(rs, end)
        results[name] = (rs, end, temp, p.stdout)
        print(f'run {name}: {wall:.1f} s, store rows {len(rs)}, end entries {len(end)}, temporaries {len(temp)}')
        return rs, end, temp

    build = f'"{INSTALL}" fixtures build --root "{root}" --out "{scratch}/out-$RUN" >/dev/null'
    fresh('none')
    a, a_end, a_temp = traced('A', build.replace('$RUN', 'A'))
    fresh('A')
    b, b_end, b_temp = traced('B', build.replace('$RUN', 'B'))
    c, c_end, c_temp = traced('C', build.replace('$RUN', 'C'))

    print('\n1. Two cold runs, same path, same (empty) state: raw rows')
    show('A vs B raw', a, b)
    print('2. The same, with rule F applied to each run')
    pa, pb = project(a, a_temp), project(b, b_temp)
    show('A vs B projected', pa, pb)
    print('3. Cold then warm (the builder\'s pair): raw rows')
    show('B vs C raw', b, c)
    print('4. The temporaries rule F found, by shape (a check against MemoCache\'s names, not the rule)')
    print('  ', sorted(Counter(shape(t.split('/')[-1]) for t in a_temp | b_temp).items()))
    never = {r[3] for r in a if r[2] == 'refused'} - a_end - a_temp
    print(f'   A: names only refused and absent at the end (kept by F): {len(never)}')
    kept_refused = {r[3] for r in a if r[2] == 'refused'} & a_end
    print(f'   A: refused reads of names present at the end (keyed entries computed after a miss; kept): {len(kept_refused)}')

    # D: cold, the same build, then two plants.
    unread = sorted(e for e in b_end if os.path.isfile(os.path.join(store, e))
                    and ('openat', '0', 'opened', e) not in b)
    if not unread:
        sys.exit('STOP: no keyed entry file of B that B did not open read-only')
    entry = unread[0]
    fresh('BC')
    plant = (build.replace('$RUN', 'D') + f'; cat "{store}/plant-T3" >/dev/null 2>&1; cat "{store}/{entry}" >/dev/null')
    d, d_end, d_temp = traced('D', plant)
    print(f'\n5. A plant run from the same empty state: plant-T3 (never made) and the keyed entry {entry}')
    removed, added = show('B vs D projected', pb, project(d, d_temp))
    for r in sorted(added):
        print('   added', r)
    expected = {('openat', '0', 'refused', 'plant-T3'), ('openat', '0', 'opened', entry)}
    print(f'   added == the plants\' two rows: {added == expected}; removed empty: {not removed}')
    print(f'   the same pair unprojected: ', end='')
    show('B vs D raw', b, d)

    # S1, S2: the same seeded copy for both.
    seed = store + '.A'
    for name in ('S1', 'S2'):
        os.rename(store, store + '.' + ('D' if name == 'S1' else 'S1'))
        shutil.copytree(seed, store, symlinks=True)
        traced(name, build.replace('$RUN', name))
    print('\n6. Two runs from the same seeded copy (A\'s end state): raw rows')
    s1, s2 = results['S1'][0], results['S2'][0]
    show('S1 vs S2 raw', s1, s2)
    print(f'   temporaries: S1 {len(results["S1"][2])}, S2 {len(results["S2"][2])}')

    # P1, P2: a literal holding the kernel's numbers; the shell prints its own pid.
    print('\n7. A row whose real path is a literal holding the kernel\'s numbers')
    lit = {}
    for name in ('P1', 'P2'):
        traced(name, 'python3 -c "import os; fd = os.open(\'/proc/self/ns/net\', os.O_RDONLY); print(os.getpid(), fd)"')
        pid, fd = results[name][3].split()
        lit[name] = (pid, fd, rows(os.path.join(scratch, name + '.tsv'), '/proc/'))
    p1 = {r for r in lit['P1'][2] if r[0] == 'openat'}
    p2 = {r for r in lit['P2'][2] if r[0] == 'openat'}
    show('P1 vs P2 raw (/proc rows)', p1, p2)
    for name in ('P1', 'P2'):
        pid, fd, rs = lit[name]
        rest = {r for r in rs if r[0] == 'openat'}
        mine = {r for r in rest if r[3] == f'{pid}/fd/{fd}'}
        print(f'   {name}: printed pid {pid}, descriptor {fd}; the rows beneath /proc: {len(rest)}; '
              f'the one its printout names: {sorted(mine)}; nothing else: {rest == mine}')
    print('\ndone')


if __name__ == '__main__':
    main()
