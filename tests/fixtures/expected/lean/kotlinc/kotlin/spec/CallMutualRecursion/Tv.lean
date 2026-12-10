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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursionKt#both(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursionKt#both(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#both(I)I" "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_active_leaf "active:spec.CallMutualRecursionKt#both(I)I:0" ["spec.CallMutualRecursionKt#both(I)I", "spec.CallMutualRecursionKt#ping(I)I", "spec.CallMutualRecursionKt#pong(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#both(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#both(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#both(I)I:0") "spec.CallMutualRecursionKt#both(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" "spec.CallMutualRecursionKt#ping(I)I" "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_active_leaf "active:spec.CallMutualRecursionKt#ping(I)I:0" ["spec.CallMutualRecursionKt#ping(I)I", "spec.CallMutualRecursionKt#pong(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" "spec.CallMutualRecursionKt#pingLong(J)J" "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_active_leaf "active:spec.CallMutualRecursionKt#pingLong(J)J:0" ["spec.CallMutualRecursionKt#pingLong(J)J", "spec.CallMutualRecursionKt#pongLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" "spec.CallMutualRecursionKt#pong(I)I" "spec.CallMutualRecursionKt#ping(I)I"

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#ping(I)I:0") "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" "spec.CallMutualRecursionKt#pongLong(J)J" "spec.CallMutualRecursionKt#pingLong(J)J"

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursionKt#pingLong(J)J:0") "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.ping "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pong "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pingLong "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursionKt.pongLong "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.CallMutualRecursionKt.ping "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.CallMutualRecursionKt.pingLong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.CallMutualRecursionKt.pong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.spec.CallMutualRecursionKt.pongLong "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" _root_.spec.CallMutualRecursionKt.both

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" _root_.spec.CallMutualRecursionKt.ping

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" _root_.spec.CallMutualRecursionKt.pingLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" _root_.spec.CallMutualRecursionKt.pong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" _root_.spec.CallMutualRecursionKt.pongLong

-- tv-method: "spec.CallMutualRecursionKt#ping(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursionKt.ping.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursionKt#ping(I)I" _root_.spec.CallMutualRecursionKt.ping [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursionKt#pong(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursionKt.pong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursionKt#pong(I)I" _root_.spec.CallMutualRecursionKt.pong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursionKt#both(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursionKt.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursionKt#both(I)I" _root_.spec.CallMutualRecursionKt.both [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursionKt#pingLong(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lcmp,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallMutualRecursionKt.pingLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursionKt#pingLong(J)J" _root_.spec.CallMutualRecursionKt.pingLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursionKt#pongLong(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallMutualRecursionKt.pongLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursionKt#pongLong(J)J" _root_.spec.CallMutualRecursionKt.pongLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
