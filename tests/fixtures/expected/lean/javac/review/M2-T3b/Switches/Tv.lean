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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#allReturn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#fall(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#inLongLoop(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#ladder(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#nested(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#reassign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#selDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Switches#sparse(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#allReturn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#fall(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#inLongLoop(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#ladder(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#nested(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#reassign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#selDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Switches#sparse(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#allReturn(I)I"

achates_tv_active_leaf "active:rv.Switches#allReturn(I)I:0" ["rv.Switches#allReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") "rv.Switches#allReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#allReturn(I)I") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#allReturn(I)I" (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#allReturn(I)I" (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#allReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#allReturn(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#allReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") "rv.Switches#allReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#allReturn(I)I:0") "rv.Switches#allReturn(I)I"

achates_tv_words _root_.Ir.doc "rv.Switches#allReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#dense(I)I"

achates_tv_active_leaf "active:rv.Switches#dense(I)I:0" ["rv.Switches#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#dense(I)I:0") "rv.Switches#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#dense(I)I") (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0") (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#dense(I)I" (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#dense(I)I" (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#dense(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0") "rv.Switches#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0") (achates_tv_active% "active:rv.Switches#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#dense(I)I:0") "rv.Switches#dense(I)I"

achates_tv_words _root_.Ir.doc "rv.Switches#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#fall(I)I"

achates_tv_active_leaf "active:rv.Switches#fall(I)I:0" ["rv.Switches#fall(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#fall(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#fall(I)I:0") "rv.Switches#fall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#fall(I)I") (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0") (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#fall(I)I" (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#fall(I)I" (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#fall(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#fall(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#fall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0") "rv.Switches#fall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0") (achates_tv_active% "active:rv.Switches#fall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#fall(I)I:0") "rv.Switches#fall(I)I"

achates_tv_words _root_.Ir.doc "rv.Switches#fall(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#inLongLoop(J)J"

achates_tv_active_leaf "active:rv.Switches#inLongLoop(J)J:0" ["rv.Switches#inLongLoop(J)J"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") "rv.Switches#inLongLoop(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#inLongLoop(J)J") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#inLongLoop(J)J" (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#inLongLoop(J)J" (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#inLongLoop(J)J"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#inLongLoop(J)J"

achates_tv_route_record _root_.Ir.doc "rv.Switches#inLongLoop(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") "rv.Switches#inLongLoop(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#inLongLoop(J)J:0") "rv.Switches#inLongLoop(J)J"

achates_tv_words _root_.Ir.doc "rv.Switches#inLongLoop(J)J"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#ladder(II)I"

achates_tv_active_leaf "active:rv.Switches#ladder(II)I:0" ["rv.Switches#ladder(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#ladder(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#ladder(II)I:0") "rv.Switches#ladder(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#ladder(II)I") (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0") (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#ladder(II)I" (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#ladder(II)I" (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#ladder(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#ladder(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#ladder(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0") "rv.Switches#ladder(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0") (achates_tv_active% "active:rv.Switches#ladder(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#ladder(II)I:0") "rv.Switches#ladder(II)I"

achates_tv_words _root_.Ir.doc "rv.Switches#ladder(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#nested(II)I"

achates_tv_active_leaf "active:rv.Switches#nested(II)I:0" ["rv.Switches#nested(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#nested(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#nested(II)I:0") "rv.Switches#nested(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#nested(II)I") (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0") (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#nested(II)I" (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#nested(II)I" (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#nested(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#nested(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#nested(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0") "rv.Switches#nested(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0") (achates_tv_active% "active:rv.Switches#nested(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#nested(II)I:0") "rv.Switches#nested(II)I"

achates_tv_words _root_.Ir.doc "rv.Switches#nested(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#reassign(I)I"

achates_tv_active_leaf "active:rv.Switches#reassign(I)I:0" ["rv.Switches#reassign(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#reassign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#reassign(I)I:0") "rv.Switches#reassign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#reassign(I)I") (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0") (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#reassign(I)I" (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#reassign(I)I" (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#reassign(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#reassign(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#reassign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0") "rv.Switches#reassign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0") (achates_tv_active% "active:rv.Switches#reassign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#reassign(I)I:0") "rv.Switches#reassign(I)I"

achates_tv_words _root_.Ir.doc "rv.Switches#reassign(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#selDiv(II)I"

achates_tv_active_leaf "active:rv.Switches#selDiv(II)I:0" ["rv.Switches#selDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") "rv.Switches#selDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#selDiv(II)I") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#selDiv(II)I" (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#selDiv(II)I" (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#selDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#selDiv(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#selDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") "rv.Switches#selDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#selDiv(II)I:0") "rv.Switches#selDiv(II)I"

achates_tv_words _root_.Ir.doc "rv.Switches#selDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Switches#sparse(I)I"

achates_tv_active_leaf "active:rv.Switches#sparse(I)I:0" ["rv.Switches#sparse(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Switches#sparse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Switches#sparse(I)I:0") "rv.Switches#sparse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Switches#sparse(I)I") (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0") (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Switches#sparse(I)I" (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Switches#sparse(I)I" (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Switches#sparse(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Switches#sparse(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Switches#sparse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0") "rv.Switches#sparse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0") (achates_tv_active% "active:rv.Switches#sparse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Switches#sparse(I)I:0") "rv.Switches#sparse(I)I"

achates_tv_words _root_.Ir.doc "rv.Switches#sparse(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.inLongLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Switches.nested.loop1 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#allReturn(I)I" _root_.rv.Switches.allReturn

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#dense(I)I" _root_.rv.Switches.dense

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#fall(I)I" _root_.rv.Switches.fall

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#inLongLoop(J)J" _root_.rv.Switches.inLongLoop

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#ladder(II)I" _root_.rv.Switches.ladder

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#nested(II)I" _root_.rv.Switches.nested

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#reassign(I)I" _root_.rv.Switches.reassign

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#selDiv(II)I" _root_.rv.Switches.selDiv

achates_tv_scalar_entry _root_.Ir.doc "rv.Switches#sparse(I)I" _root_.rv.Switches.sparse

-- tv-method: "rv.Switches#allReturn(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.allReturn.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#allReturn(I)I" _root_.rv.Switches.allReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#dense(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.dense.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#dense(I)I" _root_.rv.Switches.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#fall(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.fall.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#fall(I)I" _root_.rv.Switches.fall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#inLongLoop(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.l2i,op.ladd,op.lcmp,op.lrem,op.lsub,op.lxor,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem rv.Switches.inLongLoop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#inLongLoop(J)J" _root_.rv.Switches.inLongLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#ladder(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.ladder.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#ladder(II)I" _root_.rv.Switches.ladder [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#nested(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.nested.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#nested(II)I" _root_.rv.Switches.nested [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#reassign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.reassign.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#reassign(I)I" _root_.rv.Switches.reassign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#selDiv(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.selDiv.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#selDiv(II)I" _root_.rv.Switches.selDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Switches#sparse(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem rv.Switches.sparse.tv : _root_.Sem.tv _root_.Ir.doc "rv.Switches#sparse(I)I" _root_.rv.Switches.sparse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
