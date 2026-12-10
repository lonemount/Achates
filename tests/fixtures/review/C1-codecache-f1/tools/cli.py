#!/usr/bin/env python3
"""C1-codecache-f1 review, checks 3 to 6: the installed CLI with its compile server, from outside.

Usage: cli.py <repo root> <scratch dir> <fixture>...   (Kotlin fixtures of tests/fixtures; the gate's short JVM flags)
REVIEW_PLANT=tree changes one byte of the second build of check 6 before the comparison (run.sh --deep: it must FAIL);
=env adds one variable to the server's observed environment and =cp one jar to its observed class path before check 4's
comparisons (each must FAIL check 4's line, and only it, on a tree where the set is green).

3. A whole cold `fixtures build --no-cache` with the guard-form class-load log: K2JVMCompiler is loaded in exactly the server's
   JVM (which also loads KotlinCompileServer and not the CLI's Main); the CLI's JVM loads no class of kotlinc's jar but
   KotlinCompilerVersion, and no org.jetbrains.kotlin.cli class at all.
4. With JAVA_TOOL_OPTIONS, JDK_JAVA_OPTIONS, _JAVA_OPTIONS, ACHATES_OPTS and a canary variable set, the live server's environment is
   exactly EvidenceJvm's map, LANG=C.UTF-8 and TZ=UTC (docs/fixture-format.md 6.3; since M6-P1-f1's O1 the server starts through
   that one construction, and the design's map has no LC_ALL: with the environment cleared no LC_* variable can reach the child,
   and the JVM's defaults under the two maps are the same), and its command line is java.home's java, the five sized flags of
   step 1 item 2, the CLI's own class-load argument and nothing else, -cp (the fixture jar, then Kotlin's jars only:
   plan/C1-tasks.md, C1-codecache-f1 step 1 item 2, "the jars kotlinc needs"; the note's "the tool's other project jars ... are
   excluded") and the server class.
5. The CLI killed with SIGKILL during its compiles: the server ends (gone or a zombie). A hang bound of 60 s, not a timing check:
   the measured end is printed (tens of milliseconds on a quiet host).
6. The server killed with SIGKILL as soon as it exists, on a scratch memo store: the CLI exits 2 with the server's failure, prints
   no compile problem; a second build on that store exits 0 and its class files equal check 3's cold build, byte for byte.
"""
import glob, os, re, signal, subprocess, sys, time, filecmp

root, scratch, fixtures = sys.argv[1], os.path.abspath(sys.argv[2]), sys.argv[3:]
achates = os.path.join(root, 'frontend/cli/build/install/achates/bin/achates')
SHORT = '-XX:TieredStopAtLevel=1 -XX:+UseSerialGC -XX:-UsePerfData'
SERVER = b'achates.fixture.KotlinCompileServer'
failures = 0

def check(what, ok):
    global failures
    print(('ok   ' if ok else 'FAIL ') + what, flush=True)
    if not ok: failures += 1

def base_env():
    env = {k: v for k, v in os.environ.items() if k not in ('JAVA_TOOL_OPTIONS', 'JDK_JAVA_OPTIONS', '_JAVA_OPTIONS', 'ACHATES_OPTS')}
    env['JAVA_OPTS'] = SHORT
    env['ACHATES_NO_REBUILD'] = '1'
    return env

def start(args, env, tag):
    return subprocess.Popen([achates, 'fixtures', 'build', '--root', root] + args + fixtures, env=env, cwd=root,
                            stdout=open(f'{scratch}/{tag}.out', 'w'), stderr=open(f'{scratch}/{tag}.err', 'w'))

def server_of(proc, bound=120.0):
    pid, end = proc.pid, time.time() + bound
    while time.time() < end and proc.poll() is None:
        for st in glob.glob('/proc/[0-9]*/stat'):
            try:
                s = open(st).read(); child = int(s.split()[0])
                if int(s[s.rindex(')') + 2:].split()[1]) == pid and SERVER in open(f'/proc/{child}/cmdline', 'rb').read():
                    return child
            except (OSError, ValueError, IndexError):
                pass
        time.sleep(0.003)
    return None

def state(pid):
    try:
        s = open(f'/proc/{pid}/stat').read(); return s[s.rindex(')') + 2]
    except OSError:
        return None

def tree(d):
    out = {}
    for dirpath, _, files in os.walk(d):
        for f in files:
            p = os.path.join(dirpath, f); out[os.path.relpath(p, d)] = open(p, 'rb').read()
    return out

# 3.
logs = os.path.join(scratch, 'logs'); os.makedirs(logs)
env = base_env(); env['JAVA_OPTS'] = SHORT + f' -Xlog:class+load=info:file={logs}/classes-%p.log:uptime,level,tags:filecount=0'
p = start(['--no-cache', f'--out={scratch}/cold'], env, 'cold'); p.wait()
check(f'3. the cold build of {len(fixtures)} Kotlin fixture(s) exits 0', p.returncode == 0)
k2 = re.compile(rb'\[class,load\] org\.jetbrains\.kotlin\.cli\.jvm\.K2JVMCompiler source:')
servers, parents = [], []
for log in sorted(glob.glob(f'{logs}/classes-*.log')):
    text = open(log, 'rb').read()
    if b'[class,load] achates.cli.Main source:' in text: parents.append(text)
    if k2.search(text): servers.append(text)
check('3. K2JVMCompiler is loaded in exactly one JVM, the server (it loads KotlinCompileServer, not the CLI)',
      len(servers) == 1 and b'[class,load] achates.fixture.KotlinCompileServer source:' in servers[0]
      and b'[class,load] achates.cli.Main source:' not in servers[0])
kc = re.compile(rb'\[class,load\] (\S+) source: \S*/kotlin-compiler-embeddable-[^/\s]*\.jar')
from_kc = sorted({m.group(1).decode() for t in parents for m in kc.finditer(t)})
shown = from_kc[:3] + ([f'... {len(from_kc)} classes'] if len(from_kc) > 3 else [])
check(f'3. the CLI JVM loads from kotlinc\'s jar only {shown or "nothing"} and no org.jetbrains.kotlin.cli class',
      len(parents) == 1 and set(from_kc) <= {'org.jetbrains.kotlin.config.KotlinCompilerVersion'}
      and b'] org.jetbrains.kotlin.cli.' not in parents[0])

# 4 and 5.
env = base_env()
xlog = f'-Xlog:class+load=info:file={scratch}/logs4/classes-%p.log:uptime,level,tags:filecount=0'
os.makedirs(f'{scratch}/logs4')
env['JAVA_OPTS'] = SHORT + ' ' + xlog
for k in ('JAVA_TOOL_OPTIONS', 'JDK_JAVA_OPTIONS', '_JAVA_OPTIONS', 'ACHATES_OPTS'): env[k] = '-XX:+UseSerialGC'
env['REVIEW_C1CC_CANARY'] = 'reached'
p = start(['--no-cache', f'--out={scratch}/inject'], env, 'inject')
s = server_of(p)
check('4. the CLI with injected variables starts a server', s is not None)
if s is not None:
    try:
        environ = sorted(open(f'/proc/{s}/environ', 'rb').read().split(b'\0')[:-1])
        argv = [a.decode() for a in open(f'/proc/{s}/cmdline', 'rb').read().split(b'\0')[:-1]]
        home = os.path.dirname(os.path.dirname(os.path.realpath(f'/proc/{p.pid}/exe')))
    except OSError as e:
        environ, argv, home = [str(e).encode()], [], ''
    if os.environ.get('REVIEW_PLANT') == 'env': environ = sorted(environ + [b'LC_ALL=C.UTF-8'])  # plant: one more variable observed
    check(f'4. the server\'s environment is exactly EvidenceJvm\'s map, LANG=C.UTF-8 and TZ=UTC: {[e.decode() for e in environ]}',
          environ == [b'LANG=C.UTF-8', b'TZ=UTC'])
    flags = argv[1:6]
    sized = [re.sub(r'=\d+[kmgKMG]?$', '=N', f) if f.startswith('-XX:ReservedCodeCacheSize=') else re.sub(r'^-Xmx\d+[kmgKMG]?$', '-XmxN', f) for f in flags]
    check(f'4. the server runs java.home\'s java ({argv[:1]})', len(argv) > 0 and os.path.realpath(argv[0]) == os.path.realpath(os.path.join(home, 'bin/java')))
    check(f'4. its flags are the five of step 1 item 2: {flags}',
          sized == ['-XX:TieredStopAtLevel=1', '-XX:ReservedCodeCacheSize=N', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-XmxN'])
    rest = argv[6:]
    check('4. then the CLI\'s own class-load argument, -cp and the server class, nothing else',
          len(rest) == 4 and rest[0] == xlog and rest[1] == '-cp' and rest[3] == 'achates.fixture.KotlinCompileServer')
    cp = rest[2].split(':') if len(rest) == 4 else []
    names = [os.path.basename(c) for c in cp]
    if os.environ.get('REVIEW_PLANT') == 'cp' and names: names = names[:1] + ['verify-0.1.0.jar'] + names[1:]  # plant: one more jar observed
    check(f'4. its class path is the fixture jar, then Kotlin\'s jars only: {names}',
          len(names) > 1 and names[0].startswith('fixture-') and any(n.startswith('kotlin-compiler-embeddable-') for n in names)
          and all(re.match(r'(kotlin-|kotlinx-coroutines-core-jvm-|annotations-).*\.jar$', n) for n in names[1:]))
    time.sleep(0.3)
    t = time.time(); os.kill(p.pid, signal.SIGKILL); p.wait()
    while state(s) not in (None, 'Z') and time.time() - t < 60: time.sleep(0.005)
    end = time.time() - t
    check(f'5. the server ends after its CLI is killed with SIGKILL ({end * 1000:.0f} ms; hang bound 60 s)', state(s) in (None, 'Z'))
else:
    p.kill(); p.wait()

# 6.
store = f'{scratch}/store'
p = start([f'--cache={store}', f'--out={scratch}/killed'], base_env(), 'killed')
s = server_of(p)
if s is not None: os.kill(s, signal.SIGKILL)
p.wait()
out, err = open(f'{scratch}/killed.out').read(), open(f'{scratch}/killed.err').read()
check(f'6. the server killed at its start: the CLI exits 2 ({p.returncode}) with the server\'s failure: {err.strip().splitlines()[-1:]}',
      s is not None and p.returncode == 2 and 'Kotlin compile server' in err)
check('6. and prints no compile problem', not re.search(r'compile.*kotlinc:|kotlinc: .*line', out + err))
p = start([f'--cache={store}', f'--out={scratch}/again'], base_env(), 'again'); p.wait()
check(f'6. a second build on that store exits 0 ({p.returncode})', p.returncode == 0)
a, b = tree(f'{scratch}/cold'), tree(f'{scratch}/again')
if os.environ.get('REVIEW_PLANT') == 'tree' and b:  # plant: one changed byte of one class file of the second build
    k = sorted(b)[0]; b[k] = bytes([b[k][0] ^ 1]) + b[k][1:]
check(f'6. its {len(b)} output file(s) equal the cold build\'s byte for byte', a == b and len(a) > 0)

print('cli: all ok' if failures == 0 else f'cli: {failures} FAIL', flush=True)
sys.exit(0 if failures == 0 else 1)
