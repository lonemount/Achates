// achates-fixture
// source: promoted:review-M2-T1a
// feature: LoadBeforeStore
// compilers: assembler
// milestone: M2
// verdict: ACCEPT
// evidence: diff+monitor

; Reviewer fixture (M2-T1a): a load of a slot whose first store has a higher offset (docs/ir-spec.md L1, L11, 2.5: a
; local is named from the LocalVariableTable entry after "its first store", else l<slot>; nothing refuses a method for the
; order of its stores and loads). The method verifies: every path to A stores slot 1 first. Block 0 (`goto L`) is trivial
; and threaded away (13.1); the lifter meets `iload 1` in block A before `istore 1` in block L, and the local is `l1`.
; The author's scratch lifter fails on this method ("load of slot that nothing gave"); the expected document lifts it.
; f(x) = 2x + x.
.class review/LoadBeforeStore 52
.method public static f (I)I
  goto L
A:
  iload 1
  iload_0
  iadd
  ireturn
L:
  iload_0
  iconst_2
  imul
  istore 1
  goto A
.end
