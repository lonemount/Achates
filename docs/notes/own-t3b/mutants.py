#!/usr/bin/env python3
"""SCRATCH, M3-T3b: plant one fault at a time in frontend/own and run the module's tests; each must fail (a mutant that passes is a test that is missing).
Usage: docs/notes/own-t3b/mutants.py [name...]   (from the repository root; the sources are restored with `git checkout` after each run, so commit first)."""
import subprocess, sys, os

SRC = 'frontend/own/src/main/java/achates/own/'
M = SRC + 'MethodAnalysis.java'
MUTANTS = [
    ('cover-exact', M, 'return c1.value().equals(c2.value());\n        }\n        return true;', 'return c1.value().equals(c2.value());\n        }\n        return e1.equals(e2);'),
    ('cover-consts-differ-never', M, 'return c1.value().equals(c2.value());', 'return true;'),
    ('no-kill-after-assign', M, 'return killAfterAssign(out, x);\n    }\n\n    /** {@code assign x (load', 'return out;\n    }\n\n    /** {@code assign x (load'),
    ('no-kill-after-call-assign', M, 'yield killAfterAssign(st, x.local());', 'yield st;'),
    ('no-stale-at-move', M, 'Binding killed = covered ? b.makeStale() : b;', 'Binding killed = b;'),
    ('no-rewrite-at-move', M, 'ps.add(rewrite ? q.append(p.steps()) : p);', 'ps.add(p);'),
    ('no-index-ok-row', M, 'if (!indexOk(index, st)) {\n                    nb = nb.makeStale();', 'if (false) {\n                    nb = nb.makeStale();'),
    ('no-index-ok-move', M, 'killed.stale() || (rewritten && !indexOk)', 'killed.stale()'),
    ('no-write-at-move', M, '        write(owner);\n', ''),
    ('no-alias-store', M, 'if (!freshRoot) {\n                    rep("ALIAS_STORE", line);', 'if (false) {\n                    rep("ALIAS_STORE", line);'),
    ('no-alias-return', M, 'if (b.isRef() && b.path().root().parameter()) {\n                    rep("ALIAS_RETURN", x.line());', 'if (false) {\n                    rep("ALIAS_RETURN", x.line());'),
    ('no-null-return-const', M, 'case Ir.Const k -> rep("NULL_ELEMENTS", x.line());', 'case Ir.Const k -> { }'),
    ('no-null-store-const', M, '            case Ir.Const k -> {\n                rep("NULL_ELEMENTS", line);\n                return st;', '            case Ir.Const k -> {\n                return st;'),
    ('no-maybe-null-report', M, 'if (b.nullable() && !b.paths().isEmpty()) {\n            rep("NULL_ELEMENTS", line);\n        }', ''),
    ('no-ambiguous-report-two-paths', M, 'if (b.stale() || b.paths().size() >= 2) {', 'if (b.stale()) {'),
    ('loop-keeps-sends', M, '        report = saved;\n        restore(brk, brk0);\n        restore(cont, cont0);', '        report = saved;'),
    ('loop-reports-every-pass', M, '        report = false;\n        while (true) {', '        while (true) {'),
    ('loop-no-continue-join', M, 'State back = end.join(cont.getOrDefault(x.id(), State.BOT));', 'State back = end;'),
    ('nullcmp-arms-swapped', M, 'if (c.op() == Ir.NullOp.isnull) {\n                        elseState = State.BOT;', 'if (c.op() == Ir.NullOp.notnull) {\n                        elseState = State.BOT;'),
    ('nonnull-of-null-continues', M, 'yield b.isNull() ? State.BOT : st;\n            }\n            case Ir.CheckIndex', 'yield st;\n            }\n            case Ir.CheckIndex'),
    ('read-in-bottom-counts', M, 'if (st.bot()) {\n            return st;\n        }\n        if (++steps', 'if (++steps'),
    ('no-read-at-index-check', M, '                if (b.isRef()) {\n                    read(b.path());\n                }\n                yield b.isNull() ? State.BOT : st;\n            }\n            case Ir.CheckNewSize', '                yield b.isNull() ? State.BOT : st;\n            }\n            case Ir.CheckNewSize'),
    ('no-alen-read', M, '            if (b.isRef()) {\n                read(b.path());\n            }\n        });', '        });'),
    ('switch-skips-default', M, 'yield out.join(seq(x.dflt(), a.in(x.cases().size()), st));', 'yield out;'),
    ('block-ignores-breaks', M, 'State out = end.join(brk.getOrDefault(x.id(), State.BOT));\n                brk.remove(x.id());\n                yield out;', 'brk.remove(x.id());\n                yield end;'),
    ('param-initial-null', M, 'init.put(p.name(), Binding.ref(new Path(Root.param(k), List.of())));', 'init.put(p.name(), Binding.NULL);'),
    ('no-fresh-root-test', M, 'boolean freshRoot = !pt.root().parameter() && pt.steps().isEmpty();', 'boolean freshRoot = !pt.root().parameter();'),
    ('join-and-nullable', SRC + 'Binding.java', 'return new Binding(nullable || o.nullable, ps, stale || o.stale);', 'return new Binding(nullable && o.nullable, ps, stale || o.stale);'),
    ('join-drops-stale', SRC + 'Binding.java', 'return new Binding(nullable || o.nullable, ps, stale || o.stale);', 'return new Binding(nullable || o.nullable, ps, stale && o.stale);'),
    ('join-drops-other-paths', SRC + 'Binding.java', 'ps.addAll(o.paths);', ''),
    ('alens-left-only', SRC + 'Exprs.java', 'forEachAlen(b.left(), f);\n                forEachAlen(b.right(), f);', 'forEachAlen(b.left(), f);'),
    ('state-join-bot-not-identity', SRC + 'State.java', 'if (bot()) {\n            return o;\n        }', 'if (bot()) {\n            return this;\n        }'),
    ('divisor-hazard-missing', SRC + 'Scan.java', 'case Ir.CheckDivisor c -> {\n                hazards.add(Hazard.DIVISION);', 'case Ir.CheckDivisor c -> {'),
    ('callee-of-assign-call-missing', SRC + 'Scan.java', 'case Ir.AssignCall c -> call(c.call(), c.line());', 'case Ir.AssignCall c -> { }'),
    ('ret-kind-array-value', SRC + 'OwnChecker.java', 'l.ret().type() instanceof Ir.ArrayType ? "fresh" : "value"', '"value"'),
    ('lean-name-only-last', SRC + 'FunctionNames.java', 'parts.add(component(id.name() + suffix, what));', 'parts.add(component(id.name(), what));'),
    ('mentions-ignores-loads', SRC + 'Exprs.java', 'case Ir.Load l -> mentionsPlace(l.place(), x);', 'case Ir.Load l -> false;'),
    ('allocation-root-shared', SRC + 'Scan.java', 'allocations.put(a, allocations.size());', 'allocations.put(a, 0);'),
    ('mentions-ignores-alen', SRC + 'Exprs.java', 'case Ir.Alen a -> mentionsPlace(a.array(), x);', 'case Ir.Alen a -> false;'),
    ('callees-skip-outlines', SRC + 'Scan.java', 'for (Ir.Outline o : m.outlines()) {\n            s.list(o.body(), StmtAddr.list(o.id()));\n        }', ''),
    ('callees-not-transitive', SRC + 'OwnChecker.java', 'out.addAll(callers.getOrDefault(id, List.of()));', ''),
    ('closure-reasons-only-first', SRC + 'OwnChecker.java', 'if (!accepted.contains(c.target())) {\n                out.add(Reasons.of("UNKNOWN_EXTERNAL", c.target(), c.line()));', 'if (!accepted.contains(c.target()) && out.isEmpty()) {\n                out.add(Reasons.of("UNKNOWN_EXTERNAL", c.target(), c.line()));'),
    ('assumes-no-disjoint', SRC + 'OwnChecker.java', 'as.add("disjoint(" + refs.get(i) + ", " + refs.get(k) + ")");', ''),
    ('assumes-order', SRC + 'OwnChecker.java', 'refs.forEach(n -> as.add("nonnull(" + n + ")"));\n        refs.forEach(n -> as.add("unshared(" + n + ")"));', 'refs.forEach(n -> as.add("unshared(" + n + ")"));\n        refs.forEach(n -> as.add("nonnull(" + n + ")"));'),
    ('assumes-in-range-all', SRC + 'OwnChecker.java', 'if (p.type() instanceof Ir.Prim q && q.isNarrow()) {', 'if (p.type() instanceof Ir.Prim q && q != Ir.Prim.J) {'),
    ('returns-updated-reads', SRC + 'OwnChecker.java', 'new Manifest.Returns(kind, writes)', 'new Manifest.Returns(kind, reads)'),
    ('hazard-narrow-array-any', SRC + 'Scan.java', 't.element() instanceof Ir.Prim leaf && leaf.isNarrow()', 't.element() instanceof Ir.Prim leaf'),
    ('hazard-no-shift-long', SRC + 'Scan.java', 'case ishl, ishr, iushr, lshl, lshr, lushr -> hazards.add(Hazard.SHIFT);', 'case ishl, ishr, iushr -> hazards.add(Hazard.SHIFT);'),
    ('digest-of-reencoding', SRC + 'OwnChecker.java', 'return new Checked(new Manifest(sha256(irBytes), entries), resolutions);', 'return new Checked(new Manifest(sha256(IrWriter.write(doc)), entries), resolutions);'),
    ('reasons-no-dedupe-line', SRC + 'Reasons.java', 'Comparator.comparing((Ir.Reason r) -> r.line().orElse(-1))', 'Comparator.comparing((Ir.Reason r) -> 0)'),
    ('names-no-overload', SRC + 'FunctionNames.java', 'String suffix = overloads.get(p.cls() + "#" + p.name()) > 1 ? overloadSuffix(p.descriptor()) : "";', 'String suffix = "";'),
    ('names-no-hyg', SRC + 'FunctionNames.java', 'if (SYNTAX.contains(s)) {\n            s = s + "_";\n        }', ''),
    ('names-no-prefix-check', SRC + 'FunctionNames.java', 'refuseFunctionsUnderFunctions(ids, components, taken);', ''),
    ('writer-no-escape', SRC + 'ManifestWriter.java', "} else if (c == '\"') {\n                sb.append(\"\\\\\\\"\");", "} else if (false) {\n                sb.append(\"\\\\\\\"\");"),
    ('scan-alloc-order', SRC + 'Scan.java', 's.list(m.code(), StmtAddr.list(-1));\n        for', 'for'),
]

def run(name, path, old, new):
    src = open(path).read()
    if src.count(old) != 1:
        return name, 'NOMATCH (%d)' % src.count(old)
    open(path, 'w').write(src.replace(old, new))
    try:
        tests = ['--tests', 'achates.own.*Test']
        r = subprocess.run(['./gradlew', ':frontend:own:test', '--console=plain', '--tests', 'achates.own.ParamsBorrowedTest', '--tests', 'achates.own.FreshAllocationsTest',
                            '--tests', 'achates.own.AccessPathsTest', '--tests', 'achates.own.MergePathsTest', '--tests', 'achates.own.NullTest', '--tests', 'achates.own.CalleeTest',
                            '--tests', 'achates.own.LoopTest', '--tests', 'achates.own.SummaryTest', '--tests', 'achates.own.ManifestTest', '--tests', 'achates.own.ResolutionTest',
                            '--tests', 'achates.own.NamesTest', '--tests', 'achates.own.DocumentTest'], capture_output=True, text=True, timeout=600)
        out = r.stdout + r.stderr
        if 'compilation failed' in out.lower() or 'error:' in out:
            return name, 'DOES NOT COMPILE'
        failed = [l.strip() for l in out.splitlines() if ' FAILED' in l and '>' in l and 'Task' not in l]
        return name, ('killed by %d test(s): %s' % (len(failed), failed[0][:100])) if r.returncode != 0 else 'SURVIVED'
    finally:
        subprocess.run(['git', 'checkout', '--', path], check=True)

if __name__ == '__main__':
    only = set(sys.argv[1:])
    survivors = 0
    for name, path, old, new in MUTANTS:
        if only and name not in only:
            continue
        n, verdict = run(name, path, old, new)
        print('%-32s %s' % (n, verdict), flush=True)
        if verdict.startswith(('SURVIVED', 'NOMATCH', 'DOES NOT')):
            survivors += 1
    print('survivors or broken mutants:', survivors)
