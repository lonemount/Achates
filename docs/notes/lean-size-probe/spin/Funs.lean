import AchatesExec
import Types
import Consts

-- A loop in the emitter's shape (docs/naming.md, "Control flow (M2)"): the probe's CPU-bound model (M4-T11a), written by hand.

set_option linter.unusedVariables false
set_option maxRecDepth 16384

def spin.S.run.loop0 (n : _root_.JInt) (i : _root_.JInt) (s : _root_.JInt) : _root_.JResult _root_.JInt := do
  if _root_.Java.icmpge i n then
    .ok s
  else
    let s := _root_.Java.ixor (_root_.Java.iadd s i) (_root_.Java.ishr s 3#32)
    let i := _root_.Java.iadd i 1#32
    spin.S.run.loop0 n i s
partial_fixpoint

def spin.S.run (n : _root_.JInt) : _root_.JResult _root_.JInt := do
  let k := 0#32
  let s := 7#32
  let r ← _root_.spin.S.run.loop0 n k s
  .ok r
