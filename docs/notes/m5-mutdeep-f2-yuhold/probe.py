#!/usr/bin/env python3
"""M5-mutdeep-f2, the twenty-second note's amendment of 2026-10-15 (architect): can each of (ю1) to (ю12) be forced with
the held copy, and what does (ю4) need?

The held copy is the head's mutation/NativeTrace.java with two exact substitutions (each must match once): both `waitFor`
calls of `run` (the first report's and the loop's) go through Hold.next, a small class beside it. Before each wait4 the
copy writes `wait <pid of the last report passed to run's body>` on a FIFO, after it `report <pid> <status>`, and reads
one byte back:
  c  at `wait`: call wait4; at `report`: pass the report to run's body, as the head does;
  d  at `report` only, an exit-event stop, nothing deferred: keep (pid, status), pass nothing, write `wait` again;
  r  at `wait` only, a report deferred: pass the kept report to run's body in place of a wait4 (its status written back);
anything else, a release with nothing kept, or a wait4 that returns the kept pid: the copy stops (exit 2, "held copy").
Run's body, every request and every resume are the head's bytes. Nothing of the copy is committed.

The stand-in (YuStand, Java, starting no other process) has T, E and M, each moved by one byte on its own FIFO; the case
here is a Python driver that answers the copy's lines, writes those bytes, sends signals (ordered by kill's return) and
reads /proc/<tid>/stat, /proc/<tid>/syscall and /proc/<pid>/comm until a named state. No sleep, timer or count orders
anything; each wait has a limit (20 s) that only ends a run as a failure ("LIMIT"), never a pass.
(ю3) runs the head's tracer, unchanged, held by SIGSTOP as H1's cases hold it.
One more tree, `cleanup`, is the held copy with a third substitution, a prototype of the proposed Ю6 in run's finally
(after its kill, it resumes every task it knows, results not read, before it waits for them); only the row so named runs
it. At a limit the probe prints where the tracer waits (its NativeTrace.run frame, by jstack on its pid) and the states of
the stand-in's tasks.

The outcomes are the head's (Ю1 to Ю4 are not built): the probe shows each order happens as its row says, and what the
head then does, against each row's "on the head" column. Everything is made beneath one new directory of /var/tmp and
removed at the end; nothing of the checkout is written. No achates command, no Gradle.
Usage, from the worktree's root (the JDK only in /opt/java/openjdk/bin):
  env -i PATH=/usr/bin:/bin python3 -B docs/notes/m5-mutdeep-f2-yuhold/probe.py [runs-per-row]
"""
import os, re, select, shutil, signal, subprocess, sys, tempfile, time
from collections import Counter

JAVA = '/opt/java/openjdk/bin/java'
JAVAC = '/opt/java/openjdk/bin/javac'
ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__)))))
FLAGS = ['--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData']
UNITS = ['RunCatalog', 'ClassFiles', 'References', 'ControlCheck', 'KeyCode', 'ChangedPaths', 'ShapeCode', 'KeepCode',
         'StoreWalk', 'NativeDomain', 'NativeTrace', 'TraceRecord', 'TraceKinds']
LIMIT = 20.0

# wait4 statuses: an event stop is (event << 16) | (SIGTRAP << 8) | 0x7f; TRACESYSGOOD's syscall stop is (0x85 << 8) | 0x7f.
EXIT, SECCOMP, SYSCALL, CLONE, EXEC, SIGSTOP_STOP = (6 << 16) | 0x57f, (7 << 16) | 0x57f, 0x857f, (3 << 16) | 0x57f, (4 << 16) | 0x57f, 0x137f

SUBSTITUTIONS = [
    ('long first=waitFor(-1,status);', 'long first=Hold.next(status);'),
    ('long pid=waitFor(-1,status);', 'long pid=Hold.next(status);'),
]
# The proposed rule for the stop's cleanup, as a prototype on the held copy only (never a case's copy): after its kill, the
# cleanup resumes every task it knows, results not read, before it waits for them.
CLEANUP = ('for (long pid : known) NativeDomain.call(200,pid,9);',
           'for (long pid : known) { NativeDomain.call(200,pid,9); NativeDomain.call(101,7,pid,0,0); }')

HOLD = r'''import java.io.*;
import java.lang.foreign.*;

/** The held copy's handshake (probe only): a line before and after each wait4 of run, one byte back. */
final class Hold {
    static BufferedWriter lines; static InputStream answers;
    static long last, deferred; static int kept;
    static int ask(String line) throws IOException {
        if(lines==null) {
            String dir=System.getProperty("hold.dir");
            lines=new BufferedWriter(new OutputStreamWriter(new FileOutputStream(dir+"/lines"),"UTF-8"));
            answers=new FileInputStream(dir+"/answers");
        }
        lines.write(line); lines.write('\n'); lines.flush();
        int b=answers.read(); if(b<0) throw new IOException("held copy: answers ended"); return b;
    }
    static long next(MemorySegment status) throws Throwable {
        for(;;) {
            int a=ask("wait "+last);
            if(a=='r') {
                if(deferred==0) throw new IOException("held copy: release with nothing kept");
                long pid=deferred; deferred=0; status.set(ValueLayout.JAVA_INT,0,kept); last=pid; return pid;
            }
            if(a!='c') throw new IOException("held copy: answer "+a+" at wait");
            long pid=NativeTrace.waitFor(-1,status); int value=status.get(ValueLayout.JAVA_INT,0);
            if(pid==deferred) throw new IOException("held copy: a report of the kept pid "+pid);
            int b=ask("report "+pid+" "+value);
            if(b=='c') { last=pid; return pid; }
            if(b=='d' && deferred==0 && (value&255)==127 && (value>>>16)==6) { deferred=pid; kept=value; continue; }
            throw new IOException("held copy: answer "+b+" at report "+pid+" "+value);
        }
    }
}
'''

STAND = r'''import java.lang.foreign.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.*;

/** The probe's stand-in: T, E and M, each moved by one byte on its own FIFO; every pointer and downcall made before. */
public final class YuStand {
    static final Arena GLOBAL=Arena.global();
    static long fifo(Path path) throws Throwable {
        return NativeDomain.require(NativeDomain.call(257,-100,NativeDomain.path(path).address(),2|0x80000,0),"open "+path);
    }
    static void await(long fd,long buffer) throws Throwable {
        for(;;) {
            long n=NativeDomain.call(0,fd,buffer,1);
            if(n==1) return;
            if(n<0 && NativeDomain.errno()==4) continue;
            throw new java.io.IOException("control read "+n);
        }
    }
    static void warm() throws Throwable { for(int i=0;i<=6;i++) NativeDomain.call(39,new long[i]); NativeDomain.errno(); }
    public static void main(String[] args) throws Throwable {
        String mode=args[0]; Path dir=Path.of(args[1]);
        long tfd=fifo(dir.resolve("t.fifo")), efd=fifo(dir.resolve("e.fifo")), gfd=fifo(dir.resolve("g.fifo"));
        long tbuf=GLOBAL.allocate(8,8).address(), ebuf=GLOBAL.allocate(8,8).address(), gbuf=GLOBAL.allocate(8,8).address(), cbuf=GLOBAL.allocate(8,8).address();
        long marker=NativeDomain.path(dir.resolve("marker")).address(), opened=NativeDomain.path(dir.resolve("t-open.fifo")).address();
        var pair=GLOBAL.allocate(8,4); NativeDomain.require(NativeDomain.call(22,pair.address()),"pipe"); long pipe=pair.get(ValueLayout.JAVA_INT,0);
        List<String> exec=mode.equals("exec-leader") ? List.of("/usr/bin/env","/usr/bin/true") : List.of("/usr/bin/true");
        long image=NativeDomain.path(Path.of(exec.getFirst())).address(), argv=NativeDomain.vector(exec).address();
        List<String> values=new ArrayList<>(); new TreeMap<>(System.getenv()).forEach((k,v) -> values.add(k+"="+v));
        long env=NativeDomain.vector(values).address();
        warm();
        long[] tids=new long[2]; var ready=new CountDownLatch(2); var failure=new AtomicReference<Throwable>();
        Thread child=Thread.ofPlatform().unstarted(() -> { try { NativeDomain.call(0,pipe,cbuf,1); } catch(Throwable x) { failure.set(x); } });
        Thread t=Thread.ofPlatform().unstarted(() -> {
            try {
                warm(); tids[0]=NativeDomain.call(186);
                switch(mode) {
                    case "lone","lone-exec","exec","exec-leader" -> {
                        NativeDomain.close(NativeDomain.require(NativeDomain.call(257,-100,marker,64|1|0x80000,0600),"marker open"));
                        ready.countDown(); await(tfd,tbuf);
                    }
                    case "fifo-exec" -> { ready.countDown(); NativeDomain.call(257,-100,opened,0,0); }
                    case "read-exec" -> { ready.countDown(); NativeDomain.call(0,pipe,tbuf,1); }
                    case "open" -> {
                        ready.countDown(); await(tfd,tbuf);
                        NativeDomain.require(NativeDomain.call(257,-100,marker,64|1,0600),"marker open"); await(tfd,tbuf);
                    }
                    case "clone" -> { ready.countDown(); await(tfd,tbuf); child.start(); await(tfd,tbuf); }
                    default -> throw new java.io.IOException("mode "+mode);
                }
            } catch(Throwable x) { failure.set(x); ready.countDown(); }
        });
        Thread e=Thread.ofPlatform().unstarted(() -> {
            try {
                warm(); tids[1]=NativeDomain.call(186); ready.countDown(); await(efd,ebuf);
                NativeDomain.require(NativeDomain.call(59,image,argv,env),"execve");
            } catch(Throwable x) { failure.set(x); }
        });
        t.start(); e.start(); ready.await();
        if(failure.get()!=null) throw failure.get();
        System.out.println("ready "+NativeDomain.call(39)+" "+tids[0]+" "+tids[1]+" "+NativeDomain.call(186)); System.out.flush();
        await(gfd,gbuf); NativeDomain.call(231,3);
    }
}
'''


class Limit(Exception):
    pass


def state(tid):
    try:
        with open('/proc/%d/stat' % tid) as f:
            text = f.read()
        return text[text.rindex(')') + 2]
    except OSError:
        return '-'


def syscall(tid):
    try:
        with open('/proc/%d/syscall' % tid) as f:
            return f.read().split()
    except OSError:
        return []


def comm(pid):
    try:
        with open('/proc/%d/comm' % pid) as f:
            return f.read().strip()
    except OSError:
        return '-'


def until(predicate, what):
    """A bound on a sure event: the limit ends the run as a failure, never a pass."""
    deadline = time.time() + LIMIT
    while True:
        value = predicate()
        if value:
            return value
        if time.time() > deadline:
            raise Limit(what)
        time.sleep(0.001)


def compile_tree(scratch, name, held, cleanup=False):
    source = os.path.join(scratch, name + '-source'); shutil.copytree(os.path.join(ROOT, 'mutation'), source)
    files = [os.path.join(source, u + '.java') for u in UNITS] + [os.path.join(source, 'YuStand.java')]
    with open(files[-1], 'w') as f:
        f.write(STAND)
    if held:
        path = os.path.join(source, 'NativeTrace.java')
        with open(path) as f:
            text = f.read()
        for old, new in SUBSTITUTIONS + ([CLEANUP] if cleanup else []):
            if text.count(old) != 1:
                raise SystemExit('substitution does not match once: ' + old)
            text = text.replace(old, new)
        with open(path, 'w') as f:
            f.write(text)
        files.append(os.path.join(source, 'Hold.java'))
        with open(files[-1], 'w') as f:
            f.write(HOLD)
    classes = os.path.join(scratch, name + '-classes'); os.makedirs(classes)
    empty = os.path.join(scratch, name + '-empty'); os.makedirs(empty)
    subprocess.run([JAVAC, '--release', '21', '--enable-preview', '-Xlint:-preview', '--class-path', empty, '--source-path', empty,
                    '-d', classes] + files, check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return classes


class Run:
    def __init__(self, scratch, classes, mode, held, label):
        self.dir = tempfile.mkdtemp(prefix=label + '-', dir=scratch)
        for name in ('t.fifo', 'e.fifo', 'g.fifo', 't-open.fifo', 'lines', 'answers'):
            os.mkfifo(os.path.join(self.dir, name))
        env = {'PATH': '/usr/bin:/bin', 'HOME': os.path.join(self.dir, 'home'), 'TMPDIR': os.path.join(self.dir, 'tmp'), 'LANG': 'C.UTF-8'}
        os.makedirs(env['HOME']); os.makedirs(env['TMPDIR'])
        self.record = os.path.join(self.dir, 'record')
        props = ['-Dhold.dir=' + self.dir] if held else []
        command = [JAVA, *FLAGS, *props, '--class-path', classes, 'NativeTrace', '--record', self.record, '--',
                   JAVA, *FLAGS, '--class-path', classes, 'YuStand', mode, self.dir]
        self.err = open(os.path.join(self.dir, 'stderr'), 'w')
        self.proc = subprocess.Popen(command, cwd=self.dir, env=env, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE,
                                     stderr=self.err, start_new_session=True)
        self.held = held
        self.lines = os.open(os.path.join(self.dir, 'lines'), os.O_RDWR | os.O_NONBLOCK) if held else None
        self.answers = os.open(os.path.join(self.dir, 'answers'), os.O_RDWR) if held else None
        self.buffer = b''; self.out = b''; self.ready = None; self.last = None
        # Each control FIFO opened read-write here too, so a write never blocks on the stand-in's open.
        self.control = {c: os.open(os.path.join(self.dir, c + '.fifo'), os.O_RDWR) for c in 'teg'}

    def poll(self, timeout):
        fds = [self.proc.stdout.fileno()] + ([self.lines] if self.held else [])
        readable, _, _ = select.select(fds, [], [], timeout)
        for fd in readable:
            try:
                data = os.read(fd, 4096)
            except BlockingIOError:
                continue
            if fd == self.lines:
                self.buffer += data
            else:
                self.out += data
        if self.ready is None and b'\n' in self.out:
            words = self.out.split(b'\n', 1)[0].decode().split()
            if words and words[0] == 'ready':
                self.ready = dict(zip(('pid', 'T', 'E', 'M'), map(int, words[1:])))

    def pump(self, wanted=lambda line: False, done=lambda: False, what='a line'):
        """Answer c to every line until wanted(line) (left unanswered: the copy is held there) or done()."""
        deadline = time.time() + LIMIT
        while True:
            if b'\n' in self.buffer:
                line, self.buffer = self.buffer.split(b'\n', 1); line = line.decode()
                self.last = line
                if wanted(line):
                    return line
                os.write(self.answers, b'c')
                continue
            if done():
                return None
            if self.proc.poll() is not None:
                self.poll(0)
                if b'\n' not in self.buffer:
                    raise Limit('tracer ended before ' + what)
                continue
            if time.time() > deadline:
                raise Limit(what)
            self.poll(0.02)

    def wait_ready(self):
        if self.held:
            self.pump(done=lambda: self.ready is not None, what='the ready line')
        else:
            until(lambda: (self.poll(0.02), self.ready)[1], 'the ready line')
        return self.ready

    def send(self, c):
        os.write(self.control[c], c.encode())

    def answer(self, b):
        os.write(self.answers, b)

    def finish(self):
        if self.held:
            deadline = time.time() + LIMIT
            while self.proc.poll() is None or b'\n' in self.buffer:
                if b'\n' in self.buffer:
                    line, self.buffer = self.buffer.split(b'\n', 1); self.last = line.decode()
                    os.write(self.answers, b'c'); continue
                if time.time() > deadline:
                    raise Limit('the tracer\'s end')
                self.poll(0.02)
        code = self.proc.wait(timeout=LIMIT)
        self.err.close()
        with open(os.path.join(self.dir, 'stderr')) as f:
            stops = [l.strip() for l in f if l.startswith('STOP')]
        rows, end = [], None
        if os.path.exists(self.record):
            with open(self.record) as f:
                for line in f:
                    fields = line.rstrip('\n').split('\t')
                    if fields[0] == 'end':
                        end = int(fields[2])
                    elif len(fields) == 10 and fields[0].isdigit():
                        rows.append(fields)
        return code, stops, rows, end

    def kill(self):
        try:
            os.killpg(self.proc.pid, signal.SIGCONT); os.killpg(self.proc.pid, signal.SIGKILL)
        except ProcessLookupError:
            pass
        self.proc.wait()
        for fd in [self.lines, self.answers, *self.control.values()]:
            if fd is not None:
                os.close(fd)


def where(run):
    """At a limit: the tracer's run frame (jstack, by pid) and the stand-in's tasks' states."""
    out = subprocess.run([JAVA[:-4] + 'jstack', str(run.proc.pid)], capture_output=True, text=True, timeout=60).stdout
    frames = [l.strip() for l in out.splitlines() if l.strip().startswith('at NativeTrace.run')]
    tasks = []
    if run.ready:
        try:
            tasks = sorted(os.listdir('/proc/%d/task' % run.ready['pid']))
        except OSError:
            pass
    return 'tracer %s; stand-in tasks %s' % (frames[:1] or ['no run frame'],
                                             ', '.join('%s %s' % (state(int(t)), (syscall(int(t)) or ['-'])[0]) for t in tasks) or 'none')


def is_report(pid, status):
    return lambda line: line == 'report %d %d' % (pid, status)


def short(stop, ready):
    """The stop's read and errno, or its whole message, without commands; a stand-in's tid named by its role."""
    roles = {}
    for role in ('pid', 'M', 'E', 'T'):
        if ready and role in ready:
            roles[str(ready[role])] = 'P' if role == 'pid' else role
    name = lambda m: roles.get(m.group(0), 'N')
    m = re.search(r'pid=(\d+) .*read=(.*?) errno=(\d+)', stop)
    if m:
        return 'pid=%s read=%s errno=%s' % (roles.get(m.group(1), 'N'), re.sub(r'\d+', name, m.group(2)) if '/proc/' in m.group(2) else m.group(2), m.group(3))
    return re.sub(r'(?<=pid[= ])\d+', name, re.sub(r'command=\[.*?\] ', '', stop.replace('STOP: native trace: java.io.IOException: ', '')))


def marker_rows(rows, d):
    return [(r[2], r[4]) for r in rows if r[5].endswith('/marker') or r[5].endswith('/t-open.fifo')]


def exec_rows(rows):
    return [(r[2], r[4], r[5].rsplit('/', 1)[-1]) for r in rows if r[2] in ('execve', 'execveat')]


def tracer_tasks_stopped(pid):
    try:
        tasks = os.listdir('/proc/%d/task' % pid)
    except OSError:
        return False
    return tasks and all(state(int(t)) == 'T' for t in tasks)


# ---- the rows; each returns (observations, outcome) ----

def row_yu1(run, how):
    r = run.wait_ready(); T = r['T']
    run.send('t')
    run.pump(is_report(T, EXIT), what="T's exit report")
    obs = ['held at T\'s exit report, T %s %s' % (state(T), (syscall(T) or ['-'])[0])]
    if how == 'exit_group':
        run.send('g')
    else:
        os.kill(r['pid'], signal.SIGKILL)
    until(lambda: state(T) == 'Z', 'T Z while held')
    obs.append('%s, T Z while held' % how)
    run.answer(b'c')
    return obs


def row_yu3(run):
    r = run.wait_ready(); T = r['T']
    os.kill(run.proc.pid, signal.SIGSTOP)
    until(lambda: tracer_tasks_stopped(run.proc.pid), 'the tracer stopped')
    run.send('t')
    until(lambda: state(T) == 't' and syscall(T)[:1] == ['60'], 'T t at exit')
    obs = ['tracer stopped; T t, syscall %s' % syscall(T)[0]]
    run.send('g')
    until(lambda: state(T) == 'Z', 'T Z')
    obs.append('exit_group, T Z, tracer still T: %s' % tracer_tasks_stopped(run.proc.pid))
    os.kill(run.proc.pid, signal.SIGCONT)
    return obs


def row_yu4_plain(run):
    """The builder's reading: the FIFO-only copy held at T's exit report, then E's exec."""
    r = run.wait_ready(); T, E = r['T'], r['E']
    run.send('t')
    run.pump(is_report(T, EXIT), what="T's exit report")
    run.send('e')
    until(lambda: state(E) == 't' and syscall(E)[:1] == ['59'], 'E at its execve seccomp stop')
    obs = ['held at T\'s exit report; E t at syscall 59 (its seccomp stop, not received); T %s' % state(T)]
    run.answer(b'c')
    return obs


def row_yu4(run):
    r = run.wait_ready(); T, E = r['T'], r['E']
    run.send('t')
    run.pump(is_report(T, EXIT), what="T's exit report")
    obs = ['T\'s exit report kept (d), T %s' % state(T)]
    run.answer(b'd')
    run.send('e')
    run.pump(lambda line: line == 'report %d %d' % (E, SECCOMP) and syscall(E)[:1] == ['59'], what="E's execve seccomp report")
    run.answer(b'c')
    line = run.pump(lambda line: True, what='the next wait')
    if line != 'wait %d' % E:
        raise Limit('expected wait %d, got %s' % (E, line))
    until(lambda: state(T) == 'Z', 'T Z while held at wait')
    obs.append('E\'s execve entry passed (c); held at "wait E"; T Z; E %s' % state(E))
    run.answer(b'r')
    return obs


def blocked(T, nr):
    return lambda: state(T) == 'S' and syscall(T)[:1] == [nr]


def row_yu5(run, nr):
    r = run.wait_ready(); T = r['T']
    run.pump(done=blocked(T, nr), what='T blocked in %s' % nr)
    obs = ['T S in %s' % ('openat (FIFO)' if nr == '257' else 'read')]
    run.send('e')
    run.pump(is_report(T, EXIT), what="T's exit report")
    obs.append('held at T\'s exit report (killed by E\'s exec), T %s' % state(T))
    os.kill(r['pid'], signal.SIGKILL)
    until(lambda: state(T) == 'Z', 'T Z while held')
    obs.append('kill, T Z while held')
    run.answer(b'c')
    return obs


def row_yu6(run):
    r = run.wait_ready(); T, E = r['T'], r['E']
    run.pump(done=blocked(T, '257'), what='T blocked in openat')
    run.send('e')
    run.pump(lambda line: line == 'report %d %d' % (E, SECCOMP) and syscall(E)[:1] == ['59'], what="E's execve seccomp report")
    run.answer(b'c')
    line = run.pump(lambda line: True, what='the next wait')
    if line != 'wait %d' % E:
        raise Limit('expected wait %d, got %s' % (E, line))
    until(lambda: state(T) == 't', 'T t after S')
    obs = ['held at "wait E"; T t after S (syscall %s)' % (syscall(T) or ['-'])[0]]
    os.kill(r['pid'], signal.SIGKILL)
    until(lambda: state(T) == 'Z', 'T Z while held')
    obs.append('kill, T Z while held')
    run.answer(b'c')
    return obs


def row_yu8(run, at):
    r = run.wait_ready(); T = r['T']
    run.send('t')
    def creat(line):
        words = syscall(T)
        return line == 'report %d %d' % (T, SECCOMP) and len(words) > 3 and words[0] == '257' and int(words[3], 16) & 64
    run.pump(creat, what="T's O_CREAT open's seccomp report")
    obs = []
    if at == 'exit':
        run.answer(b'c')
        run.pump(is_report(T, SYSCALL), what="T's open's syscall exit report")
        obs.append('held at the open\'s syscall exit stop; marker %s' % ('present' if os.path.exists(os.path.join(run.dir, 'marker')) else 'absent'))
    else:
        obs.append('held at the open\'s seccomp stop; marker %s' % ('present' if os.path.exists(os.path.join(run.dir, 'marker')) else 'absent'))
    os.kill(r['pid'], signal.SIGKILL)
    run.answer(b'c')
    return obs


def row_yu10(run):
    r = run.wait_ready(); T = r['T']
    run.send('t')
    run.pump(lambda line: line == 'report %d %d' % (T, CLONE) and syscall(T)[:1] in (['56'], ['435']), what="T's clone report")
    obs = ['held at T\'s clone event, syscall %s' % syscall(T)[0]]
    os.kill(r['pid'], signal.SIGKILL)
    run.answer(b'c')
    return obs


def row_yu11(run):
    r = run.wait_ready(); pid = r['pid']
    run.send('e')
    run.pump(lambda line: line == 'report %d %d' % (pid, EXEC) and comm(pid) == 'true', what='the exec stop into true')
    obs = ['held at the exec stop into true, reported under the group\'s pid']
    os.kill(pid, signal.SIGKILL)
    run.answer(b'c')
    return obs


def row_yu12(run):
    line = run.pump(lambda line: line.startswith('report '), what='the first report')
    words = line.split(); child, status = int(words[1]), int(words[2])
    obs = ['held at the first report (status %#x, %s)' % (status, 'SIGSTOP stop' if status == SIGSTOP_STOP else 'other')]
    os.kill(child, signal.SIGKILL)
    run.answer(b'c')
    return obs


ROWS = [
    ('ю1', 'lone', 'copy', lambda run: row_yu1(run, 'exit_group'), 'head: ptrace 12 errno=3'),
    ('ю2', 'lone', 'copy', lambda run: row_yu1(run, 'kill'), 'head: ptrace 12 errno=3'),
    ('ю3', 'lone', 'head', row_yu3, 'head passes: end 3, the marker row once, no stop'),
    ('ю4, the FIFO-only copy', 'lone-exec', 'copy', row_yu4_plain, 'the builder\'s reading: E cannot pass its seccomp stop while the copy is held'),
    ('ю4, one exit stop kept', 'lone-exec', 'copy', row_yu4, 'head: ptrace 12 errno=3'),
    ('ю5', 'fifo-exec', 'copy', lambda run: row_yu5(run, '257'), 'head: ptrace 12 errno=3'),
    ('ю6', 'fifo-exec', 'copy', row_yu6, 'head (read, not run): the openat\'s row with -38 and an end row'),
    ('ю7', 'read-exec', 'copy', lambda run: row_yu5(run, '0'), 'head: ptrace 12 errno=3'),
    ('ю8', 'open', 'copy', lambda run: row_yu8(run, 'seccomp'), 'X2: the row once, -38, the name absent; end 137'),
    ('ю9', 'open', 'copy', lambda run: row_yu8(run, 'exit'), 'X2: the row once with its descriptor; end 137'),
    ('ю10', 'clone', 'copy', row_yu10, 'X2: the child attributed and released; end 137'),
    ('ю11, a non-leader\'s exec', 'exec', 'copy', row_yu11, 'the note: the exec\'s row and the new command; end 137 (X2: a stop, exit 2)'),
    ('ю11, a non-leader\'s exec, the cleanup prototype', 'exec', 'cleanup', row_yu11, 'X2: a stop, exit 2, named'),
    ('ю11, the leader\'s exec', 'exec-leader', 'copy', row_yu11, 'the note: the exec\'s row and the new command; end 137'),
    ('ю12', 'lone', 'copy', row_yu12, 'Ю3: exit 2, ptrace 16896 errno=3'),
]


def main():
    runs = int(sys.argv[1]) if len(sys.argv) > 1 else 3
    scratch = tempfile.mkdtemp(prefix='m5f2-yuhold-', dir='/var/tmp')
    started = time.time(); cpu0 = os.times()
    try:
        print('== The held copy and the stand-in, compiled from mutation/ at the head (%d runs per row) ==' % runs, flush=True)
        held = compile_tree(scratch, 'copy', True)
        head = compile_tree(scratch, 'head', False)
        cleanup = compile_tree(scratch, 'cleanup', True, cleanup=True)
        print('substitutions: %s' % '; '.join('%s -> %s' % s for s in SUBSTITUTIONS), flush=True)
        print('the cleanup prototype (its tree only): %s -> %s' % CLEANUP, flush=True)
        trees = {'copy': held, 'head': head, 'cleanup': cleanup}
        for label, mode, tree, body, expected in ROWS:
            outcomes = Counter(); orders = Counter()
            for i in range(runs):
                run = Run(scratch, trees[tree], mode, tree != 'head', 'r%d' % i)
                try:
                    obs = body(run)
                    code, stops, rows, end = run.finish()
                    orders['; '.join(obs)] += 1
                    pieces = ['exit %d' % code, 'end %s' % ('row ' + str(end) if end is not None else 'none'),
                              'stop %s' % (short(stops[0], run.ready) if stops else 'none')]
                    m = marker_rows(rows, run.dir)
                    pieces.append('T\'s rows %s' % (m if m else 'none'))
                    ex = exec_rows(rows)
                    if ex:
                        pieces.append('exec rows %s' % ex)
                    outcomes[', '.join(pieces)] += 1
                except Limit as e:
                    last = run.last or ''
                    for role, tid in sorted((run.ready or {}).items(), key=lambda kv: kv[0] != 'pid'):
                        last = re.sub(r'(?<= )%d(?= )' % tid, 'P' if role == 'pid' else role, last)
                    orders['LIMIT: %s (last line %s)' % (e, last)] += 1
                    outcomes['LIMIT: %s' % where(run)] += 1
                finally:
                    run.kill()
            print('%s (%s): expected %s' % (label, mode, expected), flush=True)
            for o, n in orders.items():
                print('  order x%d: %s' % (n, o), flush=True)
            for o, n in outcomes.items():
                print('  outcome x%d: %s' % (n, o), flush=True)
        cpu1 = os.times()
        print('wall %.1f s, children CPU %.1f s' % (time.time() - started, (cpu1.children_user + cpu1.children_system) - (cpu0.children_user + cpu0.children_system)), flush=True)
    finally:
        shutil.rmtree(scratch)


if __name__ == '__main__':
    main()
