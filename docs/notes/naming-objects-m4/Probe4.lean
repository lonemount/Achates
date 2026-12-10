import AchatesExec
import FieldOps

structure q.In.«#T» where
  «#x» : _root_.JInt

structure q.Out.«#T» where
  «#inn» : _root_.Option _root_.q.In.«#T»
  «#rows» : _root_.JArrayRef (_root_.JArrayRef _root_.JInt)
  «#n» : _root_.JLong

def q.In.setX («this» : _root_.Option _root_.q.In.«#T») (v : _root_.JInt) : _root_.JResult (_root_.Option _root_.q.In.«#T») := do
  let «#P0» := «this»
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) v
  let «#P0» := _root_.Option.some obj1
  .ok «#P0»

def q.In.incr («this» : _root_.Option _root_.q.In.«#T») : _root_.JResult (_root_.JInt × _root_.Option _root_.q.In.«#T») := do
  let «#P0» := «this»
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#x»)
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) (_root_.Java.iadd t1 1#32)
  let «#P0» := _root_.Option.some obj1
  .ok (t1, «#P0»)

def q.Out.fill (a : _root_.JArrayRef _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do
  let arr1 ← _root_.Java.iastore a 0#32 9#32
  .ok (_root_.Option.some arr1)

def q.Out.go («this» : _root_.Option _root_.q.Out.«#T») (i : _root_.JInt) : _root_.JResult (_root_.JInt × _root_.Option _root_.q.Out.«#T») := do
  let «#P0» := «this»
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#inn»)
  -- call q.In#incr on a local bound to (P0, .inn): the argument is read at its path, the write-back of a path with one step (the parent is the root: no line for it)
  let fld1 ← _root_.Java.getfield «#P0» (fun c => c.«#inn»)
  let (res1, wb1) ← _root_.q.In.incr fld1
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#inn» := v }) wb1
  let «#P0» := _root_.Option.some obj1
  let t2 := res1
  -- call q.Out#fill on a row bound to (P0, .rows, [i]): two path lines for the argument; the write-back reads its parent again (fld4)
  let fld3 ← _root_.Java.getfield «#P0» (fun c => c.«#rows»)
  let row1 ← _root_.Java.aaload fld3 i
  let wb2 ← _root_.q.Out.fill row1
  let fld4 ← _root_.Java.getfield «#P0» (fun c => c.«#rows»)
  let arr1 ← _root_.Java.aastore fld4 i wb2
  let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#rows» := v }) (_root_.Option.some arr1)
  let «#P0» := _root_.Option.some obj2
  .ok (t2, «#P0»)

def showOut (r : _root_.JResult (_root_.JInt × _root_.Option _root_.q.Out.«#T»)) : String :=
  match r with
  | .ok (r, some o) =>
    let inner : String := match o.«#inn» with | some i => toString i.«#x».toInt | none => "null"
    let rows : String := match o.«#rows» with
      | some a => toString (a.val.map fun (row : _root_.JArrayRef _root_.JInt) => match row with | some b => b.val.map (fun (e : _root_.JInt) => e.toInt) | none => [])
      | none => "null"
    s!"{r.toInt} inn.x={inner} rows={rows}"
  | _ => "other"

#eval showOut (q.Out.go (some { «#inn» := some { «#x» := 4#32 }, «#rows» := some ⟨[some ⟨[0#32, 0#32], by decide⟩, some ⟨[1#32], by decide⟩], by decide⟩, «#n» := 0#64 }) 1#32)
