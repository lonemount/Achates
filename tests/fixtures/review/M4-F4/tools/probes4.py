"""The gate's judge of the M4-F4 probes (not product code), over what tools/Plant4.java wrote under <work>/<variant>/:
  own   the table of tools/owntable.py (each method of tools/F4Own.java: the product's verdict and `writes`, and each own patch's) must be
        expected/own.tsv, which the reviewer derived from docs/ownership.md and each entry's `bug` before reading it off (docs/reviews/M4-F4.md);
  stat  the same table of tools/Statics4.java's static-table document (since M5-T2c) must be expected/stat.tsv, derived the same way
        (docs/ownership.md 5.2 and section 6, "statics (M5)"; docs/reviews/M5-T2c.md);
  emit  for each emit patch, the functions of Funs.lean and the entries of Bridge.lean (tools/F4Emit.java) whose text differs from the
        product's must be those of expected/emit.tsv: the bug reaches them, and nothing else moves.

usage: probes4.py <work> <set dir> [--update]          exit 0 when the three tables are the pinned ones"""
import os, re, sys

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True   # importing owntable must write nothing into the set
sys.path.insert(0, here)
import owntable  # noqa: E402

OWN = ['own-off-alias-args', 'own-off-alias-args-write-read', 'own-off-alias-args-both-written', 'own-alias-args-index-vars-distinct',
       'own-alias-args-receiver-skipped', 'own-alias-args-read-only-rejected', 'own-summary-drop-callee-writes',
       'own-summary-drop-receiver-writes', 'own-summary-scc-single-round']
EMIT = ['emit-tuple-drop-this', 'emit-return-entry-this', 'emit-call-no-writeback-this', 'emit-ctor-result-zero-object']


def blocks(path, start):
    """{name: text} of the blocks of a Lean file that start with a line matching `start` (group 1 the name)."""
    out, name, buf = {}, None, []
    for line in open(path, encoding='utf-8'):
        m = re.match(start, line)
        if m:
            if name:
                out[name] = ''.join(buf)
            name, buf = m.group(1), []
        if name:
            buf.append(line)
    if name:
        out[name] = ''.join(buf)
    return out


def emit_rows(work):
    rows = ['# variant\tfile\tfunction whose text differs from the product\'s']
    for v in EMIT:
        for f, start in (('Funs.lean', r'^def (\S+)'), ('Bridge.lean', r'^def (\S+)')):
            a = blocks(os.path.join(work, 'control', 'emit', f), start)
            b = blocks(os.path.join(work, v, 'emit', f), start)
            for n in sorted(set(a) | set(b)):
                if a.get(n) != b.get(n):
                    rows.append('%s\t%s\t%s' % (v, f, n))
    return rows


def compare(name, got, pin, update):
    path = os.path.join(sys.argv[2], 'expected', pin)
    text = '\n'.join(got) + '\n'
    if update:
        open(path, 'w').write(text)
        return 0
    want = open(path).read() if os.path.isfile(path) else ''
    if want == text:
        print('ok   %s: %d rows, as expected/%s' % (name, len(got) - 1, pin))
        return 0
    w, g = want.split('\n'), text.split('\n')
    print('FAIL %s differs from expected/%s:' % (name, pin))
    for line in [x for x in w if x not in g][:12]:
        print('   pinned  ' + line)
    for line in [x for x in g if x not in w][:12]:
        print('   now     ' + line)
    return 1


def main():
    work, update = sys.argv[1], '--update' in sys.argv
    fails = compare('own probes', owntable.table(work, ['control'] + OWN), 'own.tsv', update)
    fails += compare('static-table probes', owntable.table(work, ['control'] + OWN, owntable.STAT), 'stat.tsv', update)
    fails += compare('emit probes', emit_rows(work), 'emit.tsv', update)
    print('probes4: %d failure(s)' % fails)
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
