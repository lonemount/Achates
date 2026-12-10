import AchatesProof.BridgeM3

/-! Object formats: reconstruction laws for generated projection/update fields and refusal checks.
The dynamic reader's complete type preservation theorem, including fields, lives in BridgeM3.
-/

open Bridge

/-- Setting the fields read from an encoding is the pure sequence of setters on their original
values, provided lookup finds each encoded field and each field format inverts its encoding. -/
theorem FieldFmt.readAll_roundTrip {S : Type} (members : List (String × Val))
    (fs : List (FieldFmt S)) (original state : S)
    (lookup : ∀ f ∈ fs, members.lookup f.name = some (f.fmt.toVal (f.get original)))
    (inverse : ∀ f ∈ fs, f.fmt.ofVal (f.fmt.toVal (f.get original)) = some (f.get original)) :
    FieldFmt.readAll members fs state =
      some (fs.foldl (fun c f => f.set c (f.get original)) state) := by
  induction fs generalizing state with
  | nil => rfl
  | cons f fs ih =>
    simp only [FieldFmt.readAll, lookup f (by simp), inverse f (by simp),
      bind, Option.bind, List.foldl_cons]
    exact ih _ (fun g hg => lookup g (by simp [hg])) (fun g hg => inverse g (by simp [hg]))

/-- A generated object codec reconstructs a structure when its fields cover the structure, their
names are distinct, and every field codec round trips. The coverage premise states precisely what
the generated record projections and updates must implement. -/
theorem Fmt.obj_roundTrip_some {S : Type} (cls : String) (zero original : S)
    (fs : List (FieldFmt S))
    (names : (fs.map FieldFmt.name).Nodup)
    (lookup : ∀ f ∈ fs, (fs.map fun g => (g.name, g.fmt.toVal (g.get original))).lookup f.name =
      some (f.fmt.toVal (f.get original)))
    (inverse : ∀ f ∈ fs, f.fmt.ofVal (f.fmt.toVal (f.get original)) = some (f.get original))
    (coverage : fs.foldl (fun c f => f.set c (f.get original)) zero = original) :
    (Fmt.obj cls zero fs).ofVal ((Fmt.obj cls zero fs).toVal (some original)) = some (some original) := by
  simp only [Fmt.obj, List.length_map]
  have hn : ((fs.map fun g => (g.name, g.fmt.toVal (g.get original))).map Prod.fst).Nodup := by
    simpa only [List.map_map, Function.comp_def] using names
  simp only [hn, and_self, ite_true]
  rw [FieldFmt.readAll_roundTrip _ fs original zero lookup inverse, coverage]
  rfl

/-- The null object keeps its schema and round trips without setting any field. -/
theorem Fmt.obj_roundTrip_none {S : Type} (cls : String) (zero : S) (fs : List (FieldFmt S)) :
    (Fmt.obj cls zero fs).ofVal ((Fmt.obj cls zero fs).toVal none) = some none := by
  simp [Fmt.obj]

namespace BridgeM4Checks

structure Point where
  x : JInt
  flag : Bool

def point : Fmt := Fmt.obj "p.Point" (Point.mk 0#32 false)
  [⟨"x", Ty.fmt .int, Point.x, fun c v => {c with x := v}⟩,
   ⟨"flag", Ty.fmt .bool, Point.flag, fun c v => {c with flag := v}⟩]

theorem point_roundTrip (p : Option Point) : point.ofVal (point.toVal p) = some p := by
  cases p with
  | none => exact Fmt.obj_roundTrip_none _ _ _
  | some p =>
    cases p
    simp [point, Fmt.obj, FieldFmt.readAll, Ty.fmt, Ty.toVal, Ty.ofVal, List.lookup,
      bind, Option.bind]

#guard (point.ofVal (.obj [("x", .int 1#32)])).isNone
#guard (point.ofVal (.obj [("x", .int 1#32), ("x", .int 2#32)])).isNone
#guard (point.ofVal (.nullObj "p.Other" [])).isNone
#guard point.ofVal (.obj [("flag", .bool true), ("x", .int 3#32)]) |>.isSome
#guard !(Ty.obj "p.Point" [("x", .int), ("x", .int)]).codable
#guard !(Ty.obj "p.Point" [("x.y", .int)]).codable
#guard !(Ty.obj "p.Pöint" [("x", .int)]).codable
#guard !(Ty.arr (Ty.obj "p.Point" [])).codable
#guard (Ty.obj "p.Point" [("x", .int), ("flag", .bool)]).codable

/-- A chain counts its final null as a value, just like the JSON reader. -/
def chain : Nat → Val
  | 0 => .nullObj "p.Node" []
  | n + 1 => .obj [("next", chain n)]

#guard (encodeOutcomeF (.ok (some (chain 31)) [])).isOk
#guard !(encodeOutcomeF (.ok (some (chain 32)) [])).isOk
#guard (encodeOutcomeF (.ok none [chain 30])).isOk
#guard !(encodeOutcomeF (.ok none [chain 31])).isOk

end BridgeM4Checks
