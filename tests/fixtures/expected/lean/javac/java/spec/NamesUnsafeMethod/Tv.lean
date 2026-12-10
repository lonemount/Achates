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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0" ["spec.Names\x55nsafeMethod#\x55NSAFE(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55NSAFE(J)J:0") "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0" ["spec.Names\x55nsafeMethod#\x55nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0" ["spec.Names\x55nsafeMethod#get\x55nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#get\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0" ["spec.Names\x55nsafeMethod#is\x55nsafe(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#is\x55nsafe(II)I:0") "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0" ["spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I:0") "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0" ["spec.Names\x55nsafeMethod#\x75nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0" ["spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I:0") "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_active_leaf "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0" ["spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I" (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I:0") "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_words _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J" _root_.spec.NamesUn_safeMethod.UN_SAFE

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.Un_safe

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.getUn_safe

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I" _root_.spec.NamesUn_safeMethod.isUn_safe

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I" _root_.spec.NamesUn_safeMethod.myUn_safeHelper

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I" _root_.spec.NamesUn_safeMethod.un_safe

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I" _root_.spec.NamesUn_safeMethod.un_safeAdd

achates_tv_scalar_entry _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.un_safeUn_safe

-- tv-method: "spec.Names\x55nsafeMethod#\x55NSAFE(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.UN_SAFE.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55NSAFE(J)J" _root_.spec.NamesUn_safeMethod.UN_SAFE [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#\x55nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.Un_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.Un_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#get\x55nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.getUn_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#get\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.getUn_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#is\x55nsafe(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.isUn_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#is\x55nsafe(II)I" _root_.spec.NamesUn_safeMethod.isUn_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.myUn_safeHelper.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#my\x55nsafeHelper(II)I" _root_.spec.NamesUn_safeMethod.myUn_safeHelper [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#\x75nsafe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.un_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe(I)I" _root_.spec.NamesUn_safeMethod.un_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.un_safeAdd.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafeAdd(II)I" _root_.spec.NamesUn_safeMethod.un_safeAdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUn_safeMethod.un_safeUn_safe.tv : _root_.Sem.tv _root_.Ir.doc "spec.Names\x55nsafeMethod#\x75nsafe\x55nsafe(I)I" _root_.spec.NamesUn_safeMethod.un_safeUn_safe [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
