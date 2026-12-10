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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#deadWrite([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#paramReboundToFresh([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#readsOnly([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#writeBoth([I[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#writeFreshThenMove([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Summary#writeViaRebound([I[I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#deadWrite([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#paramReboundToFresh([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#readsOnly([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeBoth([I[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeFreshThenMove([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeViaRebound([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#deadWrite([I[I)V"

achates_tv_active_leaf "active:review.Summary#deadWrite([I[I)V:0" ["review.Summary#deadWrite([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") "review.Summary#deadWrite([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#deadWrite([I[I)V") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#deadWrite([I[I)V" (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#deadWrite([I[I)V" (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#deadWrite([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#deadWrite([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#deadWrite([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") "review.Summary#deadWrite([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#deadWrite([I[I)V:0") "review.Summary#deadWrite([I[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#deadWrite([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_active_leaf "active:review.Summary#moveIntoFreshOnly([I)V:0" ["review.Summary#moveIntoFreshOnly([I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V" (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V" (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#moveIntoFreshOnly([I)V:0") "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_words _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I"

achates_tv_active_leaf "active:review.Summary#paramReboundToFresh([I)[I:0" ["review.Summary#paramReboundToFresh([I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") "review.Summary#paramReboundToFresh([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I" (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I" (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_reads _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I"

achates_tv_route_record _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") "review.Summary#paramReboundToFresh([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#paramReboundToFresh([I)[I:0") "review.Summary#paramReboundToFresh([I)[I"

achates_tv_words _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I"

achates_tv_activation_root _root_.Ir.doc "review.Summary#readsOnly([I[I)I"

achates_tv_active_leaf "active:review.Summary#readsOnly([I[I)I:0" ["review.Summary#readsOnly([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") "review.Summary#readsOnly([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#readsOnly([I[I)I") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#readsOnly([I[I)I" (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#readsOnly([I[I)I" (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Summary#readsOnly([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#readsOnly([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Summary#readsOnly([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") "review.Summary#readsOnly([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#readsOnly([I[I)I:0") "review.Summary#readsOnly([I[I)I"

achates_tv_words _root_.Ir.doc "review.Summary#readsOnly([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_active_leaf "active:review.Summary#reboundFreshMoved([[I[I)V:0" ["review.Summary#reboundFreshMoved([[I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V" (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V" (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#reboundFreshMoved([[I[I)V:0") "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_active_leaf "active:review.Summary#rowOfMovedFresh([[[I)V:0" ["review.Summary#rowOfMovedFresh([[[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V" (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V" (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#rowOfMovedFresh([[[I)V:0") "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#writeBoth([I[II)V"

achates_tv_active_leaf "active:review.Summary#writeBoth([I[II)V:0" ["review.Summary#writeBoth([I[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") "review.Summary#writeBoth([I[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#writeBoth([I[II)V") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#writeBoth([I[II)V" (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#writeBoth([I[II)V" (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#writeBoth([I[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#writeBoth([I[II)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#writeBoth([I[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") "review.Summary#writeBoth([I[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeBoth([I[II)V:0") "review.Summary#writeBoth([I[II)V"

achates_tv_words _root_.Ir.doc "review.Summary#writeBoth([I[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V"

achates_tv_active_leaf "active:review.Summary#writeFreshThenMove([[I)V:0" ["review.Summary#writeFreshThenMove([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") "review.Summary#writeFreshThenMove([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V" (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V" (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") "review.Summary#writeFreshThenMove([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeFreshThenMove([[I)V:0") "review.Summary#writeFreshThenMove([[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_active_leaf "active:review.Summary#writeThroughFreshRow([[I[I)V:0" ["review.Summary#writeThroughFreshRow([[I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V" (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V" (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeThroughFreshRow([[I[I)V:0") "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V"

achates_tv_active_leaf "active:review.Summary#writeViaRebound([I[I)V:0" ["review.Summary#writeViaRebound([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") "review.Summary#writeViaRebound([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V" (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V" (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") "review.Summary#writeViaRebound([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Summary#writeViaRebound([I[I)V:0") "review.Summary#writeViaRebound([I[I)V"

achates_tv_words _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#deadWrite([I[I)V" _root_.review.Summary.deadWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V" _root_.review.Summary.moveIntoFreshOnly

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I" _root_.review.Summary.paramReboundToFresh

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#readsOnly([I[I)I" _root_.review.Summary.readsOnly

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V" _root_.review.Summary.reboundFreshMoved

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V" _root_.review.Summary.rowOfMovedFresh

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#writeBoth([I[II)V" _root_.review.Summary.writeBoth

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V" _root_.review.Summary.writeFreshThenMove

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V" _root_.review.Summary.writeThroughFreshRow

achates_tv_scalar_entry _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V" _root_.review.Summary.writeViaRebound

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#deadWrite([I[I)V" _root_.review.Summary.deadWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#deadWrite([I[I)V" _root_.review.Summary.deadWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#deadWrite([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.Summary.deadWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#deadWrite([I[I)V" _root_.review.Summary.deadWrite [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#moveIntoFreshOnly([I)V" _root_.review.Summary.moveIntoFreshOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#moveIntoFreshOnly([I)V" _root_.review.Summary.moveIntoFreshOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#moveIntoFreshOnly([I)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.Summary.moveIntoFreshOnly.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#moveIntoFreshOnly([I)V" _root_.review.Summary.moveIntoFreshOnly [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#paramReboundToFresh([I)[I" _root_.review.Summary.paramReboundToFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#paramReboundToFresh([I)[I" _root_.review.Summary.paramReboundToFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#paramReboundToFresh([I)[I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Summary.paramReboundToFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#paramReboundToFresh([I)[I" _root_.review.Summary.paramReboundToFresh [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#readsOnly([I[I)I" _root_.review.Summary.readsOnly _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#readsOnly([I[I)I" _root_.review.Summary.readsOnly _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#readsOnly([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Summary.readsOnly.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#readsOnly([I[I)I" _root_.review.Summary.readsOnly [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#reboundFreshMoved([[I[I)V" _root_.review.Summary.reboundFreshMoved _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#reboundFreshMoved([[I[I)V" _root_.review.Summary.reboundFreshMoved _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#reboundFreshMoved([[I[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.reboundFreshMoved.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#reboundFreshMoved([[I[I)V" _root_.review.Summary.reboundFreshMoved [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#rowOfMovedFresh([[[I)V" _root_.review.Summary.rowOfMovedFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#rowOfMovedFresh([[[I)V" _root_.review.Summary.rowOfMovedFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#rowOfMovedFresh([[[I)V"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.rowOfMovedFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#rowOfMovedFresh([[[I)V" _root_.review.Summary.rowOfMovedFresh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeBoth([I[II)V" _root_.review.Summary.writeBoth _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeBoth([I[II)V" _root_.review.Summary.writeBoth _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#writeBoth([I[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.writeBoth.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#writeBoth([I[II)V" _root_.review.Summary.writeBoth [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeFreshThenMove([[I)V" _root_.review.Summary.writeFreshThenMove _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeFreshThenMove([[I)V" _root_.review.Summary.writeFreshThenMove _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#writeFreshThenMove([[I)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.writeFreshThenMove.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#writeFreshThenMove([[I)V" _root_.review.Summary.writeFreshThenMove [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeThroughFreshRow([[I[I)V" _root_.review.Summary.writeThroughFreshRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeThroughFreshRow([[I[I)V" _root_.review.Summary.writeThroughFreshRow _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#writeThroughFreshRow([[I[I)V"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.writeThroughFreshRow.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#writeThroughFreshRow([[I[I)V" _root_.review.Summary.writeThroughFreshRow [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeViaRebound([I[I)V" _root_.review.Summary.writeViaRebound _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Summary#writeViaRebound([I[I)V" _root_.review.Summary.writeViaRebound _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Summary#writeViaRebound([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Summary.writeViaRebound.tv : _root_.Sem.tv _root_.Ir.doc "review.Summary#writeViaRebound([I[I)V" _root_.review.Summary.writeViaRebound [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
