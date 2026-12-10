import AchatesProof.Bridge

/-!
# `Bridge.Json` for the M3 values: checks (M3-T16b)

`AchatesExec/Bridge/Json.lean` reads and writes `B`, `S`, `C`, arrays, `void` outcomes and `post`
(`docs/value-format.md`, sections 2 to 4 and 6). This module holds

* theorems: a `byte`, `short` or `char` that was read is the integer that was written (not a wrapped
  one); a value that was read has the type it was read against, all the way down (`readVal_hasTy`);
  the typed layer's values come back (`Ty.ofVal_toVal`);
* `#guard`s over the descriptors, over the typed layer by format type (`respondOn`: a `short` and a
  `char` entry read different ranges, a written array comes back in `post`, a `void` method that
  writes nothing, a return of the null array) and over the linear duplicate check;
* every line of `tests/values/achates-value-0.1-m3.ndjson`, as guards, in `BridgeM3Vectors.lean`
  (generated from the file by `docs/notes/value-bridge-m3/gen_guards.py`).
-/

open Bridge

/-! ## Integers of the narrow types -/

/-- What a `byte` that was read is: the integer that was written, not a wrapped one. -/
theorem byteOfInteger_toInt {i : Int} {v : JByte} (h : byteOfInteger i = .ok v) : v.toInt = i := by
  unfold byteOfInteger at h
  split at h
  · rename_i hr
    cases h
    rw [BitVec.toInt_ofInt]
    simp only [Int.bmod]
    omega
  · simp [fail] at h

/-- The same for a `short`. -/
theorem shortOfInteger_toInt {i : Int} {v : JShort} (h : shortOfInteger i = .ok v) : v.toInt = i := by
  unfold shortOfInteger at h
  split at h
  · rename_i hr
    cases h
    rw [BitVec.toInt_ofInt]
    simp only [Int.bmod]
    omega
  · simp [fail] at h

/-- A `char` is unsigned: what was read is the integer that was written, as a natural number. -/
theorem charOfInteger_toNat {i : Int} {v : JChar} (h : charOfInteger i = .ok v) : (v.toNat : Int) = i := by
  unfold charOfInteger at h
  split at h
  · rename_i hr
    cases h
    rw [BitVec.toNat_ofInt]
    omega
  · simp [fail] at h

/-- An integer outside `byte` is an error, never a value. -/
theorem byteOfInteger_out_of_range {i : Int} (h : ¬ (-128 ≤ i ∧ i ≤ 127)) :
    ∃ e, byteOfInteger i = .error e := by
  simp [byteOfInteger, h, fail]

theorem shortOfInteger_out_of_range {i : Int} (h : ¬ (-32768 ≤ i ∧ i ≤ 32767)) :
    ∃ e, shortOfInteger i = .error e := by
  simp [shortOfInteger, h, fail]

theorem charOfInteger_out_of_range {i : Int} (h : ¬ (0 ≤ i ∧ i ≤ 65535)) :
    ∃ e, charOfInteger i = .error e := by
  simp [charOfInteger, h, fail]

/-- Every in-range integer is read: the range tests are exactly the ranges of the types. -/
theorem byteOfInteger_in_range {i : Int} (h : -128 ≤ i ∧ i ≤ 127) : ∃ v, byteOfInteger i = .ok v := by
  simp [byteOfInteger, h]

theorem shortOfInteger_in_range {i : Int} (h : -32768 ≤ i ∧ i ≤ 32767) :
    ∃ v, shortOfInteger i = .ok v := by
  simp [shortOfInteger, h]

theorem charOfInteger_in_range {i : Int} (h : 0 ≤ i ∧ i ≤ 65535) : ∃ v, charOfInteger i = .ok v := by
  simp [charOfInteger, h]

/-! ## The values the reader makes have the types they were read against -/

/- A value has the type `t` all the way down: an array has its element type and every element has it
(`Val.ty` looks at the outermost constructor only). -/
mutual
def Bridge.Val.hasTy : Val → Ty → Bool
  | .bool _, .bool => true
  | .byte _, .byte => true
  | .short _, .short => true
  | .char _, .char => true
  | .int _, .int => true
  | .long _, .long => true
  | .null e, .arr t => e == t
  | .arr e items, .arr t => e == t && items.attach.all fun ⟨x, _⟩ => Val.hasTy x t
  | .nullObj c fs, .obj d gs => c == d && fs == gs
  | .obj fs, .obj _ gs => Bridge.Val.fieldsHaveTy fs gs
  | .nullObj c fs, .node d gs => c == d && fs == gs
  | .obj [(name, value)], .node _ gs => gs.attach.any fun ⟨(tag, ty), _⟩ => name == tag && value.hasTy ty
  | _, _ => false

def Bridge.Val.fieldsHaveTy : List (String × Val) → List (String × Ty) → Bool
  | [], [] => true
  | (name, v) :: fs, (field, t) :: gs => name == field && v.hasTy t && Bridge.Val.fieldsHaveTy fs gs
  | _, _ => false
end

/-- If every node that `rd` reads gives a value with the property, so does every element that
`readEach` returns. -/
theorem readEach_all {α : Type} (p : α → Prop) (rd : String → Json.Node → Except ValueError α)
    (hrd : ∀ w n x, rd w n = .ok x → p x) (what : String) :
    ∀ (nodes : List Json.Node) (k : Nat) (acc l : List α),
      (∀ x ∈ acc, p x) → readEach rd what k acc nodes = .ok l → ∀ x ∈ l, p x
  | [], k, acc, l, hacc, h => by
    simp only [readEach, Except.ok.injEq] at h
    subst h
    intro x hx
    exact hacc x (List.mem_reverse.mp hx)
  | n :: ns, k, acc, l, hacc, h => by
    simp only [readEach] at h
    split at h
    · simp at h
    · rename_i v hv
      refine readEach_all p rd hrd what ns (k + 1) (v :: acc) l ?_ h
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact hrd _ _ _ hv
      · exact hacc x hx

/-- The reader of a narrow integer: when it succeeds the value is `mk` of a converted integer. -/
theorem bind_map_ok {β : Type} {e : Except ValueError Int} {conv : Int → Except ValueError β}
    {mk : β → Val} {v : Val} (h : e.bind (fun i => (conv i).map mk) = .ok v) : ∃ b, v = mk b := by
  cases e with
  | error e => simp [Except.bind] at h
  | ok i =>
    cases hc : conv i with
    | error e => simp [hc, Except.bind, Except.map] at h
    | ok b => simp [hc, Except.bind, Except.map] at h; exact ⟨b, h.symm⟩

/- **A value that was read has the type it was read against**, all the way down: every element of an
array, rows included. With it the only way that `Args.ofVals` can refuse the values of `decodeInput`
is an array of more than 2^31 - 1 elements (D4's bound: a line of that many elements is far larger
than memory), so the "internal" error of `respondOn` is not an input a harness can send. -/
mutual
theorem readVal_hasTy : ∀ (ty : Ty) (w : String) (n : Json.Node) (v : Val),
    readVal ty w n = .ok v → v.hasTy ty = true
  | .bool, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h <;> (subst h; simp [Bridge.Val.hasTy])
  | .byte, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h
    obtain ⟨b, rfl⟩ := bind_map_ok h
    simp [Bridge.Val.hasTy]
  | .short, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h
    obtain ⟨b, rfl⟩ := bind_map_ok h
    simp [Bridge.Val.hasTy]
  | .char, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h
    obtain ⟨b, rfl⟩ := bind_map_ok h
    simp [Bridge.Val.hasTy]
  | .int, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h
    obtain ⟨b, rfl⟩ := bind_map_ok h
    simp [Bridge.Val.hasTy]
  | .long, w, n, v, h => by
    cases n <;> simp [readVal, mismatch, fail] at h
    rename_i text
    split at h
    · simp at h
    · split at h
      · simp at h
      · cases hb : longOfInteger (integerOfCanonical text) with
        | error e => simp [hb, Except.map] at h
        | ok b => simp [hb, Except.map] at h; subst h; simp [Bridge.Val.hasTy]
  | .arr elem, w, n, v, h => by
    cases n with
    | null => simp [readVal] at h; subst h; simp [Bridge.Val.hasTy]
    | arr items =>
      simp only [readVal] at h
      cases hr : readEach (fun w n => readVal elem w n) w 0 [] items with
      | error e => simp [hr, Except.map] at h
      | ok l =>
        simp [hr, Except.map] at h
        subst h
        have := readEach_all (fun x => x.hasTy elem = true) (fun w n => readVal elem w n)
          (fun w n x hx => readVal_hasTy elem w n x hx) w items 0 [] l (by simp) hr
        simp [Bridge.Val.hasTy]
        intro x hx
        exact this x hx
    | _ => simp [readVal, mismatch, fail] at h

  | .obj cls fields, w, n, v, h => by
    cases n with
    | null => simp [readVal] at h; subst h; simp [Bridge.Val.hasTy]
    | obj members =>
      simp only [readVal] at h
      split at h
      · simp [fail] at h
      · split at h
        · simp [fail] at h
        · cases hr : readObjectFields fields w members with
          | error e => simp [hr, Except.map] at h
          | ok fs =>
            simp [hr, Except.map] at h
            subst h
            simpa only [Bridge.Val.hasTy] using readObjectFields_hasTy fields w members fs hr
    | _ => simp [readVal, mismatch, fail] at h

  | .node cls variants, w, n, v, h => by
    cases n with
    | null => simp [readVal] at h; subst h; simp [Bridge.Val.hasTy]
    | obj members =>
      cases members with
      | nil => simp [readVal, fail] at h
      | cons member rest =>
        cases rest with
        | nil =>
          obtain ⟨name, payload⟩ := member
          simp only [readVal] at h
          obtain ⟨value, ty, rfl, mem, typed⟩ := readNodeVariant_hasTy variants name w payload v h
          simp only [Bridge.Val.hasTy, List.any_eq_true]
          exact ⟨⟨(name, ty), mem⟩, by simp [typed]⟩
        | cons _ _ => simp [readVal, fail] at h
    | _ => simp [readVal, mismatch, fail] at h

theorem readNodeVariant_hasTy : ∀ (vs : List (String × Ty)) (name w : String) (payload : Json.Node) (v : Val),
    readNodeVariant vs name w payload = .ok v →
    ∃ value ty, v = .obj [(name, value)] ∧ (name, ty) ∈ vs ∧ value.hasTy ty = true
  | [], name, w, payload, v, h => by simp [readNodeVariant, fail] at h
  | (tag, ty) :: vs, name, w, payload, v, h => by
    simp only [readNodeVariant] at h
    split at h
    · rename_i eq
      subst tag
      cases payload with
      | obj members =>
        cases hr : readVal ty (w ++ "." ++ name) (.obj members) with
        | error e => simp [hr, Except.map] at h
        | ok value =>
          simp [hr, Except.map] at h
          subst v
          exact ⟨value, ty, rfl, by simp, readVal_hasTy ty _ _ _ hr⟩
      | _ => simp [mismatch, fail] at h
    · obtain ⟨value, t, rfl, mem, typed⟩ := readNodeVariant_hasTy vs name w payload v h
      exact ⟨value, t, rfl, by simp [mem], typed⟩

theorem readObjectFields_hasTy : ∀ (ts : List (String × Ty)) (w : String) (members : List (String × Json.Node)) (fs : List (String × Val)),
    readObjectFields ts w members = .ok fs → Bridge.Val.fieldsHaveTy fs ts = true
  | [], w, members, fs, h => by simp [readObjectFields] at h; subst h; simp [Bridge.Val.fieldsHaveTy]
  | (name, t) :: ts, w, members, fs, h => by
    simp only [readObjectFields] at h
    cases hm : members.lookup name with
    | none => simp only [hm, fail, bind, Except.bind] at h; cases h
    | some node =>
      cases hv : readVal t (w ++ "." ++ name) node with
      | error e => simp only [hm, hv, bind, Except.bind] at h; cases h
      | ok v =>
        cases hr : readObjectFields ts w members with
        | error e => simp only [hm, hv, hr, bind, Except.bind] at h; cases h
        | ok rest =>
          simp only [hm, hv, hr, bind, pure, Except.bind, Except.pure] at h
          cases h
          simp [Bridge.Val.fieldsHaveTy, readVal_hasTy t _ _ _ hv, readObjectFields_hasTy ts _ _ _ hr]
end

/-! ## The typed layer by format type -/

/-- The value of a Lean value has the type it was made for. -/
theorem Ty.toVal_ty : ∀ (t : Ty) (x : t.toType), (t.toVal x).ty = t
  | .bool, _ => rfl
  | .byte, _ => rfl
  | .short, _ => rfl
  | .char, _ => rfl
  | .int, _ => rfl
  | .long, _ => rfl
  | .arr elem, r => by
    cases r with
    | none => rfl
    | some a => rfl

/-- **The typed layer's values come back**: a Lean value of the type `t.toType` is written as a value
and read back as itself. For an array that is every element, the null reference, and the bound of D4
(the length of a `JArray` is at most 2^31 - 1, so the conversion never refuses what it made). -/
theorem Ty.ofVal_toVal : ∀ (t : Ty) (x : t.toType), t.ofVal (t.toVal x) = some x
  | .bool, _ => rfl
  | .byte, _ => rfl
  | .short, _ => rfl
  | .char, _ => rfl
  | .int, _ => rfl
  | .long, _ => rfl
  | .arr elem, r => by
    cases r with
    | none => simp [Ty.toVal, Ty.ofVal]
    | some a =>
      have ih := Ty.ofVal_toVal elem
      obtain ⟨l, hl⟩ := a
      simp only [Ty.toVal, Ty.ofVal, ite_true]
      have : (l.map fun x => Ty.toVal elem x).mapM (fun x => Ty.ofVal elem x) = some l := by
        induction l with
        | nil => rfl
        | cons x xs ihl =>
          simp only [List.map_cons, List.mapM_cons, ih x]
          have := ihl (by simpa using Nat.le_trans (Nat.le_succ _) hl)
          simp [this]
      simp [this, hl]

/-- A value that is an array is never converted to the null reference: where the conversion refuses
(a longer array than D4's bound, an element of another type) it answers `none`, not `some none`. -/
theorem Ty.ofVal_arr_not_null (elem e : Ty) (items : List Val) (r : Option (JArray elem.toType))
    (h : Ty.ofVal (.arr elem) (.arr e items) = some r) : r.isSome = true := by
  simp only [Ty.ofVal] at h
  split at h
  · cases hm : items.mapM (fun x => Ty.ofVal elem x) with
    | none => simp [hm] at h
    | some l =>
      simp only [hm] at h
      split at h
      · simp at h; subst h; rfl
      · simp at h
  · simp at h

/-- A call with a return value and no written parameter is the old shape: `ok` and no `post`. -/
theorem ofCall_value (t : Ty) (x : t.toType) :
    Outcome.ofCall (some t) [] (JResult.ok x) = .ok (some (t.toVal x)) [] := rfl

/-- A `void` method that writes one parameter: no value, the updated array in `post`. -/
theorem ofCall_void_one (t : Ty) (x : t.toType) :
    Outcome.ofCall none [t] (JResult.ok x) = .ok none [t.toVal x] := rfl

/-- A divergence and an exception are the same outcomes as with the old layer. -/
theorem ofCall_div (ret : Option Ty) (ws : List Ty) :
    Outcome.ofCall ret ws JResult.div = .div := rfl

theorem ofCall_throw (ret : Option Ty) (ws : List Ty) (e : JExn) :
    Outcome.ofCall ret ws (JResult.throw e) = .throw e.cls := rfl

/-! ## Descriptors -/

/-- The spellings of the types of a descriptor string, or the id of its error. -/
def tysOf (s : String) : String :=
  match Ty.ofDescriptors s with
  | .ok ts => " ".intercalate (ts.map Ty.spelling)
  | .error e => "ERR " ++ e.id.id

def tyOf (s : String) : String :=
  match Ty.ofSpelling s with
  | .ok t => t.spelling
  | .error e => "ERR " ++ e.id.id

def retOf (s : String) : String :=
  match Ty.ofReturn s with
  | .ok none => "void"
  | .ok (some t) => t.spelling
  | .error e => "ERR " ++ e.id.id

#guard tysOf "" == ""
#guard tysOf "I" == "I"
#guard tysOf "ZBSCIJ" == "Z B S C I J"
#guard tysOf "IJ[I[[B" == "I J [I [[B"
#guard tysOf "[I[I" == "[I [I"
#guard tysOf "[[[[Z" == "[[[[Z"
-- 30 dimensions are read, 31 are not (a line nests its arrays inside 32 levels).
#guard tysOf (String.ofList (List.replicate 30 '[') ++ "J") == String.ofList (List.replicate 30 '[') ++ "J"
#guard tysOf (String.ofList (List.replicate 31 '[') ++ "J") == "ERR unsupported-type"
#guard tysOf "I[" == "ERR unsupported-type"
#guard tysOf "[" == "ERR unsupported-type"
#guard tysOf "[[" == "ERR unsupported-type"
#guard tysOf "F" == "ERR unsupported-type"
#guard tysOf "D" == "ERR unsupported-type"
#guard tysOf "V" == "ERR unsupported-type"
#guard tysOf "[V" == "ERR unsupported-type"
#guard tysOf "[F" == "ERR unsupported-type"
#guard tysOf "Ljava/lang/String;" == "ERR unsupported-type"
#guard tysOf "[Ljava/lang/String;" == "ERR unsupported-type"
#guard tysOf "IF" == "ERR unsupported-type"
#guard tysOf "i" == "ERR unsupported-type"
#guard tysOf " " == "ERR unsupported-type"

#guard tyOf "I" == "I"
#guard tyOf "[[C" == "[[C"
#guard tyOf "" == "ERR unsupported-type"
#guard tyOf "II" == "ERR unsupported-type"
#guard tyOf "[" == "ERR unsupported-type"
#guard tyOf "V" == "ERR unsupported-type"
#guard retOf "V" == "void"
#guard retOf "[V" == "ERR unsupported-type"
#guard retOf "[J" == "[J"
#guard retOf "" == "ERR unsupported-type"
#guard retOf "IJ" == "ERR unsupported-type"

-- Every type of up to 30 dimensions over the six primitive types is read back from its spelling.
#guard (List.range 31).all fun d =>
  [Ty.bool, Ty.byte, Ty.short, Ty.char, Ty.int, Ty.long].all fun b =>
    match Ty.ofSpelling (Ty.wrap d b).spelling, Ty.ofDescriptors (Ty.wrap d b).spelling with
    | .ok t, .ok [t'] => t == Ty.wrap d b && t' == Ty.wrap d b && t.dims == d
    | _, _ => false

-- The first character, for the code that still builds a descriptor from it.
#guard Ty.descriptor .int == 'I'
#guard Ty.descriptor .char == 'C'
#guard Ty.descriptor (.arr .int) == '['
#guard Ty.spelling (.arr (.arr .char)) == "[[C"

-- A single descriptor letter: an array is not one letter.
#guard (Ty.ofDescriptor 'S').toOption == some .short
#guard (Ty.ofDescriptor 'C').toOption == some .char
#guard (Ty.ofDescriptor '[').toOption == none
#guard (Ty.ofDescriptor 'V').toOption == none

/-! ## The typed layer by format type: entries -/

/-- The text of what an entry makes of a line, or the id of its error. -/
def runE (e : Entry) (line : String) : String :=
  match e line with
  | .ok out => out
  | .error err => "ERR " ++ err.id.id

private def pre : String := "{\"v\":\"achates-value/0.1\""

/-- `(C)C`, identity. -/
def echoChar : Entry := fun l => respondOn [.char] (some .char) [] (fun (a : Args [.char]) => .ok a.1) l
/-- `(S)S`, identity. -/
def echoShort : Entry := fun l => respondOn [.short] (some .short) [] (fun (a : Args [.short]) => .ok a.1) l
/-- `(B)B`, identity. -/
def echoByte : Entry := fun l => respondOn [.byte] (some .byte) [] (fun (a : Args [.byte]) => .ok a.1) l

-- `char` is unsigned and written as a number, `short` and `byte` are signed; the same Lean type
-- (`BitVec 16`) is read in two ranges, by the format type.
#guard runE echoChar (pre ++ ",\"args\":[65535]}") == pre ++ ",\"ok\":65535,\"post\":[]}"
#guard runE echoChar (pre ++ ",\"args\":[-1]}") == "ERR range"
#guard runE echoShort (pre ++ ",\"args\":[-32768]}") == pre ++ ",\"ok\":-32768,\"post\":[]}"
#guard runE echoShort (pre ++ ",\"args\":[65535]}") == "ERR range"
#guard runE echoShort (pre ++ ",\"args\":[32768]}") == "ERR range"
#guard runE echoByte (pre ++ ",\"args\":[-128]}") == pre ++ ",\"ok\":-128,\"post\":[]}"
#guard runE echoByte (pre ++ ",\"args\":[128]}") == "ERR range"
#guard runE echoByte (pre ++ ",\"args\":[\"1\"]}") == "ERR type-mismatch"

/-- `([I)I`: the first element (an `int[]` that can be empty or null), the way a method reads it. -/
def first : Entry := fun l =>
  respondOn [.arr .int] (some .int) [] (fun (a : Args [.arr .int]) =>
    match a.1 with
    | none => JResult.throw JExn.nullPointerException
    | some arr => Java.iaload (some arr) 0#32) l

#guard runE first (pre ++ ",\"args\":[[7,8]]}") == pre ++ ",\"ok\":7,\"post\":[]}"
#guard runE first (pre ++ ",\"args\":[[]]}") == pre ++ ",\"throw\":\"java.lang.ArrayIndexOutOfBoundsException\"}"
#guard runE first (pre ++ ",\"args\":[null]}") == pre ++ ",\"throw\":\"java.lang.NullPointerException\"}"
#guard runE first (pre ++ ",\"args\":[[1.5]]}") == "ERR number-format"
#guard runE first (pre ++ ",\"args\":[]}") == "ERR arity"

/-- `([IJ)V` writing its first parameter: `a[0] = 9`. A `void` method with one written parameter
returns that array alone (`Comps [.arr .int] = JArrayRef JInt`). -/
def setFirst : Entry := fun l =>
  respondOn [.arr .int, .long] none [.arr .int]
    (fun (a : Args [.arr .int, .long]) =>
      match Java.iastore a.1 0#32 9#32 with
      | .ok arr => JResult.ok (some arr)
      | .throw e => JResult.throw e
      | .div => JResult.div) l

#guard runE setFirst (pre ++ ",\"args\":[[1,2],\"5\"]}") == pre ++ ",\"ok\":null,\"post\":[[9,2]]}"
#guard runE setFirst (pre ++ ",\"args\":[[],\"5\"]}") == pre ++ ",\"throw\":\"java.lang.ArrayIndexOutOfBoundsException\"}"
#guard runE setFirst (pre ++ ",\"args\":[null,\"5\"]}") == pre ++ ",\"throw\":\"java.lang.NullPointerException\"}"

/-- `([I[Z)I` returning a value and writing both arrays: the product is `JInt × JArrayRef JInt × JArrayRef Bool`
and the value goes to `ok`, the arrays to `post` in parameter order. -/
def retAndTwo : Entry := fun l =>
  respondOn [.arr .int, .arr .bool] (some .int) [.arr .int, .arr .bool]
    (fun (a : Args [.arr .int, .arr .bool]) => JResult.ok (3#32, a.1, a.2.1)) l

#guard runE retAndTwo (pre ++ ",\"args\":[[1],[true,false]]}") == pre ++ ",\"ok\":3,\"post\":[[1],[true,false]]}"
#guard runE retAndTwo (pre ++ ",\"args\":[null,[]]}") == pre ++ ",\"ok\":3,\"post\":[null,[]]}"

/-- `()V` with nothing written: `JResult Unit`. -/
def nothing : Entry := fun l => respondOn [] none [] (fun (_ : Args []) => JResult.ok ()) l
#guard runE nothing (pre ++ ",\"args\":[]}") == pre ++ ",\"ok\":null,\"post\":[]}"

/-- `(I)[I` returning the null array, and an array: `ok:null` is the null array here, and `void` there. -/
def newInts : Entry := fun l =>
  respondOn [.int] (some (.arr .int)) []
    (fun (a : Args [.int]) =>
      if a.1 = 0#32 then JResult.ok none
      else
        match Java.newarrayI a.1 with
        | .ok arr => JResult.ok (some arr)
        | .throw e => JResult.throw e
        | .div => JResult.div) l

#guard runE newInts (pre ++ ",\"args\":[0]}") == pre ++ ",\"ok\":null,\"post\":[]}"
#guard runE newInts (pre ++ ",\"args\":[3]}") == pre ++ ",\"ok\":[0,0,0],\"post\":[]}"
#guard runE newInts (pre ++ ",\"args\":[-1]}") == pre ++ ",\"throw\":\"java.lang.NegativeArraySizeException\"}"

/-- `([[B)[[B` identity: rows can be `null` and of any length. -/
def rows : Entry := fun l =>
  respondOn [.arr (.arr .byte)] (some (.arr (.arr .byte))) []
    (fun (a : Args [.arr (.arr .byte)]) => JResult.ok a.1) l

#guard runE rows (pre ++ ",\"args\":[[[1],null,[]]]}") == pre ++ ",\"ok\":[[1],null,[]],\"post\":[]}"
#guard runE rows (pre ++ ",\"args\":[null]}") == pre ++ ",\"ok\":null,\"post\":[]}"
#guard runE rows (pre ++ ",\"args\":[[[128]]]}") == "ERR range"
#guard runE rows (pre ++ ",\"args\":[[1]]}") == "ERR type-mismatch"

/-- `([C)[C` identity and `([S)[S`: the same Lean type, read in two ranges. -/
def chars : Entry := fun l =>
  respondOn [.arr .char] (some (.arr .char)) [] (fun (a : Args [.arr .char]) => JResult.ok a.1) l
def shorts : Entry := fun l =>
  respondOn [.arr .short] (some (.arr .short)) [] (fun (a : Args [.arr .short]) => JResult.ok a.1) l

#guard runE chars (pre ++ ",\"args\":[[0,65535]]}") == pre ++ ",\"ok\":[0,65535],\"post\":[]}"
#guard runE chars (pre ++ ",\"args\":[[-1]]}") == "ERR range"
#guard runE shorts (pre ++ ",\"args\":[[-32768,32767]]}") == pre ++ ",\"ok\":[-32768,32767],\"post\":[]}"
#guard runE shorts (pre ++ ",\"args\":[[65535]]}") == "ERR range"

-- The output line of a call is read by the same reader: `decodeOutcome` of `encodeOutcome` of a call.
#guard match decodeOutcome (some (.arr .int)) [.arr .int] (encodeOutcome (.ok (some (.arr .int [.int 1#32])) [.arr .int []])) with
  | .ok o => o == .ok (some (.arr .int [.int 1#32])) [.arr .int []]
  | .error _ => false

-- A value converts only to its own type: another element type, another kind, an element of another type.
#guard (Ty.ofVal (.arr .int) (Val.null .long)).isNone
#guard (Ty.ofVal (.arr .int) (Val.null .int)).isSome
#guard (Ty.ofVal (.arr .int) (Val.arr .long [])).isNone
#guard (Ty.ofVal (.arr .int) (Val.arr .int [])).isSome
#guard (Ty.ofVal (.arr .int) (Val.arr .int [Val.long 1#64])).isNone
#guard (Ty.ofVal (.arr (.arr .int)) (Val.arr (.arr .int) [Val.null .long])).isNone
#guard (Ty.ofVal (.arr (.arr .int)) (Val.arr (.arr .int) [Val.null .int, Val.arr .int [Val.int 1#32]])).isSome
#guard (Ty.ofVal .int (Val.long 1#64)).isNone
#guard (Ty.ofVal .short (Val.char 1#16)).isNone
#guard (Ty.ofVal .char (Val.short 1#16)).isNone
#guard (Ty.ofVal .int (Val.null .int)).isNone
#guard (Ty.ofVal (.arr .int) (Val.int 1#32)).isNone
#guard (Args.ofVals [.int, .arr .long] [Val.int 1#32, Val.null .long]).isSome
#guard (Args.ofVals [.int, .arr .long] [Val.null .long, Val.int 1#32]).isNone
#guard (Args.ofVals [.int] []).isNone
#guard (Args.ofVals [] [Val.int 1#32]).isNone

/-! ## Equality and printing of values -/

#guard (Val.arr .int [.int 1#32, .int 2#32]) == (Val.arr .int [.int 1#32, .int 2#32])
#guard (Val.arr .int [.int 1#32]) != (Val.arr .int [.int 2#32])
#guard (Val.arr .int []) != (Val.arr .long [])
#guard (Val.arr .int []) != (Val.null .int)
#guard (Val.null .int) == (Val.null .int)
#guard (Val.null .int) != (Val.null .long)
#guard (Val.short 5#16) != (Val.char 5#16)
#guard (Val.arr (.arr .int) [.null .int, .arr .int [.int 1#32]]) ==
  (Val.arr (.arr .int) [.null .int, .arr .int [.int 1#32]])
#guard (Val.arr (.arr .int) [.null .int, .arr .int [.int 1#32]]) !=
  (Val.arr (.arr .int) [.arr .int [.int 1#32], .null .int])
#guard (reprStr (Val.int 5#32)) == "Bridge.Val.int 0x00000005#32"
#guard (reprStr (Val.arr .int [.int 5#32])) == "Bridge.Val.arr (Bridge.Ty.int) [Bridge.Val.int 0x00000005#32]"

/-! ## The duplicate check is linear

An object of *n* distinct members is read in time proportional to *n*, and a duplicate is found at its
second occurrence, after that member's value and before anything that follows. -/

/-- `"m0":1,"m1":1,…`, `n` members. -/
def manyMembers (n : Nat) : String :=
  ",".intercalate ((List.range n).map fun k => "\"m" ++ toString k ++ "\":1")

private def objectOf (members : String) : String := "{" ++ members ++ "}"

#guard (match Json.parse (objectOf (manyMembers 30000)) with
  | .ok (.obj ms) => ms.length == 30000
  | _ => false)
-- the first and the last of many repeated
#guard (match Json.parse (objectOf (manyMembers 30000 ++ ",\"m0\":2")) with
  | .error e => e.id == .duplicateMember
  | _ => false)
#guard (match Json.parse (objectOf (manyMembers 30000 ++ ",\"m29999\":2")) with
  | .error e => e.id == .duplicateMember
  | _ => false)
-- at the second occurrence: its value is read first (a syntax error in it wins), and what follows it is not
#guard (match Json.parse "{\"a\":1,\"a\":@}" with | .error e => e.id == .syntaxError | _ => false)
#guard (match Json.parse "{\"a\":1,\"a\":2,@}" with | .error e => e.id == .duplicateMember | _ => false)
#guard (match Json.parse "{\"a\":1,\"b\":2,\"a\":3}" with | .error e => e.id == .duplicateMember | _ => false)
-- names are compared whole: a prefix, a longer name and a different case are other names
#guard (match Json.parse "{\"a\":1,\"ab\":2,\"A\":3,\"\":4,\" a\":5}" with
  | .ok (.obj ms) => ms.length == 5
  | _ => false)
-- an inner object has a set of its own
#guard (match Json.parse "{\"a\":{\"a\":1},\"b\":{\"a\":2}}" with | .ok (.obj ms) => ms.length == 2 | _ => false)
#guard (match Json.parse "{\"a\":{\"a\":1,\"a\":2}}" with | .error e => e.id == .duplicateMember | _ => false)
-- the order of members in the result is the order of the text
#guard (match Json.parse "{\"z\":1,\"a\":2,\"m\":3}" with
  | .ok (.obj ms) => ms.map Prod.fst == ["z", "a", "m"]
  | _ => false)

/-! ## Axioms -/

/-- info: 'byteOfInteger_toInt' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms byteOfInteger_toInt

/-- info: 'shortOfInteger_toInt' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms shortOfInteger_toInt

/-- info: 'charOfInteger_toNat' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms charOfInteger_toNat

/-- info: 'readVal_hasTy' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms readVal_hasTy

/-- info: 'Ty.ofVal_toVal' depends on axioms: [propext, Quot.sound] -/
#guard_msgs in
#print axioms Ty.ofVal_toVal

/-- info: 'Bridge.respondOn' depends on axioms: [propext, Classical.choice, Quot.sound] -/
#guard_msgs in
#print axioms Bridge.respondOn

/-- info: 'Ty.ofVal_arr_not_null' depends on axioms: [propext] -/
#guard_msgs in
#print axioms Ty.ofVal_arr_not_null

/-- info: 'Bridge.Val.decEq' does not depend on any axioms -/
#guard_msgs in
#print axioms Bridge.Val.decEq
