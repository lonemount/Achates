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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dup2Int([III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dupX2Int([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Int([III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Int([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V"

achates_tv_active_leaf "active:spec.StackDupArr#dup2Int([III)V:0" ["spec.StackDupArr#dup2Int([III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") "spec.StackDupArr#dup2Int([III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V" (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V" (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") "spec.StackDupArr#dup2Int([III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Int([III)V:0") "spec.StackDupArr#dup2Int([III)V"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_active_leaf "active:spec.StackDupArr#dup2Long([JIJ)V:0" ["spec.StackDupArr#dup2Long([JIJ)V"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V" (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V" (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2Long([JIJ)V:0") "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_active_leaf "active:spec.StackDupArr#dup2X2Long([JIJ)J:0" ["spec.StackDupArr#dup2X2Long([JIJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Long([JIJ)J:0") "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_active_leaf "active:spec.StackDupArr#dup2X2PostInc([JI)J:0" ["spec.StackDupArr#dup2X2PostInc([JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2PostInc([JI)J:0") "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_active_leaf "active:spec.StackDupArr#dup2X2Return([JIJ)J:0" ["spec.StackDupArr#dup2X2Return([JIJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J" (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dup2X2Return([JIJ)J:0") "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_active_leaf "active:spec.StackDupArr#dupX2Byte([BII)I:0" ["spec.StackDupArr#dupX2Byte([BII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Byte([BII)I:0") "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_active_leaf "active:spec.StackDupArr#dupX2Chain([I[III)I:0" ["spec.StackDupArr#dupX2Chain([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Chain([I[III)I:0") "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_active_leaf "active:spec.StackDupArr#dupX2Char([CII)I:0" ["spec.StackDupArr#dupX2Char([CII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Char([CII)I:0") "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I"

achates_tv_active_leaf "active:spec.StackDupArr#dupX2Int([III)I:0" ["spec.StackDupArr#dupX2Int([III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") "spec.StackDupArr#dupX2Int([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I" (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") "spec.StackDupArr#dupX2Int([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2Int([III)I:0") "spec.StackDupArr#dupX2Int([III)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I"

achates_tv_activation_root _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_active_leaf "active:spec.StackDupArr#dupX2PostDec([II)I:0" ["spec.StackDupArr#dupX2PostDec([II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I" (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I" (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_reads _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_route_record _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.StackDupArr#dupX2PostDec([II)I:0") "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_words _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V" _root_.spec.StackDupArr.dup2Int

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V" _root_.spec.StackDupArr.dup2Long

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J" _root_.spec.StackDupArr.dup2X2Long

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J" _root_.spec.StackDupArr.dup2X2PostInc

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J" _root_.spec.StackDupArr.dup2X2Return

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I" _root_.spec.StackDupArr.dupX2Byte

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I" _root_.spec.StackDupArr.dupX2Chain

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I" _root_.spec.StackDupArr.dupX2Char

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I" _root_.spec.StackDupArr.dupX2Int

achates_tv_scalar_entry _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I" _root_.spec.StackDupArr.dupX2PostDec

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Int([III)V" _root_.spec.StackDupArr.dup2Int _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Int([III)V" _root_.spec.StackDupArr.dup2Int _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dup2Int([III)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dup2Int.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dup2Int([III)V" _root_.spec.StackDupArr.dup2Int [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Long([JIJ)V" _root_.spec.StackDupArr.dup2Long _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2Long([JIJ)V" _root_.spec.StackDupArr.dup2Long _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dup2Long([JIJ)V"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dup2Long.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dup2Long([JIJ)V" _root_.spec.StackDupArr.dup2Long [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Long([JIJ)J" _root_.spec.StackDupArr.dup2X2Long _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Long([JIJ)J" _root_.spec.StackDupArr.dup2X2Long _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dup2X2Long([JIJ)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dup2X2Long.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dup2X2Long([JIJ)J" _root_.spec.StackDupArr.dup2X2Long [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2PostInc([JI)J" _root_.spec.StackDupArr.dup2X2PostInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2PostInc([JI)J" _root_.spec.StackDupArr.dup2X2PostInc _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dup2X2PostInc([JI)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dup2X2PostInc.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dup2X2PostInc([JI)J" _root_.spec.StackDupArr.dup2X2PostInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Return([JIJ)J" _root_.spec.StackDupArr.dup2X2Return _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dup2X2Return([JIJ)J" _root_.spec.StackDupArr.dup2X2Return _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dup2X2Return([JIJ)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dup2X2Return.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dup2X2Return([JIJ)J" _root_.spec.StackDupArr.dup2X2Return [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Byte([BII)I" _root_.spec.StackDupArr.dupX2Byte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Byte([BII)I" _root_.spec.StackDupArr.dupX2Byte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dupX2Byte([BII)I"
-- tv-kinds: expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dupX2Byte.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dupX2Byte([BII)I" _root_.spec.StackDupArr.dupX2Byte [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Chain([I[III)I" _root_.spec.StackDupArr.dupX2Chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Chain([I[III)I" _root_.spec.StackDupArr.dupX2Chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dupX2Chain([I[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dupX2Chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dupX2Chain([I[III)I" _root_.spec.StackDupArr.dupX2Chain [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Char([CII)I" _root_.spec.StackDupArr.dupX2Char _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Char([CII)I" _root_.spec.StackDupArr.dupX2Char _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dupX2Char([CII)I"
-- tv-kinds: expr.conv,expr.load,op.i2c,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dupX2Char.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dupX2Char([CII)I" _root_.spec.StackDupArr.dupX2Char [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Int([III)I" _root_.spec.StackDupArr.dupX2Int _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2Int([III)I" _root_.spec.StackDupArr.dupX2Int _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dupX2Int([III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dupX2Int.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dupX2Int([III)I" _root_.spec.StackDupArr.dupX2Int [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2PostDec([II)I" _root_.spec.StackDupArr.dupX2PostDec _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.StackDupArr#dupX2PostDec([II)I" _root_.spec.StackDupArr.dupX2PostDec _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.StackDupArr#dupX2PostDec([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem spec.StackDupArr.dupX2PostDec.tv : _root_.Sem.tv _root_.Ir.doc "spec.StackDupArr#dupX2PostDec([II)I" _root_.spec.StackDupArr.dupX2PostDec [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
