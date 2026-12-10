#!/usr/bin/env python3
"""One-line mutants of the emitter (M1-T6), outside the gate; see docs/notes/emitter.md.
Each mutant is built in a scratch copy of the worktree (tar the tree without .git, build and .lake into a directory) and must fail the emit tests.
usage: mutate.py <scratch copy> [label-prefix]   (about 10 s for each mutant)"""
import subprocess, sys, shutil, os, time, json
root = sys.argv[1]
only = sys.argv[2] if len(sys.argv) > 2 else ""
E = "frontend/emit/src/main/java/achates/emit/LeanEmitter.java"
N = "frontend/emit/src/main/java/achates/emit/LeanNames.java"
P = "lean/AchatesExec/Java/Prim.lean"
S = "lean/AchatesExec/Bridge/Serve.lean"
M = [
 ("e-drop-check", E, 'step(java("checkDivisor") + " " + d.arg());', '/* dropped */'),
 ("e-eval-right-first", E, "Text left = expr(b.left());\n                    Text right = expr(b.right());", "Text right = expr(b.right());\n                    Text left = expr(b.left());"),
 ("e-swap-operands", E, 'yield app(java(b.op().name()), left, right);', 'yield app(java(b.op().name()), right, left);'),
 ("e-swap-div-operands", E, 'java(b.op().name()) + " " + left.arg() + " " + right.arg());', 'java(b.op().name()) + " " + right.arg() + " " + left.arg());'),
 ("e-div-always-idiv", E, '← " + java(b.op().name()) + " " + left.arg()', '← " + java("idiv") + " " + left.arg()'),
 ("e-rem-named-q", E, 'b.op() == Ir.BinOp.idiv || b.op() == Ir.BinOp.ldiv ? "q" : "r"', '"q"'),
 ("e-neg-const", E, '"(-" + v.substring(1)', '"(" + v.substring(1)'),
 ("e-const-width", E, 'c.type() == Ir.Type.I ? "32" : "64"', 'c.type() == Ir.Type.I ? "64" : "32"'),
 ("e-bool-type", E, 'case Z -> "Bool";', 'case Z -> "JInt";'),
 ("e-long-type", E, 'case J -> "JLong";', 'case J -> "JInt";'),
 ("e-ret-type", E, 'append(leanType(m.ret().type())).append(" := do\\n")', 'append(leanType(Ir.Type.I)).append(" := do\\n")'),
 ("e-unop-op", E, 'case Ir.Unop u -> app(java(u.op().name()), expr(u.arg()));', 'case Ir.Unop u -> app(java("ineg"), expr(u.arg()));'),
 ("e-conv-op", E, 'case Ir.Conv c -> app(java(c.op().name()), expr(c.arg()));', 'case Ir.Conv c -> app(java("i2l"), expr(c.arg()));'),
 ("e-assign-target", E, 'step("let " + scope.get(a.local()) + " := " + v.s());', 'step("let " + scope.fresh("z") + " := " + v.s());'),
 ("e-registry-id", E, 'LeanNames.literal(m.id())', 'LeanNames.literal(m.leanName())'),
 ("e-bridge-proj", E, 'proj += ".2";', 'proj += ".2.2";'),
 ("e-bridge-first", E, 'call.append(\' \').append(ARGS).append(proj).append(".1");', 'call.append(\' \').append(ARGS).append(".1");'),
 ("e-capture", E, 'LeanNames.CAPTURED.contains(irName) ? irName + "_" : irName', 'irName'),
 ("e-unique", E, "String s = LeanNames.component(cand, method);\n                if (spellings.add(s)) {", "String s = LeanNames.component(cand, method);\n                if (true) {"),
 ("e-fresh-unique", E, "if (spellings.add(s)) {\n                    lastTemp.put(base, n);", "if (true) {\n                    lastTemp.put(base, n);"),
 ("e-fresh-from-zero", E, "lastTemp.getOrDefault(base, 0) + 1", "0"),
 ("e-no-validate", E, "if (!errors.isEmpty()) {\n            StringBuilder sb", "if (false) {\n            StringBuilder sb"),
 ("e-no-overload-suffix", E, "overloads.get(p.cls() + \"#\" + p.name()) > 1", "overloads.get(p.cls() + \"#\" + p.name()) > 99"),
 ("e-overloads-lifted-only", E, "overloads.merge(p.cls() + \"#\" + p.name(), 1, Integer::sum);", "if (m instanceof Ir.Lifted) overloads.merge(p.cls() + \"#\" + p.name(), 1, Integer::sum);"),
 ("e-no-name-clash-check", E, "if (other != null) {", "if (false) {"),
 ("e-linter-option", E, 'set_option linter.unusedVariables false\\n', ''),
 ("e-split-files", E, "if (options.splitFiles()) {", "if (false) {"),
 ("e-rec-depth", E, "MAX_REC_DEPTH = 16384", "MAX_REC_DEPTH = 256"),
 ("e-list-order", E, "for (int i = 0; i < lifted.size(); i++) {\n            Ir.Lifted m = lifted.get(i);\n            String fn = methods.get(i).leanName();", "for (int i = lifted.size() - 1; i >= 0; i--) {\n            Ir.Lifted m = lifted.get(i);\n            String fn = methods.get(i).leanName();"),
 ("e-refused-listed", E, "if (!notEmitted.isEmpty()) {", "if (false) {"),
 ("e-import-funs", E, 'import AchatesExec\\nimport Types\\nimport Consts\\n\\n', 'import AchatesExec\\nimport Lean\\n\\n'),
 # round 2 (docs/reviews/M1-T6.md): names read from the root, names that mean something to Lean, functions under functions
 ("e-root-java", E, 'return LeanNames.ROOT + "Java." + op;', 'return "Java." + op;'),
 ("e-root-type", E, 'return LeanNames.ROOT + switch (t) {', 'return "" + switch (t) {'),
 ("e-root-result", E, '.append(" : ").append(LeanNames.ROOT).append("JResult ")', '.append(" : ").append("JResult ")'),
 ("e-root-entry-type", E, '.append(" : ").append(LeanNames.ROOT).append("Bridge.Entry :=\\n");', '.append(" : ").append("Bridge.Entry :=\\n");'),
 ("e-root-respond", E, '.append(" => ").append(LeanNames.ROOT).append("Bridge.respond (fun (")', '.append(" => ").append("Bridge.respond (fun (")'),
 ("e-root-call", E, 'StringBuilder call = new StringBuilder(LeanNames.ROOT).append(fn);', 'StringBuilder call = new StringBuilder(fn);'),
 ("e-root-registry-entry", E, '.append(LeanNames.literal(m.id())).append(", ").append(r)', '.append(LeanNames.literal(m.id())).append(", ")'),
 ("e-root-serve", E, '.append("UInt32 :=\\n  ").append(r).append("Bridge.serve ")', '.append("UInt32 :=\\n  ").append("Bridge.serve ")'),
 ("e-no-prefix-check", E, 'refuseFunctionsUnderFunctions(methods, components, taken);', '/* dropped */'),
 ("e-prefix-not-parent", E, 'for (int k = 1; k < parts.size(); k++) {', 'for (int k = 1; k < parts.size() - 1; k++) {'),
 ("e-own-none", E, 'OWN_FUNCTIONS = List.of("registry", "main");', 'OWN_FUNCTIONS = List.of();'),
 ("e-own-no-main", E, 'OWN_FUNCTIONS = List.of("registry", "main");', 'OWN_FUNCTIONS = List.of("registry");'),
 ("e-own-no-registry", E, 'OWN_FUNCTIONS = List.of("registry", "main");', 'OWN_FUNCTIONS = List.of("main");'),
 ("e-own-last-component", E, 'if (OWN_FUNCTIONS.contains(parts.get(0))) {', 'if (OWN_FUNCTIONS.contains(parts.get(parts.size() - 1))) {'),
 ("e-backstop-fold", E, 'if (LeanNames.holdsFoldingLetter(text)) {', 'if (false) {'),
 ("e-backstop-words", E, 'if (LeanNames.holdsForbidden(text)) {', 'if (false) {'),
 ("n-no-syntax-rename", N, 'if (SYNTAX.contains(s)) {', 'if (false) {'),
 ("n-syntax-hyg-only", N, 'Set.of("_hyg", "_root_")', 'Set.of("_hyg")'),
 ("n-syntax-root-only", N, 'Set.of("_hyg", "_root_")', 'Set.of("_root_")'),
 ("n-no-underscore-refusal", N, 'if (id.name().startsWith("_")) {', 'if (false) {'),
 ("n-comment-fold", N, 'else if (cp > 0x7f && Character.isLetterOrDigit(cp) && !foldsToAscii(cp)) {', 'else if (cp > 0x7f && Character.isLetterOrDigit(cp)) {'),
 ("n-fold-detector", N, 'if (cp > 0x7f && foldsToAscii(cp)) {', 'if (false) {'),
 ("n-no-root-prefix", N, 'static final String ROOT = "_root_.";', 'static final String ROOT = "";'),
 ("n-no-reserved", N, "if (isBare(s) && !RESERVED.contains(s)) {", "if (isBare(s)) {"),
 ("n-no-break", N, "static String breakForbidden(String s) {\n        String cur = s;", "static String breakForbidden(String s) {\n        String cur = s;\n        if (true) return s;"),
 ("n-bare-digit", N, "if (c.isEmpty() || !isAsciiLetter(c.charAt(0))) {", "if (c.isEmpty()) {"),
 ("n-writable", N, "if (!ascii && !(cp > 0x7f && Character.isLetterOrDigit(cp) && !foldsToAscii(cp))) {", "if (false) {"),
 ("n-folds", N, "return Character.toLowerCase(cp) < 0x80 || Character.toUpperCase(cp) < 0x80;", "return false;"),
 ("n-suffix", N, 'return "_" + params + "_" + ret;', 'return "_" + params;'),
 ("n-literal-hide", N, "if (i >= hidden && startsForbidden(low, i)) {", "if (false) {"),
 ("n-comment-hide", N, "return hideForbidden(out.toString());", "return out.toString();"),
 ("l-check-inverted", P, "if d = 0#w then .throw JExn.arithmeticException else .ok ()", "if d ≠ 0#w then .throw JExn.arithmeticException else .ok ()"),
 ("l-check-class", P, "if d = 0#w then .throw JExn.arithmeticException else .ok ()", "if d = 0#w then .throw JExn.runtimeException else .ok ()"),
 ("l-check-never", P, "if d = 0#w then .throw JExn.arithmeticException else .ok ()", "if d = 0#w then .ok () else .ok ()"),
 ("l-check-32", P, "def checkDivisor {w : Nat} (d : BitVec w) : JResult Unit :=\n  if d = 0#w", "def checkDivisor {w : Nat} (d : BitVec w) : JResult Unit :=\n  if d.setWidth 32 = 0#32"),
 ("s-no-chomp", S, "if raw.endsWith \"\\n\" then raw.dropEnd 1 |>.toString else raw", "raw"),
 ("s-chomp-two", S, "raw.dropEnd 1 |>.toString", "raw.dropEnd 2 |>.toString"),
 ("s-bad-exit", S, "      IO.eprintln s!\"input line {n}: {e.message}\"\n      return 1", "      IO.eprintln s!\"input line {n}: {e.message}\"\n      return 0"),
 ("s-continue-on-bad", S, "      IO.eprintln s!\"input line {n}: {e.message}\"\n      return 1", "      IO.eprintln s!\"input line {n}: {e.message}\""),
 ("s-line-number", S, "n := n + 1", "n := n + 2"),
 ("s-unknown-exit", S, "      IO.eprintln s!\"unknown method: {id}\"\n      return 2", "      IO.eprintln s!\"unknown method: {id}\"\n      return 1"),
 ("s-usage-exit", S, "(input lines on stdin, output lines on stdout)\"\n    return 2", "(input lines on stdin, output lines on stdout)\"\n    return 0"),
 ("s-list-reverse", S, "for (id, _) in registry do", "for (id, _) in registry.reverse do"),
 ("s-eof-is-blank", S, "if raw.isEmpty then break", "if raw.length < 0 then break"),
 ("s-print-raw", S, "stdout.putStrLn out", "stdout.putStrLn (out ++ \" \")"),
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
        r = subprocess.run(["./gradlew", "-q", ":frontend:emit:test"], cwd=root, capture_output=True, text=True, timeout=900)
        out = r.stdout + r.stderr
        if r.returncode == 0:
            status = "SURVIVED"
        elif "tests completed" in out:
            import glob, re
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
