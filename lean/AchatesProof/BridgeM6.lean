import AchatesProof.BridgeM4

/-! Exact variant tags, including equally shaped payloads, survive every bridge conversion. -/
open Bridge

namespace BridgeM6Checks

structure EmptyVariant where
inductive Node where
  | first (v : EmptyVariant)
  | second (v : EmptyVariant)

def first : Fmt := Fmt.obj "p.First" (EmptyVariant.mk) []
def second : Fmt := Fmt.obj "p.Second" (EmptyVariant.mk) []
def node : Fmt := Fmt.node "p.Node"
  [⟨"p.First", first, (fun v => v.map Node.first),
      (fun v => match v with | .first a => some (some a) | .second _ => none)⟩,
   ⟨"p.Second", second, (fun v => v.map Node.second),
      (fun v => match v with | .first _ => none | .second a => some (some a))⟩]

/-- No comparison of the two empty structures can identify their enclosing cases. -/
theorem distinctTags : node.toVal (some (.first {})) ≠ node.toVal (some (.second {})) := by decide

theorem node_roundTrip (v : Option Node) : node.ofVal (node.toVal v) = some v := by
  cases v with
  | none => simp [node, Fmt.node]
  | some v => cases v <;> rfl

#guard node.ty.codable
#guard !(Ty.node "p.Node" []).codable
#guard !(Ty.node "p.Node" [("p.First", .obj "p.Other" [])]).codable
#guard !(Ty.node "p.Node" [("p.First", .obj "p.First" []), ("p.First", .obj "p.First" [])]).codable
#guard !(Ty.arr node.ty).codable
#guard !(Ty.node "p.Node" [("p.First", .int)]).codable
#guard !(Ty.node "p.Node" [("p.Bad-name", .obj "p.Bad-name" [])]).codable
#guard (node.ofVal (.obj [("p.Node", .obj [])])).isNone
#guard (node.ofVal (.obj [("p.First", .nullObj "p.First" [])])).isNone
#guard (node.ofVal (.obj [("p.First", .obj []), ("p.Second", .obj [])])).isNone
#guard (node.ofVal (.nullObj "p.Other" [])).isNone
#guard (readVal node.ty "arg" (.obj [("p.First", .null)])).isOk == false
#guard (readVal node.ty "arg" (.obj [("p.Other", .obj [])])).isOk == false
#guard (readVal node.ty "arg" (.obj [])).isOk == false
#guard (readVal node.ty "arg" (.obj [("p.First", .obj []), ("p.Second", .obj [])])).isOk == false
#guard writeVal (node.toVal (some (.first {}))) == "{\"p.First\":{}}"
#guard writeVal (node.toVal (some (.second {}))) == "{\"p.Second\":{}}"
#guard writeVal (node.toVal none) == "null"
#guard node.ty == .node "p.Node" [("p.First", first.ty), ("p.Second", second.ty)]
#guard node.ty != .obj "p.Node" [("p.First", first.ty), ("p.Second", second.ty)]

end BridgeM6Checks
