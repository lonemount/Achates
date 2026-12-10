#!/usr/bin/env python3
"""Round 1 of M6-T2g's review: the class-path index (docs/ir-spec.md 2.6) against the JVM, through bin/achates.

Usage: review2g.py <repo root> <scratch> <classes> <module-info.class> <witness classes>

<classes> holds java/p/q/{Base,A,Use}.class compiled by javac; <module-info.class> is a module descriptor (ACC_MODULE, major
version 53 or above); <witness classes> holds Witness2g.class. Prints one `ok` or `FAIL` line per check and exits 1 on any FAIL.

F2. A module descriptor "declares no class" (2.6, the class-path index), and the JVM looks a class p.q.A up at p/q/A.class only.
So a descriptor added at a path that no binary name has (a `.` inside a segment: p/q.A.class, p.q/A.class, p.q.A.class) changes
nothing on the JVM, and must change nothing in a run: the same class records, the same stops, the same manifest. So does a file
without the magic there ("defines no class"; CF3's existing rule never read it: main's index looked p.q.A up at p/q/A.class). Each form below
is a base class path plus such a descriptor; the check wants the run's outcome on the form equal to its outcome on the base, and
the JVM's answer equal on both (the second shows that the form is what it claims). The anchor of what the equality protects: the
base's document holds p.q.A's record (rule 4 of the class set: p.q.A extends p.q.Base, a member of kind class, through the lifted
entry get), and the base does not accept call, an invokevirtual of Base.f that the JVM runs as A.f on a p.q.A (2, not 1).

F3. "Inspect elements in parsed order ... The first failure under that order is the diagnostic" (2.6, "Stops and their order"),
and "a file that is not a readable directory or zip stops" (2.6, "Held and not claimed"). A first element with a CP4 stop and a
later element that cannot be read: the run's diagnostic is the first element's CP4 stop, whatever the later file's size.

F4 (round 2). "Inspect class paths in ascending UTF-8 order ... The first failure under that order is the diagnostic" (2.6,
"Stops and their order"), and "A directory is read flat, with links followed as the pinned JVM follows them; ... a link that
loops stops" (2.6, "Held and not claimed"). In one directory element, a/Wrong.class (CP4) sorts before every path beneath a
link that loops (zloop -> ., the element itself, as review/M6-T2a's symlink-loop) and beneath a subdirectory that cannot be
listed (z, mode 000): the run's diagnostic is a/Wrong.class's CP4 stop. The controls put the link (0loop) or the directory (0)
before a/: the diagnostic is then that failure, so the checks see the order, not whether a walk failure stops.
Round 3 (F4's repair `9b9b99ab1`, held): the third kind of walk failure that the repair names, a file whose attributes cannot be
read (a subdirectory with `r` but not `x`, so each of its entries fails to be stat'ed), after a/ and, the control, before it; and
the failure's place before every path beneath it, not at its own path: a subdirectory zz of mode 000 beside zz.class (CP4), whose
path sorts after zz and before every zz/... path, so zz.class's CP4 stop is the diagnostic.
"""
import glob
import json
import os
import re
import subprocess
import sys
import zipfile

root, tmp, cls, md_path, wit = sys.argv[1:6]
achates = os.path.join(root, 'bin', 'achates')
lib = os.path.join(root, 'frontend', 'cli', 'build', 'install', 'achates', 'lib')
JVM = ['java', '-XX:ActiveProcessorCount=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-XX:TieredStopAtLevel=1']
CLASSES = ['p/q/Base.class', 'p/q/A.class', 'p/q/Use.class']
ENTRIES = ['p.q.Use#call(Lp/q/Base;)I', 'p.q.Use#get(Lp/q/Base;)I']
FORMS = os.path.join(tmp, 'forms')
fails = 0


def read(path):
    with open(path, 'rb') as f:
        return f.read()


CLS = {c: read(os.path.join(cls, c)) for c in CLASSES}
MD = read(md_path)


def say(ok, line):
    global fails
    if not ok:
        fails += 1
    print(('ok ' if ok else 'FAIL ') + line)


def directory(form, name, files):
    path = os.path.join(FORMS, form, name)
    for rel, data in files.items():
        p = os.path.join(path, rel)
        os.makedirs(os.path.dirname(p), exist_ok=True)
        with open(p, 'wb') as f:
            f.write(data)
    return path


def jar(form, name, files, manifest=None):
    path = os.path.join(FORMS, form, name)
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with zipfile.ZipFile(path, 'w', zipfile.ZIP_DEFLATED) as z:
        if manifest is not None:
            z.writestr('META-INF/MANIFEST.MF', manifest)
        for rel in sorted(files):
            z.writestr(rel, files[rel])
    return path


def norm(text, form):
    return text.replace(os.path.join(FORMS, form), '<form>').replace(tmp, '<tmp>')


def run(cmd):
    return subprocess.run(cmd, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True)


def stop_line(r, form):
    """The run's diagnostic: the CLI's `achates extract: ...` line, else the exception the CLI ended with."""
    lines = (r.stderr + r.stdout).splitlines()
    for line in lines:
        if line.startswith('achates extract: '):
            return norm(line, form)
    for line in lines[::-1]:
        if line.startswith('Caused by: '):
            return norm(line, form)
    return norm(lines[0] if lines else '(no output)', form)


def outcome(form, elements):
    out = os.path.join(tmp, 'out', form)
    os.makedirs(out, exist_ok=True)
    ir = os.path.join(out, 'ir.json')
    manifest = os.path.join(out, 'manifest.json')
    r = run([achates, 'extract', '--compiler=javac', '--closure', '--classpath=' + ':'.join(elements)]
            + ['--entry=' + e for e in ENTRIES] + ['--out=' + ir])
    o = {'extract': r.returncode}
    if r.returncode != 0:
        o['stop'] = stop_line(r, form)
        return o
    with open(ir) as f:
        doc = json.load(f)
    o['classes'] = [[c['name'], c['kind'], c['super']] for c in doc.get('classes', [])]
    o['methods'] = sorted(m['id'] for m in doc.get('methods', []))
    c = run([achates, 'check', '--out=' + manifest, ir])
    o['check'] = c.returncode
    if c.returncode == 0:
        with open(manifest) as f:
            m = json.load(f)
        o['manifest'] = [[e['id'], e['status'], sorted(x['code'] for x in e.get('reasons', []))] for e in m['methods']]
    return o


def witness(elements):
    r = run(JVM + ['-cp', ':'.join([wit] + elements), 'Witness2g'])
    return (r.stdout.strip() or r.stderr.strip().splitlines()[-1]) if (r.stdout or r.stderr) else '(no output)'


def show(o):
    return json.dumps(o, sort_keys=True)


# The descriptor: ACC_MODULE (0x8000) at major version 53 or above, the form 2.6 calls a module descriptor at whatever path.
major = int.from_bytes(MD[6:8], 'big')
print('descriptor: %s, major version %d' % (os.path.basename(md_path), major))
if major < 53:
    say(False, 'the descriptor is below version 53 and so no module descriptor')

# ---- F2: a module descriptor at a path no binary name has takes no name ----
mr = 'Manifest-Version: 1.0\nMulti-Release: true\n'
bases = {
    'base-dir': lambda: [directory('base-dir', 'cp', CLS)],
    'base-jar': lambda: [jar('base-jar', 'cp.jar', CLS)],
    'base-mr': lambda: [jar('base-mr', 'cp.jar', dict(CLS, **{'META-INF/versions/9/p/q/A.class': b''}), mr)],
}
forms = [
    # (form, base, what it adds, elements)
    ('dotfile-dir', 'base-dir', 'the descriptor at p/q.A.class beside p/q/A.class in the directory',
     lambda: [directory('dotfile-dir', 'cp', dict(CLS, **{'p/q.A.class': MD}))]),
    ('dotdir-jar', 'base-jar', 'the descriptor at p.q/A.class in the jar',
     lambda: [jar('dotdir-jar', 'cp.jar', dict(CLS, **{'p.q/A.class': MD}))]),
    ('own-element', 'base-dir', 'a first element, a directory holding only the descriptor at p.q.A.class',
     lambda: [directory('own-element', 'md', {'p.q.A.class': MD}), directory('own-element', 'cp', CLS)]),
    ('empty-dotfile', 'base-dir', 'an empty file (no class file: no magic) at p/q.A.class beside p/q/A.class',
     lambda: [directory('empty-dotfile', 'cp', dict(CLS, **{'p/q.A.class': b''}))]),
    ('mr-empty', 'base-mr', 'the descriptor at META-INF/versions/9/p/q.A.class beside the empty versioned p/q/A.class',
     lambda: [jar('mr-empty', 'cp.jar', dict(CLS, **{'META-INF/versions/9/p/q/A.class': b'',
                                                     'META-INF/versions/9/p/q.A.class': MD}), mr)]),
]
results = {}
for base, make in bases.items():
    elements = make()
    results[base] = (witness(elements), outcome(base, elements))
    print('base %s: jvm: %s' % (base, results[base][0]))
    print('base %s: run: %s' % (base, show(results[base][1])))
for base in ('base-dir', 'base-jar'):
    o = results[base][1]
    say(['p.q.A', 'class', 'p.q.Base'] in o.get('classes', []),
        'anchor %s: the document holds p.q.A with super p.q.Base (rule 4), as the JVM defines it: %s' % (base, results[base][0]))
    status = [e[1] for e in o.get('manifest', []) if e[0] == ENTRIES[0]]
    say(o.get('extract') == 0 and status not in (['ACCEPTED'], []),
        'anchor %s: %s is not accepted (%s)' % (base, ENTRIES[0], ', '.join(status) or 'no manifest'))
for form, base, what, make in forms:
    elements = make()
    jvm, run_ = witness(elements), outcome(form, elements)
    say(jvm == results[base][0], 'F2 %s: the JVM answers as on %s (%s): %s' % (form, base, what, jvm))
    same = run_ == results[base][1]
    say(same, 'F2 %s: the run is the one on %s%s' % (form, base, '' if same else ': ' + show(run_)))

# ---- F3: the first failure in the parsed order is the diagnostic ----
pins = sorted(glob.glob(os.path.join(lib, 'kotlin-stdlib-[0-9]*.jar')))
if len(pins) != 1:
    say(False, 'F3: one pinned kotlin-stdlib jar in %s, found %d' % (lib, len(pins)))
else:
    size = os.path.getsize(pins[0])
    e1 = directory('order', 'e1', {'y/Wrong.class': CLS['p/q/Base.class']})
    u = directory('order', 'u', CLS)
    unread = {}
    for name, n in (('same-size', size), ('other-size', size + 1)):
        path = os.path.join(FORMS, 'order', name + '.jar')
        with open(path, 'wb') as f:
            f.write(bytes(n))
        os.chmod(path, 0)
        unread[name] = path
    if os.access(unread['same-size'], os.R_OK):
        print('skip F3: this user reads a file of mode 000, so no element here fails to be read')
    else:
        want = 'achates extract: class path: CP4: <form>/e1!/y/Wrong.class: class file says p/q/Base, not its path name'
        for name in ('other-size', 'same-size'):
            r = run([achates, 'extract', '--compiler=javac', '--classpath=' + ':'.join([e1, unread[name], u]),
                     '--entry=' + ENTRIES[0], '--out=' + os.path.join(tmp, 'out', 'order-' + name + '.json')])
            got = stop_line(r, 'order')
            say(r.returncode == 2 and got == want,
                'F3 %s: e1 (CP4) before an unreadable file of %s: exit %d, %s'
                % (name, 'exactly the pinned jar\'s size' if name == 'same-size' else 'another size than the pinned jar\'s',
                   r.returncode, got))
    for path in unread.values():
        os.chmod(path, 0o600)

# ---- F4: a failure of reading a directory flat stops in its turn of the element's UTF-8 order ----
cp4 = 'achates extract: class path: CP4: <form>/e1!/%s: class file says p/q/Base, not its path name'
probe = os.path.join(FORMS, 'walk-probe')
os.makedirs(probe)
os.chmod(probe, 0)
can_list = os.access(probe, os.R_OK)
os.chmod(probe, 0o700)
walk_forms = [
    # (form, a link to the element itself, a subdirectory, its mode, the file that CP4 stops, what the diagnostic is)
    ('loop-after', 'zloop', None, None, 'a/Wrong.class', 'cp4'),
    ('loop-before', '0loop', None, None, 'a/Wrong.class', 'walk'),
    ('unlisted-after', None, 'z', 0, 'a/Wrong.class', 'cp4'),
    ('unlisted-before', None, '0', 0, 'a/Wrong.class', 'walk'),
    # round 3: r without x (each entry's attributes cannot be read), and a sibling between zz and zz/
    ('unsearchable-after', None, 'z', 0o400, 'a/Wrong.class', 'cp4'),
    ('unsearchable-before', None, '0', 0o400, 'a/Wrong.class', 'walk'),
    ('unlisted-sibling', None, 'zz', 0, 'zz.class', 'cp4'),
]
locked = []
for form, link, unlisted, mode, wrong, want in walk_forms:
    if unlisted and can_list:
        print('skip F4 %s: this user lists a directory of mode 000' % form)
        continue
    files = {wrong: CLS['p/q/Base.class']}
    if unlisted:
        files[unlisted + '/w/X.class'] = CLS['p/q/A.class']
    e1 = directory(form, 'e1', files)
    if link:
        os.symlink('.', os.path.join(e1, link))
    failing = os.path.join('<form>', 'e1', link or unlisted)
    if unlisted:
        os.chmod(os.path.join(e1, unlisted), mode)
        locked.append(os.path.join(e1, unlisted))
    r = run([achates, 'extract', '--compiler=javac', '--closure', '--classpath=' + ':'.join([e1, cls]),
             '--entry=' + ENTRIES[0], '--out=' + os.path.join(tmp, 'out', form + '.json')])
    got = stop_line(r, form)
    what = ('a link to the element itself at %s' % link) if link else (
        'a subdirectory %s of mode %03o' % (unlisted, mode) + (' (its entries cannot be stat\'ed)' if mode else ''))
    if want == 'cp4':
        say(r.returncode == 2 and got == cp4 % wrong,
            'F4 %s: %s (CP4) sorts before %s: exit %d, %s' % (form, wrong, what, r.returncode, got))
    else:
        say(r.returncode != 0 and failing in got and 'CP4' not in got,
            'F4 %s (control): %s sorts before %s and is the diagnostic: exit %d, %s' % (form, what, wrong, r.returncode, got))
for path in locked:
    os.chmod(path, 0o700)

print('%d failure(s)' % fails)
sys.exit(1 if fails else 0)
