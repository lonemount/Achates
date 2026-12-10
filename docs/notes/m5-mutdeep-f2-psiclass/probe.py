#!/usr/bin/env python3
"""M5-mutdeep-f2, the sixteenth note to the fourth amendment (architect, 2026-10-14): two notes' rules that decide
the same row differently (Psi1's reads of a returned descriptor against Pi1's procfs name and Y1's literal).

Four copies of mutation/ are compiled beneath one new directory of /var/tmp:
  head     the head's sources as they are;
  p15      the fifteenth note's own prototype (docs/notes/m5-mutdeep-f2-fdrace/probe.py's PATCH, psi1-prototype.diff);
  attempt  the builder's attempt (docs/notes/m5-mutdeep-f2-domain-data/psi/attempt.patch.gz, its NativeTrace.java
           hunks only, applied with git apply outside any repository): the fifteenth note read with the walk of the
           descriptor's string, and the walk's type, among the readings that must reach the call's object;
  r16      the head with the sixteenth note's Psi1 (exact replacements below, the probe's own, not the builder's
           code): the descriptor's object is read before its string (link's stat) and after it (record's stat,
           moved after link), and both readings reach one object D; D is the call's entry object, on the tracer's
           procfs by its Pi1 name (the entry walk's path), elsewhere by st_dev and st_ino: the entry walk's final
           object, or, for a walk that kept none, the object at the walk's path read at the call's end.
Part A runs the head's stand-ins of (p1), (p2), (p5), (p6), (y1), (y5), (y7) and (y10) to (y14) (NativeTraceProbe)
under the head and r16, and the five conflicting cases and (y14) under p15 and the attempt too, and checks each row
as MutationNativeTraceTest checks it; then (p2) five more times under the attempt and r16. Part B runs the fifteenth
note's plant (its plant.py: gone, another file, a pipe) under p15 and r16, three runs each. Part C runs the fifteenth
note's workloads with no plant under the head and r16 and counts the rows r16 does not establish. Part D runs two
successful openat2 calls with a resolve (Y8) under the head and r16.
No achates command, no Gradle. The scratch is removed at the end.
Run from the worktree's root: python3 -B docs/notes/m5-mutdeep-f2-psiclass/probe.py
"""
import gzip, importlib.util, os, re, shutil, subprocess, sys, tempfile, time, urllib.parse

JAVA, JAVAC = '/opt/java/openjdk/bin/java', '/opt/java/openjdk/bin/javac'
HERE = os.path.dirname(os.path.abspath(__file__))
FDRACE = os.path.join(os.path.dirname(HERE), 'm5-mutdeep-f2-fdrace')
SOURCES = ['NativeDomain.java', 'NativeTrace.java', 'NativeTraceProbe.java', 'TraceRecord.java', 'TraceKinds.java', 'TestReads.java']
VARIANTS = ('head', 'p15', 'attempt', 'r16')

# r16: the fifteenth note's prototype replacements, with the sixteenth note's reading of Psi1 in place of its
# identity line, and record's stat of the descriptor moved after link's readings.
R16 = [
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
     '''                Link read=link(pid,descriptor,false,open.foreign);
                ObjectStat object=object(pid,descriptor,true,false);
                if(object.error!=0 && object.error!=2) throw unreadable(pid,"stat "+descriptor,object.error);
                if(read.object.error!=0 && read.object.error!=2) throw unreadable(pid,"stat "+descriptor,read.object.error);
                boolean gone=object.error==2 || read.object.error==2;
                Walk resolved=gone ? null : read.literal ? new Walk(descriptor,object.literalType(),true) : canonical(pid,read.path,(object.mode&0170000)==0120000,open.foreign);
                ObjectStat entry=open.walk.object();
                boolean procfs=!gone && object.dev==proc(pid).dev;
                boolean own=!gone && object.same(read.object) && (procfs ? !read.literal && resolved.path.equals(open.walk.path())
                        : entry!=null && entry.error==0 ? object.same(entry)
                        : object.same(object(pid,open.walk.path(),(open.flags&131072)==0,false)));
                if(own) {
                    objectType=object.type(); real=resolved.path; literal=resolved.literal;
                    reached=open.foreign ? "unnamed" : read.literal ? object.literalType() : objectType;
                } else {
                    if(gone) object(pid,Path.of("/proc/"+pid+"/fd"),true,true);
                    System.err.println("PSI\\t"+(gone ? "gone" : "other")+"\\t"+pid+"\\t"+open.call+"\\t"+open.flags+"\\t"+result+"\\t"+open.walk.path()+"\\t"+(resolved==null ? "-" : resolved.path));
                    established=false; real=open.walk.path(); literal=open.walk.literal();
                    reached=gone && !open.walk.type().equals("unnamed") ? "unknown" : "unnamed";
                }
            }
            if(established && (open.call'''),
]

def fifteenth_patch():
    """The fifteenth note's prototype, exactly as its probe made it (its PATCH list)."""
    spec = importlib.util.spec_from_file_location('fdrace', os.path.join(FDRACE, 'probe.py'))
    module = importlib.util.module_from_spec(spec); spec.loader.exec_module(module)
    return module.PATCH

def replaced(path, pairs, label):
    text = open(path).read()
    for old, new in pairs:
        if text.count(old) != 1:
            raise SystemExit('%s replacement does not match the head exactly once: %s' % (label, old[:80]))
        text = text.replace(old, new)
    open(path, 'w').write(text)

def build(repo, scratch):
    out, variants = [], {}
    for name in VARIANTS:
        src = os.path.join(scratch, 'src-' + name)
        os.makedirs(os.path.join(src, 'mutation'))
        for s in SOURCES:
            shutil.copy(os.path.join(repo, 'mutation', s), os.path.join(src, 'mutation', s))
        path = os.path.join(src, 'mutation', 'NativeTrace.java')
        if name == 'p15':
            replaced(path, fifteenth_patch(), name)
        if name == 'attempt':
            patch = os.path.join(scratch, 'attempt.patch')
            with gzip.open(os.path.join(repo, 'docs/notes/m5-mutdeep-f2-domain-data/psi/attempt.patch.gz')) as f:
                open(patch, 'wb').write(f.read())
            done = subprocess.run(['git', 'apply', '--include=mutation/NativeTrace.java', patch], cwd=src, capture_output=True, text=True,
                                  env=dict(os.environ, GIT_CEILING_DIRECTORIES=scratch))
            if done.returncode != 0:
                raise SystemExit('attempt patch does not apply: ' + done.stderr)
        if name == 'r16':
            replaced(path, R16, name)
            diff = subprocess.run(['diff', '-u', '--label', 'mutation/NativeTrace.java', '--label', 'r16/NativeTrace.java',
                                   os.path.join(repo, 'mutation/NativeTrace.java'), path], capture_output=True, text=True).stdout
            open(os.path.join(HERE, 'r16-prototype.diff'), 'w').write(diff)
            out.append('r16 prototype: r16-prototype.diff, %d lines' % len(diff.splitlines()))
        classes = os.path.join(scratch, 'classes-' + name)
        os.makedirs(classes)
        done = subprocess.run([JAVAC, '--enable-preview', '--release', '21', '--class-path', classes, '--source-path', classes, '-d', classes]
                              + [os.path.join(src, 'mutation', s) for s in SOURCES], capture_output=True, text=True)
        if done.returncode != 0:
            raise SystemExit('compile failed for %s: %s' % (name, done.stderr))
        variants[name] = classes
    out.append('compiled: head; p15 (psi1-prototype.diff); attempt (attempt.patch.gz, NativeTrace.java); r16; each with NativeDomain,'
               ' NativeTraceProbe, TraceRecord, TraceKinds and TestReads')
    return out, variants

def java(classes, main, *args):
    return [JAVA, '--enable-preview', '--enable-native-access=ALL-UNNAMED', '-XX:-UsePerfData', '--class-path', classes, main] + list(args)

def trace(classes, record, command, cwd):
    start = time.monotonic()
    done = subprocess.run(java(classes, 'NativeTrace', '--record', record, '--') + command, capture_output=True, text=True, cwd=cwd, timeout=120)
    return done, time.monotonic() - start

def rows(record):
    result, last = [], ''
    with open(record, encoding='utf-8', errors='surrogateescape') as f:
        lines = f.read().split('\n')
    for line in lines:
        if line:
            last = line
        fields = line.split('\t')
        if len(fields) != 10:
            continue
        uri = lambda u: urllib.parse.unquote(urllib.parse.urlparse(u).path, errors='surrogateescape')
        result.append({'pid': int(fields[0]), 'call': fields[2], 'flags': int(fields[3]), 'result': int(fields[4]),
                       'path': uri(fields[5]), 'real': uri(fields[6]), 'type': fields[9]})
    return result, last.endswith('\t0')

def stop_line(done):
    for line in (done.stdout + done.stderr).splitlines():
        if line.startswith('STOP'):
            return line[:240]
    return None

def unestablished(done):
    return [l.split('\t') for l in done.stderr.splitlines() if l.startswith('PSI\t')]

def mask(text, root):
    return re.sub(r'/proc/\d+', '/proc/<n>', text.replace(root, '<root>'))

def check_p(found, text):
    """MutationNativeTraceTest.otherTaskProcEntriesKeepTheirNamesAndKinds: each P-row line, matched and removed."""
    actual, bad, checked = list(found), [], 0
    for line in [l for l in text.splitlines() if l.startswith('P-row\t')]:
        e = line.split('\t')
        hit = next((r for r in actual if r['call'] == e[1] and r['flags'] == int(e[2]) and r['result'] == int(e[3]) and r['path'] == e[4]), None)
        if hit is None:
            bad.append('missing ' + line); continue
        if hit['real'] != e[5] or hit['type'] != e[6]:
            bad.append('%s %s %s: expected %s %s, row %s %s' % (e[1], e[3], e[4], e[5], e[6], hit['real'], hit['type']))
        actual.remove(hit); checked += 1
    return checked, bad

def check_y(how, found, text, root):
    """MutationNativeTraceTest.kernelPathsKeepTheObjectAndItsResolution, for the cases run here."""
    identity = next(l for l in text.splitlines() if l.startswith('Y-identity\t')).split('\t')
    entry = int(identity[2])
    bad, count, seen = [], 0, []
    for r in found:
        path, real, kind, value = r['path'], r['real'], r['type'], r['result']
        if how == 'y1' and (path.startswith('/dev/fd/') or path.startswith('/proc/self/fd/')):
            if kind != 'endpoint' or real != '/proc/%d/fd/%d' % (r['pid'], value) or value < 0:
                bad.append('%s -> %s %s' % (path, real, kind))
            count += 1
        elif how == 'y5' and real.startswith(root + '/') and os.path.basename(real).startswith('n'):
            if kind != 'regular-file' or value < 0:
                bad.append('%s -> %s %s' % (path, real, kind))
            count += 1
        elif how == 'y7' and path == root + '/link':
            if real != path or kind != 'other':
                bad.append('%s -> %s %s' % (path, real, kind))
            count += 1
        elif int(how[1:]) >= 10 and kind == 'unnamed':
            ok = real.startswith('/proc/%d/fd' % entry) if how == 'y11' else real.startswith('/proc/%d' % r['pid'])
            if not ok or '(deleted)' in real:
                bad.append('%s %s -> %s %s (row pid %d)' % (r['call'], mask(path, root), mask(real, root), kind, r['pid']))
            count += 1
            seen.append('%s %s -> %s %s, result %d' % (r['call'], mask(path, root), mask(real, root), kind, value))
    expected = {'y1': 4, 'y5': 6, 'y7': 2, 'y11': 3, 'y12': 3, 'y14': 3}.get(how, 1)
    if count != expected:
        bad.append('rows checked %d, expected %d' % (count, expected))
    return count, bad, seen

def run_case(variants, scratch, name, how, label):
    root = os.path.join(scratch, 'cases', name, label)
    os.makedirs(root)
    if how.startswith('p'):
        open(os.path.join(root, 'input'), 'w').write('private bytes')
    record = os.path.join(scratch, 'traces', '%s-%s.tsv' % (name, label))
    done, wall = trace(variants[name], record, java(variants[name], 'NativeTraceProbe', how, root), root)
    found, ended = rows(record)
    return root, done, wall, found, ended

def part_a(variants, scratch):
    out = ['', 'Part A: the head\'s stand-ins (NativeTraceProbe), each in its own root, checked as MutationNativeTraceTest checks them']
    cases = ['p1', 'p2', 'p5', 'p6', 'y1', 'y5', 'y7', 'y10', 'y11', 'y12', 'y13', 'y14']
    conflicting = {'p2', 'y10', 'y11', 'y12', 'y13', 'y14'}
    for how in cases:
        for name in VARIANTS:
            if name in ('p15', 'attempt') and how not in conflicting:
                continue
            root, done, wall, found, ended = run_case(variants, scratch, name, how, how)
            text = done.stdout + done.stderr
            psi = unestablished(done)
            if done.returncode != 0:
                out.append('  %-4s %-7s exit %d, end row %s, %s; %.1f s' % (how, name, done.returncode, 'yes' if ended else 'no', stop_line(done) or 'no STOP line', wall))
                continue
            if how.startswith('p'):
                (checked, bad), seen = check_p(found, text), []
            else:
                checked, bad, seen = check_y(how, found, text, root)
            out.append('  %-4s %-7s exit 0, end row %s, rows checked %d, %s; not established %d; %.1f s'
                       % (how, name, 'yes' if ended else 'no', checked, 'PASS' if not bad else 'FAIL', len(psi), wall))
            for b in bad:
                out.append('         fails: ' + b)
            for f in psi:
                out.append('         not established (%s): %s %s, result %s, entry walk %s, descriptor read %s' % (f[1], f[3], f[4], f[5], mask(f[6], root), mask(f[7], root)))
            if how in ('y10', 'y11', 'y12', 'y13') and name in ('head', 'r16') or how == 'y14':
                for line in seen:
                    if how != 'y14' or 'open ' in line and '/x ' in line:
                        out.append('         row: ' + line)
    out.append('  (p2) again, five runs each under the attempt and r16 (an ended thread\'s held entry, reopened):')
    for name in ('attempt', 'r16'):
        verdicts = []
        for run in range(5):
            root, done, wall, found, ended = run_case(variants, scratch, name, 'p2', 'p2-%d' % run)
            checked, bad = check_p(found, done.stdout + done.stderr)
            verdicts.append('PASS' if done.returncode == 0 and ended and not bad else
                            'FAIL (%s)' % ('; '.join(b.split(', row ')[-1] for b in bad) if bad else 'exit %d' % done.returncode))
        out.append('    %s: %s' % (name, ', '.join(verdicts)))
    return out

def marker_rows(record, marker):
    found, ended = rows(record)
    table = {}
    for r in found:
        if r['path'] == marker and r['call'] in ('open', 'openat', 'openat2', 'creat'):
            key = '%s %s' % ('the marker' if r['real'] == marker else re.sub(r'/proc/\d+/fd/\d+', '/proc/<n>/fd/<k>', r['real']), r['type'])
            table[key] = table.get(key, 0) + 1
    return table, ended

def part_b(variants, scratch):
    out = ['', 'Part B: the fifteenth note\'s plant.py under p15 and r16, 200 opens a run (the marker beneath the scratch)']
    marker = os.path.join(scratch, 'marker'); open(marker, 'w').close()
    plant = os.path.join(FDRACE, 'plant.py')
    for name in ('p15', 'r16'):
        for mode in ('gone', 'file', 'pipe'):
            for run in range(3):
                record = os.path.join(scratch, 'traces', '%s-plant-%s-%d.tsv' % (name, mode, run))
                done, wall = trace(variants[name], record, [sys.executable, '-B', plant, mode, marker, '200'], scratch)
                table, ended = marker_rows(record, marker)
                out.append('  %-3s %s, run %d: exit %d, end row %s, %s; marker rows %s; %.1f s' % (name, mode, run, done.returncode,
                           'yes' if ended else 'no', stop_line(done) or 'no stop', table, wall))
    return out

def part_c(variants, scratch, repo):
    out = ['', 'Part C: the fifteenth note\'s workloads with no plant, under the head and r16: successful descriptor rows, and rows r16 does not establish']
    hello = os.path.join(scratch, 'Hello.java')
    open(hello, 'w').write('class Hello { public static void main(String[] a) { System.out.println(a.length); } }\n')
    store = os.path.join(scratch, 'store'); os.makedirs(store)
    domain = os.path.join(scratch, 'domain'); os.makedirs(domain)
    workloads = [
        ('java -version', [JAVA, '-version']),
        ('javac', [JAVAC, '-d', os.path.join(scratch, 'hello'), hello]),
        ('bash', ['/usr/bin/bash', '-c', 'cat /proc/self/stat >/dev/null; cat /proc/mounts /proc/net/dev >/dev/null; ls / >/dev/null; exec 3</dev/null; cat /dev/fd/3; cat <(echo x) >/dev/null; : > %s/created' % scratch]),
        ('git status', ['/usr/bin/git', '--no-optional-locks', '-C', repo, 'status', '--porcelain']),
        ('ptmx', [sys.executable, '-c', 'import os; os.close(os.open("/dev/ptmx", os.O_RDWR|os.O_NOCTTY))']),
        ('domain helper', java(variants['head'], 'NativeDomain', '--scratch', domain, '--store', store, '--deny-read', store, '--', '/usr/bin/true')),
    ]
    for label, target in workloads:
        counts = []
        for name in ('head', 'r16'):
            record = os.path.join(scratch, 'traces', '%s-%s.tsv' % (name, label.replace(' ', '-')))
            done, wall = trace(variants[name], record, target, scratch)
            found, ended = rows(record)
            ok = [r for r in found if r['call'] in ('open', 'openat', 'openat2', 'creat') and r['result'] >= 0]
            proc = sum(1 for r in ok if r['real'].startswith('/proc/'))
            psi = unestablished(done)
            counts.append('%s exit %d, end row %s, %d successful descriptor rows (%d on /proc), not established %d%s'
                          % (name, done.returncode, 'yes' if ended else 'no', len(ok), proc, len(psi),
                             (' (' + '; '.join('%s %s' % (m[1], m[6]) for m in psi) + ')') if psi else ''))
        out.append('  %s: %s' % (label, ' | '.join(counts)))
    return out

OPENAT2 = r'''
import ctypes, os, struct, sys
libc = ctypes.CDLL(None, use_errno=True); libc.syscall.restype = ctypes.c_long
root = sys.argv[1]
with open(os.path.join(root, 'f'), 'w') as f:
    f.write('bytes')
d = os.open(root, os.O_RDONLY | os.O_DIRECTORY)
for name, resolve in (('f', 0x08), ('/f', 0x10)):
    how = ctypes.create_string_buffer(struct.pack('<QQQ', 0, 0, resolve), 24)
    r = libc.syscall(ctypes.c_long(437), ctypes.c_long(d), ctypes.c_char_p(name.encode()), how, ctypes.c_long(24))
    print('openat2 %s resolve %#x: %s' % (name, resolve, r if r >= 0 else 'refused %d' % ctypes.get_errno()))
    if r >= 0:
        os.close(r)
'''

def part_d(variants, scratch):
    out = ['', 'Part D: successful openat2 with a resolve (Y8), RESOLVE_BENEATH of a relative name and RESOLVE_IN_ROOT of an absolute one, beneath a directory of the scratch']
    for name in ('head', 'r16'):
        root = os.path.join(scratch, 'openat2-' + name); os.makedirs(root)
        record = os.path.join(scratch, 'traces', '%s-openat2.tsv' % name)
        done, wall = trace(variants[name], record, [sys.executable, '-B', '-c', OPENAT2, root], root)
        found, ended = rows(record)
        shown = ['%s -> %s %s, result %d' % (r['path'].replace(root, '<root>'), r['real'].replace(root, '<root>'), r['type'], r['result'])
                 for r in found if r['call'] == 'openat2']
        out.append('  %-4s exit %d, end row %s, %s; rows: %s; not established %d; stand-in: %s'
                   % (name, done.returncode, 'yes' if ended else 'no', stop_line(done) or 'no stop', '; '.join(shown), len(unestablished(done)),
                      ' | '.join(done.stdout.split('\n')).strip(' |')))
    return out

def main():
    repo = os.getcwd()
    assert os.path.exists(os.path.join(repo, 'mutation/NativeTrace.java')), 'run from the worktree root'
    started = time.monotonic()
    scratch = os.path.realpath(tempfile.mkdtemp(prefix='m5-f2-psiclass-', dir='/var/tmp'))
    os.makedirs(os.path.join(scratch, 'traces'))
    head = subprocess.run(['git', 'rev-parse', '--short', 'HEAD'], capture_output=True, text=True).stdout.strip()
    out = ['probe: %s at %s, kernel %s, %d CPUs, load %s' % (repo, head, os.uname().release, len(os.sched_getaffinity(0)),
                                                            open('/proc/loadavg').read().split()[0])]
    try:
        built, variants = build(repo, scratch)
        out += built
        out += part_a(variants, scratch)
        out += part_b(variants, scratch)
        out += part_c(variants, scratch, repo)
        out += part_d(variants, scratch)
    finally:
        shutil.rmtree(scratch)
    out.append('')
    out.append('probe wall %.1f s; scratch removed' % (time.monotonic() - started))
    print('\n'.join(out))

if __name__ == '__main__':
    main()
