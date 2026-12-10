import AchatesExec
import Bridge

def registry : _root_.List (_root_.String × _root_.Bridge.Entry) :=
  [ ("spin.S#run(I)I", _root_.spin.S.run.«#call»)
  ]

def main (args : _root_.List _root_.String) : _root_.IO _root_.UInt32 :=
  _root_.Bridge.serve _root_.registry args
