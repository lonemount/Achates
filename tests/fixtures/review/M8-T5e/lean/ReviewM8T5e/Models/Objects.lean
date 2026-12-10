import AchatesExec
import ReviewM8T5e.Models.Types

/- Stand-in generated Funs module (F4): two methods of spec.FieldSameNameTypes as `achates lean` writes them, copied
   from tests/fixtures/expected/lean/assembler/java/spec/FieldSameNameTypes/Funs.lean. `readOne` reads both fields
   (its value uses the projections `spec.FsOne.«#T».«#x»` and `….«#y»`); `writeOne` stores them (`{ c with … }`, so
   its value uses the constructor `spec.FsOne.«#T».mk`). Neither is in a block. -/

set_option linter.unusedVariables false
set_option maxRecDepth 16384

-- spec.FieldSameNameTypes#readOne(Lspec/FsOne;)J (assembler)
def spec.FieldSameNameTypes.readOne (p0 : _root_.Option _root_.spec.FsOne.«#T») : _root_.JResult _root_.JLong := do
  let «#P0» := p0
  _root_.Java.checkNonnull p0
  let t1 ← _root_.Java.getfield «#P0» (fun c => c.«#x»)
  _root_.Java.checkNonnull p0
  let t2 ← _root_.Java.getfield «#P0» (fun c => c.«#y»)
  .ok (_root_.Java.ladd (_root_.Java.i2l t1) t2)

-- spec.FieldSameNameTypes#writeOne(Lspec/FsOne;I)V (assembler)
def spec.FieldSameNameTypes.writeOne (p0 : _root_.Option _root_.spec.FsOne.«#T») (p1 : _root_.JInt) : _root_.JResult (_root_.Option _root_.spec.FsOne.«#T») := do
  let «#P0» := p0
  _root_.Java.checkNonnull p0
  let obj1 ← _root_.Java.putfield «#P0» (fun c v => { c with «#x» := v }) p1
  let «#P0» := _root_.Option.some obj1
  _root_.Java.checkNonnull p0
  let obj2 ← _root_.Java.putfield «#P0» (fun c v => { c with «#y» := v }) (_root_.Java.i2l p1)
  let «#P0» := _root_.Option.some obj2
  .ok «#P0»
