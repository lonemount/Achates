"""The judge of tests/fixtures/review/M4-T2b (the checker for calls): the product's lines (tools/Judge2b.java, one JVM per batch of
documents) against the reviewer's expectations, pins and three second opinions. Not product code.

usage: python3 judge2b.py [--update] [--deep] [--quiet] <set dir> <work dir> <classpath>
  1. tools/probes2b.py writes <work>/probes/*.ir.json and expect.txt; Judge2b runs on them (and the emitter on c01_use_mk) -> product.txt;
  2. every expectation holds (compare2b.py: an ACCEPT field by field, R and W as sets; a REJECT as codes and details; NOMANIFEST);
  3. product.txt is expected/probes.txt byte for byte (the lines of the reasons, the shapes, the resolution's facts; --update writes it,
     and only it);
  4. the prototype of docs/notes/ownership-m4 judges every probe it can read: each difference is a line of expected/notes.txt, so that a
     new disagreement, or a note that goes away, is seen; the file is written by hand, each line in the group `standing` (the readings
     that docs/reviews/M4-T2b.md records; the group `until-M4-T16d` of M4-T16c's leaf rule was emptied at M4-T16d's review, every
     line an agreement);
  5. every method the product accepts is run on the JVM's heap and in the value model with the product's write-backs (12 inputs; the
     probes named `nomodel` or `noproto` are not);
  6. the reviewer's fixtures of M4-T3a (its review_cases.py: the IR of every fixture file of that set) through the product: every line
     of that set's expected/*.own.txt (the reviewer's reading of the text, pinned against the author's prototype) is the product's;
  7. random documents of the prototype's generator (gen.py; half of them in its `alias` profile): the product and the prototype give the
     same verdict, reasons, lists and words to every method, and every method the product accepts runs on the heap and in the model with
     the product's write-backs. 60 documents in the gate, 1500 with --deep.
exit 1 on any failure."""
import json, os, random, re, subprocess, sys
sys.dont_write_bytecode = True
here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, here)
import docs2b                                          # noqa: E402
import own                                             # noqa: E402  (the prototype, on the path through docs2b)
import own6                                            # noqa: E402  (M6-T1e reviewer step: docs/ownership.md's KN4 over the prototype)
own6.install(own)

NOTES_GROUPS = ('standing',)

def read_notes(path):
    """expected/notes.txt -> {note text: group}; a line is `<group> <probe> <method id> | product <its line> | prototype <its line>`"""
    out = {}
    for l in open(path).read().split('\n'):
        if not l.strip() or l.startswith('#'):
            continue
        group, text = l.split(' ', 1)
        if group not in NOTES_GROUPS:
            raise SystemExit('%s: unknown group %r' % (path, group))
        if text in out:
            raise SystemExit('%s: twice: %s' % (path, text))
        out[text] = group
    return out


JVM =['java', '-XX:ActiveProcessorCount=1', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-Xss64m']

def driver(cp, d, *extra):
    p = subprocess.run(JVM + ['-cp', cp, 'achates.own.Judge2b', d] + list(extra), capture_output=True, text=True)
    return p.returncode, p.stdout, p.stderr

def heap_vs_model(d, by, skip, n_in, label, quiet):
    """the JVM's heap against the value model on every method the product accepts; -> (runs, failures)"""
    runs = fails = 0
    for f in sorted(os.listdir(d)):
        if not f.endswith('.ir.json'):
            continue
        name = f[:-len('.ir.json')]
        if name not in by or skip(name):
            continue
        docj = json.load(open(os.path.join(d, f)))
        D = own.Doc(docj)
        res = docs2b.product_res(by[name])
        rng = random.Random(name)
        for mid in sorted(res):
            runs += 1
            fs = docs2b.run_inputs(D, res, mid, rng, n_in)
            if fs:
                fails += 1
                print('FAIL %s %s %s: the product accepts it and its model differs from the JVM (%d of %d inputs): %s' % (label, name, mid, len(fs), n_in, fs[0][:400]))
    return runs, fails

def main():
    argv = sys.argv[1:]; update = deep = quiet = False
    while argv and argv[0].startswith('--'):
        a = argv.pop(0)
        if a == '--update': update = True
        elif a == '--deep': deep = True
        elif a == '--quiet': quiet = True
        else: raise SystemExit('unknown option ' + a)
    setdir, work, cp = argv
    fails = 0
    # ---- 1. the probes and the product
    probes = os.path.join(work, 'probes'); os.makedirs(probes, exist_ok=True)
    subprocess.run([sys.executable, os.path.join(here, 'probes2b.py'), probes], check=True)
    rc, out, err = driver(cp, probes, '-emit', 'c01_use_mk')
    product = os.path.join(work, 'product.txt'); open(product, 'w').write(out)
    if rc != 0:
        print('FAIL the driver exited %d: %s' % (rc, err[-800:])); return 1
    lines = out.split('\n')
    for l in lines:
        if ' INVALID ' in l or (' CRASH ' in l and 'rests_on_L33' not in l.split(' ')[0]) or ' DRIFT ' in l:
            fails += 1; print('FAIL ' + l[:400])   # a CRASH is a failure but on a document that breaks L33 on purpose (the verdict's N3; its line is pinned)
    # ---- 2. the expectations
    q = subprocess.run([sys.executable, os.path.join(here, 'compare2b.py'), os.path.join(probes, 'expect.txt'), product], capture_output=True, text=True)
    for l in q.stdout.split('\n'):
        if l.startswith('FAIL') or l.startswith('   ') or (not quiet and l.startswith('ok')):
            print(l)
    print('   ' + q.stdout.strip().split('\n')[-1])
    if q.returncode != 0:
        fails += 1
    emit = [l for l in lines if l.startswith('EMIT ')]
    # M4-T4b reviewer step: docs/naming.md ("Which methods", M4-T4a) has the emitter write every accepted method, a call of M4 included, so
    # the emitter now writes this document (until M4-T4b it stopped, naming M4-T4b); its text is judged by review/M3-T4a's object check
    if emit != ['EMIT c01_use_mk WROTE']:
        fails += 1; print('FAIL the emitter did not write the accepted document c01_use_mk (a call of M4): %s' % emit)
    else:
        print('ok   the emitter writes an accepted document whose only construct of M4 is a call (c01_use_mk)')
    body = '\n'.join(l for l in lines if not l.startswith('EMIT ')) + '\n'
    # ---- 3. the pin
    pin = os.path.join(setdir, 'expected', 'probes.txt')
    if update:
        open(pin, 'w').write(body); print('wrote', pin)
    elif open(pin).read() != body:
        fails += 1; print('FAIL product.txt differs from expected/probes.txt:')
        old = open(pin).read().split('\n'); new = body.split('\n'); shown = 0
        for a, b in zip(old, new):
            if a != b and shown < 6:
                print('   pin: ' + a[:240]); print('   got: ' + b[:240]); shown += 1
        if len(old) != len(new):
            print('   %d lines in the pin, %d in the product' % (len(old), len(new)))
    else:
        print('ok   the product\'s %d lines are expected/probes.txt byte for byte' % len([l for l in body.split('\n') if l]))
    by, _ = docs2b.parse(body)
    # ---- 4. the prototype's notes
    npin = os.path.join(setdir, 'expected', 'notes.txt')
    pinned = read_notes(npin)
    notes, unread, nfails = [], [], 0
    groups = dict.fromkeys(NOTES_GROUPS, 0)
    for f in sorted(os.listdir(probes)):
        if not f.endswith('.ir.json'):
            continue
        name = f[:-len('.ir.json')]
        if 'noproto' in name:
            continue
        docj = json.load(open(os.path.join(probes, f)))
        pl = docs2b.proto_lines(own, docj)
        if pl is None:
            unread.append(name); continue
        heads = dict((mid, docs2b.head(line)) for mid, line in by.get(name, {}).items())
        texts = dict((mid, '%s %s | product %s | prototype %s' % (name, mid, heads[mid], pl.get(mid))) for mid in heads if heads[mid] != pl.get(mid))
        for mid, text in sorted(texts.items()):
            notes.append(text); group = pinned.get(text)
            if group is None:
                nfails += 1; print('FAIL a difference from the prototype that expected/notes.txt does not hold (judge it against the text first): ' + text[:300])
                continue
            groups[group] += 1
    for text, group in sorted(pinned.items()):
        if text not in notes:
            nfails += 1
            print('FAIL the standing difference is not seen: %s (docs/reviews/M4-T2b.md records it; say why it went)' % text[:300])
    fails += nfails
    if not nfails:
        print('ok   the prototype agrees with the product on every probe it reads but the %d of expected/notes.txt (%d standing); it cannot read %d (%s)' % (
            len(notes), groups['standing'], len(unread), ', '.join(unread)))
    # ---- 5. the JVM against the model on the probes
    runs, bad = heap_vs_model(probes, by, lambda n: 'nomodel' in n or 'noproto' in n or n in unread, 12, 'probe', quiet)
    fails += bad
    print('%s   the JVM agrees with the value model (the product\'s write-backs) on %d of %d accepted methods of the probes, 12 inputs each' % ('ok' if not bad else 'FAIL', runs - bad, runs))
    # ---- 6. the fixtures of the M4-T3a review set
    t3a_tools = os.path.join(docs2b.ROOT, 'tests', 'fixtures', 'review', 'M4-T3a', 'tools')
    sys.path.insert(0, t3a_tools)
    import review_cases                                 # noqa: E402
    t3a = os.path.join(work, 't3a'); os.makedirs(t3a, exist_ok=True)
    docs2b.reset_lines()
    for stem, build in sorted(review_cases.FIXTURES.items()):
        json.dump(docs2b.fix(build()), open(os.path.join(t3a, stem + '.ir.json'), 'w'))
    rc, out, err = driver(cp, t3a)
    if rc != 0:
        fails += 1; print('FAIL the driver exited %d on the M4-T3a cases: %s' % (rc, err[-400:]))
    tby, tdoc = docs2b.parse(out)
    pinned = bad = 0
    for stem in sorted(review_cases.FIXTURES):
        for d in tdoc.get(stem, []):
            if not d.startswith('UNNAMED'):
                bad += 1; print('FAIL M4-T3a case %s: %s' % (stem, d[:300]))
        for line in open(os.path.join(docs2b.ROOT, 'tests', 'fixtures', 'review', 'M4-T3a', 'expected', stem + '.own.txt')):
            line = line.rstrip('\n')
            if not line:
                continue
            mid, rest = line.split(' ', 1)
            pinned += 1
            got = tby.get(stem, {}).get(mid)
            if got is None or not same_t3a(rest, got):
                bad += 1; print('FAIL M4-T3a case %s %s:\n   pin  %s\n   got  %s' % (stem, mid, rest[:300], (got or '')[:300]))
    fails += bad
    print('%s   the product gives the %d pinned lines of the M4-T3a set (%d fixture files) %s' % ('ok' if not bad else 'FAIL', pinned, len(review_cases.FIXTURES), 'all' if not bad else 'but %d' % bad))
    # ---- 7. random documents
    import gen
    count = 1500 if deep else 60
    n_in = 8 if deep else 4
    rnd = os.path.join(work, 'random'); os.makedirs(rnd, exist_ok=True)
    for i in range(count):
        seed = 20261006 + i
        os.environ['GEN_PROFILE'] = 'alias' if i % 2 else ''
        gen.ALIAS = (i % 2 == 1)
        docs2b.reset_lines()
        json.dump(docs2b.fix(gen.gen_doc(seed)), open(os.path.join(rnd, 'g%05d.ir.json' % i), 'w'))
    rc, out, err = driver(cp, rnd)
    if rc != 0:
        fails += 1; print('FAIL the driver exited %d on the random documents: %s' % (rc, err[-400:]))
    rby, rdoc = docs2b.parse(out)
    invalid = methods = diffs = 0
    for name, ds in sorted(rdoc.items()):
        for d in ds:
            if d.startswith('INVALID V-ASG-1'):
                invalid += 1   # the generator's own slip (a scalar local assigned an object), which the validator refuses: not judged
            elif not d.startswith('UNNAMED'):
                fails += 1; print('FAIL random %s: %s' % (name, d[:300]))
    for f in sorted(os.listdir(rnd)):
        name = f[:-len('.ir.json')]
        if name not in rby:
            continue
        pl = docs2b.proto_lines(own, json.load(open(os.path.join(rnd, f))))
        for mid, line in sorted(rby[name].items()):
            methods += 1
            if pl is None or docs2b.head(line) != pl.get(mid):
                diffs += 1
                if diffs <= 5:
                    print('FAIL random %s %s:\n   product   %s\n   prototype %s' % (name, mid, docs2b.head(line)[:300], (pl or {}).get(mid, '')[:300]))
    if invalid > count // 10:
        fails += 1; print('FAIL %d of %d random documents are invalid (more than a tenth)' % (invalid, count))
    fails += 1 if diffs else 0
    accepted = sum(1 for v in rby.values() for l in v.values() if l.startswith('ACCEPT'))
    print('%s   %d random documents (%d invalid, the generator\'s), %d methods, %d accepted: the prototype %s' % (
        'ok' if not diffs else 'FAIL', count, invalid, methods, accepted, 'agrees on every one' if not diffs else 'differs on %d' % diffs))
    runs, bad = heap_vs_model(rnd, rby, lambda n: False, n_in, 'random', quiet)
    fails += bad
    print('%s   the JVM agrees with the value model (the product\'s write-backs) on %d of %d accepted random methods, %d inputs each' % ('ok' if not bad else 'FAIL', runs - bad, runs, n_in))
    nexp = len(open(os.path.join(probes, 'expect.txt')).read().split('\n')) - 1
    print('M4-T2b judge: %d probe documents, %d expectations, %d notes, %d failures' % (len([f for f in os.listdir(probes) if f.endswith('.ir.json')]), nexp, len(notes), fails))
    return 1 if fails else 0

def same_t3a(pin, got):
    """a line of the M4-T3a set's pins (`ACCEPT reads=.. writes=.. ret=.. callees=.. assumes=..` or `REJECT [codes]`) against the product's"""
    import re
    if pin.startswith('REJECT'):
        if not got.startswith('REJECT'):
            return False
        want = sorted(x for x in pin[pin.index('[') + 1:pin.rindex(']')].split(', ') if x)
        have = sorted(set(re.sub(r'@\d+$', '', x) for x in got[got.index('[') + 1:got.index(']')].split(', ') if x))
        return want == have
    m = re.match(r'ACCEPT reads=(\[.*?\]) writes=(\[.*?\]) ret=(\S+) callees=(\[.*?\]) assumes=(\[.*?\])$', pin)
    g = re.match(r'ACCEPT reads=(\[.*?\]) writes=(\[.*?\]) ret=(\S+) assumes=(\[.*?\]) hazards=\[.*?\] callees=(\[.*?\])', got)
    return bool(m and g) and (m.group(1), m.group(2), m.group(3), m.group(4), m.group(5)) == (g.group(1), g.group(2), g.group(3), g.group(5), g.group(4))

if __name__ == '__main__':
    sys.exit(main())
