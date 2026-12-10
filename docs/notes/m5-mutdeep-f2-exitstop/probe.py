#!/usr/bin/env python3
"""M5-mutdeep-f2, the twenty-second note to the fourth amendment (architect, 2026-10-15): a ptrace request on a tracee
that may no longer be in its stop when the request is made (ESRCH from a strict request), at the exit stop or any other.

Part A drives ptrace itself, as the sixth and seventh notes' probes do (TRACEME and a stop, then no_new_privs and a seccomp
filter returning TRACE for openat and execve, NativeTrace's options with PTRACE_O_TRACEEXIT). Each case holds the stop
under test by not resuming it, makes the event under test happen, and only then makes its requests: the order is forced.
Part B runs the branch's own NativeTrace (compiled from mutation/ at the head, unchanged) on the self-test's crash-table
targets, each many times, and counts its stops by their reads. Part C runs a copy of it in which only lines that print
are added, to read every exit stop's registers and every refused request; with a spin before the exit stop's register
read (a measurement of the window, never a case), and with the note's rule as a prototype.
Everything is made beneath one new directory of /var/tmp and removed at the end; nothing of the checkout is written.
Usage, from the worktree's root (the JDK only in /opt/java/openjdk/bin):
  env -i PATH=/usr/bin:/bin python3 -B docs/notes/m5-mutdeep-f2-exitstop/probe.py [runs-per-row]
"""
import ctypes, errno, os, re, select, shutil, signal, struct, subprocess, sys, tempfile, threading, time
from collections import Counter

libc = ctypes.CDLL(None, use_errno=True)
libc.ptrace.restype = ctypes.c_long
libc.ptrace.argtypes = [ctypes.c_long, ctypes.c_long, ctypes.c_void_p, ctypes.c_void_p]
libc.prctl.restype = ctypes.c_int
libc.prctl.argtypes = [ctypes.c_int, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong, ctypes.c_ulong]
libc.syscall.restype = ctypes.c_long

TRACEME, CONT, GETREGS, SYSCALL = 0, 7, 12, 24
SETOPTIONS, GETEVENTMSG, GETSIGINFO, GET_SYSCALL_INFO = 0x4200, 0x4201, 0x4202, 0x420e
OPTIONS = 1 | 2 | 4 | 8 | 16 | 64 | 128 | 0x100000      # NativeTrace.OPTIONS, as built
WALL = 0x40000000
EVENTS = {1: 'fork', 2: 'vfork', 3: 'clone', 4: 'exec', 6: 'exit', 7: 'seccomp'}
JAVA = '/opt/java/openjdk/bin/java'
JAVAC = '/opt/java/openjdk/bin/javac'
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))


def name(e):
    return errno.errorcode.get(e, str(e))


def ptrace(request, pid, addr=0, data=0):
    ctypes.set_errno(0)
    result = libc.ptrace(request, pid, ctypes.c_void_p(addr), ctypes.c_void_p(data))
    return result, ctypes.get_errno()


def regs(pid):
    buf = ctypes.create_string_buffer(27 * 8)
    result, e = ptrace(GETREGS, pid, 0, ctypes.addressof(buf))
    if result < 0:
        return 'GETREGS refused ' + name(e)
    values = struct.unpack('<27q', buf.raw)
    return 'GETREGS orig_rax=%d rax=%d' % (values[15], values[10])


def eventmsg(pid):
    buf = ctypes.create_string_buffer(8)
    result, e = ptrace(GETEVENTMSG, pid, 0, ctypes.addressof(buf))
    return 'GETEVENTMSG refused ' + name(e) if result < 0 else 'GETEVENTMSG %d' % struct.unpack('<q', buf.raw)[0]


def info(pid):
    buf = ctypes.create_string_buffer(88)
    result, e = ptrace(GET_SYSCALL_INFO, pid, 88, ctypes.addressof(buf))
    return 'GET_SYSCALL_INFO refused ' + name(e) if result < 0 else 'GET_SYSCALL_INFO op %d' % buf.raw[0]


def cont(pid):
    result, e = ptrace(CONT, pid)
    return 'CONT refused ' + name(e) if result < 0 else 'CONT ok'


def state(tid):
    try:
        with open('/proc/%d/stat' % tid) as f:
            text = f.read()
        return text[text.rindex(')') + 2]
    except OSError as e:
        return 'gone(' + name(e.errno) + ')'


def tgid(tid):
    try:
        with open('/proc/%d/status' % tid) as f:
            for line in f:
                if line.startswith('Tgid:'):
                    return line.split()[1]
    except OSError as e:
        return 'refused ' + name(e.errno)
    return 'none'


def describe(st):
    if os.WIFEXITED(st):
        return 'exited %d' % os.WEXITSTATUS(st)
    if os.WIFSIGNALED(st):
        return 'killed by signal %d' % os.WTERMSIG(st)
    event = st >> 16
    if event:
        return 'PTRACE_EVENT_%s stop' % EVENTS.get(event, str(event)).upper()
    return 'signal stop %d' % os.WSTOPSIG(st)


def peek(tid):
    """The report pending for tid, left reportable (WNOWAIT), or none."""
    try:
        result = os.waitid(os.P_PID, tid, os.WSTOPPED | os.WEXITED | os.WNOWAIT | os.WNOHANG | WALL)
    except ChildProcessError:
        return 'no such child'
    if result is None:
        return 'none pending'
    status = result.si_status
    if result.si_code in (os.CLD_EXITED, os.CLD_KILLED, os.CLD_DUMPED):
        return 'pending: termination (si_code %d, status %d)' % (result.si_code, status)
    event = status >> 8
    return 'pending: %s' % ('PTRACE_EVENT_%s stop' % EVENTS[event].upper() if event in EVENTS else 'signal %d' % (status & 0x7f))


def seccomp_filter(calls):
    code = struct.pack('<HBBI', 0x20, 0, 0, 0)
    for i, nr in enumerate(calls):
        code += struct.pack('<HBBI', 0x15, len(calls) - i, 0, nr)
    code += struct.pack('<HBBI', 0x06, 0, 0, 0x7fff0000) + struct.pack('<HBBI', 0x06, 0, 0, 0x7ff00000)
    keep = ctypes.create_string_buffer(code)
    program = ctypes.create_string_buffer(struct.pack('<HxxxxxxQ', len(code) // 8, ctypes.addressof(keep)))
    return keep, program


class Tracee:
    """A traced child under NativeTrace's options and a filter on openat and execve; body(go, report) runs after it."""

    def __init__(self, body, options=OPTIONS, kill_first=False):
        self.go_r, self.go_w = os.pipe()
        self.go2_r, self.go2_w = os.pipe()
        self.rep_r, self.rep_w = os.pipe()
        self.held = {}
        self.log = []
        pid = os.fork()
        if pid == 0:
            try:
                os.close(self.go_w); os.close(self.go2_w); os.close(self.rep_r)
                libc.ptrace(TRACEME, 0, None, None)
                os.kill(os.getpid(), signal.SIGSTOP)
                keep, program = seccomp_filter([257, 59])
                if libc.prctl(38, 1, 0, 0, 0) != 0 or libc.prctl(22, 2, ctypes.addressof(program), 0, 0) != 0:
                    os._exit(90)
                body(self.go_r, self.go2_r, self.rep_w)
                os._exit(0)
            except BaseException:
                os._exit(91)
        self.pid = pid
        os.close(self.go_r); os.close(self.go2_r); os.close(self.rep_w)
        _, st = os.waitpid(pid, WALL)
        assert os.WIFSTOPPED(st) and os.WSTOPSIG(st) == signal.SIGSTOP, st
        if kill_first:
            return
        assert ptrace(SETOPTIONS, pid, 0, options)[0] == 0
        assert ptrace(CONT, pid)[0] == 0

    def go(self, line):
        """'t' and 'e' go to the first pipe (the thread under test), 'g' and 'e2' (sent as 'e') to the second."""
        os.write(self.go2_w if line in ('g', 'e2') else self.go_w, line[0].encode())

    def handle(self, tid, st):
        """Resume a report the case does not hold, as NativeTrace would (no rows kept)."""
        if os.WIFEXITED(st) or os.WIFSIGNALED(st):
            self.log.append('%d %s' % (tid, describe(st)))
            return
        event = st >> 16
        if event == 7:
            ptrace(CONT, tid)
        elif event:
            if event == 4:
                self.log.append('%d exec stop: %s' % (tid, eventmsg(tid)))
            if event == 6:
                self.log.append('%d exit stop: %s' % (tid, regs(tid)))
            ptrace(CONT, tid)
        else:
            sig = os.WSTOPSIG(st)
            ptrace(CONT, tid, 0, 0 if sig in (signal.SIGSTOP, signal.SIGTRAP, signal.SIGTRAP | 0x80) else sig)

    def pump(self, want=None, until_report=False, limit=10.0):
        """Resume every report until want(tid, status) holds (that stop is kept, not resumed) or the report line comes."""
        deadline = time.time() + limit
        line = b''
        while time.time() < deadline:
            try:
                tid, st = os.waitpid(-1, os.WNOHANG | WALL)
            except ChildProcessError:
                return None
            if tid:
                if want and want(tid, st):
                    self.held[tid] = st
                    return tid, st
                self.handle(tid, st)
                continue
            if until_report:
                ready, _, _ = select.select([self.rep_r], [], [], 0.005)
                if ready:
                    line += os.read(self.rep_r, 4096)
                    if line.endswith(b'\n'):
                        return line.decode().split()
            else:
                time.sleep(0.002)
        raise RuntimeError('probe stalled')

    def finish(self, limit=10.0):
        """Resume everything held and every later report until no child is left."""
        for tid in list(self.held):
            ptrace(CONT, tid)
        self.held.clear()
        deadline = time.time() + limit
        while time.time() < deadline:
            try:
                tid, st = os.waitpid(-1, WALL)
            except ChildProcessError:
                return
            self.handle(tid, st)
        raise RuntimeError('probe did not finish')


def is_exit_stop(tid):
    return lambda t, st: t == tid and os.WIFSTOPPED(st) and st >> 16 == 6


# ---- bodies: each runs in the traced child, after its filter ----

def lone_exit_body(go, go2, report):
    """T waits for 't', then ends alone by the raw exit call (60), as a thread's normal end does; the leader waits for
    'g' and then calls exit_group(3), or for nothing (it sleeps until killed)."""
    def t():
        while os.read(go, 1) != b't':
            pass
        libc.syscall(60, 0)
    th = threading.Thread(target=t); th.start()
    os.write(report, ('%d %d\n' % (os.getpid(), th.native_id)).encode())
    while os.read(go2, 1) != b'g':
        pass
    os._exit(3)


def zapped_body(go, go2, report):
    """T blocks in read (never a traced call); the leader calls exit_group(3) at 'g', so T dies in the group's exit."""
    r, w = os.pipe()
    def t():
        os.read(r, 1)
    th = threading.Thread(target=t); th.start()
    os.write(report, ('%d %d\n' % (os.getpid(), th.native_id)).encode())
    while os.read(go2, 1) != b'g':
        pass
    os._exit(3)


def lone_then_exec_body(go, go2, report):
    """T ends alone by the raw exit call (60) at 't'; E execs /usr/bin/true at 'e' (on the second pipe, as 'g' is)."""
    r, w = os.pipe()
    def t():
        while os.read(go, 1) != b't':
            pass
        libc.syscall(60, 0)
    def e():
        while os.read(go2, 1) != b'e':
            pass
        os.execv('/usr/bin/true', ['true'])
    th = threading.Thread(target=t); th.start()
    te = threading.Thread(target=e); te.start()
    os.write(report, ('%d %d %d\n' % (os.getpid(), th.native_id, te.native_id)).encode())
    os.read(r, 1)


def single_exit_body(go, go2, report):
    """One thread only: at 't' it ends by the raw exit call (60), not exit_group."""
    os.write(report, ('%d %d\n' % (os.getpid(), os.getpid())).encode())
    while os.read(go, 1) != b't':
        pass
    libc.syscall(60, 0)


def exec_body_factory(fifo):
    def body(go, go2, report):
        """T blocks in read (plain) or in a traced openat of a FIFO with no writer (fifo given); E execs /usr/bin/true at
        'e', so the exec kills T and the leader (de_thread)."""
        r, w = os.pipe()
        def t():
            if fifo:
                os.open(fifo, os.O_RDONLY)
            else:
                os.read(r, 1)
        def e():
            while os.read(go, 1) != b'e':
                pass
            os.execv('/usr/bin/true', ['true'])
        th = threading.Thread(target=t); th.start()
        te = threading.Thread(target=e); te.start()
        os.write(report, ('%d %d %d\n' % (os.getpid(), th.native_id, te.native_id)).encode())
        os.read(r, 1)
    return body


def part_a(scratch):
    out = []
    def say(text):
        out.append(text); print(text, flush=True)

    say('== Part A: the kernel (forced orders; the tracer holds each stop under test) ==')

    # A1c: a thread's own exit (60), its exit stop received and read at once.
    t = Tracee(lone_exit_body); pid, tid = map(int, t.pump(until_report=True))
    t.go('t'); t.pump(is_exit_stop(tid))
    say('A1c lone exit, read at once: T %s; %s' % (state(tid), regs(tid)))
    t.go('g'); t.finish()
    say('A1c then: %s' % '; '.join(t.log))

    # A1: the same exit stop held; then the leader's exit_group(3); then the requests.
    t = Tracee(lone_exit_body); pid, tid = map(int, t.pump(until_report=True))
    t.go('t'); t.pump(is_exit_stop(tid))
    before = state(tid)
    t.go('g'); time.sleep(0.2)
    say('A1 lone exit held, then a sibling\'s exit_group: T was %s, now %s, Tgid %s; %s; %s; %s; %s; T\'s report %s'
        % (before, state(tid), tgid(tid), regs(tid), eventmsg(tid), info(tid), cont(tid), peek(tid)))
    t.finish()
    say('A1 then: %s' % '; '.join(t.log))

    # A2: the same, ended by an outside SIGKILL to the process.
    t = Tracee(lone_exit_body); pid, tid = map(int, t.pump(until_report=True))
    t.go('t'); t.pump(is_exit_stop(tid))
    os.kill(pid, signal.SIGKILL); time.sleep(0.2)
    say('A2 lone exit held, then SIGKILL from outside: T %s; %s; %s' % (state(tid), regs(tid), cont(tid)))
    t.finish()
    say('A2 then: %s' % '; '.join(t.log))

    # A3: an exit stop entered in the group's exit (exit_group by the leader), then an outside SIGKILL: held.
    t = Tracee(zapped_body); pid, tid = map(int, t.pump(until_report=True))
    t.go('g'); t.pump(is_exit_stop(tid))
    os.kill(pid, signal.SIGKILL); time.sleep(0.2)
    say('A3 group-exit exit stop held, then SIGKILL from outside: T %s; %s' % (state(tid), regs(tid)))
    t.finish()
    say('A3 then: %s' % '; '.join(t.log))

    # A4: a single-threaded process's raw exit (60), then an outside SIGKILL; and its control.
    for kill in (False, True):
        t = Tracee(single_exit_body); pid, tid = map(int, t.pump(until_report=True))
        t.go('t'); t.pump(is_exit_stop(tid))
        if kill:
            os.kill(pid, signal.SIGKILL); time.sleep(0.2)
        say('A4%s single thread raw exit held%s: %s; %s' % ('' if kill else 'c', ', then SIGKILL' if kill else '', regs(tid), cont(tid)))
        t.finish()
        say('A4%s then: %s' % ('' if kill else 'c', '; '.join(t.log)))

    # A5: a thread killed by another thread's exec (de_thread); its exit stop held; then an outside SIGKILL.
    for fifo_case in (False, True):
        for kill in (False, True):
            fifo = None
            if fifo_case:
                fifo = os.path.join(scratch, 'fifo-%d' % kill); os.mkfifo(fifo)
            t = Tracee(exec_body_factory(fifo)); pid, tid, eid = map(int, t.pump(until_report=True))
            label = 'A5%s%s' % ('p' if fifo_case else '', '' if kill else 'c')
            # T blocked in its call: read (plain) or the traced FIFO openat, its seccomp stop resumed by the pump.
            deadline = time.time() + 5
            while time.time() < deadline:
                try:
                    tid_, st_ = os.waitpid(-1, os.WNOHANG | WALL)
                    if tid_:
                        t.handle(tid_, st_); continue
                except ChildProcessError:
                    break
                try:
                    with open('/proc/%d/syscall' % tid) as f:
                        line = f.read().split()
                except OSError:
                    line = []
                if state(tid) == 'S' and line and line[0] == ('257' if fifo_case else '0'):
                    break
                time.sleep(0.005)
            say('%s T blocked in %s' % (label, 'openat (the FIFO, a traced call)' if fifo_case else 'read'))
            t.go('e')
            # E's execve seccomp stop: resume it into the call; de_thread then kills T and the leader.
            t.pump(lambda x, s: x == eid and os.WIFSTOPPED(s) and s >> 16 == 7)
            ptrace(CONT, eid); del t.held[eid]
            t.pump(is_exit_stop(tid))
            if kill:
                os.kill(pid, signal.SIGKILL); time.sleep(0.2)
            say('%s %s killed by E\'s exec, its exit stop held%s: T %s; %s; %s' % (
                label, 'T (in a traced FIFO openat)' if fifo_case else 'T (in read)',
                ', then SIGKILL from outside' if kill else '', state(tid), regs(tid), cont(tid)))
            t.finish()
            say('%s then: %s' % (label, '; '.join(t.log)))

    # A6: the same lone exit stop never received (the tracer does not wait), then the sibling's exit_group.
    t = Tracee(lone_exit_body); pid, tid = map(int, t.pump(until_report=True))
    t.go('t')
    deadline = time.time() + 5
    while not peek(tid).startswith('pending: PTRACE_EVENT_EXIT') and time.time() < deadline:
        time.sleep(0.005)
    first = peek(tid)
    t.go('g'); time.sleep(0.2)
    say('A6 lone exit stop not received: T\'s report %s; after the exit_group: %s' % (first, peek(tid)))
    t.finish()
    say('A6 then: %s' % '; '.join(t.log))

    # A8: a lone exit's stop held, then a sibling's exec, which kills every other thread once and is then made.
    t = Tracee(lone_then_exec_body); pid, tid, eid = map(int, t.pump(until_report=True))
    t.go('t'); t.pump(is_exit_stop(tid))
    t.go('e2')
    t.pump(lambda x, s: x == eid and os.WIFSTOPPED(s) and s >> 16 == 7)
    ptrace(CONT, eid); del t.held[eid]
    deadline = time.time() + 5
    while state(tid) != 'Z' and time.time() < deadline:
        try:
            x, st = os.waitpid(-1, os.WNOHANG | WALL)
            if x:
                t.handle(x, st); continue
        except ChildProcessError:
            break
        time.sleep(0.005)
    say('A8 lone exit held, then a sibling\'s exec: T %s; %s; %s' % (state(tid), regs(tid), cont(tid)))
    t.finish()
    say('A8 then: %s' % '; '.join(t.log))

    # A7: the first stop (NativeTrace's SETOPTIONS) after a SIGKILL.
    t = Tracee(single_exit_body, kill_first=True)
    os.kill(t.pid, signal.SIGKILL); time.sleep(0.2)
    r, e = ptrace(SETOPTIONS, t.pid, 0, OPTIONS)
    say('A7 first stop received, then SIGKILL: SETOPTIONS %s; %s; report %s' % ('ok' if r == 0 else 'refused ' + name(e), cont(t.pid), peek(t.pid)))
    t.finish()
    say('A7 then: %s' % '; '.join(t.log))
    return out


# ---- Parts B and C: the built tracer and a copy that prints ----

UNITS = ['RunCatalog', 'ClassFiles', 'References', 'ControlCheck', 'KeyCode', 'ChangedPaths', 'ShapeCode', 'KeepCode',
         'StoreWalk', 'NativeDomain', 'NativeTrace', 'TraceRecord', 'TraceKinds']


def compile_units(source_dir, classes):
    os.makedirs(classes)
    empty = os.path.join(classes, '..', 'empty-' + os.path.basename(classes)); os.makedirs(empty)
    args = [JAVAC, '--release', '21', '--enable-preview', '-Xlint:-preview', '--class-path', empty, '--source-path', empty, '-d', classes]
    args += [os.path.join(source_dir, u + '.java') for u in UNITS]
    subprocess.run(args, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def instrumented(source):
    """The head's NativeTrace with lines that print added, and two probe-only switches; asserts each anchor once."""
    edits = [
        ('        if(error==3 && !exitStop) return false;\n',
         '        if(error==3) System.err.println("PROBE esrch request "+request+" exitStop "+exitStop);\n'
         '        if(error==3 && !exitStop) return false;\n'),
        ('            int error=NativeDomain.errno(); if(error!=3) throw unreadable(pid,"ptrace resume "+request,error);\n',
         '            int error=NativeDomain.errno(); if(error==3) System.err.println("PROBE esrch resume "+request);\n'
         '            if(error!=3) throw unreadable(pid,"ptrace resume "+request,error);\n'),
        ('        request(12,pid,0,registers,true);\n',
         '        long probeHold=Long.getLong("probe.hold.ns",0L);\n'
         '        if(probeHold>0) { long probeUntil=System.nanoTime()+probeHold; while(System.nanoTime()<probeUntil) Thread.onSpinWait(); }\n'
         '        if(!request(12,pid,0,registers,!Boolean.getBoolean("probe.rule"))) {\n'
         '            boolean execInGroup=false; long g=group(pid);\n'
         '            for(var e:pending.entrySet()) if(e.getValue().call.startsWith("exec") && group(e.getKey())==g) execInGroup=true;\n'
         '            System.err.println("PROBE exit-unread held="+(open!=null || event!=null)+" exec-in-group="+execInGroup);\n'
         '            if(open!=null || event!=null || execInGroup) throw new IOException("pid="+pid+" exit stop not held");\n'
         '            return;\n'
         '        }\n'
         '        boolean probeExec=false; if(Boolean.getBoolean("probe.groups")) { long g=group(pid);\n'
         '            for(var e:pending.entrySet()) if(e.getValue().call.startsWith("exec") && group(e.getKey())==g) probeExec=true; }\n'
         '        System.err.println("PROBE exit nr "+registers.get(ValueLayout.JAVA_LONG,15*8)+" held="+(open!=null || event!=null)+" exec-in-group="+probeExec);\n'),
    ]
    for old, new in edits:
        assert source.count(old) == 1, old
        source = source.replace(old, new)
    return source


def crash_rows(scratch, classes):
    """The self-test's crash table (RunCatalog.crashChecks) on a missing input, as structuralCommand starts each."""
    owner = os.path.join(scratch, 'owner'); os.makedirs(owner, exist_ok=True)
    missing = os.path.join(owner, 'missing-input')
    jdk = '/opt/java/openjdk'
    rows = [
        ('ClassFiles', [missing, 'ExtractionMemo']), ('ControlCheck', [missing]), ('KeyCode', [missing] * 3),
        ('ChangedPaths', [missing] * 3), ('ShapeCode', [missing] * 3), ('KeepCode', [missing] * 3),
        ('NativeDomain', ['--scratch', missing, '--store', missing, '--', '/usr/bin/true']),
        ('NativeTrace', ['--record', os.path.join(missing, 'record'), '--', '/usr/bin/true']),
        ('TraceKinds', ['--record', missing, '--co', owner, '--scratch', owner, '--traces', missing, '--shared', missing,
                        '--jdk', jdk, '--allowed', 'system', '--reader', 'any']),
        ('References', ['check', missing, missing, missing, missing]), ('References', ['reflective', missing, missing, missing, missing]),
    ] + [('StoreWalk', [k, missing, missing]) for k in ('list', 'empty', 'gate-memo', 'same', 'same-times', 'layout')]
    commands = []
    for main, args in rows:
        command = [JAVA]
        if main in ('NativeDomain', 'NativeTrace', 'TraceKinds'):
            command += ['--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData']
        commands.append((main + ('/' + args[0] if main in ('References', 'StoreWalk') else ''), command + ['--class-path', classes, main] + args))
    return owner, commands


def traced(classes, record, command, owner, props=()):
    tracer = [JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', *props, '--class-path', classes,
              'NativeTrace', '--record', record, '--'] + command
    os.makedirs(os.path.dirname(record), exist_ok=True)
    env = {'PATH': '/usr/bin:/bin', 'HOME': os.path.join(owner, 'home'), 'TMPDIR': os.path.join(owner, 'tmp'), 'LANG': 'C.UTF-8'}
    os.makedirs(env['HOME'], exist_ok=True); os.makedirs(env['TMPDIR'], exist_ok=True)
    return subprocess.run(tracer, cwd=owner, env=env, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=120, text=True)


def rows_of(record):
    """The record's rows without their pids and command words: (call, flags, result, path, real, type)."""
    kept = Counter(); end = None
    with open(record, encoding='utf-8') as f:
        for line in f:
            fields = line.rstrip('\n').split('\t')
            if fields[0] == 'end':
                end = fields[2]
            elif len(fields) == 10 and fields[0].isdigit():
                norm = lambda v: re.sub(r'/proc/[0-9]+/', '/proc/N/', v)
                kept[(fields[2], fields[3], fields[4], norm(fields[5]), norm(fields[6]), fields[9])] += 1
    return kept, end


def part_b(scratch, runs):
    out = []
    def say(text):
        out.append(text); print(text, flush=True)
    say('== Part B: the head\'s NativeTrace, unchanged, on the crash table (%d runs per row) ==' % runs)
    classes = os.path.join(scratch, 'head-classes'); compile_units(os.path.join(ROOT, 'mutation'), classes)
    owner, commands = crash_rows(scratch, classes)
    started = time.time(); cpu0 = os.times()
    stops = Counter(); totals = Counter()
    for label, command in commands:
        for i in range(runs):
            record = os.path.join(scratch, 'traces', 'b-%s-%d.tsv' % (label.replace('/', '-'), i))
            os.makedirs(os.path.dirname(record), exist_ok=True)
            result = traced(classes, record, command, owner)
            totals[label] += 1
            stop = [l for l in result.stderr.splitlines() if l.startswith('STOP: native trace')]
            if stop:
                stops[(label, re.sub(r'.* read=', 'read=', stop[0]))] += 1
            os.unlink(record) if os.path.exists(record) else None
    for label, _ in commands:
        found = {k[1]: v for k, v in stops.items() if k[0] == label}
        say('B %-22s %d runs, tracer stops: %s' % (label, totals[label], found if found else 'none'))
    cpu1 = os.times()
    say('B wall %.1f s, children CPU %.1f s' % (time.time() - started, (cpu1.children_user + cpu1.children_system) - (cpu0.children_user + cpu0.children_system)))
    # B2: the TraceKinds row again, with one busy shell loop per core beside it (a busy host, as the forced I6 run's).
    label = 'TraceKinds'; command = dict(commands)[label]
    spinners = [subprocess.Popen(['/bin/sh', '-c', 'while :; do :; done']) for _ in range(os.cpu_count())]
    found = Counter(); exits = Counter()
    try:
        for i in range(runs * 5):
            record = os.path.join(scratch, 'traces', 'b2-%d.tsv' % i)
            result = traced(classes, record, command, owner)
            exits[result.returncode] += 1
            stop = [l for l in result.stderr.splitlines() if l.startswith('STOP: native trace')]
            if stop:
                found[re.sub(r'.* read=', 'read=', stop[0])] += 1
            os.unlink(record) if os.path.exists(record) else None
    finally:
        for p in spinners:
            p.kill(); p.wait()
    say('B2 %-21s %d runs beside %d busy loops: tracer exits %s; tracer stops: %s' % (label, runs * 5, os.cpu_count(), dict(exits), dict(found) if found else 'none'))
    return out, owner, commands


def part_c(scratch, owner, commands, runs):
    out = []
    def say(text):
        out.append(text); print(text, flush=True)
    say('== Part C: a copy that prints (the head\'s code; added prints and two probe switches) ==')
    source = os.path.join(scratch, 'copy-source'); shutil.copytree(os.path.join(ROOT, 'mutation'), source)
    path = os.path.join(source, 'NativeTrace.java')
    with open(path, encoding='utf-8') as f:
        text = f.read()
    with open(path, 'w', encoding='utf-8') as f:
        f.write(instrumented(text))
    classes = os.path.join(scratch, 'copy-classes'); compile_units(source, classes)
    target = dict(commands)['TraceKinds']
    # C1: the natural run: what every exit stop of the target holds.
    nrs = Counter(); esrch = Counter(); exits = Counter(); per_run = Counter(); natural = set()
    for i in range(runs):
        record = os.path.join(scratch, 'traces', 'c1-%d.tsv' % i)
        result = traced(classes, record, target, owner)
        exits[result.returncode] += 1
        lines = [l for l in result.stderr.splitlines() if l.startswith('PROBE ')]
        n = Counter()
        for l in lines:
            if l.startswith('PROBE exit nr '):
                nrs[l.split()[3]] += 1; n[l.split()[3]] += 1
            elif l.startswith('PROBE esrch'):
                esrch[l[len('PROBE '):]] += 1
        per_run[(n['60'], n['231'], sum(n.values()))] += 1
        if os.path.exists(record):
            rows, end = rows_of(record)
            natural.add((frozenset(rows.items()), end))
            os.unlink(record)
    say('C1 TraceKinds missing-input, %d natural runs: tracer exits %s; exit-stop orig_rax %s (60 exit, 231 exit_group, 202 futex, 0 read, 7 poll, 35 nanosleep, 230 clock_nanosleep); per run (exit 60, exit_group 231, all) %s; refused requests %s'
        % (runs, dict(exits), dict(sorted(nrs.items(), key=lambda kv: -kv[1])), dict(per_run), dict(esrch) if esrch else 'none'))
    # C2: a spin before the exit stop's register read widens the window (a measurement of it, never a case).
    for hold in (2_000_000, 20_000_000):
        exits = Counter(); esrch = Counter(); stopped = 0
        for i in range(runs):
            record = os.path.join(scratch, 'traces', 'c2-%d-%d.tsv' % (hold, i))
            result = traced(classes, record, target, owner, props=['-Dprobe.hold.ns=%d' % hold])
            exits[result.returncode] += 1
            for l in result.stderr.splitlines():
                if l.startswith('PROBE esrch'):
                    esrch[l[len('PROBE '):]] += 1
            stopped += any(l.startswith('STOP: native trace') and 'ptrace 12 errno=3' in l for l in result.stderr.splitlines())
            os.unlink(record) if os.path.exists(record) else None
        say('C2 spin %d ms before each exit stop\'s register read, %d runs (as built, strict): tracer exits %s; runs stopped at ptrace 12 errno=3: %d; refused requests %s'
            % (hold // 1_000_000, runs, dict(exits), stopped, dict(esrch) if esrch else 'none'))
    # C3: the note's rule as a prototype, under the same spin: never a stop; the rows equal a natural run's.
    for hold in (0, 20_000_000):
        exits = Counter(); unread = Counter(); same = 0; stopped = 0
        for i in range(runs):
            record = os.path.join(scratch, 'traces', 'c3-%d-%d.tsv' % (hold, i))
            result = traced(classes, record, target, owner, props=['-Dprobe.rule=true', '-Dprobe.hold.ns=%d' % hold])
            exits[result.returncode] += 1
            for l in result.stderr.splitlines():
                if l.startswith('PROBE exit-unread'):
                    unread[l[len('PROBE exit-unread '):]] += 1
            stopped += any(l.startswith('STOP: native trace') for l in result.stderr.splitlines())
            if os.path.exists(record):
                rows, end = rows_of(record)
                same += (frozenset(rows.items()), end) in natural
                os.unlink(record)
        say('C3 the rule as a prototype, spin %d ms, %d runs: tracer exits %s; tracer stops %d; unread exit stops %s; records whose rows (pids masked) and end equal one of C1\'s %d distinct natural records: %d'
            % (hold // 1_000_000, runs, dict(exits), stopped, dict(unread) if unread else 'none', len(natural), same))
    return out


def part_d(scratch, runs):
    """NativeDomain's helper, a JVM that execs its command: the threads its exec kills, and any that end alone then."""
    out = []
    def say(text):
        out.append(text); print(text, flush=True)
    say('== Part D: the domain helper\'s exec (the copy that prints, every exit stop with its group\'s pending exec) ==')
    classes = os.path.join(scratch, 'copy-classes')
    owner = os.path.join(scratch, 'owner')
    dscratch = os.path.join(owner, 'domain-scratch'); dstore = os.path.join(owner, 'domain-store')
    os.makedirs(dscratch, exist_ok=True); os.makedirs(dstore, exist_ok=True)
    command = [JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes,
               'NativeDomain', '--scratch', dscratch, '--store', dstore, '--', '/usr/bin/true']
    exits = Counter(); kinds = Counter(); stops = 0; per_run = Counter()
    for i in range(runs):
        record = os.path.join(scratch, 'traces', 'd-%d.tsv' % i)
        result = traced(classes, record, command, owner, props=['-Dprobe.groups=true'])
        exits[result.returncode] += 1
        stops += any(l.startswith('STOP: native trace') for l in result.stderr.splitlines())
        n = Counter()
        for l in result.stderr.splitlines():
            if l.startswith('PROBE exit nr '):
                f = l.split(); kinds[(f[3], f[5])] += 1; n[f[5]] += 1
        per_run[(n['exec-in-group=true'], n['exec-in-group=false'])] += 1
        os.unlink(record) if os.path.exists(record) else None
    say('D NativeDomain -- /usr/bin/true, %d runs: tracer exits %s; tracer stops %d; exit stops by (orig_rax, exec pending in its group) %s; per run (during an exec, outside one) %s'
        % (runs, dict(exits), stops, dict(sorted(kinds.items(), key=lambda kv: -kv[1])), dict(per_run)))
    return out


def main():
    runs = int(sys.argv[1]) if len(sys.argv) > 1 else 20
    if not os.path.exists(JAVA):
        sys.exit('the JDK is required at ' + JAVA)
    scratch = tempfile.mkdtemp(prefix='m5-f2-exitstop-', dir='/var/tmp')
    started = time.time()
    try:
        part_a(scratch)
        _, owner, commands = part_b(scratch, runs)
        part_c(scratch, owner, commands, runs)
        part_d(scratch, runs)
    finally:
        shutil.rmtree(scratch)
    print('probe wall %.1f s' % (time.time() - started))


if __name__ == '__main__':
    main()
