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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "java.lang.Math#abs(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#absLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#absOfMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" "pitfall.PitAbsMin#abs(I)I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:pitfall.PitAbsMin#abs(I)I:0" ["java.lang.Math#abs(I)I", "pitfall.PitAbsMin#abs(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") "pitfall.PitAbsMin#abs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") "pitfall.PitAbsMin#abs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#abs(I)I:0") "pitfall.PitAbsMin#abs(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" "pitfall.PitAbsMin#absLong(J)J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:pitfall.PitAbsMin#absLong(J)J:0" ["java.lang.Math#abs(J)J", "pitfall.PitAbsMin#absLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") "pitfall.PitAbsMin#absLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J"

achates_tv_route_record _root_.Ir.doc "java.lang.Math#abs(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") "pitfall.PitAbsMin#absLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absLong(J)J:0") "pitfall.PitAbsMin#absLong(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" "pitfall.PitAbsMin#absNegative(I)Z" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:pitfall.PitAbsMin#absNegative(I)Z:0" ["java.lang.Math#abs(I)I", "pitfall.PitAbsMin#absNegative(I)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegative(I)Z:0") "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" "pitfall.PitAbsMin#absNegativeLong(J)Z" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0" ["java.lang.Math#abs(J)J", "pitfall.PitAbsMin#absNegativeLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absNegativeLong(J)Z:0") "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" "java.lang.Math#abs(I)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" "pitfall.PitAbsMin#absOfMin()I" "java.lang.Math#abs(I)I"

achates_tv_active_leaf "active:pitfall.PitAbsMin#absOfMin()I:0" ["java.lang.Math#abs(I)I", "pitfall.PitAbsMin#absOfMin()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") "java.lang.Math#abs(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") "pitfall.PitAbsMin#absOfMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") "java.lang.Math#abs(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") "pitfall.PitAbsMin#absOfMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMin()I:0") "pitfall.PitAbsMin#absOfMin()I"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" "pitfall.PitAbsMin#absOfMinLong()J" "java.lang.Math#abs(J)J"

achates_tv_active_leaf "active:pitfall.PitAbsMin#absOfMinLong()J:0" ["java.lang.Math#abs(J)J", "pitfall.PitAbsMin#absOfMinLong()J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") "java.lang.Math#abs(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAbsMin#absOfMinLong()J:0") "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_words _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" _root_.pitfall.PitAbsMin.abs

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" _root_.pitfall.PitAbsMin.absLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" _root_.pitfall.PitAbsMin.absNegative

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" _root_.pitfall.PitAbsMin.absNegativeLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" _root_.pitfall.PitAbsMin.absOfMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" _root_.pitfall.PitAbsMin.absOfMinLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#abs(I)I" _root_.pitfall.PitAbsMin.abs _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#abs(I)I" _root_.pitfall.PitAbsMin.abs _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#abs(I)I"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAbsMin.abs.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#abs(I)I" _root_.pitfall.PitAbsMin.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absLong(J)J" _root_.pitfall.PitAbsMin.absLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absLong(J)J" _root_.pitfall.PitAbsMin.absLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#absLong(J)J"
-- tv-kinds: call.jdk,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAbsMin.absLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#absLong(J)J" _root_.pitfall.PitAbsMin.absLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegative(I)Z" _root_.pitfall.PitAbsMin.absNegative _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegative(I)Z" _root_.pitfall.PitAbsMin.absNegative _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#absNegative(I)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitAbsMin.absNegative.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#absNegative(I)Z" _root_.pitfall.PitAbsMin.absNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegativeLong(J)Z" _root_.pitfall.PitAbsMin.absNegativeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absNegativeLong(J)Z" _root_.pitfall.PitAbsMin.absNegativeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#absNegativeLong(J)Z"
-- tv-kinds: call.jdk,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitAbsMin.absNegativeLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#absNegativeLong(J)Z" _root_.pitfall.PitAbsMin.absNegativeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMin()I" _root_.pitfall.PitAbsMin.absOfMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMin()I" _root_.pitfall.PitAbsMin.absOfMin _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#absOfMin()I"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAbsMin.absOfMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#absOfMin()I" _root_.pitfall.PitAbsMin.absOfMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMinLong()J" _root_.pitfall.PitAbsMin.absOfMinLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAbsMin#absOfMinLong()J" _root_.pitfall.PitAbsMin.absOfMinLong _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitAbsMin#absOfMinLong()J"
-- tv-kinds: call.jdk,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAbsMin.absOfMinLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAbsMin#absOfMinLong()J" _root_.pitfall.PitAbsMin.absOfMinLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
