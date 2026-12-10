import AchatesExec

structure p.A.«#T» where
  «#x» : _root_.JInt
  «#w» : _root_.JArrayRef _root_.JInt
  «#f» : _root_.Bool
  «#b» : _root_.JByte

def p.A.«#zero» : _root_.p.A.«#T» :=
  { «#x» := 0#32, «#w» := _root_.Option.none, «#f» := _root_.Bool.false, «#b» := 0#8 }

structure p.«A$Sq».«#T» where
  «#s» : _root_.JInt

def p.«A$Sq».«#zero» : _root_.p.«A$Sq».«#T» :=
  { «#s» := 0#32 }
