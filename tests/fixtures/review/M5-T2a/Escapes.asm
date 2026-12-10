; The text's round 3 of review M5-T2a (docs/reviews/M5-T2a.md, "The text, round 3"). Not a judged fixture (no marker).
;
; naming.md, "The external template (M5)", after the repair 088f88be: sites are deduplicated "by the original caller id, at and
; line", sorted "by caller id, at, line"; "keys and original caller ids sort by ascending UTF-8 bytes before escaping"; "print every
; scalar outside U+0020-U+007E as \u{HEX}, with uppercase hexadecimal digits and no leading zeros"; a constructor entry "retains
; <init> and its descriptor's V"; no inferred Lean signature. IR 7.2: D and U are compared after R (each control character to U+FFFD).
; The probes below put the form's sort, dedup and escape rules where readings of them differ.
;
; Names are written with the text "\uXXXX" (four hex digits): Words2a --write puts the UTF-16 unit there before it assembles the
; listing, so "😀" is U+1F600. Extracted with --closure from review.Esc#r(I)I and review.Esc#b(I)I:
;   - r calls a, a~, a\u0085 and a� of Esc, all four refused (each calls review.Gone4#q(I)I, a class that is not there): r's
;     details are recorded keys (a\u0085 and a� both give a�), so no entry for them. q's entry has four sites at 1, one per
;     caller: by UTF-8 bytes before escaping a( < a~ < a\u0085 < a�; after escaping a( < a\u{85} < a\u{FFFD} < a~; deduplicated
;     by the replaced caller id, a\u0085 and a� would be one site;
;   - b calls u and u😀 of Gone4: by UTF-8 bytes U+E000 (EE 80 80) sorts before U+1F600 (F0 9F 98 80), by UTF-16
;     units (String.compareTo) after it; U+1F600 prints \u{1F600}, not two surrogate escapes;
;   - b calls Gone4.s with the descriptor (Lp-/-A;)I: a key that holds both "/-" and "-/" in a line comment;
;   - b calls the constructors review/Gone5.<init>(I)V (a class that is not there) and java/lang/Object.<init>()V, and the instance
;     method java/lang/String.length()I (the platform case of F2: the descriptor "()I" shows no receiver).
.class final review/Esc 52
.method public static r (I)I
  iload_0
  invokestatic review/Esc a (I)I
  iload_0
  invokestatic review/Esc a~ (I)I
  iadd
  iload_0
  invokestatic review/Esc a\u0085 (I)I
  iadd
  iload_0
  invokestatic review/Esc a� (I)I
  iadd
  ireturn
.end
.method public static a (I)I
  iload_0
  invokestatic review/Gone4 q (I)I
  ireturn
.end
.method public static a~ (I)I
  iload_0
  invokestatic review/Gone4 q (I)I
  ireturn
.end
.method public static a\u0085 (I)I
  iload_0
  invokestatic review/Gone4 q (I)I
  ireturn
.end
.method public static a� (I)I
  iload_0
  invokestatic review/Gone4 q (I)I
  ireturn
.end
.method public static b (I)I
  iload_0
  invokestatic review/Gone4 u (I)I
  iload_0
  invokestatic review/Gone4 u😀 (I)I
  iadd
  aconst_null
  invokestatic review/Gone4 s (Lp-/-A;)I
  iadd
  new review/Gone5
  dup
  iload_0
  invokespecial review/Gone5 <init> (I)V
  pop
  new java/lang/Object
  dup
  invokespecial java/lang/Object <init> ()V
  pop
  ldc "x"
  invokevirtual java/lang/String length ()I
  iadd
  ireturn
.end
