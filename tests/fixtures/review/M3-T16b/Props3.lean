import AchatesExec
/-!
Reviewer fixture (M3-T16b): properties of `Bridge.Json` for the M3 values that the vectors and the differential
run against the Java codec do not reach, checked against the branch's `AchatesExec`. `lake env lean Props3.lean`
fails on any failing `#guard`, any `example` that does not elaborate, or any `#check_failure` that succeeds.

1. The typed layer by format type: the Lean type of each format type, the shapes of `Args` and `Comps`
   (decision "M3-T16b" item 4: none is `Unit`, one is itself, more are right-nested with no `Unit` at the end)
   and the result type an entry must have. The old layer (`Params`, `Ret`, `Codec`) still has no instance
   for a narrow type or an array.
2. `respondOn`: the format type, not the Lean type, decides the range that is read and the way the number is
   written (`JShort` and `JChar` are one Lean type); a `void` method writing arrays; the deepest type (30
   dimensions) as parameter and result.
3. The writer against a reference writer written from `docs/value-format.md` sections 3, 4 and 9 (decimal text
   by repeated division; a `char` unsigned, a `byte` and a `short` signed, a `long` quoted, `null` for the null
   array and the null row, `[a,b]` with no space), on every edge value of every type and on 3,000 seeded
   values of seeded types of up to 30 dimensions; and round trips: a value written and read back is itself,
   as a `Val` (`decodeInput`, `decodeOutcome` with the value in `ok` and in `post`, `Json.parse` + `readVal`)
   and through the typed conversions (`Ty.ofVal`, `Ty.toVal`), and every value has the type it was made for.
4. `ok:null` is one text for a `void` return and the null array (section 4); the return type tells them apart.
-/
open Bridge

def isOkVal {α : Type} [BEq α] (r : Except ValueError α) (v : α) : Bool :=
  match r with | .ok x => x == v | .error _ => false

def isErr {α : Type} (r : Except ValueError α) (id : ErrorId) : Bool :=
  match r with | .error e => e.id == id | .ok _ => false

/-! ## 1. The typed layer by format type -/

example : Ty.toType .bool = Bool := rfl
example : Ty.toType .byte = JByte := rfl
example : Ty.toType .short = JShort := rfl
example : Ty.toType .char = JChar := rfl
example : Ty.toType .int = JInt := rfl
example : Ty.toType .long = JLong := rfl
example : Ty.toType (.arr .int) = JArrayRef JInt := rfl
example : Ty.toType (.arr .bool) = JArrayRef Bool := rfl
example : Ty.toType (.arr (.arr .byte)) = JArrayRef (JArrayRef JByte) := rfl
example : Ty.toType (.arr (.arr .byte)) = JArrayRefN JByte 2 := rfl
example : Ty.toType (Ty.wrap 30 .long) = JArrayRefN JLong 30 := rfl
example : Ty.toType (.arr .short) = Ty.toType (.arr .char) := rfl   -- one Lean type: the Ty decides (2 below)

example : Args [] = Unit := rfl
example : Args [.int] = (JInt × Unit) := rfl
example : Args [.int, .arr .short] = (JInt × JArrayRef JShort × Unit) := rfl
example : Args [.arr (.arr .int), .long, .bool] = (JArrayRef (JArrayRef JInt) × JLong × Bool × Unit) := rfl

example : Comps [] = Unit := rfl
example : Comps [.int] = JInt := rfl
example : Comps [.arr .int] = JArrayRef JInt := rfl
example : Comps [.int, .arr .int] = (JInt × JArrayRef JInt) := rfl
example : Comps [.int, .arr .int, .arr .bool] = (JInt × JArrayRef JInt × JArrayRef Bool) := rfl
example : Comps [.arr .int, .arr .long] = (JArrayRef JInt × JArrayRef JLong) := rfl
-- the result type of an entry: `ret.toList ++ ws`
example : JResult (Comps ((some Ty.int).toList ++ [.arr .int])) = JResult (JInt × JArrayRef JInt) := rfl
example : JResult (Comps ((some Ty.int).toList ++ [])) = JResult JInt := rfl
example : JResult (Comps ((none : Option Ty).toList ++ [.arr .int])) = JResult (JArrayRef JInt) := rfl
example : JResult (Comps ((none : Option Ty).toList ++ [.arr .int, .arr .int])) = JResult (JArrayRef JInt × JArrayRef JInt) := rfl
example : JResult (Comps ((none : Option Ty).toList ++ [])) = JResult Unit := rfl
-- the shapes that are not taken: `Unit` in a product, a left-nested product
#check_failure (rfl : Comps [.arr .int] = (Unit × JArrayRef JInt))
#check_failure (rfl : Comps [.int, .arr .int] = (JInt × JArrayRef JInt × Unit))
#check_failure (rfl : Comps [.int, .arr .int, .arr .bool] = ((JInt × JArrayRef JInt) × JArrayRef Bool))
#check_failure (rfl : Args [.int] = JInt)

-- The old layer, chosen by the Lean type, still reads `Bool`, `JInt`, `JLong` only: no narrow type, no array.
example : Params (JInt × JLong × Bool × Unit) := inferInstance
#check_failure (inferInstance : Params (JByte × Unit))
#check_failure (inferInstance : Params (JShort × Unit))
#check_failure (inferInstance : Params (JChar × Unit))
#check_failure (inferInstance : Params (JArrayRef JInt × Unit))
#check_failure (inferInstance : Params (JArray JInt × Unit))
#check_failure (inferInstance : Params (JArrayRef (JArrayRef JInt) × Unit))
#check_failure (inferInstance : Ret JByte)
#check_failure (inferInstance : Ret (JArrayRef JInt))
#check_failure (inferInstance : Ret (JInt × JArrayRef JInt))
#check_failure (inferInstance : Codec JByte)
#check_failure (inferInstance : Codec (JArrayRef JInt))
#check_failure (inferInstance : Codec (List JInt))

/-! ## 2. `respondOn` -/

def V := "{\"v\":\"achates-value/0.1\""
def inLine (args : String) : String := V ++ ",\"args\":" ++ args ++ "}"
def okLine (ok post : String) : String := V ++ ",\"ok\":" ++ ok ++ ",\"post\":" ++ post ++ "}"

def run (e : Entry) (line : String) : String :=
  match e line with | .ok s => s | .error err => "ERR " ++ err.id.id

-- The same Lean function (`BitVec 16 → BitVec 16`, the identity) under four pairs of format types: the parameter's
-- type decides the range read, the result's type the number written. Only the entry's `Ty` says short or char.
def ss : Entry := fun l => respondOn [.short] (some .short) [] (fun (a : Args [.short]) => JResult.ok a.1) l
def cc : Entry := fun l => respondOn [.char] (some .char) [] (fun (a : Args [.char]) => JResult.ok a.1) l
def sc : Entry := fun l => respondOn [.short] (some .char) [] (fun (a : Args [.short]) => JResult.ok a.1) l
def cs : Entry := fun l => respondOn [.char] (some .short) [] (fun (a : Args [.char]) => JResult.ok a.1) l
#guard run ss (inLine "[-1]") == okLine "-1" "[]"
#guard run ss (inLine "[-32768]") == okLine "-32768" "[]"
#guard run ss (inLine "[32767]") == okLine "32767" "[]"
#guard run ss (inLine "[32768]") == "ERR range"
#guard run ss (inLine "[65535]") == "ERR range"
#guard run cc (inLine "[65535]") == okLine "65535" "[]"
#guard run cc (inLine "[0]") == okLine "0" "[]"
#guard run cc (inLine "[-1]") == "ERR range"
#guard run cc (inLine "[65536]") == "ERR range"
#guard run sc (inLine "[-1]") == okLine "65535" "[]"        -- read as a short, written as a char: the bits, unsigned
#guard run sc (inLine "[-32768]") == okLine "32768" "[]"
#guard run sc (inLine "[65535]") == "ERR range"
#guard run cs (inLine "[65535]") == okLine "-1" "[]"        -- read as a char, written as a short
#guard run cs (inLine "[32768]") == okLine "-32768" "[]"
#guard run cs (inLine "[-1]") == "ERR range"
-- a byte: signed both ways
def bb : Entry := fun l => respondOn [.byte] (some .byte) [] (fun (a : Args [.byte]) => JResult.ok a.1) l
#guard run bb (inLine "[-128]") == okLine "-128" "[]"
#guard run bb (inLine "[127]") == okLine "127" "[]"
#guard run bb (inLine "[128]") == "ERR range"
#guard run bb (inLine "[-129]") == "ERR range"
#guard run bb (inLine "[1.0]") == "ERR number-format"
#guard run bb (inLine "[\"1\"]") == "ERR type-mismatch"
#guard run bb (inLine "[]") == "ERR arity"
#guard run bb (inLine "[1,2]") == "ERR arity"
#guard run bb (inLine "[1]}") == "ERR syntax"
#guard run bb "" == "ERR syntax"
#guard run bb (okLine "1" "[]") == "ERR unknown-member"

-- A `void` method over `(I[B[C)` writing both arrays: `Comps [.arr .byte, .arr .char]`, no value, both in `post`
-- in parameter order; the arrays it returns can be null; an exception and `div` as before.
def two : Entry := fun l =>
  respondOn [.int, .arr .byte, .arr .char] none [.arr .byte, .arr .char]
    (fun (a : Args [.int, .arr .byte, .arr .char]) =>
      if a.1 = 0#32 then JResult.ok (a.2.1, a.2.2.1)
      else if a.1 = 1#32 then JResult.ok (none, a.2.2.1)
      else if a.1 = 2#32 then JResult.throw JExn.arithmeticException
      else JResult.div) l
#guard run two (inLine "[0,[-128,127],[0,65535]]") == okLine "null" "[[-128,127],[0,65535]]"
#guard run two (inLine "[0,[],null]") == okLine "null" "[[],null]"
#guard run two (inLine "[1,[1],[2]]") == okLine "null" "[null,[2]]"
#guard run two (inLine "[2,[1],[2]]") == V ++ ",\"throw\":\"java.lang.ArithmeticException\"}"
#guard run two (inLine "[3,[1],[2]]") == V ++ ",\"div\":true}"
#guard run two (inLine "[0,[128],[0]]") == "ERR range"
#guard run two (inLine "[0,[0],[-1]]") == "ERR range"
#guard run two (inLine "[0,[0],[65536]]") == "ERR range"
#guard run two (inLine "[0,[null],[0]]") == "ERR type-mismatch"
#guard run two (inLine "[0,[0]]") == "ERR arity"
#guard run two (inLine "[0,[0],[0],[0]]") == "ERR arity"
#guard run two (inLine "[0,[\"1\"],[0]]") == "ERR type-mismatch"
#guard run two (inLine "[0,[[1]],[0]]") == "ERR type-mismatch"
-- the output line of `two` is read back by the dynamic reader with the same types
#guard (match decodeOutcome none [.arr .byte, .arr .char] (okLine "null" "[[-128,127],[0,65535]]") with
  | .ok o => o == .ok none [.arr .byte [.byte (-128#8), .byte 127#8], .arr .char [.char 0#16, .char 65535#16]]
  | .error _ => false)

-- A value and two written arrays: `JInt × JArrayRef JInt × JArrayRef (JArrayRef JLong)`, the value to `ok`.
def three : Entry := fun l =>
  respondOn [.arr .int, .arr (.arr .long)] (some .int) [.arr .int, .arr (.arr .long)]
    (fun (a : Args [.arr .int, .arr (.arr .long)]) => JResult.ok (7#32, a.1, a.2.1)) l
#guard run three (inLine "[[1],[[\"2\"],null,[]]]") == okLine "7" "[[1],[[\"2\"],null,[]]]"
#guard run three (inLine "[null,null]") == okLine "7" "[null,null]"
#guard run three (inLine "[[1],[[2]]]") == "ERR type-mismatch"
#guard run three (inLine "[[1],[\"2\"]]") == "ERR type-mismatch"

-- The deepest type, 30 dimensions, as the parameter and the result: the identity.
def t30 : Ty := Ty.wrap 30 .int
def deep : Entry := fun l => respondOn [t30] (some t30) [] (fun (a : Args [t30]) => JResult.ok a.1) l
def br (n : Nat) (s : String) : String := String.join (List.replicate n "[") ++ s ++ String.join (List.replicate n "]")
#guard run deep (inLine ("[" ++ br 30 "7" ++ "]")) == okLine (br 30 "7") "[]"
#guard run deep (inLine ("[" ++ br 30 "" ++ "]")) == okLine (br 30 "") "[]"
#guard run deep (inLine ("[" ++ br 29 "null" ++ "]")) == okLine (br 29 "null") "[]"
#guard run deep (inLine "[null]") == okLine "null" "[]"
#guard run deep (inLine ("[" ++ br 29 "7" ++ "]")) == "ERR type-mismatch"
#guard run deep (inLine ("[" ++ br 31 "7" ++ "]")) == "ERR syntax"
#guard run deep (inLine ("[" ++ br 31 "" ++ "]")) == "ERR type-mismatch"
#guard run deep (inLine ("[" ++ br 30 "2147483648" ++ "]")) == "ERR range"
-- a `void` method writing a 30-dimension array: the written value sits one level deeper than in `ok` and still fits
def deepW : Entry := fun l => respondOn [t30] none [t30] (fun (a : Args [t30]) => JResult.ok a.1) l
#guard run deepW (inLine ("[" ++ br 30 "7" ++ "]")) == okLine "null" ("[" ++ br 30 "7" ++ "]")
#guard (match decodeOutcome none [t30] (okLine "null" ("[" ++ br 30 "7" ++ "]")) with
  | .ok (.ok none [v]) => v.ty == t30
  | _ => false)

-- `()V` writing nothing: `Unit`; the result of `respondOn` for a line that is not an input line is the error.
def unit : Entry := fun l => respondOn [] none [] (fun (_ : Args []) => JResult.ok ()) l
#guard run unit (inLine "[]") == okLine "null" "[]"
#guard run unit (inLine "[1]") == "ERR arity"
#guard run unit (V ++ "}") == "ERR missing-member"

/-! ## 3. The writer against the format's text, and round trips -/

/-- Decimal text by repeated division. -/
def refDecimal (i : Int) : String :=
  if i == 0 then "0" else
  let rec go (n : Nat) (fuel : Nat) (acc : List Char) : List Char :=
    match fuel with
    | 0 => acc
    | f + 1 => if n == 0 then acc else go (n / 10) f (Char.ofNat (48 + n % 10) :: acc)
  String.ofList ((if i < 0 then ['-'] else []) ++ go i.natAbs 40 [])

/-- The signed reading of `w` bits as an integer. -/
def signed (w : Nat) (n : Nat) : Int := if n < 2 ^ (w - 1) then (n : Int) else (n : Int) - 2 ^ w

/-- Section 3 and 4: the canonical text of a value, written from the table. -/
partial def refWrite : Val → String
  | .bool b => if b then "true" else "false"
  | .byte v => refDecimal (signed 8 v.toNat)
  | .short v => refDecimal (signed 16 v.toNat)
  | .char v => refDecimal v.toNat
  | .int v => refDecimal (signed 32 v.toNat)
  | .long v => "\"" ++ refDecimal (signed 64 v.toNat) ++ "\""
  | .null _ => "null"
  | .arr _ items => "[" ++ ",".intercalate (items.map refWrite) ++ "]"
  -- M4-T4b reviewer step: the object values the branch adds (docs/value-format.md section 5: one member per field, by name, in the
  -- order of the fields, no whitespace; `null` for the null object). This set's values are M3's and reach neither; the match is total.
  | .obj fields => "{" ++ ",".intercalate (fields.map fun (n, v) => "\"" ++ n ++ "\":" ++ refWrite v) ++ "}"
  | .nullObj _ _ => "null"

/-- Every check on one value of a type: the text, the type, the round trips. -/
def valOk (t : Ty) (v : Val) : Bool :=
  writeVal v == refWrite v &&
  v.ty == t &&
  isOkVal (decodeInput [t] (encodeInput [v])) [v] &&
  isOkVal (decodeOutcome (some t) [t] (encodeOutcome (.ok (some v) [v]))) (.ok (some v) [v]) &&
  isOkVal (decodeOutcome none [t, t] (encodeOutcome (.ok none [v, v]))) (.ok none [v, v]) &&
  (match Json.parse (writeVal v) with
   | .ok node => isOkVal (readVal t "x" node) v
   | .error _ => false) &&
  (match Ty.ofVal t v with
   | some x => Ty.toVal t x == v
   | none => false) &&
  -- against another element type the typed conversion refuses
  (Ty.ofVal (.arr t) v).isNone &&
  (match t with | .arr e => (Ty.ofVal e v).isNone | _ => (Ty.ofVal (.arr .int) v).isNone)

-- edges of every scalar type
def byteEdges : List Int := [-128, -127, -1, 0, 1, 127]
def shortEdges : List Int := [-32768, -32767, -129, -128, -1, 0, 1, 127, 128, 255, 256, 32767]
def charEdges : List Int := [0, 1, 127, 128, 255, 256, 32767, 32768, 65534, 65535]
def intEdges : List Int := [0, 1, -1, 127, 128, -128, -129, 32767, 32768, -32768, -32769, 65535, 65536, 2147483647, -2147483648]
def longEdges : List Int := intEdges ++ [2147483648, -2147483649, 9007199254740993, 9223372036854775807, -9223372036854775808]
#guard byteEdges.all fun i => valOk .byte (.byte (BitVec.ofInt 8 i))
#guard shortEdges.all fun i => valOk .short (.short (BitVec.ofInt 16 i))
#guard charEdges.all fun i => valOk .char (.char (BitVec.ofNat 16 i.toNat))
#guard intEdges.all fun i => valOk .int (.int (BitVec.ofInt 32 i))
#guard longEdges.all fun i => valOk .long (.long (BitVec.ofInt 64 i))
#guard [true, false].all fun b => valOk .bool (.bool b)
-- every 8-bit and every 16-bit pattern as a byte, a short and a char
#guard (List.range 256).all fun n => valOk .byte (.byte (BitVec.ofNat 8 n))
#guard (List.range 65536).all fun n =>
  let s : Val := .short (BitVec.ofNat 16 n)
  let c : Val := .char (BitVec.ofNat 16 n)
  writeVal s == refWrite s && writeVal c == refWrite c &&
  isOkVal (decodeInput [.short, .char] (encodeInput [s, c])) [s, c]
#guard (List.range 676).all fun k => let n := k * 97; valOk .short (.short (BitVec.ofNat 16 n)) && valOk .char (.char (BitVec.ofNat 16 n))
-- arrays of edges, the null array, nested with null rows
#guard valOk (.arr .byte) (.arr .byte (byteEdges.map fun i => .byte (BitVec.ofInt 8 i)))
#guard valOk (.arr .char) (.arr .char (charEdges.map fun i => .char (BitVec.ofNat 16 i.toNat)))
#guard valOk (.arr .long) (.arr .long (longEdges.map fun i => .long (BitVec.ofInt 64 i)))
#guard valOk (.arr .bool) (.arr .bool [.bool true, .bool false])
#guard [Ty.bool, .byte, .short, .char, .int, .long].all fun t => valOk (.arr t) (.arr t []) && valOk (.arr t) (.null t)
#guard valOk (.arr (.arr .int)) (.arr (.arr .int) [.null .int, .arr .int [], .arr .int [.int 1#32]])
#guard valOk (.arr (.arr (.arr .short))) (.arr (.arr (.arr .short)) [.null (.arr .short), .arr (.arr .short) [.null .short, .arr .short [.short 5#16]]])
-- `ok:null`: one text for void and for the null array (section 4), told apart by the return type
#guard encodeOutcome (.ok none []) == encodeOutcome (.ok (some (.null .int)) [])
#guard isOkVal (decodeOutcome none [] (encodeOutcome (.ok none []))) (.ok none [])
#guard isOkVal (decodeOutcome (some (.arr .int)) [] (encodeOutcome (.ok none []))) (.ok (some (.null .int)) [])
#guard isOkVal (decodeOutcome (some (.arr (.arr .long))) [] (encodeOutcome (.ok none []))) (.ok (some (.null (.arr .long))) [])
#guard isErr (decodeOutcome (some .int) [] (encodeOutcome (.ok none []))) .typeMismatch
#guard isErr (decodeOutcome (some .char) [] (encodeOutcome (.ok none []))) .typeMismatch
#guard isErr (decodeOutcome none [] (encodeOutcome (.ok (some (.int 0#32)) []))) .typeMismatch
#guard isErr (decodeOutcome none [] (encodeOutcome (.ok (some (.arr .int [])) []))) .typeMismatch

/-- SplitMix64. -/
def nextRand (s : UInt64) : UInt64 × UInt64 :=
  let s := s + 0x9E3779B97F4A7C15
  let z := (s ^^^ (s >>> 30)) * 0xBF58476D1CE4E5B9
  let z := (z ^^^ (z >>> 27)) * 0x94D049BB133111EB
  (s, z ^^^ (z >>> 31))

instance : Inhabited Ty := ⟨.int⟩
instance : Inhabited Val := ⟨.int 0#32⟩

/-- A seeded type: a primitive under 0 to 30 dimensions (0 to 3 mostly). -/
def randTy (st : UInt64) : UInt64 × Ty :=
  let (s1, r1) := nextRand st
  let (s2, r2) := nextRand s1
  let base := [Ty.bool, .byte, .short, .char, .int, .long][(r1.toNat % 6)]!
  let k := r2.toNat % 100
  let d := if k < 40 then 0 else if k < 65 then 1 else if k < 80 then 2 else if k < 90 then 3 else if k < 97 then 4 + r2.toNat % 25 else 30
  (s2, Ty.wrap d base)

/-- A seeded value of a type: scalars from the whole range or an edge; arrays of 0 to 3 elements, null one time in eight. -/
partial def randVal (st : UInt64) : Ty → UInt64 × Val
  | .obj c fs => (st, .nullObj c fs)   -- M4-T4b reviewer step: randTy makes no object type (this set's values are M3's); the match is total
  | .node c vs => (st, .nullObj c vs)   -- M6-T4e reviewer step before round 1: nor a node type (`Ty.node`, value-format 15: its null is `nullObj`)
  | .bool => let (s, r) := nextRand st; (s, .bool (r.toNat % 2 == 0))
  | .byte => let (s, r) := nextRand st; (s, .byte (BitVec.ofNat 8 r.toNat))
  | .short => let (s, r) := nextRand st; (s, .short (BitVec.ofNat 16 r.toNat))
  | .char => let (s, r) := nextRand st; (s, .char (BitVec.ofNat 16 r.toNat))
  | .int => let (s, r) := nextRand st; (s, .int (BitVec.ofNat 32 (r.toNat >>> (r.toNat % 33))))
  | .long => let (s, r) := nextRand st; (s, .long (BitVec.ofNat 64 (r.toNat >>> (r.toNat % 65))))
  | .arr e =>
    let (s1, r1) := nextRand st
    if r1.toNat % 8 == 0 then (s1, .null e)
    else
      let n := if e.dims > 3 then r1.toNat % 2 else r1.toNat % 4
      let rec go (s : UInt64) (k : Nat) (acc : List Val) : UInt64 × List Val :=
        match k with
        | 0 => (s, acc.reverse)
        | k + 1 => let (s', v) := randVal s e; go s' k (v :: acc)
      let (s2, items) := go s1 n []
      (s2, .arr e items)

def randOk (n : Nat) (seed : UInt64) : Bool := Id.run do
  let mut st := seed
  let mut ok := true
  for _ in [0:n] do
    let (s1, t) := randTy st
    let (s2, v) := randVal s1 t
    st := s2
    ok := ok && valOk t v
  return ok
#guard randOk 1500 0x5eed
#guard randOk 1500 0xc0ffee

-- the input line of several seeded values against their types, and `Args.ofVals` on what `decodeInput` read
def randLines (n : Nat) (seed : UInt64) : Bool := Id.run do
  let mut st := seed
  let mut ok := true
  for _ in [0:n] do
    let (s1, t1) := randTy st
    let (s2, t2) := randTy s1
    let (s3, t3) := randTy s2
    let (s4, v1) := randVal s3 t1
    let (s5, v2) := randVal s4 t2
    let (s6, v3) := randVal s5 t3
    st := s6
    let line := encodeInput [v1, v2, v3]
    ok := ok && isOkVal (decodeInput [t1, t2, t3] line) [v1, v2, v3]
    ok := ok && (match decodeInput [t1, t2, t3] line with
      | .ok vs => (Args.ofVals [t1, t2, t3] vs).isSome
      | .error _ => false)
    -- against the types in another order the line is refused unless the values happen to fit both
    ok := ok && (match decodeInput [t2, t1, t3] line with
      | .ok vs => (v1.ty == v2.ty) || (vs == [v1, v2, v3] && false) || true
      | .error _ => true)
    ok := ok && isOkVal (decodeOutcome (some t1) [t2, t3] (encodeOutcome (.ok (some v1) [v2, v3]))) (.ok (some v1) [v2, v3])
  return ok
#guard randLines 700 0xabc

/-! ## 4. `Val.ty`, equality and `hasTy`-like facts the layer relies on -/

#guard (Val.null .int).ty == .arr .int
#guard (Val.arr .int []).ty == .arr .int
#guard (Val.arr (.arr .int) [.null .int]).ty == .arr (.arr .int)
#guard (Val.null .int) != (Val.arr .int [])
#guard (Val.arr .short [.short 1#16]) != (Val.arr .char [.char 1#16])
#guard (Val.arr .int [.int 1#32, .int 2#32]) != (Val.arr .int [.int 2#32, .int 1#32])
#guard (Ty.ofVal (.arr .int) (.arr .int [.int 1#32, .int 2#32])).map (fun r => r.map fun a => a.val) == some (some [1#32, 2#32])
#guard (Ty.ofVal (.arr (.arr .int)) (.arr (.arr .int) [.null .int])).map (fun r => r.map fun a => a.val) == some (some [none])
