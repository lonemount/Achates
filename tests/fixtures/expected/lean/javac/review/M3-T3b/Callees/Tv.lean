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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#callee(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#caller(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#callerInLoop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#callerOfCaller(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#callerOk(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Callees#rejectedCallee(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callee(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#caller(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerInLoop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerOfCaller(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerOk(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#rejectedCallee(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Callees#callee(JI)J"

achates_tv_active_leaf "active:review.Callees#callee(JI)J:0" ["review.Callees#callee(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#callee(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callee(JI)J:0") "review.Callees#callee(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callee(JI)J") (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0") (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#callee(JI)J" (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#callee(JI)J" (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Callees#callee(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#callee(JI)J"

achates_tv_route_record _root_.Ir.doc "review.Callees#callee(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0") "review.Callees#callee(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0") (achates_tv_active% "active:review.Callees#callee(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callee(JI)J:0") "review.Callees#callee(JI)J"

achates_tv_words _root_.Ir.doc "review.Callees#callee(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Callees#caller(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Callees#caller(I)I" "review.Callees#rejectedCallee(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Callees#caller(I)I" "review.Callees#caller(I)I" "review.Callees#rejectedCallee(I)I"

achates_tv_active_leaf "active:review.Callees#caller(I)I:0" ["review.Callees#caller(I)I", "review.Callees#rejectedCallee(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#caller(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Callees#caller(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Callees#caller(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#caller(I)I:0") "review.Callees#caller(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Callees#caller(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#caller(I)I") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#rejectedCallee(I)I") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#caller(I)I" (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#caller(I)I" (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Callees#caller(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#caller(I)I"

achates_tv_route_record _root_.Ir.doc "review.Callees#caller(I)I"

achates_tv_route_record _root_.Ir.doc "review.Callees#rejectedCallee(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0") "review.Callees#caller(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0") (achates_tv_active% "active:review.Callees#caller(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#caller(I)I:0") "review.Callees#caller(I)I"

achates_tv_words _root_.Ir.doc "review.Callees#caller(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Callees#callerInLoop([II)I"

achates_tv_activation_edge _root_.Ir.doc "review.Callees#callerInLoop([II)I" "review.Callees#callee(JI)J"

achates_tv_activation_reach _root_.Ir.doc "review.Callees#callerInLoop([II)I" "review.Callees#callerInLoop([II)I" "review.Callees#callee(JI)J"

achates_tv_active_leaf "active:review.Callees#callerInLoop([II)I:0" ["review.Callees#callee(JI)J", "review.Callees#callerInLoop([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") "review.Callees#callee(JI)J"

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") "review.Callees#callerInLoop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callee(JI)J") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callerInLoop([II)I") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#callerInLoop([II)I" (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#callerInLoop([II)I" (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Callees#callerInLoop([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#callerInLoop([II)I"

achates_tv_route_record _root_.Ir.doc "review.Callees#callerInLoop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") "review.Callees#callee(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") "review.Callees#callerInLoop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerInLoop([II)I:0") "review.Callees#callerInLoop([II)I"

achates_tv_words _root_.Ir.doc "review.Callees#callerInLoop([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Callees#callerOfCaller(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Callees#callerOfCaller(I)I" "review.Callees#caller(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Callees#callerOfCaller(I)I" "review.Callees#callerOfCaller(I)I" "review.Callees#caller(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.Callees#callerOfCaller(I)I" "review.Callees#caller(I)I" "review.Callees#rejectedCallee(I)I"

achates_tv_active_leaf "active:review.Callees#callerOfCaller(I)I:0" ["review.Callees#caller(I)I", "review.Callees#callerOfCaller(I)I", "review.Callees#rejectedCallee(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#caller(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#callerOfCaller(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#caller(I)I") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callerOfCaller(I)I") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#rejectedCallee(I)I") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#callerOfCaller(I)I" (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#callerOfCaller(I)I" (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Callees#callerOfCaller(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#callerOfCaller(I)I"

achates_tv_route_record _root_.Ir.doc "review.Callees#callerOfCaller(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#caller(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#callerOfCaller(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOfCaller(I)I:0") "review.Callees#callerOfCaller(I)I"

achates_tv_words _root_.Ir.doc "review.Callees#callerOfCaller(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Callees#callerOk(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.Callees#callerOk(I)I" "review.Callees#callee(JI)J"

achates_tv_activation_reach _root_.Ir.doc "review.Callees#callerOk(I)I" "review.Callees#callerOk(I)I" "review.Callees#callee(JI)J"

achates_tv_active_leaf "active:review.Callees#callerOk(I)I:0" ["review.Callees#callee(JI)J", "review.Callees#callerOk(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerOk(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.Callees#callerOk(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.Callees#callerOk(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerOk(I)I:0") "review.Callees#callee(JI)J"

achates_tv_reached_member (achates_tv_active% "active:review.Callees#callerOk(I)I:0") "review.Callees#callerOk(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callee(JI)J") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#callerOk(I)I") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#callerOk(I)I" (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#callerOk(I)I" (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Callees#callerOk(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#callerOk(I)I"

achates_tv_route_record _root_.Ir.doc "review.Callees#callerOk(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0") "review.Callees#callee(JI)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0") "review.Callees#callerOk(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0") (achates_tv_active% "active:review.Callees#callerOk(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#callerOk(I)I:0") "review.Callees#callerOk(I)I"

achates_tv_words _root_.Ir.doc "review.Callees#callerOk(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Callees#rejectedCallee(I)I"

achates_tv_active_leaf "active:review.Callees#rejectedCallee(I)I:0" ["review.Callees#rejectedCallee(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Callees#rejectedCallee(I)I") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Callees#rejectedCallee(I)I" (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Callees#rejectedCallee(I)I" (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Callees#rejectedCallee(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Callees#rejectedCallee(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Callees#rejectedCallee(I)I:0") "review.Callees#rejectedCallee(I)I"

achates_tv_words _root_.Ir.doc "review.Callees#rejectedCallee(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Callees.callerInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Callees.callerInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Callees.callerInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#callee(JI)J" _root_.review.Callees.callee

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#caller(I)I" _root_.review.Callees.caller

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#callerInLoop([II)I" _root_.review.Callees.callerInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#callerOfCaller(I)I" _root_.review.Callees.callerOfCaller

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#callerOk(I)I" _root_.review.Callees.callerOk

achates_tv_scalar_entry _root_.Ir.doc "review.Callees#rejectedCallee(I)I" _root_.review.Callees.rejectedCallee

-- tv-method: "review.Callees#callee(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.idiv,op.ladd,op.lrem,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Callees.callee.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#callee(JI)J" _root_.review.Callees.callee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#rejectedCallee(I)I" _root_.review.Callees.rejectedCallee _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#rejectedCallee(I)I" _root_.review.Callees.rejectedCallee _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Callees#rejectedCallee(I)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.const,expr.load,expr.newarray,op.icmpgt,op.notnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Callees.rejectedCallee.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#rejectedCallee(I)I" _root_.review.Callees.rejectedCallee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#caller(I)I" _root_.review.Callees.caller _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#caller(I)I" _root_.review.Callees.caller _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Callees#caller(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Callees.caller.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#caller(I)I" _root_.review.Callees.caller [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerInLoop([II)I" _root_.review.Callees.callerInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerInLoop([II)I" _root_.review.Callees.callerInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Callees#callerInLoop([II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.l2i,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem review.Callees.callerInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#callerInLoop([II)I" _root_.review.Callees.callerInLoop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerOfCaller(I)I" _root_.review.Callees.callerOfCaller _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Callees#callerOfCaller(I)I" _root_.review.Callees.callerOfCaller _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Callees#callerOfCaller(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Callees.callerOfCaller.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#callerOfCaller(I)I" _root_.review.Callees.callerOfCaller [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Callees#callerOk(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.lcmp,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Callees.callerOk.tv : _root_.Sem.tv _root_.Ir.doc "review.Callees#callerOk(I)I" _root_.review.Callees.callerOk [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
