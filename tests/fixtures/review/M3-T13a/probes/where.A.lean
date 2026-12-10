import AchatesExec.Java.Prim

namespace Java

/-- `scale.go` is declared by the `where` clause: a name under `scale`, with no `def` line of its own. -/
def scale (a : JInt) : JInt := go a
where
  go (x : JInt) : JInt := x * 2#32

/-- Names the `where` function by its full name, which ends in neither `scale` nor any definition's name. -/
def scaled (a : JInt) : JInt := Java.scale.go a

end Java
