# One-line mutants of lean/AchatesExec/Bridge/Json.lean, each built in a scratch copy of lean/ against
# `lake build AchatesProof.Bridge`. "killed": the build fails. Usage, from the repository root:
#   python3 docs/notes/value-bridge/mutate.py <scratch dir> [<mutant name> ...]
import subprocess, sys, shutil, os, json
from pathlib import Path
REPO = Path(__file__).resolve().parents[3]
SCRATCH = Path(sys.argv[1]).resolve()
LEAN = SCRATCH / 'lean'
if not LEAN.exists():
    shutil.copytree(REPO / 'lean', LEAN)
shutil.copy(REPO / 'lean/AchatesProof/Bridge.lean', LEAN / 'AchatesProof/Bridge.lean')
SRC = REPO / 'lean/AchatesExec/Bridge/Json.lean'
DST = LEAN / 'AchatesExec/Bridge/Json.lean'
orig = open(SRC).read()

# (name, old, new)   -- each applied once to a fresh copy of the original
M = [
 ("ws-accepts-newline", "  | '\\r' :: cs => skipWs cs\n  | cs => cs", "  | '\\r' :: cs => skipWs cs\n  | '\\n' :: cs => skipWs cs\n  | cs => cs"),
 ("ws-rejects-tab", "  | '\\t' :: cs => skipWs cs\n", ""),
 ("isDigit-excludes-9", "def isDigit (c : Char) : Bool := 48 ≤ c.toNat && c.toNat ≤ 57", "def isDigit (c : Char) : Bool := 48 ≤ c.toNat && c.toNat < 57"),
 ("isDigit-includes-colon", "def isDigit (c : Char) : Bool := 48 ≤ c.toNat && c.toNat ≤ 57", "def isDigit (c : Char) : Bool := 48 ≤ c.toNat && c.toNat ≤ 58"),
 ("maxDepth-33", "def maxDepth : Nat := 32", "def maxDepth : Nat := 33"),
 ("maxDepth-31", "def maxDepth : Nat := 32", "def maxDepth : Nat := 31"),
 ("depth-le", "if maxDepth < depth then", "if maxDepth ≤ depth then"),
 ("no-dup-check", "if acc.any (fun p => p.1 == name) then", "if false then"),
 ("int-upper-2^31", "if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)", "if -2147483648 ≤ i ∧ i ≤ 2147483648 then .ok (BitVec.ofInt 32 i)"),
 ("int-lower-minus1", "if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)", "if -2147483649 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)"),
 ("int-upper-excl", "if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)", "if -2147483648 ≤ i ∧ i < 2147483647 then .ok (BitVec.ofInt 32 i)"),
 ("int-lower-excl", "if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)", "if -2147483648 < i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)"),
 ("int-no-range-check", "if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)", "if true then .ok (BitVec.ofInt 32 i)"),
 ("long-upper+1", "i ≤ 9223372036854775807 then .ok (BitVec.ofInt 64 i)", "i ≤ 9223372036854775808 then .ok (BitVec.ofInt 64 i)"),
 ("long-lower-1", "if -9223372036854775808 ≤ i ∧", "if -9223372036854775809 ≤ i ∧"),
 ("long-no-range-check", "if -9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807 then .ok (BitVec.ofInt 64 i)", "if true then .ok (BitVec.ofInt 64 i)"),
 ("canon-leading-zero", "  | c :: ds => (49 ≤ c.toNat && c.toNat ≤ 57) && ds.all Json.isDigit", "  | c :: ds => (48 ≤ c.toNat && c.toNat ≤ 57) && ds.all Json.isDigit"),
 ("canon-minus-zero", "  | '-' :: ds => isCanonicalNat ds && ds != ['0']", "  | '-' :: ds => isCanonicalNat ds"),
 ("canon-empty-digits", "  | [] => false\n  | ['0'] => true", "  | [] => true\n  | ['0'] => true"),
 ("canon-plus", "  | '-' :: ds => isCanonicalNat ds && ds != ['0']", "  | '-' :: ds => isCanonicalNat ds && ds != ['0']\n  | '+' :: ds => isCanonicalNat ds"),
 ("write-long-unquoted", '| .long v => "\\"" ++ toString v.toInt ++ "\\""', '| .long v => toString v.toInt'),
 ("write-int-unsigned", "| .int v => toString v.toInt", "| .int v => toString v.toNat"),
 ("write-long-unsigned", '| .long v => "\\"" ++ toString v.toInt ++ "\\""', '| .long v => "\\"" ++ toString v.toNat ++ "\\""'),
 ("write-bool-swapped", '| .bool b => if b then "true" else "false"', '| .bool b => if b then "false" else "true"'),
 ("version-any-string", "    if s == versionString then .ok ()", "    if true then .ok ()"),
 ("version-not-required", "  | none => fail .version (\"no \\\"v\\\"; this reader knows \" ++ versionString)", "  | none => .ok ()"),
 ("members-unchecked", "  match members.find? (fun p => !allowed.contains p.1) with\n  | none => .ok ()", "  match (none : Option (String × Json.Node)) with\n  | none => .ok ()"),
 ("int-from-string", "  | .int, _ => mismatch where_ \"a JSON integer\"", "  | .int, .str text => (intOfInteger (integerOfCanonical text)).map Val.int\n  | .int, _ => mismatch where_ \"a JSON integer\""),
 ("long-from-number", "  | .long, _ => mismatch where_ \"a decimal string\"", "  | .long, .num text => (longOfInteger (integerOfCanonical text)).map Val.long\n  | .long, _ => mismatch where_ \"a decimal string\""),
 ("bool-from-number", "  | .bool, _ => mismatch where_ \"true or false\"", "  | .bool, .num text => .ok (.bool (text != \"0\"))\n  | .bool, _ => mismatch where_ \"true or false\""),
 ("timeout-false-ok", "  | .bool true => .ok ()\n  | _ => fail .typeMismatch (what ++ \" is not true\")", "  | .bool _ => .ok ()\n  | _ => fail .typeMismatch (what ++ \" is not true\")"),
 ("post-beside-non-ok-allowed", "    if kind != \"ok\" && (members.lookup \"post\").isSome then", "    if false then"),
 ("class-allow-slash", "(65 ≤ c.toNat && c.toNat ≤ 90) || (97 ≤ c.toNat && c.toNat ≤ 122) || c == '_' || c == '$'", "(65 ≤ c.toNat && c.toNat ≤ 90) || (97 ≤ c.toNat && c.toNat ≤ 122) || c == '_' || c == '$' || c == '/'"),
 ("class-digit-start", "let part (c : Char) : Bool := start c || Json.isDigit c", "let part (c : Char) : Bool := start c || Json.isDigit c\n  let start (c : Char) : Bool := start c || Json.isDigit c"),
 ("class-lower-only", "(65 ≤ c.toNat && c.toNat ≤ 90) || (97 ≤ c.toNat && c.toNat ≤ 122)", "(97 ≤ c.toNat && c.toNat ≤ 122)"),
 ("class-allow-empty-seg", "    | [] => false\n    | c :: cs => start c && cs.all part", "    | [] => true\n    | c :: cs => start c && cs.all part"),
 ("surrogate-to-nul", "if u < 0xD800 ∨ 0xDFFF < u then Char.ofNat u else '\\uFFFD'", "Char.ofNat u"),
 ("hex-lower-only", "  else if 65 ≤ n ∧ n ≤ 70 then some (n - 55)\n", ""),
 ("hex-upper-only", "  else if 97 ≤ n ∧ n ≤ 102 then some (n - 87)\n", ""),
 ("hex-g", "else if 97 ≤ n ∧ n ≤ 102 then some (n - 87)", "else if 97 ≤ n ∧ n ≤ 103 then some (n - 87)"),
 ("string-allows-control", "    if c.toNat < 0x20 then syn \"control character in a string\" else stringBody (c :: acc) rest", "    stringBody (c :: acc) rest"),
 ("escape-slash-missing", "    | '/' => stringBody ('/' :: acc) rest\n", ""),
 ("escape-b-wrong", "    | 'b' => stringBody ('\\x08' :: acc) rest", "    | 'b' => stringBody ('b' :: acc) rest"),
 ("escape-unknown-ok", "    | _ => syn \"bad escape\"", "    | _ => stringBody (e :: acc) rest"),
 ("encode-throw-unchecked", "    if isClassName cls then lineStart ++ \",\\\"throw\\\":\\\"\" ++ cls ++ \"\\\"}\"\n    else lineStart ++ \",\\\"fail\\\":\\\"\" ++ FailCode.badClassName.id ++ \"\\\"}\"", "    lineStart ++ \",\\\"throw\\\":\\\"\" ++ cls ++ \"\\\"}\""),
 ("encode-div-false", "| .div => lineStart ++ \",\\\"div\\\":true}\"", "| .div => lineStart ++ \",\\\"div\\\":false}\""),
 ("encode-timeout-as-div", "| .timeout => lineStart ++ \",\\\"timeout\\\":true}\"", "| .timeout => lineStart ++ \",\\\"div\\\":true}\""),
 ("ofResult-div-as-throw", "  | .div => .div\n", "  | .div => .throw \"java.lang.Error\"\n"),
 ("ofResult-throw-as-div", "  | .throw e => .throw e.cls", "  | .throw e => .div"),
 ("ofResult-ok-drops-value", "  | .ok b => .ok (Ret.toRet b) []", "  | .ok b => .ok none []"),
 ("arity-precheck-off", "  if items.length != tys.length then", "  if false then"),
 ("number-frac-empty-ok", "      let (ds, r') ← digitsRequired r\n      pure ('.' :: ds, r')", "      let (ds, r') := digits r\n      pure ('.' :: ds, r')"),
 ("number-leading-plus", "  let (sign, cs) : List Char × Input := match cs with\n    | '-' :: r => (['-'], r)", "  let (sign, cs) : List Char × Input := match cs with\n    | '-' :: r => (['-'], r)\n    | '+' :: r => (['+'], r)"),
 ("number-leading-zeros", "    | '0' :: r => pure (['0'], r)\n    | c :: r =>", "    | c :: r =>"),
 ("literal-prefix-any", "  if word.toList.isPrefixOf cs then", "  if true then"),
 ("trailing-junk-ok", "    | [] => .ok n\n    | _ => syn \"characters after the value\"", "    | _ => .ok n"),
 ("input-ignores-version", "  let members ← parseObject line\n  checkVersion members\n  checkMembers members [\"v\", \"args\"]", "  let members ← parseObject line\n  checkMembers members [\"v\", \"args\"]"),
 ("outcome-ignores-version", "  let members ← parseObject line\n  checkVersion members\n  checkMembers members [\"v\", \"ok\"", "  let members ← parseObject line\n  checkMembers members [\"v\", \"ok\""),
 ("codec-int-ty-long", "instance instCodecInt : Codec JInt where\n  ty := .int", "instance instCodecInt : Codec JInt where\n  ty := .long"),
 ("params-order-reversed", "  tys := Codec.ty α :: Params.tys ps", "  tys := Params.tys ps ++ [Codec.ty α]"),
 ("version-string", 'def versionString : String := "achates-value/0.1"', 'def versionString : String := "achates-value/0.2"'),
 ("errorid-range-typo", '  | range => "range"', '  | range => "ranges"'),
 ("errorid-all-missing", "numberFormat, range, badClassName, badOutcome, badFailCode, unsupportedType]", "numberFormat, range, badClassName, badOutcome, badFailCode]"),
 ("failcode-unknown-crash", '  | _ => fail .badFailCode ("unknown fail code \\"" ++ s ++ "\\"")', '  | _ => .ok crash'),
 ("void-ok-any", "            | none, _ => mismatch \"ok\" \"null (a void method has no value)\"", "            | none, _ => pure none"),
 ("ok-before-post-missing", "        | none => fail .missingMember \"post\"", "        | none => .ok (.ok none [])"),
 ("kinds-two-ok", "  | _ :: _ :: _ => fail .badOutcome \"more than one outcome member\"\n  | [(kind, node)] =>", "  | (kind, node) :: _ =>"),
 ("kinds-none-ok", "  | [] => fail .badOutcome \"no outcome member\"\n", "  | [] => .ok .timeout\n"),
 ("throw-not-string-ok", "        | _ => fail .typeMismatch \"throw is not a string\"", "        | _ => .ok (.throw \"x\")"),
 ("fail-not-string-ok", "        | _ => fail .typeMismatch \"fail is not a string\"", "        | _ => .ok (.fail .crash)"),
 ("post-not-array-ok", "        | some _ => fail .typeMismatch \"post is not an array\"", "        | some _ => .ok (.ok none [])"),
 ("post-read-before-ok-value", "          let value ← match ret, node with", "          let value ← match (none : Option Ty), node with"),
 ("args-not-array-ok", "  | some _ => fail .typeMismatch \"args is not an array\"", "  | some _ => .ok []"),
 ("args-missing-ok", "  | none => fail .missingMember \"args\"", "  | none => .ok []"),
 ("ofDescriptors-skips-bad", "  s.toList.mapM ofDescriptor", "  .ok ((s.toList.map ofDescriptor).filterMap fun r => r.toOption)"),
 ("encodeInput-no-version", "  lineStart ++ \",\\\"args\\\":\" ++ writeVals args ++ \"}\"", "  \"{\" ++ \"\\\"args\\\":\" ++ writeVals args ++ \"}\""),
 ("writeVals-no-comma", "  \"[\" ++ \",\".intercalate (vs.map writeVal) ++ \"]\"", "  \"[\" ++ \"\".intercalate (vs.map writeVal) ++ \"]\""),
 ("ok-post-nonempty", "      \",\\\"post\\\":\" ++ writeVals post ++ \"}\"", "      \",\\\"post\\\":[0]}\""),
 ("mismatch-isnt-error", "  fail .typeMismatch (where_ ++ \" is not \" ++ expected)", "  fail .range (where_ ++ \" is not \" ++ expected)"),
 ("numberformat-is-range", "      fail .numberFormat (where_ ++ \": \\\"\" ++ text ++ \"\\\" is not a canonical decimal integer\")", "      fail .range (where_ ++ \": \\\"\" ++ text ++ \"\\\" is not a canonical decimal integer\")"),
 ("dup-check-on-value-before", "          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if acc.any (fun p => p.1 == name) then\n              fail .duplicateMember (\"member \\\"\" ++ name ++ \"\\\" occurs twice\")\n            else", "          if acc.any (fun p => p.1 == name) then\n            fail .duplicateMember (\"member \\\"\" ++ name ++ \"\\\" occurs twice\")\n          else\n          match value (depth + 1) fuel (skipWs r3) with\n          | .error e => .error e\n          | .ok (v, r4) =>\n            if false then .error ⟨.syntaxError, \"\"⟩\n            else"),
 ("members-not-reversed", "| '}' :: r5 => .ok (.obj ((name, v) :: acc).reverse, r5)", "| '}' :: r5 => .ok (.obj ((name, v) :: acc), r5)"),
 ("items-not-reversed", "| ']' :: r2 => .ok (.arr (v :: acc).reverse, r2)", "| ']' :: r2 => .ok (.arr (v :: acc), r2)"),
 ("string-not-reversed", ".ok (String.ofList acc.reverse, rest)", ".ok (String.ofList acc, rest)"),
]
only = set(sys.argv[2:])
res = []
for name, old, new in M:
    if only and name not in only: continue
    if orig.count(old) != 1:
        print(name, "BAD-PATTERN: matches %d times, not once; the mutant was not run" % orig.count(old), flush=True)
        res.append((name, "BAD-PATTERN(%d)" % orig.count(old), "")); continue
    open(DST, 'w').write(orig.replace(old, new, 1))
    p = subprocess.run(['/cache/elan/bin/lake', 'build', 'AchatesProof.Bridge'], cwd=str(LEAN), capture_output=True, text=True)
    out = p.stdout + p.stderr
    if p.returncode == 0: status = "SURVIVED"
    else:
        first = [l for l in out.splitlines() if 'error' in l.lower()]
        status = "killed" if any('Bridge.lean' in l or 'Json.lean' in l for l in first) else "killed?"
        if any('Json.lean' in l for l in first[:1]): status = "does-not-compile"
    res.append((name, status, (first[0][:110] if p.returncode else "")))
    print(name, status, flush=True)
open(DST, 'w').write(orig)
json.dump(res, open(SCRATCH / 'mut-results.json', 'w'))
