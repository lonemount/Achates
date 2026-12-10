// achates-fixture
// source: promoted:review-M2-T1d
// feature: IincBeforeStore
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1d): a local met first by an iinc (docs/ir-spec.md 2.5: "a local is needed at the first load, store
; or iinc of its pair (slot, type) that the walk meets"), the companion of the M2-T1a review's LoadBeforeStore. f: the walk
; meets `iinc 1 1` in block A before the only `istore 1` in block L; the local is l1 (no LocalVariableTable) and the
; block form is l1 := p0 (L), l1 := l1 + 1, return l1 (A). The M2-T1a review's second lifter (Relift2) does not lift it
; ("iinc of slot that holds nothing"): a gap of that tool, not of the spec. reusedSlot: slot 1 holds a long first
; (lstore 1) and an int later (istore 1); the int local is created at the `iload 1` of block A, before its store in the
; text, and takes the next free name after l1: l1_1 (L1: a slot used at two types is two locals).
.class review/IincBeforeStore 52
.method public static f (I)I
  goto L
A:
  iinc 1 1
  iload 1
  ireturn
L:
  iload_0
  istore 1
  goto A
.end
.method public static reusedSlot (I)I
  lconst_0
  lstore 1
  goto L
A:
  iload 1
  ireturn
L:
  iload_0
  istore 1
  goto A
.end
