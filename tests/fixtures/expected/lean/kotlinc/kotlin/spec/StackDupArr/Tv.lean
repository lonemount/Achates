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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_active_leaf "active:spec.StackDupArrKt#dup2Int([III)V:0" ["spec.StackDupArrKt#dup2Int([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V" (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V" (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Int([III)V:0") "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_active_leaf "active:spec.StackDupArrKt#dup2Long([JIJ)V:0" ["spec.StackDupArrKt#dup2Long([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V" (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V" (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2Long([JIJ)V:0") "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_active_leaf "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0" ["spec.StackDupArrKt#dup2X2PostInc([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J" (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J" (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PostInc([JI)J:0") "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_active_leaf "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0" ["spec.StackDupArrKt#dup2X2PreDec([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J" (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J" (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dup2X2PreDec([JI)J:0") "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_active_leaf "active:spec.StackDupArrKt#dupX2PostDec([II)I:0" ["spec.StackDupArrKt#dupX2PostDec([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I" (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I" (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PostDec([II)I:0") "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_active_leaf "active:spec.StackDupArrKt#dupX2PreInc([II)I:0" ["spec.StackDupArrKt#dupX2PreInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I" (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I" (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArrKt#dupX2PreInc([II)I:0") "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V" _root_.spec.StackDupArrKt.dup2Int

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V" _root_.spec.StackDupArrKt.dup2Long

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J" _root_.spec.StackDupArrKt.dup2X2PostInc

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J" _root_.spec.StackDupArrKt.dup2X2PreDec

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I" _root_.spec.StackDupArrKt.dupX2PostDec

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I" _root_.spec.StackDupArrKt.dupX2PreInc

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Int([III)V" _root_.spec.StackDupArrKt.dup2Int _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Int([III)V" _root_.spec.StackDupArrKt.dup2Int _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dup2Int([III)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dup2Int.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dup2Int([III)V" _root_.spec.StackDupArrKt.dup2Int [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Long([JIJ)V" _root_.spec.StackDupArrKt.dup2Long _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2Long([JIJ)V" _root_.spec.StackDupArrKt.dup2Long _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dup2Long([JIJ)V"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dup2Long.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dup2Long([JIJ)V" _root_.spec.StackDupArrKt.dup2Long [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PostInc([JI)J" _root_.spec.StackDupArrKt.dup2X2PostInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PostInc([JI)J" _root_.spec.StackDupArrKt.dup2X2PostInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dup2X2PostInc([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dup2X2PostInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dup2X2PostInc([JI)J" _root_.spec.StackDupArrKt.dup2X2PostInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PreDec([JI)J" _root_.spec.StackDupArrKt.dup2X2PreDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dup2X2PreDec([JI)J" _root_.spec.StackDupArrKt.dup2X2PreDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dup2X2PreDec([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dup2X2PreDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dup2X2PreDec([JI)J" _root_.spec.StackDupArrKt.dup2X2PreDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PostDec([II)I" _root_.spec.StackDupArrKt.dupX2PostDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PostDec([II)I" _root_.spec.StackDupArrKt.dupX2PostDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dupX2PostDec([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dupX2PostDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dupX2PostDec([II)I" _root_.spec.StackDupArrKt.dupX2PostDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PreInc([II)I" _root_.spec.StackDupArrKt.dupX2PreInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArrKt#dupX2PreInc([II)I" _root_.spec.StackDupArrKt.dupX2PreInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArrKt#dupX2PreInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArrKt.dupX2PreInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArrKt#dupX2PreInc([II)I" _root_.spec.StackDupArrKt.dupX2PreInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
