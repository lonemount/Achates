#!/usr/bin/env python3
"""The M4-F4 review's check of the 13 `java-patch` entries that M4-F4 added, by text (no JVM; not product code). review/M3-T18's
tools/patches.py checks every java-patch entry's shape, its strict apply and its changed lines against the pins, which it reads from its
own expected/ and from this set's (expected/changed-lines.sha256, expected/patches.tsv). This tool restates, for each of the 13, what the
reviewer read in the changed lines: what the patch deletes, and what its added lines must hold, as the entry's `bug` asks.

usage: patches4.py <repo root> <set dir>          exit 0 when every check passes; each failure is one line `FAIL ...`
"""
import os
import re
import sys

MA = "frontend/own/src/main/java/achates/own/MethodAnalysis.java"
CA = "frontend/own/src/main/java/achates/own/CallAccess.java"
OC = "frontend/own/src/main/java/achates/own/OwnChecker.java"
HE = "frontend/emit/src/main/java/achates/emit/Heap.java"
FL = "frontend/emit/src/main/java/achates/emit/Flow.java"
TR = "frontend/emit/src/main/java/achates/emit/Translator.java"

# Since M6-T1e: the product's write(q) (KN4 (a′)), which every store and every callee write goes through; the two summary readings
# below are made against this body, so a change of it fails here until they are read again
WRITE_BODY = ["private State write(State st, CallAccess slot, Optional<Integer> line) {",
              'if (slot.argument().root().frozen()) rep("STATIC_ARRAY_WRITE", line);',
              "Shape shape = slot.shape();",
              "if (report && !classFlowsOnly && shape != null) writes.add(shape);",
              "return st.invalidate(slot::covers);",
              "}"]
# the one added line that may hold a word a reading forbids (`rep(`, `write(`): write(q)'s own report, kept where a port bypasses it
KEPT_REPORT = 'if (effect.argument().root().frozen()) rep("STATIC_ARRAY_WRITE", line);'

# id: (files, the deleted lines (stripped, in order), the added lines' text must hold each of these (in order, stripped, as substrings),
#      the added lines must hold none of these (KEPT_REPORT, exactly, excepted))
READING = {
    # rule 3 off as a whole: the one call of both clauses goes, the effects of rule 4 stay (they follow it in the method)
    # (since M5-T2c the call takes the parameter types and the arraycopy flag of a JDK row: re-based, re-pinned in round 2 of M5-T2c)
    "own-off-alias-args": ([MA], ["independence(params, summary, refs, row != null && row.arraycopy(), line);"], ["// Planted"],
                           ["rep(", "independence("]),
    # 3a alone: the report of alias(), the clause-3a helper; 3b's report stays
    "own-off-alias-args-write-read": ([MA], ['rep("ALIAS_ARGS", line); // 3a: a written place is reached through another parameter'],
                                      ["// Planted"], ["rep("]),
    # 3b alone: the report of the overlapping written pair; the 3a loop after it stays
    "own-off-alias-args-both-written": ([MA], ['rep("ALIAS_ARGS", line); // 3b: two overlapping write-backs'], ["// Planted"], ["rep("]),
    # two index steps on two different local variables taken as different places, for rule 3 only: covers (rule 4's binding
    # invalidation) keeps the relation of section 4
    "own-alias-args-index-vars-distinct": ([CA], ["return binding.parts().size() >= size() && overlaps(new CallAccess(binding, List.of()));"],
                                           ["return overlaps(other, true);",
                                            "private boolean overlaps(CallAccess other, boolean distinctVariables) {",
                                            "if (distinctVariables && step(i) instanceof PathStep.Index x && other.step(i) instanceof PathStep.Index y",
                                            "x.expr() instanceof achates.ir.Ir.Load lx && lx.place() instanceof achates.ir.Ir.LocalPlace px",
                                            "y.expr() instanceof achates.ir.Ir.Load ly && ly.place() instanceof achates.ir.Ir.LocalPlace py",
                                            "!px.name().equals(py.name())) {",
                                            "return false;",
                                            "return binding.parts().size() >= size() && overlaps(new CallAccess(binding, List.of()), false);"],
                                           ["rep("]),
    # the receiver (position 0 of a method that has one, by the count of its parameters, not by name) left out of both sides of rule 3.
    # Since M5-T2c (re-based, round 2): position 0 is taken out of a copy of the refs that independence() gets, for a lifted callee with a
    # receiver; both of its loops (3b, and 3a's alias() inside them) iterate that copy, as the M4-F4 patch skipped k == 0 and j == 0 in
    # them; rule 4's effects after the call still read the original refs; a JDK row (no callee record) is static and keeps every ref
    "own-alias-args-receiver-skipped": ([MA], ["independence(params, summary, refs, row != null && row.arraycopy(), line);"],
                                        ["// Planted",
                                         "Map<Integer, Path> independentRefs = new TreeMap<>(refs);",
                                         "if (callee != null && callee.hasReceiver()) independentRefs.remove(0);",
                                         "independence(params, summary, independentRefs, row != null && row.arraycopy(), line);"],
                                        ["rep(", "refs.remove(", "out ="]),
    # too strict: two tracked arguments that the callee reaches (R or W) and whose paths may overlap are ALIAS_ARGS; nothing deleted.
    # Since M5-T2c (re-based, round 2) the types come from params (a lifted callee's or a JDK row's); the planted loop runs before 5.2's
    # equal-path exception of System.arraycopy, so the mutant also rejects arraycopy(a, i, a, j, n): one more place where it is too strict
    "own-alias-args-read-only-rejected": ([MA], [],
                                          ["for (var second : refs.entrySet()) {",
                                           "if (k0 != j0 && classes.isTracked(params.get(k0)) && classes.isTracked(params.get(j0))",
                                           "summary.reads().stream(), summary.writes().stream()).anyMatch(s -> s.param() == k0)",
                                           "summary.reads().stream(), summary.writes().stream()).anyMatch(s -> s.param() == j0)",
                                           "new CallAccess(first.getValue(), List.of()).overlaps(new CallAccess(second.getValue(), List.of()))) {",
                                           'rep("ALIAS_ARGS", line);'],
                                          []),
    # rule 4's writes not added to the caller's W; the stale step after it (binding invalidation) stays.
    # Since M6-T1e (KN4 (a′)) every callee write is the product's write(q) (WRITE_BODY below: the static-write report for an S(F) root, the
    # shape into W, then the binding invalidation): the port replaces that call by its first and third parts, so only W loses the shape;
    # the one report it adds is write(q)'s own STATIC_ARRAY_WRITE, kept (KEPT_REPORT)
    "own-summary-drop-callee-writes": ([MA], ["out = write(out, effect, line);"],
                                       [KEPT_REPORT, "out = out.invalidate(effect::covers);"], ["writes.add(", "write(", "rep("]),
    # the same for the shapes at position 0 of a callee that has a receiver.
    # Since M5-T2c's merge of main (re-based by the builder, read again and re-pinned by the reviewer): a call linked to a JDK row has no
    # callee record (callee null, 5.2); the row is a static target, so its position 0 (fill's array) is no receiver and is still added.
    # Since M6-T1e: as the entry above, for position 0 of a lifted callee with a receiver only; every other shape through write(q)
    "own-summary-drop-receiver-writes": ([MA], ["out = write(out, effect, line);"],
                                         ["if (callee != null && callee.hasReceiver() && w.param() == 0) {", KEPT_REPORT,
                                          "out = out.invalidate(effect::covers);", "} else out = write(out, effect, line);"],
                                         ["rep(", "callee == null", "writes.add("]),
    # one round per component; the round's body (member order, union, the judgement kept) unchanged
    "own-summary-scc-single-round": ([OC], ["} while (changed);"], ["} while (false);"], []),
    # the receiver left out of the written roots of an ordinary method and of an ordinary callee's write-back positions; a constructor's
    # receiver (its result) stays in both
    "emit-tuple-drop-this": ([HE], ["writtenRoots.forEach(r -> w.add(byRoot.get(r)));",
                                    "if (names.contains(callee.params().get(k).name())) out.add(k);"],
                             ["writtenRoots.stream().filter(r -> ObjectTypes.constructor(method)",
                              "|| !(method.hasReceiver() && r.index() == 0)).forEach(r -> w.add(byRoot.get(r)));",
                              "if (names.contains(callee.params().get(k).name())",
                              "&& (ObjectTypes.constructor(callee) || !(callee.hasReceiver() && k == 0))) out.add(k);"], []),
    # an ordinary method's returned receiver read from the entry parameter, in the return's text and in the liveness at a return
    "emit-return-entry-this": ([FL, HE, TR], ["heap.returned.forEach(w -> u.set(var(w.name())));",
                                              "case Ir.ReturnVoid r -> heap.returned.forEach(w -> u.set(var(w.name())));",
                                              "parts.add(scope.get(w.name()));",
                                              "heap.returned.forEach(w -> b.set(flow.var(w.name())));"],
                               ["heap.returned.forEach(w -> u.set(var(heap.returnName(w))));",
                                "case Ir.ReturnVoid r -> heap.returned.forEach(w -> u.set(var(heap.returnName(w))));",
                                "String returnName(RootVar w) {",
                                "return !ObjectTypes.constructor(method) && w.root().parameter() && w.root().index() == 0",
                                "&& method.hasReceiver() ? method.params().get(0).name() : w.name();",
                                "parts.add(scope.get(heap.returnName(w)));",
                                "heap.returned.forEach(w -> b.set(flow.var(heap.returnName(w))));"], []),
    # the write-back of an ordinary callee's receiver skipped; the call's binder and every other write-back stay
    "emit-call-no-writeback-this": ([TR], [], ["if (!ctor && (callee.method().hasReceiver() && writes.get(j) == 0)) continue;"], []),
    # a constructor's result read from the entry receiver (the zero object, or this(...)'s receiver)
    "emit-ctor-result-zero-object": ([FL, HE, TR], ["heap.returned.forEach(w -> u.set(var(w.name())));",
                                                    "case Ir.ReturnVoid r -> heap.returned.forEach(w -> u.set(var(w.name())));",
                                                    "parts.add(scope.get(w.name()));",
                                                    "heap.returned.forEach(w -> b.set(flow.var(w.name())));"],
                                     ["heap.returned.forEach(w -> u.set(var(heap.returnName(w))));",
                                      "case Ir.ReturnVoid r -> heap.returned.forEach(w -> u.set(var(heap.returnName(w))));",
                                      "String returnName(RootVar w) {",
                                      "return ObjectTypes.constructor(method) && w.root().parameter() && w.root().index() == 0",
                                      "&& method.hasReceiver() ? method.params().get(0).name() : w.name();",
                                      "parts.add(scope.get(heap.returnName(w)));",
                                      "heap.returned.forEach(w -> b.set(flow.var(heap.returnName(w))));"], []),
}

fails = 0


def fail(msg):
    global fails
    fails += 1
    print("FAIL " + msg)


def lines(text):
    files, cur = {}, None
    for raw in text.split("\n"):
        m = re.match(r"^diff --git a/(\S+) b/\S+$", raw)
        if m:
            cur = m.group(1)
            files[cur] = ([], [])
            continue
        if cur is None or raw.startswith(("+++ ", "--- ")):
            continue
        if raw.startswith("-"):
            files[cur][0].append(raw[1:].strip())
        elif raw.startswith("+"):
            files[cur][1].append(raw[1:].strip())
    return files


def main():
    root, setdir = os.path.abspath(sys.argv[1]), os.path.abspath(sys.argv[2])
    pinned = set()
    for line in open(os.path.join(setdir, "expected/changed-lines.sha256"), encoding="utf-8"):
        line = line.strip()
        if line and not line.startswith("#"):
            pinned.add(line.split("  ", 1)[1].strip())
    if pinned != set(READING):
        fail(f"the pins of this set are not its readings: {sorted(pinned ^ set(READING))}")
    for pid, (files, dels, adds, never) in READING.items():
        p = os.path.join(root, "mutation/patches", pid + ".patch")
        if not os.path.isfile(p):
            fail(f"{pid}: no patch")
            continue
        got = lines(open(p, encoding="utf-8").read())
        if sorted(got) != sorted(files):
            fail(f"{pid}: touches {sorted(got)}, the reading is {sorted(files)}")
            continue
        d = [l for f in files for l in got[f][0]]
        a = [l for f in files for l in got[f][1]]
        if d != dels:
            fail(f"{pid}: deletes {d}; the reading deletes {dels}")
        k = 0
        for line in a:
            if k < len(adds) and adds[k] in line:
                k += 1
        if k != len(adds):
            fail(f"{pid}: the added lines lack, in order, {adds[k]!r}")
        for word in never:
            if any(word in line for line in a if line != KEPT_REPORT):
                fail(f"{pid}: an added line holds {word!r}")
    # since M6-T1e: the product's write(q), against which the two summary readings were made
    src = open(os.path.join(root, MA), encoding="utf-8").read().split("\n")
    starts = [i for i, l in enumerate(src) if l.strip() == WRITE_BODY[0]]
    if len(starts) != 1 or [l.strip() for l in src[starts[0]:starts[0] + len(WRITE_BODY)]] != WRITE_BODY:
        fail("the product's write(q) is not the body the two summary readings were made against (WRITE_BODY): read them again")
    # the two receiver-result patches are one change but the constructor test, which each takes in the opposite sense
    r, c = os.path.join(root, "mutation/patches/emit-return-entry-this.patch"), os.path.join(root, "mutation/patches/emit-ctor-result-zero-object.patch")
    if os.path.isfile(r) and os.path.isfile(c):
        ra = [l for f in sorted(lines(open(r).read()).items()) for l in f[1][1]]
        ca = [l for f in sorted(lines(open(c).read()).items()) for l in f[1][1]]
        diff = [(x, y) for x, y in zip(ra, ca) if x != y]
        if len(ra) != len(ca) or len(diff) != 1 or diff[0][0].replace("!ObjectTypes.constructor(method)", "ObjectTypes.constructor(method)") != diff[0][1]:
            fail("emit-return-entry-this and emit-ctor-result-zero-object: the added lines differ in more than the constructor test's sense")
    print(f"patches4: {len(READING)} readings, {fails} failure(s)")
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
