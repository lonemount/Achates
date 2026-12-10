; Reviewer probe for M6-T2f, round 1 (docs/reviews/M6-T2f.md). No fixture marker. Classes named as two K owners, with the rows' exact
; names and descriptors and other bodies: UInt's constructor adds 1, uintCompare returns 42. run.sh assembles them into a directory of
; their own. Without the pinned jar they are analysed classes (7.1, M6 unsigned callees: "without the pinned jar a user class named
; kotlin.... remains analysed"): R's calls of them are calls of the program's methods with --closure and UNKNOWN_EXTERNAL without it;
; with the jar on the class path, before or after them, the run stops at P2k.
.class kotlin/UInt 52
.method public static constructor-impl (I)I
  iload_0
  iconst_1
  iadd
  ireturn
.end
.class kotlin/UnsignedKt 52
.method public static uintCompare (II)I
  bipush 42
  ireturn
.end
