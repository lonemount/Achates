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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#copyOf([II)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.util.Arrays#fill([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" "review.JdkIndexPaths#copyAcrossLevels([[[II)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkIndexPaths#copyAcrossLevels([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_route_record _root_.Ir.doc "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyAcrossLevels([[[II)V:0") "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" "java.util.Arrays#copyOf([II)[I"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" "java.util.Arrays#copyOf([II)[I"

achates_tv_active_leaf "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0" ["java.util.Arrays#copyOf([II)[I", "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#copyOf([II)[I"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") "java.util.Arrays#copyOf([II)[I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyOfRowIntoRow([[II)V:0") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" "review.JdkIndexPaths#copyToSameDeep([[[JI)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkIndexPaths#copyToSameDeep([[[JI)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#copyToSameDeep([[[JI)V:0") "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" "review.JdkIndexPaths#fillAlenRow([[I[II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0" ["java.util.Arrays#fill([II)V", "review.JdkIndexPaths#fillAlenRow([[I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_route_record _root_.Ir.doc "java.util.Arrays#fill([II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillAlenRow([[I[II)V:0") "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" "review.JdkIndexPaths#fillDivRow([[IIII)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0" ["java.util.Arrays#fill([II)V", "review.JdkIndexPaths#fillDivRow([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillDivRow([[IIII)V:0") "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" "java.util.Arrays#fill([II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" "review.JdkIndexPaths#fillNestedRow([[[II)V" "java.util.Arrays#fill([II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0" ["java.util.Arrays#fill([II)V", "review.JdkIndexPaths#fillNestedRow([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") "java.util.Arrays#fill([II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#fillNestedRow([[[II)V:0") "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_activation_edge _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_activation_reach _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" "review.JdkIndexPaths#selfDivRow([[IIII)V" "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_active_leaf "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0" ["java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V", "review.JdkIndexPaths#selfDivRow([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_reached_member (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_route_record _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") "java.lang.System#arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.JdkIndexPaths#selfDivRow([[IIII)V:0") "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_words _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" _root_.review.JdkIndexPaths.copyAcrossLevels

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" _root_.review.JdkIndexPaths.copyOfRowIntoRow

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" _root_.review.JdkIndexPaths.copyToSameDeep

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" _root_.review.JdkIndexPaths.fillAlenRow

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" _root_.review.JdkIndexPaths.fillDivRow

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" _root_.review.JdkIndexPaths.fillNestedRow

achates_tv_scalar_entry _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" _root_.review.JdkIndexPaths.selfDivRow

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyAcrossLevels([[[II)V" _root_.review.JdkIndexPaths.copyAcrossLevels _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyAcrossLevels([[[II)V" _root_.review.JdkIndexPaths.copyAcrossLevels _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#copyAcrossLevels([[[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.copyAcrossLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#copyAcrossLevels([[[II)V" _root_.review.JdkIndexPaths.copyAcrossLevels [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" _root_.review.JdkIndexPaths.copyOfRowIntoRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" _root_.review.JdkIndexPaths.copyOfRowIntoRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#copyOfRowIntoRow([[II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.copyOfRowIntoRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#copyOfRowIntoRow([[II)V" _root_.review.JdkIndexPaths.copyOfRowIntoRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyToSameDeep([[[JI)V" _root_.review.JdkIndexPaths.copyToSameDeep _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#copyToSameDeep([[[JI)V" _root_.review.JdkIndexPaths.copyToSameDeep _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#copyToSameDeep([[[JI)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.copyToSameDeep.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#copyToSameDeep([[[JI)V" _root_.review.JdkIndexPaths.copyToSameDeep [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillAlenRow([[I[II)V" _root_.review.JdkIndexPaths.fillAlenRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillAlenRow([[I[II)V" _root_.review.JdkIndexPaths.fillAlenRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#fillAlenRow([[I[II)V"
-- tv-kinds: call.jdk,expr.alen,expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.fillAlenRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#fillAlenRow([[I[II)V" _root_.review.JdkIndexPaths.fillAlenRow [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillDivRow([[IIII)V" _root_.review.JdkIndexPaths.fillDivRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillDivRow([[IIII)V" _root_.review.JdkIndexPaths.fillDivRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#fillDivRow([[IIII)V"
-- tv-kinds: call.jdk,expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.call,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.fillDivRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#fillDivRow([[IIII)V" _root_.review.JdkIndexPaths.fillDivRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillNestedRow([[[II)V" _root_.review.JdkIndexPaths.fillNestedRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#fillNestedRow([[[II)V" _root_.review.JdkIndexPaths.fillNestedRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#fillNestedRow([[[II)V"
-- tv-kinds: call.jdk,expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.fillNestedRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#fillNestedRow([[[II)V" _root_.review.JdkIndexPaths.fillNestedRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#selfDivRow([[IIII)V" _root_.review.JdkIndexPaths.selfDivRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.JdkIndexPaths#selfDivRow([[IIII)V" _root_.review.JdkIndexPaths.selfDivRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.JdkIndexPaths#selfDivRow([[IIII)V"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.call,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.JdkIndexPaths.selfDivRow.tv : _root_.Sem.tv _root_.Ir.doc "review.JdkIndexPaths#selfDivRow([[IIII)V" _root_.review.JdkIndexPaths.selfDivRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
