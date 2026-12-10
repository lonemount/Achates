import AchatesExec
/-!
Reviewer fixture (M1-T4b): long and deep lines. Each must get the verdict the format gives it, in a
time that a reader linear in the length of the line reaches with room to spare in the interpreter
(`lake env lean --run`, 10 to 30 times slower than the compiled executable of the note): a
1,000,000-digit number is `range` by the length rule without being converted, 1,000,000 nested
brackets are `syntax` at the 33rd, 300,000 items are `arity`, and the fuel of the reader never
ends a parse of a valid line, whatever its shape. Fails on a wrong verdict or on any case above
its budget.

The member cases: until M3-T16b the reader's duplicate-member check compared each name with every
earlier one, so a line of n members cost n²/2 comparisons (1,000 members 64 ms, 4,000 1.0 s,
16,000 22 s in the interpreter at review time; filed as a finding by the M1-T4b review). Since
M3-T16b the names read so far are a set, and the check is linear: 32,000 members, with and
without a duplicate at the end, must pass in 5 s (about 0.7 s quiet in the interpreter); a
reader that scanned again would take about a minute. The deep-array cases are M3-T16b's too:
the deepest type (30 dimensions) wide at the bottom, and 100,000 rows of an int[][].

  lake env lean --run Stress.lean
-/
open Bridge

def V := "{\"v\":\"achates-value/0.1\""

def idOf {α : Type} (r : Except ValueError α) : String :=
  match r with | .ok _ => "OK" | .error e => e.id.id

def rep (n : Nat) (s : String) : String := String.join (List.replicate n s)

def inI (line : String) : String := idOf (decodeInput [.int] line)
def inJ (line : String) : String := idOf (decodeInput [.long] line)
def outI (line : String) : String := idOf (decodeOutcome (some .int) [] line)

/-- The 30-dimension line of 100,000 ints (canonical) read and written back: "OK" when the text is a fixed point. -/
def deepBack : String :=
  let line := V ++ ",\"args\":[" ++ rep 30 "[" ++ ",".intercalate (List.replicate 100000 "-7") ++ rep 30 "]" ++ "]}"
  match decodeInput [Ty.wrap 30 .int] line with
  | .ok vs => if encodeInput vs == line then "OK" else "not a fixed point"
  | .error e => e.id.id

/-- (name, expected id, budget in ms, the case). -/
def cases : List (String × String × Nat × (Unit → String)) :=
  [("1,000,000-digit int", "range", 10000, fun _ => inI (V ++ ",\"args\":[" ++ rep 1000000 "7" ++ "]}")),
   ("1,000,000-digit long", "range", 10000, fun _ => inJ (V ++ ",\"args\":[\"" ++ rep 1000000 "7" ++ "\"]}")),
   ("300,000-digit int with sign", "range", 5000, fun _ => inI (V ++ ",\"args\":[-" ++ rep 300000 "7" ++ "]}")),
   ("300,000-digit fraction", "number-format", 5000, fun _ => inI (V ++ ",\"args\":[1." ++ rep 300000 "7" ++ "]}")),
   ("300,000-digit exponent", "number-format", 5000, fun _ => inI (V ++ ",\"args\":[1e" ++ rep 300000 "7" ++ "]}")),
   ("300,000-digit leading zero", "syntax", 5000, fun _ => inI (V ++ ",\"args\":[0" ++ rep 300000 "7" ++ "]}")),
   ("300,000-digit non-canonical long", "number-format", 5000, fun _ => inJ (V ++ ",\"args\":[\"0" ++ rep 300000 "7" ++ "\"]}")),
   ("300,000-character class name, valid", "OK", 5000, fun _ => outI (V ++ ",\"throw\":\"" ++ rep 300000 "a" ++ "\"}")),
   ("300,000-character class name, a space at the end", "bad-class-name", 5000, fun _ => outI (V ++ ",\"throw\":\"" ++ rep 300000 "a" ++ " \"}")),
   ("150,000-segment class name", "OK", 5000, fun _ => outI (V ++ ",\"throw\":\"a" ++ rep 150000 ".a" ++ "\"}")),
   ("300,000-character member name", "unknown-member", 5000, fun _ => inI (V ++ ",\"" ++ rep 300000 "a" ++ "\":1,\"args\":[1]}")),
   ("300,000 spaces", "OK", 5000, fun _ => inI (V ++ "," ++ rep 300000 " " ++ "\"args\":[1]}")),
   ("1,000,000 nested arrays", "syntax", 5000, fun _ => inI (V ++ ",\"args\":" ++ rep 1000000 "[" ++ "}")),
   ("300,000 nested objects", "syntax", 5000, fun _ => inI (V ++ ",\"args\":" ++ rep 300000 "{\"a\":" ++ "}")),
   ("300,000 items", "arity", 10000, fun _ => inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 300000 "1") ++ "]}")),
   ("100,000 empty arrays", "arity", 5000, fun _ => inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 100000 "[]") ++ "]}")),
   ("100,000 empty objects", "arity", 5000, fun _ => inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 100000 "{}") ++ "]}")),
   ("4,000 members", "unknown-member", 10000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 4000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"args\":[1]}")),
   ("4,000 members, the last a duplicate", "duplicate-member", 10000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 4000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"m0\":1,\"args\":[1]}")),
   ("32,000 members (linear since M3-T16b)", "unknown-member", 5000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 32000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"args\":[1]}")),
   ("32,000 members, the last a duplicate of the first", "duplicate-member", 5000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 32000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"m0\":1,\"args\":[1]}")),
   ("32,000 members, the last a duplicate of the last", "duplicate-member", 5000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 32000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"m31999\":1,\"args\":[1]}")),
   ("32,000 members, a duplicate in the middle and a syntax error after it", "duplicate-member", 5000, fun _ =>
     inI (V ++ "," ++ ",".intercalate ((List.range 16000).map fun k => "\"m" ++ toString k ++ "\":1") ++ ",\"m0\":1," ++
       ",".intercalate ((List.range 16000).map fun k => "\"n" ++ toString k ++ "\":1") ++ ",\"args\":[1]x}")),
   ("30 dimensions, 100,000 ints at the bottom (([...I)V)", "OK", 5000, fun _ =>
     idOf (decodeInput [Ty.wrap 30 .int] (V ++ ",\"args\":[" ++ rep 30 "[" ++ ",".intercalate (List.replicate 100000 "-7") ++ rep 30 "]" ++ "]}"))),
   ("30 dimensions, 100,000 ints at the bottom, written back", "OK", 5000, fun _ => deepBack),
   ("100,000 rows of an int[][]", "OK", 5000, fun _ =>
     idOf (decodeInput [.arr (.arr .int)] (V ++ ",\"args\":[[" ++ ",".intercalate (List.replicate 100000 "[1]") ++ "]]}"))),
   ("100,000 null rows of a long[][] in post", "OK", 5000, fun _ =>
     idOf (decodeOutcome none [.arr (.arr .long)] (V ++ ",\"ok\":null,\"post\":[[" ++ ",".intercalate (List.replicate 100000 "null") ++ "]]}"))),
   ("100,000 chars in a char[], one out of range at the end", "range", 5000, fun _ =>
     idOf (decodeInput [.arr .char] (V ++ ",\"args\":[[" ++ ",".intercalate (List.replicate 100000 "65535") ++ ",65536]]}"))),
   ("5,000 items each 32 deep", "arity", 5000, fun _ =>
     inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 5000 (rep 31 "[" ++ rep 31 "]")) ++ "]}")),
   -- `args` is at depth 1 and its items at depth 2, so 30 objects put the innermost value at depth 32
   ("5,000 items each 30 objects deep (value at depth 32)", "arity", 5000, fun _ =>
     inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 5000 (rep 30 "{\"a\":" ++ "1" ++ rep 30 "}")) ++ "]}")),
   ("5,000 items each 31 objects deep (value at depth 33)", "syntax", 5000, fun _ =>
     inI (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 5000 (rep 31 "{\"a\":" ++ "1" ++ rep 31 "}")) ++ "]}")),
   ("31 arrays deep, 100,000 wide at the bottom (depth 32)", "type-mismatch", 5000, fun _ =>
     inI (V ++ ",\"args\":" ++ rep 31 "[" ++ ",".intercalate (List.replicate 100000 "1") ++ rep 31 "]" ++ "}")),
   ("32 arrays deep, 100,000 wide at the bottom (depth 33)", "syntax", 5000, fun _ =>
     inI (V ++ ",\"args\":" ++ rep 32 "[" ++ ",".intercalate (List.replicate 100000 "1") ++ rep 32 "]" ++ "}")),
   ("100,000 args of (I...I), valid", "OK", 5000, fun _ =>
     idOf (decodeInput (List.replicate 100000 .int) (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 100000 "-1") ++ "]}"))),
   ("100,000 post values, valid", "OK", 5000, fun _ =>
     idOf (decodeOutcome none (List.replicate 100000 .long) (V ++ ",\"ok\":null,\"post\":[" ++ ",".intercalate (List.replicate 100000 "\"-1\"") ++ "]}"))),
   ("100,000 escapes in one string", "number-format", 5000, fun _ =>
     inJ (V ++ ",\"args\":[\"" ++ rep 100000 "\\u0031" ++ "x\"]}")),
   ("the 20-character boundary, 30,000 times", "OK", 5000, fun _ =>
     idOf (decodeInput (List.replicate 30000 .long) (V ++ ",\"args\":[" ++ ",".intercalate (List.replicate 30000 "\"-9223372036854775808\"") ++ "]}")))]

def main : IO UInt32 := do
  let out ← IO.getStdout
  let mut bad := 0
  for (name, want, budget, run) in cases do
    let t0 ← IO.monoMsNow
    let got ← IO.lazyPure run
    let t1 ← IO.monoMsNow
    let ms := t1 - t0
    let mark := if got != want then "WRONG" else if ms > budget then "SLOW" else "ok"
    if mark != "ok" then bad := bad + 1
    out.putStrLn s!"M1-T4b review: stress {mark}: {name}: {got} (want {want}) in {ms} ms (budget {budget})"
    out.flush
  out.putStrLn s!"M1-T4b review: stress: {cases.length} cases, {bad} failures"
  return (if bad == 0 then 0 else 1)
