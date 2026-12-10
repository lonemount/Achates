#!/usr/bin/env python3
"""M5-mutdeep-f2, the sixth note to the fourth amendment (architect, 2026-10-14): what a tracer reads of a
tracee at a stop it holds, and when that read fails.

Part A drives ptrace itself, the way NativeTrace does on x86-64: PTRACE_TRACEME and a stop, then no_new_privs and a
seccomp filter that returns TRACE for openat; PTRACE_SYSCALL from a seccomp stop to the call's exit stop, PTRACE_CONT
otherwise. Each scenario is one tracee. Part B runs the branch's own NativeTrace (compiled from mutation/) on small
targets. Everything is made beneath one new directory of /var/tmp and removed at the end.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-race/probe.py
"""
import ctypes, errno, os, re, shutil, signal, stat, struct, subprocess, sys, tempfile, time

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
libc.prctl.restype = ctypes.c_int
libc.prctl.argtypes = [ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong]

TRACEME, PEEKDATA, CONT, GETREGS, SYSCALL = 0, 2, 7, 12, 24
SETOPTIONS, GETEVENTMSG, GET_SYSCALL_INFO = 0x4200, 0x4201, 0x420e
O_SYSGOOD, O_FORK, O_VFORK, O_CLONE, O_EXEC, O_EXIT, O_SECCOMP, O_EXITKILL = 1, 2, 4, 8, 16, 64, 128, 0x100000
WALL = 0x40000000
BASE = O_SYSGOOD | O_FORK | O_VFORK | O_CLONE | O_EXEC | O_SECCOMP | O_EXITKILL   # NativeTrace's OPTIONS
OPENAT = 257

def name(e):
    return errno.errorcode.get(e, str(e))

def ptrace(request, pid, addr=0, data=0):
    ctypes.set_errno(0)
    result = libc.ptrace(request, pid, ctypes.c_void_p(addr), ctypes.c_void_p(data))
    return result, ctypes.get_errno()

def info(pid):
    buf = ctypes.create_string_buffer(88)
    result, e = ptrace(GET_SYSCALL_INFO, pid, 88, ctypes.addressof(buf))
    if result < 0:
        return 'refused ' + name(e)
    op = buf.raw[0]
    if op in (1, 3):
        return ('entry' if op == 1 else 'seccomp', struct.unpack_from('<Q', buf.raw, 24)[0], struct.unpack_from('<6Q', buf.raw, 32))
    if op == 2:
        return ('exit', struct.unpack_from('<q', buf.raw, 24)[0])
    return ('op', op)

def siginfo(pid):
    buf = ctypes.create_string_buffer(128)
    result, e = ptrace(0x4202, pid, 0, ctypes.addressof(buf))
    if result < 0:
        return 'refused ' + name(e)
    code = struct.unpack_from('<i', buf.raw, 8)[0]
    return 'si_code=0x%x (event %d)' % (code, code >> 8)

def regs(pid):
    buf = ctypes.create_string_buffer(27 * 8)
    result, e = ptrace(GETREGS, pid, 0, ctypes.addressof(buf))
    if result < 0:
        return 'refused ' + name(e)
    values = struct.unpack('<27q', buf.raw)
    return 'orig_rax=%d rax=%d' % (values[15], values[10])

def peek(pid, address, limit=4096):
    out = b''
    while len(out) < limit:
        ctypes.set_errno(0)
        word = libc.ptrace(PEEKDATA, pid, ctypes.c_void_p(address), None)
        e = ctypes.get_errno()
        if e:
            return 'refused ' + name(e)
        data = struct.pack('<q', word)
        if b'\0' in data:
            return (out + data[:data.index(b'\0')]).decode(errors='replace')
        out += data
        address += 8
    return out.decode(errors='replace')

def mem(pid, address, fd=None):
    try:
        own = fd is None
        if own:
            fd = os.open('/proc/%d/mem' % pid, os.O_RDONLY)
        try:
            data = os.pread(fd, 4096, address)
        finally:
            if own:
                os.close(fd)
        if not data:
            return 'empty read'
        return data.split(b'\0')[0].decode(errors='replace')
    except OSError as e:
        return 'refused ' + name(e.errno)

def link(path):
    try:
        return os.readlink(path)
    except OSError as e:
        return 'refused ' + name(e.errno)

def kind(path):
    try:
        mode = os.stat(path).st_mode
        return 'directory' if stat.S_ISDIR(mode) else 'regular-file' if stat.S_ISREG(mode) else 'other'
    except OSError as e:
        return 'refused ' + name(e.errno)

def owner(pid):
    try:
        return 'fd-dir-uid=%d' % os.stat('/proc/%d/fd' % pid).st_uid
    except OSError as e:
        return 'fd-dir ' + name(e.errno)

def state(pid):
    try:
        with open('/proc/%d/stat' % pid) as f:
            text = f.read()
        return 'state=' + text[text.rindex(')') + 2]
    except OSError as e:
        return 'stat ' + name(e.errno)

def status(pid, key):
    try:
        with open('/proc/%d/status' % pid) as f:
            for line in f:
                if line.startswith(key + ':'):
                    return key + '=' + ' '.join(line.split()[1:])
        return key + ' absent'
    except OSError as e:
        return 'status ' + name(e.errno)

def reads(pid, fd=None, cwd=True):
    parts = [state(pid), owner(pid)]
    if fd is not None:
        parts += ['fd-link=' + link('/proc/%d/fd/%d' % (pid, fd)), 'fd-type=' + kind('/proc/%d/fd/%d' % (pid, fd))]
    if cwd:
        parts.append('cwd=' + link('/proc/%d/cwd' % pid))
    parts.append(status(pid, 'Tgid'))
    return ' '.join(parts)

def filter_openat():
    code = (struct.pack('<HBBI', 0x20, 0, 0, 0) + struct.pack('<HBBI', 0x15, 0, 1, OPENAT)
            + struct.pack('<HBBI', 0x06, 0, 0, 0x7ff00000) + struct.pack('<HBBI', 0x06, 0, 0, 0x7fff0000))
    keep = ctypes.create_string_buffer(code)
    program = ctypes.create_string_buffer(struct.pack('<HxxxxxxQ', 4, ctypes.addressof(keep)))
    return keep, program

def child(body):
    pid = os.fork()
    if pid:
        return pid
    try:
        libc.ptrace(TRACEME, 0, None, None)
        os.kill(os.getpid(), signal.SIGSTOP)
        keep, program = filter_openat()
        if libc.prctl(38, 1, 0, 0, 0) != 0 or libc.prctl(22, 2, ctypes.addressof(program), 0, 0) != 0:
            os._exit(90)
        body()
        os._exit(0)
    except BaseException:
        os._exit(91)

def start(body, options):
    pid = child(body)
    _, st = os.waitpid(pid, WALL)
    assert os.WIFSTOPPED(st) and os.WSTOPSIG(st) == signal.SIGSTOP, st
    assert ptrace(SETOPTIONS, pid, 0, options)[0] == 0
    return pid

def describe(st):
    if os.WIFEXITED(st):
        return 'exited %d' % os.WEXITSTATUS(st)
    if os.WIFSIGNALED(st):
        return 'killed by signal %d' % os.WTERMSIG(st)
    event = st >> 16
    return {6: 'PTRACE_EVENT_EXIT stop', 7: 'seccomp stop', 4: 'exec stop', 1: 'fork stop', 2: 'vfork stop', 3: 'clone stop'}.get(
        event, 'syscall stop' if os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80) else 'signal stop %d' % os.WSTOPSIG(st))

def resume(pid, st, request=CONT):
    signal_number = os.WSTOPSIG(st)
    deliver = 0 if (st >> 16) or signal_number in (signal.SIGTRAP | 0x80, signal.SIGSTOP, signal.SIGTRAP) else signal_number
    ptrace(request, pid, 0, deliver)

def run(root, on_stop, out, limit=20.0):
    """Drive every tracee until the root ends; on_stop(pid, st) returns True when it has handled the stop itself."""
    alive = {root}
    deadline = time.time() + limit
    ptrace(CONT, root)
    while alive:
        pid, st = os.waitpid(-1, WALL | os.WNOHANG)
        if pid == 0:
            if time.time() > deadline:
                out.append('  PROBE TIMEOUT: tracees %s killed' % sorted(alive))
                for p in alive:
                    os.kill(p, signal.SIGKILL)
                deadline = float('inf')
            time.sleep(0.001)
            continue
        if os.WIFEXITED(st) or os.WIFSIGNALED(st):
            alive.discard(pid)
            out.append('  pid %s: %s' % ('root' if pid == root else 'child', describe(st)))
            continue
        alive.add(pid)
        if on_stop(pid, st):
            continue
        if st >> 16 == 7:
            ptrace(CONT, pid)
        else:
            resume(pid, st)
    return not alive

def marker_open(path, flags=os.O_RDONLY):
    def body():
        fd = os.open(path, flags, 0o644)
        time.sleep(30)
        os.close(fd)
    return body

def scenario_kill_at_exit(scratch, options, label):
    out = ['%s: SIGKILL at the exit stop of openat(marker); options %s' % (label, 'with PTRACE_O_TRACEEXIT' if options & O_EXIT else "NativeTrace's (no PTRACE_O_TRACEEXIT)")]
    marker = os.path.join(scratch, 'marker')
    pid = start(marker_open(marker), options)
    pending = {}
    def on_stop(p, st):
        if st >> 16 == 7:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and mem(p, entry[2][1]) == marker:
                pending[p] = entry
                ptrace(SYSCALL, p)
                return True
            return False
        if os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80) and p in pending:
            result = info(p)[1]
            out.append('  at the exit stop, result %d; before the kill: %s' % (result, reads(p, result)))
            os.kill(p, signal.SIGKILL)
            time.sleep(0.2)
            out.append('  0.2 s after SIGKILL, the stop not resumed: %s' % reads(p, result))
            out.append('    PTRACE_GET_SYSCALL_INFO for the stop the tracer received: %s' % (info(p),))
            if not options & O_EXIT:
                result_cont, e = ptrace(CONT, p)
                out.append('    PTRACE_CONT for it: %s' % ('ok' if result_cont == 0 else 'refused ' + name(e)))
            pending.pop(p)
            pending['fd'] = result
            return True
        if st >> 16 == 6:
            fd = pending.get('fd')
            out.append('  %s reported next: %s' % (describe(st), reads(p, fd)))
            out.append('    registers there: %s; PTRACE_GET_SYSCALL_INFO: %s' % (regs(p), info(p)))
            os.kill(p, signal.SIGKILL)
            time.sleep(0.2)
            out.append('    0.2 s after a second SIGKILL: %s' % reads(p, fd))
            ptrace(CONT, p)
            return True
        return False
    run(pid, on_stop, out)
    return out

def scenario_kill_at_entry(scratch):
    created = os.path.join(scratch, 'created-at-entry')
    out = ['A3: SIGKILL at the seccomp (entry) stop of openat(new name, O_CREAT|O_WRONLY); with PTRACE_O_TRACEEXIT']
    pid = start(marker_open(created, os.O_CREAT | os.O_WRONLY), BASE | O_EXIT)
    def on_stop(p, st):
        if st >> 16 == 7:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and mem(p, entry[2][1]) == created:
                os.kill(p, signal.SIGKILL)
                time.sleep(0.2)
                out.append('  0.2 s after SIGKILL at the seccomp stop: %s; PTRACE_GET_SYSCALL_INFO: %s' % (reads(p), info(p)))
                return True
            return False
        if st >> 16 == 6:
            out.append('  %s: registers %s' % (describe(st), regs(p)))
            ptrace(CONT, p)
            return True
        return False
    run(pid, on_stop, out)
    out.append('  the new name exists after the run: %s' % os.path.exists(created))
    return out

def scenario_kill_while_running(scratch):
    fifo = os.path.join(scratch, 'fifo')
    os.mkfifo(fifo)
    out = ['A4: SIGKILL while openat(fifo) blocks, after the tracer resumed it with PTRACE_SYSCALL from its seccomp stop; with PTRACE_O_TRACEEXIT']
    pid = start(marker_open(fifo), BASE | O_EXIT)
    def on_stop(p, st):
        if st >> 16 == 7:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and mem(p, entry[2][1]) == fifo:
                ptrace(SYSCALL, p)
                time.sleep(0.2)
                out.append('  blocked in the call: %s' % state(p))
                os.kill(p, signal.SIGKILL)
                return True
            return False
        out.append('  next stop reported: %s' % describe(st))
        if st >> 16 == 6:
            out.append('    registers there: %s' % regs(p))
            ptrace(CONT, p)
            return True
        return False
    run(pid, on_stop, out)
    return out

def scenario_not_dumpable(scratch):
    marker = os.path.join(scratch, 'marker')
    out = ['A5: the tracee calls prctl(PR_SET_DUMPABLE, 0), then openat(marker); NativeTrace\'s options']
    def body():
        libc.prctl(4, 0, 0, 0, 0)
        marker_open(marker)()
    pid = start(body, BASE)
    early = os.open('/proc/%d/mem' % pid, os.O_RDONLY)
    seen = {}
    def on_stop(p, st):
        if st >> 16 == 7:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and 'path' not in seen:
                address = entry[2][1]
                seen['path'] = mem(p, address, early)
                out.append('  at its first openat seccomp stop: %s' % reads(p))
                out.append('    the path through /proc/<pid>/mem opened at the first stop, before the prctl: %r' % seen['path'])
                out.append('    the path through /proc/<pid>/mem opened now: %s' % mem(p, address))
                out.append('    the path through PTRACE_PEEKDATA: %s' % peek(p, address))
                ptrace(SYSCALL, p)
                return True
            return False
        if os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80) and 'path' in seen and 'exit' not in seen:
            seen['exit'] = info(p)
            out.append('  at its exit stop (%s): %s' % (seen['exit'], reads(p, seen['exit'][1])))
            os.kill(p, signal.SIGKILL)
            ptrace(CONT, p)
            return True
        return False
    run(pid, on_stop, out)
    os.close(early)
    return out

def scenario_exec(scratch, label, program, argv, prepare=None):
    out = [label]
    if prepare:
        prepare()
    def body():
        quiet = os.open('/dev/null', os.O_WRONLY)
        os.dup2(quiet, 1)
        os.dup2(quiet, 2)
        os.execv(program, argv)
    pid = start(body, BASE)
    seen = {}
    def on_stop(p, st):
        if st >> 16 == 4:
            seen['exec'] = True
            out.append('  exec stop reported: %s %s %s' % (owner(p), status(p, 'Uid'), status(p, 'NoNewPrivs')))
            return False
        if st >> 16 == 7 and seen.get('exec') and 'entry' not in seen:
            entry = info(p)
            seen['entry'] = entry
            out.append('  first openat after the exec, seccomp stop: path by a new /proc/<pid>/mem: %s; by PTRACE_PEEKDATA: %s' % (mem(p, entry[2][1]), peek(p, entry[2][1])))
            ptrace(SYSCALL, p)
            return True
        if os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80) and 'entry' in seen and 'exit' not in seen:
            seen['exit'] = info(p)
            result = seen['exit'][1]
            out.append('  its exit stop, result %d: %s' % (result, reads(p, result if result >= 0 else None)))
            return False
        return False
    run(pid, on_stop, out)
    if 'exec' not in seen:
        out.append('  no exec stop: the exec was refused')
    return out

def scenario_orphan(scratch):
    marker = os.path.join(scratch, 'marker')
    out = ['A8: an orphan. The tracee forks C, C forks G and exits; G, reparented, opens marker; NativeTrace\'s options (Yama ptrace_scope %s)' % open('/proc/sys/kernel/yama/ptrace_scope').read().strip()]
    def body():
        c = os.fork()
        if c == 0:
            parent = os.getpid()
            g = os.fork()
            if g == 0:
                while os.getppid() == parent:
                    time.sleep(0.01)
                fd = os.open(marker, os.O_RDONLY)
                os.close(fd)
                os._exit(0)
            os._exit(0)
        os.waitpid(c, 0)
        time.sleep(1.0)
    pid = start(body, BASE)
    seen = {}
    def on_stop(p, st):
        if p != pid and st >> 16 == 7 and 'entry' not in seen:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and peek(p, entry[2][1]) == marker:
                seen['entry'] = p
                out.append('  G at its openat seccomp stop: %s %s' % (status(p, 'PPid'), owner(p)))
                out.append('    path by a new /proc/<pid>/mem: %s; by PTRACE_PEEKDATA: %s' % (mem(p, entry[2][1]), peek(p, entry[2][1])))
                ptrace(SYSCALL, p)
                return True
        if p == seen.get('entry') and os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80):
            result = info(p)[1]
            out.append('  G at its exit stop, result %d: %s' % (result, reads(p, result)))
            seen['entry'] = None
            return False
        return False
    run(pid, on_stop, out)
    return out

def scenario_kill_at_fork(scratch):
    out = ['A9: SIGKILL at the fork event stop of the tracee\'s fork (glibc fork, the clone call); with PTRACE_O_TRACEEXIT']
    def body():
        if os.fork() == 0:
            time.sleep(30)
            os._exit(0)
        time.sleep(30)
    pid = start(body, BASE | O_EXIT)
    seen = {}
    def on_stop(p, st):
        if p == pid and st >> 16 in (1, 2, 3):
            os.kill(p, signal.SIGKILL)
            time.sleep(0.2)
            message = ctypes.c_ulong(0)
            result, e = ptrace(GETEVENTMSG, p, 0, ctypes.addressof(message))
            out.append('  0.2 s after SIGKILL at the %s: PTRACE_GETEVENTMSG %s; then PTRACE_GETSIGINFO %s' % (
                describe(st), 'gives %d' % message.value if result == 0 else 'refused ' + name(e), siginfo(p)))
            return True
        if p == pid and st >> 16 == 6:
            values = regs(p)
            out.append('  %s: registers %s' % (describe(st), values))
            seen['child'] = int(values.split(' rax=')[1])
            ptrace(CONT, p)
            return True
        if p != pid and 'reported' not in seen:
            seen['reported'] = p
            out.append('  the new process\'s first stop: pid %s (%s)' % ('equal to rax' if p == seen.get('child') else p, describe(st)))
            os.kill(p, signal.SIGKILL)
            return False
        return False
    run(pid, on_stop, out)
    if seen.get('reported') and seen.get('child'):
        out.append('  the new process is the pid in rax at the parent\'s exit stop: %s' % (seen['reported'] == seen['child']))
    return out

def scenario_stale_resume(scratch):
    created = os.path.join(scratch, 'created-stale')
    out = ['A10: SIGKILL at the seccomp stop of openat(new name, O_CREAT|O_WRONLY) after the tracer read it, then the tracer\'s PTRACE_SYSCALL for that stop; with PTRACE_O_TRACEEXIT']
    pid = start(marker_open(created, os.O_CREAT | os.O_WRONLY), BASE | O_EXIT)
    def on_stop(p, st):
        if st >> 16 == 7:
            entry = info(p)
            if isinstance(entry, tuple) and entry[1] == OPENAT and mem(p, entry[2][1]) == created:
                os.kill(p, signal.SIGKILL)
                time.sleep(0.2)
                where = '%s %s' % (state(p), siginfo(p))
                result, e = ptrace(SYSCALL, p)
                out.append('  0.2 s after SIGKILL: %s; then PTRACE_SYSCALL for the seccomp stop: %s' % (where, 'ok' if result == 0 else 'refused ' + name(e)))
                return True
            return False
        out.append('  next report: %s' % describe(st))
        return False
    run(pid, on_stop, out)
    out.append('  the new name exists after the run: %s' % os.path.exists(created))
    return out

def part_b(scratch, repo):
    out = ['', 'Part B: the branch\'s NativeTrace (mutation/NativeTrace.java and NativeDomain.java, compiled here) on small targets']
    java = '/opt/java/openjdk/bin/java'
    classes = os.path.join(scratch, 'classes')
    os.mkdir(classes)
    subprocess.run(['/opt/java/openjdk/bin/javac', '--enable-preview', '--release', '21', '-d', classes,
                    os.path.join(repo, 'mutation/NativeDomain.java'), os.path.join(repo, 'mutation/NativeTrace.java')],
                   check=True, capture_output=True)
    closed = os.path.join(scratch, 'closed')
    os.mkdir(closed)
    os.chmod(closed, 0)
    os.symlink('loop', os.path.join(scratch, 'loop'))
    targets = [
        ('B0', 'a read of /etc/hostname', ['cat', '/etc/hostname']),
        ('B2', 'prctl(PR_SET_DUMPABLE, 0), then an open', ['python3', '-c', 'import ctypes; ctypes.CDLL(None).prctl(4,0,0,0,0); open("/etc/hostname").read()']),
        ('B3', 'an orphan that execs and opens after its parent exited', ['bash', '-c', '(sleep 0.3; exec cat /etc/hostname > /dev/null) & exit 0']),
        ('B4', 'an open refused beneath a directory nobody may search (EACCES)', ['cat', os.path.join(closed, 'x')]),
        ('B5', 'an open refused as not a directory (ENOTDIR)', ['cat', '/etc/hostname/x']),
        ('B6', 'an open refused on a symbolic link to itself (ELOOP)', ['cat', os.path.join(scratch, 'loop')]),
        ('B8', 'openat of a relative name against a descriptor that is not open (EBADF)', ['python3', '-c', 'import os\ntry: os.open("x", os.O_RDONLY, dir_fd=99)\nexcept OSError as e: print(e.errno)']),
        ('B9', 'openat of a relative name against a pipe (ENOTDIR)', ['python3', '-c', 'import os\nr, w = os.pipe()\ntry: os.open("x", os.O_RDONLY, dir_fd=r)\nexcept OSError as e: print(e.errno)']),
        ('B10', 'getdents64 on a pipe (ENOTDIR)', ['python3', '-c', 'import ctypes, os; r, w = os.pipe(); b = ctypes.create_string_buffer(4096); print(ctypes.CDLL(None).syscall(217, r, b, 4096))']),
        ('B7', 'a successful exec through /proc/self/fd of a close-on-exec descriptor', ['python3', '-c', 'import os; fd=os.open("/usr/bin/true", os.O_RDONLY|os.O_CLOEXEC); os.execv("/proc/self/fd/%d" % fd, ["true"])']),
    ]
    trials = 10
    for label, what, target in targets:
        record = os.path.join(scratch, label + '.tsv')
        done = subprocess.run([java, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                               'NativeTrace', '--record', record, '--'] + target, capture_output=True, text=True, cwd=scratch)
        lines = open(record).read().splitlines() if os.path.exists(record) else []
        stops = [line for line in done.stderr.splitlines() if line.startswith('STOP')]
        out.append('%s: %s: exit %d; end row %s; %s' % (label, what, done.returncode, 'present' if lines and lines[-1].startswith('end\t') else 'absent', stops[0] if stops else 'no STOP'))
        if label == 'B7':
            for line in lines:
                fields = line.split('\t')
                if len(fields) == 10 and fields[2] == 'execve' and '/proc/' in fields[5]:
                    out.append('    its exec row: result %s, abs %s, real %s, type %s' % (fields[4], fields[5], fields[6], fields[9]))
    loop = os.path.join(scratch, 'loop.sh')
    with open(loop, 'w') as f:
        f.write('sh -c \'while :; do : < /etc/hostname; done\' & p=$!\nsleep 0.3\nkill -9 "$p"\nwait "$p"\nexit 0\n')
    tally = {}
    for trial in range(trials):
        record = os.path.join(scratch, 'B1-%d.tsv' % trial)
        done = subprocess.run([java, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                               'NativeTrace', '--record', record, '--', 'bash', loop], capture_output=True, text=True, cwd=scratch)
        stops = [line for line in done.stderr.splitlines() if line.startswith('STOP')]
        key = 'exit %d, %s' % (done.returncode, stops[0].split(':', 2)[-1].strip().replace(str(scratch), '<scratch>') if stops else 'no STOP')
        key = re.sub(r'pid[= ]\d+', 'pid <pid>', re.sub(r'/proc/\d+', '/proc/<pid>', key))
        tally[key] = tally.get(key, 0) + 1
    out.append('B1: a loop of opens killed by SIGKILL from its parent after 0.3 s, %d runs:' % trials)
    for key in sorted(tally):
        out.append('    %d x %s' % (tally[key], key))
    return out

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    scratch = tempfile.mkdtemp(prefix='m5-f2-race.', dir='/var/tmp')
    started = time.time()
    out = ['uid %d; CapEff %s; Yama ptrace_scope %s; fs.suid_dumpable %s; kernel %s' % (
        os.getuid(), status(os.getpid(), 'CapEff').split('=')[1], open('/proc/sys/kernel/yama/ptrace_scope').read().strip(),
        open('/proc/sys/fs/suid_dumpable').read().strip(), os.uname().release), '', 'Part A: ptrace driven by this probe']
    try:
        with open(os.path.join(scratch, 'marker'), 'w') as f:
            f.write('marker\n')
        out += scenario_kill_at_exit(scratch, BASE, 'A1')
        out += scenario_kill_at_exit(scratch, BASE | O_EXIT, 'A2')
        out += scenario_kill_at_entry(scratch)
        out += scenario_kill_while_running(scratch)
        out += scenario_not_dumpable(scratch)
        xcat = os.path.join(scratch, 'xcat')
        out += scenario_exec(scratch, 'A6: exec of an execute-only copy of cat (mode 0111), which opens marker; NativeTrace\'s options',
                             xcat, [xcat, os.path.join(scratch, 'marker')],
                             prepare=lambda: (shutil.copy('/usr/bin/cat', xcat), os.chmod(xcat, 0o111)))
        out += scenario_exec(scratch, 'A7: exec of a setuid-root binary (/usr/bin/passwd --help) under no_new_privs; NativeTrace\'s options',
                             '/usr/bin/passwd', ['passwd', '--help'])
        out += scenario_orphan(scratch)
        out += scenario_kill_at_fork(scratch)
        out += scenario_stale_resume(scratch)
        out += part_b(scratch, repo)
    finally:
        closed = os.path.join(scratch, 'closed')
        if os.path.exists(closed):
            os.chmod(closed, 0o700)
        shutil.rmtree(scratch)
    out.append('')
    out.append('wall %.1f s; scratch %s removed' % (time.time() - started, scratch.replace(scratch.split('.')[-1], 'XXXXXXXX')))
    text = '\n'.join(out).replace(scratch, '<scratch>') + '\n'
    sys.stdout.write(text)

main()
