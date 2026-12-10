import AchatesExec

/- Stand-in generated Types module for the statement modules ReviewM8T5e.* (F4): the class spec.FsOne as
   `achates lean` writes it, copied from tests/fixtures/expected/lean/assembler/java/spec/FieldSameNameTypes/Types.lean
   (docs/naming.md, "Objects, calls and exceptions (M4)": the structure `C.«#T»`, its fields `«#<n>»`, the zero
   object `C.«#zero»`). Lean declares `spec.FsOne.«#T».mk` and the projections `spec.FsOne.«#T».«#x»`, `….«#y»`
   under the structure. -/

-- spec.FsOne
structure spec.FsOne.«#T» where
  «#x» : _root_.JInt
  «#y» : _root_.JLong

def spec.FsOne.«#zero» : _root_.spec.FsOne.«#T» :=
  { «#x» := 0#32, «#y» := 0#64 }
