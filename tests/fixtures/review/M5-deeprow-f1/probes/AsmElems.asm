// review probe (M5-deeprow-f1): run.sh puts the marker on line 1 in a scratch root
// source: promoted:review-M5-deeprow-f1
// feature: AsmElems
// compilers: assembler
// milestone: M5
// verdict: ACCEPT
// evidence: diff+monitor
// method: f([J[[BI)I
// bound: elem(#0) in -5..5, elem(#1) in 0..9, #2 in 0..3
// method: g([C)I
// bound: elem(#0) in 97..122

; An assembled class has no debug names: a bound names a parameter by #<i> alone (docs/fixture-format.md 9.2).
.class review/AsmElems 52
.method public static f ([J[[BI)I
  aload_0
  arraylength
  aload_1
  arraylength
  iadd
  iload_2
  iadd
  ireturn
.end
.method public static g ([C)I
  aload_0
  arraylength
  ireturn
.end
