import AchatesProof.Tv.Step
namespace Sem.Tv.LoopLocal
open Ir
def value (locals : Locals) (name : String) : Val := (lookup locals name).getD (.ref none)
theorem of_sim (doc : Doc) (s : St) (names : Locals) (sim : Sim doc s names)
    (name : String) (raw : Val) (member : lookup names name = some raw) :
    value s.locals name = raw := by
  simp only [value,sim name raw member,Option.getD_some]
theorem looked (doc : Doc) (s : St) (names : Locals) (sim : Sim doc s names)
    (name : String) (raw : Val) (member : lookup names name = some raw) :
    lookup s.locals name = some (value s.locals name) := by
  rw [of_sim doc s names sim name raw member]
  exact sim name raw member
end Sem.Tv.LoopLocal
