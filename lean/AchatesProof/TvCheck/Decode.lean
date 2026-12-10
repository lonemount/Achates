import AchatesProof.TvCheck.Input

/-! A checked, safe reader for the pinned v4.34.1, 64-bit little-endian
`.olean` object graph. No object of the input is mapped or cast to a Lean
value. All values are made by constructors. See m12-t9.md §11.3, §12.3. -/
namespace AchatesProof.TvCheck.OLean
open Lean
variable {α : Type}

structure Object where
  offset : Nat
  size : Nat
  tag : Nat
  fields : Nat
  deriving Inhabited

structure Image where
  bytes : ByteArray
  base : Nat
  starts : ByteArray
  root : Nat
  compareFields : Bool

private def word (b : ByteArray) (off len : Nat) : Nat := Id.run do
  let mut n := 0
  for i in [:len] do n := n * 256 + b[off + len - 1 - i]!.toNat
  return n

private def align (n : Nat) : Nat := (n + 7) / 8 * 8

/-- Object starts are eight-byte aligned file offsets. A byte per slot gives
constant-time membership without retaining a hash-table node per raw object.
Only the walk writes this table, after checking every pointer of an object. -/
private def started (starts : ByteArray) (base p : Nat) : Bool :=
  if p < base then false else
  let off := p - base
  if off % 8 != 0 || off / 8 ≥ starts.size then false
  else starts[off / 8]! == 1

/-- Called only at starts that the complete walk checked. Re-reading the
header avoids storing a second copy of every raw object's header in memory. -/
private def objectAt (b : ByteArray) (off : Nat) : Object := Id.run do
  let tag := word b (off + 7) 1
  let fields := word b (off + 6) 1
  let size := if tag ≤ 243 then word b (off + 4) 2
    else if tag == 246 then 24 + 8 * word b (off + 16) 8
    else if tag == 249 then 32 + word b (off + 16) 8
    else
      let signed := word b (off + 12) 4
      24 + 8 * (if signed < 2^31 then signed else 2^32 - signed)
  return { offset := off, size := align size, tag, fields }

/-- The walk covers even objects in ignored extension state. Every pointer
must be a scalar or an earlier object, including fields we never decode. -/
def walk (bytes : ByteArray) (compareFields : Bool) : Except String Image := do
  unless bytes.size ≥ 96 do throw "short header"
  let version := (Lean.versionString.toUTF8.data.toList.map UInt8.toNat)
  let expected := [111, 108, 101, 97, 110, 2, 1] ++ version
  unless expected.length < 40 do throw "unsupported toolchain header"
  for i in [:40] do
    unless bytes[i]!.toNat == expected[i]?.getD 0 do throw "header version or flags"
  unless bytes.extract 40 80 == Lean.githash.toUTF8 do throw "header githash"
  let base := word bytes 80 8
  let root := word bytes 88 8
  let mut starts := ByteArray.mk (Array.replicate ((bytes.size + 7) / 8) 0)
  let mut off := 96
  let mut last := 0
  while off < bytes.size do
    unless off + 8 ≤ bytes.size do throw s!"short object header at {off}"
    unless word bytes off 4 == 0 do throw s!"reference count at {off}"
    let tag := word bytes (off + 7) 1
    let fields := word bytes (off + 6) 1
    let mut size := word bytes (off + 4) 2
    let mut ptrStart := off + 8
    let mut ptrCount := fields
    if tag ≤ 243 then
      unless size ≥ 8 + fields * 8 do throw s!"constructor size at {off}"
    else if tag == 246 || tag == 249 then
      let head := if tag == 246 then 24 else 32
      unless off + head ≤ bytes.size do throw s!"short array or string at {off}"
      let n := word bytes (off + 8) 8
      unless n ≤ word bytes (off + 16) 8 do throw s!"size exceeds capacity at {off}"
      size := head + word bytes (off + 16) 8 * (if tag == 246 then 8 else 1)
      ptrStart := off + 24
      ptrCount := if tag == 246 then n else 0
    else if tag == 250 then
      unless off + 24 ≤ bytes.size do throw s!"short bignum at {off}"
      let signed := word bytes (off + 12) 4
      let limbs := if signed < 2^31 then signed else 2^32 - signed
      size := 24 + 8 * limbs
      ptrCount := 0
    else throw s!"unsupported object tag {tag} at {off}"
    size := align size
    unless size > 0 && off + size ≤ bytes.size do throw s!"object exceeds file at {off}"
    for i in [:ptrCount] do
      let p := word bytes (ptrStart + 8*i) 8
      unless p % 2 == 1 || started starts base p do
        throw s!"pointer not to an earlier object at {ptrStart + 8*i}"
    starts := starts.set! (off / 8) 1
    last := base + off
    off := off + size
  unless off == bytes.size do throw "walk does not end at file end"
  unless root == last && last != 0 do throw "root is not the last object"
  return { bytes, base, starts, root, compareFields }

inductive Ty where
  | nat | int | string | name | level | expr | literal | dataValue | kv
  | names | levels | rules | pairs | constant | cv | rule
  | syntax | syntaxes | sourceInfo | substring | preresolved | preresolutions | strings
  deriving DecidableEq, Repr

abbrev Ty.Value : Ty → Type
  | .nat => Nat | .int => Int | .string => String | .name => Name
  | .level => Level | .expr => Expr | .literal => Literal
  | .dataValue => DataValue | .kv => KVMap | .names => List Name
  | .levels => List Level | .rules => List RecursorRule
  | .pairs => List (Name × DataValue) | .constant => ConstantInfo
  | .cv => ConstantVal | .rule => RecursorRule
  | .syntax => Syntax | .syntaxes => Array Syntax | .sourceInfo => SourceInfo
  | .substring => Substring.Raw | .preresolved => Syntax.Preresolved
  | .preresolutions => List Syntax.Preresolved | .strings => List String

structure Cache where
  natMap : Std.HashMap Nat (Ty.Value .nat) := {}
  intMap : Std.HashMap Nat (Ty.Value .int) := {}
  stringMap : Std.HashMap Nat (Ty.Value .string) := {}
  nameMap : Std.HashMap Nat (Ty.Value .name) := {}
  levelMap : Std.HashMap Nat (Ty.Value .level) := {}
  exprMap : Std.HashMap Nat (Ty.Value .expr) := {}
  literalMap : Std.HashMap Nat (Ty.Value .literal) := {}
  dataValueMap : Std.HashMap Nat (Ty.Value .dataValue) := {}
  kvMap : Std.HashMap Nat (Ty.Value .kv) := {}
  namesMap : Std.HashMap Nat (Ty.Value .names) := {}
  levelsMap : Std.HashMap Nat (Ty.Value .levels) := {}
  rulesMap : Std.HashMap Nat (Ty.Value .rules) := {}
  pairsMap : Std.HashMap Nat (Ty.Value .pairs) := {}
  constantMap : Std.HashMap Nat (Ty.Value .constant) := {}
  cvMap : Std.HashMap Nat (Ty.Value .cv) := {}
  ruleMap : Std.HashMap Nat (Ty.Value .rule) := {}
  syntaxMap : Std.HashMap Nat (Ty.Value .syntax) := {}
  syntaxesMap : Std.HashMap Nat (Ty.Value .syntaxes) := {}
  sourceInfoMap : Std.HashMap Nat (Ty.Value .sourceInfo) := {}
  substringMap : Std.HashMap Nat (Ty.Value .substring) := {}
  preresolvedMap : Std.HashMap Nat (Ty.Value .preresolved) := {}
  preresolutionsMap : Std.HashMap Nat (Ty.Value .preresolutions) := {}
  stringsMap : Std.HashMap Nat (Ty.Value .strings) := {}

def Cache.values (c : Cache) (t : Ty) : Std.HashMap Nat t.Value :=
  match t with
  | .nat => c.natMap
  | .int => c.intMap
  | .string => c.stringMap
  | .name => c.nameMap
  | .level => c.levelMap
  | .expr => c.exprMap
  | .literal => c.literalMap
  | .dataValue => c.dataValueMap
  | .kv => c.kvMap
  | .names => c.namesMap
  | .levels => c.levelsMap
  | .rules => c.rulesMap
  | .pairs => c.pairsMap
  | .constant => c.constantMap
  | .cv => c.cvMap
  | .rule => c.ruleMap
  | .syntax => c.syntaxMap
  | .syntaxes => c.syntaxesMap
  | .sourceInfo => c.sourceInfoMap
  | .substring => c.substringMap
  | .preresolved => c.preresolvedMap
  | .preresolutions => c.preresolutionsMap
  | .strings => c.stringsMap

/-- Consume the cache before updating a selected map. Passing both the old
cache and a separately updated projection retains the old map during insert,
forcing a bucket-array copy on every memo entry. This match moves its fields. -/
def Cache.insert (c : Cache) (t : Ty) (p : Nat) (v : t.Value) : Cache :=
  match t with
  | .nat =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap.insert p v, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .int =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap.insert p v, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .string =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap.insert p v, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .name =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap.insert p v, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .level =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap.insert p v, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .expr =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap.insert p v, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .literal =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap.insert p v, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .dataValue =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap.insert p v, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .kv =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap.insert p v, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .names =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap.insert p v, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .levels =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap.insert p v, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .rules =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap.insert p v, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .pairs =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap.insert p v, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .constant =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap.insert p v, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .cv =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap.insert p v, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .rule =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap.insert p v, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .syntax =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap.insert p v, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .syntaxes =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap.insert p v, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .sourceInfo =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap.insert p v, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .substring =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap.insert p v, preresolvedMap, preresolutionsMap, stringsMap⟩
  | .preresolved =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap.insert p v, preresolutionsMap, stringsMap⟩
  | .preresolutions =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap.insert p v, stringsMap⟩
  | .strings =>
    let ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap⟩ := c
    ⟨natMap, intMap, stringMap, nameMap, levelMap, exprMap, literalMap, dataValueMap, kvMap, namesMap, levelsMap, rulesMap, pairsMap, constantMap, cvMap, ruleMap, syntaxMap, syntaxesMap, sourceInfoMap, substringMap, preresolvedMap, preresolutionsMap, stringsMap.insert p v⟩
abbrev D := ReaderT Image (StateT Cache (Except String))

private def obj (p : Nat) : D Object := do
  if p % 2 == 1 then throw s!"expected an object, got scalar word {p}"
  let image ← read
  unless started image.starts image.base p do throw s!"expected an object, got word {p}"
  return objectAt image.bytes (p - image.base)

private def shape (p tag fields scalars : Nat) : D Object := do
  let o ← obj p
  unless o.tag == tag && o.fields == fields && o.size ≥ 8 + 8*fields + scalars do
    throw s!"constructor layout at {o.offset}: expected tag {tag}, {fields} pointers, {scalars} scalar bytes"
  return o

private def ptr (o : Object) (i : Nat) : D Nat := do
  unless i < o.fields do throw "pointer field outside object"
  return word (← read).bytes (o.offset + 8 + 8*i) 8

private def scalar (o : Object) (i len : Nat) : D Nat := do
  unless o.offset + 8 + 8*o.fields + i + len ≤ o.offset + o.size do
    throw "scalar field outside object"
  return word (← read).bytes (o.offset + 8 + 8*o.fields + i) len

private def enumeration (n count : Nat) : D Nat := do
  unless n < count do throw s!"enumeration {n} outside 0..{count-1}"
  return n
private def boolean (o : Object) (i : Nat) : D Bool := do
  return (← enumeration (← scalar o i 1) 2) == 1
private def compared (field : String) (stored computed : Nat) : D Unit := do
  if (← read).compareFields && stored != computed then
    throw s!"{field}: stored {stored}, computed {computed}"

private def cached (t : Ty) (p : Nat) (action : D t.Value) : D t.Value := do
  if let some v := (← get).values t |>.get? p then return v
  let v ← try action catch e =>
    if e.startsWith "decode " then throw e
    else throw s!"decode {reprStr t} at {p}: {e}"
  modify fun s => s.insert t p v
  return v

private def hints (p : Nat) : D ReducibilityHints := do
  if p % 2 == 1 then
    match p / 2 with
    | 0 => return .opaque
    | 1 => return .abbrev
    | _ => throw "reducibility hints enumeration"
  let o ← shape p 2 0 4
  return .regular (← scalar o 0 4).toUInt32

private def binder (n : Nat) : D BinderInfo := do
  match ← enumeration n 4 with
  | 0 => return .default | 1 => return .implicit | 2 => return .strictImplicit
  | _ => return .instImplicit

/-- Memoization is keyed by both address and expected type. All recursive
edges were checked by the walk; raw words can never become typed pointers. -/
partial def decode (t : Ty) (p : Nat) : D t.Value :=
  match t with
  | .nat => cached .nat p do
    if p % 2 == 1 then return p / 2
    let o ← obj p
    unless o.tag == 250 do throw "expected natural bignum"
    let b := (← read).bytes
    let count := word b (o.offset + 12) 4
    unless count > 0 && count < 2^31 do throw "negative or empty natural bignum"
    let mut n := 0
    for i in [:count] do n := n + word b (o.offset + 24 + 8*i) 8 * 2^(64*i)
    if (← read).compareFields then
      unless n ≥ 2^63 && word b (o.offset + 24 + 8*(count-1)) 8 != 0 do
        throw "Nat: noncanonical bignum"
      compared "Nat.alloc" (word b (o.offset + 8) 4) count
      compared "Nat.limbs" (word b (o.offset + 16) 8) (p + 24)
    return n
  | .int => cached .int p do
    if p % 2 == 1 then
      let n := p / 2 % 2^32
      compared "Int.scalar" p (2*n + 1)
      return if n < 2^31 then Int.ofNat n else -(Int.ofNat (2^32 - n))
    let o ← obj p
    unless o.tag == 250 do throw "expected integer bignum"
    let b := (← read).bytes
    let signed := word b (o.offset + 12) 4
    let count := if signed < 2^31 then signed else 2^32 - signed
    unless count > 0 do throw "empty integer bignum"
    let mut n := 0
    for i in [:count] do n := n + word b (o.offset + 24 + 8*i) 8 * 2^(64*i)
    if (← read).compareFields then
      unless (if signed < 2^31 then n ≥ 2^31 else n > 2^31) &&
          word b (o.offset + 24 + 8*(count-1)) 8 != 0 do throw "Int: noncanonical bignum"
      compared "Int.alloc" (word b (o.offset + 8) 4) count
      compared "Int.limbs" (word b (o.offset + 16) 8) (p + 24)
    return if signed < 2^31 then Int.ofNat n else -(Int.ofNat n)
  | .string => cached .string p do
    let o ← obj p
    unless o.tag == 249 do throw "expected string"
    let b := (← read).bytes
    let size := word b (o.offset + 8) 8
    unless size > 0 do throw "empty string object"
    let some s := String.fromUTF8? (b.extract (o.offset + 32) (o.offset + 32 + size - 1))
      | throw "invalid UTF-8"
    compared "String.length" (word b (o.offset + 24) 8) s.length
    compared "String.terminator" (word b (o.offset + 32 + size - 1) 1) 0
    return s
  | .name => cached .name p do
    if p == 1 then return .anonymous
    let o ← obj p
    unless o.tag == 1 || o.tag == 2 do throw "Name constructor"
    let o ← shape p o.tag 2 8
    let parent ← decode .name (← ptr o 0)
    let n ← if o.tag == 1 then pure <| Name.str parent (← decode .string (← ptr o 1))
      else pure <| Name.num parent (← decode .nat (← ptr o 1))
    compared "Name.hash" (← scalar o 0 8) n.hash.toNat
    return n
  | .names => cached .names p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    return (← decode .name (← ptr o 0)) :: (← decode .names (← ptr o 1))
  | .levels => cached .levels p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    return (← decode .level (← ptr o 0)) :: (← decode .levels (← ptr o 1))
  | .rules => cached .rules p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    return (← decode .rule (← ptr o 0)) :: (← decode .rules (← ptr o 1))
  | .pairs => cached .pairs p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    let pair ← shape (← ptr o 0) 0 2 0
    return ((← decode .name (← ptr pair 0)), (← decode .dataValue (← ptr pair 1))) ::
      (← decode .pairs (← ptr o 1))
  | .level => cached .level p do
    if p == 1 then return .zero
    let o ← obj p
    let fields := if o.tag == 0 then 0 else if o.tag == 2 || o.tag == 3 then 2 else 1
    let o ← shape p o.tag fields 8
    let l ← match o.tag with
      | 0 => throw "noncanonical Level.zero"
      | 1 => pure <| Level.succ (← decode .level (← ptr o 0))
      | 2 => pure <| Level.max (← decode .level (← ptr o 0)) (← decode .level (← ptr o 1))
      | 3 => pure <| Level.imax (← decode .level (← ptr o 0)) (← decode .level (← ptr o 1))
      | 4 => pure <| Level.param (← decode .name (← ptr o 0))
      | 5 => pure <| Level.mvar ⟨(← decode .name (← ptr o 0))⟩
      | _ => throw "Level constructor"
    compared "Level.data" (← scalar o 0 8) (l.data : UInt64).toNat
    return l
  | .literal => cached .literal p do
    let o ← obj p
    let o ← shape p o.tag 1 0
    match o.tag with
    | 0 => return .natVal (← decode .nat (← ptr o 0))
    | 1 => return .strVal (← decode .string (← ptr o 0))
    | _ => throw "Literal constructor"
  | .dataValue => cached .dataValue p do
    let o ← obj p
    if o.tag == 1 then
      let o ← shape p 1 0 1
      return .ofBool (← boolean o 0)
    let o ← shape p o.tag 1 0
    match o.tag with
    | 0 => return .ofString (← decode .string (← ptr o 0))
    | 2 => return .ofName (← decode .name (← ptr o 0))
    | 3 => return .ofNat (← decode .nat (← ptr o 0))
    | 4 => return .ofInt (← decode .int (← ptr o 0))
    | 5 => return .ofSyntax (← decode .syntax (← ptr o 0))
    | _ => throw "unsupported DataValue kind"
  | .kv => cached .kv p do return { entries := (← decode .pairs p) }
  | .expr => cached .expr p do
    let o ← obj p
    let fields := if o.tag == 4 || o.tag == 5 || o.tag == 10 then 2
      else if o.tag == 6 || o.tag == 7 || o.tag == 11 then 3
      else if o.tag == 8 then 4 else 1
    let o ← shape p o.tag fields (if o.tag == 6 || o.tag == 7 || o.tag == 8 then 9 else 8)
    let e ← match o.tag with
      | 0 => pure <| Expr.bvar (← decode .nat (← ptr o 0))
      | 1 => pure <| Expr.fvar ⟨(← decode .name (← ptr o 0))⟩
      | 2 => pure <| Expr.mvar ⟨(← decode .name (← ptr o 0))⟩
      | 3 => pure <| Expr.sort (← decode .level (← ptr o 0))
      | 4 => pure <| Expr.const (← decode .name (← ptr o 0)) (← decode .levels (← ptr o 1))
      | 5 => pure <| Expr.app (← decode .expr (← ptr o 0)) (← decode .expr (← ptr o 1))
      | 6 | 7 =>
        let n ← decode .name (← ptr o 0)
        let ty ← decode .expr (← ptr o 1)
        let body ← decode .expr (← ptr o 2)
        let bi ← binder (← scalar o 8 1)
        pure <| if o.tag == 6 then Expr.lam n ty body bi else Expr.forallE n ty body bi
      | 8 => pure (Expr.letE (← decode .name (← ptr o 0)) (← decode .expr (← ptr o 1))
          (← decode .expr (← ptr o 2)) (← decode .expr (← ptr o 3)) (← boolean o 8))
      | 9 => pure <| Expr.lit (← decode .literal (← ptr o 0))
      | 10 => pure <| Expr.mdata (← decode .kv (← ptr o 0)) (← decode .expr (← ptr o 1))
      | 11 => pure (Expr.proj (← decode .name (← ptr o 0)) (← decode .nat (← ptr o 1))
          (← decode .expr (← ptr o 2)))
      | _ => throw "Expr constructor"
    compared "Expr.data" (← scalar o 0 8) (e.data : UInt64).toNat
    return e
  | .strings => cached .strings p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    return (← decode .string (← ptr o 0)) :: (← decode .strings (← ptr o 1))
  | .preresolutions => cached .preresolutions p do
    if p == 1 then return []
    let o ← shape p 1 2 0
    return (← decode .preresolved (← ptr o 0)) :: (← decode .preresolutions (← ptr o 1))
  | .preresolved => cached .preresolved p do
    let o ← obj p
    match o.tag with
    | 0 =>
      let o ← shape p 0 1 0
      return .namespace (← decode .name (← ptr o 0))
    | 1 =>
      let o ← shape p 1 2 0
      return .decl (← decode .name (← ptr o 0)) (← decode .strings (← ptr o 1))
    | _ => throw "Syntax.Preresolved constructor"
  | .substring => cached .substring p do
    let o ← shape p 0 3 0
    return {
        str := (← decode .string (← ptr o 0))
        startPos := ⟨(← decode .nat (← ptr o 1))⟩
        stopPos := ⟨(← decode .nat (← ptr o 2))⟩
      }
  | .sourceInfo => cached .sourceInfo p do
    if p == 5 then return .none
    let o ← obj p
    match o.tag with
    | 0 =>
      let o ← shape p 0 4 0
      return .original (← decode .substring (← ptr o 0)) ⟨(← decode .nat (← ptr o 1))⟩ (← decode .substring (← ptr o 2)) ⟨(← decode .nat (← ptr o 3))⟩
    | 1 =>
      let o ← shape p 1 2 1
      return .synthetic ⟨(← decode .nat (← ptr o 0))⟩ ⟨(← decode .nat (← ptr o 1))⟩ (← boolean o 0)
    | _ => throw "SourceInfo constructor"
  | .syntaxes => cached .syntaxes p do
    let o ← obj p
    unless o.tag == 246 do throw "expected syntax array"
    let b := (← read).bytes
    let mut result := #[]
    for i in [:word b (o.offset + 8) 8] do
      result := result.push (← decode .syntax (word b (o.offset + 24 + 8*i) 8))
    return result
  | .syntax => cached .syntax p do
    if p == 1 then return .missing
    let o ← obj p
    match o.tag with
    | 1 =>
      let o ← shape p 1 3 0
      return .node (← decode .sourceInfo (← ptr o 0)) (← decode .name (← ptr o 1)) (← decode .syntaxes (← ptr o 2))
    | 2 =>
      let o ← shape p 2 2 0
      return .atom (← decode .sourceInfo (← ptr o 0)) (← decode .string (← ptr o 1))
    | 3 =>
      let o ← shape p 3 4 0
      return .ident (← decode .sourceInfo (← ptr o 0)) (← decode .substring (← ptr o 1)) (← decode .name (← ptr o 2)) (← decode .preresolutions (← ptr o 3))
    | _ => throw "Syntax constructor"
  | .cv => cached .cv p do
    let o ← shape p 0 3 0
    return {
        name := (← decode .name (← ptr o 0))
        levelParams := (← decode .names (← ptr o 1))
        type := (← decode .expr (← ptr o 2))
      }
  | .rule => cached .rule p do
    let o ← shape p 0 3 0
    return { ctor := (← decode .name (← ptr o 0)), nfields := (← decode .nat (← ptr o 1)), rhs := (← decode .expr (← ptr o 2)) }
  | .constant => cached .constant p do
    let o ← obj p
    let outer ← shape p o.tag 1 0
    let p ← ptr outer 0
    let fields := #[1, 4, 3, 3, 1, 6, 5, 7]
    let scalars := #[1, 1, 0, 1, 1, 3, 1, 2]
    unless o.tag < fields.size do throw "ConstantInfo constructor"
    let v ← shape p 0 fields[o.tag]! scalars[o.tag]!
    let base ← decode .cv (← ptr v 0)
    match o.tag with
    | 0 => return .axiomInfo { toConstantVal := base, isUnsafe := (← boolean v 0) }
    | 1 =>
      let safety ← enumeration (← scalar v 0 1) 3
      return .defnInfo {
          toConstantVal := base
          value := (← decode .expr (← ptr v 1))
          hints := (← hints (← ptr v 2))
          all := (← decode .names (← ptr v 3))
          -- The pinned DefinitionSafety derives Inhabited from constructor 0.
          -- ReplayTests checks that this value sets ConstantInfo.isUnsafe.
          safety := if safety == 0 then default else if safety == 1 then .safe else .«partial»
        }
    | 2 => return .thmInfo { toConstantVal := base, value := (← decode .expr (← ptr v 1)), all := (← decode .names (← ptr v 2)) }
    | 3 => return .opaqueInfo {
        toConstantVal := base
        value := (← decode .expr (← ptr v 1))
        all := (← decode .names (← ptr v 2))
        isUnsafe := (← boolean v 0)
      }
    | 4 =>
      let kind ← enumeration (← scalar v 0 1) 4
      return .quotInfo {
          toConstantVal := base
          kind := if kind == 0 then .type else if kind == 1 then .ctor else if kind == 2 then .lift else .ind
        }
    | 5 => return .inductInfo {
        toConstantVal := base
        numParams := (← decode .nat (← ptr v 1))
        numIndices := (← decode .nat (← ptr v 2))
        all := (← decode .names (← ptr v 3))
        ctors := (← decode .names (← ptr v 4))
        numNested := (← decode .nat (← ptr v 5))
        isRec := (← boolean v 0)
        isUnsafe := (← boolean v 1)
        isReflexive := (← boolean v 2)
      }
    | 6 => return .ctorInfo {
        toConstantVal := base
        induct := (← decode .name (← ptr v 1))
        cidx := (← decode .nat (← ptr v 2))
        numParams := (← decode .nat (← ptr v 3))
        numFields := (← decode .nat (← ptr v 4))
        isUnsafe := (← boolean v 0)
      }
    | _ => return .recInfo {
        toConstantVal := base
        all := (← decode .names (← ptr v 1))
        numParams := (← decode .nat (← ptr v 2))
        numIndices := (← decode .nat (← ptr v 3))
        numMotives := (← decode .nat (← ptr v 4))
        numMinors := (← decode .nat (← ptr v 5))
        rules := (← decode .rules (← ptr v 6))
        k := (← boolean v 0)
        isUnsafe := (← boolean v 1)
      }

private def array (p : Nat) (f : Nat → D α) : D (Array α) := do
  let o ← obj p
  unless o.tag == 246 do throw "expected array"
  let b := (← read).bytes
  let mut result := #[]
  for i in [:word b (o.offset + 8) 8] do
    result := result.push (← f (word b (o.offset + 24 + 8*i) 8))
  return result

structure Module where
  imports : Array Import
  constants : Array ConstantInfo

/-- Package mode ignores constNames/extraConstNames/entries. Suite mode also
compares constNames, since the base import uses those keys for its lookups. -/
def readModule (bytes : ByteArray) (compareFields := false) : Except String Module := do
  let image ← walk bytes compareFields
  let action : D Module := do
    let o ← shape image.root 0 5 1
    if ← boolean o 0 then throw "module-system file"
    let imports : Array Import ← array (← ptr o 0) fun p => do
      let i ← shape p 0 1 3
      return ({ module := (← decode .name (← ptr i 0)), importAll := (← boolean i 0), isExported := (← boolean i 1), isMeta := (← boolean i 2) } : Import)
    let constants ← array (← ptr o 2) (decode .constant)
    if compareFields then
      let names ← array (← ptr o 1) (decode .name)
      unless names == constants.map ConstantInfo.name do throw "constNames: stored names differ from constants"
    return { imports, constants }
  return (← (action.run image).run {}).1

end AchatesProof.TvCheck.OLean
