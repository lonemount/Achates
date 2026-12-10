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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" "pitfall.PitUnsignedHelperKt#clampInt(I)I" "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0" ["pitfall.PitUnsignedHelperKt#clampInt(I)I", "pitfall.PitUnsignedHelperKt#cmpInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#clampInt(I)I:0") "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0" ["pitfall.PitUnsignedHelperKt#cmpInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpInt(II)I:0") "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0" ["pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#cmpLong(JJ)I:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0" ["pitfall.PitUnsignedHelperKt#divInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divInt(II)I:0") "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" "pitfall.PitUnsignedHelperKt#divLong(JJ)J" "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0" ["pitfall.PitUnsignedHelperKt#cmpLong(JJ)I", "pitfall.PitUnsignedHelperKt#divLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#divLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0" ["pitfall.PitUnsignedHelperKt#ltInt(II)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#ltInt(II)Z:0") "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0" ["pitfall.PitUnsignedHelperKt#remInt(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remInt(II)I:0") "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" "pitfall.PitUnsignedHelperKt#remLong(JJ)J" "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" "pitfall.PitUnsignedHelperKt#divLong(JJ)J" "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0" ["pitfall.PitUnsignedHelperKt#cmpLong(JJ)I", "pitfall.PitUnsignedHelperKt#divLong(JJ)J", "pitfall.PitUnsignedHelperKt#remLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 1

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 2

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") 0 4

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#divLong(JJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#remLong(JJ)J:0") "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_active_leaf "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0" ["pitfall.PitUnsignedHelperKt#toLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J" (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitUnsignedHelperKt#toLong(I)J:0") "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_words _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" _root_.pitfall.PitUnsignedHelperKt.clampInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I" _root_.pitfall.PitUnsignedHelperKt.cmpInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" _root_.pitfall.PitUnsignedHelperKt.cmpLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I" _root_.pitfall.PitUnsignedHelperKt.divInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" _root_.pitfall.PitUnsignedHelperKt.divLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z" _root_.pitfall.PitUnsignedHelperKt.ltInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I" _root_.pitfall.PitUnsignedHelperKt.remInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" _root_.pitfall.PitUnsignedHelperKt.remLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J" _root_.pitfall.PitUnsignedHelperKt.toLong

-- tv-method: "pitfall.PitUnsignedHelperKt#cmpInt(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmpne,op.ixor,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.cmpInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpInt(II)I" _root_.pitfall.PitUnsignedHelperKt.cmpInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#clampInt(I)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.clampInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#clampInt(I)I" _root_.pitfall.PitUnsignedHelperKt.clampInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmpne,op.lcmp,op.lxor,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.cmpLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#cmpLong(JJ)I" _root_.pitfall.PitUnsignedHelperKt.cmpLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#divInt(II)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.divInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divInt(II)I" _root_.pitfall.PitUnsignedHelperKt.divInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#divLong(JJ)J"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.icmplt,op.ladd,op.lcmp,op.ldiv,op.lmul,op.lshl,op.lsub,op.lushr,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.divLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#divLong(JJ)J" _root_.pitfall.PitUnsignedHelperKt.divLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#ltInt(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.ixor,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.ltInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#ltInt(II)Z" _root_.pitfall.PitUnsignedHelperKt.ltInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#remInt(II)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.l2i,op.land,op.lrem,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.remInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remInt(II)I" _root_.pitfall.PitUnsignedHelperKt.remInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#remLong(JJ)J"
-- tv-kinds: call.static,expr.binop,expr.load,op.lmul,op.lsub,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.remLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#remLong(JJ)J" _root_.pitfall.PitUnsignedHelperKt.remLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitUnsignedHelperKt#toLong(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitUnsignedHelperKt.toLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitUnsignedHelperKt#toLong(I)J" _root_.pitfall.PitUnsignedHelperKt.toLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
