// source: jvm-spec
// feature: L01EntryWithoutStop
// compilers: assembler
// milestone: M6
// entry: spec.L01EntryWithoutStop#f()I
// verdict: ACCEPT
// evidence: diff+monitor

.class spec/L01EntryWithoutStop 52
.method public static f ()I
  iconst_1
  ireturn
.end
