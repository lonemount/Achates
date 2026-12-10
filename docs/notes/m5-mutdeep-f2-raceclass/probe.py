#!/usr/bin/env python3
"""M5-mutdeep-f2, the eighteenth note to the fourth amendment (architect, 2026-10-15): a case whose pass requires a
race to happen, against the same case with the order forced by holding its own tracer.

Two copies of mutation/'s tracer sources are compiled beneath one new directory of /var/tmp:
  head  the branch head's sources (Psi1 to Psi3 built);
  pre   the sources at b7479e50, before Psi: the strict lookup of a returned descriptor (the fifteenth note's B1),
        and no identity check (its B2). It stands for the reviewer's plants "the strict lookup restored" and
        "Psi1's identity removed".
held.py (beside this file) opens a FIFO once; its second thread closes the returned descriptor, or dup2s another
file or a pipe onto its number, once /proc/self/fd/<k> names the FIFO.
  held  (H1's (c3) choreography) the driver waits until the opening thread is in the open's body (state S, its
        syscall line 257), stops the tracer (SIGSTOP, every task in T), opens the FIFO for reading so the open
        completes at an exit stop the tracer has not received, waits for the second thread's "acted" line, checks
        the opening thread is at a stop (t) still in 257, then continues the tracer (SIGCONT). No kill.
  free  the same, the tracer never held: the reader comes as soon as the opening thread is in the body.
  nested  held, with the stand-in under a delegating tracer beneath an owner the driver starts and holds (D1 to D3):
        the delegated record must hold the owner's row.
Part A: held under head, each mode 5 runs. Part B: nested under head, gone, 3 runs. Part C: held under pre, each
mode 2 runs. Part D: free under head, each mode 5 runs.
No achates command, no Gradle. The scratch is removed at the end.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-raceclass/probe.py
"""
import os, re, select, shutil, signal, subprocess, sys, tempfile, time, urllib.parse

JAVA, JAVAC = '/opt/java/openjdk/bin/java', '/opt/java/openjdk/bin/javac'
HERE = os.path.dirname(os.path.abspath(__file__))
HELD = os.path.join(HERE, 'held.py')
SOURCES = ['NativeDomain.java', 'NativeTrace.java', 'NativeTraceProbe.java', 'TraceRecord.java', 'TraceKinds.java', 'TestReads.java']
PRE = 'b7479e50'
LIMIT = 60.0

def compile_sources(repo, scratch, name, revision):
    src = os.path.join(scratch, 'src-' + name)
    os.makedirs(src)
    for s in SOURCES:
        if revision is None:
            shutil.copy(os.path.join(repo, 'mutation', s), os.path.join(src, s))
        else:
            text = subprocess.run(['git', 'show', '%s:mutation/%s' % (revision, s)], cwd=repo, capture_output=True, check=True).stdout
            open(os.path.join(src, s), 'wb').write(text)
    classes = os.path.join(scratch, 'classes-' + name)
    os.makedirs(classes)
    done = subprocess.run([JAVAC, '--enable-preview', '--release', '21', '-d', classes] + [os.path.join(src, s) for s in SOURCES],
                          capture_output=True, text=True)
    if done.returncode != 0:
        raise SystemExit('compile failed for %s: %s' % (name, done.stderr))
    return classes

def tracer(classes, record):
    return [JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
            'NativeTrace', '--record', record, '--']

def state(tid):
    text = open('/proc/%d/stat' % tid).read()
    return text[text.rindex(')') + 2]

def syscall(tid):
    return open('/proc/%d/syscall' % tid).read().split()

def held_tracer(pid):
    os.kill(pid, signal.SIGSTOP)
    start = time.monotonic()
    while time.monotonic() - start < LIMIT:
        tasks = os.listdir('/proc/%d/task' % pid)
        if tasks and all(state(int(t)) == 'T' for t in tasks):
            return
    raise RuntimeError('tracer not held within the limit')

def line(process, start):
    while time.monotonic() - start < LIMIT:
        ready, _, _ = select.select([process.stdout], [], [], 1.0)
        if ready:
            return process.stdout.readline().decode()
    raise RuntimeError('no line within the limit')

def rows(record, fifo):
    found, end = [], False
    if not os.path.exists(record):
        return found, end
    for text in open(record, encoding='utf-8', errors='surrogateescape').read().split('\n'):
        if text.startswith('end\t'):
            end = True
        fields = text.split('\t')
        if len(fields) != 10 or not fields[0].isdigit():
            continue
        path = urllib.parse.unquote(urllib.parse.urlparse(fields[5]).path, errors='surrogateescape')
        real = urllib.parse.unquote(urllib.parse.urlparse(fields[6]).path, errors='surrogateescape')
        if path == fifo:
            found.append((fields[2], int(fields[3]), int(fields[4]), real, fields[9]))
    return found, end

def run(classes, scratch, label, mode, how):
    d = os.path.join(scratch, label)
    os.makedirs(d)
    fifo, other, record = os.path.join(d, 'fifo'), os.path.join(d, 'other'), os.path.join(d, 'trace')
    os.mkfifo(fifo)
    open(other, 'w').write('other bytes\n')
    command = tracer(classes, record) + ['/usr/bin/python3', '-B', HELD, mode, fifo, other]
    inner = None
    if how == 'nested':
        inner = record
        record = os.path.join(d, 'owner')
        command = tracer(classes, record) + command
    start = time.monotonic()
    process = subprocess.Popen(command, cwd=d, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    reader, notes = None, []
    try:
        words = line(process, start).split()
        if not words or words[0] != 'ready':
            raise RuntimeError('no ready line: %r' % words)
        tid, k = int(words[2]), int(words[3])
        process.stdin.write(b'\n'); process.stdin.flush()
        while True:
            if time.monotonic() - start > LIMIT:
                raise RuntimeError('open never reached its body')
            if state(tid) == 'S' and syscall(tid)[0] == '257':
                break
        if how != 'free':
            held_tracer(process.pid)
        reader = os.open(fifo, os.O_RDONLY | os.O_NONBLOCK)
        acted = line(process, start).strip()
        if how != 'free':
            at = (state(tid), syscall(tid)[0])
            notes.append('at the act: state %s, syscall %s' % at)
            if at != ('t', '257'):
                raise RuntimeError('wrong stop at the act: %s %s' % at)
            os.kill(process.pid, signal.SIGCONT)
        out, err = process.communicate(timeout=LIMIT)
    except Exception as e:
        os.kill(process.pid, signal.SIGCONT)
        process.kill(); out, err = process.communicate()
        notes.append('driver: %s' % e)
        acted = ''
    finally:
        if reader is not None:
            os.close(reader)
    wall = time.monotonic() - start
    found, end = rows(record, fifo)
    stop = next((l for l in err.decode(errors='replace').splitlines() if 'STOP' in l), None)
    result = {'exit': process.returncode, 'end': end, 'rows': found, 'stop': stop, 'acted': acted, 'notes': notes, 'wall': wall}
    if inner is not None:
        result['inner'] = rows(inner, fifo)
    return result, d

def show(result, root, k_expected=None):
    rows_text = '; '.join('%s flags %d result %d real %s %s' % (c, f, r, re.sub(r'/proc/\d+', '/proc/<n>', real.replace(root, '<root>')), t) for c, f, r, real, t in result['rows'])
    text = 'exit %s, end row %s, %d row(s) of the FIFO: %s' % (result['exit'], 'yes' if result['end'] else 'no', len(result['rows']), rows_text or '-')
    if 'inner' in result:
        inner_rows, inner_end = result['inner']
        text += ' | delegated record: end row %s, rows %s' % ('yes' if inner_end else 'no', '; '.join('%s result %d %s' % (c, r, t) for c, f, r, real, t in inner_rows) or '-')
    if result['stop']:
        stop = result['stop'].replace(root, '<root>').replace(HERE, '<here>')
        cut = stop.find(' read=')
        text += ' | ' + re.sub(r'pid=\d+', 'pid=<n>', stop[:stop.find(' command=')] if ' command=' in stop else stop[:80]) + (' ...' + re.sub(r'/proc/\d+', '/proc/<n>', stop[cut:cut + 90]) if cut >= 0 else '')
    if result['notes']:
        text += ' | ' + '; '.join(result['notes'])
    return text + ' (%.1f s)' % result['wall']

def main():
    repo = os.getcwd()
    if not os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')):
        raise SystemExit('run from the worktree root')
    begin = time.monotonic()
    scratch = os.path.realpath(tempfile.mkdtemp(prefix='m5-f2-raceclass-', dir='/var/tmp'))
    out = []
    try:
        head = compile_sources(repo, scratch, 'head', None)
        pre = compile_sources(repo, scratch, 'pre', PRE)
        head_rev = subprocess.run(['git', 'rev-parse', '--short=8', 'HEAD'], cwd=repo, capture_output=True, text=True).stdout.strip()
        out.append('compiled: head (%s) and pre (%s), each %s' % (head_rev, PRE, ', '.join(SOURCES)))
        parts = [('A', 'held, head', head, 'held', ['gone', 'file', 'pipe'], 5),
                 ('B', 'nested and held, head', head, 'nested', ['gone'], 3),
                 ('C', 'held, pre', pre, 'held', ['gone', 'file', 'pipe'], 2),
                 ('D', 'free, head', head, 'free', ['gone', 'file', 'pipe'], 5)]
        for part, title, classes, how, modes, count in parts:
            out.append('')
            out.append('Part %s: %s' % (part, title))
            for mode in modes:
                tally = {}
                for i in range(count):
                    result, d = run(classes, scratch, '%s-%s-%d' % (part, mode, i), mode, how)
                    out.append('  %s %d: %s' % (mode, i + 1, show(result, d)))
                    key = ','.join(t for _, _, _, _, t in result['rows']) or ('stop' if result['stop'] else 'none')
                    tally[key] = tally.get(key, 0) + 1
                out.append('  %s: %s' % (mode, ', '.join('%s %d of %d' % (k, v, count) for k, v in sorted(tally.items()))))
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('probe wall %.1f s; scratch removed' % (time.monotonic() - begin))
    text = '\n'.join(out) + '\n'
    open(os.path.join(HERE, 'probe.out'), 'w').write(text)
    sys.stdout.write(text)

if __name__ == '__main__':
    main()
