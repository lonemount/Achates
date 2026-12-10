// source: jvm-spec
// feature: M03ClassModuleInfo
// compilers: assembler
// milestone: M6
// verdict: ACCEPT
// evidence: diff+monitor

.class spec/M03ClassModuleInfo 52
.method public static f ()I
  iconst_1
  ireturn
.end

.class spec/module-info 52
.method public static g ()I
  iconst_1
  ireturn
.end
