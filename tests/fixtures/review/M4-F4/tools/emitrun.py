import json, os, subprocess, sys
subprocess.run(["bash", os.path.join(os.path.dirname(os.path.abspath(sys.argv[6])), "scripts/lake.sh"), "--root", os.path.dirname(os.path.abspath(sys.argv[6])), "--check"]).returncode == 0 or sys.exit(1)
"""The deep part of the M4-F4 review for the four `emit` patches (not product code): each variant's package of tools/F4Emit.java (written
by tools/Plant4.java under <work>/<variant>/emit) is built against lean/ (`lake build Gen`, no warning, no error: a planted fault must
leave the functions well typed), and each line of expected/emit-inputs.tsv goes through the method's bridge entry (`#eval` of
`<lean>.«#call»`, the function the registry's `main` hands an input line to) and through the JVM (`achates jvm-run`, with the written
parameters of the product's manifest). The table, one row per input line, is method, JVM, then each variant's line; `=` stands for a line
equal to the JVM's.

usage: emitrun.py <work> <ir> <manifest> <classes> <achates> <lean dir> <inputs tsv> <variant>...    prints the table; exit 1 when a
package does not build or a line cannot be had"""

LAKEFILE = '''name = "gen"
defaultTargets = ["Gen"]
leanOptions = { autoImplicit = false }

[[require]]
name = "Achates"
path = "%s"

[[lean_lib]]
name = "Gen"
roots = ["Types", "Consts", "Funs", "Bridge"]
moreLeanArgs = ["-M", "3500"]
'''


def lean_string(s):
    return '"' + s.replace('\\', '\\\\').replace('"', '\\"') + '"'


def main():
    work, ir, manifest, classes, achates, lean, inputs = sys.argv[1:8]
    variants = sys.argv[8:]
    rows = []
    for line in open(inputs, encoding='utf-8'):
        line = line.rstrip('\n')
        if line and not line.startswith('#'):
            mid, value = line.split('\t')
            rows.append((mid, value))
    doc = json.load(open(ir))
    params = {m['id']: [p['name'] for p in m.get('params', [])] for m in doc['methods']}
    entries = {x['id']: x for x in json.load(open(manifest))['methods']}
    fails = 0
    # the JVM, one run per method
    jvm = {}
    tmp = os.path.join(work, 'jvm')
    os.makedirs(tmp, exist_ok=True)
    for n, mid in enumerate(dict.fromkeys(m for m, _ in rows)):
        lines = [v for m, v in rows if m == mid]
        f = os.path.join(tmp, 'in%d.ndjson' % n)
        open(f, 'w').write('\n'.join(lines) + '\n')
        e = entries[mid]
        names = params[mid]
        ctor = '#<init>' in mid
        idx = [str(names.index(w) - (1 if ctor else 0)) for w in e['writes']]
        cmd = [achates, 'jvm-run', '--no-cache', '--classpath', classes, '--ir', ir, '--method', mid, '--inputs', f]
        if idx:
            cmd.append('--writes=' + ','.join(idx))
        r = subprocess.run(cmd, capture_output=True, text=True)
        out = [l for l in r.stdout.split('\n') if l]
        if r.returncode != 0 or len(out) != len(lines):
            fails += 1
            print('FAIL jvm-run %s: exit %d %s' % (mid, r.returncode, (r.stderr or r.stdout)[-300:]))
            out = (out + ['<none>'] * len(lines))[:len(lines)]
        jvm[mid] = out
    want = []
    seen = {}
    for mid, _ in rows:
        k = seen.get(mid, 0)
        seen[mid] = k + 1
        want.append(jvm[mid][k])
    # each variant's package
    got = {}
    toolchain = open(os.path.join(lean, 'lean-toolchain')).read()
    for v in variants:
        pkg = os.path.join(work, v, 'emit')
        open(os.path.join(pkg, 'lakefile.toml'), 'w').write(LAKEFILE % os.path.abspath(lean))
        open(os.path.join(pkg, 'lean-toolchain'), 'w').write(toolchain)
        b = subprocess.run(['lake', 'build', 'Gen'], cwd=pkg, capture_output=True, text=True)
        log = b.stdout + b.stderr
        bad = [l for l in log.split('\n') if 'error' in l or 'warning:' in l]
        if b.returncode != 0 or bad:
            fails += 1
            print('FAIL %s: the package does not build without a warning: %s' % (v, bad[:6] or log[-400:]))
            got[v] = ['<no build>'] * len(rows)
            continue
        ck = ['import Bridge']
        for mid, value in rows:
            ck.append('#eval show IO Unit from do\n  match _root_.%s.«#call» %s with | .ok s => IO.println s | .error _ => IO.println "error"'
                      % (entries[mid]['lean'], lean_string(value)))
        open(os.path.join(pkg, 'Check.lean'), 'w').write('\n'.join(ck) + '\n')
        r = subprocess.run(['lake', 'env', 'lean', '-M', '3500', 'Check.lean'], cwd=pkg, capture_output=True, text=True)
        out = [l for l in (r.stdout + r.stderr).split('\n') if l]
        if r.returncode != 0 or len(out) != len(rows):
            fails += 1
            print('FAIL %s: the check module: exit %d %s' % (v, r.returncode, (r.stdout + r.stderr)[-400:]))
            out = (out + ['<none>'] * len(rows))[:len(rows)]
        got[v] = out
    print('method\tjvm\t' + '\t'.join(variants))
    for i, (mid, _) in enumerate(rows):
        print('\t'.join([mid.split('#', 1)[1], want[i]] + ['=' if got[v][i] == want[i] else got[v][i] for v in variants]))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
