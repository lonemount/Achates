"""review/M6-T4e, check 3 (round 3 of docs/reviews/M6-T4e.md): the node paths that the default builder does not reach. Not product code.

docs/fixture-format.md 9.1 builds an object parameter's fields to depth 3 and gives a node-typed field the variant of its field seed (the
root seed plus the field's declaration index); docs/value-format.md 15 says the same. So the differential of `diff+monitor` never runs
some paths of review/M6-T4e's parts, and their evidence passes without them (read on the activation's stored rows, round 3):
  - Round4e `deep`: `C` under `G.h.s` needs a fourth level, so the builder skips it, and the write through two node levels never runs;
  - Round4e `dag`: `YA` holding `ZV` (with its `YB`) is never built, so the write `t.b.k` never runs;
  - Round4e `callTake`: `HW2.p` and `HW2.q` take seeds s and s + 1 over two variants, so they are never both `WC`, and `W#take`'s
    write of both nodes never runs;
  - Round4e `nulField`: the nullable node field is never `A`, so `s.x` is never read;
  - Round4e `mixT`, `asq` and `setS`, and Round4eJ `deepM` (javac, ECJ): an inner node's second variant under its parent's variant
    (`QA(TD2)`, `C(TE)`, `JC(JTE)`) is never built.
expected/paths4e.tsv pins one line per input, inside the manifest's words (a null node field only where it is `nullable`): compiler, fixture
stem, method id, written indices (`-` for none), the argument list, and the JVM's outcome line (`achates jvm-run` on the fixtures build,
read equal to the model's at round 3).

Gate portion: the model of each method is the differential's own package (the one of build/fixtures-lean whose five modules equal the
golden Lean of the fixture; step 2's `achates evidence` writes and builds it), its `main` run on the method's lines (the protocol of
lean/AchatesExec/Bridge/Serve.lean); each output line must be the pinned one, byte for byte. One plant: `deep`'s first line with `TC`
replaced by `TE` must differ from its pin. With --jvm <fixtures build>, `achates jvm-run` again on every method, against the pins.
Output lines are split on '\n' alone (plan/M6-tasks.md, "Reading a stored result"). Lines `ok ...` and `FAIL ...`; exit 1 on a failure.

usage: python3 paths4e.py [--jvm <fixtures build dir>] <repo root> <pins tsv>
"""
import collections, glob, os, subprocess, sys
sys.dont_write_bytecode = True
argv = sys.argv[1:]
fx = None
if argv[:1] == ['--jvm']:
    fx, argv = argv[1], argv[2:]
root, pins = os.path.abspath(argv[0]), argv[1]
MODULES = ('Bridge', 'Consts', 'Funs', 'Ir', 'Main', 'Tv', 'Types')   # the seven of docs/naming.md "The package" since M12-T4
WANT_ROWS, WANT_GROUPS = 49, 9   # a list of fixed size (R9)

fails = 0
def fail(msg):
    global fails
    fails += 1
    print('FAIL ' + msg)
def ok(msg):
    print('ok   ' + msg)

groups = collections.OrderedDict()
rows = [r for r in open(pins, encoding='utf-8').read().split('\n') if r]
for r in rows:
    c, stem, m, w, a, out = r.split('\t')
    groups.setdefault((c, stem, m, w), []).append((a, out))
if len(rows) == WANT_ROWS and len(groups) == WANT_GROUPS:
    ok('pins: %d lines of %d methods' % (len(rows), len(groups)))
else:
    fail('pins: %d lines of %d methods, wanted %d of %d' % (len(rows), len(groups), WANT_ROWS, WANT_GROUPS))

def read(p):
    with open(p, 'rb') as f:
        return f.read()

def package(c, stem):
    """the differential's package directory whose modules are the golden Lean of <c>/review/M6-T4e/<stem>, or None"""
    gold = os.path.join(root, 'tests/fixtures/expected/lean', c, 'review/M6-T4e', stem)
    found = []
    for main in sorted(glob.glob(os.path.join(root, 'build/fixtures-lean', c, 'review/M6-T4e', '*', 'Main.lean'))):
        d = os.path.dirname(main)
        if all(os.path.isfile(os.path.join(d, x + '.lean')) and read(os.path.join(d, x + '.lean')) == read(os.path.join(gold, x + '.lean'))
               for x in MODULES) and os.access(os.path.join(d, '.lake/build/bin/main'), os.X_OK):
            found.append(d)
    return found[0] if len(found) == 1 else None

def lines(args):
    return ''.join('{"v":"achates-value/0.1","args":[%s]}\n' % a for a in args)

def model(c, stem, m, args):
    d = package(c, stem)
    if d is None:
        return None, 'no single package of build/fixtures-lean holds the golden Lean of %s/%s (step 2 builds it)' % (c, stem)
    p = subprocess.run([os.path.join(d, '.lake/build/bin/main'), m], input=lines(args).encode(), capture_output=True)
    if p.returncode != 0:
        return None, 'the model exited %d: %s' % (p.returncode, p.stderr.decode(errors='replace')[-200:])
    return p.stdout.decode().split('\n')[:-1], None

def compare(name, got, want):
    if len(got) != len(want):
        return '%s: %d output lines for %d inputs' % (name, len(got), len(want))
    for i, (g, w) in enumerate(zip(got, want)):
        if g != w:
            return '%s line %d: got %s, pinned %s' % (name, i + 1, g[:160], w[:160])
    return None

for (c, stem, m, w), ls in groups.items():
    args, want = [a for a, _ in ls], [o for _, o in ls]
    got, err = model(c, stem, m, args)
    bad = err or compare('model', got, want)
    if bad:
        fail('%s %s: %s' % (c, m, bad))
    else:
        ok('%s %s: the model gives the %d pinned lines' % (c, m, len(args)))

# the plant: deep's first line with the inner variant swapped must not give its pin
key = next((k for k in groups if k[2].endswith('#deep(Lreview4er/G;)I')), None)
if key is None:
    fail('plant: no deep lines among the pins')
else:
    a0, o0 = groups[key][0]
    got, err = model(key[0], key[1], key[2], [a0.replace('"review4er.TC":{"n":0}', '"review4er.TE":{}')])
    if err:
        fail('plant deep TC->TE: ' + err)
    elif got and got[0] != o0:
        ok('plant deep TC->TE: the model gives %s, not the pin (the comparison sees the inner variant)' % got[0][:120])
    else:
        fail('plant deep TC->TE: the model gives the pin, so the pin does not decide the inner variant')

if fx is not None:
    env = dict(os.environ, ACHATES_NO_REBUILD='1')
    std = glob.glob(os.path.join(root, 'frontend/cli/build/install/achates/lib/kotlin-stdlib-*.jar'))
    tmp = os.path.join(fx, 'paths4e.in')
    for (c, stem, m, w), ls in groups.items():
        args, want = [a for a, _ in ls], [o for _, o in ls]
        with open(tmp, 'w', encoding='utf-8') as f:
            f.write(lines(args))
        cp = os.path.join(fx, c, 'review/M6-T4e', stem) + ((':' + std[0]) if c == 'kotlinc' and len(std) == 1 else '')
        ir = os.path.join(root, 'tests/fixtures/expected/ir', c, 'review/M6-T4e', stem + '.ir.json')
        cmd = [os.path.join(root, 'bin/achates'), 'jvm-run', '--no-cache', '--ir=' + ir, '--classpath=' + cp, '--method=' + m, '--inputs=' + tmp]
        if w != '-':
            cmd.append('--writes=' + w)
        p = subprocess.run(cmd, capture_output=True, env=env)
        bad = ('jvm-run exited %d: %s' % (p.returncode, p.stderr.decode(errors='replace')[-200:])) if p.returncode != 0 else \
            compare('the JVM', p.stdout.decode().split('\n')[:-1], want)
        if bad:
            fail('%s %s (--jvm): %s' % (c, m, bad))
        else:
            ok('%s %s (--jvm): the JVM gives the %d pinned lines' % (c, m, len(args)))

sys.exit(1 if fails else 0)
