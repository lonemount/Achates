# One-line mutants of what M3-T16b changed in lean/AchatesExec/Bridge/Json.lean, each built in a scratch copy of lean/
# against `lake build AchatesProof.Bridge AchatesProof.BridgeM3 AchatesProof.BridgeM3Vectors` (the module of the vectors
# and the guards and theorems of M3). "killed": the build fails. "does-not-compile": the mutant itself is not Lean.
# Usage, from the repository root:
#   python3 docs/notes/value-bridge-m3/mutate.py <scratch dir> [<mutant name> ...]
import subprocess, sys, shutil, json
from pathlib import Path
REPO = Path(__file__).resolve().parents[3]
SCRATCH = Path(sys.argv[1]).resolve()
LEAN = SCRATCH / 'lean'
if not LEAN.exists():
    shutil.copytree(REPO / 'lean', LEAN)
for f in ['AchatesProof/Bridge.lean', 'AchatesProof/BridgeM3.lean', 'AchatesProof/BridgeM3Vectors.lean']:
    shutil.copy(REPO / 'lean' / f, LEAN / f)
SRC = REPO / 'lean/AchatesExec/Bridge/Json.lean'
DST = LEAN / 'AchatesExec/Bridge/Json.lean'
orig = open(SRC).read()

NARROW = lambda n, lo, hi, body: (f"if {lo} ≤ i ∧ i ≤ {hi} then .ok (BitVec.ofInt {n} i)", f"if {body} then .ok (BitVec.ofInt {n} i)")

# (name, old, new)   -- each applied once to a fresh copy of the original
M = [
 # the narrow integers
 ("char-allows-minus-1", *NARROW(16, "0", "65535", "-1 ≤ i ∧ i ≤ 65535")),
 ("char-upper-65536", *NARROW(16, "0", "65535", "0 ≤ i ∧ i ≤ 65536")),
 ("char-no-range-check", *NARROW(16, "0", "65535", "true")),
 ("short-upper-32768", *NARROW(16, "-32768", "32767", "-32768 ≤ i ∧ i ≤ 32768")),
 ("short-lower-32769", *NARROW(16, "-32768", "32767", "-32769 ≤ i ∧ i ≤ 32767")),
 ("short-upper-excl", *NARROW(16, "-32768", "32767", "-32768 ≤ i ∧ i < 32767")),
 ("byte-upper-128", *NARROW(8, "-128", "127", "-128 ≤ i ∧ i ≤ 128")),
 ("byte-lower-129", *NARROW(8, "-128", "127", "-129 ≤ i ∧ i ≤ 127")),
 ("byte-lower-excl", *NARROW(8, "-128", "127", "-128 < i ∧ i ≤ 127")),
 ("byte-no-range-check", *NARROW(8, "-128", "127", "true")),
 ("json-integer-not-canonical-ok", "def jsonInteger (where_ tyName text : String) : Except ValueError Int :=\n  if !isCanonicalInteger text then", "def jsonInteger (where_ tyName text : String) : Except ValueError Int :=\n  if false then"),
 ("short-reads-char-range", "(shortOfInteger i).map Val.short", "(charOfInteger i).map Val.short"),
 ("char-reads-short-range", "(charOfInteger i).map Val.char", "(shortOfInteger i).map Val.char"),
 ("byte-from-string", "  | .byte, _ => mismatch where_ \"a JSON integer\"", "  | .byte, .str text => (jsonInteger where_ \"byte\" text).bind fun i => (byteOfInteger i).map Val.byte\n  | .byte, _ => mismatch where_ \"a JSON integer\""),
 ("char-from-string", "  | .char, _ => mismatch where_ \"a JSON integer\"", "  | .char, .str text => (jsonInteger where_ \"char\" text).bind fun i => (charOfInteger i).map Val.char\n  | .char, _ => mismatch where_ \"a JSON integer\""),
 ("char-null-ok", "  | .char, _ => mismatch where_ \"a JSON integer\"", "  | .char, .null => .ok (.char 0#16)\n  | .char, _ => mismatch where_ \"a JSON integer\""),
 # arrays: reading
 ("array-null-refused", "  | .arr elem, .null => .ok (.null elem)\n", ""),
 ("array-not-array-is-null", "  | .arr _, _ => mismatch where_ \"a JSON array or null\"", "  | .arr elem, _ => .ok (.null elem)"),
 ("array-element-null-ok", "  | .int, _ => mismatch where_ \"a JSON integer\"", "  | .int, .null => .ok (.int 0#32)\n  | .int, _ => mismatch where_ \"a JSON integer\""),
 ("readEach-not-reversed", "  | _, acc, [] => .ok acc.reverse", "  | _, acc, [] => .ok acc"),
 ("readEach-drops-first", "    | .ok v => readEach rd what (k + 1) (v :: acc) nodes", "    | .ok v => readEach rd what (k + 1) (if k = 0 then acc else v :: acc) nodes"),
 ("readEach-error-ignored", "    | .error e => .error e\n    | .ok v => readEach rd what (k + 1) (v :: acc) nodes", "    | .error _ => readEach rd what (k + 1) acc nodes\n    | .ok v => readEach rd what (k + 1) (v :: acc) nodes"),
 # arrays and narrow types: writing
 ("write-char-signed", "  | .char v => toString v.toNat", "  | .char v => toString v.toInt"),
 ("write-short-unsigned", "  | .short v => toString v.toInt", "  | .short v => toString v.toNat"),
 ("write-byte-unsigned", "  | .byte v => toString v.toInt", "  | .byte v => toString v.toNat"),
 ("write-array-separator", "(if first then acc ++ writeVal x else acc ++ \",\" ++ writeVal x)", "(if first then acc ++ writeVal x else acc ++ \";\" ++ writeVal x)"),
 ("write-array-no-separator", "(if first then acc ++ writeVal x else acc ++ \",\" ++ writeVal x)", "(acc ++ writeVal x)"),
 ("write-array-leading-separator", "(if first then acc ++ writeVal x else acc ++ \",\" ++ writeVal x)", "(acc ++ \",\" ++ writeVal x)"),
 ("write-array-brackets", "  | .arr _ items => writeItems \"[\" true items ++ \"]\"", "  | .arr _ items => writeItems \"(\" true items ++ \")\""),
 ("write-array-drops-last", "  | x :: rest => writeItems (if first", "  | [x] => acc\n  | x :: rest => writeItems (if first"),
 ("write-null-as-empty", "  | .null _ => \"null\"\n  | .arr _ items", "  | .null _ => \"[]\"\n  | .arr _ items"),
 ("write-long-array-unquoted", "  | .long v => \"\\\"\" ++ toString v.toInt ++ \"\\\"\"\n  | .null", "  | .long v => toString v.toInt\n  | .null"),
 # the types
 ("maxDims-31", "def maxDims : Nat := 30", "def maxDims : Nat := 31"),
 ("maxDims-29", "def maxDims : Nat := 30", "def maxDims : Nat := 29"),
 ("dims-le", "      if maxDims < dims then", "      if maxDims ≤ dims then"),
 ("dims-unchecked", "      if maxDims < dims then", "      if false then"),
 ("readAll-bracket-at-end-ok", "    if dims = 0 then .ok acc.reverse\n    else fail .unsupportedType \"a descriptor ends inside an array type\"", "    .ok acc.reverse"),
 ("readAll-brackets-do-not-add", "  | '[' :: rest => readAll (dims + 1) acc rest", "  | '[' :: rest => readAll 1 acc rest"),
 ("readAll-letter-keeps-dims", "      else readAll 0 (wrap dims t :: acc) rest", "      else readAll dims (wrap dims t :: acc) rest"),
 ("readAll-stops-at-error", "    | .error e => .error e\n    | .ok t =>\n      if maxDims < dims then", "    | .error _ => .ok acc.reverse\n    | .ok t =>\n      if maxDims < dims then"),
 ("wrap-two-per-bracket", "  | n + 1, t => arr (wrap n t)", "  | n + 1, t => arr (arr (wrap n t))"),
 ("ofSpelling-trailing-ok", "  | .ok (_ :: _ :: _) => fail .unsupportedType (\"'\" ++ s ++ \"' is more than one type\")", "  | .ok (t :: _ :: _) => .ok t"),
 ("ofReturn-V-not-void", "  if s == \"V\" then .ok none else (ofSpelling s).map some", "  if false then .ok none else (ofSpelling s).map some"),
 ("ofReturn-V-void-also-arrays", "  if s == \"V\" then .ok none else (ofSpelling s).map some", "  if s == \"V\" || s == \"[V\" then .ok none else (ofSpelling s).map some"),
 ("ofDescriptor-C-is-short", "  | 'C' => .ok char", "  | 'C' => .ok short"),
 ("ofDescriptor-S-is-char", "  | 'S' => .ok short", "  | 'S' => .ok char"),
 ("ofDescriptor-B-is-int", "  | 'B' => .ok byte", "  | 'B' => .ok int"),
 ("ofDescriptor-F-is-int", "  | c => fail .unsupportedType (\"descriptor '\"", "  | 'F' => .ok int\n  | c => fail .unsupportedType (\"descriptor '\""),
 ("spelling-array", "  | arr elem => \"[\" ++ elem.spelling", "  | arr elem => elem.spelling"),
 # the duplicate check
 ("dup-check-off", "            if seen.contains name then", "            if false then"),
 ("dup-never-recorded", "members depth fuel ((name, v) :: acc) (seen.insert name) r5", "members depth fuel ((name, v) :: acc) seen r5"),
 ("dup-check-before-value", "          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if seen.contains name then\n              fail .duplicateMember (\"member \\\"\" ++ name ++ \"\\\" occurs twice\")\n            else", "          if seen.contains name then\n            fail .duplicateMember (\"member \\\"\" ++ name ++ \"\\\" occurs twice\")\n          else\n          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if false then .error ⟨.syntaxError, \"\"⟩\n            else"),
 ("dup-set-shared-with-inner-objects", "          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if seen.contains name then", "          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if seen.contains name || (match v with | .obj ms => ms.any (fun p => p.1 == name) | _ => false) then"),
 ("members-not-reversed", "| '}' :: r5 => .ok (.obj ((name, v) :: acc).reverse, r5)", "| '}' :: r5 => .ok (.obj ((name, v) :: acc), r5)"),
 # the typed layer
 ("toVal-null-as-empty", "    | none => .null elem\n    | some a => .arr elem", "    | none => .arr elem []\n    | some a => .arr elem"),
 ("toVal-array-drops-elements", "    | some a => .arr elem (a.val.map fun x => Ty.toVal elem x)", "    | some a => .arr elem []"),
 ("toVal-char-as-short", "  | .char, v => .char v\n  | .int, v => .int v\n  | .long, v => .long v\n  | .arr elem, r =>", "  | .char, v => .short v\n  | .int, v => .int v\n  | .long, v => .long v\n  | .arr elem, r =>"),
 ("ofVal-null-skips-type-check", "  | .arr elem, .null e => if e = elem then some none else none", "  | .arr elem, .null e => some none"),
 ("ofVal-arr-skips-type-check", "    if e = elem then\n      match items.mapM", "    if true then\n      match items.mapM"),
 ("ofVal-too-long-ok-impossible", "      | some l => if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else none", "      | some l => if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else some none"),
 ("comps-toVals-reversed", "  | t :: u :: ts, (x, r) => t.toVal x :: Comps.toVals (u :: ts) r", "  | t :: u :: ts, (x, r) => Comps.toVals (u :: ts) r ++ [t.toVal x]"),
 ("comps-toVals-drops-last", "  | [t], x => [t.toVal x]", "  | [t], x => []"),
 ("split-value-to-post", "  | some t, [], c => (some (t.toVal c), [])", "  | some t, [], c => (none, [t.toVal c])"),
 ("split-void-drops-post", "  | none, ws, c => (none, Comps.toVals ws c)", "  | none, ws, c => (none, [])"),
 ("split-first-to-ok-only", "  | some t, w :: ws, c => (some (t.toVal c.1), Comps.toVals (w :: ws) c.2)", "  | some t, w :: ws, c => (some (t.toVal c.1), [])"),
 ("ofCall-throw-as-div", "  | .ok c => (fun p => .ok p.1 p.2) (Comps.split ret ws c)\n  | .throw e => .throw e.cls", "  | .ok c => (fun p => .ok p.1 p.2) (Comps.split ret ws c)\n  | .throw e => .div"),
 ("ofCall-div-as-throw", "  | .throw e => .throw e.cls\n  | .div => .div\n\n/-- One call: read", "  | .throw e => .throw e.cls\n  | .div => .throw \"x\"\n\n/-- One call: read"),
 ("respondOn-arity-unchecked", "  match decodeInput ps line with\n  | .error e => .error e\n  | .ok vs =>\n    match Args.ofVals ps vs with", "  match decodeInput [] \"{\\\"v\\\":\\\"achates-value/0.1\\\",\\\"args\\\":[]}\" with\n  | .error e => .error e\n  | .ok _ =>\n    match Args.ofVals ps [] with"),
]
only = set(sys.argv[2:])
res = []
for name, old, new in M:
    if only and name not in only: continue
    if orig.count(old) != 1:
        print(name, "BAD-PATTERN: matches %d times, not once; the mutant was not run" % orig.count(old), flush=True)
        res.append((name, "BAD-PATTERN(%d)" % orig.count(old), "")); continue
    open(DST, 'w').write(orig.replace(old, new, 1))
    p = subprocess.run(['/cache/elan/bin/lake', 'build', 'AchatesProof.Bridge', 'AchatesProof.BridgeM3', 'AchatesProof.BridgeM3Vectors'],
                       cwd=str(LEAN), capture_output=True, text=True)
    out = p.stdout + p.stderr
    first = [l for l in out.splitlines() if 'error' in l.lower()]
    if p.returncode == 0: status = "SURVIVED"
    elif first and 'Json.lean' in first[0]: status = "does-not-compile"
    else: status = "killed"
    res.append((name, status, (first[0][:110] if p.returncode else "")))
    print(name, status, (first[0][:90] if first and status != "killed" else ""), flush=True)
open(DST, 'w').write(orig)
json.dump(res, open(SCRATCH / 'mut-results.json', 'w'))
