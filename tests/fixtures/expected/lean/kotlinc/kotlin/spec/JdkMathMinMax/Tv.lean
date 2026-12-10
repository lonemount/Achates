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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#max(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#min(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#min(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" "spec.JdkMathMinMaxKt#clamp(III)I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" "spec.JdkMathMinMaxKt#clamp(III)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#clamp(III)I:0" ["java.lang.Math#max(II)I", "java.lang.Math#min(II)I", "spec.JdkMathMinMaxKt#clamp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clamp(III)I:0") "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "spec.JdkMathMinMaxKt#clampLong(JJJ)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0" ["java.lang.Math#max(JJ)J", "java.lang.Math#min(JJ)J", "spec.JdkMathMinMaxKt#clampLong(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#clampLong(JJJ)J:0") "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" "spec.JdkMathMinMaxKt#maxAtEdges()I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMaxKt#maxAtEdges()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdges()I:0") "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" "spec.JdkMathMinMaxKt#maxI(II)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxI(II)I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMaxKt#maxI(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxI(II)I:0") "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" "spec.JdkMathMinMaxKt#maxJ(JJ)J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMaxKt#maxJ(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxJ(JJ)J:0") "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" "spec.JdkMathMinMaxKt#maxOf([I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxOf([I)I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMaxKt#maxOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOf([I)I:0") "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" "spec.JdkMathMinMaxKt#maxOfLong([J)J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMaxKt#maxOfLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#maxOfLong([J)J:0") "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" "spec.JdkMathMinMaxKt#minAtEdges()I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minAtEdges()I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMaxKt#minAtEdges()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdges()I:0") "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" "spec.JdkMathMinMaxKt#minAtEdgesLong()J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMaxKt#minAtEdgesLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minAtEdgesLong()J:0") "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" "spec.JdkMathMinMaxKt#minI(II)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minI(II)I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMaxKt#minI(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minI(II)I:0") "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" "spec.JdkMathMinMaxKt#minJ(JJ)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMaxKt#minJ(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minJ(JJ)J:0") "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" "spec.JdkMathMinMaxKt#minOf([I)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minOf([I)I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMaxKt#minOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOf([I)I:0") "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" "spec.JdkMathMinMaxKt#minOfLong([J)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMaxKt#minOfLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMaxKt#minOfLong([J)J:0") "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.maxOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMaxKt.maxOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.maxOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.maxOfLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMaxKt.maxOfLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.maxOfLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.minOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMaxKt.minOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.minOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.minOfLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMaxKt.minOfLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMaxKt.minOfLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" _root_.spec.JdkMathMinMaxKt.clamp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" _root_.spec.JdkMathMinMaxKt.clampLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" _root_.spec.JdkMathMinMaxKt.maxAtEdges

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.maxAtEdgesLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" _root_.spec.JdkMathMinMaxKt.maxI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" _root_.spec.JdkMathMinMaxKt.maxJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" _root_.spec.JdkMathMinMaxKt.maxOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" _root_.spec.JdkMathMinMaxKt.maxOfLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" _root_.spec.JdkMathMinMaxKt.minAtEdges

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.minAtEdgesLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" _root_.spec.JdkMathMinMaxKt.minI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" _root_.spec.JdkMathMinMaxKt.minJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" _root_.spec.JdkMathMinMaxKt.minOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" _root_.spec.JdkMathMinMaxKt.minOfLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clamp(III)I" _root_.spec.JdkMathMinMaxKt.clamp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clamp(III)I" _root_.spec.JdkMathMinMaxKt.clamp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#clamp(III)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.clamp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#clamp(III)I" _root_.spec.JdkMathMinMaxKt.clamp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clampLong(JJJ)J" _root_.spec.JdkMathMinMaxKt.clampLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#clampLong(JJJ)J" _root_.spec.JdkMathMinMaxKt.clampLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#clampLong(JJJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.clampLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#clampLong(JJJ)J" _root_.spec.JdkMathMinMaxKt.clampLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdges()I" _root_.spec.JdkMathMinMaxKt.maxAtEdges _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdges()I" _root_.spec.JdkMathMinMaxKt.maxAtEdges _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxAtEdges()I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxAtEdges.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdges()I" _root_.spec.JdkMathMinMaxKt.maxAtEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.maxAtEdgesLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.maxAtEdgesLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxAtEdgesLong()J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxAtEdgesLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.maxAtEdgesLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxI(II)I" _root_.spec.JdkMathMinMaxKt.maxI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxI(II)I" _root_.spec.JdkMathMinMaxKt.maxI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxI(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxI(II)I" _root_.spec.JdkMathMinMaxKt.maxI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxJ(JJ)J" _root_.spec.JdkMathMinMaxKt.maxJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxJ(JJ)J" _root_.spec.JdkMathMinMaxKt.maxJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxJ(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxJ(JJ)J" _root_.spec.JdkMathMinMaxKt.maxJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOf([I)I" _root_.spec.JdkMathMinMaxKt.maxOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOf([I)I" _root_.spec.JdkMathMinMaxKt.maxOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxOf([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOf([I)I" _root_.spec.JdkMathMinMaxKt.maxOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOfLong([J)J" _root_.spec.JdkMathMinMaxKt.maxOfLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#maxOfLong([J)J" _root_.spec.JdkMathMinMaxKt.maxOfLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#maxOfLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.maxOfLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#maxOfLong([J)J" _root_.spec.JdkMathMinMaxKt.maxOfLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdges()I" _root_.spec.JdkMathMinMaxKt.minAtEdges _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdges()I" _root_.spec.JdkMathMinMaxKt.minAtEdges _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minAtEdges()I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minAtEdges.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdges()I" _root_.spec.JdkMathMinMaxKt.minAtEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.minAtEdgesLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.minAtEdgesLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minAtEdgesLong()J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minAtEdgesLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minAtEdgesLong()J" _root_.spec.JdkMathMinMaxKt.minAtEdgesLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minI(II)I" _root_.spec.JdkMathMinMaxKt.minI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minI(II)I" _root_.spec.JdkMathMinMaxKt.minI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minI(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minI(II)I" _root_.spec.JdkMathMinMaxKt.minI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minJ(JJ)J" _root_.spec.JdkMathMinMaxKt.minJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minJ(JJ)J" _root_.spec.JdkMathMinMaxKt.minJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minJ(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minJ(JJ)J" _root_.spec.JdkMathMinMaxKt.minJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOf([I)I" _root_.spec.JdkMathMinMaxKt.minOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOf([I)I" _root_.spec.JdkMathMinMaxKt.minOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minOf([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minOf([I)I" _root_.spec.JdkMathMinMaxKt.minOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOfLong([J)J" _root_.spec.JdkMathMinMaxKt.minOfLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMaxKt#minOfLong([J)J" _root_.spec.JdkMathMinMaxKt.minOfLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMaxKt#minOfLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMaxKt.minOfLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMaxKt#minOfLong([J)J" _root_.spec.JdkMathMinMaxKt.minOfLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
