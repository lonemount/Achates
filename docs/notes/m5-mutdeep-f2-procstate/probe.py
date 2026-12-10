#!/usr/bin/env python3
"""M5-mutdeep-f2, the twelfth note to the fourth amendment (architect, 2026-10-14): a traced process that reads the
/proc entries of another process, which may exit, be reaped or have its number reused between the name's resolution
and the tracer's readings.

Part A reads the kernel directly (no tracer). A child P is started; the probe opens P's entries (stat, status, environ,
cmdline, its directory, its task directory) and the entries that reach other objects (root, cwd, fd/<n>, exe, ns/net,
mem, map_files), and prints for each descriptor the string readlink gives, the object stat-with-follow reaches (its
file system: the probe's procfs by st_dev, or another) and what stat of the string reaches. Then P is killed and
reaped, and the same readings are made on the held descriptors, with a reopen through /proc/self/fd/<n>, a read, a
lookup beneath a held directory and a listing. Then a thread of the probe's own, a zombie, and whether this container
lets a process choose the number of the next one (pid reuse on demand).
Part B runs the branch's NativeTrace alone (mutation/NativeTrace.java and NativeDomain.java at HEAD, compiled here) on
a Python stand-in, once per member, and prints the rows the stand-in's calls produced between two marker opens.
Part C runs HEAD's two judges, TestReads.kind (T) and TraceKinds.kind (item 14), on each of those rows, through a
small harness compiled with mutation/TestReads.java, TraceKinds.java, TraceRecord.java and NativeDomain.java.
Everything is made beneath one new directory of /var/tmp and removed at the end. Nothing in the checkout is written:
the one checkout file the probe opens (docs/testing.md) is opened read-only, through another process's cwd and root.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-procstate/probe.py
"""
import ctypes, errno, os, shutil, signal, stat, subprocess, sys, tempfile, threading, time, urllib.parse

libc = ctypes.CDLL(None, use_errno=True)
libc.syscall.restype = ctypes.c_long
JAVA = '/opt/java/openjdk/bin/java'
JAVAC = '/opt/java/openjdk/bin/javac'

def name(e):
    return errno.errorcode.get(e, str(e))

def try_(f):
    try:
        return f(), None
    except OSError as e:
        return None, name(e.errno)

def statfs_type(path):
    buf = ctypes.create_string_buffer(120)
    if libc.statfs(path.encode(), buf) != 0:
        return 'statfs ' + name(ctypes.get_errno())
    return hex(int.from_bytes(buf.raw[0:8], 'little'))

PROC = os.stat('/proc')

def fs(obj):
    if obj.st_dev == PROC.st_dev:
        return 'procfs'
    return 'dev %d:%d' % (os.major(obj.st_dev), os.minor(obj.st_dev))

def describe(fd):
    link = '/proc/self/fd/%d' % fd
    text, e = try_(lambda: os.readlink(link))
    obj, e2 = try_(lambda: os.stat(link))
    out = 'readlink %s' % (repr(text) if e is None else e)
    if e2:
        return out + ', follow ' + e2, None
    out += ', object on %s (%s)' % (fs(obj), 'directory' if stat.S_ISDIR(obj.st_mode) else 'regular' if stat.S_ISREG(obj.st_mode)
                                     else 'fifo' if stat.S_ISFIFO(obj.st_mode) else 'mode %o' % stat.S_IFMT(obj.st_mode))
    if text is not None and text.startswith('/'):
        seen, e3 = try_(lambda: os.stat(text))
        out += ', stat of the string: ' + (e3 if e3 else 'the same object' if (seen.st_dev, seen.st_ino) == (obj.st_dev, obj.st_ino) else 'another object')
    elif text is not None:
        out += ', the string is not absolute'
    return out, obj

def child(setup):
    """A child that runs setup() and waits; returns (pid, the read end it signals on)."""
    r, w = os.pipe()
    pid = os.fork()
    if pid == 0:
        try:
            os.close(r); os.dup2(w, 100); os.close(w)
            setup()
            os.write(100, b'x')
            while True:
                signal.pause()
        finally:
            os._exit(1)
    os.close(w)
    assert os.read(r, 1) == b'x'
    os.close(r)
    return pid

def reap(pid):
    os.kill(pid, signal.SIGKILL)
    os.waitpid(pid, 0)

def part_a(scratch, repo):
    out = ['Part A: the kernel, read directly',
           '  the probe\'s /proc: inode %d, statfs type %s (procfs is 0x9fa0)' % (PROC.st_ino, statfs_type('/proc'))]
    secret = os.path.join(scratch, 'secret'); open(secret, 'w').write('bytes of a file')
    q = child(lambda: None)
    def setup():
        os.chdir(repo)
        os.dup2(os.open(secret, os.O_RDONLY), 3)
        rr, ww = os.pipe(); os.dup2(rr, 4)
        os.dup2(os.open('/proc/%d/environ' % q, os.O_RDONLY), 5)
        os.dup2(os.open('/proc/%d/stat' % q, os.O_RDONLY), 6)
    p = child(setup)
    entries = [('stat', 'stat', os.O_RDONLY), ('status', 'status', os.O_RDONLY), ('environ', 'environ', os.O_RDONLY),
               ('cmdline', 'cmdline', os.O_RDONLY), ('mem', 'mem', os.O_RDONLY), ('maps', 'maps', os.O_RDONLY),
               ('its directory', '', os.O_RDONLY | os.O_DIRECTORY), ('task', 'task', os.O_RDONLY | os.O_DIRECTORY),
               ('task/<tid>/stat', 'task/%d/stat' % p, os.O_RDONLY),
               ('root/<checkout>/docs/testing.md', 'root' + os.path.join(repo, 'docs/testing.md'), os.O_RDONLY),
               ('cwd/docs/testing.md', 'cwd/docs/testing.md', os.O_RDONLY), ('fd/3 (a file of the scratch)', 'fd/3', os.O_RDONLY),
               ('fd/4 (a pipe)', 'fd/4', os.O_RDONLY | os.O_NONBLOCK), ('fd/5 (Q\'s environ)', 'fd/5', os.O_RDONLY),
               ('fd/6 (Q\'s stat)', 'fd/6', os.O_RDONLY), ('exe', 'exe', os.O_RDONLY), ('ns/net', 'ns/net', os.O_RDONLY),
               ('cwd (the directory)', 'cwd', os.O_RDONLY | os.O_DIRECTORY)]
    held = []
    out.append('  A1. P = a child of the probe (cwd the checkout, fd 3 a scratch file, fd 4 a pipe, fd 5 and 6 another child Q\'s environ and stat), alive:')
    for label, rest, flags in entries:
        path = '/proc/%d/%s' % (p, rest) if rest else '/proc/%d' % p
        fd, e = try_(lambda: os.open(path, flags))
        if e:
            out.append('    %-34s open refused %s' % (label, e)); continue
        text, obj = describe(fd)
        held.append((label, fd, obj))
        out.append('    %-34s %s' % (label, text))
    mf, e = try_(lambda: os.listdir('/proc/%d/map_files' % p))
    out.append('    %-34s %s' % ('map_files (listed)', e if e else '%d entries' % len(mf)))
    if mf:
        x, e = try_(lambda: os.open('/proc/%d/map_files/%s' % (p, mf[0]), os.O_RDONLY))
        out.append('    %-34s %s' % ('map_files/<range> (opened)', e if e else describe(x)[0]))
    reap(p)
    out.append('  A2. P killed and reaped; the same descriptors, still held:')
    for label, fd, before in held:
        text, obj = describe(fd)
        same = obj is not None and before is not None and (obj.st_dev, obj.st_ino) == (before.st_dev, before.st_ino)
        new, e = try_(lambda: os.open('/proc/self/fd/%d' % fd, os.O_RDONLY | os.O_NONBLOCK | (os.O_DIRECTORY if before and stat.S_ISDIR(before.st_mode) else 0)))
        reopened = 'reopen through /proc/self/fd refused ' + e if e else 'reopen ok (%s)' % describe(new)[0].split(',')[1].strip()
        if new is not None:
            os.close(new)
        extra = ''
        if before is not None and stat.S_ISREG(before.st_mode) and before.st_dev == PROC.st_dev:
            data, e = try_(lambda: os.pread(fd, 64, 0))
            extra = ', read ' + (e if e else '%d bytes' % len(data))
        if label == 'its directory':
            x, e = try_(lambda: os.open('stat', os.O_RDONLY, dir_fd=fd))
            extra = ', openat(it, "stat") ' + (e if e else 'ok')
        if label == 'task':
            x, e = try_(lambda: os.listdir(fd))
            extra = ', listing ' + (e if e else '%d entries' % len(x))
        out.append('    %-34s %s; object %s; %s%s' % (label, text, 'unchanged' if same else 'CHANGED', reopened, extra))
    # a thread of the probe's own
    ready, done = threading.Event(), threading.Event()
    tid = []
    def body():
        tid.append(threading.get_native_id()); ready.set(); done.wait()
    t = threading.Thread(target=body); t.start(); ready.wait()
    a = os.open('/proc/self/task/%d/stat' % tid[0], os.O_RDONLY)
    b = os.open('/proc/%d/stat' % tid[0], os.O_RDONLY)
    before_a, before_b = describe(a)[0], describe(b)[0]
    done.set(); t.join(); time.sleep(0.05)
    out.append('  A3. a thread T of the probe; /proc/self/task/<T>/stat and /proc/<T>/stat, before and after T ends:')
    out.append('    task/<T>/stat alive: ' + before_a)
    out.append('    task/<T>/stat ended: ' + describe(a)[0])
    out.append('    <T>/stat alive:      ' + before_b)
    out.append('    <T>/stat ended:      ' + describe(b)[0])
    # a zombie: exited, not reaped
    z = os.fork()
    if z == 0:
        os._exit(0)
    time.sleep(0.1)
    fd, e = try_(lambda: os.open('/proc/%d/stat' % z, os.O_RDONLY))
    out.append('  A4. a child exited and not yet reaped (a zombie): open of its stat %s%s' % (e if e else 'ok; ', '' if e else describe(fd)[0]))
    state = open('/proc/%d/stat' % z).read().split(')')[1].split()[0] if not e else '?'
    os.waitpid(z, 0)
    out.append('    its state field %s; after the reap: %s' % (state, describe(fd)[0] if fd is not None else ''))
    # can a process choose the next number?
    w, e = try_(lambda: open('/proc/sys/kernel/ns_last_pid', 'w').write('1000'))
    out.append('  A5. pid reuse on demand: write of /proc/sys/kernel/ns_last_pid %s' % ('ok' if e is None else 'refused ' + e))
    args = (ctypes.c_uint64 * 11)(0x00000000, 0, 0, 0, signal.SIGCHLD, 0, 0, 0, 0, 0, 0)
    tids = (ctypes.c_int * 1)(os.getpid() + 7)
    args[8] = ctypes.cast(tids, ctypes.c_void_p).value; args[9] = 1
    r = libc.syscall(435, ctypes.byref(args), 88)
    if r == 0:
        os._exit(0)
    if r > 0:
        os.waitpid(r, 0)
    out.append('    clone3 with set_tid: %s' % ('ok' if r > 0 else 'refused ' + name(ctypes.get_errno())))
    reap(q)
    return out

STAND_IN = r'''
import os, signal, sys, threading, time
mode, scratch, repo = sys.argv[1], sys.argv[2], sys.argv[3]
def marker(word):
    try: os.open(os.path.join(scratch, word + '-' + mode), os.O_RDONLY)
    except OSError: pass
def child(setup):
    r, w = os.pipe()
    pid = os.fork()
    if pid == 0:
        try:
            os.close(r); os.dup2(w, 100); os.close(w); setup(); os.write(100, b'x')
            while True: signal.pause()
        finally: os._exit(1)
    os.close(w); assert os.read(r, 1) == b'x'; os.close(r)
    return pid
def reap(pid):
    os.kill(pid, signal.SIGKILL); os.waitpid(pid, 0)
def attempt(f):
    try: return f()
    except OSError: return None
secret = os.path.join(scratch, 'secret'); open(secret, 'w').write('bytes of a file')
q = child(lambda: None)
def setup():
    os.chdir(repo)
    os.dup2(os.open(secret, os.O_RDONLY), 3)
    rr, ww = os.pipe(); os.dup2(rr, 4)
    os.dup2(os.open('/proc/%d/environ' % q, os.O_RDONLY), 5)
    os.dup2(os.open('/proc/%d/stat' % q, os.O_RDONLY), 6)
p = child(setup)
P = '/proc/%d/' % p
open(os.path.join(scratch, 'pids'), 'w').write('%d %d %d' % (os.getpid(), p, q))
if mode == 'live':
    marker('begin')
    for rest in ('stat', 'status', 'environ', 'cmdline', 'task/%d/stat' % p):
        attempt(lambda: os.open(P + rest, os.O_RDONLY))
    attempt(lambda: os.listdir(os.open(P + 'task', os.O_RDONLY | os.O_DIRECTORY)))
    marker('end')
elif mode == 'reaped':
    s = os.open(P + 'stat', os.O_RDONLY); e = os.open(P + 'environ', os.O_RDONLY)
    d = os.open(P[:-1], os.O_RDONLY | os.O_DIRECTORY); t = os.open(P + 'task', os.O_RDONLY | os.O_DIRECTORY)
    reap(p)
    marker('begin')
    attempt(lambda: os.open('/proc/self/fd/%d' % s, os.O_RDONLY))
    attempt(lambda: os.open('/proc/self/fd/%d' % e, os.O_RDONLY))
    attempt(lambda: os.listdir(t))
    attempt(lambda: os.open('stat', os.O_RDONLY, dir_fd=d))
    attempt(lambda: os.open(P + 'stat', os.O_RDONLY))
    marker('end')
elif mode == 'thread':
    ready, done, tid = threading.Event(), threading.Event(), []
    def body():
        tid.append(threading.get_native_id()); ready.set(); done.wait()
    th = threading.Thread(target=body); th.start(); ready.wait()
    a = os.open('/proc/self/task/%d/stat' % tid[0], os.O_RDONLY)
    done.set(); th.join(); time.sleep(0.05)
    marker('begin')
    attempt(lambda: os.open('/proc/self/fd/%d' % a, os.O_RDONLY))
    marker('end')
elif mode == 'reach':
    marker('begin')
    for rest in ('root' + os.path.join(repo, 'docs/testing.md'), 'cwd/docs/testing.md', 'fd/3', 'fd/4', 'fd/5', 'fd/6', 'exe', 'environ', 'cmdline', 'mem', 'ns/net'):
        attempt(lambda: os.open(P + rest, os.O_RDONLY | os.O_NONBLOCK))
    attempt(lambda: os.open(P + 'cwd/docs/no-such-file', os.O_RDONLY))
    marker('end')
elif mode == 'reach-reaped':
    c = os.open(P + 'cwd/docs/testing.md', os.O_RDONLY); r = os.open(P + 'root' + os.path.join(repo, 'docs/testing.md'), os.O_RDONLY)
    f = os.open(P + 'fd/3', os.O_RDONLY); x = os.open(P + 'fd/5', os.O_RDONLY)
    reap(p)
    marker('begin')
    for fd in (c, r, f, x):
        attempt(lambda: os.open('/proc/self/fd/%d' % fd, os.O_RDONLY))
    attempt(lambda: os.open(P + 'cwd/docs/testing.md', os.O_RDONLY))
    marker('end')
for pid in (p, q):
    attempt(lambda: reap(pid))
'''

HARNESS = r'''
import java.nio.file.*;
import java.util.*;
public class Judge {
    public static void main(String[] a) throws Exception {
        Path record=Path.of(a[0]), checkout=Path.of(a[1]).toRealPath(), scratch=Path.of(a[2]).toRealPath();
        var model=new TestReads.Model(Map.of(":frontend:cli:test",Set.of(),":frontend:cli:gateTest",Set.of()),
                Map.of(":frontend:cli:test",Set.of(),":frontend:cli:gateTest",Set.of()),Map.of());
        var config=new TraceKinds.Config(checkout,scratch,scratch.resolve("traces"),Path.of("/nonexistent-shared"),Path.of("/opt/java/openjdk"),null,
                List.of(),List.of(),List.of(),Set.of(),List.of(),List.of(),Set.of("system","jdk","tmp","scratch","other"),"any");
        Set<String> listings=new HashSet<>(); var rows=TraceRecord.read(record);
        for (var row:rows) if(row.call().startsWith("getdents")) listings.add(row.pid()+"\t"+row.real());
        int i=0;
        for (var row:rows) {
            String t=TestReads.kind(row,model,checkout,Path.of("/opt/java/openjdk"),Path.of("/nonexistent-toolchain"),Path.of("/nonexistent-gradle"),
                    List.of(Path.of("/nonexistent-store")),Path.of("/nonexistent-T-scratch"),listings.contains(row.pid()+"\t"+row.real()));
            System.out.println(i++ +"\t"+t+"\t"+TraceKinds.kind(row,config));
        }
    }
}
'''

def rows_of(record):
    lines = open(record, encoding='utf-8', errors='surrogateescape').read().splitlines() if os.path.exists(record) else []
    return [l.split('\t') for l in lines if len(l.split('\t')) == 10 and not l.startswith('trace/')]

def between(rows, scratch, mode):
    begin = 'file://' + urllib.parse.quote(os.path.join(scratch, 'begin-' + mode))
    end = 'file://' + urllib.parse.quote(os.path.join(scratch, 'end-' + mode))
    out, pid, inside = [], None, False
    for i, r in enumerate(rows):
        if r[5] == begin:
            pid, inside = r[0], True; continue
        if inside and r[5] == end and r[0] == pid:
            inside = False; continue
        if inside and r[0] == pid:
            out.append((i, r))
    return out

def show(uri, scratch, repo, pids):
    s = urllib.parse.unquote(uri[len('file://'):])
    s = s.replace(scratch, '<scratch>').replace(repo, '<checkout>')
    for label, pid in pids:
        s = s.replace('/proc/%s/' % pid, '/proc/<%s>/' % label)
        if s == '/proc/%s' % pid:
            s = '/proc/<%s>' % label
    return s

def part_b_c(scratch, repo):
    head = subprocess.run(['git', 'rev-parse', '--short', 'HEAD'], capture_output=True, text=True, cwd=repo).stdout.strip()
    out = ['', 'Part B and C: the branch\'s NativeTrace at %s, alone, on a Python stand-in; each row: call, result, abs path -> real path, type; then' % head,
           '  T\'s class (TestReads.kind) and item 14\'s kind (TraceKinds.kind) at HEAD. <P> is the stand-in\'s child, <Q> its other child, <S> the stand-in.']
    classes = os.path.join(scratch, 'classes'); os.mkdir(classes)
    judge = os.path.join(scratch, 'judge'); os.mkdir(judge); open(os.path.join(judge, 'Judge.java'), 'w').write(HARNESS)
    empty = os.path.join(scratch, 'empty'); os.mkdir(empty)
    subprocess.run([JAVAC, '--enable-preview', '--release', '21', '--class-path', empty, '--source-path', empty, '-d', classes,
                    os.path.join(repo, 'mutation/NativeDomain.java'), os.path.join(repo, 'mutation/NativeTrace.java'), os.path.join(repo, 'mutation/TraceRecord.java'),
                    os.path.join(repo, 'mutation/TestReads.java'), os.path.join(repo, 'mutation/TraceKinds.java'), os.path.join(judge, 'Judge.java')],
                   check=True, capture_output=True, cwd=scratch)
    stand_in = os.path.join(scratch, 'stand_in.py'); open(stand_in, 'w').write(STAND_IN)
    for mode in ('live', 'reaped', 'thread', 'reach', 'reach-reaped'):
        work = os.path.join(scratch, 'b-' + mode); os.mkdir(work)
        record = os.path.join(work, 'trace.tsv')
        p = subprocess.run([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                            'NativeTrace', '--record', record, '--', 'python3', '-B', stand_in, mode, work, repo],
                           capture_output=True, text=True, cwd=work, timeout=120)
        rows = rows_of(record)
        stops = [l for l in p.stderr.splitlines() if l.startswith('STOP')]
        out.append('  %s: tracer exit %d; end row %s; %s' % (mode, p.returncode, 'present' if any(l[0] == 'end' for l in rows) or 'end\t' in open(record).read() else 'absent',
                                                            stops[0] if stops else 'no STOP'))
        j = subprocess.run([JAVA, '--enable-preview', '--class-path', classes, 'Judge', record, repo, work], capture_output=True, text=True, cwd=work)
        kinds = {}
        for line in j.stdout.splitlines():
            i, t, k = line.split('\t'); kinds[int(i)] = (t, k)
        if j.returncode != 0:
            out.append('    judge harness exit %d: %s' % (j.returncode, j.stderr.strip().splitlines()[-1:] ))
        selected = between(rows, work, mode)
        pid = selected[0][1][0] if selected else '?'
        ids = open(os.path.join(work, 'pids')).read().split()
        labels = [('S', ids[0]), ('P', ids[1]), ('Q', ids[2])]
        for i, r in selected:
            t, k = kinds.get(i, ('?', '?'))
            out.append('    %s %s %s -> %s %s | T %s | item 14 %s' % (r[2], r[4], show(r[5], work, repo, labels), show(r[6], work, repo, labels), r[9], t, k))
    return out


HANDLES = r"""
import java.nio.file.*;
public class Handles {
    static void marker(Path d,String w) { try { Files.readAllBytes(d.resolve(w)); } catch(Exception e) {} }
    public static void main(String[] a) throws Exception {
        Path d=Path.of(a[0]);
        Process p=new ProcessBuilder("/bin/sleep","30").directory(d.toFile()).start();
        Files.writeString(d.resolve("pids"),ProcessHandle.current().pid()+" "+p.pid());
        marker(d,"begin-descendants"); ProcessHandle.current().descendants().toList(); marker(d,"end-descendants");
        marker(d,"begin-of"); ProcessHandle.of(p.pid()).isPresent(); marker(d,"end-of");
        marker(d,"begin-isAlive"); p.toHandle().isAlive(); marker(d,"end-isAlive");
        marker(d,"begin-parent"); p.toHandle().parent(); marker(d,"end-parent");
        marker(d,"begin-info"); p.toHandle().info(); marker(d,"end-info");
        marker(d,"begin-destroyForcibly"); p.destroyForcibly(); marker(d,"end-destroyForcibly");
        p.waitFor();
    }
}
"""

def part_d(scratch, classes, repo):
    import collections, re
    out = ['', 'Part D: which /proc entries the pinned JDK\'s process API opens, under the same tracer, alone (a Java program; rows of its calling thread',
           '  between two marker opens, grouped by call, result, entry and whose; <child> is the program\'s child /bin/sleep, <own> the program)']
    work = os.path.join(scratch, 'd-handles'); os.mkdir(work)
    src = os.path.join(work, 'src'); os.mkdir(src); open(os.path.join(src, 'Handles.java'), 'w').write(HANDLES)
    empty = os.path.join(work, 'empty'); os.mkdir(empty); out_dir = os.path.join(work, 'classes'); os.mkdir(out_dir)
    subprocess.run([JAVAC, '--class-path', empty, '--source-path', empty, '-d', out_dir, os.path.join(src, 'Handles.java')], check=True, capture_output=True, cwd=work)
    record = os.path.join(work, 'trace.tsv')
    p = subprocess.run([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                        'NativeTrace', '--record', record, '--', JAVA, '-XX:-UsePerfData', '--class-path', out_dir, 'Handles', work],
                       capture_output=True, text=True, cwd=work, timeout=120)
    rows = rows_of(record)
    own, kid = open(os.path.join(work, 'pids')).read().split()
    out.append('  tracer exit %d; end row %s' % (p.returncode, 'present' if 'end\t' in open(record).read() else 'absent'))
    for mode in ('descendants', 'of', 'isAlive', 'parent', 'info', 'destroyForcibly'):
        c = collections.Counter()
        for _, r in between(rows, work, mode):
            a = urllib.parse.unquote(r[5][len('file://'):])
            if not a.startswith('/proc'):
                continue
            m = re.match(r'^/proc/([^/]+)(/.*)?$', a)
            n = m.group(1) if m else ''
            whose = '<own>' if n in (own, 'self') else '<child>' if n == kid else '<n>' if n.isdigit() else n
            rest = (m.group(2) or '') if m else ''
            c[(r[2], 'ok' if not r[4].startswith('-') else 'refused ' + r[4], '/proc' + ('/' + whose if m else '') + rest)] += 1
        out.append('  %s: %s' % (mode, '; '.join('%s %s %s x%d' % (k[0], k[1], k[2], v) for k, v in sorted(c.items())) or 'no /proc row'))
    return out

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    scratch = tempfile.mkdtemp(prefix='m5-f2-procstate.', dir='/var/tmp')
    started = time.time()
    out = ['uid %d; Yama ptrace_scope %s; kernel %s; nproc %d; load at start %s' % (
        os.getuid(), open('/proc/sys/kernel/yama/ptrace_scope').read().strip(), os.uname().release, os.cpu_count(),
        open('/proc/loadavg').read().split()[0]), '']
    try:
        a = os.path.join(scratch, 'a'); os.mkdir(a)
        out += [l.replace(a, '<scratch>').replace(repo, '<checkout>') for l in part_a(a, repo)]
        out += part_b_c(scratch, repo)
        out += part_d(scratch, os.path.join(scratch, 'classes'), repo)
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('wall %.1f s; load at end %s; scratch removed' % (time.time() - started, open('/proc/loadavg').read().split()[0]))
    sys.stdout.write('\n'.join(out) + '\n')

if __name__ == '__main__':
    main()
