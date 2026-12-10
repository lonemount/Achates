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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#chain(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#deep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#diamonds(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#fromExit(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#noop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#oneArm(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "rv.Joins#unitJoin(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#chain(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#deep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#diamonds(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#fromExit(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#noop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#oneArm(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "rv.Joins#unitJoin(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#chain(II)I"

achates_tv_active_leaf "active:rv.Joins#chain(II)I:0" ["rv.Joins#chain(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#chain(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#chain(II)I:0") "rv.Joins#chain(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#chain(II)I") (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0") (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#chain(II)I" (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#chain(II)I" (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#chain(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#chain(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#chain(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0") "rv.Joins#chain(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0") (achates_tv_active% "active:rv.Joins#chain(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#chain(II)I:0") "rv.Joins#chain(II)I"

achates_tv_words _root_.Ir.doc "rv.Joins#chain(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#deep(II)I"

achates_tv_active_leaf "active:rv.Joins#deep(II)I:0" ["rv.Joins#deep(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#deep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#deep(II)I:0") "rv.Joins#deep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#deep(II)I") (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0") (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#deep(II)I" (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#deep(II)I" (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#deep(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#deep(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#deep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0") "rv.Joins#deep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0") (achates_tv_active% "active:rv.Joins#deep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#deep(II)I:0") "rv.Joins#deep(II)I"

achates_tv_words _root_.Ir.doc "rv.Joins#deep(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#diamonds(II)I"

achates_tv_active_leaf "active:rv.Joins#diamonds(II)I:0" ["rv.Joins#diamonds(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") "rv.Joins#diamonds(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#diamonds(II)I") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#diamonds(II)I" (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#diamonds(II)I" (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#diamonds(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#diamonds(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#diamonds(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") "rv.Joins#diamonds(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#diamonds(II)I:0") "rv.Joins#diamonds(II)I"

achates_tv_words _root_.Ir.doc "rv.Joins#diamonds(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#fromExit(II)I"

achates_tv_active_leaf "active:rv.Joins#fromExit(II)I:0" ["rv.Joins#fromExit(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") "rv.Joins#fromExit(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#fromExit(II)I") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#fromExit(II)I" (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#fromExit(II)I" (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#fromExit(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#fromExit(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#fromExit(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") "rv.Joins#fromExit(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#fromExit(II)I:0") "rv.Joins#fromExit(II)I"

achates_tv_words _root_.Ir.doc "rv.Joins#fromExit(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#noop(I)I"

achates_tv_active_leaf "active:rv.Joins#noop(I)I:0" ["rv.Joins#noop(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#noop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#noop(I)I:0") "rv.Joins#noop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#noop(I)I") (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0") (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#noop(I)I" (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#noop(I)I" (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#noop(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#noop(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#noop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0") "rv.Joins#noop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0") (achates_tv_active% "active:rv.Joins#noop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#noop(I)I:0") "rv.Joins#noop(I)I"

achates_tv_words _root_.Ir.doc "rv.Joins#noop(I)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#oneArm(II)I"

achates_tv_active_leaf "active:rv.Joins#oneArm(II)I:0" ["rv.Joins#oneArm(II)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") 0

achates_tv_order (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") "rv.Joins#oneArm(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#oneArm(II)I") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#oneArm(II)I" (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#oneArm(II)I" (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#oneArm(II)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#oneArm(II)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#oneArm(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") "rv.Joins#oneArm(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#oneArm(II)I:0") "rv.Joins#oneArm(II)I"

achates_tv_words _root_.Ir.doc "rv.Joins#oneArm(II)I"

achates_tv_activation_root _root_.Ir.doc "rv.Joins#unitJoin(I)I"

achates_tv_activation_edge _root_.Ir.doc "rv.Joins#unitJoin(I)I" "rv.Joins#noop(I)I"

achates_tv_activation_reach _root_.Ir.doc "rv.Joins#unitJoin(I)I" "rv.Joins#unitJoin(I)I" "rv.Joins#noop(I)I"

achates_tv_active_leaf "active:rv.Joins#unitJoin(I)I:0" ["rv.Joins#noop(I)I", "rv.Joins#unitJoin(I)I"]

achates_tv_order_key (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") "rv.Joins#noop(I)I"

achates_tv_reached_member (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") "rv.Joins#unitJoin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#noop(I)I") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "rv.Joins#unitJoin(I)I") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "rv.Joins#unitJoin(I)I" (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "rv.Joins#unitJoin(I)I" (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_reads _root_.Ir.doc "rv.Joins#unitJoin(I)I"

achates_tv_empty_reads _root_.Ir.doc "rv.Joins#unitJoin(I)I"

achates_tv_route_record _root_.Ir.doc "rv.Joins#unitJoin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") "rv.Joins#noop(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") "rv.Joins#unitJoin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:rv.Joins#unitJoin(I)I:0") "rv.Joins#unitJoin(I)I"

achates_tv_words _root_.Ir.doc "rv.Joins#unitJoin(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 3
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 4
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 5
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 6
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 7
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 8
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 9
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 10
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 11
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 12
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 3
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 4
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 5
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 6
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 7
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 8
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 9
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 10
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 11
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 12
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 13
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 4
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 5
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 5
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 6
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 6
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 7
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 7
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 8
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 8
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 9
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 9
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 10
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 10
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 11
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 11
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 12
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 12
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join3
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join4
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join4
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join5
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join5
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join6
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join6
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join7
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join7
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join8
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join8
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join9
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join9
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join10
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join10
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join11
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join11
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join12
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join12
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join4
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join5
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join6
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join7
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join8
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join9
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join10
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join11
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.join12
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.chain.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.deep.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join3
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join3
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.join3
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.diamonds.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.oneArm.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.unitJoin.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.rv.Joins.fromExit.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.rv.Joins.fromExit.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#chain(II)I" _root_.rv.Joins.chain

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#deep(II)I" _root_.rv.Joins.deep

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#diamonds(II)I" _root_.rv.Joins.diamonds

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#fromExit(II)I" _root_.rv.Joins.fromExit

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#noop(I)I" _root_.rv.Joins.noop

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#oneArm(II)I" _root_.rv.Joins.oneArm

achates_tv_scalar_entry _root_.Ir.doc "rv.Joins#unitJoin(I)I" _root_.rv.Joins.unitJoin

-- tv-method: "rv.Joins#chain(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.chain.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#chain(II)I" _root_.rv.Joins.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#deep(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.deep.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#deep(II)I" _root_.rv.Joins.deep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#diamonds(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.icmplt,op.icmpne,op.idiv,op.ineg,op.irem,op.isub,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.diamonds.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#diamonds(II)I" _root_.rv.Joins.diamonds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#fromExit(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.imul,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.fromExit.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#fromExit(II)I" _root_.rv.Joins.fromExit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#noop(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.noop.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#noop(I)I" _root_.rv.Joins.noop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#oneArm(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmplt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.oneArm.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#oneArm(II)I" _root_.rv.Joins.oneArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "rv.Joins#unitJoin(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.call,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem rv.Joins.unitJoin.tv : _root_.Sem.tv _root_.Ir.doc "rv.Joins#unitJoin(I)I" _root_.rv.Joins.unitJoin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
