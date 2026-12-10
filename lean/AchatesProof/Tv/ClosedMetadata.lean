import Lean

/-! Nonpersistent closed metadata caches. Checked declaration branches share
only exact query keys; replay visits only entries added by that branch. -/
namespace AchatesProof.Tv.ClosedMetadata
open Lean

structure Cache (α : Type) where
  -- Saving an environment retains earlier cache versions. A persistent
  -- trie avoids copying or rehashing unrelated rows at the next insert.
  values : PersistentHashMap Expr α := {}
  recent : List Expr := []
  count : Nat := 0

variable {α : Type}

instance : Inhabited (Cache α) := ⟨{}⟩

private def Cache.insert (cache : Cache α) (query : Expr) (value : α) : Cache α :=
  if cache.values.contains query then cache else
    {values := cache.values.insert query value,recent := query :: cache.recent,count := cache.count + 1}

def register (α : Type) : IO (EnvExtension (Cache α)) :=
  registerEnvExtension (pure {}) (asyncMode := .sync)
    (replay? := some fun oldState newState _ cache =>
      (newState.recent.take (newState.count - oldState.count)).foldl
        (fun cache query => match newState.values.find? query with
          | some value => cache.insert query value
          | none => cache) cache)

private def closed (query : Expr) : Bool :=
  !query.hasFVar && !query.hasMVar && !query.hasLooseBVars

def find? (ext : EnvExtension (Cache α)) (query : Expr) : CoreM (Option α) := do
  if closed query then return (ext.getState (← getEnv)).values.find? query
  return none

/-- The caller supplies only closed metadata values or closed checked proofs.
Open query keys never enter the map. Imported modules start with empty state. -/
def remember (ext : EnvExtension (Cache α)) (query : Expr) (value : α) : CoreM Unit := do
  if closed query then modifyEnv fun env => ext.modifyState env (·.insert query value)

end AchatesProof.Tv.ClosedMetadata
