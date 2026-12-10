import AchatesExec
import Funs

-- spin.S#run(I)I: one input line to one output line.
def spin.S.run.«#call» : _root_.Bridge.Entry :=
  fun «#l» => _root_.Bridge.respond (fun («#a» : _root_.JInt × _root_.Unit) => _root_.spin.S.run «#a».1) «#l»
