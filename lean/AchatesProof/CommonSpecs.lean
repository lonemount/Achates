import AchatesProof.OperationSpecs
import AchatesProof.Step

/-! Convenient normal-return specs take priority over the complete generated
outcome specs. The generated specifications remain available for every call,
including calls that can throw. -/

namespace AchatesProof

@[jspec] theorem idiv_ok (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.idiv a b) (fun r => r = a.sdiv b) := by
  simp [Java.idiv_def, h, Spec]

@[jspec] theorem irem_ok (a b : JInt) (h : b ≠ 0#32) :
    Spec (Java.irem a b) (fun r => r = a.srem b) := by
  simp [Java.irem_def, h, Spec]

@[jspec] theorem ldiv_ok (a b : JLong) (h : b ≠ 0#64) :
    Spec (Java.ldiv a b) (fun r => r = a.sdiv b) := by
  simp [Java.ldiv_def, h, Spec]

@[jspec] theorem lrem_ok (a b : JLong) (h : b ≠ 0#64) :
    Spec (Java.lrem a b) (fun r => r = a.srem b) := by
  simp [Java.lrem_def, h, Spec]

@[jspec] theorem idiv_zero (a : JInt) :
    Spec (Java.idiv a 0#32) (fun _ => False)
      (fun e => e = JExn.arithmeticException) := by
  simp [Java.idiv_def, Spec]

@[jspec] theorem laload_ok (arr : JArray JLong) (i : JInt) (h : i.toNat < arr.nElems) :
    Spec (Java.laload (some arr) i) (fun r => r = arr.val[i.toNat]'h) := by
  simp [Java.laload_def, JArray.loadElem, h, Spec]

@[jspec] theorem lastore_ok (arr : JArray JLong) (i : JInt) (v : JLong)
    (h : i.toNat < arr.nElems) :
    Spec (Java.lastore (some arr) i v) (fun r => r = arr.withElem i.toNat v) := by
  simp [Java.lastore_def, JArray.storeElem, h, Spec]

end AchatesProof
