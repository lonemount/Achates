import AchatesExec.Java.Array
import AchatesExec.Java.Prim
import Std.Data.HashSet

/-!
# The value format: reader and writer (PLAN D9; `docs/value-format.md`, `achates-value/0.1`)

Everything that crosses between the model executable and the harness is a line of this format:
the harness gives an *input line* (the arguments of one call), the executable answers with an
*output line* (the outcome of that call). This module is the Lean side of the format: it reads
input lines against a method's parameter types, reads output lines (so that the format's shared test
vectors can be checked in both directions), and writes canonical lines. The Java side is
`achates.value.ValueCodec`; both pass `tests/values/achates-value-0.1.ndjson`.

It is trusted: it decides what values the model is fed and how its outcome is printed. So it
follows three rules.

* **Nothing is guessed.** A line is read against types, and a line that is not exactly a line of the
  format is an error with a stable id (`ErrorId`), never a value. An integer outside its type is the
  error `range`, never wrapped: the `BitVec` constructors wrap, so `intOfInteger`, `longOfInteger`,
  `byteOfInteger`, `shortOfInteger` and `charOfInteger` test the range first. Every integer is
  converted from its digits, never through a floating-point number and never through a library
  reader that might accept `1_000` or `+5` (`String.toNat?` accepts the first).
* **Writing is canonical.** No whitespace, members in the order of the format, no escapes, so equal
  values are equal bytes. A writer never prints an invalid line: a `throw` whose class name is not an
  ASCII binary name (for example one from a class file with a non-ASCII identifier) is printed as
  `{"fail":"bad-class-name"}`, as the format's section 7 says.
* **`Init` and one `Std` module only.** The module imports nothing from the `Lean` package (PLAN D7
  and the decision `M1-plan`): that package would link the compiler into every model executable. The
  one `Std` module is `Std.Data.HashSet`, for the test that a member name occurs once (below). The
  JSON reader is the small, strict one the format needs, written over `List Char` with fuel, so that
  every function is total and structural.

## What a reader accepts (section 9)

One JSON object per line, given as a `String` **without its `\n`**: the caller splits lines, and a
blank line is a line, and the error `syntax`. Insignificant whitespace is space, tab and carriage
return. Members may come in any order; a member name twice, a member the kind of line does not have,
and every non-canonical spelling of a value are errors. Numbers have the JSON grammar and no more.
Nesting deeper than 32 levels is `syntax`. The order in which errors are found is that of the
Java codec (the vectors pin much of it): JSON errors (`syntax`, `duplicate-member`, found at the
second occurrence, left to right), then `version`, then `unknown-member`, then `missing-member`,
then the outcome kind (`bad-outcome`), then the arity, then the values from left to right (an array's
elements in order, rows included).

A member name is tested against a set of the names of its object, so reading an object of *n*
members takes time proportional to *n* (it took *n*² name comparisons until M3-T16b: the finding of
the M1-T4b review). The set is `Std.HashSet String`; what it is asked is only whether a name was
read before, so a wrong answer could only make the reader accept a duplicate that the format
forbids, and `AchatesProof/Bridge.lean` pins the refusal at the second occurrence, at the last one
of many, and the order against a later syntax error.

A JSON string escape is read as JSON says, with two differences from the Java codec
(`docs/decisions.md`, M1-T4b item 6; `docs/notes/value-bridge.md`). (1) A `\uXXXX` escape that is a
surrogate (paired or not) is read as U+FFFD, since a Lean `Char` is a scalar value. No string of a
valid line holds a non-ASCII character, so such a string is an error wherever it is; the only visible
difference is the id for two *different* surrogate escapes used as two member names
(`duplicate-member` here, `unknown-member` in Java). (2) The four hex digits of a `\u` escape are
ASCII (`[0-9a-fA-F]`, as in JSON); the Java codec accepts any Unicode digit there
(`Character.digit`), which is a bug of that codec.

## Types and values

`Bridge.Ty` is the format's type: `Z`, `B`, `S`, `C`, `I`, `J` and an array of any type (`Ty.arr`;
`[I`, `[[J`, up to 30 dimensions: `Ty.maxDims`). Another descriptor (`F`, `D`, an object, `V` as a
parameter, more than 30 dimensions) is `unsupported-type`, found when the signature is read
(`Ty.ofDescriptors`, `Ty.ofSpelling`, `Ty.ofReturn`). `Bridge.Val` is a value of one: `Z` is JSON
`true`/`false`, `B`, `S` and `C` JSON integers in their ranges (a `char` is a number, never a
string), `I` a JSON integer, `J` a decimal string (`"-9223372036854775808"`; never a JSON number),
an array a JSON array of its elements, and the null array `null` (at the top and as a row; never as
an element of an array of primitives). `Val.arr` and `Val.null` carry the element type, so that every
value has the type `Val.ty` says; the bytes of the line do not. A `void` return and a null array
return are both `ok:null`: the return type tells them apart (`decodeOutcome`'s `ret` is `none` for
`V`).

The four layers, from the bottom: `Json` (the reader), `Val`/`Outcome` (the format's own objects),
the dynamic functions `decodeInput`, `decodeOutcome`, `encodeInput`, `encodeOutcome` (used by the
vector checks and by the conformance runner, which know the types only at run time), and the typed
functions for generated code. There are three typed layers. The M1 and M2 one (`Codec`, `Params`,
`Ret`, `decodeArgs`, `encodeResult`, `respond`) is chosen by the Lean types of the parameters and
reads `Bool`, `JInt` and `JLong` only: `JShort` and `JChar` are one Lean type (`BitVec 16`), so a
class cannot tell a `short` from a `char`, and the layer has no instance for any narrow type on
purpose. The M3 one (`Ty.toType`, `Args`, `Comps`, `respondOn`) is chosen by the **format types**,
given as terms: the Lean type of every argument is computed from them, so the emitter says `int` or
`long` once, as a `Ty`, and a function of another Lean type does not elaborate. (A `short` and a
`char` have one Lean type, so for those two the `Ty` is the only place that says which range is read;
it is written once, in the entry of the method.)

M4 adds explicit object schemas (`Ty.obj cls fields`) and values (`Val.obj` by field name,
`Val.nullObj` with its schema). The descriptor-only readers still refuse `L`: they have no
class table. The emitter resolves its checker's class types to finite schemas. The object reader
checks unknown members, then missing fields, then values in declaration order; the writer uses
that order. `Val.ty` cannot recover the absent class name of a non-null object (it uses the empty
name); the complete schema-relative predicate `Val.hasTy` is in `AchatesProof/BridgeM3`.

The third typed layer is `Fmt`: the actual generated structure type with its schema and
conversions. `Ty.toType (.obj ..)` is `Empty`, because a runtime schema cannot name a generated
Lean structure; objects cross through `Fmt.obj`, never `Ty.fmt`. `FieldFmt` carries each
projection/update pair, and `respondF` handles their arguments, results and whole-object post
states. It refuses uncodable schemas before reading any line and results beyond the JSON depth
bound before writing them. `AchatesProof/BridgeM4` states the reconstruction law: distinct
field names, inverted field codecs, and setters covering every field of the structure.

-/

namespace Bridge

/-- The version string of every line. -/
def versionString : String := "achates-value/0.1"

/-! ## Errors -/

/-- The documented errors of section 9, by stable id. -/
inductive ErrorId where
  | syntaxError
  | duplicateMember
  | version
  | unknownMember
  | missingMember
  | arity
  | typeMismatch
  | numberFormat
  | range
  | badClassName
  | badOutcome
  | badFailCode
  | unsupportedType
  deriving Repr, DecidableEq

namespace ErrorId

/-- The spelling of the id in messages and in the test vectors. -/
def id : ErrorId → String
  | syntaxError => "syntax"
  | duplicateMember => "duplicate-member"
  | version => "version"
  | unknownMember => "unknown-member"
  | missingMember => "missing-member"
  | arity => "arity"
  | typeMismatch => "type-mismatch"
  | numberFormat => "number-format"
  | range => "range"
  | badClassName => "bad-class-name"
  | badOutcome => "bad-outcome"
  | badFailCode => "bad-fail-code"
  | unsupportedType => "unsupported-type"

/-- Every id, in the order of the table in section 9. -/
def all : List ErrorId :=
  [syntaxError, duplicateMember, version, unknownMember, missingMember, arity, typeMismatch,
   numberFormat, range, badClassName, badOutcome, badFailCode, unsupportedType]

/-- The error with this spelling. -/
def ofId? (s : String) : Option ErrorId := all.find? (fun e => e.id == s)

end ErrorId

/-- An error of the format: the stable id and a detail for the person who reads the message. Only
the id is part of the contract. -/
structure ValueError where
  id : ErrorId
  detail : String
  deriving Repr, DecidableEq

/-- `id: detail`, as the Java codec's message. -/
def ValueError.message (e : ValueError) : String := e.id.id ++ ": " ++ e.detail

/-- Fail with an error. -/
def fail {α : Type} (id : ErrorId) (detail : String) : Except ValueError α :=
  .error ⟨id, detail⟩

/-! ## The JSON reader -/

namespace Json

/-- A parsed JSON value. Numbers keep their text: the value reader decides what a number means.
Object members keep the order of the text; their names are unique. -/
inductive Node where
  | obj (members : List (String × Node))
  | arr (items : List Node)
  | str (value : String)
  | num (text : String)
  | bool (value : Bool)
  | null

/-- The rest of the line, as characters. -/
abbrev Input := List Char

/-- Nesting beyond this many levels is a `syntax` error (section 9). -/
def maxDepth : Nat := 32

/-- A `syntax` error. -/
def syn {α : Type} (detail : String) : Except ValueError α := fail .syntaxError detail

/-- Skip space, tab and carriage return: the insignificant whitespace of section 9. -/
def skipWs : Input → Input
  | ' ' :: cs => skipWs cs
  | '\t' :: cs => skipWs cs
  | '\r' :: cs => skipWs cs
  | cs => cs

/-- `'0'` to `'9'`. -/
def isDigit (c : Char) : Bool := 48 ≤ c.toNat && c.toNat ≤ 57

/-- The longest prefix of digits, and the rest. -/
def digits : Input → List Char × Input
  | [] => ([], [])
  | c :: cs =>
    if isDigit c then
      let (ds, r) := digits cs
      (c :: ds, r)
    else ([], c :: cs)

/-- At least one digit. -/
def digitsRequired (cs : Input) : Except ValueError (List Char × Input) :=
  match digits cs with
  | ([], _) => syn "bad number"
  | r => .ok r

/-- A JSON number: `-? (0 | [1-9][0-9]*) (. [0-9]+)? ([eE] [+-]? [0-9]+)?`. It returns the text. -/
def number (cs : Input) : Except ValueError (Node × Input) := do
  let (sign, cs) : List Char × Input := match cs with
    | '-' :: r => (['-'], r)
    | r => ([], r)
  let (intPart, cs) : List Char × Input ← match cs with
    | '0' :: r => pure (['0'], r)
    | c :: r =>
      if isDigit c then
        let (ds, r') := digits r
        pure (c :: ds, r')
      else syn "bad number"
    | [] => syn "bad number"
  let (frac, cs) : List Char × Input ← match cs with
    | '.' :: r =>
      let (ds, r') ← digitsRequired r
      pure ('.' :: ds, r')
    | r => pure ([], r)
  let (exp, cs) : List Char × Input ← match cs with
    | e :: r =>
      if e == 'e' || e == 'E' then
        let (esign, r) : List Char × Input := match r with
          | '+' :: r' => (['+'], r')
          | '-' :: r' => (['-'], r')
          | r' => ([], r')
        let (ds, r') ← digitsRequired r
        pure (e :: esign ++ ds, r')
      else pure ([], cs)
    | [] => pure ([], [])
  pure (.num (String.ofList (sign ++ intPart ++ frac ++ exp)), cs)

/-- The value of an ASCII hex digit. -/
def hexDigit (c : Char) : Option Nat :=
  let n := c.toNat
  if 48 ≤ n ∧ n ≤ 57 then some (n - 48)
  else if 97 ≤ n ∧ n ≤ 102 then some (n - 87)
  else if 65 ≤ n ∧ n ≤ 70 then some (n - 55)
  else none

/-- The character of a `\uXXXX` escape. A surrogate is not a `Char`, and `Char.ofNat` would turn
it into NUL, so it is U+FFFD (see the module documentation). -/
def escapeChar (u : Nat) : Char :=
  if u < 0xD800 ∨ 0xDFFF < u then Char.ofNat u else '\uFFFD'

/-- The body of a string after its opening quote, up to and including the closing one. `acc` holds
the characters read so far, last first. A raw control character is `syntax`. -/
def stringBody (acc : List Char) : Input → Except ValueError (String × Input)
  | [] => syn "unterminated string"
  | '"' :: rest => .ok (String.ofList acc.reverse, rest)
  | '\\' :: [] => syn "unterminated escape"
  | '\\' :: e :: rest =>
    match e with
    | '"' => stringBody ('"' :: acc) rest
    | '\\' => stringBody ('\\' :: acc) rest
    | '/' => stringBody ('/' :: acc) rest
    | 'b' => stringBody ('\x08' :: acc) rest
    | 'f' => stringBody ('\x0c' :: acc) rest
    | 'n' => stringBody ('\n' :: acc) rest
    | 'r' => stringBody ('\r' :: acc) rest
    | 't' => stringBody ('\t' :: acc) rest
    | 'u' =>
      match rest with
      | a :: b :: c :: d :: rest' =>
        match hexDigit a, hexDigit b, hexDigit c, hexDigit d with
        | some ha, some hb, some hc, some hd =>
          stringBody (escapeChar (((ha * 16 + hb) * 16 + hc) * 16 + hd) :: acc) rest'
        | _, _, _, _ => syn "bad \\u escape"
      | _ => syn "short \\u escape"
    | _ => syn "bad escape"
  | c :: rest =>
    if c.toNat < 0x20 then syn "control character in a string" else stringBody (c :: acc) rest

/-- Consume `word`, which must be the next characters. -/
def literal (word : String) (cs : Input) : Except ValueError Input :=
  if word.toList.isPrefixOf cs then .ok (cs.drop word.length) else syn ("expected " ++ word)

mutual

/-- A value at nesting `depth`. `fuel` bounds the recursion: it is at least the number of steps the
line can take, so it is never what stops a parse (`parse` gives 4 per character), and running out is
reported as `syntax`. -/
def value (depth fuel : Nat) (cs : Input) : Except ValueError (Node × Input) :=
  match fuel with
  | 0 => syn "line too long"
  | fuel + 1 =>
    match cs with
    | [] => syn "unexpected end of line"
    | c :: rest =>
      if maxDepth < depth then syn "nesting deeper than 32 levels"
      else
        match c with
        | '{' =>
          match skipWs rest with
          | '}' :: r => .ok (.obj [], r)
          | r => members depth fuel [] {} r
        | '[' =>
          match skipWs rest with
          | ']' :: r => .ok (.arr [], r)
          | r => items depth fuel [] r
        | '"' =>
          match stringBody [] rest with
          | .ok (s, r) => .ok (.str s, r)
          | .error e => .error e
        | 't' =>
          match literal "true" cs with
          | .ok r => .ok (.bool true, r)
          | .error e => .error e
        | 'f' =>
          match literal "false" cs with
          | .ok r => .ok (.bool false, r)
          | .error e => .error e
        | 'n' =>
          match literal "null" cs with
          | .ok r => .ok (.null, r)
          | .error e => .error e
        | _ => if c == '-' || isDigit c then number cs else syn "unexpected character"

/-- The members of an object, from the start of a member name; `acc` holds those read so far, last
first, and `seen` their names. A name that occurs twice is `duplicate-member`, found once the second
value has been read. Testing the name against `seen` costs one lookup, so an object of *n* members
costs *n* of them (a scan of `acc` costs *n*² comparisons: 16,000 members took 22 s). -/
def members (depth fuel : Nat) (acc : List (String × Node)) (seen : Std.HashSet String)
    (cs : Input) : Except ValueError (Node × Input) :=
  match fuel with
  | 0 => syn "line too long"
  | fuel + 1 =>
    match skipWs cs with
    | '"' :: r1 =>
      match stringBody [] r1 with
      | .error e => .error e
      | .ok (name, r2) =>
        match skipWs r2 with
        | ':' :: r3 =>
          match value (depth + 1) fuel (skipWs r3) with
          | .error e => .error e
          | .ok (v, r4) =>
            if seen.contains name then
              fail .duplicateMember ("member \"" ++ name ++ "\" occurs twice")
            else
              match skipWs r4 with
              | ',' :: r5 => members depth fuel ((name, v) :: acc) (seen.insert name) r5
              | '}' :: r5 => .ok (.obj ((name, v) :: acc).reverse, r5)
              | _ => syn "expected ',' or '}'"
        | _ => syn "expected ':'"
    | _ => syn "expected a member name"

/-- The elements of an array, from the start of an element; `acc` holds those read so far, last
first. -/
def items (depth fuel : Nat) (acc : List Node) (cs : Input) : Except ValueError (Node × Input) :=
  match fuel with
  | 0 => syn "line too long"
  | fuel + 1 =>
    match value (depth + 1) fuel (skipWs cs) with
    | .error e => .error e
    | .ok (v, r1) =>
      match skipWs r1 with
      | ',' :: r2 => items depth fuel (v :: acc) r2
      | ']' :: r2 => .ok (.arr (v :: acc).reverse, r2)
      | _ => syn "expected ',' or ']'"

end

/-- Parse a line: one JSON value and nothing after it but whitespace. -/
def parse (line : String) : Except ValueError Node :=
  let cs := line.toList
  match value 0 (4 * cs.length + 4) (skipWs cs) with
  | .error e => .error e
  | .ok (n, rest) =>
    match skipWs rest with
    | [] => .ok n
    | _ => syn "characters after the value"

end Json

/-! ## Types and values -/

/-- The value types of `achates-value/0.1`: the six primitive types and arrays of any of them, one or
more dimensions (`arr (arr int)` is `[[I`). -/
inductive Ty where
  | bool
  | byte
  | short
  | char
  | int
  | long
  /-- An array whose elements are of this type. -/
  | arr (elem : Ty)
  /-- A class schema, with fields in declaration order. -/
  | obj (cls : String) (fields : List (String × Ty))
  /-- A closed node: exact variant binary names and their ordinary object schemas. -/
  | node (cls : String) (variants : List (String × Ty))

mutual
def Ty.decEq : (a b : Ty) → Decidable (a = b)
  | .bool, .bool => isTrue rfl
  | .byte, .byte => isTrue rfl
  | .short, .short => isTrue rfl
  | .char, .char => isTrue rfl
  | .int, .int => isTrue rfl
  | .long, .long => isTrue rfl
  | .arr a, .arr b =>
    match Ty.decEq a b with
    | isTrue h => isTrue (h ▸ rfl)
    | isFalse h => isFalse (fun e => h (Ty.arr.inj e))
  | .obj c fs, .obj d gs =>
    if h : c = d then
      match Ty.decEqFields fs gs with
      | isTrue hfs => isTrue (by subst h; subst hfs; rfl)
      | isFalse hfs => isFalse (fun e => hfs (Ty.obj.inj e).2)
    else isFalse (fun e => h (Ty.obj.inj e).1)
  | .node c fs, .node d gs =>
    if h : c = d then
      match Ty.decEqFields fs gs with
      | isTrue hfs => isTrue (by subst h; subst hfs; rfl)
      | isFalse hfs => isFalse (fun e => hfs (Ty.node.inj e).2)
    else isFalse (fun e => h (Ty.node.inj e).1)
  | .node _ _, .bool => isFalse (fun h => Ty.noConfusion h)
  | .bool, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .byte => isFalse (fun h => Ty.noConfusion h)
  | .byte, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .short => isFalse (fun h => Ty.noConfusion h)
  | .short, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .char => isFalse (fun h => Ty.noConfusion h)
  | .char, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .int => isFalse (fun h => Ty.noConfusion h)
  | .int, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .long => isFalse (fun h => Ty.noConfusion h)
  | .long, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .node _ _, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .node _ _ => isFalse (fun h => Ty.noConfusion h)
  | .bool, .byte => isFalse (fun h => Ty.noConfusion h)
  | .bool, .short => isFalse (fun h => Ty.noConfusion h)
  | .bool, .char => isFalse (fun h => Ty.noConfusion h)
  | .bool, .int => isFalse (fun h => Ty.noConfusion h)
  | .bool, .long => isFalse (fun h => Ty.noConfusion h)
  | .bool, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .bool, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .byte, .bool => isFalse (fun h => Ty.noConfusion h)
  | .byte, .short => isFalse (fun h => Ty.noConfusion h)
  | .byte, .char => isFalse (fun h => Ty.noConfusion h)
  | .byte, .int => isFalse (fun h => Ty.noConfusion h)
  | .byte, .long => isFalse (fun h => Ty.noConfusion h)
  | .byte, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .byte, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .short, .bool => isFalse (fun h => Ty.noConfusion h)
  | .short, .byte => isFalse (fun h => Ty.noConfusion h)
  | .short, .char => isFalse (fun h => Ty.noConfusion h)
  | .short, .int => isFalse (fun h => Ty.noConfusion h)
  | .short, .long => isFalse (fun h => Ty.noConfusion h)
  | .short, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .short, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .char, .bool => isFalse (fun h => Ty.noConfusion h)
  | .char, .byte => isFalse (fun h => Ty.noConfusion h)
  | .char, .short => isFalse (fun h => Ty.noConfusion h)
  | .char, .int => isFalse (fun h => Ty.noConfusion h)
  | .char, .long => isFalse (fun h => Ty.noConfusion h)
  | .char, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .char, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .int, .bool => isFalse (fun h => Ty.noConfusion h)
  | .int, .byte => isFalse (fun h => Ty.noConfusion h)
  | .int, .short => isFalse (fun h => Ty.noConfusion h)
  | .int, .char => isFalse (fun h => Ty.noConfusion h)
  | .int, .long => isFalse (fun h => Ty.noConfusion h)
  | .int, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .int, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .long, .bool => isFalse (fun h => Ty.noConfusion h)
  | .long, .byte => isFalse (fun h => Ty.noConfusion h)
  | .long, .short => isFalse (fun h => Ty.noConfusion h)
  | .long, .char => isFalse (fun h => Ty.noConfusion h)
  | .long, .int => isFalse (fun h => Ty.noConfusion h)
  | .long, .arr _ => isFalse (fun h => Ty.noConfusion h)
  | .long, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .bool => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .byte => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .short => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .char => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .int => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .long => isFalse (fun h => Ty.noConfusion h)
  | .arr _, .obj _ _ => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .bool => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .byte => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .short => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .char => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .int => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .long => isFalse (fun h => Ty.noConfusion h)
  | .obj _ _, .arr _ => isFalse (fun h => Ty.noConfusion h)

def Ty.decEqFields : (a b : List (String × Ty)) → Decidable (a = b)
  | [], [] => isTrue rfl
  | [], _ :: _ | _ :: _, [] => isFalse (by intro h; cases h)
  | (k, v) :: xs, (l, w) :: ys =>
    if hk : k = l then
      match Ty.decEq v w, Ty.decEqFields xs ys with
      | isTrue hv, isTrue hs => isTrue (by subst hk; subst hv; subst hs; rfl)
      | isFalse hv, _ => isFalse (fun h => hv (Prod.mk.inj (List.cons.inj h).1).2)
      | _, isFalse hs => isFalse (fun h => hs (List.cons.inj h).2)
    else isFalse (fun h => hk (Prod.mk.inj (List.cons.inj h).1).1)
end

instance instDecidableEqTy : DecidableEq Ty := Ty.decEq

mutual
def Ty.reprPrec : Ty → Nat → Std.Format
  | .bool, p => Repr.addAppParen "Bridge.Ty.bool" p
  | .byte, p => Repr.addAppParen "Bridge.Ty.byte" p
  | .short, p => Repr.addAppParen "Bridge.Ty.short" p
  | .char, p => Repr.addAppParen "Bridge.Ty.char" p
  | .int, p => Repr.addAppParen "Bridge.Ty.int" p
  | .long, p => Repr.addAppParen "Bridge.Ty.long" p
  | .arr t, p => Repr.addAppParen ("Bridge.Ty.arr " ++ Ty.reprPrec t 1024) p
  | .obj cls fs, p => Repr.addAppParen ("Bridge.Ty.obj " ++ reprArg cls ++ " " ++
      Std.Format.bracket "[" (Std.Format.joinSep (Ty.reprFields fs) ("," ++ Std.Format.line)) "]") p

  | .node cls fs, p => Repr.addAppParen ("Bridge.Ty.node " ++ reprArg cls ++ " " ++
      Std.Format.bracket "[" (Std.Format.joinSep (Ty.reprFields fs) ("," ++ Std.Format.line)) "]") p

def Ty.reprFields : List (String × Ty) → List Std.Format
  | [] => []
  | (name, ty) :: fs => ("(" ++ repr name ++ ", " ++ Ty.reprPrec ty 0 ++ ")") :: Ty.reprFields fs
end

instance instReprTy : Repr Ty := ⟨Ty.reprPrec⟩

namespace Ty

/-- The most dimensions an array type may have: a line nests its arrays inside the 32 levels that the
reader accepts, and the line's object and its `args` or `post` array are two of them (section 2). -/
def maxDims : Nat := 30

/-- The number of dimensions: 0 for a primitive type, 1 for `[I`. -/
def dims : Ty → Nat
  | .arr elem => elem.dims + 1
  | _ => 0

/-- The JVM descriptor, whole: `I`, `[J`, `[[Z`. -/
def spelling : Ty → String
  | bool => "Z"
  | byte => "B"
  | short => "S"
  | char => "C"
  | int => "I"
  | long => "J"
  | arr elem => "[" ++ elem.spelling
  | node cls _ | obj cls _ => "L" ++ String.ofList (cls.toList.map fun c => if c == '.' then '/' else c) ++ ";"

/-- The first character of the descriptor: the letter of a primitive type, `[` for any array
(`spelling` is the whole descriptor, and what to use for an array: `[I` and `[J` have the same first
character). Kept because `lean/Conformance/Main.lean` builds the descriptor of an operation from it. -/
def descriptor : Ty → Char
  | bool => 'Z'
  | byte => 'B'
  | short => 'S'
  | char => 'C'
  | int => 'I'
  | long => 'J'
  | arr _ => '['
  | node _ _ | obj _ _ => 'L'

/-- The type of one descriptor letter, `Z`, `B`, `S`, `C`, `I` or `J`. Any other character is
`unsupported-type`: `F`, `D`, `L` (an object), `V`, and `[`, which starts an array and is read with
the letter after it by `ofDescriptors`. -/
def ofDescriptor : Char → Except ValueError Ty
  | 'Z' => .ok bool
  | 'B' => .ok byte
  | 'S' => .ok short
  | 'C' => .ok char
  | 'I' => .ok int
  | 'J' => .ok long
  | c => fail .unsupportedType ("descriptor '" ++ String.singleton c ++ "' is not read in achates-value/0.1")

/-- `dims` brackets over a type. -/
def wrap : Nat → Ty → Ty
  | 0, t => t
  | n + 1, t => arr (wrap n t)

/-- The types of a list of descriptor characters, left to right: any number of `[` and a letter make
one type, so `"IJ[I"` is `[int, long, arr int]` and `""` is `[]`. `dims` is the number of `[` just read
and `acc` the types so far, last first. More than `maxDims` brackets before a letter, a `[` with no
letter after it and any other letter are `unsupported-type`. -/
def readAll (dims : Nat) (acc : List Ty) : List Char → Except ValueError (List Ty)
  | [] =>
    if dims = 0 then .ok acc.reverse
    else fail .unsupportedType "a descriptor ends inside an array type"
  | '[' :: rest => readAll (dims + 1) acc rest
  | c :: rest =>
    match ofDescriptor c with
    | .error e => .error e
    | .ok t =>
      if maxDims < dims then
        fail .unsupportedType ("an array of " ++ toString dims ++ " dimensions: at most " ++
          toString maxDims ++ " are read")
      else readAll 0 (wrap dims t :: acc) rest

/-- The types of a string of descriptors such as `"IJ"` or `"[IJ[[B"`, left to right. -/
def ofDescriptors (s : String) : Except ValueError (List Ty) :=
  readAll 0 [] s.toList

/-- The type that a string spells, all of it: `"[[I"`. A string that holds no type, or more than one,
is `unsupported-type`. -/
def ofSpelling (s : String) : Except ValueError Ty :=
  match readAll 0 [] s.toList with
  | .error e => .error e
  | .ok [t] => .ok t
  | .ok [] => fail .unsupportedType "'' is no type"
  | .ok (_ :: _ :: _) => fail .unsupportedType ("'" ++ s ++ "' is more than one type")

/-- The return type of a method descriptor's return part: `V` is `none` (a `void` method), any other
is one type. -/
def ofReturn (s : String) : Except ValueError (Option Ty) :=
  if s == "V" then .ok none else (ofSpelling s).map some

end Ty

/-- A value of one of the types. An array holds its element type and its elements, which are values
of that type (`Val.hasTy`); the null array holds its element type too. -/
inductive Val where
  | bool (b : Bool)
  | byte (v : JByte)
  | short (v : JShort)
  | char (v : JChar)
  | int (v : JInt)
  | long (v : JLong)
  /-- An array: the type of its elements and its elements. -/
  | arr (elem : Ty) (items : List Val)
  /-- The null array, of the type `arr elem`. -/
  | null (elem : Ty)
  | obj (fields : List (String × Val))
  | nullObj (cls : String) (fields : List (String × Ty))

/- The type of a value. -/
mutual
def Val.ty : Val → Ty
  | .bool _ => .bool
  | .byte _ => .byte
  | .short _ => .short
  | .char _ => .char
  | .int _ => .int
  | .long _ => .long
  | .arr elem _ => .arr elem
  | .null elem => .arr elem
  | .obj fs => .obj "" (Val.fieldsTy fs)
  | .nullObj cls fs => .obj cls fs

def Val.fieldsTy : List (String × Val) → List (String × Ty)
  | [] => []
  | (name, v) :: fs => (name, Val.ty v) :: Val.fieldsTy fs
end

/-! Equality of values. `deriving DecidableEq` does not apply to an inductive type that contains
itself in a `List`, so the two functions below are the derived one written by hand: the kernel checks
that each answer carries a proof, so the instance cannot disagree with `=`. -/

mutual
def Val.decEq : (a b : Val) → Decidable (a = b)
  | .bool x, .bool y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.bool.inj h'))
  | .byte x, .byte y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.byte.inj h'))
  | .short x, .short y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.short.inj h'))
  | .char x, .char y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.char.inj h'))
  | .int x, .int y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.int.inj h'))
  | .long x, .long y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.long.inj h'))
  | .null x, .null y => if h : x = y then isTrue (h ▸ rfl) else isFalse (fun h' => h (Val.null.inj h'))
  | .arr e1 i1, .arr e2 i2 =>
    if h : e1 = e2 then
      match Val.decEqList i1 i2 with
      | isTrue h2 => isTrue (by subst h; subst h2; rfl)
      | isFalse h2 => isFalse (fun h' => h2 (Val.arr.inj h').2)
    else isFalse (fun h' => h (Val.arr.inj h').1)
  | .obj fs, .obj gs =>
    match Val.decEqFields fs gs with
    | isTrue h => isTrue (h ▸ rfl)
    | isFalse h => isFalse (fun e => h (Val.obj.inj e))
  | .nullObj c fs, .nullObj d gs =>
    if h : c = d ∧ fs = gs then isTrue (by rcases h with ⟨rfl, rfl⟩; rfl)
    else isFalse (fun e => h (Val.nullObj.inj e))
  | .bool _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .bool _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .byte _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .short _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .char _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .int _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .long _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .arr _ _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .obj _ => isFalse (fun h => Val.noConfusion h)
  | .null _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .obj _, .nullObj _ _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .bool _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .byte _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .short _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .char _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .int _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .long _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .arr _ _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .null _ => isFalse (fun h => Val.noConfusion h)
  | .nullObj _ _, .obj _ => isFalse (fun h => Val.noConfusion h)

def Val.decEqList : (a b : List Val) → Decidable (a = b)
  | [], [] => isTrue rfl
  | [], _ :: _ => isFalse (by intro h; cases h)
  | _ :: _, [] => isFalse (by intro h; cases h)
  | x :: xs, y :: ys =>
    match Val.decEq x y with
    | isTrue h1 =>
      match Val.decEqList xs ys with
      | isTrue h2 => isTrue (by subst h1; subst h2; rfl)
      | isFalse h2 => isFalse (fun h' => h2 (List.cons.inj h').2)
    | isFalse h1 => isFalse (fun h' => h1 (List.cons.inj h').1)

def Val.decEqFields : (a b : List (String × Val)) → Decidable (a = b)
  | [], [] => isTrue rfl
  | [], _ :: _ | _ :: _, [] => isFalse (by intro h; cases h)
  | (k, v) :: xs, (l, w) :: ys =>
    if hk : k = l then
      match Val.decEq v w, Val.decEqFields xs ys with
      | isTrue hv, isTrue hs => isTrue (by subst hk; subst hv; subst hs; rfl)
      | isFalse hv, _ => isFalse (fun h => hv (Prod.mk.inj (List.cons.inj h).1).2)
      | _, isFalse hs => isFalse (fun h => hs (List.cons.inj h).2)
    else isFalse (fun h => hk (Prod.mk.inj (List.cons.inj h).1).1)

end

instance instDecidableEqVal : DecidableEq Val := Val.decEq

/-! `Repr` of a value, written by hand: `deriving Repr` makes a `partial` definition for an inductive
type that contains itself in a `List`, and a `partial` definition is an `opaque` constant, which the
library has none of (`AchatesProof/Sealed.lean` scans for them). The recursion is mutual and
structural (`List.attach` would make it well-founded, and a well-founded definition has equation
theorems of its own, which the library does not hold either). -/

mutual
def Val.reprPrec : Val → Nat → Std.Format
  | .bool b, p => Repr.addAppParen ("Bridge.Val.bool " ++ reprArg b) p
  | .byte v, p => Repr.addAppParen ("Bridge.Val.byte " ++ reprArg v) p
  | .short v, p => Repr.addAppParen ("Bridge.Val.short " ++ reprArg v) p
  | .char v, p => Repr.addAppParen ("Bridge.Val.char " ++ reprArg v) p
  | .int v, p => Repr.addAppParen ("Bridge.Val.int " ++ reprArg v) p
  | .long v, p => Repr.addAppParen ("Bridge.Val.long " ++ reprArg v) p
  | .null elem, p => Repr.addAppParen ("Bridge.Val.null " ++ reprArg elem) p
  | .obj fs, p => Repr.addAppParen ("Bridge.Val.obj " ++
      Std.Format.bracket "[" (Std.Format.joinSep (Val.reprFields fs) ("," ++ Std.Format.line)) "]") p
  | .nullObj cls fs, p => Repr.addAppParen ("Bridge.Val.nullObj " ++ reprArg cls ++ " " ++ reprArg fs) p
  | .arr elem items, p =>
    Repr.addAppParen ("Bridge.Val.arr " ++ reprArg elem ++ " " ++
      Std.Format.bracket "[" (Std.Format.joinSep (Val.reprItems items) ("," ++ Std.Format.line)) "]") p

def Val.reprItems : List Val → List Std.Format
  | [] => []
  | x :: rest => Val.reprPrec x 0 :: Val.reprItems rest

def Val.reprFields : List (String × Val) → List Std.Format
  | [] => []
  | (name, v) :: fs => ("(" ++ repr name ++ ", " ++ Val.reprPrec v 0 ++ ")") :: Val.reprFields fs

end

instance instReprVal : Repr Val := ⟨Val.reprPrec⟩

/-- The codes of the `fail` outcome: a closed set (section 7). -/
inductive FailCode where
  | stackOverflow
  | outOfMemory
  | crash
  | badClassName
  deriving Repr, DecidableEq

namespace FailCode

/-- The spelling on the line. -/
def id : FailCode → String
  | stackOverflow => "stack-overflow"
  | outOfMemory => "out-of-memory"
  | crash => "crash"
  | badClassName => "bad-class-name"

/-- The code with this spelling; any other is `bad-fail-code`. -/
def ofId (s : String) : Except ValueError FailCode :=
  match s with
  | "stack-overflow" => .ok stackOverflow
  | "out-of-memory" => .ok outOfMemory
  | "crash" => .ok crash
  | "bad-class-name" => .ok badClassName
  | _ => fail .badFailCode ("unknown fail code \"" ++ s ++ "\"")

end FailCode

/-- The outcome of one call, as the format has it (sections 1.2, 7 and 8). The kind of an outcome is
never a value of the result type. -/
inductive Outcome where
  /-- A normal return: the value (none for a `void` method) and the updated arrays of the written
  parameters, in parameter order (`[]` when none is written). -/
  | ok (value : Option Val) (post : List Val)
  /-- An exception, by the class name alone. -/
  | throw (cls : String)
  /-- No outcome within the per-call timeout; written by the runner that enforced it. -/
  | timeout
  /-- The model's bottom `div` (PLAN D2). -/
  | div
  /-- The call could not be made into an outcome. -/
  | fail (code : FailCode)
  deriving Repr, DecidableEq

/-! ## Integers -/

/-- `0`, `1`, ... as a number: the digits of a canonical integer. -/
def natOfDigits (ds : List Char) : Nat := ds.foldl (fun n c => n * 10 + (c.toNat - 48)) 0

/-- A canonical unsigned integer: `0`, or a nonzero digit and digits. -/
def isCanonicalNat : List Char → Bool
  | [] => false
  | ['0'] => true
  | c :: ds => (49 ≤ c.toNat && c.toNat ≤ 57) && ds.all Json.isDigit

/-- A canonical integer: `-?(0|[1-9][0-9]*)`, and not `-0` (sections 3 and 9). A JSON number with a
fraction or an exponent is not one, and neither is a string with a space, a `+`, a leading zero or
a hex digit. -/
def isCanonicalInteger (text : String) : Bool :=
  match text.toList with
  | '-' :: ds => isCanonicalNat ds && ds != ['0']
  | ds => isCanonicalNat ds

/-- The longest spelling of any `int` or `long`: `-9223372036854775808` has 20 characters. A canonical
integer with more characters has at least 20 digits, so a magnitude of at least 10^19, which is more
than 2^63: it is out of range for both types. The readers test this before they convert, so that
a line with a very long number is refused in time linear in its length and not quadratic (converting
100,000 digits takes seconds). -/
def maxIntegerChars : Nat := 20

/-- The value of a text that `isCanonicalInteger` accepts. -/
def integerOfCanonical (text : String) : Int :=
  match text.toList with
  | '-' :: ds => -Int.ofNat (natOfDigits ds)
  | ds => Int.ofNat (natOfDigits ds)

/-- An `int`, or `range`: the number is in -2147483648..2147483647 before it is made a `BitVec`,
which would wrap. -/
def intOfInteger (i : Int) : Except ValueError JInt :=
  if -2147483648 ≤ i ∧ i ≤ 2147483647 then .ok (BitVec.ofInt 32 i)
  else fail .range (toString i ++ " is outside int")

/-- A `long`, or `range`. -/
def longOfInteger (i : Int) : Except ValueError JLong :=
  if -9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807 then .ok (BitVec.ofInt 64 i)
  else fail .range (toString i ++ " is outside long")

/-- A `byte`, or `range`: the number is in -128..127 before it is made a `BitVec`, which would wrap. -/
def byteOfInteger (i : Int) : Except ValueError JByte :=
  if -128 ≤ i ∧ i ≤ 127 then .ok (BitVec.ofInt 8 i)
  else fail .range (toString i ++ " is outside byte")

/-- A `short`, or `range`: -32768..32767. -/
def shortOfInteger (i : Int) : Except ValueError JShort :=
  if -32768 ≤ i ∧ i ≤ 32767 then .ok (BitVec.ofInt 16 i)
  else fail .range (toString i ++ " is outside short")

/-- A `char`, or `range`: 0..65535. A `char` is unsigned: `-1` is `range`, not `\uffff`. -/
def charOfInteger (i : Int) : Except ValueError JChar :=
  if 0 ≤ i ∧ i ≤ 65535 then .ok (BitVec.ofInt 16 i)
  else fail .range (toString i ++ " is outside char")

/-! ## Reading values -/

/-- The error for a JSON value of the wrong kind. -/
def mismatch {α : Type} (where_ expected : String) : Except ValueError α :=
  fail .typeMismatch (where_ ++ " is not " ++ expected)

/-- The integer of a JSON number that is read as an `int`, `byte`, `short` or `char` (`tyName` is
in the message): a canonical integer (`number-format` otherwise), and one of at most
`maxIntegerChars` characters (`range` otherwise, without converting it). The range of the type is
the caller's test. -/
def jsonInteger (where_ tyName text : String) : Except ValueError Int :=
  if !isCanonicalInteger text then
    fail .numberFormat (where_ ++ ": " ++ text ++ " is not a canonical integer")
  else if maxIntegerChars < text.length then
    fail .range (where_ ++ ": " ++ text ++ " is outside " ++ tyName)
  else .ok (integerOfCanonical text)

/-- Read each node of a list with `rd`, left to right, the *k*-th at the position `what[k]`; the first
error ends it. It keeps its results last first and reverses them at the end, so that a call is a
loop and an array of a million elements needs no stack. -/
def readEach {α : Type} (rd : String → Json.Node → Except ValueError α) (what : String) :
    Nat → List α → List Json.Node → Except ValueError (List α)
  | _, acc, [] => .ok acc.reverse
  | k, acc, node :: nodes =>
    match rd (what ++ "[" ++ toString k ++ "]") node with
    | .error e => .error e
    | .ok v => readEach rd what (k + 1) (v :: acc) nodes

/- Read one JSON value as a value of the given type (sections 3 and 4). An array is a JSON array of
values of its element type, or `null`; an element that is `null` is an element of an array of
primitives, which has none (`type-mismatch`), and a row of an array of arrays, which can be. -/
mutual
def readVal (ty : Ty) (where_ : String) (node : Json.Node) : Except ValueError Val :=
  match ty, node with
  | .bool, .bool b => .ok (.bool b)
  | .bool, _ => mismatch where_ "true or false"
  | .byte, .num text => (jsonInteger where_ "byte" text).bind fun i => (byteOfInteger i).map Val.byte
  | .byte, _ => mismatch where_ "a JSON integer"
  | .short, .num text => (jsonInteger where_ "short" text).bind fun i => (shortOfInteger i).map Val.short
  | .short, _ => mismatch where_ "a JSON integer"
  | .char, .num text => (jsonInteger where_ "char" text).bind fun i => (charOfInteger i).map Val.char
  | .char, _ => mismatch where_ "a JSON integer"
  | .int, .num text => (jsonInteger where_ "int" text).bind fun i => (intOfInteger i).map Val.int
  | .int, _ => mismatch where_ "a JSON integer"
  | .long, .str text =>
    if !isCanonicalInteger text then
      fail .numberFormat (where_ ++ ": \"" ++ text ++ "\" is not a canonical decimal integer")
    else if maxIntegerChars < text.length then fail .range (where_ ++ ": " ++ text ++ " is outside long")
    else (longOfInteger (integerOfCanonical text)).map Val.long
  | .long, _ => mismatch where_ "a decimal string"
  | .arr elem, .null => .ok (.null elem)
  | .arr elem, .arr items =>
    (readEach (fun w n => readVal elem w n) where_ 0 [] items).map (Val.arr elem)
  | .arr _, _ => mismatch where_ "a JSON array or null"

  | .obj cls fields, .null => .ok (.nullObj cls fields)
  | .obj _ fields, .obj members =>
    match members.find? (fun p => !(fields.map Prod.fst).contains p.1) with
    | some (name, _) => fail .unknownMember (where_ ++ ": " ++ name)
    | none =>
      match fields.find? (fun f => !(members.map Prod.fst).contains f.1) with
      | some (name, _) => fail .missingMember (where_ ++ ": " ++ name)
      | none => (readObjectFields fields where_ members).map Val.obj
  | .obj _ _, _ => mismatch where_ "a JSON object or null"
  | .node cls variants, .null => .ok (.nullObj cls variants)
  | .node _ variants, .obj [(name, payload)] => readNodeVariant variants name where_ payload
  | .node _ _, .obj [] => fail .missingMember (where_ ++ ": variant class")
  | .node _ _, .obj _ => fail .unknownMember (where_ ++ ": expected one variant class")
  | .node _ _, _ => mismatch where_ "a tagged object or null"

/-- Select an exact class before reading any of its fields. A node payload is never null. -/
def readNodeVariant : List (String × Ty) → String → String → Json.Node → Except ValueError Val
  | [], name, where_, _ => fail .unknownMember (where_ ++ ": " ++ name)
  | (cls, ty) :: rest, name, where_, payload =>
    if cls = name then
      match payload with
      | .obj _ => (readVal ty (where_ ++ "." ++ name) payload).map fun v => .obj [(name, v)]
      | _ => mismatch where_ "a non-null variant object"
    else readNodeVariant rest name where_ payload

def readObjectFields : List (String × Ty) → String → List (String × Json.Node) → Except ValueError (List (String × Val))
  | [], _, _ => .ok []
  | (name, ty) :: fs, where_, members => do
    let node ← match members.lookup name with
      | none => fail .missingMember (where_ ++ "." ++ name)
      | some n => .ok n
    let value ← readVal ty (where_ ++ "." ++ name) node
    let rest ← readObjectFields fs where_ members
    pure ((name, value) :: rest)
end

/-- The values of `items` against `tys` from position `k` on, left to right. The two lists have the
same length when `readVals` calls it; if they did not, the answer is `arity`, never a shorter list. -/
def readValsAt (what : String) (k : Nat) : List Ty → List Json.Node → Except ValueError (List Val)
  | [], [] => .ok []
  | ty :: tys, node :: nodes =>
    match readVal ty (what ++ "[" ++ toString k ++ "]") node with
    | .error e => .error e
    | .ok v =>
      match readValsAt what (k + 1) tys nodes with
      | .error e => .error e
      | .ok vs => .ok (v :: vs)
  | _, _ => fail .arity (what ++ " and the signature differ in length")

/-- Read the elements of a JSON array against the types, one each: the length first (`arity`), then
the values from left to right. -/
def readVals (tys : List Ty) (what : String) (items : List Json.Node) :
    Except ValueError (List Val) :=
  if items.length != tys.length then
    fail .arity (what ++ " has " ++ toString items.length ++ " values, the signature has " ++
      toString tys.length)
  else
    readValsAt what 0 tys items

/-- The members of a line, after the line is known to be a JSON object with a known version. -/
abbrev Members := List (String × Json.Node)

/-- A line must be a JSON object. -/
def parseObject (line : String) : Except ValueError Members :=
  match Json.parse line with
  | .ok (.obj members) => .ok members
  | .ok _ => fail .syntaxError "the line is not a JSON object"
  | .error e => .error e

/-- `v` must be present, a string and this version. -/
def checkVersion (members : Members) : Except ValueError Unit :=
  match members.lookup "v" with
  | none => fail .version ("no \"v\"; this reader knows " ++ versionString)
  | some (.str s) =>
    if s == versionString then .ok ()
    else fail .version ("the line is \"" ++ s ++ "\"; this reader knows " ++ versionString)
  | some _ => fail .version ("\"v\" is not a string; this reader knows " ++ versionString)

/-- Every member name must be one of `allowed`. -/
def checkMembers (members : Members) (allowed : List String) : Except ValueError Unit :=
  match members.find? (fun p => !allowed.contains p.1) with
  | none => .ok ()
  | some (name, _) => fail .unknownMember ("\"" ++ name ++ "\"")

/-- A class name the format can carry (section 7): ASCII segments `[A-Za-z_$][A-Za-z0-9_$]*` joined
by single dots. -/
def isClassName (name : String) : Bool :=
  let start (c : Char) : Bool :=
    (65 ≤ c.toNat && c.toNat ≤ 90) || (97 ≤ c.toNat && c.toNat ≤ 122) || c == '_' || c == '$'
  let part (c : Char) : Bool := start c || Json.isDigit c
  (name.splitOn ".").all fun seg =>
    match seg.toList with
    | [] => false
    | c :: cs => start c && cs.all part

/-- Arrays in the format have primitive leaves; object arrays are unsupported. -/
def Ty.primitiveTree : Ty → Bool
  | .arr t => Ty.primitiveTree t
  | .node _ _ | .obj _ _ => false
  | _ => true

/- A generated schema is codable before any line is read. -/
mutual
def Ty.codable : Ty → Bool
  | .arr t => Ty.primitiveTree t && t.dims + 1 ≤ Ty.maxDims
  | .obj cls fs => isClassName cls && decide (fs.map Prod.fst).Nodup && Ty.fieldsCodable fs
  | .node cls vs => isClassName cls && !vs.isEmpty && decide (vs.map Prod.fst).Nodup && Ty.variantsCodable vs
  | _ => true

def Ty.fieldsCodable : List (String × Ty) → Bool
  | [] => true
  | (name, t) :: fs => isClassName name && !(name.contains '.') && Ty.codable t && Ty.fieldsCodable fs

def Ty.variantsCodable : List (String × Ty) → Bool
  | [] => true
  | (name, .obj cls fs) :: vs => isClassName name && name == cls &&
      decide (fs.map Prod.fst).Nodup && Ty.fieldsCodable fs && Ty.variantsCodable vs
  | _ => false

end

/-- Refuse a schema that the object value format cannot carry. -/
def checkTypes (ts : List Ty) : Except ValueError Unit :=
  if ts.all Ty.codable then .ok () else fail .unsupportedType "a type is not codable in achates-value/0.1"

/-! ## Input lines -/

/-- Read an input line `{"v":…,"args":[…]}` against the parameter types. -/
def decodeInput (params : List Ty) (line : String) : Except ValueError (List Val) := do
  checkTypes params
  let members ← parseObject line
  checkVersion members
  checkMembers members ["v", "args"]
  match members.lookup "args" with
  | none => fail .missingMember "args"
  | some (.arr items) => readVals params "args" items
  | some _ => fail .typeMismatch "args is not an array"

/-! Write a value. A `byte` and a `short` are written as their signed value, a `char` as its unsigned
one (a number: section 3), an array as the JSON array of its elements (`[]` for an empty one) and the
null array as `null`. The recursion is mutual and structural (the elements of an array are written by
`writeItems`, which keeps the text so far and is a loop, so an array of a million elements needs no
stack); `List.attach` would make it well-founded, and a well-founded definition has equation theorems
of its own, which the library does not hold. -/

mutual
def writeVal : Val → String
  | .bool b => if b then "true" else "false"
  | .byte v => toString v.toInt
  | .short v => toString v.toInt
  | .char v => toString v.toNat
  | .int v => toString v.toInt
  | .long v => "\"" ++ toString v.toInt ++ "\""
  | .null _ => "null"
  | .arr _ items => writeItems "[" true items ++ "]"
  | .nullObj _ _ => "null"
  | .obj fs => writeFields "{" true fs ++ "}"

/-- The elements, separated by commas, after the text `acc` (`first`: none written yet). -/
def writeItems (acc : String) (first : Bool) : List Val → String
  | [] => acc
  | x :: rest => writeItems (if first then acc ++ writeVal x else acc ++ "," ++ writeVal x) false rest

def writeFields (acc : String) (first : Bool) : List (String × Val) → String
  | [] => acc
  | (name, v) :: fs => writeFields ((if first then acc else acc ++ ",") ++ "\"" ++ name ++ "\":" ++ writeVal v) false fs

end

/-- Write a list of values as a JSON array. -/
def writeVals (vs : List Val) : String :=
  "[" ++ ",".intercalate (vs.map writeVal) ++ "]"

/-- The start of every line. -/
def lineStart : String := "{\"v\":\"" ++ versionString ++ "\""

/-- Write an input line, canonical, without `\n`. -/
def encodeInput (args : List Val) : String :=
  lineStart ++ ",\"args\":" ++ writeVals args ++ "}"

/-! ## Output lines -/

/-- The outcome members a line may have: exactly one of them is present. -/
def outcomeKinds : List String := ["ok", "throw", "timeout", "div", "fail"]

/-- `timeout` and `div` carry the literal `true`. -/
def mustBeTrue (what : String) : Json.Node → Except ValueError Unit
  | .bool true => .ok ()
  | _ => fail .typeMismatch (what ++ " is not true")

/-- Read an output line. `ret` is the return type (none for `void`) and `post` the types of the
written parameters, in parameter order (none when no parameter is written: section 6). -/
def decodeOutcome (ret : Option Ty) (post : List Ty) (line : String) :
    Except ValueError Outcome := do
  checkTypes (ret.toList ++ post)
  let members ← parseObject line
  checkVersion members
  checkMembers members ["v", "ok", "post", "throw", "timeout", "div", "fail"]
  match members.filter (fun p => outcomeKinds.contains p.1) with
  | [] => fail .badOutcome "no outcome member"
  | _ :: _ :: _ => fail .badOutcome "more than one outcome member"
  | [(kind, node)] =>
    if kind != "ok" && (members.lookup "post").isSome then
      fail .badOutcome ("post beside " ++ kind)
    else
      match kind with
      | "ok" =>
        match members.lookup "post" with
        | none => fail .missingMember "post"
        | some (.arr postItems) => do
          let value ← match ret, node with
            | none, .null => pure none
            | none, _ => mismatch "ok" "null (a void method has no value)"
            | some ty, _ => (readVal ty "ok" node).map some
          let posts ← readVals post "post" postItems
          pure (.ok value posts)
        | some _ => fail .typeMismatch "post is not an array"
      | "throw" =>
        match node with
        | .str cls =>
          if isClassName cls then .ok (.throw cls)
          else fail .badClassName ("\"" ++ cls ++ "\"")
        | _ => fail .typeMismatch "throw is not a string"
      | "timeout" => do mustBeTrue "timeout" node; pure .timeout
      | "div" => do mustBeTrue "div" node; pure .div
      | _ =>
        match node with
        | .str code => (FailCode.ofId code).map Outcome.fail
        | _ => fail .typeMismatch "fail is not a string"

/-- Write an output line, canonical, without `\n`. A `throw` of a class that is not an ASCII binary
name is written as the `fail` line `bad-class-name`, so that the writer never prints a line the
format rejects. -/
def encodeOutcome : Outcome → String
  | .ok value post =>
    lineStart ++ ",\"ok\":" ++ (match value with | none => "null" | some v => writeVal v) ++
      ",\"post\":" ++ writeVals post ++ "}"
  | .throw cls =>
    if isClassName cls then lineStart ++ ",\"throw\":\"" ++ cls ++ "\"}"
    else lineStart ++ ",\"fail\":\"" ++ FailCode.badClassName.id ++ "\"}"
  | .timeout => lineStart ++ ",\"timeout\":true}"
  | .div => lineStart ++ ",\"div\":true}"
  | .fail code => lineStart ++ ",\"fail\":\"" ++ code.id ++ "\"}"

/-! ## Typed use, for generated code -/

/-- A Lean type that crosses the boundary as one value of the format. -/
class Codec (α : Type) where
  /-- The format type. -/
  ty : Ty
  /-- The value. -/
  toVal : α → Val
  /-- The Lean value, when the value has this type. -/
  ofVal : Val → Option α

instance instCodecBool : Codec Bool where
  ty := .bool
  toVal := .bool
  ofVal | .bool b => some b | _ => none

instance instCodecInt : Codec JInt where
  ty := .int
  toVal := .int
  ofVal | .int v => some v | _ => none

instance instCodecLong : Codec JLong where
  ty := .long
  toVal := .long
  ofVal | .long v => some v | _ => none

/-- The parameters of a method as one right-nested product ending in `Unit`:
`JInt × JLong × Unit` for `(IJ)`. -/
class Params (ps : Type) where
  /-- The types, in parameter order. -/
  tys : List Ty
  /-- The parameters from values of those types. -/
  ofVals : List Val → Option ps

instance instParamsUnit : Params Unit where
  tys := []
  ofVals | [] => some () | _ => none

instance instParamsProd {α ps : Type} [Codec α] [Params ps] : Params (α × ps) where
  tys := Codec.ty α :: Params.tys ps
  ofVals
    | v :: vs =>
      match Codec.ofVal (α := α) v, Params.ofVals (ps := ps) vs with
      | some a, some rest => some (a, rest)
      | _, _ => none
    | [] => none

/-- A method's return type: a value type, or `Unit` for `void`. -/
class Ret (β : Type) where
  /-- The format type, none for `void`. -/
  ty : Option Ty
  /-- The value of a normal return, none for `void`. -/
  toRet : β → Option Val

instance instRetCodec {α : Type} [Codec α] : Ret α where
  ty := some (Codec.ty α)
  toRet a := some (Codec.toVal a)

instance instRetUnit : Ret Unit where
  ty := none
  toRet _ := none

/-- The outcome of a modeled call, in the format's terms: `ok` with the value and no written
parameters, `throw` with the class name, `div`. -/
def Outcome.ofResult {β : Type} [Ret β] : JResult β → Outcome
  | .ok b => .ok (Ret.toRet b) []
  | .throw e => .throw e.cls
  | .div => .div

/-- Read an input line as the parameters of a method. -/
def decodeArgs (ps : Type) [Params ps] (line : String) : Except ValueError ps := do
  let vs ← decodeInput (Params.tys ps) line
  match Params.ofVals (ps := ps) vs with
  | some a => pure a
  | none => fail .typeMismatch "internal: the decoded values do not have the parameter types"

/-- Write the output line of a modeled call. -/
def encodeResult {β : Type} [Ret β] (r : JResult β) : String :=
  encodeOutcome (Outcome.ofResult r)

/-- One call: read the input line, run the method, write its outcome. The error is an input line
that is not a line of the format for this method: there is no outcome to write for it, so the caller
reports it. -/
def respond {ps β : Type} [Params ps] [Ret β] (f : ps → JResult β) (line : String) :
    Except ValueError String :=
  (decodeArgs ps line).map fun args => encodeResult (f args)

/-! ## Typed use by format type (M3)

The layer above is chosen by the Lean type of the parameters. That cannot say `short` from `char`
(both are `BitVec 16`), and it has no way to say an array. This layer is chosen by the **format
types** instead, which are terms: `Ty.toType` computes the Lean type of each one, `Args` the product
of the parameters, `Comps` the result of a method, and `respondOn` is `respond` for them. A generated
entry names the types once:

    Bridge.respondOn [.int, .arr .short] none [.arr .short] (fun (a : Bridge.Args [.int, .arr .short]) => f a.1 a.2.1) line

**What a method returns** is the right-nested product of its components (PLAN §6.3): the return
value, unless the method is `void`, then the updated array of each written parameter, in parameter
order. No component is `Unit` (`JResult Unit`, a `void` method that writes nothing); one is itself
(`JResult JInt`, as before); two or more are `a × b × c`, with no `Unit` at the end. The return value
goes to `ok` and the others to `post`, in that order: the order of `docs/value-format.md` section 6. -/

/-- The Lean type a format type stands for: the type of an IR local or parameter of that type
(`docs/naming.md`, "Arrays (M3)"). `JShort` and `JChar` are the same Lean type; the format type
tells them apart (the range read, the way the number is written). -/
abbrev Ty.toType : Ty → Type
  | .bool => Bool
  | .byte => JByte
  | .short => JShort
  | .char => JChar
  | .int => JInt
  | .long => JLong
  | .arr elem => JArrayRef elem.toType
  | .node _ _ | .obj _ _ => Empty

/-- The value of a Lean value of the type `t.toType`. An array is `Val.arr` of its elements and the
null reference `Val.null`; both carry the element type. -/
def Ty.toVal : (t : Ty) → t.toType → Val
  | .bool, b => .bool b
  | .byte, v => .byte v
  | .short, v => .short v
  | .char, v => .char v
  | .int, v => .int v
  | .long, v => .long v
  | .node _ _, x | .obj _ _, x => nomatch x
  | .arr elem, r =>
    match r with
    | none => .null elem
    | some a => .arr elem (a.val.map fun x => Ty.toVal elem x)

/-- The Lean value of a value that has the type `t`, and `none` for a value of another type, an array
of another element type, or one longer than 2^31 - 1 (D4's bound: a `JArray` cannot hold it; the
reader never makes one, a line of that many elements being far larger than memory). -/
def Ty.ofVal : (t : Ty) → Val → Option t.toType
  | .bool, .bool b => some b
  | .byte, .byte v => some v
  | .short, .short v => some v
  | .char, .char v => some v
  | .int, .int v => some v
  | .long, .long v => some v
  | .arr elem, .null e => if e = elem then some none else none
  | .arr elem, .arr e items =>
    if e = elem then
      match items.mapM (fun x => Ty.ofVal elem x) with
      | none => none
      | some l => if h : l.length ≤ 2147483647 then some (some ⟨l, h⟩) else none
    else none
  | _, _ => none

/-- The parameters of a method as one right-nested product ending in `Unit`, as `Params` has them:
`JInt × JArrayRef JShort × Unit` for `[.int, .arr .short]`. -/
abbrev Args : List Ty → Type
  | [] => Unit
  | t :: ts => t.toType × Args ts

/-- The parameters from values of the types: `none` when the number or a type differs. -/
def Args.ofVals : (ts : List Ty) → List Val → Option (Args ts)
  | [], [] => some ()
  | t :: ts, v :: vs =>
    match Ty.ofVal t v, Args.ofVals ts vs with
    | some a, some rest => some (a, rest)
    | _, _ => none
  | _, _ => none

/-- The components of a method's result as one type: `Unit` for none, the type itself for one, a
right-nested product for more (see above). -/
abbrev Comps : List Ty → Type
  | [] => Unit
  | [t] => t.toType
  | t :: u :: ts => t.toType × Comps (u :: ts)

/-- The values of the components, in order. -/
def Comps.toVals : (ts : List Ty) → Comps ts → List Val
  | [], _ => []
  | [t], x => [t.toVal x]
  | t :: u :: ts, (x, r) => t.toVal x :: Comps.toVals (u :: ts) r

/-- The value of a normal return and the post-state: with a return type the first component is `ok`
and the rest `post`; without one (`void`) there is no `ok` value and every component is `post`. -/
def Comps.split : (ret : Option Ty) → (ws : List Ty) → Comps (ret.toList ++ ws) → Option Val × List Val
  | none, ws, c => (none, Comps.toVals ws c)
  | some t, [], c => (some (t.toVal c), [])
  | some t, w :: ws, c => (some (t.toVal c.1), Comps.toVals (w :: ws) c.2)

/-- The outcome of a modeled call, in the format's terms: `ok` with the value and the updated
arrays, `throw` with the class name, `div`. -/
def Outcome.ofCall (ret : Option Ty) (ws : List Ty) : JResult (Comps (ret.toList ++ ws)) → Outcome
  | .ok c => (fun p => .ok p.1 p.2) (Comps.split ret ws c)
  | .throw e => .throw e.cls
  | .div => .div

/-- One call: read the input line against the parameter types `ps`, run the method, write its outcome
(`ret` is the return type, `none` for `void`, and `ws` the types of the written parameters). The
error is an input line that is not a line of the format for this method: there is no outcome to
write for it, so the caller reports it. -/
def respondOn (ps : List Ty) (ret : Option Ty) (ws : List Ty)
    (f : Args ps → JResult (Comps (ret.toList ++ ws))) (line : String) : Except ValueError String :=
  match decodeInput ps line with
  | .error e => .error e
  | .ok vs =>
    match Args.ofVals ps vs with
    | none => fail .typeMismatch "internal: the decoded values do not have the parameter types"
    | some a => .ok (encodeOutcome (Outcome.ofCall ret ws (f a)))


/-- A compiled value type together with its schema and conversions. -/
structure Fmt where
  T : Type
  ty : Ty
  toVal : T → Val
  ofVal : Val → Option T

def Ty.fmt (t : Ty) : Fmt := ⟨t.toType, t, t.toVal, t.ofVal⟩

structure FieldFmt (S : Type) where
  name : String
  fmt : Fmt
  get : S → fmt.T
  set : S → fmt.T → S

/-- Decode fields by name, in declaration order, into the accumulated structure. -/
def FieldFmt.readAll {S : Type} (members : List (String × Val)) : List (FieldFmt S) → S → Option S
  | [], c => some c
  | f :: fs, c => do
    let v ← members.lookup f.name
    let a ← f.fmt.ofVal v
    FieldFmt.readAll members fs (f.set c a)

def Fmt.obj {S : Type} (cls : String) (zero : S) (fs : List (FieldFmt S)) : Fmt where
  T := Option S
  ty := .obj cls (fs.map fun f => (f.name, f.fmt.ty))
  toVal := fun
    | none => .nullObj cls (fs.map fun f => (f.name, f.fmt.ty))
    | some c => .obj (fs.map fun f => (f.name, f.fmt.toVal (f.get c)))
  ofVal := fun
    | .nullObj c fields => if c = cls ∧ fields = fs.map (fun f => (f.name, f.fmt.ty)) then some none else none
    | .obj members => if members.length = fs.length ∧ (members.map Prod.fst).Nodup then (FieldFmt.readAll members fs zero).map some else none
    | _ => none

/-- One variant's codec and its representation maps. `pack` refuses a null variant payload. -/
structure VariantFmt (S : Type) where
  name : String
  fmt : Fmt
  pack : fmt.T → Option S
  unpack : S → Option fmt.T

def VariantFmt.write {S : Type} (value : S) : List (VariantFmt S) → Val
  | [] => .obj []
  | f :: fs => match f.unpack value with
    | some payload => .obj [(f.name, f.fmt.toVal payload)]
    | none => VariantFmt.write value fs

def VariantFmt.read {S : Type} (name : String) (payload : Val) : List (VariantFmt S) → Option S
  | [] => none
  | f :: fs => if f.name = name then (f.fmt.ofVal payload).bind f.pack
    else VariantFmt.read name payload fs

/-- A node is nullable and carries the exact variant class outside its ordinary object fields. -/
def Fmt.node {S : Type} (cls : String) (vs : List (VariantFmt S)) : Fmt where
  T := Option S
  ty := .node cls (vs.map fun f => (f.name, f.fmt.ty))
  toVal := fun
    | none => .nullObj cls (vs.map fun f => (f.name, f.fmt.ty))
    | some value => VariantFmt.write value vs
  ofVal := fun
    | .nullObj c schemas => if c = cls ∧ schemas = vs.map (fun f => (f.name, f.fmt.ty)) then some none else none
    | .obj [(name, payload@(.obj _))] => (VariantFmt.read name payload vs).map some
    | _ => none

abbrev ArgsF : List Fmt → Type
  | [] => Unit
  | f :: fs => f.T × ArgsF fs

abbrev CompsF : List Fmt → Type
  | [] => Unit
  | [f] => f.T
  | f :: g :: fs => f.T × CompsF (g :: fs)

def ArgsF.ofVals : (fs : List Fmt) → List Val → Option (ArgsF fs)
  | [], [] => some ()
  | f :: fs, v :: vs => do
    let a ← f.ofVal v
    let r ← ArgsF.ofVals fs vs
    pure (a, r)
  | _, _ => none

def CompsF.toVals : (fs : List Fmt) → CompsF fs → List Val
  | [], _ => []
  | [f], x => [f.toVal x]
  | f :: g :: fs, (x, r) => f.toVal x :: CompsF.toVals (g :: fs) r

def CompsF.split : (ret : Option Fmt) → (ws : List Fmt) → CompsF (ret.toList ++ ws) → Option Val × List Val
  | none, ws, c => (none, CompsF.toVals ws c)
  | some f, [], c => (some (f.toVal c), [])
  | some f, w :: ws, c => (some (f.toVal c.1), CompsF.toVals (w :: ws) c.2)

def Outcome.ofCallF (ret : Option Fmt) (ws : List Fmt) : JResult (CompsF (ret.toList ++ ws)) → Outcome
  | .ok c => (fun p => .ok p.1 p.2) (CompsF.split ret ws c)
  | .throw e => .throw e.cls
  | .div => .div

/- Values also count the scalar or null at the end, as Json.parse does. -/
mutual
def Val.fitsDepth : Nat → Val → Bool
  | 0, _ => false
  | d + 1, .arr _ vs => Val.itemsFitDepth d vs
  | d + 1, .obj fs => Val.fieldsFitDepth d fs
  | _ + 1, _ => true

def Val.itemsFitDepth (d : Nat) : List Val → Bool
  | [] => true
  | v :: vs => Val.fitsDepth d v && Val.itemsFitDepth d vs

def Val.fieldsFitDepth (d : Nat) : List (String × Val) → Bool
  | [] => true
  | (_, v) :: fs => Val.fitsDepth d v && Val.fieldsFitDepth d fs
end

/-- Generated object writers refuse a line the format's depth bound would make unreadable. -/
def encodeOutcomeF (out : Outcome) : Except ValueError String :=
  match out with
  | .ok ret post =>
    if ret.toList.all (Val.fitsDepth 32) && Val.itemsFitDepth 31 post then .ok (encodeOutcome out)
    else fail .syntaxError "the result is deeper than the value format's bound"
  | _ => .ok (encodeOutcome out)

def respondF (ps : List Fmt) (ret : Option Fmt) (ws : List Fmt)
    (f : ArgsF ps → JResult (CompsF (ret.toList ++ ws))) (line : String) : Except ValueError String :=
  do
  checkTypes ((ps ++ ret.toList ++ ws).map Fmt.ty)
  match decodeInput (ps.map Fmt.ty) line with
  | .error e => .error e
  | .ok vs =>
    match ArgsF.ofVals ps vs with
    | none => fail .typeMismatch "internal: the decoded values do not have the parameter formats"
    | some a => encodeOutcomeF (Outcome.ofCallF ret ws (f a))

end Bridge
