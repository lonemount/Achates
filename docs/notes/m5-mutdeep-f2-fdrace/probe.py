#!/usr/bin/env python3
"""M5-mutdeep-f2, the fifteenth note to the fourth amendment (architect, 2026-10-14): a returned descriptor that is
gone (closed, or its number reused) when the tracer reads it at the call's end.

Part A asks the kernel, with no tracer, what an unprivileged tracer could use to read the call's own object or to
stop every task that shares the descriptor table: pidfd_getfd, kcmp, PTRACE_INTERRUPT (and a vfork parent), and
Landlock's scope over a helper's other threads.
Part B runs the head's NativeTrace (mutation/, compiled here) on plant.py.
Part C runs a copy of it with the note's rule Psi1 (a prototype made here by exact replacements, not the builder's
code) on plant.py, on small workloads that have no plant, and judges the plant's records with the head's TraceKinds.
Everything is made beneath one new directory of /var/tmp and removed at the end. No achates command, no Gradle.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-fdrace/probe.py
"""
import ctypes, errno, os, shutil, signal, struct, subprocess, sys, tempfile, time, urllib.parse

libc = ctypes.CDLL(None, use_errno=True)
libc.syscall.restype = ctypes.c_long
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
JAVA, JAVAC = '/opt/java/openjdk/bin/java', '/opt/java/openjdk/bin/javac'
HERE = os.path.dirname(os.path.abspath(__file__))

def name(e):
    return errno.errorcode.get(e, str(e))

def syscall(*args):
    ctypes.set_errno(0)
    result = libc.syscall(*[ctypes.c_long(a) for a in args])
    return result, ctypes.get_errno()

def ptrace(request, pid, addr=0, data=0):
    ctypes.set_errno(0)
    result = libc.ptrace(request, pid, ctypes.c_void_p(addr), ctypes.c_void_p(data))
    return result, ctypes.get_errno()

def identity(fd):
    st = os.fstat(fd)
    return (st.st_dev, st.st_ino)

def part_a_pidfd(scratch):
    out = ['A1: pidfd_getfd(pidfd, 50) from the parent, while the child holds 50 = marker, after it closes 50, and after it'
           ' dup2s /etc/hostname onto 50; and kcmp(KCMP_FILES) of the two processes']
    marker = os.path.join(scratch, 'marker-a1')
    open(marker, 'w').close()
    want = {'marker': identity(os.open(marker, os.O_RDONLY)), 'hostname': identity(os.open('/etc/hostname', os.O_RDONLY))}
    r1, w1 = os.pipe()
    r2, w2 = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.close(r1); os.close(w2)
        fd = os.open(marker, os.O_RDONLY); os.dup2(fd, 50); os.close(fd)
        os.write(w1, b'1'); os.read(r2, 1)
        os.close(50)
        os.write(w1, b'2'); os.read(r2, 1)
        h = os.open('/etc/hostname', os.O_RDONLY); os.dup2(h, 50); os.close(h)
        os.write(w1, b'3'); os.read(r2, 1)
        os._exit(0)
    os.close(w1); os.close(r2)
    pidfd, e = syscall(434, pid, 0)
    out.append('  pidfd_open: %s' % (pidfd if pidfd >= 0 else 'refused ' + name(e)))
    for step, label in ((1, 'held'), (2, 'closed'), (3, 'reused')):
        os.read(r1, 1)
        if pidfd >= 0:
            got, e = syscall(438, pidfd, 50, 0)
            if got < 0:
                out.append('  %s: pidfd_getfd refused %s' % (label, name(e)))
            else:
                ident = identity(got); os.close(got)
                which = [k for k, v in want.items() if v == ident]
                out.append('  %s: pidfd_getfd gives a descriptor naming %s' % (label, which[0] if which else 'another object'))
        if step == 1:
            r, e = syscall(312, os.getpid(), pid, 2, 0, 0)
            out.append('  kcmp(parent, child, KCMP_FILES): %s' % (r if r >= 0 else 'refused ' + name(e)))
            r, e = syscall(312, os.getpid(), os.getpid(), 2, 0, 0)
            out.append('  kcmp(self, self, KCMP_FILES): %s' % (r if r >= 0 else 'refused ' + name(e)))
        os.write(w2, b'x')
    os.waitpid(pid, 0)
    if pidfd >= 0:
        os.close(pidfd)
    return out

TRACEME, CONT, SEIZE, INTERRUPT, SETOPTIONS, GETEVENTMSG = 0, 7, 0x4206, 0x4207, 0x4200, 0x4201
O_TRACEVFORK, WALL, WNOHANG = 4, 0x40000000, 1

def waitpid(pid, flags=0):
    status = ctypes.c_int(0)
    libc.waitpid.restype = ctypes.c_int
    got = libc.waitpid(pid, ctypes.byref(status), flags | WALL)
    return got, status.value

def part_a_interrupt(scratch):
    out = ['A2: PTRACE_INTERRUPT on a tracee attached by PTRACE_TRACEME (as NativeTrace attaches), and on one attached'
           ' by PTRACE_SEIZE']
    pid = os.fork()
    if pid == 0:
        libc.ptrace(TRACEME, 0, None, None)
        os.kill(os.getpid(), signal.SIGSTOP)
        while True:
            time.sleep(1)
    waitpid(pid)
    ptrace(CONT, pid)
    time.sleep(0.05)
    r, e = ptrace(INTERRUPT, pid)
    out.append('  TRACEME tracee, running: PTRACE_INTERRUPT %s' % ('0' if r == 0 else 'refused ' + name(e)))
    os.kill(pid, signal.SIGKILL); waitpid(pid)
    pid = os.fork()
    if pid == 0:
        while True:
            time.sleep(1)
    r, e = ptrace(SEIZE, pid, 0, 0)
    out.append('  PTRACE_SEIZE of a running child: %s' % ('0' if r == 0 else 'refused ' + name(e)))
    r, e = ptrace(INTERRUPT, pid)
    got, st = waitpid(pid)
    out.append('  seized tracee: PTRACE_INTERRUPT %s, then a stop with event %d' % ('0' if r == 0 else 'refused ' + name(e), st >> 16))
    os.kill(pid, signal.SIGKILL); waitpid(pid)

    out.append('A3: a seized thread waiting in vfork for a child that the same tracer holds at a stop: PTRACE_INTERRUPT'
               ' and how long its stop takes to come')
    rd, wr = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.close(wr); os.read(rd, 1)
        child = os.posix_spawn('/usr/bin/true', ['true'], {})
        os.waitpid(child, 0)
        os._exit(0)
    os.close(rd)
    ptrace(SEIZE, pid, 0, O_TRACEVFORK)
    os.write(wr, b'x')
    got, st = waitpid(pid)
    msg = ctypes.c_ulong(0)
    ptrace(GETEVENTMSG, pid, 0, ctypes.addressof(msg))
    grandchild = msg.value
    out.append('  the spawning thread stops with event %d (2 = vfork); the new process %d' % (st >> 16, grandchild))
    ptrace(CONT, pid)
    got, st = waitpid(grandchild)
    out.append('  the new process reports a stop (event %d) and is held there' % (st >> 16))
    r, e = ptrace(INTERRUPT, pid)
    start = time.monotonic(); seen = None
    while time.monotonic() - start < 0.5:
        got, st = waitpid(pid, WNOHANG)
        if got == pid:
            seen = time.monotonic() - start; break
        time.sleep(0.01)
    out.append('  PTRACE_INTERRUPT of the vfork parent: %s; its stop within 0.5 s while the new process is held: %s'
               % ('0' if r == 0 else 'refused ' + name(e), 'yes, %.3f s' % seen if seen is not None else 'no'))
    ptrace(CONT, grandchild)
    start = time.monotonic()
    if seen is None:
        while True:
            got, st = waitpid(-1)
            if got == pid and (st & 0xff) == 0x7f:
                out.append('  after the new process is resumed, the vfork parent stops (event %d) %.3f s later' % (st >> 16, time.monotonic() - start))
                break
            if got == grandchild and (st & 0xff) == 0x7f:
                ptrace(CONT, grandchild)
            if got < 0:
                break
    os.kill(pid, signal.SIGKILL)
    while True:
        got, st = waitpid(-1)
        if got <= 0:
            break
    return out

LANDLOCK = r'''
import ctypes, errno, os, struct, threading
libc = ctypes.CDLL(None, use_errno=True); libc.syscall.restype = ctypes.c_long
attr = ctypes.create_string_buffer(struct.pack('<Q', 1 << 2), 8)
ruleset = libc.syscall(ctypes.c_long(444), attr, ctypes.c_long(8), ctypes.c_long(0))
ready, go, result = threading.Event(), threading.Event(), {}
def other():
    ready.set(); go.wait()
    try: os.close(os.open('/etc/hostname', os.O_RDONLY)); result['other'] = 'opened'
    except OSError as e: result['other'] = errno.errorcode[e.errno]
thread = threading.Thread(target=other); thread.start(); ready.wait()
libc.prctl(38, 1, 0, 0, 0)
restricted = libc.syscall(ctypes.c_long(446), ctypes.c_long(ruleset), ctypes.c_long(0))
try: os.close(os.open('/etc/hostname', os.O_RDONLY)); main = 'opened'
except OSError as e: main = errno.errorcode[e.errno]
go.set(); thread.join()
print('  ruleset %d, landlock_restrict_self %d; the restricting thread opens /etc/hostname: %s; a thread started before it: %s' % (ruleset, restricted, main, result['other']))
'''

def part_a_landlock():
    done = subprocess.run([sys.executable, '-c', LANDLOCK], capture_output=True, text=True)
    return ['A4: Landlock with READ_FILE handled and no rule, restricted by the main thread of a process that already has a second thread',
            done.stdout.rstrip() or ('  failed: ' + done.stderr.strip())]

# Psi1 as a prototype: exact replacements in a copy of the head's NativeTrace.java.
PATCH = [
    ('''    record Walk(Path path,String type,boolean literal) {
        Walk(Path path,String type) { this(path,type,false); }
    }''',
     '''    record Walk(Path path,String type,boolean literal,ObjectStat object) {
        Walk(Path path,String type) { this(path,type,false,null); }
        Walk(Path path,String type,boolean literal) { this(path,type,literal,null); }
    }'''),
    ('''        Walk value=stat(pid,current,!nofollow,false);
        return new Walk(current,foreign ? "unnamed" : literal!=null ? literalType : value.type.equals("link") ? "other" : value.type,literal!=null);''',
     '''        ObjectStat last=object(pid,current,!nofollow,false);
        String lastType=last.error==0 && (last.mode&0170000)==0120000 ? "link" : last.type();
        return new Walk(current,foreign ? "unnamed" : literal!=null ? literalType : lastType.equals("link") ? "other" : lastType,literal!=null,last);'''),
    ('''        String objectType=open.objectType;
''', '''        String objectType=open.objectType; boolean established=true;
'''),
    ('''                ObjectStat object=object(pid,descriptor,true,true); objectType=object.type();
                Link read=link(pid,descriptor,false,open.foreign);
                Walk resolved=read.literal ? new Walk(descriptor,object.literalType(),true) : canonical(pid,read.path,(object.mode&0170000)==0120000,open.foreign);
                real=resolved.path; literal=resolved.literal;
                reached=open.foreign ? "unnamed" : read.literal ? object.literalType() : objectType;
            }
            if((open.call''',
     '''                ObjectStat object=object(pid,descriptor,true,false);
                if(object.error!=0 && object.error!=2) throw unreadable(pid,"stat "+descriptor,object.error);
                Link read=object.error==0 ? link(pid,descriptor,false,open.foreign) : null;
                boolean gone=read==null || read.object.error==2;
                if(!gone && read.object.error!=0) throw unreadable(pid,"stat "+descriptor,read.object.error);
                Walk resolved=gone ? null : read.literal ? new Walk(descriptor,object.literalType(),true) : canonical(pid,read.path,(object.mode&0170000)==0120000,open.foreign);
                ObjectStat entry=open.walk.object();
                boolean own=!gone && object.same(read.object) && (entry!=null && entry.error==0 ? object.same(entry) : resolved.path.equals(open.walk.path()));
                if(own) {
                    objectType=object.type(); real=resolved.path; literal=resolved.literal;
                    reached=open.foreign ? "unnamed" : read.literal ? object.literalType() : objectType;
                } else {
                    System.err.println("PSI\\t"+(gone ? "gone" : "other")+"\\t"+pid+"\\t"+open.call+"\\t"+open.flags+"\\t"+result+"\\t"+open.walk.path()+"\\t"+(resolved==null ? "-" : resolved.path));
                    established=false; real=open.walk.path(); literal=open.walk.literal();
                    reached=gone && !open.walk.type().equals("unnamed") ? "unknown" : "unnamed";
                }
            }
            if(established && (open.call'''),
]

def compile_tracers(scratch, repo):
    out = []
    sources = ['NativeDomain.java', 'NativeTrace.java', 'TraceRecord.java', 'TraceKinds.java']
    head = os.path.join(scratch, 'classes-head')
    done = subprocess.run([JAVAC, '--enable-preview', '--release', '21', '-d', head] + [os.path.join(repo, 'mutation', s) for s in sources],
                          capture_output=True, text=True)
    if done.returncode != 0:
        raise SystemExit('head compile failed: ' + done.stderr)
    src = os.path.join(scratch, 'proto-src')
    os.makedirs(src)
    for s in sources:
        shutil.copy(os.path.join(repo, 'mutation', s), src)
    text = open(os.path.join(src, 'NativeTrace.java')).read()
    for old, new in PATCH:
        if text.count(old) != 1:
            raise SystemExit('prototype replacement does not match the head exactly once: ' + old[:80])
        text = text.replace(old, new)
    open(os.path.join(src, 'NativeTrace.java'), 'w').write(text)
    diff = subprocess.run(['diff', '-u', '--label', 'mutation/NativeTrace.java', '--label', 'prototype/NativeTrace.java',
                           os.path.join(repo, 'mutation/NativeTrace.java'), os.path.join(src, 'NativeTrace.java')],
                          capture_output=True, text=True).stdout
    open(os.path.join(HERE, 'psi1-prototype.diff'), 'w').write(diff)
    proto = os.path.join(scratch, 'classes-proto')
    done = subprocess.run([JAVAC, '--enable-preview', '--release', '21', '-d', proto] + [os.path.join(src, s) for s in sources],
                          capture_output=True, text=True)
    if done.returncode != 0:
        raise SystemExit('prototype compile failed: ' + done.stderr)
    out.append('compiled: the head\'s NativeDomain, NativeTrace, TraceRecord and TraceKinds; the prototype (psi1-prototype.diff, %d lines)' % len(diff.splitlines()))
    return out, head, proto

def trace(classes, scratch, label, target, cwd=None):
    record = os.path.join(scratch, 'traces', label + '.tsv')
    start = time.monotonic()
    done = subprocess.run([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                           'NativeTrace', '--record', record, '--'] + target, capture_output=True, text=True, cwd=cwd or scratch)
    return record, done, time.monotonic() - start

def rows(record):
    result = []
    with open(record, encoding='utf-8') as f:
        lines = f.read().split('\n')
    ended = any(l.startswith('end\t') for l in lines)
    for line in lines[2:]:
        fields = line.split('\t')
        if len(fields) != 10:
            continue
        uri = lambda u: urllib.parse.unquote(urllib.parse.urlparse(u).path)
        result.append({'pid': fields[0], 'call': fields[2], 'flags': int(fields[3]), 'result': int(fields[4]),
                       'path': uri(fields[5]), 'real': uri(fields[6]), 'type': fields[9]})
    return result, ended

def stop_line(done):
    for line in done.stderr.splitlines():
        if line.startswith('STOP'):
            return line.split(' read=')[-1] if ' read=' in line else line[:200]
    return None

def marker_rows(record, marker):
    found, ended = rows(record)
    table = {}
    for r in found:
        if r['path'] == marker and r['call'] in ('open', 'openat', 'openat2', 'creat'):
            key = '%s %s' % ('the marker' if r['real'] == marker else r['real'], r['type'])
            table[key] = table.get(key, 0) + 1
    return table, ended

def part_b(scratch, head):
    out = ['', 'Part B: the head\'s NativeTrace on plant.py (200 opens a run; the marker beneath the scratch)']
    marker = os.path.join(scratch, 'marker')
    open(marker, 'w').close()
    plant = os.path.join(HERE, 'plant.py')
    stops = 0
    for run in range(5):
        record, done, wall = trace(head, scratch, 'head-gone-%d' % run, [sys.executable, '-B', plant, 'gone', marker, '200'])
        table, ended = marker_rows(record, marker)
        stop = stop_line(done)
        stops += stop is not None
        out.append('  B1 gone, run %d: exit %d, end row %s, %s; marker rows %s; %.1f s' % (run, done.returncode, 'yes' if ended else 'no',
                   'stopped at ' + stop if stop else 'no stop', table, wall))
    out.append('  B1: %d of 5 runs stop' % stops)
    for mode in ('file', 'pipe'):
        record, done, wall = trace(head, scratch, 'head-' + mode, [sys.executable, '-B', plant, mode, marker, '200'])
        table, ended = marker_rows(record, marker)
        out.append('  B2 %s: exit %d, end row %s, %s; rows of the marker\'s opens by real path and type: %s; plant says: %s; %.1f s'
                   % (mode, done.returncode, 'yes' if ended else 'no', 'stopped at ' + stop_line(done) if stop_line(done) else 'no stop',
                      table, done.stdout.strip(), wall))
        out.append('    the head\'s TraceKinds on it, %s' % judged(head, scratch, record, marker, 'system,directories'))
    return out, marker

def psi(done):
    return [l.split('\t') for l in done.stderr.splitlines() if l.startswith('PSI\t')]

def judge(classes, scratch, record, allowed):
    for d in ('traces-none', 'shared-none'):
        os.makedirs(os.path.join(scratch, d), exist_ok=True)
    done = subprocess.run([JAVA, '--enable-preview', '--class-path', classes, 'TraceKinds', '--record', record, '--co', os.getcwd(),
                           '--scratch', scratch, '--traces', os.path.join(scratch, 'traces-none'), '--shared', os.path.join(scratch, 'shared-none'),
                           '--jdk', '/opt/java/openjdk', '--allowed', allowed, '--reader', 'any'], capture_output=True, text=True)
    red = [l[len('STOP: trace row '):].split('\t') for l in done.stdout.splitlines() if l.startswith('STOP: trace row ')]
    return done.returncode, red

def judged(classes, scratch, record, marker, allowed):
    """The marker's open rows (by their path column) and how many of them the head's TraceKinds reds, by kind."""
    found, ended = rows(record)
    total = sum(1 for r in found if r['path'] == marker and r['call'] in ('open', 'openat', 'openat2', 'creat'))
    code, red = judge(classes, scratch, record, allowed)
    kinds = {}
    for f in red:
        if len(f) > 4 and urllib.parse.unquote(urllib.parse.urlparse(f[4]).path) == marker:
            kinds[f[0]] = kinds.get(f[0], 0) + 1
    return 'table %s: %d of the marker\'s %d open rows red %s' % (allowed, sum(kinds.values()), total, kinds or '{}')

def part_c(scratch, head, proto, marker, repo):
    out = ['', 'Part C: the prototype of Psi1 (psi1-prototype.diff) on plant.py, each 200 opens']
    plant = os.path.join(HERE, 'plant.py')
    kept = {}
    for mode in ('gone', 'file', 'pipe'):
        for run in range(2):
            record, done, wall = trace(proto, scratch, 'proto-%s-%d' % (mode, run), [sys.executable, '-B', plant, mode, marker, '200'])
            table, ended = marker_rows(record, marker)
            marks = psi(done)
            out.append('  C1 %s, run %d: exit %d, end row %s, %s; marker rows %s; Psi1 rows %d (%s); %.1f s'
                       % (mode, run, done.returncode, 'yes' if ended else 'no', 'stopped at ' + stop_line(done) if stop_line(done) else 'no stop',
                          table, len(marks), ', '.join(sorted(set(m[1] for m in marks))) or 'none', wall))
            kept.setdefault(mode, record)
    out.append('  C2: the head\'s TraceKinds on the first record of each mode (the marker\'s place: scratch)')
    for mode in ('gone', 'file', 'pipe'):
        for allowed in ('scratch,system,directories', 'scratch,system', 'system,directories'):
            out.append('    %s, %s' % (mode, judged(head, scratch, kept[mode], marker, allowed)))
    out.append('  C3: workloads with no plant, under the prototype: successful descriptor rows and Psi1 rows')
    hello = os.path.join(scratch, 'Hello.java')
    open(hello, 'w').write('class Hello { public static void main(String[] a) { System.out.println(a.length); } }\n')
    store = os.path.join(scratch, 'store'); os.makedirs(store)
    domain_scratch = os.path.join(scratch, 'domain'); os.makedirs(domain_scratch)
    workloads = [
        ('java -version', [JAVA, '-version']),
        ('javac', [JAVAC, '-d', os.path.join(scratch, 'hello'), hello]),
        ('bash', ['/usr/bin/bash', '-c', 'cat /proc/self/stat >/dev/null; ls / >/dev/null; exec 3</dev/null; cat /dev/fd/3; cat <(echo x) >/dev/null; : > %s/created' % scratch]),
        ('git status', ['/usr/bin/git', '--no-optional-locks', '-C', repo, 'status', '--porcelain']),
        ('ptmx', [sys.executable, '-c', 'import os; os.close(os.open("/dev/ptmx", os.O_RDWR|os.O_NOCTTY))']),
    ] + [('domain helper, run %d' % i, [JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', head,
                                        'NativeDomain', '--scratch', domain_scratch, '--store', store, '--deny-read', store, '--', '/usr/bin/true']) for i in range(3)]
    for label, target in workloads:
        record, done, wall = trace(proto, scratch, 'proto-' + label.replace(' ', '-').replace(',', ''), target)
        found, ended = rows(record)
        ok = sum(1 for r in found if r['call'] in ('open', 'openat', 'openat2', 'creat') and r['result'] >= 0)
        marks = psi(done)
        out.append('    %s: exit %d, end row %s, %d successful descriptor rows, Psi1 rows %d%s; %.1f s'
                   % (label, done.returncode, 'yes' if ended else 'no', ok, len(marks),
                      (' (' + '; '.join('%s %s %s' % (m[1], m[6], m[7]) for m in marks) + ')') if marks else '', wall))
    return out

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    started = time.monotonic()
    scratch = os.path.realpath(tempfile.mkdtemp(prefix='m5-f2-fdrace-', dir='/var/tmp'))
    os.makedirs(os.path.join(scratch, 'traces'))
    out = ['probe: %s, kernel %s, %d CPUs, load %s, Yama %s' % (repo, os.uname().release, len(os.sched_getaffinity(0)),
           open('/proc/loadavg').read().split()[0], open('/proc/sys/kernel/yama/ptrace_scope').read().strip()), '', 'Part A: the kernel, no tracer']
    try:
        out += part_a_pidfd(scratch)
        out += part_a_interrupt(scratch)
        out += part_a_landlock()
        compiled, head, proto = compile_tracers(scratch, repo)
        out += [''] + compiled
        part, marker = part_b(scratch, head)
        out += part
        out += part_c(scratch, head, proto, marker, repo)
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('probe wall %.1f s; scratch removed' % (time.monotonic() - started))
    print('\n'.join(out))

if __name__ == '__main__':
    main()
