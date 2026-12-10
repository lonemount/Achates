import AchatesExec

-- the structure under the class name itself: a record's accessor x() is the field's name
structure r.P where
  x : _root_.JInt

def r.P.x (this : _root_.Option _root_.r.P) : _root_.JResult _root_.JInt := .ok 0#32
