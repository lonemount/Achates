// achates-fixture
// source: promoted:review-M2-T1d
// feature: WideSlots
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1d): the wide forms in a method with branches (docs/ir-spec.md section 6: `wide iload` is iload,
; `wide iinc` is iinc, section 7: `at` is the offset of the wide byte). Slot 300 forces `wide istore`, `wide iinc` (with a
; 16-bit increment) and `wide iload`; a long in slots 301 and 302 forces `wide lstore` and `wide lload`. The branch reads
; the wide-loaded value and the arms return it or its negation plus the long's low word.
.class review/WideSlots 52
.method public static f (IJ)I
  iload_0
  istore 300
  lload_1
  lstore 301
  iinc 300 -30000
  iload 300
  ifle X
  iload 300
  ireturn
X:
  iload 300
  ineg
  lload 301
  l2i
  iadd
  ireturn
.end
