import AchatesExec

/-!
# `Bridge.Json`: checks against the value format (M1-T4b)

`AchatesExec/Bridge/Json.lean` is the Lean side of `docs/value-format.md`. This module holds

* a few theorems (a value that is read was in range; the codecs invert each other; the writer never
  prints a class name the format rejects), and
* `#guard`s over lines of `tests/values/achates-value-0.1.ndjson`: one or more for each edge value
  of each M1 type, each outcome kind, each error id, and the order in which errors are found.

The guards are a sample of the vector file, written out here so that a change to the reader fails
`lake build AchatesProof` with no file to read. The whole file (185 lines now) is run by the conformance
runner of M1-T5b in the gate, and was run by the scratch executable of M1-T4b
(`docs/notes/value-bridge.md`), together with a differential fuzz against the Java codec.

The values of M3 (`B`, `S`, `C`, arrays, `void`, `post`, the typed layer by format type) are checked in
`BridgeM3.lean`, and every line of `tests/values/achates-value-0.1-m3.ndjson` is a guard in
`BridgeM3Vectors.lean` (M3-T16b; `docs/notes/value-bridge-m3.md`). The helpers `inVerdict` and
`outVerdict` below serve all three modules.
-/

open Bridge

/-! ## Theorems -/

/-- What an `int` that was read is: the integer that was written, not a wrapped one. -/
theorem intOfInteger_toInt {i : Int} {v : JInt} (h : intOfInteger i = .ok v) : v.toInt = i := by
  unfold intOfInteger at h
  split at h
  · rename_i hr
    cases h
    rw [BitVec.toInt_ofInt]
    simp only [Int.bmod]
    omega
  · simp [fail] at h

/-- What a `long` that was read is: the integer that was written. -/
theorem longOfInteger_toInt {i : Int} {v : JLong} (h : longOfInteger i = .ok v) : v.toInt = i := by
  unfold longOfInteger at h
  split at h
  · rename_i hr
    cases h
    rw [BitVec.toInt_ofInt]
    simp only [Int.bmod]
    omega
  · simp [fail] at h

/-- An integer outside `int` is an error, never a value. -/
theorem intOfInteger_out_of_range {i : Int} (h : ¬ (-2147483648 ≤ i ∧ i ≤ 2147483647)) :
    ∃ e, intOfInteger i = .error e := by
  simp [intOfInteger, h, fail]

/-- An integer outside `long` is an error, never a value. -/
theorem longOfInteger_out_of_range {i : Int}
    (h : ¬ (-9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807)) :
    ∃ e, longOfInteger i = .error e := by
  simp [longOfInteger, h, fail]

/-- Every in-range integer is read: the range tests are exactly the ranges of the types. -/
theorem intOfInteger_in_range {i : Int} (h : -2147483648 ≤ i ∧ i ≤ 2147483647) :
    ∃ v, intOfInteger i = .ok v := by
  simp [intOfInteger, h]

/-- Every in-range integer is read. -/
theorem longOfInteger_in_range {i : Int} (h : -9223372036854775808 ≤ i ∧ i ≤ 9223372036854775807) :
    ∃ v, longOfInteger i = .ok v := by
  simp [longOfInteger, h]

/-- The values of the typed layer are the format's values, and come back. -/
theorem codec_roundtrip_bool (b : Bool) : Codec.ofVal (Codec.toVal b) = some b := rfl
theorem codec_roundtrip_int (v : JInt) : Codec.ofVal (Codec.toVal v) = some v := rfl
theorem codec_roundtrip_long (v : JLong) : Codec.ofVal (Codec.toVal v) = some v := rfl

/-- A value has the type its codec says. -/
theorem codec_ty_bool (b : Bool) : (Codec.toVal b).ty = Codec.ty Bool := rfl
theorem codec_ty_int (v : JInt) : (Codec.toVal v).ty = Codec.ty JInt := rfl
theorem codec_ty_long (v : JLong) : (Codec.toVal v).ty = Codec.ty JLong := rfl

/-- The writer never prints a `throw` whose class name the format rejects: it prints the `fail`
line the format prescribes for one. -/
theorem encode_throw_bad_name {cls : String} (h : isClassName cls = false) :
    encodeOutcome (.throw cls) = encodeOutcome (.fail .badClassName) := by
  simp [encodeOutcome, h]

/-- A divergence is written as `div` and as nothing else: a `JResult` and its outcome have the
same kind. -/
theorem ofResult_div {β : Type} [Ret β] : Outcome.ofResult (JResult.div : JResult β) = .div := rfl

theorem ofResult_throw {β : Type} [Ret β] (e : JExn) :
    Outcome.ofResult (JResult.throw e : JResult β) = .throw e.cls := rfl

theorem ofResult_ok {β : Type} [Ret β] (b : β) :
    Outcome.ofResult (JResult.ok b) = .ok (Ret.toRet b) [] := rfl

/-- The ids of the errors are pairwise different and `ofId?` inverts `id`. -/
theorem errorId_ofId_id : ErrorId.all.all (fun e => ErrorId.ofId? e.id == some e) = true := by decide

/-! ## Helpers for the guards -/

/-- The verdict of reading an input line against the parameter descriptors `params` and writing
it back: `OK <canonical line>` or `ERR <id>`. -/
def inVerdict (params line : String) : String :=
  match Ty.ofDescriptors params with
  | .error e => "ERR " ++ e.id.id
  | .ok tys =>
    match decodeInput tys line with
    | .ok vs => "OK " ++ encodeInput vs
    | .error e => "ERR " ++ e.id.id

/-- The same for an output line: `ret` is a return descriptor (`V` for `void`), `post` the
descriptors of the written parameters. -/
def outVerdict (ret post line : String) : String :=
  match Ty.ofReturn ret, Ty.ofDescriptors post with
  | .error e, _ => "ERR " ++ e.id.id
  | _, .error e => "ERR " ++ e.id.id
  | .ok rt, .ok pt =>
    match decodeOutcome rt pt line with
    | .ok o => "OK " ++ encodeOutcome o
    | .error e => "ERR " ++ e.id.id

/-- `line` is a canonical line: read and written back it is unchanged. -/
def inCanon (params line : String) : Bool := inVerdict params line == "OK " ++ line

def outCanon (ret post line : String) : Bool := outVerdict ret post line == "OK " ++ line

def inErr (params line id : String) : Bool := inVerdict params line == "ERR " ++ id

def outErr (ret post line id : String) : Bool := outVerdict ret post line == "ERR " ++ id

/-! ## Input lines: the values -/

-- `int`: zero, one, minus one, the ends and their neighbours.
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[0]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[1]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[-1]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[2147483647]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[2147483646]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[-2147483648]}"#
#guard inCanon "I" r#"{"v":"achates-value/0.1","args":[-2147483647]}"#
-- `long`: a decimal string, also where a JSON number would lose precision (2^53 and its neighbours).
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["0"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["-1"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["2147483648"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["-2147483649"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["9007199254740991"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["9007199254740992"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["9007199254740993"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["-9007199254740993"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["9223372036854775807"]}"#
#guard inCanon "J" r#"{"v":"achates-value/0.1","args":["-9223372036854775808"]}"#
-- `boolean`, no arguments, and several arguments in the order of the descriptor.
#guard inCanon "Z" r#"{"v":"achates-value/0.1","args":[true]}"#
#guard inCanon "Z" r#"{"v":"achates-value/0.1","args":[false]}"#
#guard inCanon "" r#"{"v":"achates-value/0.1","args":[]}"#
#guard inCanon "IJZ" r#"{"v":"achates-value/0.1","args":[-2147483648,"9223372036854775807",true]}"#
#guard inCanon "JIJ" r#"{"v":"achates-value/0.1","args":["-1",-1,"1"]}"#
-- Valid but not canonical: whitespace, member order, an escape. The writer gives the canonical form.
#guard inVerdict "IJ" "  {  \"v\" : \"achates-value/0.1\" ,\t\"args\" : [ 1 , \"2\" ]  }\r" ==
  r#"OK {"v":"achates-value/0.1","args":[1,"2"]}"#
#guard inVerdict "I" r#"{"args":[7],"v":"achates-value/0.1"}"# == r#"OK {"v":"achates-value/0.1","args":[7]}"#
#guard inVerdict "J" r#"{"v":"achates-value/0.1","args":["\u0031\u0032"]}"# ==
  r#"OK {"v":"achates-value/0.1","args":["12"]}"#
#guard inVerdict "I" r#"{"\u0076":"achates-value/0.1","ar\u0067s":[7]}"# ==
  r#"OK {"v":"achates-value/0.1","args":[7]}"#

/-! ## Input lines: the errors, one or more for each id -/

-- `syntax`: not JSON, not an object, bad number grammar, junk after the object, nesting.
#guard inErr "I" "" "syntax"
#guard inErr "I" "not json" "syntax"
#guard inErr "I" "[1]" "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1]} x"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1]}{"v":"achates-value/0.1","args":[1]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[01]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[+1]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[0x10]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1_000]}"# "syntax"
#guard inErr "II" r#"{"v":"achates-value/0.1","args":[1,2,]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1]"# "syntax"
#guard inErr "I" r#"{'v':'achates-value/0.1','args':[1]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[NaN]}"# "syntax"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\x"]}"# "syntax"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\u００３１"]}"# "syntax"
#guard inErr "I" "{\"v\":\"achates-value/0.1\",\"args\":[1]}\n" "syntax"
-- Nesting: 32 levels of `args` are read (a `type-mismatch` here, as an `int` is not an array), a 33rd is
-- a `syntax` error (section 9). The Java codec has the same boundary.
#guard inErr "I" (r#"{"v":"achates-value/0.1","args":"# ++ String.join (List.replicate 32 "[") ++
  String.join (List.replicate 32 "]") ++ "}") "type-mismatch"
#guard inErr "I" (r#"{"v":"achates-value/0.1","args":"# ++ String.join (List.replicate 33 "[") ++
  String.join (List.replicate 33 "]") ++ "}") "syntax"
-- The JSON grammar and no more: a character that is not a digit does not become one, a literal is the
-- whole word, a number has its digits after a point and an exponent.
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1:2]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1/2]}"# "syntax"
#guard inErr "Z" r#"{"v":"achates-value/0.1","args":[trux]}"# "syntax"
#guard inErr "Z" r#"{"v":"achates-value/0.1","args":[fals3]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[nul1]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1.]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1e]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1e+]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[.5]}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[-]}"# "syntax"
-- Strings: a raw control character is `syntax`, also a tab; an escape is read, and an unknown one is `syntax`.
#guard inErr "J" "{\"v\":\"achates-value/0.1\",\"args\":[\"\x01\"]}" "syntax"
#guard inErr "J" "{\"v\":\"achates-value/0.1\",\"args\":[\"\x1f\"]}" "syntax"
#guard inErr "J" "{\"v\":\"achates-value/0.1\",\"args\":[\"\t5\"]}" "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","\u00g1":[1]}"# "syntax"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\u002"]}"# "syntax"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\q"]}"# "syntax"
-- `\/` is a slash (so a long that is one is a `number-format`, not a `syntax` error).
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\/"]}"# "number-format"
-- Hex digits of `\u`, upper and lower case, in the names and the version string.
#guard inVerdict "I" r#"{"v":"achates\u002dvalue\u002F0.1","args":[1]}"# == r#"OK {"v":"achates-value/0.1","args":[1]}"#
#guard inVerdict "I" r#"{"v":"achates\u002Dvalue\u002f0.1","args":[1]}"# == r#"OK {"v":"achates-value/0.1","args":[1]}"#
#guard inVerdict "I" r#"{"v":"achates-value/0.1","\u0061rgs":[1]}"# == r#"OK {"v":"achates-value/0.1","args":[1]}"#
-- A surrogate escape is not any character a `\uxxxx` escape can give: these two names are different, so the
-- line has no duplicate member (an unknown one, as in the Java codec).
#guard inErr "I" r#"{"v":"achates-value/0.1","\ud800":1,"\u0000":2,"args":[1]}"# "unknown-member"
-- Duplicates: found at the second occurrence, once its value has been read, and before what follows.
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1],"args":[}"# "syntax"
#guard inErr "I" r#"{"v":"achates-value/0.1","v":"achates-value/0.1" junk"# "duplicate-member"
#guard inErr "I" r#"{"v":"achates-value/0.1","v":"achates-value/0.1","args":[1]}"# "duplicate-member"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1],"args":[1]}"# "duplicate-member"
#guard inErr "I" r#"{"args":[1]}"# "version"
#guard inErr "I" r#"{"v":"achates-value/0.2","args":[1]}"# "version"
#guard inErr "I" r#"{"v":1,"args":[1]}"# "version"
-- `version` is found before `unknown-member`.
#guard inErr "I" r#"{"v":"achates-value/9","id":1,"args":[1]}"# "version"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1],"id":1}"# "unknown-member"
#guard inErr "I" r#"{"v":"achates-value/0.1"}"# "missing-member"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":1}"# "type-mismatch"
#guard inErr "II" r#"{"v":"achates-value/0.1","args":[1]}"# "arity"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1,2]}"# "arity"
#guard inErr "" r#"{"v":"achates-value/0.1","args":[0]}"# "arity"
-- `arity` is found before the values are read.
#guard inErr "I" r#"{"v":"achates-value/0.1","args":["x",2147483648]}"# "arity"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":["5"]}"# "type-mismatch"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[true]}"# "type-mismatch"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[null]}"# "type-mismatch"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[[1]]}"# "type-mismatch"
-- A long is never a JSON number, a boolean never a number.
#guard inErr "J" r#"{"v":"achates-value/0.1","args":[5]}"# "type-mismatch"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":[9223372036854775807]}"# "type-mismatch"
#guard inErr "Z" r#"{"v":"achates-value/0.1","args":[1]}"# "type-mismatch"
#guard inErr "Z" r#"{"v":"achates-value/0.1","args":["true"]}"# "type-mismatch"
-- `number-format`: a number that is not the canonical spelling of an integer.
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1.0]}"# "number-format"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1e3]}"# "number-format"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[1E0]}"# "number-format"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[-0]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":[""]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["+5"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["05"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["-0"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":[" 5"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["0x10"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["1_000"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["-"]}"# "number-format"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["\u0661"]}"# "number-format"
-- `range`: one past each end, and far past it. Nothing wraps.
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[2147483648]}"# "range"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[-2147483649]}"# "range"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[4294967296]}"# "range"
#guard inErr "I" r#"{"v":"achates-value/0.1","args":[99999999999999999999]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["9223372036854775808"]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["-9223372036854775809"]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["18446744073709551616"]}"# "range"
#guard inErr "IJ" r#"{"v":"achates-value/0.1","args":[1,"9223372036854775808"]}"# "range"
-- The spelling of `MIN` is the longest one (20 characters); one more character is out of range, and
-- a very long number is refused at once (converting these 100,000 digits takes seconds).
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["-9223372036854775809"]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["10000000000000000000"]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["-10000000000000000000"]}"# "range"
#guard inErr "J" r#"{"v":"achates-value/0.1","args":["00000000000000000001"]}"# "number-format"
#guard inErr "I" (r#"{"v":"achates-value/0.1","args":["# ++ String.ofList (List.replicate 100000 '1') ++ "]}") "range"
#guard inErr "J" (r#"{"v":"achates-value/0.1","args":[""# ++ String.ofList (List.replicate 100000 '1') ++ "\"]}") "range"
#guard inErr "J" (r#"{"v":"achates-value/0.1","args":[""# ++ String.ofList ('0' :: List.replicate 100000 '1') ++ "\"]}") "number-format"
-- `unsupported-type`: found when the descriptor is read, before any line. (`B`, `S`, `C` and arrays
-- were here until M3-T16b: the bridge reads them now, `AchatesProof/BridgeM3.lean`.)
#guard inErr "F" r#"{"v":"achates-value/0.1","args":[1]}"# "unsupported-type"
#guard inErr "D" r#"{"v":"achates-value/0.1","args":[1]}"# "unsupported-type"
#guard inErr "V" r#"{"v":"achates-value/0.1","args":[1]}"# "unsupported-type"
#guard inErr "Ljava/lang/String;" r#"{"v":"achates-value/0.1","args":[1]}"# "unsupported-type"
#guard inErr "[" r#"{"v":"achates-value/0.1","args":[[1]]}"# "unsupported-type"

/-! ## Output lines: the kinds -/

#guard outCanon "I" "" r#"{"v":"achates-value/0.1","ok":0,"post":[]}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","ok":-2147483648,"post":[]}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","ok":2147483647,"post":[]}"#
#guard outCanon "J" "" r#"{"v":"achates-value/0.1","ok":"9007199254740993","post":[]}"#
#guard outCanon "J" "" r#"{"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}"#
#guard outCanon "Z" "" r#"{"v":"achates-value/0.1","ok":true,"post":[]}"#
#guard outCanon "Z" "" r#"{"v":"achates-value/0.1","ok":false,"post":[]}"#
#guard outCanon "V" "" r#"{"v":"achates-value/0.1","ok":null,"post":[]}"#
#guard outCanon "I" "I" r#"{"v":"achates-value/0.1","ok":3,"post":[-4]}"#
#guard outCanon "V" "JZ" r#"{"v":"achates-value/0.1","ok":null,"post":["5",false]}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException"}"#
#guard outCanon "J" "" r#"{"v":"achates-value/0.1","throw":"ex.MyException"}"#
#guard outCanon "Z" "" r#"{"v":"achates-value/0.1","throw":"p.Outer$Inner"}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","throw":"Boom"}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","timeout":true}"#
#guard outCanon "J" "" r#"{"v":"achates-value/0.1","div":true}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","fail":"stack-overflow"}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","fail":"out-of-memory"}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","fail":"crash"}"#
#guard outCanon "I" "" r#"{"v":"achates-value/0.1","fail":"bad-class-name"}"#
#guard outVerdict "I" "" " { \"v\" : \"achates-value/0.1\" , \"ok\" : 5 , \"post\" : [ ] } " ==
  r#"OK {"v":"achates-value/0.1","ok":5,"post":[]}"#
#guard outVerdict "I" "" r#"{"post":[],"ok":5,"v":"achates-value/0.1"}"# ==
  r#"OK {"v":"achates-value/0.1","ok":5,"post":[]}"#

/-! ## Output lines: the errors -/

#guard outErr "I" "" "" "syntax"
#guard outErr "I" "" "5" "syntax"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1,"ok":1,"post":[]}"# "duplicate-member"
#guard outErr "I" "" r#"{"v":"achates-value/0.0","timeout":true}"# "version"
#guard outErr "I" "" r#"{"timeout":true}"# "version"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","timeout":true,"why":"slow"}"# "unknown-member"
-- The old key for an exception is not accepted.
#guard outErr "I" "" r#"{"v":"achates-value/0.1","threw":"java.lang.ArithmeticException"}"# "unknown-member"
#guard outErr "I" "" r#"{"v":"achates-value/0.1"}"# "bad-outcome"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1,"throw":"java.lang.ArithmeticException","post":[]}"# "bad-outcome"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","timeout":true,"div":true}"# "bad-outcome"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException","post":[]}"# "bad-outcome"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","timeout":true,"post":[]}"# "bad-outcome"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1}"# "missing-member"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1,"post":1}"# "type-mismatch"
-- An outcome kind is never a value of the result type.
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":null,"post":[]}"# "type-mismatch"
#guard outErr "V" "" r#"{"v":"achates-value/0.1","ok":0,"post":[]}"# "type-mismatch"
#guard outErr "J" "" r#"{"v":"achates-value/0.1","ok":5,"post":[]}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":"throw","post":[]}"# "type-mismatch"
#guard outErr "Z" "" r#"{"v":"achates-value/0.1","ok":1,"post":[]}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","timeout":false}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","timeout":1}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","div":"yes"}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":1}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":null}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","fail":1}"# "type-mismatch"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":2147483648,"post":[]}"# "range"
#guard outErr "J" "" r#"{"v":"achates-value/0.1","ok":"9223372036854775808","post":[]}"# "range"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1.0,"post":[]}"# "number-format"
#guard outErr "J" "" r#"{"v":"achates-value/0.1","ok":"01","post":[]}"# "number-format"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","ok":1,"post":[2]}"# "arity"
#guard outErr "I" "I" r#"{"v":"achates-value/0.1","ok":1,"post":[]}"# "arity"
#guard outErr "I" "I" r#"{"v":"achates-value/0.1","ok":1,"post":["2"]}"# "type-mismatch"
#guard outErr "I" "I" r#"{"v":"achates-value/0.1","ok":1,"post":[2147483648]}"# "range"
-- `bad-class-name`: an exception class is an ASCII binary name.
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":""}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"java/lang/ArithmeticException"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"java.lang."}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":".Foo"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a..B"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"1Abc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a.B c"}"# "bad-class-name"
#guard outErr "I" "" "{\"v\":\"achates-value/0.1\",\"throw\":\"p.\u00c9xception\"}" "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"p.\u00c9xception"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"\ud800"}"# "bad-class-name"
-- Every escape is decoded: a class name with a backspace, form feed, newline, return, tab, slash, quote or
-- backslash in it is not a name, where a reader that kept the letter after the backslash would accept it.
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\bc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\fc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\nc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\rc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\tc"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\/c"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\"c"}"# "bad-class-name"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","throw":"a\\c"}"# "bad-class-name"
-- And an escaped name that is a name is read as the name, and written without the escapes.
#guard outVerdict "I" "" r#"{"v":"achates-value/0.1","throw":"\u0041b\u0063"}"# ==
  r#"OK {"v":"achates-value/0.1","throw":"Abc"}"#
#guard outErr "I" "" r#"{"v":"achates-value/0.1","fail":"boom"}"# "bad-fail-code"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","fail":""}"# "bad-fail-code"
#guard outErr "I" "" r#"{"v":"achates-value/0.1","fail":"Crash"}"# "bad-fail-code"
#guard outErr "F" "" r#"{"v":"achates-value/0.1","ok":1,"post":[]}"# "unsupported-type"

/-! ## The names of errors -/

#guard ErrorId.all.length == 13
#guard (ErrorId.all.map ErrorId.id).eraseDups.length == 13
#guard ErrorId.ofId? "number-format" == some .numberFormat
#guard ErrorId.ofId? "bad-fail-codes" == none
#guard isClassName "java.lang.ArithmeticException"
#guard isClassName "p.Outer$Inner" && isClassName "$" && isClassName "_" && isClassName "a.b$c_d9"
#guard !isClassName "" && !isClassName "a." && !isClassName ".a" && !isClassName "a..b"
#guard !isClassName "1a" && !isClassName "a b" && !isClassName "a-b" && !isClassName "\u0100"

/-! ## The writer -/

-- A `throw` of a class the format cannot carry is written as the `fail` the format prescribes.
#guard encodeOutcome (.throw "p.\u00c9xception") == r#"{"v":"achates-value/0.1","fail":"bad-class-name"}"#
#guard encodeOutcome (.throw "a..b") == r#"{"v":"achates-value/0.1","fail":"bad-class-name"}"#
#guard encodeOutcome (.throw "java.lang.ArithmeticException") ==
  r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException"}"#
#guard encodeOutcome .timeout == r#"{"v":"achates-value/0.1","timeout":true}"#
#guard encodeOutcome .div == r#"{"v":"achates-value/0.1","div":true}"#
#guard encodeOutcome (.ok none []) == r#"{"v":"achates-value/0.1","ok":null,"post":[]}"#

/-! ## The typed layer, as generated code uses it

A modeled call: the `ldiv` of the runtime on the two arguments of a line. -/

/-- `static long q(long a, long b) { return a / b; }`, as the emitter will write it. -/
def q (a b : JLong) : JResult JLong := Java.ldiv a b

/-- `static int neg(int a) { return -a; }`. -/
def neg (a : JInt) : JResult JInt := .ok (Java.ineg a)

/-- `static boolean both(boolean a, boolean b)`, the two booleans entering as ints (D10). -/
def both (a b : Bool) : JResult Bool :=
  .ok (Java.toBool (Java.iand (Java.ofBool a) (Java.ofBool b)))

/-- `static void nop(int a)`. -/
def nop (_ : JInt) : JResult Unit := .ok ()

/-- `OK <line>` or `ERR <id>` for the answer of `respond`. -/
def answer : Except ValueError String → String
  | .ok line => "OK " ++ line
  | .error e => "ERR " ++ e.id.id

private def callQ := respond (ps := JLong × JLong × Unit) (β := JLong) fun (a, b, _) => q a b

#guard answer (callQ r#"{"v":"achates-value/0.1","args":["7","-2"]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":"-3","post":[]}"#
-- The zero divisor throws, whatever the dividend; `MIN / -1` is `MIN` and does not throw.
#guard answer (callQ r#"{"v":"achates-value/0.1","args":["7","0"]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException"}"#
#guard answer (callQ r#"{"v":"achates-value/0.1","args":["0","0"]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException"}"#
#guard answer (callQ r#"{"v":"achates-value/0.1","args":["-9223372036854775808","-1"]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":"-9223372036854775808","post":[]}"#
-- A bad input line is an error, not an outcome: no value is guessed.
#guard (answer (callQ r#"{"v":"achates-value/0.1","args":["7"]}"#)).startsWith "ERR "
#guard (answer (callQ r#"{"v":"achates-value/0.1","args":[7,"0"]}"#)).startsWith "ERR "
#guard (answer (callQ r#"{"v":"achates-value/0.1","args":["7","9223372036854775808"]}"#)).startsWith "ERR "
#guard answer (respond (ps := JInt × Unit) (β := JInt) (fun (a, _) => neg a)
    r#"{"v":"achates-value/0.1","args":[-2147483648]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":-2147483648,"post":[]}"#
#guard answer (respond (ps := Bool × Bool × Unit) (β := Bool) (fun (a, b, _) => both a b)
    r#"{"v":"achates-value/0.1","args":[true,false]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":false,"post":[]}"#
#guard answer (respond (ps := Bool × Bool × Unit) (β := Bool) (fun (a, b, _) => both a b)
    r#"{"v":"achates-value/0.1","args":[true,true]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":true,"post":[]}"#
#guard answer (respond (ps := JInt × Unit) (β := Unit) (fun (a, _) => nop a)
    r#"{"v":"achates-value/0.1","args":[1]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":null,"post":[]}"#
-- Parameters of three different types, in the order of the descriptor `(IJZ)J`.
#guard answer (respond (ps := JInt × JLong × Bool × Unit) (β := JLong)
    (fun (a, b, c, _) => .ok (if c then Java.ladd (Java.i2l a) b else b))
    r#"{"v":"achates-value/0.1","args":[-1,"5",true]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":"4","post":[]}"#
#guard answer (respond (ps := JInt × JLong × Bool × Unit) (β := JLong)
    (fun (a, b, c, _) => .ok (if c then Java.ladd (Java.i2l a) b else b))
    r#"{"v":"achates-value/0.1","args":[-1,"5",false]}"#) ==
  "OK " ++ r#"{"v":"achates-value/0.1","ok":"5","post":[]}"#
-- The same line against the wrong types is an error.
#guard (answer (respond (ps := JLong × JInt × Bool × Unit) (β := JLong)
    (fun (a, _, _, _) => .ok a) r#"{"v":"achates-value/0.1","args":[-1,"5",true]}"#)).startsWith "ERR "
#guard encodeResult (JResult.div : JResult JInt) == r#"{"v":"achates-value/0.1","div":true}"#
#guard encodeResult (JResult.throw JExn.arithmeticException : JResult JInt) ==
  r#"{"v":"achates-value/0.1","throw":"java.lang.ArithmeticException"}"#
#guard encodeResult (JResult.ok (3#32 : JInt)) == r#"{"v":"achates-value/0.1","ok":3,"post":[]}"#

/-! ## Axioms

The reader and the writer depend on the core's three axioms at most (`sorryAx` would show here), and
so do the two theorems that nothing wraps. -/

/-- info: 'Bridge.Json.parse' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.Json.parse

/-- info: 'Bridge.decodeInput' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.decodeInput

/-- info: 'Bridge.decodeOutcome' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.decodeOutcome

/-- info: 'Bridge.encodeOutcome' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.encodeOutcome

/-- info: 'Bridge.respond' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.respond

/-- info: 'intOfInteger_toInt' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms intOfInteger_toInt

/-- info: 'longOfInteger_toInt' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms longOfInteger_toInt

/-! ## The loop around the entries (`Bridge.Serve`)

`getLine` keeps the `\n` of a line, and the entries are given a line without it. `chomp` removes one
`\n` and nothing else, so a blank line reaches the reader as the empty string (a syntax error) and a
line that ends in `\r` keeps it (JSON white space). The end of the input is the empty string from
`getLine`, which the loop tests before it calls `chomp`. -/

#guard chomp "abc\n" == "abc"
#guard chomp "abc" == "abc"
#guard chomp "\n" == ""
#guard chomp "" == ""
#guard chomp "a\n\n" == "a\n"
#guard chomp "a\r\n" == "a\r"
#guard chomp "héllo\n" == "héllo"

/-- A registry entry is what `respond` makes of a method (here a method of one `int` parameter). -/
def idEntry : Entry := fun line => respond (fun (args : JInt × Unit) => (JResult.ok args.1 : JResult JInt)) line

#guard match idEntry "{\"v\":\"achates-value/0.1\",\"args\":[-7]}" with
  | .ok out => out == "{\"v\":\"achates-value/0.1\",\"ok\":-7,\"post\":[]}"
  | .error _ => false
#guard match idEntry "{\"v\":\"achates-value/0.1\",\"args\":[]}" with
  | .error e => e.id == .arity
  | .ok _ => false
#guard match idEntry "" with
  | .error e => e.id == .syntaxError
  | .ok _ => false

/-- info: 'Bridge.serve' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.serve
