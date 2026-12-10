; Finding F3 of review M5-T2a, the text's round 2 (docs/reviews/M5-T2a.md, "The text, round 2"). Not a judged fixture (no marker).
;
; IR 7.2: "Let D be all ids in methods, lifted or refused, and U the distinct detail callee ids of UNKNOWN_EXTERNAL reasons in refused
; IR records or rejected manifest entries. Emit one entry for each id in U that is absent from D ... An id with a lifted or refused
; method record gets no entry, including a callee refused by the checker or an unlinked call to a recorded callee." naming.md: "a
; recorded callee gets none, even if refused or unlinked", and "Each selected id has its exact JVM id/descriptor". But IR 7 (V-RSN-1)
; replaces each control character of a detail, U+0080 to U+009F included, by U+FFFD, while 2.2 lets a method id hold U+0080 to U+009F:
; the record keeps the name, the lifter's UNKNOWN_EXTERNAL does not. ownership.md section 8 gives the checker's UNKNOWN_EXTERNAL "the
; same code and spelling as the lifter's", and today's checker writes the id as it is.
;
; The names below are written with the text "\u0085", "\u0086" and "\uFFFD": Words2a --write puts U+0085 (NEL), U+0086 and U+FFFD
; there before it assembles the listing (the listing is ASCII; the assembler takes no escape in a name). Extracted with --closure and
; the entries review.Nel#f(I)I, review.Nel#k(I)I, review.Nel2#f([I)V and review.Nel3#f(I)I:
;   - Nel.f calls Nel.g\u0085, which is synchronized: g\u0085 has a refused record (MONITOR), and f is refused with
;     UNKNOWN_EXTERNAL:review.Nel#g<U+FFFD>(I)I. That id is not in D, so the rule gives an entry for a recorded, refused callee, under
;     an id that names no method;
;   - Nel.k calls Gone.m\u0085 and Gone.m\u0086, two methods of a class that is not there: both reasons have the detail
;     review.Gone#m<U+FFFD>(I)I, so two callees get one entry, whose id is neither's;
;   - Nel2.f calls Nel2.g\u0085, which is lifted and which the checker rejects (ALIAS_ARGS: it passes one array as both arguments of h,
;     which writes the first and reads the second): f is REJECTED with UNKNOWN_EXTERNAL:review.Nel2#g\u0085([I)V as the id is, which is
;     in D, so no entry. Two recorded callees of one kind, one with an entry and one without, by which component wrote the reason;
;   - Nel3.f calls Nel3.h\uFFFD (U+FFFD itself, which 2.2 allows in a name; synchronized, so a refused record: a lifted one would
;     stop `achates check`, whose emitter names take no U+FFFD) and Nel3.h\u0085, which Nel3 does not have (NoSuchMethodError on the
;     JVM; no record): both reasons have the detail review.Nel3#h<U+FFFD>(I)I, which is in D, so the callee that has no record gets
;     no entry, where naming.md has "An unknown callee outside the run set gets an entry too".
.class final review/Nel 52
.method public static f (I)I
  iload_0
  invokestatic review/Nel g\u0085 (I)I
  ireturn
.end
.method public static synchronized g\u0085 (I)I
  iload_0
  ireturn
.end
.method public static k (I)I
  iload_0
  invokestatic review/Gone m\u0085 (I)I
  iload_0
  invokestatic review/Gone m\u0086 (I)I
  iadd
  ireturn
.end

.class final review/Nel2 52
.method public static f ([I)V
  aload_0
  invokestatic review/Nel2 g\u0085 ([I)V
  return
.end
.method public static g\u0085 ([I)V
  aload_0
  aload_0
  invokestatic review/Nel2 h ([I[I)V
  return
.end
.method public static h ([I[I)V
  aload_0
  iconst_0
  aload_1
  iconst_1
  iaload
  iastore
  return
.end

.class final review/Nel3 52
.method public static f (I)I
  iload_0
  invokestatic review/Nel3 h\uFFFD (I)I
  iload_0
  invokestatic review/Nel3 h\u0085 (I)I
  iadd
  ireturn
.end
.method public static synchronized h\uFFFD (I)I
  iload_0
  ireturn
.end
