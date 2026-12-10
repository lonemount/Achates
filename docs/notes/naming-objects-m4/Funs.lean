import AchatesExec
import FieldOps
import Types

set_option linter.unusedVariables false
set_option maxRecDepth 16384

-- p.A#<init>(II)V
def p.A.new_II_V («this» : _root_.Option _root_.p.A.«#T») (x : _root_.JInt) (n : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.A.«#T») := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 10
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) x  -- line 10
  let «#P0» := _root_.Option.some obj1  -- line 10
  _root_.Java.checkNewsize n  -- line 11
  let arr1 ← _root_.Java.newarrayI n  -- line 11
  let «#A0» := _root_.Option.some arr1  -- line 11
  let t1 := _root_.Option.some arr1  -- line 11
  _root_.Java.checkNonnull «this»  -- line 11
  let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#w» := v }) «#A0»  -- line 11
  let «#P0» := _root_.Option.some obj2  -- line 11
  .ok «#P0»  -- line 12

-- p.A#<init>(I)V
def p.A.new_I_V («this» : _root_.Option _root_.p.A.«#T») (x : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.A.«#T») := do
  let «#P0» := «this»
  let wb1 ← _root_.p.A.new_II_V «#P0» x 4#32  -- line 15
  let «#P0» := wb1  -- line 15
  .ok «#P0»  -- line 16

-- p.A#first()I
def p.A.first («this» : _root_.Option _root_.p.A.«#T») : _root_.JResult _root_.JInt := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 26
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#w»)  -- line 26
  _root_.Java.checkNonnull t1  -- line 26
  _root_.Java.checkIndex t1 0#32  -- line 26
  let fld1 ← _root_.Java.getfield «#P0» (fun c => c.«#w»)  -- line 26
  let t2 ← _root_.Java.iaload fld1 0#32  -- line 26
  .ok t2  -- line 26

-- p.A#get()I
def p.A.get («this» : _root_.Option _root_.p.A.«#T») : _root_.JResult _root_.JInt := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 18
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#x»)  -- line 18
  .ok t1  -- line 18

-- p.A#set(I)V
def p.A.set («this» : _root_.Option _root_.p.A.«#T») (v : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.A.«#T») := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 21
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) v  -- line 21
  let «#P0» := _root_.Option.some obj1  -- line 21
  _root_.Java.checkNonnull «this»  -- line 22
  let obj2 ← _root_.Java.putfieldB «#P0» (fun c v => { c with «#b» := v }) (_root_.Java.i2b v)  -- line 22
  let «#P0» := _root_.Option.some obj2  -- line 22
  let s0 := «this»  -- line 23
  let jp1 : _root_.JInt → _root_.JResult (_root_.Option _root_.p.A.«#T») := fun (s1 : _root_.JInt) => do
    _root_.Java.checkNonnull s0  -- line 23
    let obj3 ← _root_.Java.putfieldZ «#P0» (fun c v => { c with «#f» := v }) s1  -- line 23
    let «#P0» := _root_.Option.some obj3  -- line 23
    .ok «#P0»  -- line 24
  if _root_.Java.icmple v 0#32 then
    let s1 := 0#32  -- line 23
    jp1 s1
  else
    let s1 := 1#32  -- line 23
    jp1 s1

-- p.A#twice(I)I
def p.A.twice («this» : _root_.Option _root_.p.A.«#T») (v : _root_.JInt) : _root_.JResult _root_.JInt := do
  .ok (_root_.Java.iadd v v)  -- line 28

-- p.A#use(I)I
def p.A.use («this» : _root_.Option _root_.p.A.«#T») (v : _root_.JInt) : _root_.JResult _root_.JInt := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 30
  let t1 ← _root_.p.A.twice «#P0» v  -- line 30
  _root_.Java.checkNonnull «this»  -- line 30
  let t2 ← _root_.p.A.get «#P0»  -- line 30
  .ok (_root_.Java.iadd t1 t2)  -- line 30

-- p.A#make(I)Lp/A;
def p.A.make (k : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.A.«#T») := do
  let «#A0» := _root_.Option.some _root_.p.A.«#zero»  -- line 32
  let t1 := _root_.Option.some _root_.p.A.«#zero»  -- line 32
  let s0 := t1  -- line 32
  let s1 := t1  -- line 32
  let jp1 : _root_.JInt → _root_.JResult (_root_.Option _root_.p.A.«#T») := fun (s2 : _root_.JInt) => do
    let «#A0» ← _root_.p.A.new_II_V «#A0» s2 2#32  -- line 32
    .ok «#A0»  -- line 32
  if _root_.Java.icmple k 0#32 then
    let s2 := _root_.Java.ineg k  -- line 32
    jp1 s2
  else
    let s2 := k  -- line 32
    jp1 s2

#eval show IO Unit from do
  match p.A.new_II_V (some p.A.«#zero») 7#32 3#32 with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {a.«#w».map (·.val.length)} {a.«#f»} {a.«#b».toInt}"
  | _ => IO.println "other"
  match p.A.new_I_V (some p.A.«#zero») 7#32 with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {a.«#w».map (·.val.length)}"
  | _ => IO.println "other"
  match p.A.make (-5#32) with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {a.«#w».map (·.val.length)}"
  | _ => IO.println "other"
  match p.A.set (some p.A.«#zero») 300#32 with
  | .ok (some a) => IO.println s!"{a.«#x».toInt} {a.«#f»} {a.«#b».toInt}"
  | _ => IO.println "other"
