#!/usr/bin/env python3
"""M5-mutdeep-f2, the seventh note to the fourth amendment (architect, 2026-10-14): a stop the tracer has not yet
received when a SIGKILL ends it, and what a reading of /proc tells about a traced thread's stop.

Part A drives ptrace itself, as the sixth note's probe (docs/notes/m5-mutdeep-f2-race/probe.py) does: PTRACE_TRACEME and a
stop, then no_new_privs and a seccomp filter that returns TRACE for openat, NativeTrace's options with PTRACE_O_TRACEEXIT.
The tracer here does not call wait for the stop under test; it reads the tracee from outside, and peeks at the pending
report with waitid(WNOWAIT), which leaves it reportable. Part B runs the branch's own NativeTrace (compiled from mutation/)
on a Python stand-in. B11 and B13 stop the tracer process with SIGSTOP before the stand-in's call, so the tracer cannot
receive the stop; B12 does not. Everything is made beneath one new directory of /var/tmp and removed at the end.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-unreceived/probe.py
"""
import ctypes, errno, os, shutil, signal, struct, subprocess, sys, tempfile, time

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
libc.prctl.restype = ctypes.c_int
libc.prctl.argtypes = [ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong]

TRACEME, CONT, GETREGS, SYSCALL = 0, 7, 12, 24
SETOPTIONS, GET_SYSCALL_INFO = 0x4200, 0x420e
O_SYSGOOD, O_FORK, O_VFORK, O_CLONE, O_EXEC, O_EXIT, O_SECCOMP, O_EXITKILL = 1, 2, 4, 8, 16, 64, 128, 0x100000
WALL = 0x40000000
OPTIONS = O_SYSGOOD | O_FORK | O_VFORK | O_CLONE | O_EXEC | O_EXIT | O_SECCOMP | O_EXITKILL   # NativeTrace's, as built
OPENAT = 257
EVENTS = {1: 'fork', 2: 'vfork', 3: 'clone', 4: 'exec', 6: 'exit', 7: 'seccomp'}
JAVA = '/opt/java/openjdk/bin/java'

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
    return 'op %d' % buf.raw[0]

def regs(pid):
    buf = ctypes.create_string_buffer(27 * 8)
    result, e = ptrace(GETREGS, pid, 0, ctypes.addressof(buf))
    if result < 0:
        return 'refused ' + name(e)
    values = struct.unpack('<27q', buf.raw)
    return 'orig_rax=%d rax=%d' % (values[15], values[10])

def stat_state(path):
    try:
        with open(path) as f:
            text = f.read()
        return text[text.rindex(')') + 2]
    except OSError as e:
        return 'refused ' + name(e.errno)

def syscall_line(path):
    try:
        with open(path) as f:
            return f.read().strip()
    except OSError as e:
        return 'refused ' + name(e.errno)

def shown(line, address=None):
    """The syscall line with the stack and instruction pointers dropped (they vary), and a named address."""
    fields = line.split()
    if fields and fields[0].lstrip('-').isdigit():
        if fields[0] == '-1':
            return '-1 <sp> <pc>'
        args = fields[1:7]
        if address is not None:
            args = ['<path>' if int(a, 16) == address else a for a in args]
        return ' '.join([fields[0]] + args) + ' <sp> <pc>'
    return line

def reading(pid, tid=None, address=None):
    base = '/proc/%d/task/%d' % (pid, tid or pid)
    return 'stat state %s; syscall %s' % (stat_state(base + '/stat'), shown(syscall_line(base + '/syscall'), address))

def describe(st):
    if os.WIFEXITED(st):
        return 'exited %d' % os.WEXITSTATUS(st)
    if os.WIFSIGNALED(st):
        return 'killed by signal %d' % os.WTERMSIG(st)
    event = st >> 16
    if event:
        return 'PTRACE_EVENT_%s stop' % EVENTS.get(event, str(event)).upper()
    return 'syscall stop' if os.WSTOPSIG(st) == (signal.SIGTRAP | 0x80) else 'signal stop %d' % os.WSTOPSIG(st)

def peek(pid):
    """The report pending for pid, left reportable (WNOWAIT), or none."""
    try:
        result = os.waitid(os.P_PID, pid, os.WSTOPPED | os.WEXITED | os.WNOWAIT | os.WNOHANG | WALL)
    except ChildProcessError:
        return 'no child'
    if result is None:
        return 'none pending'
    status = result.si_status
    event = status >> 8
    return 'pending: si_code %d, status 0x%x (%s)' % (result.si_code, status, 'PTRACE_EVENT_%s' % EVENTS[event].upper() if event in EVENTS else 'signal %d' % (status & 0x7f))

def filter_openat():
    code = (struct.pack('<HBBI', 0x20, 0, 0, 0) + struct.pack('<HBBI', 0x15, 0, 1, OPENAT)
            + struct.pack('<HBBI', 0x06, 0, 0, 0x7ff00000) + struct.pack('<HBBI', 0x06, 0, 0, 0x7fff0000))
    keep = ctypes.create_string_buffer(code)
    program = ctypes.create_string_buffer(struct.pack('<HxxxxxxQ', 4, ctypes.addressof(keep)))
    return keep, program

def start(body):
    """A traced child that runs body(go) after its trace stop; go is the read end of a pipe the probe writes one byte to."""
    go_read, go_write = os.pipe()
    pid = os.fork()
    if pid == 0:
        try:
            os.close(go_write)
            libc.ptrace(TRACEME, 0, None, None)
            os.kill(os.getpid(), signal.SIGSTOP)
            keep, program = filter_openat()
            if libc.prctl(38, 1, 0, 0, 0) != 0 or libc.prctl(22, 2, ctypes.addressof(program), 0, 0) != 0:
                os._exit(90)
            body(go_read)
            os._exit(0)
        except BaseException:
            os._exit(91)
    os.close(go_read)
    _, st = os.waitpid(pid, WALL)
    assert os.WIFSTOPPED(st) and os.WSTOPSIG(st) == signal.SIGSTOP, st
    assert ptrace(SETOPTIONS, pid, 0, OPTIONS)[0] == 0
    assert ptrace(CONT, pid)[0] == 0
    return pid, go_write

def until(test, limit=10.0):
    deadline = time.time() + limit
    while time.time() < deadline:
        value = test()
        if value:
            return value
        time.sleep(0.0005)
    raise TimeoutError('probe condition not reached in %.0f s' % limit)

def drain(pid, out, on_stop=None, limit=10.0):
    """Report every remaining report of pid's tree and resume it, until no child is left."""
    deadline = time.time() + limit
    while True:
        try:
            p, st = os.waitpid(-1, WALL | os.WNOHANG)
        except ChildProcessError:
            return
        if p == 0:
            if time.time() > deadline:
                out.append('  PROBE TIMEOUT')
                return
            time.sleep(0.001)
            continue
        line = '  next report: pid %s: %s' % ('root' if p == pid else 'child %d' % p, describe(st))
        if os.WIFSTOPPED(st) and st >> 16 == 6:
            line += '; registers %s; PTRACE_GET_SYSCALL_INFO %s' % (regs(p), info(p))
        out.append(line)
        if os.WIFSTOPPED(st):
            if on_stop:
                on_stop(p, st)
            event, sig = st >> 16, os.WSTOPSIG(st)
            ptrace(CONT, p, 0, 0 if event or sig in (signal.SIGSTOP, signal.SIGTRAP, signal.SIGTRAP | 0x80) else sig)

def address_of(text):
    buffer = ctypes.create_string_buffer(text.encode())
    return buffer, ctypes.addressof(buffer)

# ---- Part A

def a11(scratch):
    created = os.path.join(scratch, 'a11-created')
    keep, address = address_of(created)
    out = ['A11: SIGKILL at the seccomp stop of openat(new name, O_CREAT|O_WRONLY) before the tracer waited for it']
    def body(go):
        os.read(go, 1)
        libc.syscall(OPENAT, -100, ctypes.c_void_p(address), os.O_CREAT | os.O_WRONLY, 0o600)
    pid, go = start(body)
    os.write(go, b'g')
    until(lambda: stat_state('/proc/%d/stat' % pid) == 't' and syscall_line('/proc/%d/syscall' % pid).startswith('%d ' % OPENAT))
    out.append('  at the stop, read from outside: %s' % reading(pid, address=address))
    out.append('  the report the kernel holds for the tracer: %s' % peek(pid))
    os.kill(pid, signal.SIGKILL)
    out.append('  kill(SIGKILL) returned; the report the kernel holds now: %s' % until(lambda: (lambda p: p if 'EXIT' in p else None)(peek(pid))))
    out.append('  read from outside there: %s' % reading(pid, address=address))
    drain(pid, out)
    out.append('  the new name exists after the run: %s' % os.path.exists(created))
    return out

def a12(scratch):
    """What stat's state and the syscall line show at each kind of point, for one thread, the tracer holding each stop."""
    out = ['A12: /proc/<tid>/stat state and /proc/<tid>/syscall at each kind of point (the tracer received each stop and holds it)']
    created, fifo = os.path.join(scratch, 'a12-created'), os.path.join(scratch, 'a12-fifo')
    os.mkfifo(fifo)
    keep1, created_address = address_of(created)
    keep2, fifo_address = address_of(fifo)
    def body(go):
        os.read(go, 1)
        fd = libc.syscall(OPENAT, -100, ctypes.c_void_p(created_address), os.O_CREAT | os.O_WRONLY, 0o600)
        os.read(go, 1)
        end = time.monotonic() + 0.5
        while time.monotonic() < end:   # user mode (the clock is read through the vDSO)
            pass
        libc.syscall(OPENAT, -100, ctypes.c_void_p(fifo_address), os.O_CREAT | os.O_WRONLY, 0o600)
    pid, go = start(body)
    os.write(go, b'g')
    _, st = os.waitpid(pid, WALL)
    out.append('  (1) %s of openat(new name): %s; name exists: %s' % (describe(st), reading(pid, address=created_address), os.path.exists(created)))
    ptrace(SYSCALL, pid)
    _, st = os.waitpid(pid, WALL)
    out.append('  (2) %s of the same call: %s; name exists: %s' % (describe(st), reading(pid, address=created_address), os.path.exists(created)))
    os.kill(pid, signal.SIGUSR1)
    ptrace(CONT, pid)
    _, st = os.waitpid(pid, WALL)
    out.append('  (3) %s on the way out of the same call (SIGUSR1 sent at (2)): %s; name exists: %s' % (describe(st), reading(pid, address=created_address), os.path.exists(created)))
    ptrace(CONT, pid, 0, 0)
    os.write(go, b'g')
    time.sleep(0.2)
    out.append('  (4) running in user mode, no stop: %s' % reading(pid))
    os.kill(pid, signal.SIGUSR1)
    _, st = os.waitpid(pid, WALL)
    out.append('  (5) %s in user mode: %s' % (describe(st), reading(pid)))
    ptrace(CONT, pid, 0, 0)
    _, st = os.waitpid(pid, WALL)
    out.append('  (6) %s of openat(fifo, O_CREAT|O_WRONLY): %s' % (describe(st), reading(pid, address=fifo_address)))
    ptrace(SYSCALL, pid)
    time.sleep(0.2)
    out.append('  (7) resumed, 0.2 s later, inside the call (a FIFO with no reader): %s; report pending: %s' % (reading(pid, address=fifo_address), peek(pid)))
    os.kill(pid, signal.SIGKILL)
    _, st = os.waitpid(pid, WALL)
    out.append('  (8) after SIGKILL there, %s: registers %s; %s' % (describe(st), regs(pid), reading(pid, address=fifo_address)))
    ptrace(CONT, pid)
    drain(pid, out)
    return out

def a13(scratch):
    out = ['A13: SIGKILL at the fork stop of glibc fork before the tracer waited for it']
    def body(go):
        os.read(go, 1)
        if os.fork() == 0:
            os._exit(0)
        time.sleep(30)
    pid, go = start(body)
    os.write(go, b'g')
    until(lambda: stat_state('/proc/%d/stat' % pid) == 't')
    out.append('  at the stop, read from outside: %s' % reading(pid))
    out.append('  the report the kernel holds: %s' % peek(pid))
    os.kill(pid, signal.SIGKILL)
    out.append('  kill(SIGKILL) returned; the report the kernel holds now: %s' % until(lambda: (lambda p: p if 'EXIT' in p else None)(peek(pid))))
    drain(pid, out)
    return out

def a14(scratch):
    out = ['A14: SIGKILL at the exec stop of execve(/usr/bin/true) before the tracer waited for it (the exec made)']
    def body(go):
        os.read(go, 1)
        os.execv('/usr/bin/true', ['true'])
    pid, go = start(body)
    os.write(go, b'g')
    until(lambda: stat_state('/proc/%d/stat' % pid) == 't')
    out.append('  at the stop, read from outside: %s; exe %s' % (reading(pid), os.readlink('/proc/%d/exe' % pid)))
    out.append('  the report the kernel holds: %s' % peek(pid))
    os.kill(pid, signal.SIGKILL)
    out.append('  kill(SIGKILL) returned; the report the kernel holds now: %s' % until(lambda: (lambda p: p if 'EXIT' in p else None)(peek(pid))))
    drain(pid, out)
    return out

# ---- Part B

STAND_IN = r'''
import ctypes, os, sys, threading, time
libc = ctypes.CDLL(None, use_errno=True)
mode, path = sys.argv[1], sys.argv[2]
keep = ctypes.create_string_buffer(path.encode())
sys.stdout.write('ready %d %d %d\n' % (os.getpid(), threading.get_native_id(), ctypes.addressof(keep))); sys.stdout.flush()
sys.stdin.readline()
if mode == 'open':
    libc.syscall(257, -100, ctypes.c_void_p(ctypes.addressof(keep)), os.O_CREAT | os.O_WRONLY, 0o600)
elif mode == 'fork':
    if os.fork() == 0:
        libc.syscall(257, -100, ctypes.c_void_p(ctypes.addressof(keep)), os.O_CREAT | os.O_WRONLY, 0o600)
        os._exit(0)
time.sleep(30)
'''

def tracer(classes, scratch, label, mode, marker):
    record = os.path.join(scratch, label + '.tsv')
    stand_in = os.path.join(scratch, 'stand_in.py')
    process = subprocess.Popen([JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
                                'NativeTrace', '--record', record, '--', 'python3', '-B', stand_in, mode, marker],
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, cwd=scratch)
    ready = process.stdout.readline().split()
    assert ready and ready[0] == 'ready', ready
    return process, record, int(ready[1]), int(ready[2]), int(ready[3])

def stopped(pid):
    return all(stat_state('/proc/%d/task/%s/stat' % (pid, t)) == 'T' for t in os.listdir('/proc/%d/task' % pid))

def finish(process, record, marker, limit=20.0):
    try:
        process.wait(timeout=limit)
        ended = 'tracer exit %d' % process.returncode
    except subprocess.TimeoutExpired:
        process.kill()
        process.wait()
        ended = 'tracer still running after %.0f s, then killed' % limit
    lines = open(record).read().splitlines() if os.path.exists(record) else []
    uri = 'file://' + marker
    rows = [line.split('\t') for line in lines if len(line.split('\t')) == 10 and line.split('\t')[5] == uri]
    end = [line for line in lines if line.startswith('end\t')]
    stops = [line for line in process.stderr.read().splitlines() if line.startswith('STOP')]
    return ended, rows, end, stops

def b11_b13(classes, scratch, label, mode, nr):
    marker = os.path.join(scratch, label + '-marker')
    what = {'open': 'the stand-in\'s openat(marker, O_CREAT|O_WRONLY)', 'fork': 'the stand-in\'s fork (its child then opens the marker)'}[mode]
    out = ['%s: the built tracer stopped (SIGSTOP) before %s; SIGKILL at its stop; then SIGCONT' % (label, what)]
    process, record, pid, tid, address = tracer(classes, scratch, label, mode, marker)
    os.kill(process.pid, signal.SIGSTOP)
    until(lambda: stopped(process.pid))
    process.stdin.write('go\n'); process.stdin.flush()
    until(lambda: stat_state('/proc/%d/task/%d/stat' % (pid, tid)) == 't' and syscall_line('/proc/%d/task/%d/syscall' % (pid, tid)).split()[0] in nr)
    out.append('  at the stop, read from outside: %s; the tracer\'s state %s' % (reading(pid, tid, address), stat_state('/proc/%d/stat' % process.pid)))
    os.kill(pid, signal.SIGKILL)
    os.kill(process.pid, signal.SIGCONT)
    ended, rows, end, stops = finish(process, record, marker)
    out.append('  %s; end row %s; %s' % (ended, end[0].split('\t', 1)[1].replace('\t', ' ') if end else 'absent', stops[0] if stops else 'no STOP'))
    out.append('  rows naming the marker: %d %s; the marker exists: %s' % (len(rows), [(r[2], r[3], r[4], r[9]) for r in rows], os.path.exists(marker)))
    return out

def b12(classes, scratch, trials=10):
    out = ['B12: the built tracer not stopped; SIGKILL as soon as the stand-in\'s thread is read from outside at a stop in openat(marker, O_CREAT|O_WRONLY); %d runs' % trials]
    tally = {}
    for trial in range(trials):
        marker = os.path.join(scratch, 'b12-%d-marker' % trial)
        process, record, pid, tid, address = tracer(classes, scratch, 'b12-%d' % trial, 'open', marker)
        process.stdin.write('go\n'); process.stdin.flush()
        until(lambda: stat_state('/proc/%d/task/%d/stat' % (pid, tid)) == 't' and syscall_line('/proc/%d/task/%d/syscall' % (pid, tid)).split()[0] == '257')
        os.kill(pid, signal.SIGKILL)
        ended, rows, end, stops = finish(process, record, marker)
        key = '%s, %d row(s) naming the marker %s, marker exists %s, %s' % (ended, len(rows), sorted(r[4] for r in rows), os.path.exists(marker), stops[0] if stops else 'no STOP')
        tally[key] = tally.get(key, 0) + 1
    for key in sorted(tally):
        out.append('    %d x %s' % (tally[key], key))
    return out

def part_b(scratch, repo):
    out = ['', 'Part B: the branch\'s NativeTrace (mutation/NativeTrace.java and NativeDomain.java at %s, compiled here) on a Python stand-in'
           % subprocess.run(['git', 'rev-parse', '--short', 'HEAD'], capture_output=True, text=True, cwd=repo).stdout.strip()]
    classes = os.path.join(scratch, 'classes')
    os.mkdir(classes)
    subprocess.run(['/opt/java/openjdk/bin/javac', '--enable-preview', '--release', '21', '-d', classes,
                    os.path.join(repo, 'mutation/NativeDomain.java'), os.path.join(repo, 'mutation/NativeTrace.java')],
                   check=True, capture_output=True)
    with open(os.path.join(scratch, 'stand_in.py'), 'w') as f:
        f.write(STAND_IN)
    out += b11_b13(classes, scratch, 'B11', 'open', {'257'})
    out += b12(classes, scratch)
    out += b11_b13(classes, scratch, 'B13', 'fork', {'56', '57', '435'})
    return out

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    scratch = tempfile.mkdtemp(prefix='m5-f2-unreceived.', dir='/var/tmp')
    started = time.time()
    out = ['uid %d; Yama ptrace_scope %s; kernel %s; nproc %d; load at start %s' % (
        os.getuid(), open('/proc/sys/kernel/yama/ptrace_scope').read().strip(), os.uname().release, os.cpu_count(),
        open('/proc/loadavg').read().split()[0]), '', 'Part A: ptrace driven by this probe']
    try:
        out += a11(scratch)
        out += a12(scratch)
        out += a13(scratch)
        out += a14(scratch)
        out += part_b(scratch, repo)
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('wall %.1f s; load at end %s; scratch removed' % (time.time() - started, open('/proc/loadavg').read().split()[0]))
    sys.stdout.write('\n'.join(out).replace(scratch, '<scratch>') + '\n')

main()
