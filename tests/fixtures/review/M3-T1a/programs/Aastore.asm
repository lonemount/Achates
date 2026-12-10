; Reviewer helper program (M3-T1a; no fixture marker: whether a stored null row is NULL_ELEMENTS is M3-T3a's). An
; `aastore` whose value is a slot that only ever held `null` (const null of the element type, L22). Judged by run.sh only.
.class review/Aastore 52
.method public static aastoreNullSlot ([[JI)V
  aconst_null
  astore 2
  aload 0
  iload 1
  aload 2
  aastore
  return
.end
