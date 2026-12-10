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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursion#both(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursion#ping(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursion#pong(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursion#both(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursion#ping(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursion#pong(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursion#both(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#pong(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#both(I)I" "spec.CallMutualRecursion#pong(I)I"

achates_tv_active_leaf "active:spec.CallMutualRecursion#both(I)I:0" ["spec.CallMutualRecursion#both(I)I", "spec.CallMutualRecursion#ping(I)I", "spec.CallMutualRecursion#pong(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#both(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#ping(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#pong(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#both(I)I") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursion#both(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursion#both(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursion#both(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#both(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#ping(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#pong(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#both(I)I:0") "spec.CallMutualRecursion#both(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursion#both(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" "spec.CallMutualRecursion#pong(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" "spec.CallMutualRecursion#ping(I)I" "spec.CallMutualRecursion#pong(I)I"

achates_tv_active_leaf "active:spec.CallMutualRecursion#ping(I)I:0" ["spec.CallMutualRecursion#ping(I)I", "spec.CallMutualRecursion#pong(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#ping(I)I"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#pong(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#ping(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#pong(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#ping(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" "spec.CallMutualRecursion#pingLong(J)J" "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_active_leaf "active:spec.CallMutualRecursion#pingLong(J)J:0" ["spec.CallMutualRecursion#pingLong(J)J", "spec.CallMutualRecursion#pongLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_reached_member (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" "spec.CallMutualRecursion#pong(I)I" "spec.CallMutualRecursion#ping(I)I"

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#ping(I)I:0") "spec.CallMutualRecursion#pong(I)I"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_activation_edge _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_activation_reach _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" "spec.CallMutualRecursion#pongLong(J)J" "spec.CallMutualRecursion#pingLong(J)J"

achates_tv_activation_included _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallMutualRecursion#pingLong(J)J:0") "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_words _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.ping "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pong "method" 2

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong "excluded"
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pingLong "method" 2
achates_tv_helper_order_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong "method"
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong "method" 0
achates_tv_helper_order_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong "method" 1
achates_tv_helper_order_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallMutualRecursion.pongLong "method" 2

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.CallMutualRecursion.ping "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.CallMutualRecursion.pingLong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.CallMutualRecursion.pong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method4") _root_.spec.CallMutualRecursion.pongLong "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" _root_.spec.CallMutualRecursion.both

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" _root_.spec.CallMutualRecursion.ping

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" _root_.spec.CallMutualRecursion.pingLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" _root_.spec.CallMutualRecursion.pong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" _root_.spec.CallMutualRecursion.pongLong

-- tv-method: "spec.CallMutualRecursion#ping(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursion.ping.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursion#ping(I)I" _root_.spec.CallMutualRecursion.ping [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursion#pong(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursion.pong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursion#pong(I)I" _root_.spec.CallMutualRecursion.pong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursion#both(I)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallMutualRecursion.both.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursion#both(I)I" _root_.spec.CallMutualRecursion.both [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursion#pingLong(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lcmp,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallMutualRecursion.pingLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursion#pingLong(J)J" _root_.spec.CallMutualRecursion.pingLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallMutualRecursion#pongLong(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallMutualRecursion.pongLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallMutualRecursion#pongLong(J)J" _root_.spec.CallMutualRecursion.pongLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
