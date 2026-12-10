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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#afterNpe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#afterNpeGood(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#bad(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#callerOfDead(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#deadArmCall([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#good(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.DeadCall#liveCall(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpeGood(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#bad(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#callerOfDead(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#deadArmCall([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#good(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#liveCall(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#afterNpe(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.DeadCall#afterNpe(I)I" "review.DeadCall#bad(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#afterNpe(I)I" "review.DeadCall#afterNpe(I)I" "review.DeadCall#bad(I)I"

achates_tv_active_leaf "active:review.DeadCall#afterNpe(I)I:0" ["review.DeadCall#afterNpe(I)I", "review.DeadCall#bad(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") "review.DeadCall#afterNpe(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#afterNpe(I)I") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#bad(I)I") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#afterNpe(I)I" (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#afterNpe(I)I" (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#afterNpe(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#afterNpe(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#bad(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") "review.DeadCall#afterNpe(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpe(I)I:0") "review.DeadCall#afterNpe(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#afterNpe(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" "review.DeadCall#good(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" "review.DeadCall#afterNpeGood(I)I" "review.DeadCall#good(I)I"

achates_tv_active_leaf "active:review.DeadCall#afterNpeGood(I)I:0" ["review.DeadCall#afterNpeGood(I)I", "review.DeadCall#good(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") "review.DeadCall#afterNpeGood(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") "review.DeadCall#good(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#good(I)I") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#good(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") "review.DeadCall#afterNpeGood(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") "review.DeadCall#good(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#afterNpeGood(I)I:0") "review.DeadCall#afterNpeGood(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#bad(I)I"

achates_tv_active_leaf "active:review.DeadCall#bad(I)I:0" ["review.DeadCall#bad(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#bad(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#bad(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#bad(I)I") (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0") (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#bad(I)I" (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#bad(I)I" (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#bad(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#bad(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0") (achates_tv_active% "active:review.DeadCall#bad(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#bad(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#bad(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#callerOfDead(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" "review.DeadCall#afterNpe(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" "review.DeadCall#callerOfDead(I)I" "review.DeadCall#afterNpe(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" "review.DeadCall#afterNpe(I)I" "review.DeadCall#bad(I)I"

achates_tv_active_leaf "active:review.DeadCall#callerOfDead(I)I:0" ["review.DeadCall#afterNpe(I)I", "review.DeadCall#bad(I)I", "review.DeadCall#callerOfDead(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#afterNpe(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#callerOfDead(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#afterNpe(I)I") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#bad(I)I") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#callerOfDead(I)I") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#callerOfDead(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#callerOfDead(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#callerOfDead(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#afterNpe(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#bad(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#callerOfDead(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#callerOfDead(I)I:0") "review.DeadCall#callerOfDead(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#callerOfDead(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#deadArmCall([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" "review.DeadCall#bad(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" "review.DeadCall#deadArmCall([II)I" "review.DeadCall#bad(I)I"

achates_tv_active_leaf "active:review.DeadCall#deadArmCall([II)I:0" ["review.DeadCall#bad(I)I", "review.DeadCall#deadArmCall([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") "review.DeadCall#bad(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") "review.DeadCall#deadArmCall([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#bad(I)I") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#deadArmCall([II)I") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#deadArmCall([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#deadArmCall([II)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#deadArmCall([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") "review.DeadCall#bad(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") "review.DeadCall#deadArmCall([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#deadArmCall([II)I:0") "review.DeadCall#deadArmCall([II)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#deadArmCall([II)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#good(I)I"

achates_tv_active_leaf "active:review.DeadCall#good(I)I:0" ["review.DeadCall#good(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#good(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#good(I)I:0") "review.DeadCall#good(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#good(I)I") (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0") (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#good(I)I" (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#good(I)I" (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#good(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#good(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0") "review.DeadCall#good(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0") (achates_tv_active% "active:review.DeadCall#good(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#good(I)I:0") "review.DeadCall#good(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#good(I)I"

achates_tv_activation_root _root_.Ir.doc "review.DeadCall#liveCall(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.DeadCall#liveCall(I)I" "review.DeadCall#good(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.DeadCall#liveCall(I)I" "review.DeadCall#liveCall(I)I" "review.DeadCall#good(I)I"

achates_tv_active_leaf "active:review.DeadCall#liveCall(I)I:0" ["review.DeadCall#good(I)I", "review.DeadCall#liveCall(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") "review.DeadCall#good(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") "review.DeadCall#liveCall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#good(I)I") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.DeadCall#liveCall(I)I") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.DeadCall#liveCall(I)I" (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.DeadCall#liveCall(I)I" (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_reads _root_.Ir.doc "review.DeadCall#liveCall(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.DeadCall#liveCall(I)I"

achates_tv_route_record _root_.Ir.doc "review.DeadCall#liveCall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") "review.DeadCall#good(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") "review.DeadCall#liveCall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.DeadCall#liveCall(I)I:0") "review.DeadCall#liveCall(I)I"

achates_tv_words _root_.Ir.doc "review.DeadCall#liveCall(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#afterNpe(I)I" _root_.review.DeadCall.afterNpe

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" _root_.review.DeadCall.afterNpeGood

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#bad(I)I" _root_.review.DeadCall.bad

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" _root_.review.DeadCall.callerOfDead

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" _root_.review.DeadCall.deadArmCall

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#good(I)I" _root_.review.DeadCall.good

achates_tv_scalar_entry _root_.Ir.doc "review.DeadCall#liveCall(I)I" _root_.review.DeadCall.liveCall

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#bad(I)I" _root_.review.DeadCall.bad _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#bad(I)I" _root_.review.DeadCall.bad _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadCall#bad(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadCall.bad.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#bad(I)I" _root_.review.DeadCall.bad [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpe(I)I" _root_.review.DeadCall.afterNpe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpe(I)I" _root_.review.DeadCall.afterNpe _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadCall#afterNpe(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadCall.afterNpe.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#afterNpe(I)I" _root_.review.DeadCall.afterNpe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DeadCall#good(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.DeadCall.good.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#good(I)I" _root_.review.DeadCall.good [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpeGood(I)I" _root_.review.DeadCall.afterNpeGood _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#afterNpeGood(I)I" _root_.review.DeadCall.afterNpeGood _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadCall#afterNpeGood(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadCall.afterNpeGood.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#afterNpeGood(I)I" _root_.review.DeadCall.afterNpeGood [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#callerOfDead(I)I" _root_.review.DeadCall.callerOfDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#callerOfDead(I)I" _root_.review.DeadCall.callerOfDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadCall#callerOfDead(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.DeadCall.callerOfDead.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#callerOfDead(I)I" _root_.review.DeadCall.callerOfDead [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#deadArmCall([II)I" _root_.review.DeadCall.deadArmCall _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.DeadCall#deadArmCall([II)I" _root_.review.DeadCall.deadArmCall _root_.Sem.Tv.Direction.backward

-- tv-method: "review.DeadCall#deadArmCall([II)I"
-- tv-kinds: call.static,cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.DeadCall.deadArmCall.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#deadArmCall([II)I" _root_.review.DeadCall.deadArmCall [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.DeadCall#liveCall(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.DeadCall.liveCall.tv : _root_.Sem.tv _root_.Ir.doc "review.DeadCall#liveCall(I)I" _root_.review.DeadCall.liveCall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
