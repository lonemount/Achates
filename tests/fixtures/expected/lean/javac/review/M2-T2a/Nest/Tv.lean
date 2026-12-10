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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#chainOfOutlines(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#exactly32(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#loopAtLevel31(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#switchAtLevel30(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Nest#switchAtLevel31(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#chainOfOutlines(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#exactly32(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#loopAtLevel31(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#switchAtLevel30(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Nest#switchAtLevel31(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_active_leaf "active:review.Nest#breakOfBlockInOutline(II)I:0" ["review.Nest#breakOfBlockInOutline(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I" (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I" (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#breakOfBlockInOutline(II)I:0") "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#chainOfOutlines(II)I"

achates_tv_active_leaf "active:review.Nest#chainOfOutlines(II)I:0" ["review.Nest#chainOfOutlines(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") "review.Nest#chainOfOutlines(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#chainOfOutlines(II)I") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#chainOfOutlines(II)I" (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#chainOfOutlines(II)I" (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#chainOfOutlines(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#chainOfOutlines(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#chainOfOutlines(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") "review.Nest#chainOfOutlines(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#chainOfOutlines(II)I:0") "review.Nest#chainOfOutlines(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#chainOfOutlines(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#exactly32(II)I"

achates_tv_active_leaf "active:review.Nest#exactly32(II)I:0" ["review.Nest#exactly32(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#exactly32(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#exactly32(II)I:0") "review.Nest#exactly32(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#exactly32(II)I") (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0") (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#exactly32(II)I" (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#exactly32(II)I" (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#exactly32(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#exactly32(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#exactly32(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0") "review.Nest#exactly32(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0") (achates_tv_active% "active:review.Nest#exactly32(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#exactly32(II)I:0") "review.Nest#exactly32(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#exactly32(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_active_leaf "active:review.Nest#localFirstAssignedInOutline(II)I:0" ["review.Nest#localFirstAssignedInOutline(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I" (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I" (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#localFirstAssignedInOutline(II)I:0") "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#loopAtLevel31(II)I"

achates_tv_active_leaf "active:review.Nest#loopAtLevel31(II)I:0" ["review.Nest#loopAtLevel31(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") "review.Nest#loopAtLevel31(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#loopAtLevel31(II)I") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#loopAtLevel31(II)I" (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#loopAtLevel31(II)I" (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#loopAtLevel31(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#loopAtLevel31(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#loopAtLevel31(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") "review.Nest#loopAtLevel31(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#loopAtLevel31(II)I:0") "review.Nest#loopAtLevel31(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#loopAtLevel31(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#switchAtLevel30(II)I"

achates_tv_active_leaf "active:review.Nest#switchAtLevel30(II)I:0" ["review.Nest#switchAtLevel30(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") "review.Nest#switchAtLevel30(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#switchAtLevel30(II)I") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#switchAtLevel30(II)I" (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#switchAtLevel30(II)I" (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#switchAtLevel30(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#switchAtLevel30(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#switchAtLevel30(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") "review.Nest#switchAtLevel30(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel30(II)I:0") "review.Nest#switchAtLevel30(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#switchAtLevel30(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Nest#switchAtLevel31(II)I"

achates_tv_active_leaf "active:review.Nest#switchAtLevel31(II)I:0" ["review.Nest#switchAtLevel31(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") "review.Nest#switchAtLevel31(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Nest#switchAtLevel31(II)I") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Nest#switchAtLevel31(II)I" (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Nest#switchAtLevel31(II)I" (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Nest#switchAtLevel31(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Nest#switchAtLevel31(II)I"

achates_tv_route_record _root_.Ir.doc "review.Nest#switchAtLevel31(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") "review.Nest#switchAtLevel31(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Nest#switchAtLevel31(II)I:0") "review.Nest#switchAtLevel31(II)I"

achates_tv_words _root_.Ir.doc "review.Nest#switchAtLevel31(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nest.loopAtLevel31.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Nest.loopAtLevel31.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Nest.loopAtLevel31.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I" _root_.review.Nest.breakOfBlockInOutline

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#chainOfOutlines(II)I" _root_.review.Nest.chainOfOutlines

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#exactly32(II)I" _root_.review.Nest.exactly32

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I" _root_.review.Nest.localFirstAssignedInOutline

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#loopAtLevel31(II)I" _root_.review.Nest.loopAtLevel31

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#switchAtLevel30(II)I" _root_.review.Nest.switchAtLevel30

achates_tv_scalar_entry _root_.Ir.doc "review.Nest#switchAtLevel31(II)I" _root_.review.Nest.switchAtLevel31

-- tv-method: "review.Nest#breakOfBlockInOutline(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Nest.breakOfBlockInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#breakOfBlockInOutline(II)I" _root_.review.Nest.breakOfBlockInOutline [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#chainOfOutlines(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Nest.chainOfOutlines.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#chainOfOutlines(II)I" _root_.review.Nest.chainOfOutlines [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#exactly32(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Nest.exactly32.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#exactly32(II)I" _root_.review.Nest.exactly32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#localFirstAssignedInOutline(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Nest.localFirstAssignedInOutline.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#localFirstAssignedInOutline(II)I" _root_.review.Nest.localFirstAssignedInOutline [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#loopAtLevel31(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpgt,op.icmple,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.outlined,stmt.return,type.I
-- tv-covered: yes
theorem review.Nest.loopAtLevel31.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#loopAtLevel31(II)I" _root_.review.Nest.loopAtLevel31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#switchAtLevel30(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Nest.switchAtLevel30.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#switchAtLevel30(II)I" _root_.review.Nest.switchAtLevel30 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Nest#switchAtLevel31(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.outlined,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.Nest.switchAtLevel31.tv : _root_.Sem.tv _root_.Ir.doc "review.Nest#switchAtLevel31(II)I" _root_.review.Nest.switchAtLevel31 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
