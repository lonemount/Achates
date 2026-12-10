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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#breakOuterWrites([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#joinRoot([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#outlineStore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#swapParams([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#switchStore([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#twoWrittenNested([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#voidLoopReturn([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#writeThenAssign([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#breakOuterWrites([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#joinRoot([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#outlineStore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#swapParams([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#switchStore([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenNested([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#voidLoopReturn([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writeThenAssign([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_activation_root _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_active_leaf "active:review.Roots#assignParamThenWrite([I[I)I:0" ["review.Roots#assignParamThenWrite([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I" (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I" (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#assignParamThenWrite([I[I)I:0") "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_words _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I"

achates_tv_active_leaf "active:review.Roots#breakOuterWrites([I[II)I:0" ["review.Roots#breakOuterWrites([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") "review.Roots#breakOuterWrites([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I" (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I" (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") "review.Roots#breakOuterWrites([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#breakOuterWrites([I[II)I:0") "review.Roots#breakOuterWrites([I[II)I"

achates_tv_words _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#joinRoot([II)I"

achates_tv_active_leaf "active:review.Roots#joinRoot([II)I:0" ["review.Roots#joinRoot([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") "review.Roots#joinRoot([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#joinRoot([II)I") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#joinRoot([II)I" (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#joinRoot([II)I" (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#joinRoot([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#joinRoot([II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#joinRoot([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") "review.Roots#joinRoot([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#joinRoot([II)I:0") "review.Roots#joinRoot([II)I"

achates_tv_words _root_.Ir.doc "review.Roots#joinRoot([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#outlineStore([II)I"

achates_tv_active_leaf "active:review.Roots#outlineStore([II)I:0" ["review.Roots#outlineStore([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") "review.Roots#outlineStore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#outlineStore([II)I") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#outlineStore([II)I" (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#outlineStore([II)I" (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#outlineStore([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#outlineStore([II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#outlineStore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") "review.Roots#outlineStore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#outlineStore([II)I:0") "review.Roots#outlineStore([II)I"

achates_tv_words _root_.Ir.doc "review.Roots#outlineStore([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_active_leaf "active:review.Roots#readOnlyBesideWritten([I[II)I:0" ["review.Roots#readOnlyBesideWritten([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I" (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I" (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#readOnlyBesideWritten([I[II)I:0") "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_words _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_active_leaf "active:review.Roots#returnInSwitchInLoop([II)I:0" ["review.Roots#returnInSwitchInLoop([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I" (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I" (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#returnInSwitchInLoop([II)I:0") "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_words _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_active_leaf "active:review.Roots#rowThenMoveWrite([[II)V:0" ["review.Roots#rowThenMoveWrite([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V" (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V" (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_route_record _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#rowThenMoveWrite([[II)V:0") "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_words _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Roots#swapParams([I[I)V"

achates_tv_active_leaf "active:review.Roots#swapParams([I[I)V:0" ["review.Roots#swapParams([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") "review.Roots#swapParams([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#swapParams([I[I)V") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#swapParams([I[I)V" (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#swapParams([I[I)V" (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Roots#swapParams([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#swapParams([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Roots#swapParams([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") "review.Roots#swapParams([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#swapParams([I[I)V:0") "review.Roots#swapParams([I[I)V"

achates_tv_words _root_.Ir.doc "review.Roots#swapParams([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Roots#switchStore([II)I"

achates_tv_active_leaf "active:review.Roots#switchStore([II)I:0" ["review.Roots#switchStore([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#switchStore([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#switchStore([II)I:0") "review.Roots#switchStore([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#switchStore([II)I") (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0") (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#switchStore([II)I" (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#switchStore([II)I" (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#switchStore([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#switchStore([II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#switchStore([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0") "review.Roots#switchStore([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0") (achates_tv_active% "active:review.Roots#switchStore([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#switchStore([II)I:0") "review.Roots#switchStore([II)I"

achates_tv_words _root_.Ir.doc "review.Roots#switchStore([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I"

achates_tv_active_leaf "active:review.Roots#twoWrittenNested([I[II)I:0" ["review.Roots#twoWrittenNested([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") "review.Roots#twoWrittenNested([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I" (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I" (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") "review.Roots#twoWrittenNested([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenNested([I[II)I:0") "review.Roots#twoWrittenNested([I[II)I"

achates_tv_words _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_active_leaf "active:review.Roots#twoWrittenOrder([I[I)V:0" ["review.Roots#twoWrittenOrder([I[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V" (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V" (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_reads _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_route_record _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#twoWrittenOrder([I[I)V:0") "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_words _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V"

achates_tv_activation_root _root_.Ir.doc "review.Roots#voidLoopReturn([II)V"

achates_tv_active_leaf "active:review.Roots#voidLoopReturn([II)V:0" ["review.Roots#voidLoopReturn([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") "review.Roots#voidLoopReturn([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#voidLoopReturn([II)V") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#voidLoopReturn([II)V" (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#voidLoopReturn([II)V" (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_reads _root_.Ir.doc "review.Roots#voidLoopReturn([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#voidLoopReturn([II)V"

achates_tv_route_record _root_.Ir.doc "review.Roots#voidLoopReturn([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") "review.Roots#voidLoopReturn([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#voidLoopReturn([II)V:0") "review.Roots#voidLoopReturn([II)V"

achates_tv_words _root_.Ir.doc "review.Roots#voidLoopReturn([II)V"

achates_tv_activation_root _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I"

achates_tv_active_leaf "active:review.Roots#writeThenAssign([I[I)I:0" ["review.Roots#writeThenAssign([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") "review.Roots#writeThenAssign([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I" (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I" (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") "review.Roots#writeThenAssign([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writeThenAssign([I[I)I:0") "review.Roots#writeThenAssign([I[I)I"

achates_tv_words _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_active_leaf "active:review.Roots#writtenInLoopReadAfter([II)I:0" ["review.Roots#writtenInLoopReadAfter([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I" (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I" (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_route_record _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenInLoopReadAfter([II)I:0") "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_words _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_active_leaf "active:review.Roots#writtenOnOnePath([IZ)V:0" ["review.Roots#writtenOnOnePath([IZ)V"]

achates_tv_order_key (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V" (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V" (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_reads _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_empty_reads _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_route_record _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Roots#writtenOnOnePath([IZ)V:0") "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_words _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.returnInSwitchInLoop.loop1 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop3 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.breakOuterWrites.loop3
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.breakOuterWrites.loop3
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.readOnlyBesideWritten.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.readOnlyBesideWritten.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.readOnlyBesideWritten.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.rowThenMoveWrite.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.rowThenMoveWrite.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.rowThenMoveWrite.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.twoWrittenNested.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.twoWrittenNested.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.twoWrittenNested.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.twoWrittenNested.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.twoWrittenNested.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.twoWrittenNested.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.voidLoopReturn.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.voidLoopReturn.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.voidLoopReturn.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.writtenInLoopReadAfter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Roots.writtenInLoopReadAfter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Roots.writtenInLoopReadAfter.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I" _root_.review.Roots.assignParamThenWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I" _root_.review.Roots.breakOuterWrites

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#joinRoot([II)I" _root_.review.Roots.joinRoot

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#outlineStore([II)I" _root_.review.Roots.outlineStore

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I" _root_.review.Roots.readOnlyBesideWritten

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I" _root_.review.Roots.returnInSwitchInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V" _root_.review.Roots.rowThenMoveWrite

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#swapParams([I[I)V" _root_.review.Roots.swapParams

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#switchStore([II)I" _root_.review.Roots.switchStore

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I" _root_.review.Roots.twoWrittenNested

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V" _root_.review.Roots.twoWrittenOrder

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#voidLoopReturn([II)V" _root_.review.Roots.voidLoopReturn

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I" _root_.review.Roots.writeThenAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I" _root_.review.Roots.writtenInLoopReadAfter

achates_tv_scalar_entry _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V" _root_.review.Roots.writtenOnOnePath

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#assignParamThenWrite([I[I)I" _root_.review.Roots.assignParamThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#assignParamThenWrite([I[I)I" _root_.review.Roots.assignParamThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#assignParamThenWrite([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.assignParamThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#assignParamThenWrite([I[I)I" _root_.review.Roots.assignParamThenWrite [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#breakOuterWrites([I[II)I" _root_.review.Roots.breakOuterWrites _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#breakOuterWrites([I[II)I" _root_.review.Roots.breakOuterWrites _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#breakOuterWrites([I[II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,op.icmpgt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.breakOuterWrites.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#breakOuterWrites([I[II)I" _root_.review.Roots.breakOuterWrites [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#joinRoot([II)I" _root_.review.Roots.joinRoot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#joinRoot([II)I" _root_.review.Roots.joinRoot _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#joinRoot([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.joinRoot.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#joinRoot([II)I" _root_.review.Roots.joinRoot [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#outlineStore([II)I" _root_.review.Roots.outlineStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#outlineStore([II)I" _root_.review.Roots.outlineStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#outlineStore([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.outlined,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.outlineStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#outlineStore([II)I" _root_.review.Roots.outlineStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#readOnlyBesideWritten([I[II)I" _root_.review.Roots.readOnlyBesideWritten _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#readOnlyBesideWritten([I[II)I" _root_.review.Roots.readOnlyBesideWritten _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#readOnlyBesideWritten([I[II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.readOnlyBesideWritten.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#readOnlyBesideWritten([I[II)I" _root_.review.Roots.readOnlyBesideWritten [1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#returnInSwitchInLoop([II)I" _root_.review.Roots.returnInSwitchInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#returnInSwitchInLoop([II)I" _root_.review.Roots.returnInSwitchInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#returnInSwitchInLoop([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.returnInSwitchInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#returnInSwitchInLoop([II)I" _root_.review.Roots.returnInSwitchInLoop [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#rowThenMoveWrite([[II)V" _root_.review.Roots.rowThenMoveWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#rowThenMoveWrite([[II)V" _root_.review.Roots.rowThenMoveWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#rowThenMoveWrite([[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.rowThenMoveWrite.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#rowThenMoveWrite([[II)V" _root_.review.Roots.rowThenMoveWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#swapParams([I[I)V" _root_.review.Roots.swapParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#swapParams([I[I)V" _root_.review.Roots.swapParams _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#swapParams([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.swapParams.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#swapParams([I[I)V" _root_.review.Roots.swapParams [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#switchStore([II)I" _root_.review.Roots.switchStore _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#switchStore([II)I" _root_.review.Roots.switchStore _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#switchStore([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.iand,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.switchStore.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#switchStore([II)I" _root_.review.Roots.switchStore [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenNested([I[II)I" _root_.review.Roots.twoWrittenNested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenNested([I[II)I" _root_.review.Roots.twoWrittenNested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#twoWrittenNested([I[II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.twoWrittenNested.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#twoWrittenNested([I[II)I" _root_.review.Roots.twoWrittenNested [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenOrder([I[I)V" _root_.review.Roots.twoWrittenOrder _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#twoWrittenOrder([I[I)V" _root_.review.Roots.twoWrittenOrder _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#twoWrittenOrder([I[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.twoWrittenOrder.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#twoWrittenOrder([I[I)V" _root_.review.Roots.twoWrittenOrder [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#voidLoopReturn([II)V" _root_.review.Roots.voidLoopReturn _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#voidLoopReturn([II)V" _root_.review.Roots.voidLoopReturn _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#voidLoopReturn([II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,op.isub,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.voidLoopReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#voidLoopReturn([II)V" _root_.review.Roots.voidLoopReturn [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writeThenAssign([I[I)I" _root_.review.Roots.writeThenAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writeThenAssign([I[I)I" _root_.review.Roots.writeThenAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#writeThenAssign([I[I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.writeThenAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#writeThenAssign([I[I)I" _root_.review.Roots.writeThenAssign [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenInLoopReadAfter([II)I" _root_.review.Roots.writtenInLoopReadAfter _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenInLoopReadAfter([II)I" _root_.review.Roots.writtenInLoopReadAfter _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#writtenInLoopReadAfter([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.imul,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.writtenInLoopReadAfter.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#writtenInLoopReadAfter([II)I" _root_.review.Roots.writtenInLoopReadAfter [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenOnOnePath([IZ)V" _root_.review.Roots.writtenOnOnePath _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Roots#writtenOnOnePath([IZ)V" _root_.review.Roots.writtenOnOnePath _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Roots#writtenOnOnePath([IZ)V"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Roots.writtenOnOnePath.tv : _root_.Sem.tv _root_.Ir.doc "review.Roots#writtenOnOnePath([IZ)V" _root_.review.Roots.writtenOnOnePath [0] [(.nonnull 0), (.unshared 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
