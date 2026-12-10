import AchatesExec
import FieldOps
import Types
import Funs

set_option linter.unusedVariables false
set_option maxRecDepth 16384

-- p.A$Sq#<init>(I)V
def p.«A$Sq».new («this» : _root_.Option _root_.p.«A$Sq».«#T») (s : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.«A$Sq».«#T») := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 8
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#s» := v }) s  -- line 8
  let «#P0» := _root_.Option.some obj1  -- line 8
  .ok «#P0»  -- line 8

-- p.A$Sq#area()I
def p.«A$Sq».area («this» : _root_.Option _root_.p.«A$Sq».«#T») : _root_.JResult _root_.JInt := do
  let «#P0» := «this»
  _root_.Java.checkNonnull «this»  -- line 9
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#s»)  -- line 9
  _root_.Java.checkNonnull «this»  -- line 9
  let t2 ← _root_.Java.getfield «#P0» (fun c => c.«#s»)  -- line 9
  .ok (_root_.Java.imul t1 t2)  -- line 9

-- p.A#viaIface(I)I
def p.A.viaIface (n : _root_.JInt) : _root_.JResult _root_.JInt := do
  let «#A0» := _root_.Option.some _root_.p.«A$Sq».«#zero»  -- line 13
  let t1 := _root_.Option.some _root_.p.«A$Sq».«#zero»  -- line 13
  let wb1 ← _root_.p.«A$Sq».new «#A0» n  -- line 13
  let «#A0» := wb1  -- line 13
  let sh := t1  -- line 13
  _root_.Java.checkNonnull sh  -- line 14
  let t2 ← _root_.p.«A$Sq».area «#A0»  -- line 14
  .ok t2  -- line 14

-- p.A#viaClass(Lp/A$Sq;)I
def p.A.viaClass (q : _root_.Option _root_.p.«A$Sq».«#T») : _root_.JResult _root_.JInt := do
  let «#P0» := q
  _root_.Java.checkNonnull q  -- line 17
  let t1 ← _root_.p.«A$Sq».area «#P0»  -- line 17
  .ok t1  -- line 17

-- throws
def p.A.app (a : _root_.JInt) : _root_.JResult _root_.JInt := do
  if _root_.Java.icmpeq a 0#32 then
    .throw (_root_.JExn.sub "p.A$MyExn" _root_.JExn.runtimeException)  -- line 17
  else
    _root_.Java.checkDivisor a  -- line 19
    let q1 ← _root_.Java.idiv 10#32 a  -- line 19
    .ok q1  -- line 19

def p.A.bare (a : _root_.JInt) : _root_.JResult _root_.Unit := do
  if _root_.Java.icmple a 5#32 then
    .ok ()  -- line 26
  else
    .throw _root_.JExn.illegalStateException  -- line 24

-- calls with arrays and narrow arguments (fill's loop is one store here: the loops are those of M3)
def p.A.flag (f : _root_.Bool) : _root_.JResult _root_.JInt := do
  let f_1 := _root_.Java.ofBool f
  if _root_.Java.icmpeq f_1 0#32 then
    .ok 0#32  -- line 4
  else
    .ok 1#32  -- line 4

def p.A.small (b : _root_.JByte) : _root_.JResult _root_.JInt := do
  let b_1 := _root_.Java.ofByte b
  .ok (_root_.Java.iadd b_1 1#32)

def p.A.useFlag (a : _root_.JInt) : _root_.JResult _root_.JInt := do
  let jp1 : _root_.JInt → _root_.JResult _root_.JInt := fun (s0 : _root_.JInt) => do
    let t1 ← _root_.p.A.flag (_root_.Java.toBool s0)  -- line 16
    .ok t1  -- line 16
  if _root_.Java.icmple a 0#32 then
    let s0 := 0#32  -- line 16
    jp1 s0
  else
    let s0 := 1#32  -- line 16
    jp1 s0

def p.A.useByte (a : _root_.JInt) : _root_.JResult _root_.JInt := do
  let t1 ← _root_.p.A.small (_root_.Java.toByte (_root_.Java.i2b a))  -- line 18
  .ok t1  -- line 18

def p.A.mk (n : _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do
  _root_.Java.checkNewsize n  -- line 14
  let arr1 ← _root_.Java.newarrayI n  -- line 14
  let «#A0» := _root_.Option.some arr1  -- line 14
  let t1 := _root_.Option.some arr1  -- line 14
  .ok «#A0»  -- line 14

def p.A.fill («#P0» : _root_.JArrayRef _root_.JInt) (v : _root_.JInt) : _root_.JResult (_root_.JArrayRef _root_.JInt) := do
  let arr1 ← _root_.Java.iastore «#P0» 0#32 v
  .ok (_root_.Option.some arr1)

def p.A.viaArrays (n : _root_.JInt) : _root_.JResult _root_.JInt := do
  let t1 ← _root_.p.A.mk n  -- line 21
  let «#A0» := t1  -- line 21
  let a := t1  -- line 21
  let wb1 ← _root_.p.A.fill «#A0» 3#32  -- line 22
  let «#A0» := wb1  -- line 22
  _root_.Java.checkNonnull a  -- line 23
  _root_.Java.checkIndex a 0#32  -- line 23
  let t2 ← _root_.Java.iaload «#A0» 0#32  -- line 23
  .ok t2  -- line 23

-- a loop that carries an object root
def p.A.count.loop0 («#P0» : _root_.Option _root_.p.A.«#T») (i : _root_.JInt) (n : _root_.JInt) : _root_.JResult (_root_.Option _root_.p.A.«#T») := do
  if _root_.Java.icmplt i n then
    let fld1 ← _root_.Java.getfield «#P0» (fun c => c.«#x»)
    let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) (_root_.Java.iadd fld1 1#32)
    let «#P0» := _root_.Option.some obj1
    p.A.count.loop0 «#P0» (_root_.Java.iadd i 1#32) n
  else
    .ok «#P0»
partial_fixpoint

#eval show IO Unit from do
  match p.A.viaIface 7#32 with
  | .ok v => IO.println s!"viaIface {v.toInt}"
  | _ => IO.println "other"
  match p.A.app 0#32 with
  | .throw e => IO.println s!"app throws {e.cls} {e.supers}"
  | _ => IO.println "other"
  match p.A.viaArrays 4#32 with
  | .ok v => IO.println s!"viaArrays {v.toInt}"
  | _ => IO.println "other"
  match p.A.useByte 300#32 with
  | .ok v => IO.println s!"useByte {v.toInt}"
  | _ => IO.println "other"
  match p.A.useFlag 3#32 with
  | .ok v => IO.println s!"useFlag {v.toInt}"
  | _ => IO.println "other"
  match p.A.count.loop0 (some p.A.«#zero») 0#32 10#32 with
  | .ok (some a) => IO.println s!"count {a.«#x».toInt}"
  | _ => IO.println "other"
