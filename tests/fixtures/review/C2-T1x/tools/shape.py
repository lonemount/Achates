#!/usr/bin/env python3
"""Review tool for C2-T1x: the document shape of the set.

shape.py <the test writer's MutualBoundLocalsChgPast.java> <out .java>
shape.py --judge <manifest of the shape's document>     (exit 0 when the checker's verdicts are the ones below)

Writes the fixture's class again with eleven more methods after `run` (the fixture's one method, whose loop block is above
the mutual-block bound of docs/ownership.md, section 7):

  caller(II)I   calls run: REJECTED, UNKNOWN_EXTERNAL:<run's id> at the line of the call (section 8, "Callees")
  ev(I)I, od(I)I   two methods that call each other, far within the bound: ACCEPTED (section 8: "A cycle is callable when
                   each member passes those conditions"; section 12's `ev` and `od`)
  parity(I)I    calls ev: ACCEPTED
  evr(I)I, odr(I)I   (round 2) two methods that call each other, evr with an array local that it makes, writes and reads:
                     ACCEPTED like ev and od; the cycle has a member with a reference type and a member without
  sum([II)I     (round 4) a caller of run with an array parameter: REJECTED like caller, UNKNOWN_EXTERNAL:<run's id> at the line
                of the call, and no other reason
  back([II)[I   (round 4) calls run and returns its array parameter: an ordinary method outside S (rule `params-borrowed`,
                ALIAS_RETURN at the line of the return), which has exactly its own reasons: "the closure adds none to it"
                (section 8), at the second S* too
  back2([II)[I  (round 4) calls back and returns its array parameter: the same, with a callee that is outside S* from the start
  both([II)I    (round 5) calls back, which is outside S, and run: a method of S that is outside S* before the bound is read. It
                has UNKNOWN_EXTERNAL for each of the two calls, against the last S* (sections 7 and 8)
  low([I)I      (round 5) calls the JDK row Math.min: ACCEPTED, beside a refused block too (section 8: "JDK targets are admitted
                terminal rows"; the second S* has the same terminals as the first)

Nothing is larger than the fixture: the additions are eleven one-line methods.
"""
import json
import sys

ADDED = '''    static int caller(int n, int a) { return run(n, a) + 1; }
    static int ev(int n) { return n <= 0 ? 1 : od(n - 1); }
    static int od(int n) { return n <= 0 ? 0 : ev(n - 1); }
    static int parity(int n) { return ev(n); }
    static int evr(int n) { int[] t = new int[1]; t[0] = n; return t[0] <= 0 ? 1 : odr(t[0] - 1); }
    static int odr(int n) { return n <= 0 ? 0 : evr(n - 1); }
    static int sum(int[] a, int n) { return a[0] + run(n, n); }
    static int[] back(int[] a, int n) { a[0] = run(n, n); return a; }
    static int[] back2(int[] a, int n) { back(a, n); return a; }
    static int both(int[] a, int n) { back(a, n); return run(n, n); }
    static int low(int[] a) { return Math.min(a[0], 3); }
'''


def judge(path):
    """The verdicts of the texts on the shape, as the install's checker must give them (the plants' control)."""
    owner = 'ownership.MutualBoundLocalsChgPast'
    got = {}
    for e in json.load(open(path, encoding='utf-8'))['methods']:
        got[e['id'][len(owner):]] = (e['status'], sorted((r['code'], r.get('detail', '').split(':')[0], 'line' in r) for r in e.get('reasons', [])))
    want = {
        '#run(II)I': ('REJECTED', [('FIXPOINT_BLOCK', owner + '.run.loop0', False)]),
        '#caller(II)I': ('REJECTED', [('UNKNOWN_EXTERNAL', owner + '#run(II)I', True)]),
        '#ev(I)I': ('ACCEPTED', []),
        '#od(I)I': ('ACCEPTED', []),
        '#parity(I)I': ('ACCEPTED', []),
        '#evr(I)I': ('ACCEPTED', []),
        '#odr(I)I': ('ACCEPTED', []),
        '#sum([II)I': ('REJECTED', [('UNKNOWN_EXTERNAL', owner + '#run(II)I', True)]),
        '#back([II)[I': ('REJECTED', [('ALIAS_RETURN', '', True)]),
        '#back2([II)[I': ('REJECTED', [('ALIAS_RETURN', '', True)]),
        '#both([II)I': ('REJECTED', [('UNKNOWN_EXTERNAL', owner + '#back([II)[I', True), ('UNKNOWN_EXTERNAL', owner + '#run(II)I', True)]),
        '#low([I)I': ('ACCEPTED', []),
    }
    if got != want:
        sys.exit('shape.py: the checker says ' + repr(got) + ', the texts say ' + repr(want))


def main():
    if sys.argv[1] == '--judge':
        judge(sys.argv[2])
        return
    src = open(sys.argv[1], encoding='utf-8').read()
    if 'final class MutualBoundLocalsChgPast' not in src or 'static int run(int n, int a)' not in src:
        sys.exit('shape.py: the fixture is no longer the class MutualBoundLocalsChgPast with run(int n, int a)')
    for name in ('caller(', ' ev(', ' od(', 'parity(', ' evr(', ' odr(', ' sum(', ' back(', ' back2(', ' both(', ' low('):
        if name in src:
            sys.exit('shape.py: the fixture already has a method ' + name.strip('( '))
    end = src.rindex('}')
    with open(sys.argv[2], 'w', encoding='utf-8') as out:
        out.write(src[:end] + ADDED + src[end:])


if __name__ == '__main__':
    main()
