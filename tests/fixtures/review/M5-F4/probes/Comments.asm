; REVIEW M5-F4 (reviewer; not a fixture: run.sh puts a header on a copy in a scratch root). docs/naming.md "Names" rule 3 on the
; comments of Funs.lean, as decision "M5-F4, review round 1: F1 and F2", item 2, wrote it, with G1's phrase (2c4ee3f0): in the
; comments that list the methods refused by the lifter or rejected by the checker, a character that rule 3 does not write in a name is
; `\u{<hex>}`; rule 1 after. The listing holds the characters themselves.
; refusedMark: a refused method (FLOAT) whose name holds a combining mark U+0301.        refusedFold: U+017F before "orry" (rule 1 after).
; refusedWord: "UnSafe" and U+00B7 (rule 1 and rule 3 in one name).    callDigits: a callee id with U+00B2 (No), U+0663 (Nd), U+2160 (Nl).
; callOthers: a callee id with U+00A0, U+1F600 and U+00AB.
; aliasDot: a method the lifter lifts and the checker rejects (ALIAS_STORE) whose name holds U+00B7: it has no function, so no name of
;   it is written; the emitter writes it in the checker's list, which rule 3 names since G1's phrase (before it, it did not).
; acceptedDot: the same character in a method the checker accepts: its name is written, rule 3 makes it an EmitException (run.sh
;   extracts it alone).        ok: an accepted method, so that the package has a function.
.class spec/Comments 52
.method public static refusedMarḱ ()F
  fconst_0
  freturn
.end
.method public static refusedFoldſorry ()F
  fconst_0
  freturn
.end
.method public static refusedWordUnSafe· ()F
  fconst_0
  freturn
.end
.method public static callDigits ()I
  invokestatic spec/Gone m²٣Ⅰ ()I
  ireturn
.end
.method public static callOthers ()I
  invokestatic spec/Gone m 😀« ()I
  ireturn
.end
.method public static aliasDot· ([[I[I)V
  aload_0
  iconst_0
  aload_1
  aastore
  return
.end
.method public static acceptedDot· (I)I
  iload_0
  ireturn
.end
.method public static ok (I)I
  iload_0
  ireturn
.end
