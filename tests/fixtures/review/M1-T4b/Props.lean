import AchatesExec
/-!
Reviewer fixture (M1-T4b): properties of `Bridge.Json` that the vectors and the differential run do
not reach, checked against the branch's `AchatesExec`. `lake env lean Props.lean` fails on any
failing `#guard` or a `#check_failure` that succeeds.

1. The typed layer resolves exactly the parameter products a generated `Main` may write, and no
   other `BitVec` width.
2. Every predefined `JExn` class name (`Java/Exn.lean`) is a class name the format carries, so a
   `throw` of one is never turned into `fail bad-class-name`, and so is every name in a chain.
3. The writer's output is read back as the same value for every `int` and `long` at the edges and
   for pseudo-random values, and its text is the decimal text produced by repeated division.
4. `isClassName` equals the format's regular expression on every string of length at most 3 over an
   alphabet of one character per class (letter, digit, `_`, `$`, `.`, space, `/`, non-ASCII).
5. Whitespace: exactly space, tab and carriage return are insignificant, in every position of a line.
6. The 20-character rule: every canonical integer of 21 characters is `range`, and every in-range
   integer has at most 20 characters (both ends of both types, spelled by `toString`).
-/
open Bridge

/-- `r` is `.ok v`. -/
def isOkVal {α : Type} [BEq α] (r : Except ValueError α) (v : α) : Bool :=
  match r with | .ok x => x == v | .error _ => false

/-- `r` is an error with this id. -/
def isErr {α : Type} (r : Except ValueError α) (id : ErrorId) : Bool :=
  match r with | .error e => e.id == id | .ok _ => false

/-! ## 1. Instances -/

example : Params Unit := inferInstance
example : Params (JInt × Unit) := inferInstance
example : Params (JLong × Unit) := inferInstance
example : Params (Bool × Unit) := inferInstance
example : Params (JInt × JLong × Bool × Unit) := inferInstance
example : Params (Bool × Bool × Bool × Bool × Bool × Unit) := inferInstance
example : Params (BitVec 32 × BitVec 64 × Unit) := inferInstance
example : Ret Unit := inferInstance
example : Ret JInt := inferInstance
example : Ret JLong := inferInstance
example : Ret Bool := inferInstance
#check_failure (inferInstance : Params (BitVec 16 × Unit))
#check_failure (inferInstance : Params (BitVec 8 × Unit))
#check_failure (inferInstance : Params (BitVec 31 × Unit))
#check_failure (inferInstance : Params (BitVec 33 × Unit))
#check_failure (inferInstance : Params (Nat × Unit))
#check_failure (inferInstance : Params (Int × Unit))
#check_failure (inferInstance : Params (String × Unit))
#check_failure (inferInstance : Params (Unit × Unit))
#check_failure (inferInstance : Params (JInt × JLong))
#check_failure (inferInstance : Params JInt)
#check_failure (inferInstance : Params (List JInt))
#check_failure (inferInstance : Params ((JInt × JInt) × Unit))
#check_failure (inferInstance : Params (Option JInt × Unit))
#check_failure (inferInstance : Ret (BitVec 16))
#check_failure (inferInstance : Ret Nat)
#check_failure (inferInstance : Ret Int)
#check_failure (inferInstance : Ret (Option JInt))
#check_failure (inferInstance : Ret (JResult JInt))
#check_failure (inferInstance : Ret (JInt × Unit))

-- The product's types are in parameter order, and `Unit` closes the list.
#guard Params.tys (JInt × JLong × Bool × Unit) == [.int, .long, .bool]
#guard Params.tys (Bool × JInt × Unit) == [.bool, .int]
#guard Params.tys Unit == []
#guard Ret.ty Unit == none
#guard Ret.ty JInt == some .int
#guard Ret.ty JLong == some .long
#guard Ret.ty Bool == some .bool

/-! ## 2. The predefined exceptions -/

def allExn : List JExn :=
  [JExn.throwable, JExn.exception, JExn.runtimeException, JExn.nullPointerException,
   JExn.arithmeticException, JExn.indexOutOfBoundsException, JExn.arrayIndexOutOfBoundsException,
   JExn.negativeArraySizeException, JExn.arrayStoreException, JExn.illegalArgumentException,
   JExn.illegalStateException, JExn.unsupportedOperationException]

#guard allExn.length == 12
#guard allExn.all fun e => isClassName e.cls && e.supers.all isClassName
#guard allExn.all fun e =>
  encodeResult (JResult.throw e : JResult JInt) == lineStart ++ ",\"throw\":\"" ++ e.cls ++ "\"}"
-- and read back as the same class
#guard allExn.all fun e =>
  isOkVal (decodeOutcome (some .int) [] (encodeResult (JResult.throw e : JResult JInt))) (.throw e.cls)

/-! ## 3. Round trips -/

/-- Decimal text by repeated division. -/
def refDecimal (i : Int) : String :=
  if i == 0 then "0" else
  let rec go (n : Nat) (fuel : Nat) (acc : List Char) : List Char :=
    match fuel with
    | 0 => acc
    | f + 1 => if n == 0 then acc else go (n / 10) f (Char.ofNat (48 + n % 10) :: acc)
  String.ofList ((if i < 0 then ['-'] else []) ++ go i.natAbs 40 [])

def intOk (i : Int) : Bool :=
  let v : JInt := BitVec.ofInt 32 i
  writeVal (.int v) == refDecimal i &&
  isOkVal (decodeInput [.int] (encodeInput [.int v])) [.int v] &&
  isOkVal (decodeOutcome (some .int) [] (encodeOutcome (.ok (some (.int v)) []))) (.ok (some (.int v)) []) &&
  isOkVal (respond (ps := JInt × Unit) (β := JInt) (fun (a, _) => .ok a) (encodeInput [.int v]))
    (encodeOutcome (.ok (some (.int v)) []))

def longOk (i : Int) : Bool :=
  let v : JLong := BitVec.ofInt 64 i
  writeVal (.long v) == "\"" ++ refDecimal i ++ "\"" &&
  isOkVal (decodeInput [.long] (encodeInput [.long v])) [.long v] &&
  isOkVal (decodeOutcome (some .long) [] (encodeOutcome (.ok (some (.long v)) []))) (.ok (some (.long v)) []) &&
  isOkVal (respond (ps := JLong × Unit) (β := JLong) (fun (a, _) => .ok a) (encodeInput [.long v]))
    (encodeOutcome (.ok (some (.long v)) []))

def intEdges : List Int :=
  [0, 1, -1, 2, -2, 9, 10, 11, 99, 100, 101, 127, 128, -128, -129, 255, 256, 32767, 32768, -32768, -32769,
   65535, 65536, 999999999, 1000000000, 2147483647, 2147483646, -2147483648, -2147483647]
def longEdges : List Int :=
  intEdges ++ [2147483648, 2147483649, -2147483649, -2147483650, 4294967295, 4294967296,
   9007199254740991, 9007199254740992, 9007199254740993, -9007199254740992, -9007199254740993,
   999999999999999999, 1000000000000000000, 9223372036854775807, 9223372036854775806,
   -9223372036854775808, -9223372036854775807]

#guard intEdges.all intOk
#guard longEdges.all longOk
-- every power of two and its neighbours, both signs
#guard (List.range 64).all fun e => [(-2 : Int), -1, 0, 1, 2].all fun d => [(1 : Int), -1].all fun s =>
  let i := s * (2 ^ e) + d
  (!(-2147483648 ≤ i ∧ i ≤ 2147483647) || intOk i) && (!(-9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807) || longOk i)

/-- SplitMix64. -/
def nextRand (s : UInt64) : UInt64 × UInt64 :=
  let s := s + 0x9E3779B97F4A7C15
  let z := (s ^^^ (s >>> 30)) * 0xBF58476D1CE4E5B9
  let z := (z ^^^ (z >>> 27)) * 0x94D049BB133111EB
  (s, z ^^^ (z >>> 31))

def randOk (n : Nat) (seed : UInt64) : Bool := Id.run do
  let mut st := seed
  let mut ok := true
  for _ in [0:n] do
    let (s1, r1) := nextRand st
    let (s2, r2) := nextRand s1
    st := s2
    let i32 : JInt := BitVec.ofNat 32 (r1.toNat >>> (r2.toNat % 33))
    let i64 : JLong := BitVec.ofNat 64 (r1.toNat >>> (r2.toNat % 65))
    ok := ok && intOk i32.toInt && longOk i64.toInt
  return ok

#guard randOk 2000 0x5eed
#guard randOk 2000 0xc0ffee

/-! ## 4. `isClassName` against the format's grammar -/

/-- `[A-Za-z_$][A-Za-z0-9_$]*(\.[A-Za-z_$][A-Za-z0-9_$]*)*`, as a recogniser. -/
def refClassName (s : String) : Bool :=
  let start (c : Char) := ('A' ≤ c ∧ c ≤ 'Z') ∨ ('a' ≤ c ∧ c ≤ 'z') ∨ c = '_' ∨ c = '$'
  let part (c : Char) := start c ∨ ('0' ≤ c ∧ c ≤ '9')
  let rec seg : List Char → Bool  -- after a valid start: parts until a dot, then a new segment
    | [] => true
    | '.' :: c :: cs => start c && seg cs
    | '.' :: [] => false
    | c :: cs => part c && seg cs
  match s.toList with
  | [] => false
  | c :: cs => start c && seg cs

def alphabet : List Char := ['a', 'Z', '_', '$', '0', '9', '.', ' ', '/', '-', 'é', '\u0000', 'σ']
def stringsUpTo : Nat → List String
  | 0 => [""]
  | n + 1 => stringsUpTo n ++ ((stringsUpTo n).flatMap fun s => alphabet.map fun c => s.push c)

-- 13^0 + ... + 13^3 = 2380 strings (with duplicates from the recursion, harmless)
#guard (stringsUpTo 3).all fun s => isClassName s == refClassName s
#guard (stringsUpTo 3).any fun s => isClassName s
#guard ["a.b.c.d", "a1.b2.c3", "$._.a", "java.lang.ArithmeticException", "A"].all refClassName
#guard ["a..b", ".", "a.", ".a", "1", "a.1", "", "a/b", "a b", "a\nb"].all fun s => !refClassName s

/-! ## 5. Whitespace -/

def wsLine (c : Char) : List String :=
  let s := String.singleton c
  [s ++ "{\"v\":\"achates-value/0.1\",\"args\":[1]}", "{\"v\":\"achates-value/0.1\",\"args\":[1]}" ++ s,
   "{" ++ s ++ "\"v\":\"achates-value/0.1\",\"args\":[1]}", "{\"v\"" ++ s ++ ":\"achates-value/0.1\",\"args\":[1]}",
   "{\"v\":" ++ s ++ "\"achates-value/0.1\",\"args\":[1]}", "{\"v\":\"achates-value/0.1\"" ++ s ++ ",\"args\":[1]}",
   "{\"v\":\"achates-value/0.1\"," ++ s ++ "\"args\":[1]}", "{\"v\":\"achates-value/0.1\",\"args\":" ++ s ++ "[1]}",
   "{\"v\":\"achates-value/0.1\",\"args\":[" ++ s ++ "1]}", "{\"v\":\"achates-value/0.1\",\"args\":[1" ++ s ++ "]}",
   "{\"v\":\"achates-value/0.1\",\"args\":[1]" ++ s ++ "}"]

def isOk (line : String) : Bool := isOkVal (decodeInput [.int] line) [.int 1]
def isSyntax (line : String) : Bool := isErr (decodeInput [.int] line) .syntaxError

#guard [' ', '\t', '\r'].all fun c => (wsLine c).all isOk
-- every other character below 0x21, DEL, and the Unicode spaces are not whitespace anywhere
#guard ((List.range 0x21).filter (fun n => n != 0x20 && n != 0x09 && n != 0x0d)).all fun n =>
  (wsLine (Char.ofNat n)).all isSyntax
#guard [0x7f, 0x85, 0xa0, 0x1680, 0x2000, 0x2028, 0x2029, 0x202f, 0x205f, 0x3000, 0xfeff, 0xfffd].all fun n =>
  (wsLine (Char.ofNat n)).all isSyntax

/-! ## 6. The 20-character rule -/

#guard maxIntegerChars == 20
#guard (toString (2147483647 : Int)).length ≤ 20 && (toString (-2147483648 : Int)).length ≤ 20
#guard (toString (9223372036854775807 : Int)).length ≤ 20 && (toString (-9223372036854775808 : Int)).length == 20
-- the smallest 21-character canonical integers are out of range
#guard isErr (decodeInput [.long] "{\"v\":\"achates-value/0.1\",\"args\":[\"100000000000000000000\"]}") .range
#guard isErr (decodeInput [.long] "{\"v\":\"achates-value/0.1\",\"args\":[\"-10000000000000000000\"]}") .range
-- 19 digits with a sign are converted (in or out of range by value, not by length)
#guard isOkVal (decodeInput [.long] "{\"v\":\"achates-value/0.1\",\"args\":[\"-9223372036854775808\"]}")
  [.long (BitVec.ofInt 64 (-9223372036854775808))]
#guard isErr (decodeInput [.long] "{\"v\":\"achates-value/0.1\",\"args\":[\"-9223372036854775809\"]}") .range
-- the same for `int`: 10 and 11 characters are converted, the value decides
#guard isErr (decodeInput [.int] "{\"v\":\"achates-value/0.1\",\"args\":[-2147483649]}") .range
#guard isOkVal (decodeInput [.int] "{\"v\":\"achates-value/0.1\",\"args\":[-2147483648]}")
  [.int (BitVec.ofInt 32 (-2147483648))]
-- a non-canonical 21-character text is `number-format` (the length rule comes after the canonical test)
#guard isErr (decodeInput [.long] "{\"v\":\"achates-value/0.1\",\"args\":[\"000000000000000000001\"]}") .numberFormat
#guard isErr (decodeInput [.int] "{\"v\":\"achates-value/0.1\",\"args\":[100000000000000000000.0]}") .numberFormat
