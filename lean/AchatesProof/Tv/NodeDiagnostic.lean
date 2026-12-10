import Lean

/-! Failure diagnostics keep their innermost node without rendering another
message while the proof is already at a runtime limit. -/
namespace AchatesProof.Tv.NodeDiagnostic
open Lean

private def nodeTag : Name := `achates.tv.nodeDiagnostic

def marked (err : Exception) : Bool := err.toMessageData.hasTag (· == nodeTag)

def wrap (ref : Syntax) (label : String) (err : Exception) : Exception :=
  if marked err then err else
    let message := MessageData.tagged nodeTag
      (.compose (.ofFormat (Format.text (label ++ "\n"))) err.toMessageData)
    .error ref (if err.isRuntime then
      .tagged err.toMessageData.stripNestedTags.kind message else message)

def rethrow {α : Type} (ref : Syntax) (label : String) (err : Exception) : CoreM α := do
  if err.isRuntime && !marked err then
    IO.eprintln label
  throw (wrap ref label err)

end AchatesProof.Tv.NodeDiagnostic
