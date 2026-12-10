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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#clamp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxI(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minI(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minOf([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clamp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxI(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minI(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOf([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" "spec.JdkMathMinMax#clamp(III)I" "java.lang.Math#max(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" "spec.JdkMathMinMax#clamp(III)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#clamp(III)I:0" ["java.lang.Math#max(II)I", "java.lang.Math#min(II)I", "spec.JdkMathMinMax#clamp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "spec.JdkMathMinMax#clamp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(II)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "spec.JdkMathMinMax#clamp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clamp(III)I:0") "spec.JdkMathMinMax#clamp(III)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" "spec.JdkMathMinMax#clampLong(JJJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" "spec.JdkMathMinMax#clampLong(JJJ)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#clampLong(JJJ)J:0" ["java.lang.Math#max(JJ)J", "java.lang.Math#min(JJ)J", "spec.JdkMathMinMax#clampLong(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#max(JJ)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#min(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#clampLong(JJJ)J:0") "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" "spec.JdkMathMinMax#maxAtEdges()I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxAtEdges()I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMax#maxAtEdges()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdges()I:0") "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" "spec.JdkMathMinMax#maxAtEdgesLong()J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMax#maxAtEdgesLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxAtEdgesLong()J:0") "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" "spec.JdkMathMinMax#maxI(II)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxI(II)I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMax#maxI(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") "spec.JdkMathMinMax#maxI(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") "spec.JdkMathMinMax#maxI(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxI(II)I:0") "spec.JdkMathMinMax#maxI(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" "spec.JdkMathMinMax#maxJ(JJ)J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxJ(JJ)J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMax#maxJ(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxJ(JJ)J:0") "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" "java.lang.Math#max(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" "spec.JdkMathMinMax#maxOf([I)I" "java.lang.Math#max(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxOf([I)I:0" ["java.lang.Math#max(II)I", "spec.JdkMathMinMax#maxOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") "java.lang.Math#max(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") "java.lang.Math#max(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOf([I)I:0") "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" "java.lang.Math#max(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" "spec.JdkMathMinMax#maxOfLong([J)J" "java.lang.Math#max(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#maxOfLong([J)J:0" ["java.lang.Math#max(JJ)J", "spec.JdkMathMinMax#maxOfLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") "java.lang.Math#max(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") "java.lang.Math#max(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#maxOfLong([J)J:0") "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" "spec.JdkMathMinMax#minAtEdges()I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minAtEdges()I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMax#minAtEdges()I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdges()I:0") "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" "spec.JdkMathMinMax#minAtEdgesLong()J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minAtEdgesLong()J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMax#minAtEdgesLong()J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minAtEdgesLong()J:0") "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" "spec.JdkMathMinMax#minI(II)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minI(II)I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMax#minI(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") "spec.JdkMathMinMax#minI(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") "spec.JdkMathMinMax#minI(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minI(II)I:0") "spec.JdkMathMinMax#minI(II)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" "spec.JdkMathMinMax#minJ(JJ)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minJ(JJ)J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMax#minJ(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minJ(JJ)J:0") "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" "java.lang.Math#min(II)I"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" "spec.JdkMathMinMax#minOf([I)I" "java.lang.Math#min(II)I"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minOf([I)I:0" ["java.lang.Math#min(II)I", "spec.JdkMathMinMax#minOf([I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") "java.lang.Math#min(II)I"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") "spec.JdkMathMinMax#minOf([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") "java.lang.Math#min(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") "spec.JdkMathMinMax#minOf([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOf([I)I:0") "spec.JdkMathMinMax#minOf([I)I"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I"

achates_tv_activation_root _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" "java.lang.Math#min(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" "spec.JdkMathMinMax#minOfLong([J)J" "java.lang.Math#min(JJ)J"

achates_tv_active_leaf "active:spec.JdkMathMinMax#minOfLong([J)J:0" ["java.lang.Math#min(JJ)J", "spec.JdkMathMinMax#minOfLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") "java.lang.Math#min(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_reads _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_route_record _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") "java.lang.Math#min(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.JdkMathMinMax#minOfLong([J)J:0") "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_words _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.maxOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMax.maxOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.maxOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.maxOfLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMax.maxOfLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.maxOfLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.minOf.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMax.minOf.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.minOf.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.minOfLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.JdkMathMinMax.minOfLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.JdkMathMinMax.minOfLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" _root_.spec.JdkMathMinMax.clamp

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" _root_.spec.JdkMathMinMax.clampLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" _root_.spec.JdkMathMinMax.maxAtEdges

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" _root_.spec.JdkMathMinMax.maxAtEdgesLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" _root_.spec.JdkMathMinMax.maxI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" _root_.spec.JdkMathMinMax.maxJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" _root_.spec.JdkMathMinMax.maxOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" _root_.spec.JdkMathMinMax.maxOfLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" _root_.spec.JdkMathMinMax.minAtEdges

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" _root_.spec.JdkMathMinMax.minAtEdgesLong

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" _root_.spec.JdkMathMinMax.minI

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" _root_.spec.JdkMathMinMax.minJ

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" _root_.spec.JdkMathMinMax.minOf

achates_tv_scalar_entry _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" _root_.spec.JdkMathMinMax.minOfLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clamp(III)I" _root_.spec.JdkMathMinMax.clamp _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clamp(III)I" _root_.spec.JdkMathMinMax.clamp _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#clamp(III)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMax.clamp.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#clamp(III)I" _root_.spec.JdkMathMinMax.clamp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clampLong(JJJ)J" _root_.spec.JdkMathMinMax.clampLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#clampLong(JJJ)J" _root_.spec.JdkMathMinMax.clampLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#clampLong(JJJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMax.clampLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#clampLong(JJJ)J" _root_.spec.JdkMathMinMax.clampLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdges()I" _root_.spec.JdkMathMinMax.maxAtEdges _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdges()I" _root_.spec.JdkMathMinMax.maxAtEdges _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxAtEdges()I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxAtEdges.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdges()I" _root_.spec.JdkMathMinMax.maxAtEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdgesLong()J" _root_.spec.JdkMathMinMax.maxAtEdgesLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxAtEdgesLong()J" _root_.spec.JdkMathMinMax.maxAtEdgesLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxAtEdgesLong()J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxAtEdgesLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxAtEdgesLong()J" _root_.spec.JdkMathMinMax.maxAtEdgesLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxI(II)I" _root_.spec.JdkMathMinMax.maxI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxI(II)I" _root_.spec.JdkMathMinMax.maxI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxI(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxI(II)I" _root_.spec.JdkMathMinMax.maxI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxJ(JJ)J" _root_.spec.JdkMathMinMax.maxJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxJ(JJ)J" _root_.spec.JdkMathMinMax.maxJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxJ(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxJ(JJ)J" _root_.spec.JdkMathMinMax.maxJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOf([I)I" _root_.spec.JdkMathMinMax.maxOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOf([I)I" _root_.spec.JdkMathMinMax.maxOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxOf([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxOf([I)I" _root_.spec.JdkMathMinMax.maxOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOfLong([J)J" _root_.spec.JdkMathMinMax.maxOfLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#maxOfLong([J)J" _root_.spec.JdkMathMinMax.maxOfLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#maxOfLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMax.maxOfLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#maxOfLong([J)J" _root_.spec.JdkMathMinMax.maxOfLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdges()I" _root_.spec.JdkMathMinMax.minAtEdges _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdges()I" _root_.spec.JdkMathMinMax.minAtEdges _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minAtEdges()I"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMax.minAtEdges.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minAtEdges()I" _root_.spec.JdkMathMinMax.minAtEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdgesLong()J" _root_.spec.JdkMathMinMax.minAtEdgesLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minAtEdgesLong()J" _root_.spec.JdkMathMinMax.minAtEdgesLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minAtEdgesLong()J"
-- tv-kinds: call.jdk,expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMax.minAtEdgesLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minAtEdgesLong()J" _root_.spec.JdkMathMinMax.minAtEdgesLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minI(II)I" _root_.spec.JdkMathMinMax.minI _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minI(II)I" _root_.spec.JdkMathMinMax.minI _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minI(II)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.JdkMathMinMax.minI.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minI(II)I" _root_.spec.JdkMathMinMax.minI [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minJ(JJ)J" _root_.spec.JdkMathMinMax.minJ _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minJ(JJ)J" _root_.spec.JdkMathMinMax.minJ _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minJ(JJ)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.JdkMathMinMax.minJ.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minJ(JJ)J" _root_.spec.JdkMathMinMax.minJ [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOf([I)I" _root_.spec.JdkMathMinMax.minOf _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOf([I)I" _root_.spec.JdkMathMinMax.minOf _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minOf([I)I"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMax.minOf.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minOf([I)I" _root_.spec.JdkMathMinMax.minOf [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOfLong([J)J" _root_.spec.JdkMathMinMax.minOfLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.JdkMathMinMax#minOfLong([J)J" _root_.spec.JdkMathMinMax.minOfLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.JdkMathMinMax#minOfLong([J)J"
-- tv-kinds: call.jdk,cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.JdkMathMinMax.minOfLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.JdkMathMinMax#minOfLong([J)J" _root_.spec.JdkMathMinMax.minOfLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
