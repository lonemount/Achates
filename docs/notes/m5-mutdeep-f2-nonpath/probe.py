#!/usr/bin/env python3
"""M5-mutdeep-f2, the eighth note to the fourth amendment (architect, 2026-10-14): a value the tracer reads from the
kernel that is not a path where its code assumes one.

Part A reads the kernel directly (no tracer): for each kind of object a descriptor can hold, the string readlink gives for
/proc/self/fd/<n>, the object the kernel reaches through that link (stat with follow: type, st_dev, st_ino, st_nlink),
what the kernel's stat of the string reaches, and whether open() of the link by path succeeds and what the new
descriptor's link reads. Then a working directory and a descriptor deeper than PATH_MAX, a deleted working directory,
the procfs root, a path argument the kernel cannot read, and whether this container lets a process take another root or
mount namespace. Part B runs the branch's NativeTrace (mutation/NativeTrace.java and NativeDomain.java at HEAD,
compiled here) on a Python stand-in, once per member, and prints the rows the stand-in's calls produced between two
marker opens, the tracer's exit and its STOP line. Part C shows two facts of java.nio's UnixPath the tracer relies on.
Everything is made beneath one new directory of /var/tmp and removed at the end.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-nonpath/probe.py
"""
import base64, ctypes, errno, os, shutil, socket, stat, subprocess, sys, tempfile, time, urllib.parse

libc = ctypes.CDLL(None, use_errno=True)
libc.syscall.restype = ctypes.c_long
JAVA = '/opt/java/openjdk/bin/java'
PATH_MAX = 4096

def name(e):
    return errno.errorcode.get(e, str(e))

def kind(mode):
    t = stat.S_IFMT(mode)
    return {stat.S_IFREG: 'regular', stat.S_IFDIR: 'directory', stat.S_IFIFO: 'fifo', stat.S_IFSOCK: 'socket',
            stat.S_IFCHR: 'char', stat.S_IFBLK: 'block', stat.S_IFLNK: 'link', 0: 'no-type'}.get(t, 'type %o' % t)

def try_(f):
    try:
        return f(), None
    except OSError as e:
        return None, name(e.errno)

def describe(link):
    """What the kernel says about one magic link: its string, the object it reaches, and what the string reaches."""
    text, e = try_(lambda: os.readlink(link))
    out = ['readlink %s' % (repr(text) if e is None else e)]
    obj, e2 = try_(lambda: os.stat(link))
    if e2:
        out.append('follow %s' % e2)
        return ', '.join(out), None
    out.append('follow %s mode %o nlink %d' % (kind(obj.st_mode), stat.S_IMODE(obj.st_mode), obj.st_nlink))
    if text is not None:
        target = text if text.startswith('/') else os.path.join(os.path.dirname(link), text)
        seen, e3 = try_(lambda: os.stat(target))
        out.append('stat of the string: %s' % (e3 if e3 else ('the same object' if (seen.st_dev, seen.st_ino) == (obj.st_dev, obj.st_ino)
                                                              else 'another object (%s)' % kind(seen.st_mode))))
    return ', '.join(out), obj

def reopen(fd, flags=os.O_RDONLY):
    new, e = try_(lambda: os.open('/proc/self/fd/%d' % fd, flags | os.O_NONBLOCK))
    if e:
        return 'reopen by path refused %s' % e
    text, e2 = try_(lambda: os.readlink('/proc/self/fd/%d' % new))
    os.close(new)
    return 'reopen by path ok, the new descriptor reads %s' % (repr(text) if e2 is None else e2)

def part_a(scratch):
    out = ['Part A: the kernel, read directly']
    objects = []
    r, w = os.pipe(); objects.append(('pipe (read end)', r)); objects.append(('pipe (write end)', w))
    a, b = socket.socketpair(); objects.append(('unix socket', a.fileno()))
    objects.append(('eventfd', os.eventfd(0)))
    objects.append(('epoll', libc.syscall(291, 0)))
    objects.append(('inotify', libc.syscall(294, 0)))
    objects.append(('timerfd', libc.syscall(283, 1, 0)))
    objects.append(('pidfd', os.pidfd_open(os.getpid())))
    objects.append(('nsfs (/proc/self/ns/net)', os.open('/proc/self/ns/net', os.O_RDONLY)))
    m = os.memfd_create('probe'); os.write(m, b'memfd bytes'); objects.append(('memfd', m))
    tmp = os.open(scratch, os.O_TMPFILE | os.O_RDWR, 0o600); objects.append(('O_TMPFILE in the scratch', tmp))
    gone = os.path.join(scratch, 'gone'); g = os.open(gone, os.O_CREAT | os.O_RDWR, 0o600); os.write(g, b'deleted bytes')
    open(gone + ' (deleted)', 'w').write('a decoy whose name is the kernel\'s string')
    os.unlink(gone); objects.append(('deleted file, with a decoy named as its string', g))
    gonedir = os.path.join(scratch, 'gonedir'); os.mkdir(gonedir); gd = os.open(gonedir, os.O_RDONLY | os.O_DIRECTORY)
    os.rmdir(gonedir); objects.append(('deleted directory', gd))
    nl = os.path.join(scratch, 'new\nline').encode(); open(nl, 'w').write('x'); objects.append(('a name with a newline', os.open(nl, os.O_RDONLY)))
    hi = os.path.join(scratch.encode(), b'\xff\xfe'); open(hi, 'w').write('x'); objects.append(('a name with bytes not UTF-8', os.open(hi, os.O_RDONLY)))
    objects.append(('/dev/null', os.open('/dev/null', os.O_RDONLY)))
    ring = libc.syscall(425, 4, ctypes.byref(ctypes.create_string_buffer(120)))
    ring_errno = ctypes.get_errno()
    if ring >= 0:
        objects.append(('io_uring', ring))
    else:
        out.append('  io_uring_setup: refused %s, no io_uring descriptor here' % name(ring_errno))
    for label, fd in objects:
        text, obj = describe('/proc/self/fd/%d' % fd)
        flags = os.O_WRONLY if label == 'pipe (write end)' else os.O_RDONLY
        out.append('  %s: %s; %s' % (label, text, reopen(fd, flags)))
    # /dev/fd/<n>: the same reopen through the ordinary link /dev/fd -> /proc/self/fd
    out.append('  /dev/fd: readlink %r; open of /dev/fd/<read end> %s' % (os.readlink('/dev/fd'), try_(lambda: os.close(os.open('/dev/fd/%d' % r, os.O_RDONLY | os.O_NONBLOCK)) or 'ok')[1] or 'ok'))
    # deeper than PATH_MAX: a descriptor and the working directory
    here = os.open('.', os.O_RDONLY | os.O_DIRECTORY)
    os.chdir(scratch); depth = 0
    while len(os.getcwd()) <= PATH_MAX + 200:
        os.mkdir('d' * 200); os.chdir('d' * 200); depth += 1
    open('x', 'w').write('deep')
    deep = os.open('.', os.O_RDONLY | os.O_DIRECTORY)
    text, obj = describe('/proc/self/fd/%d' % deep)
    out.append('  a directory %d bytes deep (%d levels): descriptor: %s' % (len(os.getcwd()), depth, text))
    text, obj = describe('/proc/self/cwd')
    out.append('    working directory: %s; lstat of /proc/self/cwd/x: %s; getdents64 on the descriptor: %s' % (
        text, kind(os.lstat('/proc/self/cwd/x').st_mode), '%d entries' % len(os.listdir(deep))))
    xfd = os.open('x', os.O_RDONLY)
    out.append('    open of x relative to it: ok; its descriptor: %s' % describe('/proc/self/fd/%d' % xfd)[0])
    os.close(xfd); os.close(deep)
    os.fchdir(here)
    # a deleted working directory, with a decoy at its string
    dc = os.path.join(scratch, 'dc'); os.mkdir(dc); os.mkdir(dc + ' (deleted)'); open(os.path.join(dc + ' (deleted)', 'x'), 'w').write('decoy')
    os.chdir(dc); os.rmdir(dc)
    text, obj = describe('/proc/self/cwd')
    res, e = try_(lambda: os.open('x', os.O_RDONLY))
    up, e2 = try_(lambda: os.lstat('/proc/self/cwd/..'))
    out.append('  a deleted working directory: %s; open of x relative to it: %s; lstat of /proc/self/cwd/..: %s (the scratch: %s)' % (
        text, e or 'ok', e2 or kind(up.st_mode), e2 is None and (up.st_dev, up.st_ino) == (os.stat(scratch).st_dev, os.stat(scratch).st_ino)))
    os.fchdir(here); os.close(here)
    # the procfs root and the reader-dependent links
    p = os.stat('/proc'); buf = ctypes.create_string_buffer(120); libc.statfs(b'/proc', buf)
    ftype = ctypes.c_long.from_buffer(buf, 0).value
    out.append('  /proc: st_ino %d, statfs f_type %#x; /proc/./self reads %r for this reader (pid %d); /proc/self/../self/fd is this reader\'s: %s' % (
        p.st_ino, ftype, os.readlink('/proc/./self'), os.getpid(), os.stat('/proc/self/../self/fd').st_ino == os.stat('/proc/%d/fd' % os.getpid()).st_ino))
    # path arguments the kernel cannot read
    for label, address in (('address 0', None), ('address 1 (unmapped)', 1), ('the empty name', ctypes.c_char_p(b''))):
        r = libc.syscall(257, -100, address, 0, 0); e = ctypes.get_errno()
        out.append('  openat(AT_FDCWD, %s): %s' % (label, 'ok' if r >= 0 else 'refused %s' % name(e)))
    mem = os.open('/proc/self/mem', os.O_RDONLY)
    out.append('  pread of /proc/self/mem at address 1: %s' % (try_(lambda: os.pread(mem, 8, 1))[1] or 'ok'))
    os.close(mem)
    tru = os.open('/usr/bin/true', os.O_RDONLY)
    for label, path in (('""', ctypes.c_char_p(b'')), ('NULL', None)):
        pid = os.fork()
        if pid == 0:
            argv = (ctypes.c_char_p * 2)(b'true', None); envp = (ctypes.c_char_p * 1)(None)
            libc.syscall(322, tru, path, argv, envp, 0x1000)
            os._exit(100 + ctypes.get_errno())
        _, status = os.waitpid(pid, 0)
        code = os.waitstatus_to_exitcode(status)
        out.append('  execveat(<fd of /usr/bin/true>, %s, AT_EMPTY_PATH): %s' % (label, 'ran it (exit 0)' if code == 0 else 'refused %s' % name(code - 100)))
    os.close(tru)
    # a call that does not follow its final link: O_NOFOLLOW, and O_PATH|O_NOFOLLOW, which opens the link itself
    target = os.path.join(scratch, 'target-dir'); os.mkdir(target); link = os.path.join(scratch, 'link-to-dir'); os.symlink(target, link)
    r, e = try_(lambda: os.open(link, os.O_RDONLY | os.O_NOFOLLOW | os.O_DIRECTORY))
    out.append('  open(link to a directory, O_NOFOLLOW|O_DIRECTORY): %s' % (e or 'ok'))
    lp = os.open(link, os.O_PATH | os.O_NOFOLLOW)
    text, obj = describe('/proc/self/fd/%d' % lp)
    out.append('  open(link to a directory, O_PATH|O_NOFOLLOW): ok; %s; fstat of the descriptor: %s; lstat of the link: same object %s' % (
        text, kind(os.fstat(lp).st_mode), (os.fstat(lp).st_dev, os.fstat(lp).st_ino) == (os.lstat(link).st_dev, os.lstat(link).st_ino)))
    os.close(lp)
    # openat2's resolve: RESOLVE_IN_ROOT resolves an absolute name beneath the descriptor
    root = os.path.join(scratch, 'r'); os.mkdir(root); open(os.path.join(root, 'only-in-r'), 'w').write('x')
    rfd = os.open(root, os.O_RDONLY | os.O_DIRECTORY)
    how = (ctypes.c_uint64 * 3)(0, 0, 0x10)
    for nm in (b'/only-in-r', b'/missing-in-r'):
        res = libc.syscall(437, rfd, ctypes.c_char_p(nm), ctypes.byref(how), 24); e = ctypes.get_errno()
        out.append('  openat2(<fd of <scratch>/r>, %r, RESOLVE_IN_ROOT): %s' % (nm.decode(), ('ok, its descriptor reads %r' % os.readlink('/proc/self/fd/%d' % res)) if res >= 0 else 'refused %s' % name(e)))
    os.close(rfd)
    # another root or mount namespace
    for label, call in (('unshare(CLONE_NEWUSER)', lambda: libc.syscall(272, 0x10000000)), ('unshare(CLONE_NEWNS)', lambda: libc.syscall(272, 0x20000)),
                        ('chroot(scratch)', lambda: libc.syscall(161, scratch.encode())),
                        ('mount(proc on scratch/r)', lambda: libc.mount(b'proc', os.path.join(scratch, 'r').encode(), b'proc', 0, None))):
        pid = os.fork()
        if pid == 0:
            os._exit(0 if call() == 0 else 100 + ctypes.get_errno())
        _, status = os.waitpid(pid, 0); code = os.waitstatus_to_exitcode(status)
        out.append('  %s in a child: %s' % (label, 'allowed' if code == 0 else 'refused %s' % name(code - 100)))
    out.append('  this process: /proc/self/root is / by st_dev and st_ino: %s; /proc/self/ns/mnt reads %r' % (
        (os.stat('/proc/self/root').st_dev, os.stat('/proc/self/root').st_ino) == (os.stat('/').st_dev, os.stat('/').st_ino), os.readlink('/proc/self/ns/mnt')))
    return out

STAND_IN = r'''
import ctypes, os, socket, sys
libc = ctypes.CDLL(None, use_errno=True)
libc.syscall.restype = ctypes.c_long
mode, scratch = sys.argv[1], sys.argv[2]
def marker(word):
    try: os.open(os.path.join(scratch, word + '-' + mode), os.O_RDONLY)
    except OSError: pass
here = os.open('.', os.O_RDONLY | os.O_DIRECTORY)
if mode == 'deep':
    os.chdir(scratch)
    while len(os.getcwd()) <= 4096 + 200:
        os.mkdir('d' * 200); os.chdir('d' * 200)
    open('x', 'w').write('deep')
if mode == 'deleted-cwd':
    dc = os.path.join(scratch, 'dc'); os.mkdir(dc); os.mkdir(dc + ' (deleted)'); open(os.path.join(dc + ' (deleted)', 'x'), 'w').write('decoy')
    os.chdir(dc); os.rmdir(dc)
if mode == 'deleted-file':
    gone = os.path.join(scratch, 'gone'); g = os.open(gone, os.O_CREAT | os.O_RDWR, 0o600); os.write(g, b'deleted bytes')
    open(gone + ' (deleted)', 'w').write('decoy'); os.unlink(gone)
if mode in ('self-dot', 'self-dotdot', 'self-link'):
    os.mkdir(os.path.join(scratch, 'held'))
    os.dup2(os.open(os.path.join(scratch, 'held'), os.O_RDONLY | os.O_DIRECTORY), 3)
    os.dup2(os.open('/usr/bin/true', os.O_RDONLY), 4)
    up = '../' * scratch.count('/')
    os.symlink(up + 'proc/self/fd/3', os.path.join(scratch, 'self-link-3'))
    os.symlink(up + 'proc/self/fd/4', os.path.join(scratch, 'self-link-4'))
def run(path):
    pid = os.fork()
    if pid == 0:
        os.execv(path, ['true'])
    os.waitpid(pid, 0)
if mode in ('relative-dotdot', 'cwd-dotdot'):
    os.mkdir(os.path.join(scratch, 'sub')); os.chdir(os.path.join(scratch, 'sub'))
if mode in ('nofollow', 'opath-link'):
    os.mkdir(os.path.join(scratch, 'target-dir')); os.symlink(os.path.join(scratch, 'target-dir'), os.path.join(scratch, 'link-to-dir'))
if mode == 'in-root':
    os.mkdir(os.path.join(scratch, 'r')); rfd = os.open(os.path.join(scratch, 'r'), os.O_RDONLY | os.O_DIRECTORY)
if mode == 'names':
    for n in (b'new\nline', b'\xff\xfe'):
        open(os.path.join(scratch.encode(), n), 'w').write('x')
r, w = os.pipe()
marker('begin')
try:
    if mode == 'devfd-pipe': os.open('/dev/fd/%d' % r, os.O_RDONLY)
    elif mode == 'procfd-pipe': os.open('/proc/self/fd/%d' % r, os.O_RDONLY)
    elif mode == 'socket':
        a, b = socket.socketpair()
        try: os.open('/proc/self/fd/%d' % a.fileno(), os.O_RDONLY)
        except OSError: pass
    elif mode == 'eventfd':
        e = os.eventfd(0)
        try: os.open('/proc/self/fd/%d' % e, os.O_RDONLY)
        except OSError: pass
    elif mode == 'nsfs': os.open('/proc/self/ns/net', os.O_RDONLY)
    elif mode == 'memfd':
        m = os.memfd_create('probe'); os.write(m, b'memfd bytes'); os.open('/proc/self/fd/%d' % m, os.O_RDONLY)
    elif mode == 'deleted-file': os.open('/proc/self/fd/%d' % g, os.O_RDONLY)
    elif mode == 'tmpfile': os.open(scratch, os.O_TMPFILE | os.O_RDWR, 0o600)
    elif mode == 'deep':
        os.open('x', os.O_RDONLY); d = os.open('.', os.O_RDONLY | os.O_DIRECTORY); os.listdir(d)
    elif mode == 'deleted-cwd':
        try: os.open('x', os.O_RDONLY)
        except OSError: pass
    elif mode in ('self-dot', 'self-dotdot', 'self-link'):
        three, four = {'self-dot': ('/proc/./self/fd/3', '/proc/./self/fd/4'), 'self-dotdot': ('/proc/self/../self/fd/3', '/proc/self/../self/fd/4'),
                       'self-link': (os.path.join(scratch, 'self-link-3'), os.path.join(scratch, 'self-link-4'))}[mode]
        try: os.open(three + '/missing', os.O_RDONLY)
        except OSError: pass
        run(four)
    elif mode == 'relative-dotdot':
        try: os.open('../missing', os.O_RDONLY)
        except OSError: pass
    elif mode == 'cwd-dotdot':
        try: os.open('/proc/self/cwd/../missing', os.O_RDONLY)
        except OSError: pass
    elif mode == 'nofollow':
        try: os.open(os.path.join(scratch, 'link-to-dir'), os.O_RDONLY | os.O_NOFOLLOW | os.O_DIRECTORY)
        except OSError: pass
    elif mode == 'opath-link': os.open(os.path.join(scratch, 'link-to-dir'), os.O_PATH | os.O_NOFOLLOW)
    elif mode == 'in-root':
        how = (ctypes.c_uint64 * 3)(0, 0, 0x10)
        libc.syscall(437, rfd, ctypes.c_char_p(b'/missing-in-r'), ctypes.byref(how), 24)
    elif mode == 'null': libc.syscall(257, -100, None, 0, 0)
    elif mode == 'empty': libc.syscall(257, -100, ctypes.c_char_p(b''), 0, 0)
    elif mode == 'badaddr': libc.syscall(257, -100, 1, 0, 0)
    elif mode == 'names':
        for n in (b'new\nline', b'\xff\xfe'):
            f = os.open(os.path.join(scratch.encode(), n), os.O_RDONLY); os.open('/proc/self/fd/%d' % f, os.O_RDONLY)
    elif mode == 'fexecve-memfd':
        m = os.memfd_create('true'); os.write(m, open('/usr/bin/true', 'rb').read())
        pid = os.fork()
        if pid == 0:
            os.execve(m, ['true'], {})
        os.waitpid(pid, 0)
finally:
    os.fchdir(here)
    marker('end')
'''

def rows_between(record, scratch, mode):
    lines = open(record, encoding='utf-8').read().splitlines() if os.path.exists(record) else []
    rows = [l.split('\t') for l in lines if len(l.split('\t')) == 10 and not l.startswith('trace/')]
    begin = 'file://' + urllib.parse.quote(os.path.join(scratch, 'begin-' + mode))
    end = 'file://' + urllib.parse.quote(os.path.join(scratch, 'end-' + mode))
    out, pid, inside = [], None, False
    for r in rows:
        if r[5] == begin:
            pid, inside = r[0], True
            continue
        if inside and r[5] == end and r[0] == pid:
            inside = False
            continue
        if inside and (r[0] == pid or r[2].startswith('exec')):
            if '/usr/lib/' in r[6] or '/lib/x86_64' in r[6] or r[6].endswith('ld.so.cache') or 'locale' in r[6]:
                continue
            out.append(r)
    return out, [l for l in lines if l.startswith('end\t')]

def show(uri, scratch):
    text = urllib.parse.unquote_to_bytes(uri[len('file://'):]) if uri.startswith('file://') else uri.encode()
    s = repr(text)[2:-1].replace(repr(scratch.encode())[2:-1], '<scratch>')
    if len(s) > 160:
        s = s[:70] + '...(%d bytes)...' % len(text) + s[-60:]
    return s

def part_b(scratch, repo):
    head = subprocess.run(['git', 'rev-parse', '--short', 'HEAD'], capture_output=True, text=True, cwd=repo).stdout.strip()
    out = ['', 'Part B: the branch\'s NativeTrace (mutation/NativeTrace.java and NativeDomain.java at %s, compiled here), alone, on a Python stand-in' % head,
           '  each line: call, flags, result, abs path, real path, type (rows of the stand-in between its two marker opens)']
    classes = os.path.join(scratch, 'classes'); os.mkdir(classes)
    subprocess.run(['/opt/java/openjdk/bin/javac', '--enable-preview', '--release', '21', '-d', classes,
                    os.path.join(repo, 'mutation/NativeDomain.java'), os.path.join(repo, 'mutation/NativeTrace.java')],
                   check=True, capture_output=True)
    stand_in = os.path.join(scratch, 'stand_in.py'); open(stand_in, 'w').write(STAND_IN)
    modes = ['devfd-pipe', 'procfd-pipe', 'socket', 'eventfd', 'nsfs', 'memfd', 'deleted-file', 'tmpfile', 'deep', 'deleted-cwd',
             'self-dot', 'self-dotdot', 'self-link', 'relative-dotdot', 'cwd-dotdot', 'nofollow', 'opath-link', 'in-root', 'null', 'empty', 'badaddr', 'names', 'fexecve-memfd']
    for mode in modes:
        work = os.path.join(scratch, 'b-' + mode); os.mkdir(work)
        record = os.path.join(work, 'trace.tsv')
        p = subprocess.run([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                            'NativeTrace', '--record', record, '--', 'python3', '-B', stand_in, mode, work],
                           capture_output=True, text=True, cwd=work, timeout=120)
        rows, end = rows_between(record, work, mode)
        stops = [l for l in p.stderr.splitlines() if l.startswith('STOP')]
        out.append('  %s: tracer exit %d; end row %s; %s' % (mode, p.returncode, 'present' if end else 'absent', stops[0] if stops else 'no STOP'))
        for r in rows:
            out.append('    %s %s %s %s -> %s %s' % (r[2], r[3], r[4], show(r[5], work), show(r[6], work), r[9]))
    # the T1 route: bash's process substitution, as scripts/jar-complete.sh:44 runs it
    work = os.path.join(scratch, 'b-bash'); os.mkdir(work); record = os.path.join(work, 'trace.tsv')
    p = subprocess.run([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                        'NativeTrace', '--record', record, '--', '/bin/bash', '-c', 'comm -23 <(printf "a\\n") <(printf "b\\n")'],
                       capture_output=True, text=True, cwd=work, timeout=120)
    lines = open(record).read().splitlines() if os.path.exists(record) else []
    fd = [l.split('\t') for l in lines if len(l.split('\t')) == 10 and '/fd/' in l.split('\t')[5]]
    stops = [l for l in p.stderr.splitlines() if l.startswith('STOP')]
    out.append('  bash -c \'comm -23 <(printf ...) <(printf ...)\': tracer exit %d; end row %s; %s; rows naming /dev/fd or a /proc fd: %d' % (
        p.returncode, 'present' if any(l.startswith('end\t') for l in lines) else 'absent', stops[0] if stops else 'no STOP', len(fd)))
    for r in fd:
        out.append('    %s %s %s %s -> %s %s' % (r[2], r[3], r[4], show(r[5], work), show(r[6], work), r[9]))
    return out

JAVA_FACTS = r'''
import java.net.URI;
import java.nio.file.Path;
public class Facts {
    public static void main(String[] a) throws Exception {
        System.out.println("  Path.of(URI \"file:///proc/1/fd/\") reads " + Path.of(URI.create("file:///proc/1/fd/")) + " (the trailing slash dropped)");
        System.out.println("  Path.of(\"pipe:[7]\").toUri() is " + Path.of("pipe:[7]").toUri() + " (resolved against this JVM's working directory)");
        System.out.println("  Path.of(\"pipe:[7]\").getRoot() is " + Path.of("pipe:[7]").getRoot());
        System.out.println("  Path.of(\"/proc/self/fd\").toUri() is " + Path.of("/proc/self/fd").toUri() + " (a slash from this JVM's own lookup)");
        for (String r : new String[]{"../../x", "a/../b", "./x"}) {
            Path p = Path.of(URI.create("file:///" + r));
            System.out.println("  raw()'s form for the relative bytes '" + r + "': Path.of(URI \"file:///" + r + "\"), its root relativized: '" + p.getRoot().relativize(p) + "'");
        }
        System.out.println("  context()'s form: Path.of(\"/proc/self\").relativize(Path.of(\"/proc/self/cwd/../missing\")) is '" + Path.of("/proc/self").relativize(Path.of("/proc/self/cwd/../missing")) + "'");
    }
}
'''

def part_c(scratch):
    src = os.path.join(scratch, 'Facts.java'); open(src, 'w').write(JAVA_FACTS)
    work = os.path.join(scratch, 'c-cwd'); os.mkdir(work)
    p = subprocess.run([JAVA, src], capture_output=True, text=True, cwd=work)
    return ['', 'Part C: java.nio\'s UnixPath (run with its working directory <scratch>/c-cwd)'] + [l.replace(scratch, '<scratch>') for l in p.stdout.splitlines()] + p.stderr.splitlines()

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    scratch = tempfile.mkdtemp(prefix='m5-f2-nonpath.', dir='/var/tmp')
    started = time.time()
    out = ['uid %d; Yama ptrace_scope %s; kernel %s; nproc %d; load at start %s' % (
        os.getuid(), open('/proc/sys/kernel/yama/ptrace_scope').read().strip(), os.uname().release, os.cpu_count(),
        open('/proc/loadavg').read().split()[0]), '']
    try:
        a = os.path.join(scratch, 'a'); os.mkdir(a)
        out += part_a(a)
        out += part_b(scratch, repo)
        out += part_c(scratch)
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('wall %.1f s; load at end %s; scratch removed' % (time.time() - started, open('/proc/loadavg').read().split()[0]))
    sys.stdout.write('\n'.join(out).replace(scratch, '<scratch>') + '\n')

main()
