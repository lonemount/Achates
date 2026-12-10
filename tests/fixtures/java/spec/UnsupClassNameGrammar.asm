// achates-fixture
// source: jvm-spec
// feature: UnsupClassNameGrammar
// compilers: assembler
// milestone: M6
// covers: rule:type-classes
// verdict: ACCEPT
// evidence: diff+monitor
// method: useUnderscore(I)I
// method: useCapital(Lspec/Module-info;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Module-info;
// evidence: none
// method: useHyphen(Lspec/Hy-phen;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Hy-phen;
// evidence: none
// method: useAccent(Lspec/Café;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE:Lspec/Café;
// evidence: none
// method: useHolder(Lspec/Holder;)I
// verdict: REJECT
// reason: UNSUPPORTED_TYPE
// evidence: none

; A class whose binary name is not an ASCII name `[A-Za-z_$][A-Za-z0-9_$]*` in each dot-separated segment is open and reports
; `UNSUPPORTED_TYPE:<descriptor>` with no line (docs/ownership.md section 3, "A class whose binary name..."; the class-name rule of
; docs/value-format.md 5 and 7). The name can be written (docs/ir-spec.md 2.2 forbids only U+0000 to U+0020, U+007F and
; `. ; [ / # ( ) < > " \`), and the class is a valid object class: `spec.Module-info` has a `public int v`, a constructor and nothing
; else. It is the repro of M5-F4's finding (CATALOG.md, "Findings of the M5-F4 files (repro)"), which the checker accepted and the
; differential run could not encode; the text now refuses it before a runner has to encode it ("no codec error is an accepted outcome").
; The repro's `spec/module-info` itself cannot be a fixture: build refuses a unit that holds a file named `module-info.class`
; (docs/fixture-format.md section 12, `module-descriptor`). `Module-info` (a capital M) is not that name and is the same grammar case.
; REJECT: a parameter of `spec/Module-info`, of `spec/Hy-phen` (a hyphen) and of `spec/Café` written `spec/Café` (U+00E9, a
; non-ASCII letter). `useHolder` takes a `spec/Holder`, an ordinary final class whose one object field has the type `spec/Hy-phen`: "a
; field of such a class makes its containing class open too", so the holder's parameter is refused as well (its detail is the holder's
; descriptor; the header writes the bare code).
; ACCEPT, the near miss that breaks no part of the rule: `spec/Module_info`, the same class with an underscore for the hyphen, is a final
; class with one `final` int field, a value class; `useUnderscore` builds one from its argument and reads it.
.class spec/UnsupClassNameGrammar 52
.method public static useCapital (Lspec/Module-info;)I
  aload_0
  getfield spec/Module-info v I
  ireturn
.end
.method public static useHyphen (Lspec/Hy-phen;)I
  aload_0
  getfield spec/Hy-phen v I
  ireturn
.end
.method public static useAccent (Lspec/Café;)I
  aload_0
  getfield spec/Café v I
  ireturn
.end
.method public static useHolder (Lspec/Holder;)I
  aload_0
  getfield spec/Holder n I
  ireturn
.end
.method public static useUnderscore (I)I
  new spec/Module_info
  dup
  iload_0
  invokespecial spec/Module_info <init> (I)V
  getfield spec/Module_info v I
  ireturn
.end
.class spec/Module-info 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Hy-phen 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class spec/Café 52
.field public v I
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/Holder 52
.field public n I
.field public m Lspec/Hy-phen;
.method public <init> ()V
  aload_0
  invokespecial java/lang/Object <init> ()V
  return
.end
.class final spec/Module_info 52
.field public final v I
.method public <init> (I)V
  aload_0
  invokespecial java/lang/Object <init> ()V
  aload_0
  iload_1
  putfield spec/Module_info v I
  return
.end
