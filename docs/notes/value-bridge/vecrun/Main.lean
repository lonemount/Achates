import Lean
import AchatesExec
/-!
Scratch checks of `AchatesExec/Bridge/Json.lean` (M1-T4b), outside the gate. See `docs/notes/value-bridge.md`.

  vecrun vectors <file>        every line of tests/values/achates-value-0.1.ndjson, read with `Lean.Json` (not
                               with the bridge's own reader)
  vecrun fuzz <file>           one verdict per case of a fuzz file (tab separated: dir, sig, post, hex of the line)
  vecrun ints <n> <seed>       write each of ~4.6 million ints and longs, compare with a from-scratch decimal
                               conversion, read back
  vecrun outcomes <n> <seed>   n random outcomes of every kind, written, read back, compared, written again
  vecrun echo                  stdin lines as `IO.FS.Stream.getLine` gives them, and the verdict of each as `(I)I`
-/
open Bridge

/-- `(IJZ)J` -> (params, ret) ; `V` is none. Unsupported descriptor -> error. -/
def parseSig (sig : String) : Except ValueError (List Ty × Option Ty) := do
  let cs := sig.toList
  match cs with
  | '(' :: rest =>
    let params := rest.takeWhile (· != ')')
    let after := rest.dropWhile (· != ')')
    match after with
    | ')' :: r =>
      let ps ← Ty.ofDescriptors (String.ofList params)
      match r with
      | ['V'] => pure (ps, none)
      | [c] => do let t ← Ty.ofDescriptor c; pure (ps, some t)
      | _ => fail .unsupportedType "bad return"
    | _ => fail .unsupportedType "bad sig"
  | _ => fail .unsupportedType "bad sig"

/-- The verdict of one case: canonical text or the error id. -/
def verdict (dir sig post line : String) : String :=
  match parseSig sig with
  | .error e => "ERR " ++ e.id.id
  | .ok (ps, ret) =>
    if dir == "in" then
      match decodeInput ps line with
      | .ok vs => "OK " ++ encodeInput vs
      | .error e => "ERR " ++ e.id.id
    else
      match Ty.ofDescriptors post with
      | .error e => "ERR " ++ e.id.id
      | .ok pt =>
        match decodeOutcome ret pt line with
        | .ok o => "OK " ++ encodeOutcome o
        | .error e => "ERR " ++ e.id.id

def hexVal (c : Char) : Nat :=
  if c.toNat ≥ 97 then c.toNat - 87 else c.toNat - 48

def unhex (s : String) : ByteArray := Id.run do
  let cs := s.toList.toArray
  let mut out := ByteArray.empty
  let mut i := 0
  while i + 1 < cs.size do
    out := out.push (UInt8.ofNat (hexVal cs[i]! * 16 + hexVal cs[i+1]!))
    i := i + 2
  return out

def strOf (j : Lean.Json) (k : String) : Option String :=
  match j.getObjVal? k with
  | .ok (.str s) => some s
  | _ => none

def runVectors (file : String) : IO UInt32 := do
  let text ← IO.FS.readFile file
  let lines := (text.splitOn "\n").filter (· != "")
  let mut bad := 0
  let mut n := 0
  for l in lines do
    n := n + 1
    let j ← IO.ofExcept (Lean.Json.parse l)
    let name := (strOf j "name").getD "?"
    let dir := (strOf j "dir").getD ""
    let sig := (strOf j "sig").getD ""
    let post := (strOf j "post").getD ""
    let line := (strOf j "line").getD "<<missing>>"
    let v := verdict dir sig post line
    let expected :=
      match strOf j "error" with
      | some e => "ERR " ++ e
      | none => "OK " ++ ((strOf j "canonical").getD line)
    if v != expected then
      bad := bad + 1
      IO.println s!"MISMATCH {n} {name}: got {v}, expected {expected}"
  IO.println s!"vectors: {n} lines, {bad} mismatches"
  return (if bad == 0 then 0 else 1)

/-- Fuzz file: one case per line, tab separated: dir, sig, post, hex of the UTF-8 line. -/
def runFuzz (file : String) : IO UInt32 := do
  let text ← IO.FS.readFile file
  let out ← IO.getStdout
  for l in text.splitOn "\n" do
    if l == "" then continue
    match l.splitOn "\t" with
    | [dir, sig, post, hex] =>
      let line := (String.fromUTF8? (unhex hex)).getD "<<invalid utf8>>"
      out.putStrLn (verdict dir sig post line)
    | _ => out.putStrLn "<<bad case>>"
  return 0


/-- SplitMix64. -/
def nextRand (s : UInt64) : UInt64 × UInt64 :=
  let s := s + 0x9E3779B97F4A7C15
  let z := (s ^^^ (s >>> 30)) * 0xBF58476D1CE4E5B9
  let z := (z ^^^ (z >>> 27)) * 0x94D049BB133111EB
  (s, z ^^^ (z >>> 31))

/-- Decimal text of an integer, from first principles (no `toString`). -/
def refDecimal (i : Int) : String :=
  if i == 0 then "0" else
  let neg := i < 0
  let rec go (n : Nat) (fuel : Nat) (acc : List Char) : List Char :=
    match fuel with
    | 0 => acc
    | f + 1 => if n == 0 then acc else go (n / 10) f (Char.ofNat (48 + n % 10) :: acc)
  let ds := go i.natAbs 40 []
  String.ofList ((if neg then ['-'] else []) ++ ds)

def checkInt (v : JInt) : Option String :=
  let ref := refDecimal v.toInt
  let line := encodeInput [.int v]
  if line != "{\"v\":\"achates-value/0.1\",\"args\":[" ++ ref ++ "]}" then some s!"int write {ref} gave {line}" else
  match decodeInput [.int] line with
  | .ok [.int w] => if w == v then none else some s!"int round trip {ref}"
  | _ => some s!"int read back failed {ref}"

def checkLong (v : JLong) : Option String :=
  let ref := refDecimal v.toInt
  let line := encodeInput [.long v]
  if line != "{\"v\":\"achates-value/0.1\",\"args\":[\"" ++ ref ++ "\"]}" then some s!"long write {ref} gave {line}" else
  match decodeInput [.long] line with
  | .ok [.long w] => if w == v then none else some s!"long round trip {ref}"
  | _ => some s!"long read back failed {ref}"

def runInts (n : Nat) (seed : UInt64) : IO UInt32 := do
  let mut bad := 0
  let mut count := 0
  -- every int within 2^17 of 0, of MIN and of MAX; every power of two and neighbours, both signs
  for k in [0:262145] do
    for base in [(0 : Int), -2147483648, 2147483647 - 131072] do
      let i : Int := base + k - (if base == 0 then 131072 else 0)
      if -2147483648 ≤ i ∧ i ≤ 2147483647 then
        count := count + 1
        if let some m := checkInt (BitVec.ofInt 32 i) then bad := bad + 1; IO.println m
  for e in [0:64] do
    for d in [(-2 : Int), -1, 0, 1, 2] do
      for sg in [(1 : Int), -1] do
        let i : Int := sg * (2 ^ e) + d
        if -9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807 then
          count := count + 1
          if let some m := checkLong (BitVec.ofInt 64 i) then bad := bad + 1; IO.println m
        if -2147483648 ≤ i ∧ i ≤ 2147483647 then
          count := count + 1
          if let some m := checkInt (BitVec.ofInt 32 i) then bad := bad + 1; IO.println m
  let mut st := seed
  for _ in [0:n] do
    let (s1, r1) := nextRand st
    let (s2, r2) := nextRand s1
    st := s2
    -- shifted right by 0 to 32 (64) bits, so that values of many lengths occur
    count := count + 2
    if let some m := checkInt (BitVec.ofNat 32 (r1.toNat >>> (r2.toNat % 33))) then bad := bad + 1; IO.println m
    if let some m := checkLong (BitVec.ofNat 64 (r1.toNat >>> (r2.toNat % 65))) then bad := bad + 1; IO.println m
  IO.println s!"ints: {count} values round-tripped, {bad} failures"
  return (if bad == 0 then 0 else 1)

def randName (st : UInt64) : String × UInt64 := Id.run do
  let alpha := "abcXYZ_$019".toList.toArray
  let mut st := st
  let mut segs : List String := []
  let (s0, r0) := nextRand st
  st := s0
  let nseg := 1 + r0.toNat % 3
  for _ in [0:nseg] do
    let (s1, r1) := nextRand st
    st := s1
    let len := 1 + r1.toNat % 4
    let mut cs : List Char := []
    for j in [0:len] do
      let (s2, r2) := nextRand st
      st := s2
      let c := alpha[r2.toNat % alpha.size]!
      -- a segment does not start with a digit
      cs := (if j == 0 && c.toNat < 58 then 'q' else c) :: cs
    segs := String.ofList cs.reverse :: segs
  return (".".intercalate segs, st)

def runOutcomes (n : Nat) (seed : UInt64) : IO UInt32 := do
  let mut st := seed
  let mut bad := 0
  for _ in [0:n] do
    let (s1, r1) := nextRand st
    let (s2, r2) := nextRand s1
    let (s3, r3) := nextRand s2
    st := s3
    let (name, s4) := randName st
    st := s4
    let ty : Ty := match r1.toNat % 3 with | 0 => .int | 1 => .long | _ => .bool
    let v : Val := match ty with
      | .int => .int (BitVec.ofNat 32 r2.toNat)
      | .long => .long (BitVec.ofNat 64 r2.toNat)
      | .bool => .bool (r2.toNat % 2 == 0)
    let (o, ret, post) : Outcome × Option Ty × List Ty :=
      match r3.toNat % 7 with
      | 0 | 1 | 2 => (.ok (some v) [], some ty, [])
      | 3 => (.ok none [], none, [])
      | 4 => (.throw name, some ty, [])
      | 5 => (if r2.toNat % 2 == 0 then .timeout else .div, some ty, [])
      | _ => (.fail (match r2.toNat % 4 with | 0 => .stackOverflow | 1 => .outOfMemory | 2 => .crash | _ => .badClassName), some ty, [])
    let line := encodeOutcome o
    match decodeOutcome ret post line with
    | .ok o' => if o' != o then bad := bad + 1; if bad < 10 then IO.println s!"outcome changed: {line} vs {repr o}"
    | .error e => bad := bad + 1; IO.println s!"outcome rejected: {line}: {e.message}"
    -- the encoding of the decoded outcome is the same bytes
    match decodeOutcome ret post line with
    | .ok o' => if encodeOutcome o' != line then bad := bad + 1; IO.println s!"not canonical: {line}"
    | .error _ => pure ()
  IO.println s!"outcomes: {n} round-tripped, {bad} failures"
  return (if bad == 0 then 0 else 1)

def hexOf (s : String) : String :=
  String.join (s.toUTF8.toList.map fun b =>
    let h := "0123456789abcdef".toList
    String.ofList [h[b.toNat / 16]!, h[b.toNat % 16]!])

/-- What `getLine` gives for each line of stdin, and what the bridge says for it as an `(I)I` input. -/
def runEcho : IO UInt32 := do
  let stdin ← IO.getStdin
  let mut n := 0
  while true do
    let l ← stdin.getLine
    if l.isEmpty then break
    n := n + 1
    let body := if l.endsWith "\n" then l.dropEnd 1 |>.toString else l
    IO.println s!"line {n}: len={l.length} utf8={l.utf8ByteSize} hex={hexOf (if l.length > 40 then (l.take 40).toString else l)}"
    let t0 ← IO.monoMsNow
    let v := match decodeInput [.int] body with | .ok vs => "OK " ++ encodeInput vs | .error e => "ERR " ++ e.id.id
    let t1 ← IO.monoMsNow
    IO.println s!"  -> {if v.length > 80 then (v.take 80).toString else v}   ({t1 - t0} ms)"
  return 0

def main (args : List String) : IO UInt32 := do
  match args with
  | ["vectors", f] => runVectors f
  | ["fuzz", f] => runFuzz f
  | ["echo"] => runEcho
  | ["ints", n, seed] => runInts n.toNat! seed.toNat!.toUInt64
  | ["outcomes", n, seed] => runOutcomes n.toNat! seed.toNat!.toUInt64
  | _ => IO.eprintln "usage: vecrun vectors <file> | fuzz <file>"; return 2
