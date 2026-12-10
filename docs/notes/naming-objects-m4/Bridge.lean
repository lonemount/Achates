import AchatesExec
import B2
import Funs

-- p.A
def p.A.«#fmt» : _root_.B2.Fmt :=
  _root_.B2.Fmt.obj "p.A" _root_.p.A.«#zero»
    [ ⟨"x", (_root_.B2.Ty.fmt _root_.B2.Ty.int), fun c => c.«#x», fun c v => { c with «#x» := v }⟩
    , ⟨"w", (_root_.B2.Ty.fmt (_root_.B2.Ty.arr _root_.B2.Ty.int)), fun c => c.«#w», fun c v => { c with «#w» := v }⟩
    , ⟨"f", (_root_.B2.Ty.fmt _root_.B2.Ty.bool), fun c => c.«#f», fun c v => { c with «#f» := v }⟩
    , ⟨"b", (_root_.B2.Ty.fmt _root_.B2.Ty.byte), fun c => c.«#b», fun c v => { c with «#b» := v }⟩
    ]

def p.A.set.«#call» : _root_.B2.Val → _root_.Option (_root_.JResult (_root_.List _root_.B2.Val)) :=
  fun «#l» => _root_.B2.respondF [_root_.p.A.«#fmt», (_root_.B2.Ty.fmt _root_.B2.Ty.int)] _root_.Option.none [_root_.p.A.«#fmt»] (fun («#a» : _root_.B2.ArgsF [_root_.p.A.«#fmt», (_root_.B2.Ty.fmt _root_.B2.Ty.int)]) => _root_.p.A.set «#a».1 «#a».2.1) [«#l», _root_.B2.Val.int 5#32]

def p.A.new_II_V.«#call» : _root_.List _root_.B2.Val → _root_.Option (_root_.JResult (_root_.List _root_.B2.Val)) :=
  fun «#l» => _root_.B2.respondF [(_root_.B2.Ty.fmt _root_.B2.Ty.int), (_root_.B2.Ty.fmt _root_.B2.Ty.int)] (_root_.Option.some _root_.p.A.«#fmt») [] (fun («#a» : _root_.B2.ArgsF [(_root_.B2.Ty.fmt _root_.B2.Ty.int), (_root_.B2.Ty.fmt _root_.B2.Ty.int)]) => _root_.p.A.new_II_V (_root_.Option.some _root_.p.A.«#zero») «#a».1 «#a».2.1) «#l»

def showVal : _root_.B2.Val → String
  | .int i => s!"{i.toInt}"
  | .bool b => s!"{b}"
  | .byte b => s!"{b.toInt}"
  | .obj fs => "{" ++ ", ".intercalate (fs.map fun (n, v) => n ++ "=" ++ (match v with
      | .int i => s!"{i.toInt}" | .bool b => s!"{b}" | .byte b => s!"{b.toInt}"
      | .arr _ items => s!"arr{items.length}" | .null _ => "null" | _ => "?")) ++ "}"
  | _ => "?"

#eval show IO Unit from do
  let inp := _root_.B2.Val.obj [("b", .byte 0#8), ("x", .int 1#32), ("w", .null .int), ("f", .bool false)]
  match p.A.set.«#call» inp with
  | some (.ok [v]) => IO.println (showVal v)
  | _ => IO.println "other"
  match p.A.new_II_V.«#call» [.int 7#32, .int 3#32] with
  | some (.ok [v]) => IO.println (showVal v)
  | _ => IO.println "other"
