import Lean
import AchatesExec

/-!
# The Lean side of the conformance harness (M1-T5b)

A native executable, built by `lake build conformance` and run by `achates conformance`
(`docs/conformance-format.md`, PLAN §9.2). It applies one `AchatesExec` definition to each input line
and writes the outcome, in the value format of `docs/value-format.md` through `Bridge/Json.lean`.

    conformance run <op> <descriptor>   read input lines from stdin, write one outcome line each
    conformance ops                     print `<op> <descriptor>` for every operation, one per line
    conformance vectors <file>          round-trip a vector file (`tests/values/achates-value-0.1.ndjson`)

**run.** `<descriptor>` is the string of the parameter descriptors that the harness expects for `<op>`
(`II` for `iadd`): the executable refuses the call, exit code 2, when its own table says otherwise, so a
table that drifts on either side is an error and not a silent mismatch. An operation's parameters are its
operands and then its immediate, as an `int`: `iinc` is `II` (the local's value, the delta), and is
`Java.iadd` (`docs/naming.md`, "Operations without a definition of their own"). Every line is read with
`Bridge.decodeInput`, so a line that is not a line of the format is an error (exit 1, the line number on
stderr), never an outcome. One output line is written and flushed per input line, so the harness sees
progress and can enforce its per-call timeout.

**vectors.** The file is read with `Lean.Json`, never with the reader under test. A valid line must be
written back as its `canonical` text (or as itself); an invalid line must be refused with exactly its
`error` id; an `unsupported-type` vector fails while the signature is read. One line is printed per
failure and a last line says how many vectors were read; exit 1 when any failed.

**Arrays and narrow types (M3-T7).** The bridge of `AchatesExec` reads `Z`, `I` and `J` only (M3-T16b adds the rest),
so the operations of M3 have a small reader and writer of their own below (`Wire`: the descriptors `Z B S C I J` and
arrays of them, in the lines of `docs/value-format.md` sections 3 and 4). It reads with the bridge's strict JSON reader
and its integer rules, and checks every range, and it writes the canonical text of the format; what it does not do is
anything the harness's lines never hold (a post-state). When M3-T16b has merged this section can go.

This file is not part of `AchatesExec`: it may import `Lean`, and it is untrusted code whose job is to
make the JVM's results and the library's comparable.
-/

open Bridge

namespace Conformance

/-- An `int` result. -/
def okInt (v : JInt) : Outcome := .ok (some (.int v)) []
/-- A `long` result. -/
def okLong (v : JLong) : Outcome := .ok (some (.long v)) []
/-- A `boolean` result. -/
def okBool (v : Bool) : Outcome := .ok (some (.bool v)) []

/-- An operation: its name, its parameter types and the function from decoded arguments to an outcome. -/
structure Op where
  name : String
  params : List Ty
  run : List Val → Option Outcome

def unI (f : JInt → Outcome) : List Val → Option Outcome
  | [.int a] => some (f a)
  | _ => none

def binI (f : JInt → JInt → Outcome) : List Val → Option Outcome
  | [.int a, .int b] => some (f a b)
  | _ => none

def unL (f : JLong → Outcome) : List Val → Option Outcome
  | [.long a] => some (f a)
  | _ => none

def binL (f : JLong → JLong → Outcome) : List Val → Option Outcome
  | [.long a, .long b] => some (f a b)
  | _ => none

def shiftL (f : JLong → JInt → Outcome) : List Val → Option Outcome
  | [.long a, .int b] => some (f a b)
  | _ => none

/-- The outcome of a modeled call, in the format's terms. -/
def ofInt : JResult JInt → Outcome := Outcome.ofResult
def ofLong : JResult JLong → Outcome := Outcome.ofResult

/-- Every operation of `docs/conformance-format.md` section 3, mapped to its `AchatesExec` definition
by `docs/naming.md`. -/
def ops : List Op := [
  ⟨"iadd", [.int, .int], binI fun a b => okInt (Java.iadd a b)⟩,
  ⟨"isub", [.int, .int], binI fun a b => okInt (Java.isub a b)⟩,
  ⟨"imul", [.int, .int], binI fun a b => okInt (Java.imul a b)⟩,
  ⟨"idiv", [.int, .int], binI fun a b => ofInt (Java.idiv a b)⟩,
  ⟨"irem", [.int, .int], binI fun a b => ofInt (Java.irem a b)⟩,
  ⟨"iand", [.int, .int], binI fun a b => okInt (Java.iand a b)⟩,
  ⟨"ior", [.int, .int], binI fun a b => okInt (Java.ior a b)⟩,
  ⟨"ixor", [.int, .int], binI fun a b => okInt (Java.ixor a b)⟩,
  ⟨"ishl", [.int, .int], binI fun a b => okInt (Java.ishl a b)⟩,
  ⟨"ishr", [.int, .int], binI fun a b => okInt (Java.ishr a b)⟩,
  ⟨"iushr", [.int, .int], binI fun a b => okInt (Java.iushr a b)⟩,
  ⟨"ineg", [.int], unI fun a => okInt (Java.ineg a)⟩,
  ⟨"ladd", [.long, .long], binL fun a b => okLong (Java.ladd a b)⟩,
  ⟨"lsub", [.long, .long], binL fun a b => okLong (Java.lsub a b)⟩,
  ⟨"lmul", [.long, .long], binL fun a b => okLong (Java.lmul a b)⟩,
  ⟨"ldiv", [.long, .long], binL fun a b => ofLong (Java.ldiv a b)⟩,
  ⟨"lrem", [.long, .long], binL fun a b => ofLong (Java.lrem a b)⟩,
  ⟨"land", [.long, .long], binL fun a b => okLong (Java.land a b)⟩,
  ⟨"lor", [.long, .long], binL fun a b => okLong (Java.lor a b)⟩,
  ⟨"lxor", [.long, .long], binL fun a b => okLong (Java.lxor a b)⟩,
  ⟨"lneg", [.long], unL fun a => okLong (Java.lneg a)⟩,
  ⟨"lshl", [.long, .int], shiftL fun a b => okLong (Java.lshl a b)⟩,
  ⟨"lshr", [.long, .int], shiftL fun a b => okLong (Java.lshr a b)⟩,
  ⟨"lushr", [.long, .int], shiftL fun a b => okLong (Java.lushr a b)⟩,
  ⟨"i2l", [.int], unI fun a => okLong (Java.i2l a)⟩,
  ⟨"l2i", [.long], unL fun a => okInt (Java.l2i a)⟩,
  -- the immediate is the second parameter; `iinc` is `Java.iadd` with the delta (docs/naming.md)
  ⟨"iinc", [.int, .int], binI fun a c => okInt (Java.iadd a c)⟩,
  ⟨"ofBool", [.bool], fun
    | [.bool a] => some (okInt (Java.ofBool a))
    | _ => none⟩,
  ⟨"toBool", [.int], unI fun a => okBool (Java.toBool a)⟩,
  -- M2 (docs/naming.md, "Comparisons"): `lcmp` is an `int`, a condition is `true` when the JVM takes the jump
  ⟨"lcmp", [.long, .long], binL fun a b => okInt (Java.lcmp a b)⟩,
  ⟨"icmpeq", [.int, .int], binI fun a b => okBool (Java.icmpeq a b)⟩,
  ⟨"icmpne", [.int, .int], binI fun a b => okBool (Java.icmpne a b)⟩,
  ⟨"icmplt", [.int, .int], binI fun a b => okBool (Java.icmplt a b)⟩,
  ⟨"icmpge", [.int, .int], binI fun a b => okBool (Java.icmpge a b)⟩,
  ⟨"icmpgt", [.int, .int], binI fun a b => okBool (Java.icmpgt a b)⟩,
  ⟨"icmple", [.int, .int], binI fun a b => okBool (Java.icmple a b)⟩ ]


/-! ## Arrays and narrow types (M3-T7) -/

namespace Wire

/-- The type of a value of M3's operations, by descriptor. -/
inductive WTy where
  | z | b | s | c | i | j
  | arr (e : WTy)

/-- One type from a descriptor, and what is left of it. -/
def parseTy : Nat → List Char → Option (WTy × List Char)
  | 0, _ => none
  | n + 1, '[' :: cs => (parseTy n cs).map fun (t, r) => (.arr t, r)
  | _ + 1, 'Z' :: cs => some (.z, cs)
  | _ + 1, 'B' :: cs => some (.b, cs)
  | _ + 1, 'S' :: cs => some (.s, cs)
  | _ + 1, 'C' :: cs => some (.c, cs)
  | _ + 1, 'I' :: cs => some (.i, cs)
  | _ + 1, 'J' :: cs => some (.j, cs)
  | _, _ => none

/-- The types of a string of descriptors (`"[III"`). -/
def parseTys (s : String) : Option (List WTy) :=
  let rec go (fuel : Nat) (cs : List Char) (acc : List WTy) : Option (List WTy) :=
    match fuel, cs with
    | _, [] => some acc.reverse
    | 0, _ => none
    | fuel + 1, cs => match parseTy 40 cs with
      | some (t, rest) => go fuel rest (t :: acc)
      | none => none
  go (s.length + 1) s.toList []

/-- A value as the line holds it: an integer of any width, a boolean, an array, or `null`. -/
inductive D where
  | bool (b : Bool)
  | num (v : Int)
  | arr (xs : List D)
  | null

/-- The range of an integer type. -/
def range : WTy → Option (Int × Int)
  | .b => some (-128, 127)
  | .s => some (-32768, 32767)
  | .c => some (0, 65535)
  | .i => some (-2147483648, 2147483647)
  | .j => some (-9223372036854775808, 9223372036854775807)
  | _ => none

/-- An integer in its canonical spelling, inside the range of its type (`number-format`, `range`). -/
def readInteger (ty : WTy) (where_ text : String) : Except ValueError D :=
  match range ty with
  | none => mismatch where_ "an integer type"
  | some (lo, hi) =>
    if !isCanonicalInteger text then
      fail .numberFormat (where_ ++ ": " ++ text ++ " is not a canonical integer")
    else if maxIntegerChars < text.length then fail .range (where_ ++ ": " ++ text ++ " is outside its type")
    else
      let v := integerOfCanonical text
      if lo ≤ v ∧ v ≤ hi then .ok (.num v) else fail .range (where_ ++ ": " ++ text ++ " is outside its type")

/-- A JSON value read against a type (docs/value-format.md sections 3 and 4). -/
def readD (ty : WTy) (where_ : String) (node : Json.Node) : Except ValueError D :=
  match ty with
  | .arr e =>
    match node with
    | .null => .ok .null
    | .arr items => do
      let xs ← items.mapM (fun item => readD e where_ item)
      pure (.arr xs)
    | _ => mismatch where_ "an array or null"
  | .z =>
    match node with
    | .bool b => .ok (.bool b)
    | _ => mismatch where_ "true or false"
  | .j =>
    match node with
    | .str text => readInteger .j where_ text
    | _ => mismatch where_ "a decimal string"
  | t =>
    match node with
    | .num text => readInteger t where_ text
    | _ => mismatch where_ "a JSON integer"

/-- An input line against the parameter types. -/
def decode (params : List WTy) (line : String) : Except ValueError (List D) := do
  let members ← parseObject line
  checkVersion members
  checkMembers members ["v", "args"]
  match members.lookup "args" with
  | none => fail .missingMember "args"
  | some (.arr items) =>
    if items.length != params.length then fail .arity "args and the signature differ in length"
    else (params.zip items).mapM fun (t, n) => readD t "args" n
  | some _ => fail .typeMismatch "args is not an array"

/-! The Lean values of the decoded ones. -/

def toBits (w : Nat) : D → Option (BitVec w)
  | .num v => some (BitVec.ofInt w v)
  | _ => none

def toFlag : D → Option Bool
  | .bool b => some b
  | _ => none

/-- An array reference: `null` is `none`; D4's bound on the length is the same test that the reader's range gives. -/
def toRef {α : Type} (f : D → Option α) : D → Option (JArrayRef α)
  | .null => some none
  | .arr xs => do
    let l ← xs.mapM f
    if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else none
  | _ => none

def toI : D → Option JInt := toBits 32
def toJ : D → Option JLong := toBits 64
def toB : D → Option JByte := toBits 8
def toS : D → Option JShort := toBits 16
def toC : D → Option JChar := toBits 16

/-! The text of the Lean values, canonical (docs/value-format.md sections 3 and 4). -/

def encInt (v : JInt) : String := toString v.toInt
def encLong (v : JLong) : String := "\"" ++ toString v.toInt ++ "\""
def encByte (v : JByte) : String := toString v.toInt
def encShort (v : JShort) : String := toString v.toInt
def encChar (v : JChar) : String := toString v.toNat
def encFlag (b : Bool) : String := if b then "true" else "false"

def encArr {α : Type} (f : α → String) : JArrayRef α → String
  | none => "null"
  | some a => "[" ++ ",".intercalate (a.val.map f) ++ "]"

/-- The output line of a normal return of the value with this text. -/
def okLine (value : String) : String := lineStart ++ ",\"ok\":" ++ value ++ ",\"post\":[]}"

/-- The output line of a modeled call. -/
def showR {α : Type} (enc : α → String) : JResult α → String
  | .ok a => okLine (enc a)
  | .throw e => encodeOutcome (.throw e.cls)
  | .div => encodeOutcome .div

/-- An operation of M3: its name, its parameter descriptors, and the function from decoded arguments to the output line. -/
structure WOp where
  name : String
  desc : String
  run : List D → Option String

/-- The run function of an operation with one operand. -/
def unary {α : Type} (cv : D → Option α) (f : α → String) : List D → Option String
  | [a] => do pure (f (← cv a))
  | _ => none

/-- `<x>aload`: the array and the index. -/
def load {α β : Type} (cv : D → Option α) (f : JArrayRef α → JInt → JResult β) (enc : β → String) : List D → Option String
  | [a, i] => do pure (showR enc (f (← toRef cv a) (← toI i)))
  | _ => none

/-- `<x>astore`: the array, the index and the value; the result is the array that was written. -/
def store {α γ : Type} (cv : D → Option α) (cvv : D → Option γ) (f : JArrayRef α → JInt → γ → JResult (JArray α))
    (enc : α → String) : List D → Option String
  | [a, i, v] => do pure (showR (fun r => encArr enc (some r)) (f (← toRef cv a) (← toI i) (← cvv v)))
  | _ => none

/-- `newarray<T>`: the count. -/
def newarr {α : Type} (f : JInt → JResult (JArray α)) (enc : α → String) : List D → Option String :=
  unary toI fun n => showR (fun r => encArr enc (some r)) (f n)

/-- `multianewarray<T>` over two dimensions: `f` is the library's operation, for any list of counts. -/
def multi2 {α : Type} (f : (n : JInt) → (rest : List JInt) → JResult (JArray (JArrayRefN α rest.length)))
    (enc : α → String) : List D → Option String
  | [n, m] => do
    let r : JResult (JArray (JArrayRef α)) := f (← toI n) [← toI m]
    pure (showR (fun r => encArr (encArr enc) (some r)) r)
  | _ => none

/-- `multianewarray<T>` over three dimensions. -/
def multi3 {α : Type} (f : (n : JInt) → (rest : List JInt) → JResult (JArray (JArrayRefN α rest.length)))
    (enc : α → String) : List D → Option String
  | [n, m, k] => do
    let r : JResult (JArray (JArrayRef (JArrayRef α))) := f (← toI n) [← toI m, ← toI k]
    pure (showR (fun r => encArr (encArr (encArr enc)) (some r)) r)
  | _ => none

/-- A fixed conformance holder; the case's boolean selects `some` or `none`. -/
structure FieldBox (α : Type) where
  value : α

def fieldLoad {α : Type} (cv : D → Option α)
    (get : Option (FieldBox α) → (FieldBox α → α) → JResult JInt) : List D → Option String
  | [p, a] => do
    let present ← toFlag p
    let box : FieldBox α := ⟨← cv a⟩
    pure (showR encInt (get (if present then some box else none) FieldBox.value))
  | _ => none

/-- A store's result is read back with the matching runtime load, without narrowing on the runner's side. -/
def fieldStore {α : Type} (cv : D → Option α)
    (put : Option (FieldBox α) → (FieldBox α → α → FieldBox α) → JInt → JResult (FieldBox α))
    (get : Option (FieldBox α) → (FieldBox α → α) → JResult JInt) : List D → Option String
  | [p, a, v] => do
    let present ← toFlag p
    let box : FieldBox α := ⟨← cv a⟩
    let value ← toI v
    let result := do
      let written ← put (if present then some box else none) (fun c x => { c with value := x }) value
      get (some written) FieldBox.value
    pure (showR encInt result)
  | _ => none

/-- Every operation of `docs/conformance-format.md` section 3 that is new in M3 or M4, mapped to its `AchatesExec` definition by
`docs/naming.md`. One entry per line, as in `ops`, so that `achates affected` sees which definitions each one mentions. -/
def wops : List WOp := [
  ⟨"getfield", "ZI", fieldLoad toI Java.getfield⟩,
  ⟨"getfieldZ", "ZZ", fieldLoad toFlag Java.getfieldZ⟩,
  ⟨"getfieldB", "ZB", fieldLoad toB Java.getfieldB⟩,
  ⟨"getfieldS", "ZS", fieldLoad toS Java.getfieldS⟩,
  ⟨"getfieldC", "ZC", fieldLoad toC Java.getfieldC⟩,
  ⟨"putfield", "ZII", fieldStore toI Java.putfield Java.getfield⟩,
  ⟨"putfieldZ", "ZZI", fieldStore toFlag Java.putfieldZ Java.getfieldZ⟩,
  ⟨"putfieldB", "ZBI", fieldStore toB Java.putfieldB Java.getfieldB⟩,
  ⟨"putfieldS", "ZSI", fieldStore toS Java.putfieldS Java.getfieldS⟩,
  ⟨"putfieldC", "ZCI", fieldStore toC Java.putfieldC Java.getfieldC⟩,
  ⟨"i2b", "I", unary toI fun a => okLine (encInt (Java.i2b a))⟩,
  ⟨"i2s", "I", unary toI fun a => okLine (encInt (Java.i2s a))⟩,
  ⟨"i2c", "I", unary toI fun a => okLine (encInt (Java.i2c a))⟩,
  ⟨"ofByte", "B", unary toB fun a => okLine (encInt (Java.ofByte a))⟩,
  ⟨"ofShort", "S", unary toS fun a => okLine (encInt (Java.ofShort a))⟩,
  ⟨"ofChar", "C", unary toC fun a => okLine (encInt (Java.ofChar a))⟩,
  ⟨"toByte", "I", unary toI fun a => okLine (encByte (Java.toByte a))⟩,
  ⟨"toShort", "I", unary toI fun a => okLine (encShort (Java.toShort a))⟩,
  ⟨"toChar", "I", unary toI fun a => okLine (encChar (Java.toChar a))⟩,
  -- loads, by the element type's letter (`z` is a `boolean[]`: the JVM's one baload, docs/naming.md)
  ⟨"iaload", "[II", load toI Java.iaload encInt⟩,
  ⟨"laload", "[JI", load toJ Java.laload encLong⟩,
  ⟨"baload", "[BI", load toB Java.baload encInt⟩,
  ⟨"zaload", "[ZI", load toFlag Java.zaload encInt⟩,
  ⟨"caload", "[CI", load toC Java.caload encInt⟩,
  ⟨"saload", "[SI", load toS Java.saload encInt⟩,
  ⟨"aaload", "[[II", load (toRef toI) (Java.aaload (α := JInt)) (encArr encInt)⟩,
  -- stores
  ⟨"iastore", "[III", store toI toI Java.iastore encInt⟩,
  ⟨"lastore", "[JIJ", store toJ toJ Java.lastore encLong⟩,
  ⟨"bastore", "[BII", store toB toI Java.bastore encByte⟩,
  ⟨"zastore", "[ZII", store toFlag toI Java.zastore encFlag⟩,
  ⟨"castore", "[CII", store toC toI Java.castore encChar⟩,
  ⟨"sastore", "[SII", store toS toI Java.sastore encShort⟩,
  ⟨"aastore", "[[II[I", store (toRef toI) (toRef toI) (Java.aastore (α := JInt)) (encArr encInt)⟩,
  ⟨"arraylength", "[I", fun
    | [a] => do pure (showR encInt (Java.arraylength (← toRef toI a)))
    | _ => none⟩,
  ⟨"isnull", "[I", unary (toRef toI) fun a => okLine (encFlag (Java.isnull a))⟩,
  ⟨"notnull", "[I", unary (toRef toI) fun a => okLine (encFlag (Java.notnull a))⟩,
  -- allocation
  ⟨"newarrayZ", "I", newarr Java.newarrayZ encFlag⟩,
  ⟨"newarrayB", "I", newarr Java.newarrayB encByte⟩,
  ⟨"newarrayC", "I", newarr Java.newarrayC encChar⟩,
  ⟨"newarrayS", "I", newarr Java.newarrayS encShort⟩,
  ⟨"newarrayI", "I", newarr Java.newarrayI encInt⟩,
  ⟨"newarrayJ", "I", newarr Java.newarrayJ encLong⟩,
  ⟨"multianewarrayZ", "II", multi2 Java.multianewarrayZ encFlag⟩,
  ⟨"multianewarrayB", "II", multi2 Java.multianewarrayB encByte⟩,
  ⟨"multianewarrayC", "II", multi2 Java.multianewarrayC encChar⟩,
  ⟨"multianewarrayS", "II", multi2 Java.multianewarrayS encShort⟩,
  ⟨"multianewarrayI", "II", multi2 Java.multianewarrayI encInt⟩,
  ⟨"multianewarrayJ", "II", multi2 Java.multianewarrayJ encLong⟩,
  ⟨"multianewarrayZ3", "III", multi3 Java.multianewarrayZ encFlag⟩,
  ⟨"multianewarrayB3", "III", multi3 Java.multianewarrayB encByte⟩,
  ⟨"multianewarrayC3", "III", multi3 Java.multianewarrayC encChar⟩,
  ⟨"multianewarrayS3", "III", multi3 Java.multianewarrayS encShort⟩,
  ⟨"multianewarrayI3", "III", multi3 Java.multianewarrayI encInt⟩,
  ⟨"multianewarrayJ3", "III", multi3 Java.multianewarrayJ encLong⟩ ]


/-- A binary modeled call; conversions only marshal the input values. -/
def binary {α β : Type} (ca : D → Option α) (cb : D → Option β) (f : α → β → String) : List D → Option String
  | [a, b] => do pure (f (← ca a) (← cb b))
  | _ => none

/-- The last flag selects the source as the destination, modeling one JVM identity. -/
def arraycopy {α : Type} (cv : D → Option α) (enc : α → String) : List D → Option String
  | [a, p, b, q, n, alias] => do
    let src ← toRef cv a
    let dst ← toRef cv b
    let same ← toFlag alias
    pure (showR (encArr enc) (Jdk.System.arraycopy src (← toI p) (if same then src else dst) (← toI q) (← toI n)))
  | _ => none

/-- The 34 M5 operations and fourteen M6 unsigned operations (docs/naming.md, external rows). -/
def jdkops : List WOp := [
  ⟨"jdk_math_abs_i", "I", unary toI fun a => showR encInt (Jdk.Math.abs_i a)⟩,
  ⟨"jdk_math_min_i", "II", binary toI toI fun a b => showR encInt (Jdk.Math.min_i a b)⟩,
  ⟨"jdk_math_max_i", "II", binary toI toI fun a b => showR encInt (Jdk.Math.max_i a b)⟩,
  ⟨"jdk_math_abs_j", "J", unary toJ fun a => showR encLong (Jdk.Math.abs_j a)⟩,
  ⟨"jdk_math_min_j", "JJ", binary toJ toJ fun a b => showR encLong (Jdk.Math.min_j a b)⟩,
  ⟨"jdk_math_max_j", "JJ", binary toJ toJ fun a b => showR encLong (Jdk.Math.max_j a b)⟩,
  ⟨"jdk_integer_nlz", "I", unary toI fun a => showR encInt (Jdk.Integer.numberOfLeadingZeros a)⟩,
  ⟨"jdk_integer_ntz", "I", unary toI fun a => showR encInt (Jdk.Integer.numberOfTrailingZeros a)⟩,
  ⟨"jdk_integer_bitcount", "I", unary toI fun a => showR encInt (Jdk.Integer.bitCount a)⟩,
  ⟨"jdk_integer_rotl", "II", binary toI toI fun a b => showR encInt (Jdk.Integer.rotateLeft a b)⟩,
  ⟨"jdk_integer_rotr", "II", binary toI toI fun a b => showR encInt (Jdk.Integer.rotateRight a b)⟩,
  ⟨"jdk_long_nlz", "J", unary toJ fun a => showR encInt (Jdk.Long.numberOfLeadingZeros a)⟩,
  ⟨"jdk_long_ntz", "J", unary toJ fun a => showR encInt (Jdk.Long.numberOfTrailingZeros a)⟩,
  ⟨"jdk_long_bitcount", "J", unary toJ fun a => showR encInt (Jdk.Long.bitCount a)⟩,
  ⟨"jdk_long_rotl", "JI", binary toJ toI fun a b => showR encLong (Jdk.Long.rotateLeft a b)⟩,
  ⟨"jdk_long_rotr", "JI", binary toJ toI fun a b => showR encLong (Jdk.Long.rotateRight a b)⟩,
  ⟨"jdk_arraycopy_i", "[II[IIIZ", arraycopy toI encInt⟩,
  ⟨"jdk_arrays_fill_i", "[II", binary (toRef toI) toI fun a b => showR (encArr encInt) (Jdk.Arrays.fill_i a b)⟩,
  ⟨"jdk_arrays_copyof_i", "[II", binary (toRef toI) toI fun a b => showR (encArr encInt) (Jdk.Arrays.copyOf_i a b)⟩,
  ⟨"jdk_arraycopy_j", "[JI[JIIZ", arraycopy toJ encLong⟩,
  ⟨"jdk_arrays_fill_j", "[JJ", binary (toRef toJ) toJ fun a b => showR (encArr encLong) (Jdk.Arrays.fill_j a b)⟩,
  ⟨"jdk_arrays_copyof_j", "[JI", binary (toRef toJ) toI fun a b => showR (encArr encLong) (Jdk.Arrays.copyOf_j a b)⟩,
  ⟨"jdk_arraycopy_b", "[BI[BIIZ", arraycopy toB encByte⟩,
  ⟨"jdk_arrays_fill_b", "[BB", binary (toRef toB) toB fun a b => showR (encArr encByte) (Jdk.Arrays.fill_b a b)⟩,
  ⟨"jdk_arrays_copyof_b", "[BI", binary (toRef toB) toI fun a b => showR (encArr encByte) (Jdk.Arrays.copyOf_b a b)⟩,
  ⟨"jdk_arraycopy_s", "[SI[SIIZ", arraycopy toS encShort⟩,
  ⟨"jdk_arrays_fill_s", "[SS", binary (toRef toS) toS fun a b => showR (encArr encShort) (Jdk.Arrays.fill_s a b)⟩,
  ⟨"jdk_arrays_copyof_s", "[SI", binary (toRef toS) toI fun a b => showR (encArr encShort) (Jdk.Arrays.copyOf_s a b)⟩,
  ⟨"jdk_arraycopy_c", "[CI[CIIZ", arraycopy toC encChar⟩,
  ⟨"jdk_arrays_fill_c", "[CC", binary (toRef toC) toC fun a b => showR (encArr encChar) (Jdk.Arrays.fill_c a b)⟩,
  ⟨"jdk_arrays_copyof_c", "[CI", binary (toRef toC) toI fun a b => showR (encArr encChar) (Jdk.Arrays.copyOf_c a b)⟩,
  ⟨"jdk_arraycopy_z", "[ZI[ZIIZ", arraycopy toFlag encFlag⟩,
  ⟨"jdk_arrays_fill_z", "[ZZ", binary (toRef toFlag) toFlag fun a b => showR (encArr encFlag) (Jdk.Arrays.fill_z a b)⟩,
  ⟨"jdk_arrays_copyof_z", "[ZI", binary (toRef toFlag) toI fun a b => showR (encArr encFlag) (Jdk.Arrays.copyOf_z a b)⟩,
  -- M6: the seven J rows
  ⟨"jdk_integer_divide_unsigned", "II", binary toI toI fun a b => showR encInt (Jdk.Integer.divideUnsigned a b)⟩,
  ⟨"jdk_integer_remainder_unsigned", "II", binary toI toI fun a b => showR encInt (Jdk.Integer.remainderUnsigned a b)⟩,
  ⟨"jdk_integer_compare_unsigned", "II", binary toI toI fun a b => showR encInt (Jdk.Integer.compareUnsigned a b)⟩,
  ⟨"jdk_integer_to_unsigned_long", "I", unary toI fun a => showR encLong (Jdk.Integer.toUnsignedLong a)⟩,
  ⟨"jdk_long_divide_unsigned", "JJ", binary toJ toJ fun a b => showR encLong (Jdk.Long.divideUnsigned a b)⟩,
  ⟨"jdk_long_remainder_unsigned", "JJ", binary toJ toJ fun a b => showR encLong (Jdk.Long.remainderUnsigned a b)⟩,
  ⟨"jdk_long_compare_unsigned", "JJ", binary toJ toJ fun a b => showR encInt (Jdk.Long.compareUnsigned a b)⟩,
  -- M6: the seven K rows modeled by M6-T2b; no row is deferred to M6-T2f
  ⟨"kotlin_uint_constructor", "I", unary toI fun a => showR encInt (Jdk.Kotlin.uintConstructor a)⟩,
  ⟨"kotlin_ulong_constructor", "J", unary toJ fun a => showR encLong (Jdk.Kotlin.ulongConstructor a)⟩,
  ⟨"kotlin_ubyte_constructor", "B", unary toB fun a => showR encByte (Jdk.Kotlin.ubyteConstructor a)⟩,
  ⟨"kotlin_ushort_constructor", "S", unary toS fun a => showR encShort (Jdk.Kotlin.ushortConstructor a)⟩,
  ⟨"kotlin_intrinsics_compare_i", "II", binary toI toI fun a b => showR encInt (Jdk.Kotlin.compare_i a b)⟩,
  ⟨"kotlin_uint_compare", "II", binary toI toI fun a b => showR encInt (Jdk.Kotlin.uintCompare a b)⟩,
  ⟨"kotlin_ulong_compare", "JJ", binary toJ toJ fun a b => showR encInt (Jdk.Kotlin.ulongCompare a b)⟩ ]

end Wire

def descriptors (tys : List Ty) : String := String.ofList (tys.map Ty.descriptor)

/-- Read lines from stdin until the end of input; a trailing `\n` is removed from each. -/
partial def loop (op : Op) (stdin : IO.FS.Stream) (out : IO.FS.Stream) (n : Nat) : IO UInt32 := do
  let raw ← stdin.getLine
  if raw.isEmpty then
    return 0
  let line := if raw.endsWith "\n" then (raw.dropEnd 1).toString else raw
  match decodeInput op.params line with
  | .error e =>
    IO.eprintln s!"conformance: line {n}: {e.message}"
    return 1
  | .ok args =>
    match op.run args with
    | none =>
      IO.eprintln s!"conformance: line {n}: internal: the decoded values do not fit {op.name}"
      return 1
    | some o =>
      out.putStr (encodeOutcome o ++ "\n")
      out.flush
      loop op stdin out (n + 1)

/-- `loop` for an operation of M3: the same protocol, the lines read by `Wire.decode`. -/
partial def loopW (op : Wire.WOp) (params : List Wire.WTy) (stdin : IO.FS.Stream) (out : IO.FS.Stream) (n : Nat) : IO UInt32 := do
  let raw ← stdin.getLine
  if raw.isEmpty then
    return 0
  let line := if raw.endsWith "\n" then (raw.dropEnd 1).toString else raw
  match Wire.decode params line with
  | .error e =>
    IO.eprintln s!"conformance: line {n}: {e.message}"
    return 1
  | .ok args =>
    match op.run args with
    | none =>
      IO.eprintln s!"conformance: line {n}: internal: the decoded values do not fit {op.name}"
      return 1
    | some text =>
      out.putStr (text ++ "\n")
      out.flush
      loopW op params stdin out (n + 1)

def run (name desc : String) : IO UInt32 := do
  match ops.find? (·.name == name) with
  | some op =>
    if descriptors op.params != desc then
      IO.eprintln s!"conformance: {name} takes ({descriptors op.params}) here and ({desc}) in the harness"
      return 2
    loop op (← IO.getStdin) (← IO.getStdout) 1
  | none =>
    match (Wire.wops ++ Wire.jdkops).find? (·.name == name) with
    | none =>
      IO.eprintln s!"conformance: no operation {name}"
      return 2
    | some op =>
      if op.desc != desc then
        IO.eprintln s!"conformance: {name} takes ({op.desc}) here and ({desc}) in the harness"
        return 2
      match Wire.parseTys desc with
      | none =>
        IO.eprintln s!"conformance: {name}: the descriptors ({desc}) are not types"
        return 2
      | some params => loopW op params (← IO.getStdin) (← IO.getStdout) 1

/-! ## The value vectors -/

/-- `(IJZ)J` as the parameter types and the return type (`none` for `V`). -/
def parseSig (sig : String) : Except ValueError (List Ty × Option Ty) := do
  match sig.toList with
  | '(' :: rest =>
    let params := rest.takeWhile (· != ')')
    match rest.dropWhile (· != ')') with
    | ')' :: r =>
      let ps ← Ty.ofDescriptors (String.ofList params)
      match r with
      | ['V'] => pure (ps, none)
      | [c] => do let t ← Ty.ofDescriptor c; pure (ps, some t)
      | _ => fail .unsupportedType "bad return"
    | _ => fail .unsupportedType "bad sig"
  | _ => fail .unsupportedType "bad sig"

/-- What the bridge makes of one vector line: `OK <canonical text>` or `ERR <error id>`. -/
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

def strOf (j : Lean.Json) (k : String) : Option String :=
  match j.getObjVal? k with
  | .ok (.str s) => some s
  | _ => none

def vectors (file : String) : IO UInt32 := do
  let text ← IO.FS.readFile file
  let lines := (text.splitOn "\n").filter (· != "")
  let mut bad := 0
  let mut n := 0
  let mut names : List String := []
  for l in lines do
    n := n + 1
    let j ← match Lean.Json.parse l with
      | .ok j => pure j
      | .error e => throw (IO.userError s!"{file}: vector {n}: not JSON: {e}")
    let name := (strOf j "name").getD "?"
    if names.contains name then
      bad := bad + 1; IO.println s!"vector {n} {name}: the name is not unique"
    names := name :: names
    let dir := (strOf j "dir").getD ""
    let sig := (strOf j "sig").getD ""
    let post := (strOf j "post").getD ""
    let line := (strOf j "line").getD "<<missing>>"
    let got := verdict dir sig post line
    let expected := match strOf j "error" with
      | some e => "ERR " ++ e
      | none => "OK " ++ ((strOf j "canonical").getD line)
    if got != expected then
      bad := bad + 1
      IO.println s!"vector {n} {name}: got {got}, expected {expected}"
    -- the canonical text of an accepted line is a fixed point of read-then-write
    if (strOf j "error").isNone then
      let canon := (strOf j "canonical").getD line
      if verdict dir sig post canon != "OK " ++ canon then
        bad := bad + 1
        IO.println s!"vector {n} {name}: the canonical text is not a fixed point"
  IO.println s!"vectors: {n} read, {bad} failed"
  return (if bad == 0 then 0 else 1)

end Conformance

def main (args : List String) : IO UInt32 := do
  match args with
  | ["run", op, desc] => Conformance.run op desc
  | ["ops"] =>
    for op in Conformance.ops do
      IO.println s!"{op.name} {Conformance.descriptors op.params}"
    for op in Conformance.Wire.wops do
      IO.println s!"{op.name} {op.desc}"
    for op in Conformance.Wire.jdkops do
      IO.println s!"{op.name} {op.desc}"
    return 0
  | ["vectors", file] => Conformance.vectors file
  | _ =>
    IO.eprintln "usage: conformance run <op> <descriptor> | ops | vectors <file>"
    return 2
