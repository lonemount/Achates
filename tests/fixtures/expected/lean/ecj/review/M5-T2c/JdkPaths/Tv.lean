import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 2

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 3

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([BB)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([CC)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([SS)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([ZZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#copyOfLen([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#copyOfNull(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#copyThenWrite([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#divBeforeNull(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#fillBool([ZZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#fillChar([CI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#fillNarrow([BI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#fillShortConst([S)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#nullFillDead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#readBeforeNull([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#rowSelf([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#shiftDown([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#shiftUp([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkPaths#viaAlias([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfLen([II)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfNull(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyThenWrite([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#divBeforeNull(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillBool([ZZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillChar([CI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillNarrow([BI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillShortConst([S)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#nullFillDead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#readBeforeNull([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowSelf([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftDown([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftUp([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#viaAlias([II)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" "java.util.Arrays#fill([ZZ)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" "review.JdkPaths#boolTernaryFill([ZI)I" "java.util.Arrays#fill([ZZ)V"

achates_tv_active_leaf "active:review.JdkPaths#boolTernaryFill([ZI)I:0" ["java.util.Arrays#fill([ZZ)V", "review.JdkPaths#boolTernaryFill([ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([ZZ)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") "java.util.Arrays#fill([ZZ)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([ZZ)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") "java.util.Arrays#fill([ZZ)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#boolTernaryFill([ZI)I:0") "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" "review.JdkPaths#copyIntoCopy([II)[I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" "review.JdkPaths#copyIntoCopy([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkPaths#copyIntoCopy([II)[I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "java.util.Arrays#copyOf([II)[I", "review.JdkPaths#copyIntoCopy([II)[I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyIntoCopy([II)[I:0") "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" "review.JdkPaths#copyOfLen([II)[I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkPaths#copyOfLen([II)[I:0" ["java.util.Arrays#copyOf([II)[I", "review.JdkPaths#copyOfLen([II)[I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") "review.JdkPaths#copyOfLen([II)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") "review.JdkPaths#copyOfLen([II)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfLen([II)[I:0") "review.JdkPaths#copyOfLen([II)[I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" "review.JdkPaths#copyOfNull(I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkPaths#copyOfNull(I)I:0" ["java.util.Arrays#copyOf([II)[I", "review.JdkPaths#copyOfNull(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") "review.JdkPaths#copyOfNull(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") "review.JdkPaths#copyOfNull(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyOfNull(I)I:0") "review.JdkPaths#copyOfNull(I)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" "review.JdkPaths#copyRowToParam([[I[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#copyRowToParam([[I[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#copyRowToParam([[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyRowToParam([[I[II)V:0") "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" "review.JdkPaths#copyThenWrite([I)I" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkPaths#copyThenWrite([I)I:0" ["java.util.Arrays#copyOf([II)[I", "review.JdkPaths#copyThenWrite([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") "review.JdkPaths#copyThenWrite([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") "review.JdkPaths#copyThenWrite([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#copyThenWrite([I)I:0") "review.JdkPaths#copyThenWrite([I)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" "review.JdkPaths#divBeforeNull(II)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkPaths#divBeforeNull(II)I:0" ["java.util.Arrays#fill([II)V", "review.JdkPaths#divBeforeNull(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") "review.JdkPaths#divBeforeNull(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") "review.JdkPaths#divBeforeNull(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#divBeforeNull(II)I:0") "review.JdkPaths#divBeforeNull(II)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" "java.util.Arrays#fill([ZZ)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" "review.JdkPaths#fillBool([ZZ)V" "java.util.Arrays#fill([ZZ)V"

achates_tv_active_leaf "active:review.JdkPaths#fillBool([ZZ)V:0" ["java.util.Arrays#fill([ZZ)V", "review.JdkPaths#fillBool([ZZ)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") "java.util.Arrays#fill([ZZ)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") "review.JdkPaths#fillBool([ZZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") "java.util.Arrays#fill([ZZ)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") "review.JdkPaths#fillBool([ZZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillBool([ZZ)V:0") "review.JdkPaths#fillBool([ZZ)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#fillChar([CI)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" "java.util.Arrays#fill([CC)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" "review.JdkPaths#fillChar([CI)V" "java.util.Arrays#fill([CC)V"

achates_tv_active_leaf "active:review.JdkPaths#fillChar([CI)V:0" ["java.util.Arrays#fill([CC)V", "review.JdkPaths#fillChar([CI)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([CC)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") "java.util.Arrays#fill([CC)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") "review.JdkPaths#fillChar([CI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#fillChar([CI)V") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#fillChar([CI)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#fillChar([CI)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([CC)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#fillChar([CI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") "java.util.Arrays#fill([CC)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") "review.JdkPaths#fillChar([CI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillChar([CI)V:0") "review.JdkPaths#fillChar([CI)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#fillChar([CI)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" "java.util.Arrays#fill([BB)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" "review.JdkPaths#fillNarrow([BI)V" "java.util.Arrays#fill([BB)V"

achates_tv_active_leaf "active:review.JdkPaths#fillNarrow([BI)V:0" ["java.util.Arrays#fill([BB)V", "review.JdkPaths#fillNarrow([BI)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([BB)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") "java.util.Arrays#fill([BB)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") "review.JdkPaths#fillNarrow([BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([BB)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") "java.util.Arrays#fill([BB)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") "review.JdkPaths#fillNarrow([BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillNarrow([BI)V:0") "review.JdkPaths#fillNarrow([BI)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" "review.JdkPaths#fillRowThenRead([[II)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkPaths#fillRowThenRead([[II)I:0" ["java.util.Arrays#fill([II)V", "review.JdkPaths#fillRowThenRead([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillRowThenRead([[II)I:0") "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" "java.util.Arrays#fill([SS)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" "review.JdkPaths#fillShortConst([S)V" "java.util.Arrays#fill([SS)V"

achates_tv_active_leaf "active:review.JdkPaths#fillShortConst([S)V:0" ["java.util.Arrays#fill([SS)V", "review.JdkPaths#fillShortConst([S)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([SS)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") "java.util.Arrays#fill([SS)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") "review.JdkPaths#fillShortConst([S)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([SS)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") "java.util.Arrays#fill([SS)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") "review.JdkPaths#fillShortConst([S)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#fillShortConst([S)V:0") "review.JdkPaths#fillShortConst([S)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" "review.JdkPaths#nullFillDead(I)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkPaths#nullFillDead(I)I:0" ["java.util.Arrays#fill([II)V", "review.JdkPaths#nullFillDead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") "review.JdkPaths#nullFillDead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") "review.JdkPaths#nullFillDead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#nullFillDead(I)I:0") "review.JdkPaths#nullFillDead(I)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" "review.JdkPaths#readBeforeNull([II)I" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkPaths#readBeforeNull([II)I:0" ["java.util.Arrays#fill([II)V", "review.JdkPaths#readBeforeNull([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") "review.JdkPaths#readBeforeNull([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") "review.JdkPaths#readBeforeNull([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#readBeforeNull([II)I:0") "review.JdkPaths#readBeforeNull([II)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" "review.JdkPaths#rowSelf([[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#rowSelf([[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#rowSelf([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") "review.JdkPaths#rowSelf([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") "review.JdkPaths#rowSelf([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowSelf([[II)V:0") "review.JdkPaths#rowSelf([[II)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" "review.JdkPaths#rowsDistinct([[JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#rowsDistinct([[JI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#rowsDistinct([[JI)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#rowsDistinct([[JI)V:0") "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#shiftDown([II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" "review.JdkPaths#shiftDown([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#shiftDown([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#shiftDown([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") "review.JdkPaths#shiftDown([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#shiftDown([II)V") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#shiftDown([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#shiftDown([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#shiftDown([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") "review.JdkPaths#shiftDown([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftDown([II)V:0") "review.JdkPaths#shiftDown([II)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#shiftDown([II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#shiftUp([II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" "review.JdkPaths#shiftUp([II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#shiftUp([II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#shiftUp([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") "review.JdkPaths#shiftUp([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#shiftUp([II)V") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#shiftUp([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#shiftUp([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#shiftUp([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") "review.JdkPaths#shiftUp([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#shiftUp([II)V:0") "review.JdkPaths#shiftUp([II)V"

achates_tv_words _root_.Ir.doc "review.JdkPaths#shiftUp([II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkPaths#viaAlias([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" "review.JdkPaths#viaAlias([II)I" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkPaths#viaAlias([II)I:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkPaths#viaAlias([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") "review.JdkPaths#viaAlias([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkPaths#viaAlias([II)I") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_reads _root_.Ir.doc "review.JdkPaths#viaAlias([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.JdkPaths#viaAlias([II)I"

achates_tv_route_record _root_.Ir.doc "review.JdkPaths#viaAlias([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") "review.JdkPaths#viaAlias([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkPaths#viaAlias([II)I:0") "review.JdkPaths#viaAlias([II)I"

achates_tv_words _root_.Ir.doc "review.JdkPaths#viaAlias([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" _root_.review.JdkPaths.boolTernaryFill

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" _root_.review.JdkPaths.copyIntoCopy

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" _root_.review.JdkPaths.copyOfLen

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" _root_.review.JdkPaths.copyOfNull

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" _root_.review.JdkPaths.copyRowToParam

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" _root_.review.JdkPaths.copyThenWrite

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" _root_.review.JdkPaths.divBeforeNull

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" _root_.review.JdkPaths.fillBool

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" _root_.review.JdkPaths.fillChar

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" _root_.review.JdkPaths.fillNarrow

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" _root_.review.JdkPaths.fillRowThenRead

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" _root_.review.JdkPaths.fillShortConst

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" _root_.review.JdkPaths.nullFillDead

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" _root_.review.JdkPaths.readBeforeNull

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" _root_.review.JdkPaths.rowSelf

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" _root_.review.JdkPaths.rowsDistinct

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" _root_.review.JdkPaths.shiftDown

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" _root_.review.JdkPaths.shiftUp

achates_tv_scalar_entry _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" _root_.review.JdkPaths.viaAlias

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#boolTernaryFill([ZI)I" _root_.review.JdkPaths.boolTernaryFill _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#boolTernaryFill([ZI)I" _root_.review.JdkPaths.boolTernaryFill _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#boolTernaryFill([ZI)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.boolTernaryFill.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#boolTernaryFill([ZI)I" _root_.review.JdkPaths.boolTernaryFill [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyIntoCopy([II)[I" _root_.review.JdkPaths.copyIntoCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyIntoCopy([II)[I" _root_.review.JdkPaths.copyIntoCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#copyIntoCopy([II)[I"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.copyIntoCopy.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#copyIntoCopy([II)[I" _root_.review.JdkPaths.copyIntoCopy [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfLen([II)[I" _root_.review.JdkPaths.copyOfLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfLen([II)[I" _root_.review.JdkPaths.copyOfLen _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#copyOfLen([II)[I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.copyOfLen.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#copyOfLen([II)[I" _root_.review.JdkPaths.copyOfLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfNull(I)I" _root_.review.JdkPaths.copyOfNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyOfNull(I)I" _root_.review.JdkPaths.copyOfNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#copyOfNull(I)I"
-- tv-kinds: call.jdk,expr.alen,expr.const,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.copyOfNull.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#copyOfNull(I)I" _root_.review.JdkPaths.copyOfNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyRowToParam([[I[II)V" _root_.review.JdkPaths.copyRowToParam _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyRowToParam([[I[II)V" _root_.review.JdkPaths.copyRowToParam _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#copyRowToParam([[I[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.copyRowToParam.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#copyRowToParam([[I[II)V" _root_.review.JdkPaths.copyRowToParam [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyThenWrite([I)I" _root_.review.JdkPaths.copyThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#copyThenWrite([I)I" _root_.review.JdkPaths.copyThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#copyThenWrite([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.const,expr.load,op.icmpgt,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.copyThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#copyThenWrite([I)I" _root_.review.JdkPaths.copyThenWrite [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#divBeforeNull(II)I" _root_.review.JdkPaths.divBeforeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#divBeforeNull(II)I" _root_.review.JdkPaths.divBeforeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#divBeforeNull(II)I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.assign,stmt.call,stmt.check.divisor,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.divBeforeNull.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#divBeforeNull(II)I" _root_.review.JdkPaths.divBeforeNull [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillBool([ZZ)V" _root_.review.JdkPaths.fillBool _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillBool([ZZ)V" _root_.review.JdkPaths.fillBool _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#fillBool([ZZ)V"
-- tv-kinds: call.jdk,expr.conv,expr.load,op.ofBool,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.fillBool.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#fillBool([ZZ)V" _root_.review.JdkPaths.fillBool [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillChar([CI)V" _root_.review.JdkPaths.fillChar _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillChar([CI)V" _root_.review.JdkPaths.fillChar _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#fillChar([CI)V"
-- tv-kinds: call.jdk,expr.conv,expr.load,op.i2c,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.C,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.fillChar.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#fillChar([CI)V" _root_.review.JdkPaths.fillChar [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillNarrow([BI)V" _root_.review.JdkPaths.fillNarrow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillNarrow([BI)V" _root_.review.JdkPaths.fillNarrow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#fillNarrow([BI)V"
-- tv-kinds: call.jdk,expr.conv,expr.load,op.i2b,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.fillNarrow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#fillNarrow([BI)V" _root_.review.JdkPaths.fillNarrow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillRowThenRead([[II)I" _root_.review.JdkPaths.fillRowThenRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillRowThenRead([[II)I" _root_.review.JdkPaths.fillRowThenRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#fillRowThenRead([[II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.const,expr.load,op.icmple,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.fillRowThenRead.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#fillRowThenRead([[II)I" _root_.review.JdkPaths.fillRowThenRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillShortConst([S)V" _root_.review.JdkPaths.fillShortConst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#fillShortConst([S)V" _root_.review.JdkPaths.fillShortConst _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#fillShortConst([S)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.S,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.fillShortConst.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#fillShortConst([S)V" _root_.review.JdkPaths.fillShortConst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#nullFillDead(I)I" _root_.review.JdkPaths.nullFillDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#nullFillDead(I)I" _root_.review.JdkPaths.nullFillDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#nullFillDead(I)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.nullFillDead.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#nullFillDead(I)I" _root_.review.JdkPaths.nullFillDead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#readBeforeNull([II)I" _root_.review.JdkPaths.readBeforeNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#readBeforeNull([II)I" _root_.review.JdkPaths.readBeforeNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#readBeforeNull([II)I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.JdkPaths.readBeforeNull.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#readBeforeNull([II)I" _root_.review.JdkPaths.readBeforeNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowSelf([[II)V" _root_.review.JdkPaths.rowSelf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowSelf([[II)V" _root_.review.JdkPaths.rowSelf _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#rowSelf([[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.rowSelf.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#rowSelf([[II)V" _root_.review.JdkPaths.rowSelf [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowsDistinct([[JI)V" _root_.review.JdkPaths.rowsDistinct _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#rowsDistinct([[JI)V" _root_.review.JdkPaths.rowsDistinct _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#rowsDistinct([[JI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.rowsDistinct.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#rowsDistinct([[JI)V" _root_.review.JdkPaths.rowsDistinct [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftDown([II)V" _root_.review.JdkPaths.shiftDown _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftDown([II)V" _root_.review.JdkPaths.shiftDown _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#shiftDown([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.shiftDown.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#shiftDown([II)V" _root_.review.JdkPaths.shiftDown [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftUp([II)V" _root_.review.JdkPaths.shiftUp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#shiftUp([II)V" _root_.review.JdkPaths.shiftUp _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#shiftUp([II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.shiftUp.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#shiftUp([II)V" _root_.review.JdkPaths.shiftUp [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#viaAlias([II)I" _root_.review.JdkPaths.viaAlias _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkPaths#viaAlias([II)I" _root_.review.JdkPaths.viaAlias _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkPaths#viaAlias([II)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.const,expr.load,op.icmple,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkPaths.viaAlias.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkPaths#viaAlias([II)I" _root_.review.JdkPaths.viaAlias [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
