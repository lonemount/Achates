"""The power check of the M4-F4 probes (--deep; not product code): each plant is a wrong version of one of the 13 patches (an added line
of it changed, so that it still applies), the kind of slip the entry's boundary rules out. tools/Plant4.java runs it on the probes in a
scratch root (the checkout's frontend/ linked, the one patch written), and the probes must see it: its column of the own table, or its
rows of the emit table, differ from the pinned ones. A plant that the probes do not see is a hole in them.

usage: power4.py <repo root> <set dir> <work> <lib> <own ir> <emit ir> <stat ir>          exit 0 when every plant is seen

Since M5-T2c an own plant is also seen by its column of the static-table probes (expected/stat.tsv)."""
import os, subprocess, sys

here = os.path.dirname(os.path.abspath(__file__))
sys.dont_write_bytecode = True   # importing owntable must write nothing into the set
sys.path.insert(0, here)
import owntable, probes4  # noqa: E402

PLANTS = [
    # name, id, the text of an added line, its replacement, what the entry's boundary says
    # (since M5-T2c's round 2 the patch takes position 0 out of a copy of the refs; since its merge of main the JDK rows, which have no
    #  callee record, are static targets whose position 0 both receiver patches keep)
    ('receiver-also-static', 'own-alias-args-receiver-skipped', 'if (callee != null && callee.hasReceiver()) independentRefs.remove(0);',
     'independentRefs.remove(0);', 'a static method\'s argument 0 is still judged'),
    ('receiver-also-jdk', 'own-alias-args-receiver-skipped', 'if (callee != null && callee.hasReceiver()) independentRefs.remove(0);',
     'if (callee == null || callee.hasReceiver()) independentRefs.remove(0);', 'a JDK row\'s position 0 (arraycopy\'s source) is still judged'),
    ('index-also-covers', 'own-alias-args-index-vars-distinct', 'overlaps(new CallAccess(binding, List.of()), false)',
     'overlaps(new CallAccess(binding, List.of()), true)', 'binding invalidation keeps the relation of section 4'),
    ('index-any-step', 'own-alias-args-index-vars-distinct', '&& !px.name().equals(py.name())) {', ') {',
     'one variable twice is one place'),
    ('both-written-also-3a', 'own-off-alias-args-both-written', '// Planted: clause 3b is not reported; clause 3a still is.',
     'return; // Planted: 3b not reported, and 3a not asked after it', 'clause 3a stays when clause 3b is off'),
    ('read-only-any-reach', 'own-alias-args-read-only-rejected', 'anyMatch(s -> s.param() == j0)', 'anyMatch(s -> true)',
     'a parameter the callee does not reach is no overlap'),
    # (since M6-T1e the patch bypasses write(q) for that position: its added test is the one changed)
    ('receiver-writes-static', 'own-summary-drop-receiver-writes', 'if (callee != null && callee.hasReceiver() && w.param() == 0) {',
     'if (w.param() == 0) {', 'a static callee\'s position 0 is still added'),
    ('receiver-writes-jdk', 'own-summary-drop-receiver-writes', 'if (callee != null && callee.hasReceiver() && w.param() == 0) {',
     'if ((callee == null || callee.hasReceiver()) && w.param() == 0) {', 'a JDK row\'s position 0 (fill\'s array) is still added'),
    ('scc-no-op', 'own-summary-scc-single-round', '} while (false);', '} while (changed);', 'the plant must change something'),
    ('nowb-also-ctor', 'emit-call-no-writeback-this', 'if (!ctor && (callee.method().hasReceiver() && writes.get(j) == 0)) continue;',
     'if (callee.method().hasReceiver() && writes.get(j) == 0) continue;', 'a constructor\'s write-back stays'),
    ('ctor-also-methods', 'emit-ctor-result-zero-object', 'return ObjectTypes.constructor(method) && w.root().parameter()',
     'return w.root().parameter()', 'an ordinary method\'s result stays'),
    ('tuple-also-static', 'emit-tuple-drop-this', '&& (ObjectTypes.constructor(callee) || !(callee.hasReceiver() && k == 0))) out.add(k);',
     '&& (ObjectTypes.constructor(callee) || !(k == 0))) out.add(k);', 'a static callee\'s argument 0 is written back'),
    # Not planted: the constructor test of emit-tuple-drop-this (`ObjectTypes.constructor(...) ||`, twice) is redundant, since a
    # constructor's receiver is never in `writes` (docs/naming.md, "A constructor"): taking it out is an equivalent mutant.
]


def main():
    root, setdir, work, lib, own_ir, emit_ir, stat_ir = sys.argv[1:8]
    pinned_own = [l.split('\t') for l in open(os.path.join(setdir, 'expected', 'own.tsv')).read().split('\n') if l]
    pinned_stat = [l.split('\t') for l in open(os.path.join(setdir, 'expected', 'stat.tsv')).read().split('\n') if l]
    pinned_emit = [l for l in open(os.path.join(setdir, 'expected', 'emit.tsv')).read().split('\n') if l and not l.startswith('#')]
    fails = 0
    for name, pid, old, new, why in PLANTS:
        proot = os.path.join(work, name)
        os.makedirs(os.path.join(proot, 'mutation', 'patches'), exist_ok=True)
        if not os.path.exists(os.path.join(proot, 'frontend')):
            os.symlink(os.path.join(root, 'frontend'), os.path.join(proot, 'frontend'))
        text = open(os.path.join(root, 'mutation', 'patches', pid + '.patch')).read()
        if text.count(old) != 1:
            fails += 1
            print('FAIL plant %s: its text occurs %d times in %s.patch' % (name, text.count(old), pid))
            continue
        planted = text.replace(old, new)
        open(os.path.join(proot, 'mutation', 'patches', pid + '.patch'), 'w').write(planted)
        out = os.path.join(work, name + '-out')
        r = subprocess.run(['java', '-XX:TieredStopAtLevel=1', '-XX:+UseSerialGC', '-XX:-UsePerfData', '-XX:ActiveProcessorCount=1',
                            os.path.join(here, 'Plant4.java'), '--statics', stat_ir, proot, lib, out, own_ir, emit_ir, pid], capture_output=True, text=True)
        if r.returncode != 0:
            fails += 1
            print('FAIL plant %s: the planted patch does not run: %s' % (name, (r.stdout + r.stderr)[-300:]))
            continue
        if pid.startswith('own-'):
            seen = []
            for pinned, which in ((pinned_own, owntable.OWN), (pinned_stat, owntable.STAT)):
                k = pinned[0].index(pid)
                want = [(row[0], row[k]) for row in pinned[1:]]
                got = [tuple(l.split('\t')) for l in owntable.table(out, [pid], which)[1:]]
                seen += [(a[0], a[1], b[1]) for a, b in zip(want, got) if a != b]
            seen_text = '; '.join('%s %s -> %s' % s for s in seen[:3])
        else:
            want = [l for l in pinned_emit if l.startswith(pid + '\t')]
            rows = []
            for f, start in (('Funs.lean', r'^def (\S+)'), ('Bridge.lean', r'^def (\S+)')):
                a = probes4.blocks(os.path.join(out, 'control', 'emit', f), start)
                b = probes4.blocks(os.path.join(out, pid, 'emit', f), start)
                rows += ['%s\t%s\t%s' % (pid, f, n) for n in sorted(set(a) | set(b)) if a.get(n) != b.get(n)]
            seen = sorted(set(rows) ^ set(want))
            seen_text = '; '.join(x.split('\t', 1)[1] for x in seen[:3])
        if seen:
            print('ok   plant %-24s seen: %d row(s) differ (%s)' % (name, len(seen), seen_text))
        else:
            fails += 1
            print('FAIL plant %-24s is seen by no probe%s' % (name, ' (' + why + ')' if why else ''))
    print('power4: %d plants, %d failure(s)' % (len(PLANTS), fails))
    return 1 if fails else 0


if __name__ == '__main__':
    sys.exit(main())
