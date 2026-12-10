#!/usr/bin/env python3
"""One-line mutants of the emitter's control flow (M2-T3b), outside the gate; see docs/notes/emitter-m2.md.
Each mutant is built in a scratch copy of the worktree (the tree without .git, with lean/.lake) and must fail the tests of
`frontend/emit` that name control flow (ControlFlow*, RandomFlowRunTest, EmitterTest, NamesTest), run with --fail-fast.
usage: mutate-m2.py <scratch copy> [label-prefix]   (10 s to 3 min for each mutant)"""
import glob, json, os, re, subprocess, sys, time

root = sys.argv[1]
only = sys.argv[2] if len(sys.argv) > 2 else ""
D = "frontend/emit/src/main/java/achates/emit/"
T, F, DOC, E = D + "Translator.java", D + "Flow.java", D + "Doc.java", D + "LeanEmitter.java"
M = [
    # ---- Translator ----
    ("t-unit-method", T, "return m.params().isEmpty() && mayNotTerminate(m.code());", "return false;"),
    ("t-unit-region", T, "fn.unit = binders.isEmpty();", "fn.unit = false;"),
    ("t-return-exit-first", T, "            exits.add(new Flow.Exit(Flow.Kind.RETURN, 0));\n        }\n        r.exits = exits;", "            exits.add(0, new Flow.Exit(Flow.Kind.RETURN, 0));\n        }\n        r.exits = exits;"),
    ("t-has-ret-first", T, "r.hasRet = exits.get(exits.size() - 1).kind() == Flow.Kind.RETURN;", "r.hasRet = exits.get(0).kind() == Flow.Kind.RETURN;"),
    ("t-payload-not-written", T, "            BitSet p = (BitSet) live.clone();\n            p.and(written);", "            BitSet p = (BitSet) live.clone();"),
    ("t-payload-one-live", T, "case BREAK -> flow.brkLive(x.target());", "case BREAK -> flow.liveAfter(arr, i);"),
    ("t-payload-cont-as-brk", T, "case CONTINUE -> flow.contLive(x.target());", "case CONTINUE -> flow.brkLive(x.target());"),
    ("t-normal-live-empty", T, "case NORMAL -> flow.liveAfter(arr, i);", "case NORMAL -> new BitSet();"),
    ("t-params-all-mentioned", T, "BitSet takes = (BitSet) flow.liveIn(s).clone();\n        takes.and(flow.mentioned(body));", "BitSet takes = (BitSet) flow.mentioned(body).clone();"),
    ("t-params-no-mentioned", T, "        takes.and(flow.mentioned(body));\n", ""),
    ("t-break-own-as-continue", T, "                        brk.put(own, exit);", "                        cont.put(own, exit);"),
    ("t-loop-no-continue", T, "            normalDest = new LoopCall(fn);\n            cont.put(own, normalDest);", "            normalDest = new LoopCall(fn);"),
    ("t-switch-and", T, 'test.append(" || ");', 'test.append(" && ");'),
    ("t-switch-default-first-key", T, "k == 0 ? sw.line() : Optional.empty()", "Optional.empty()"),
    ("t-tag-off-by-one", T, 'new Doc.If(tag1 + " = " + e, Optional.empty(), outs.get(e), d)', 'new Doc.If(tag1 + " = " + (e + 1), Optional.empty(), outs.get(e), d)'),
    ("t-tag-last-first", T, "Doc d = outs.get(outs.size() - 1);\n        for (int e = outs.size() - 2; e >= 0; e--) {", "Doc d = outs.get(0);\n        for (int e = outs.size() - 1; e >= 1; e--) {"),
    ("t-ofbool-dropped", T, 'step(steps, "let " + x + " := " + java("ofBool") + " " + b, line);', 'step(steps, "let " + x + " := " + b, line);'),
    ("t-block-break-lost", T, "case Ir.Block b -> stmts(b.body(), 0, kn.withBrk(b.id(), next), bound);", "case Ir.Block b -> stmts(b.body(), 0, kn, bound);"),
    ("t-arms-swapped", T, "yield new Doc.If(c.s(), f.line(), t, e);", "yield new Doc.If(c.s(), f.line(), e, t);"),
    ("t-rest-in-wrong-context", T, "cont.body = stmts(arr, i + 1, k, after);", "cont.body = stmts(arr, i + 1, kn, after);"),
    ("t-join-takes-written-only", T, "            takes.and(live);\n            List<String> names", "            List<String> names"),
    ("t-join-no-bound", T, "BitSet have = (BitSet) bound.clone();", "BitSet have = new BitSet();"),
    ("t-join-all-live", T, "            have.and(live);\n", "            have.or(live);\n"),
    ("t-call-args-reversed", T, "        for (Ir.Expr a : call.args()) {\n            args.append(' ').append(expr(a, steps, line).arg());\n        }", "        for (int q = call.args().size() - 1; q >= 0; q--) {\n            args.append(' ').append(expr(call.args().get(q), steps, line).arg());\n        }"),
    ("t-call-before-args", T, 'steps.add(new Step(callPiece("let _ ← ", callee, c.call(), steps, line), line));', 'steps.add(new Step(Doc.Piece.of("let _ ← _root_.x"), line));'),
    ("t-return-in-region-dummy", T, "exits.get(exit).kind() == Flow.Kind.RETURN ? retValue", "exits.get(exit).kind() != Flow.Kind.RETURN ? retValue"),
    ("t-dummy-i", T, 'case I -> "0#32";', 'case I -> "1#32";'),
    ("t-after-no-written", T, "            after.or(got);\n", ""),
    ("t-dead-rest-allowed", T, "            if (cont.uses == 0) {", "            if (false) {"),
    # ---- Flow ----
    ("f-no-kill", F, "case Ir.Assign a -> union(minus(out, var(a.local())), reads(a.value()));", "case Ir.Assign a -> union(out, reads(a.value()));"),
    ("f-no-gen", F, "case Ir.Assign a -> union(minus(out, var(a.local())), reads(a.value()));", "case Ir.Assign a -> minus(out, var(a.local()));"),
    ("f-call-no-gen", F, "case Ir.AssignCall c -> union(minus(out, var(c.local())), reads(c.call().args()));", "case Ir.AssignCall c -> minus(out, var(c.local()));"),
    ("f-loop-one-pass", F, "                if (!grown.equals(x)) {\n                    contLive[l.id()] = grown;\n                    changed = true;\n                }", "                if (!grown.equals(x)) {\n                    contLive[l.id()] = grown;\n                }"),
    ("f-break-cont-swapped", F, "case Ir.Break b -> brkLive[b.target()];", "case Ir.Break b -> contLive[b.target()];"),
    ("f-loop-brk-unset", F, "                brkLive[l.id()] = out;\n", ""),
    ("f-block-brk-unset", F, "                brkLive[b.id()] = out;\n", ""),
    ("f-jumps-own-continue", F, "if (k.target() != own && !inside.get(k.target())) {", "if (!inside.get(k.target())) {"),
    ("f-jumps-no-own-break", F, "if (b.target() == own) {\n                        note(new Exit(Kind.NORMAL, 0), out, seen);\n                    } else if", "if (false) {\n                        note(new Exit(Kind.NORMAL, 0), out, seen);\n                    } else if"),
    ("f-jumps-no-return", F, "case Ir.Return r -> note(new Exit(Kind.RETURN, 0), out, seen);", "case Ir.Return r -> { }"),
    ("f-completes-loop", F, "case Ir.Loop l -> broken.get(l.id());", "case Ir.Loop l -> true;"),
    ("f-completes-block", F, "case Ir.Block b -> completes(b.body()) || broken.get(b.id());", "case Ir.Block b -> completes(b.body());"),
    ("f-written-call", F, "                case Ir.AssignCall k -> {\n                    written.set(var(k.local()));", "                case Ir.AssignCall k -> {"),
    ("f-written-outline", F, "case Ir.Outlined o -> collect(outlines.get(o.outline()).body(), written, mentioned);", "case Ir.Outlined o -> { }"),
    ("f-mentioned-cond", F, "                    if (mentioned != null) {\n                        mentioned.or(reads(i.cond()));\n                    }", ""),
    ("f-labels-loop", F, "                case Ir.Loop l -> {\n                    into.set(l.id());\n                    labels(l.body(), into);", "                case Ir.Loop l -> {\n                    labels(l.body(), into);"),
    ("f-labels-outline", F, "case Ir.Outlined o -> labels(outlines.get(o.outline()).body(), into);", "case Ir.Outlined o -> { }"),
    ("f-jumps-outline", F, "case Ir.Outlined o -> jumps(outlines.get(o.outline()).body(), inside, own, out, seen);", "case Ir.Outlined o -> { }"),
    ("f-liveness-outline-ctx", F, "BitSet in = analyzeArray(outlines.get(o.outline()).body(), out);", "BitSet in = analyzeArray(outlines.get(o.outline()).body(), new BitSet());"),
    # ---- Doc ----
    ("d-no-else-if", DOC, "while (e instanceof If j) {", "while (false && e instanceof If j) {"),
    ("d-join-threshold", DOC, "if (c.lifted == null && c.uses >= 2) {\n                            define(c, indent);", "if (c.lifted == null && c.uses >= 3) {\n                            define(c, indent);"),
    ("d-inline-threshold", DOC, "if (j.cont().lifted == null && j.cont().uses == 1) {\n                            d = j.cont().body;", "if (j.cont().lifted == null && j.cont().uses >= 1) {\n                            d = j.cont().body;"),
    ("d-named-lifted", DOC, "                    if (j.cont().lifted != null) {\n                        out.add(j.cont().lifted);\n                    } else if", "                    if (false) {\n                        out.add(j.cont().lifted);\n                    } else if"),
    ("d-jp-unit", DOC, 'head.append(LeanNames.ROOT).append("Unit → ");', 'head.append("");'),
    ("d-line-comment", DOC, 'out.append("  -- line ").append(l)', 'out.append("  -- ln ").append(l)'),
    # ---- LeanEmitter ----
    ("e-no-self-edge", E, "boolean cycle = block.size() > 1 || block.get(0).refs.contains(block.get(0));", "boolean cycle = block.size() > 1;"),
    ("e-keyword-always", E, "            if (recursive) {\n                out.append(\"partial_fixpoint\\n\");", "            if (true) {\n                out.append(\"partial_fixpoint\\n\");"),
    ("e-no-reserved", E, "                        reserved.computeIfAbsent(f.method, k -> new HashSet<>()).add(g.parts.get(0));", ""),
    ("e-lift-off", E, "mode == Recursion.FIXPOINT ? liftJoins(all, recursive, methodFns) : List.of()", "List.of()"),
    ("e-lift-all-fuel", E, "mode == Recursion.FIXPOINT ? liftJoins(all, recursive, methodFns) : List.of()", "liftJoins(all, recursive, methodFns)"),
    ("e-lift-cycle-test", E, "                    if (inCycle.contains(g)) {\n                        inCycle.add(j);", "                    if (!inCycle.contains(g)) {\n                        inCycle.add(j);"),
    ("e-fuel-value", E, 'static final String FUEL_VALUE = "1099511627776";', 'static final String FUEL_VALUE = "100";'),
    ("e-fuel-call-outside", E, 'return name + " " + (together(target) ? "fuel" : LeanNames.ROOT + FUEL_NAME) + args;', 'return name + " fuel" + args;'),
    ("e-fuel-bridge", E, "            if (fns.get(i).fuel) {\n                call.append(' ').append(LeanNames.ROOT).append(FUEL_NAME);\n            } else if (fns.get(i).unit) {", "            if (fns.get(i).unit) {"),
    ("e-fuel-reserved", E, 'Set<String> always = mode == Recursion.FUEL ? Set.of("fuel") : Set.of();', "Set<String> always = Set.of();"),
    ("e-fuel-zero-case", E, '| 0 => ").append(LeanNames.ROOT)\n                    .append("JResult.div', '| 0 => ").append(LeanNames.ROOT)\n                    .append("JResult.ok'),
    ("e-order-reversed", E, "for (List<Fn> block : program.blocks()) {\n            boolean recursive", "for (List<Fn> block : program.blocks().reversed()) {\n            boolean recursive"),
    ("e-block-sorted", E, "java.util.Collections.sort(members);", ""),
    ("e-no-mutual", E, '            if (block.size() > 1) {\n                out.append("mutual\\n");', '            if (false) {\n                out.append("mutual\\n");'),
    ("e-root-in-block", E, "return together(target) ? target.name() : LeanNames.ROOT + target.name();", "return LeanNames.ROOT + target.name();"),
    ("e-no-root-outside", E, "return together(target) ? target.name() : LeanNames.ROOT + target.name();", "return target.name();"),
    ("e-big-stack", E, "private static final long STACK_BYTES = 256L << 20;", "private static final long STACK_BYTES = 256L << 10;"),
]
results = []
for label, path, old, new in M:
    if only and not label.startswith(only):
        continue
    f = os.path.join(root, path)
    src = open(f, encoding="utf-8").read()
    if old not in src:
        print(f"{label}: PATTERN NOT FOUND", flush=True)
        results.append((label, "no-pattern"))
        continue
    open(f, "w", encoding="utf-8").write(src.replace(old, new, 1))
    t = time.time()
    try:
        r = subprocess.run(
            ["./gradlew", "-q", ":frontend:emit:test", "--fail-fast", "--tests", "achates.emit.ControlFlow*", "--tests", "achates.emit.RandomFlowRunTest",
             "--tests", "achates.emit.EmitterTest", "--tests", "achates.emit.NamesTest"],
            cwd=root, capture_output=True, text=True, timeout=1200)
        out = r.stdout + r.stderr
        if r.returncode == 0:
            status = "SURVIVED"
        elif "tests completed" in out:
            failed = []
            for x in glob.glob(os.path.join(root, "frontend/emit/build/test-results/test/*.xml")):
                txt = open(x, encoding="utf-8").read()
                for m in re.finditer(r'<testcase name="([^"]*)"[^>]*>\s*<failure', txt):
                    failed.append(os.path.basename(x).replace("TEST-achates.emit.", "").replace(".xml", "") + "." + m.group(1).replace("()", ""))
            status = "killed by " + ", ".join(sorted(set(failed))[:3])
        elif "error:" in out or "FAILED" in out:
            status = "does not compile or build"
        else:
            status = "killed (other)"
    except subprocess.TimeoutExpired:
        status = "killed (timeout)"
    open(f, "w", encoding="utf-8").write(src)
    print(f"{label}: {status} ({time.time()-t:.0f}s)", flush=True)
    results.append((label, status))
print(json.dumps(results))
